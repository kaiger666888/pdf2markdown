**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Guidelines for the use of the C++14 language in critical and

safety-related systems

• Initial release

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 839

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

1 of 371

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

2 of 371

writing from the publisher.

[1 Background](#page-6-0) 7

[2 The vision](#page-7-0) 8

[3 Scope](#page-9-0) 10

[4 Using AUTOSAR C++14](#page-13-0) 14

[5 Introduction to the rules](#page-14-0) 15

[6 AUTOSAR C++14 coding rules](#page-17-0) 18

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[6.0 Language independent issues](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18 [6.0.1 Unnecessary constructs](#page-17-2) . . . . . . . . . . . . . . . . . . . . . 18 [6.0.2 Storage](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [6.0.3 Runtime failures](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [6.0.4 Arithmetic](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [6.1 General](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [6.1.1 Scope](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [6.1.2 Normative references](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [6.1.4 Implementation compliance](#page-28-0) . . . . . . . . . . . . . . . . . . . 29 [6.2 Lexical conventions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.2.3 Character sets](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.2.5 Trigraph sequences](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [6.2.6 Alternative tokens](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . 31 [6.2.8 Comments](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [6.2.9 Header names](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.2.11 Identifiers](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.2.14 Literals](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [6.3 Basic concepts](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[5.1 Rule classification](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Rule classification according to compatibility with MISRA](#page-14-2) . . 15 [5.1.2 Rule classification according to obligation level](#page-14-3) . . . . . . . . 15 [5.1.3 Rule classification according to enforcement by static analysis](#page-14-4) 15 [5.1.4 Rule classification according to allocated target](#page-15-0) . . . . . . . . 16 [5.2 Organization of rules](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3 Exceptions to the rules](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.4 Redundancy in the rules](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.5 Presentation of rules](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.6 Understanding the issue references](#page-16-1) . . . . . . . . . . . . . . . . . . . . 17 [5.7 Scope of rules](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[2.1 Rationale for the production of AUTOSAR C++14](#page-7-1) . . . . . . . . . . . . 8 [2.2 Objectives of AUTOSAR C++14](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . 8

[3.1 Allowed features of C++ language](#page-9-1) . . . . . . . . . . . . . . . . . . . . . 10 [3.2 Limitations](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Table of Contents**

3 of 371

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 of 371

[6.3.1 Declarations and definitions](#page-43-1) . . . . . . . . . . . . . . . . . . . 44 [6.3.2 One Definition Rule](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46 [6.3.3 Scope](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [6.3.4 Name lookup](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [6.3.9 Types](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [6.4 Standard conversions](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [6.4.5 Integral promotions](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . 52 [6.4.7 Integral conversion](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . 55 [6.4.10 Pointer conversions](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . 57 [6.5 Expressions](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [6.5.0 General](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [6.5.1 Primary expression](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [6.5.2 Postfix expressions](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . 75 [6.5.3 Unary expressions](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . 83 [6.5.6 Multiplicative operators](#page-83-0) . . . . . . . . . . . . . . . . . . . . . 84 [6.5.8 Shift operators](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [6.5.10 Equality operators](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . 86 [6.5.14 Logical AND operator](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . 86 [6.5.16 Conditional operator](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . 87 [6.5.18 Assignment and compound assignment operation](#page-86-1) . . . . . . 87 [6.5.19 Comma operator](#page-86-2) . . . . . . . . . . . . . . . . . . . . . . . . . 87 [6.5.20 Constant expression](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [6.6 Statements](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [6.6.2 Expression statement](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . 88 [6.6.3 Compound statement or block](#page-88-0) . . . . . . . . . . . . . . . . . 89 [6.6.4 Selection statements](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . 89 [6.6.5 Iteration statements](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . 91 [6.6.6 Jump statements](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . 94 [6.7 Declaration](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [6.7.1 Specifiers](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [6.7.2 Enumeration declaration](#page-103-0) . . . . . . . . . . . . . . . . . . . . 104 [6.7.3 Namespaces](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [6.7.4 The asm declaration](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . . 109 [6.7.5 Linkage specification](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . 111 [6.8 Declarators](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [6.8.0 General](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [6.8.2 Ambiguity resolution](#page-114-2) . . . . . . . . . . . . . . . . . . . . . . . 115 [6.8.3 Meaning of declarators](#page-115-0) . . . . . . . . . . . . . . . . . . . . . 116 [6.8.4 Function definitions](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . 116 [6.8.5 Initilizers](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [6.9 Classes](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [6.9.3 Member function](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . 125 [6.9.5 Unions](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [6.9.6 Bit-fields](#page-127-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [6.10 Derived Classes](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [6.10.1 Multiple base Classes](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . 130

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 of 371

[6.10.2 Member name lookup](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . 132 [6.10.3 Virtual functions](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . 133 [6.11 Member access control](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [6.11.0 General](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [6.11.3 Friends](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [6.12 Special member functions](#page-141-1) . . . . . . . . . . . . . . . . . . . . . . . . . 142 [6.12.0 General](#page-141-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [6.12.1 Constructors](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [6.12.4 Destructors](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 149 [6.12.6 Initialization](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [6.12.7 Construction and destructions](#page-152-0) . . . . . . . . . . . . . . . . . 153 [6.12.8 Copying and moving class objects](#page-154-0) . . . . . . . . . . . . . . . 155 [6.13 Overloading](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [6.13.1 Overloadable declarations](#page-166-1) . . . . . . . . . . . . . . . . . . . 167 [6.13.2 Declaration matching](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . 170 [6.13.3 Overload resolution](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . 173 [6.13.5 Overloaded operators](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . 174 [6.13.6 Build-in operators](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . . . 175 [6.14 Templates](#page-175-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 [6.14.0 General](#page-175-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 [6.14.1 Template parameters](#page-175-2) . . . . . . . . . . . . . . . . . . . . . . 176 [6.14.5 Template declarations](#page-178-0) . . . . . . . . . . . . . . . . . . . . . . 179 [6.14.6 Name resolution](#page-178-1) . . . . . . . . . . . . . . . . . . . . . . . . . 179 [6.14.7 Template instantiation and specialization](#page-178-2) . . . . . . . . . . . 179 [6.14.8 Function template specializations](#page-180-0) . . . . . . . . . . . . . . . 181 [6.15 Exception handling](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 183 [6.15.0 General](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 186 [6.15.1 Throwing an exception](#page-200-0) . . . . . . . . . . . . . . . . . . . . . 201 [6.15.2 Constructors and destructors](#page-210-0) . . . . . . . . . . . . . . . . . . 211 [6.15.3 Handling an exception](#page-214-0) . . . . . . . . . . . . . . . . . . . . . . 215 [6.15.4 Exception specifications](#page-224-0) . . . . . . . . . . . . . . . . . . . . . 225 [6.15.5 Special functions](#page-233-0) . . . . . . . . . . . . . . . . . . . . . . . . . 234 [6.16 Preprocessing directives](#page-240-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 241 [6.16.0 General](#page-240-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 241 [6.16.1 Conditional inclusion](#page-243-0) . . . . . . . . . . . . . . . . . . . . . . . 244 [6.16.2 Source file inclusion](#page-244-0) . . . . . . . . . . . . . . . . . . . . . . . 245 [6.16.3 Macro replacement](#page-246-0) . . . . . . . . . . . . . . . . . . . . . . . 247 [6.16.6 Error directive](#page-247-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 248 [6.16.7 Pragma directive](#page-248-0) . . . . . . . . . . . . . . . . . . . . . . . . . 249 [6.17 Library introduction - partial](#page-248-1) . . . . . . . . . . . . . . . . . . . . . . . . 249 [6.17.1 General](#page-248-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 249 [6.17.2 The C standard library](#page-250-0) . . . . . . . . . . . . . . . . . . . . . . 251 [6.17.3 Definitions](#page-251-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 252 [6.18 Language support library - partial](#page-252-0) . . . . . . . . . . . . . . . . . . . . . 253 [6.18.0 General](#page-252-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 253 [6.18.1 Types](#page-253-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 254

[7 References](#page-276-0) 277

[A Traceability to existing standards](#page-277-0) 278

[B Glossary](#page-365-0) 366

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

6 of 371

[A.1 Traceability to MISRA C++:2008](#page-277-1) . . . . . . . . . . . . . . . . . . . . . . 278 [A.2 Traceability to HIC++ v4.0](#page-296-0) . . . . . . . . . . . . . . . . . . . . . . . . . 297 [A.3 Traceability to JSF](#page-308-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 309 [A.4 Traceability to SEI CERT C++](#page-324-0) . . . . . . . . . . . . . . . . . . . . . . . 325 [A.5 Traceability to C++ Core Guidelines](#page-333-0) . . . . . . . . . . . . . . . . . . . . 334

[6.18.2 Implementation properties](#page-257-0) . . . . . . . . . . . . . . . . . . . 258 [6.18.5 Dynamic memory management](#page-258-0) . . . . . . . . . . . . . . . . 259 [6.18.9 Other runtime support](#page-267-0) . . . . . . . . . . . . . . . . . . . . . . 268 [6.19 Diagnostics library - partial](#page-271-0) . . . . . . . . . . . . . . . . . . . . . . . . . 272 [6.19.4 Error numbers](#page-271-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 272 [6.23 Containers library - partial](#page-271-2) . . . . . . . . . . . . . . . . . . . . . . . . . 272 [6.23.1 General](#page-271-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 272 [6.27 Input/output library - partial](#page-273-0) . . . . . . . . . . . . . . . . . . . . . . . . 274 [6.27.1 General](#page-273-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 274

See chapter 1. Background" in MISRA C++:2008, which is applicable for this document

This document specifies coding guidelines for the usage of the C++14 language as defined by ISO/IEC 14882:2014 [\[3\]](#page-276-1), in the safety-related and critical systems. The main application sector is automotive, but it can be used in other embedded application

This document is defined as an update of MISRA C++:2008 [\[6\]](#page-276-2). The rules that are adopted from MISRA C++ without modifications, are only referred in this document by ID and rule text, without repeating their complete contents. Therefore, MISRA C++:2008 is required prerequisite for the readers of this document. MISRA C++:2008 can be purchased over MISRA web store. The reference to the adopted MISRA C++:2008 rules is not considered as a reproduction of a part of MISRA C++:2008.

Most of the rules are automatically enforceable by static analysis. Some are partially enforceable or even non-enforceable and they need to be enforced by a manual code

Most of the rules are typical coding guidelines i.e. how to write code. However, for the sake of completeness and due to the fact that some rules are relaxed with respect to MISRA C+++:2008 (e.g. exceptions and dynamic memory is allowed), there are also some rules related to compiler toolchain and process-related rules concerning

This document is not about the style of code in a sense of naming conventions, layout or indentation. But as there are several C++ code examples, they need some form of style guide convention. Therefore, the code examples are written in a similar way like

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-6-0"></span>**1 Background**

as well.

sectors.

review.

7 of 371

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

<span id="page-7-1"></span>**2.1 Rationale for the production of AUTOSAR C++14**

writing this document. In the meantime, the market evolved, by:

1. substantial evolution/improvement of C++ language

<span id="page-7-0"></span>**2 The vision**

environments

Core Guidelines

on on MISRA and it specifies:

improvements)

8 of 371

3. several additional rules.

are not fully covered, security is not covered.

<span id="page-7-2"></span>**2.2 Objectives of AUTOSAR C++14**

3. availability of better compilers

allow to detect/handle errors earlier

main application sector is automotive, but it can be used in other embedded application

The AUTOSAR C++14 Coding Guidelines addresses high-end embedded microcontrollers that provide efficient and full C++14 language support, on 32 and 64 bit

For the ISO 26262 clauses allocated to software architecture, unit design and implementation, the document provides an interpretation of how these clauses apply

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

micro-controllers, using POSIX or similar operating systems.

sectors.

9 of 371

specifically to C++.

See also chapter "3. Scope" in MISRA C++:2008, which is applicable for this document

This document specifies coding guidelines for the usage of the C++14 language as defined by ISO/IEC 14882:2014 [\[3\]](#page-276-1), in the safety-related and critical environments, as an update of MISRA C++:2008. The main application sector is automotive, but it can

The document is built using the MISRA C++:2008 document structure, document logic and convention and formatting. Each rule is specified using the MISRA C++:2008

Several rules from MISRA C++:2008 were adopted without modifications. See [A.1](#page-277-1) for the comparison. The adopted MISRA rules are only referenced by ID and title, without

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

3. CERT C++ Coding Standard [\[9\]](#page-276-5)

4. C++ Core Guidelines [\[10\]](#page-276-6)

guidelines).

10 of 371

5. Google C++ Style Guide [\[11\]](#page-276-7)

<span id="page-9-1"></span>**3.1 Allowed features of C++ language**

67% of MISRA is adopted without modifications).

2. 131 rules are derived/based on existing C++ standards

1. Joint Strike Fighter Air Vehicle C++ Coding Standards [\[7\]](#page-276-3)

2. High Integrity C++ Coding Standard Version 4.0 [\[8\]](#page-276-4)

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

[6.1](#page-25-0) General

[6.2](#page-29-0) Lexical conventions

[6.4](#page-51-0) Standard Conversions

[6.3](#page-43-0) Basic Concepts

[6.5](#page-57-0) Expressions

[6.6](#page-87-1) Statements

[6.7](#page-95-0) Declaration

11 of 371

[6.0](#page-17-1) Language independent

AUTOSAR AP Release 17-03

**used:**

**Shall not be used:**

[6.8](#page-114-0) Declarators

[6.9](#page-124-0) Classes

[6.10](#page-129-0) Derived Classes

[6.11](#page-138-0) Member Access Control

[6.12](#page-141-1) Special Member Functions

[6.13](#page-166-0) Overloading

[6.14](#page-175-0) Templates

12 of 371

[6.15](#page-182-0) Exception Handling

[6.16](#page-240-0) Preprocessing Directives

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

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

In the current release, the following are known limitations:

1. The rule set for parallel computing is not provided

5. The traceability to ISO 26262 is not provided

related software) is not provided

2. The rule set for C++ standard libraries is only initial (incomplete)

4. The traceability to JSF, ISO CPP contains some non-analyzed rules

The limitations will be addressed in future versions of this document.

<span id="page-12-0"></span>**3.2 Limitations**

these topics.

13 of 371

See chapter "4. Using MISRA C++" in MISRA C++:2008, which is applicable for this

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-13-0"></span>**4 Using AUTOSAR C++14**

document as well.

14 of 371

The rules in this document are defined as a "delta" to MISRA C++:2008. Therefore,

• required: These are mandatory requirements placed on the code. C++ code that is claimed to conform to AUTOSAR C++14 shall comply with every "Required"

• advisory: These are requirements placed on the code that should normally be followed. However they do not have the mandatory status of "Required" rules. Note that the status of "Advisory" does not mean that these items can be ignored, but that they should be followed as far as is reasonably practical. Formal deviations are not necessary for "Advisory" rules, but may be raised if it

rule. Formal deviations must be raised where this is not the case.

<span id="page-14-4"></span>**5.1.3 Rule classification according to enforcement by static analysis**

The rules are classified according to enforcement by static code analysis tools:

• automated: These are rules that are automatically enforceable by means of static

• partially automated: These are the rules that can be supported by static code analysis, e.g. by heuristic or by covering some error scenarios, as a support for

• non-automated: These are the rules where the static analysis cannot provide any reasonable support by a static code analysis and they require other means, e.g.

Most of the rules are automatically enforceable by a static analysis. A static code analysis tool that claims a full compliance to this standard shall fully check all "enforceable static analysis" rules and it shall check the rules that are "partially

The compliance to all rules that are not "enforceable by static analysis" shall be ensured

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

enforceable by static analysis" to the extent that is possible/reasonable.

<span id="page-14-2"></span>**5.1.1 Rule classification according to compatibility with MISRA**

<span id="page-14-0"></span>**5 Introduction to the rules**

the rules are of two types from this perspective:

<span id="page-14-3"></span>**5.1.2 Rule classification according to obligation level**

The rules are classified according to obligation level:

is considered appropriate.

a manual code review.

manual code review or other tools.

by means of manual activities like review, analyses.

analysis.

15 of 371

<span id="page-14-1"></span>**5.1 Rule classification**

• implementation: These are the rules that apply to the implementation of the

• verification: These are the rules that apply to the verification activities (e.g. code

• toolchain: These are the rules that apply to the toolchain (preprocessor, compiler,

• infrastructure: These are the rules that apply to the operating system and the

The rules are organized in chapter [6,](#page-17-0) similar to the structure of ISO/IEC 14882:2014 document. In addition, rules that do not fit to this structure are defined in chapter [6.0.](#page-17-1)

Some rules contain an Exception section that lists one or more exceptional conditions under which the rule need not be followed. These exceptions effectively modify the

There are a few cases within this document where rules are partially overlapping

Firstly, this approach brings often more clarity and completeness. Secondly, it is because several redundant rules are reused from MISRA C++:2008. Third, it may be that the developer chooses to raise a deviation against one of the partially overlapping

For example, goto statement is prohibited by rule [A6-6-1](#page-93-0) and the usage of goto is restricted by rules [M6-6-1](#page-94-0) and [M6-6-2](#page-94-0) that are overlapping to [A6-6-1.](#page-93-0) So if the developer decides to deviate from [A6-6-1,](#page-93-0) they can still comply to [M6-6-1](#page-94-0) and [M6-6-2.](#page-94-0)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-15-0"></span>**5.1.4 Rule classification according to allocated target**

project (code and to software design and architecture).

Finally, the rules are classified according to the target:

review, analysis, testing).

linker, compiler libraries).

<span id="page-15-1"></span>**5.2 Organization of rules**

<span id="page-15-2"></span>**5.3 Exceptions to the rules**

<span id="page-15-3"></span>**5.4 Redundancy in the rules**

(redundant). This is intentional.

rules, but not against others.

hardware.

headline rule.

16 of 371

The individual rules are presented in the format similar to the format of MISRA

In this document release, references to C++ Language Standard are not provided.

While the majority of rules can be applied within a single translation unit, all rules shall

In general, the intent is that all the rules shall be applied to templates. However, some

Unless otherwise specified, all rules shall apply to implicitly-declared or implicitlydefined special member functions (e.g. default constructor, copy constructor, copy

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-16-0"></span>**5.5 Presentation of rules**

<span id="page-16-2"></span>**5.7 Scope of rules**

<span id="page-16-1"></span>**5.6 Understanding the issue references**

be applied with the widest possible interpretation.

rules are only meaningful for instantiated templates.

assignment operator and destructor).

C++:2008.

17 of 371

Note: A path can also be infeasible because of a call to constexpr function which returned value, known statically, will never fulfill the condition of a condition statement.

**A project shall not contain non-volatile POD variables having only one use.**

**A project shall not contain instances of non-volatile variables being given**

Known as a DU dataflow anomaly, this is a process whereby there is a data flow in which a variable is given a value that is not subsequently used. At best this is inefficient,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

This chapter contains the specification of AUTOSAR C++14 coding rules.

<span id="page-17-0"></span>**6 AUTOSAR C++14 coding rules**

**Rule M0-1-1 (required, implementation, automated)**

**Rule M0-1-2 (required, implementation, automated)**

**Rule M0-1-3 (required, implementation, automated)**

**Rule M0-1-4 (required, implementation, automated)**

**Rule M0-1-5 (required, implementation, automated) A project shall not contain unused type declarations.**

**Rule A0-1-1 (required, implementation, automated)**

**values that are not subsequently used.**

**A project shall not contain unused variables.**

**A project shall not contain unreachable code.**

**A project shall not contain infeasible paths.**

<span id="page-17-1"></span>**6.0 Language independent issues**

<span id="page-17-2"></span>**6.0.1 Unnecessary constructs**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**Rationale**

18 of 371

but may indicate a genuine problem. Often the presence of these constructs is due to

the wrong choice of statement aggregates such as loops.

Loop control variables (see Section 6.6.5) are exempt from this rule.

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

std::int32\_t fn3(std::int32\_t param) noexcept

// one of the branches

std::int32\_t fn4(std::int32\_t param) noexcept

//% \$Id: A0-1-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

std::uint8\_t fn1(std::uint8\_t param) noexcept

See: [DU-Anomaly](#page-368-0).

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

19 of 371

std::int32\_t x{param +

// but not used

std::int32\_t fn2() noexcept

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

{

{

}

{

 } else {

 } }

{

<span id="page-19-0"></span> } }

**See also**

**Rationale**

operators.

20 of 371

{

std::int32\_t x{param +

if (param > 20)

return x;

return 0;

void fn5() noexcept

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

The return value of a function call may be discarded by use of a static\_cast<void> cast,

so intentions of a programmer are explicitly stated.

<sup>11</sup> std::uint8\_t x = fn1(); // Compliant <sup>12</sup> fn1(); // Non-compliant

<sup>13</sup> static\_cast<void>(fn1()); // Compliant by exception

**Rule M0-1-8 (required, implementation, automated)**

**Rule M0-1-9 (required, implementation, automated)**

**Rule M0-1-10 (advisory, implementation, automated) Every defined function should be called at least once.**

<sup>17</sup> std::vector<std::int8\_t> v{0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5}; <sup>18</sup> std::unique(v.begin(), v.end()); // Non-compliant <sup>19</sup> v.erase(std::unique(v.begin(), v.end()), v.end()); // Compliant

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 0-1-7 The value returned by a function having a non-

• HIC++ v4.0 [\[8\]](#page-276-4): [17.5.1 Do not ignore the result of std::remove, std::remove\\_if or](http://www.codingstandard.com/section/17-5-algorithms-library/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void return type that is not an overloaded operator shall always be used.

**All functions with void return type shall have external side effect(s).**

<sup>1</sup> // \$Id: A0-1-2.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

**Exception**

**Example**

<sup>7</sup> return 0U;

<sup>9</sup> void fn2() noexcept

<sup>6</sup> {

<sup>8</sup> }

<sup>10</sup> {

<sup>14</sup> }

<sup>16</sup> {

<span id="page-20-0"></span><sup>20</sup> }

<sup>15</sup> void fn3()

**See also**

[std::unique.](http://www.codingstandard.com/section/17-5-algorithms-library/)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

21 of 371

**There shall be no dead code.**

<sup>2</sup> #include <algorithm> <sup>3</sup> #include <cstdint> <sup>4</sup> #include <vector>

<sup>5</sup> std::uint8\_t fn1() noexcept

Note: This rule enforces developers to statically and explicitly use every function in the source code. A function does not necessarily need to be called at run-time. Rule

Static functions or private class's methods that are not used may be symptomatic of a

This rule applies to all defined static and non-static methods declared in class's private

This rule enforces developers to statically and explicitly use every static function or private method of a class in the source code. A function does not necessarily need to

serious problems, such as poor software design or missing paths in flow control.

be called at run-time. Rule [M0-1-1](#page-17-2) detects all unreachable code occurrences.

Note that the statement applies to private struct's methods as well.

<sup>6</sup> static void f2() // Non-compliant, defined static function never used

<sup>1</sup> //% \$Id: A0-1-3.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<sup>13</sup> void m1(std::int32\_t i) // Compliant, method m1 is used

<sup>26</sup> // as protected

<sup>18</sup> std::int32\_t j) // Compliant, never used but declared

<sup>25</sup> void m1ProtectedImpl(std::int32\_t j) // Compliant, never used but declared

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[M0-1-1](#page-17-2) detects all unreachable code occurrences.

section and all defined static functions.

**Rationale**

**Example**

<sup>4</sup> { <sup>5</sup> }

<sup>7</sup> { <sup>8</sup> }

<sup>10</sup> {

<sup>9</sup> class C

<sup>11</sup> public:

<sup>14</sup> {

<sup>16</sup> }

<sup>20</sup> {

<sup>22</sup> }

<sup>27</sup> {

<sup>29</sup> }

<sup>24</sup> protected:

<sup>28</sup> x = j;

22 of 371

23

<sup>12</sup> C() : x(0) {}

<sup>17</sup> void m2(std::int32\_t i,

<sup>21</sup> x = (i > j) ? i : j;

<sup>19</sup> // as public

<sup>15</sup> x = i;

<sup>2</sup> #include <cstdint>

<sup>3</sup> static void f1() // Compliant

**Rule A0-1-3 (required, implementation, automated)**

**Every static function or private method of a class shall be used.**

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 0-1-10 required Every defined function shall be called

• HIC++ v4.0 [\[8\]](#page-276-4): 1.2.2 Ensure that no expression or sub-expression is redundant.

**There shall be no unused parameters (named or unnamed) in non-virtual**

**There shall be no unused parameters (named or unnamed) in the set of**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**parameters for a virtual function and all the functions that override it.**

<sup>34</sup> std::int32\_t j) // Non-compliant, private method never used

**Rule M0-1-11 (required, implementation, automated)**

**Rule M0-1-12 (required, implementation, automated)**

**Rule M0-2-1 (required, implementation, automated)**

**An object shall not be assigned to an overlapping object.**

30

<sup>31</sup> private:

<sup>36</sup> x = j;

<sup>35</sup> {

<sup>37</sup> } <sup>38</sup> };

<sup>41</sup> f1(); <sup>42</sup> C c; <sup>43</sup> c.m1(1); <sup>44</sup> return 0;

**See also**

**functions.**

<sup>40</sup> {

<span id="page-22-2"></span><sup>45</sup> }

<sup>32</sup> std::int32\_t x; <sup>33</sup> void m1PrivateImpl(

<sup>39</sup> int main(int, char\*\*)

at least once.

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-22-1"></span>**6.0.3 Runtime failures**

23 of 371

<span id="page-22-0"></span>**6.0.2 Storage**

**Minimization of run-time failures shall be ensured by the use of at least one of: (a) static analysis tools/techniques; (b) dynamic analysis tools/techniques; (c) explicit coding of checks to handle run-time faults.**

**If a function generates error information, then that error information shall be**

Note: Rule M0-3-2 does not cover exceptions due to different behavior. Exception

**Rule M0-3-1 (required, implementation/verification, non-automated)**

**Rule M0-3-2 (required, implementation, non-automated)**

**Rule M0-4-1 (required, implementation, non-automated)**

**Rule M0-4-2 (required, implementation, non-automated) Use of floating-point arithmetic shall be documented.**

**Rule A0-4-1 (required, infrastructure/toolchain, non-automated) Floating-point implementation shall comply with IEEE 754 standard.**

Floating-point arithmetic has a range of problems associated with it. Some of these can be overcome by using an implementation that conforms to IEEE 754 (IEEE Standard

Note that the rule implies that toolchain, hardware, C++ Standard Library and C++ built-in types (i.e. float, double) will provide full compliance to IEEE 754 standard in

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Use of scaled-integer or fixed-point arithmetic shall be documented.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

for Floating-Point Arithmetic).

Also, see: [A0-4-2.](#page-24-0)

**Example**

24 of 371

order to use floating-points in the project.

**Rationale**

<span id="page-23-0"></span>**6.0.4 Arithmetic**

handling is described in chapter [6.15.](#page-182-0)

**tested.**

<sup>1</sup> //% \$Id: A0-4-1.cpp 271389 2017-03-21 14:41:05Z piotr.tanski \$

<sup>5</sup> "Type float does not comply with IEEE 754 single precision format");

<sup>8</sup> "Type float does not comply with IEEE 754 single precision format");

<sup>12</sup> "type double does not comply with IEEE 754 double precision format");

<sup>15</sup> "Type double does not comply with IEEE 754 double precision format");

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 0-4-3 Floating-point implementations shall comply

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 146 Floating point implementations shall

The width of long double type, and therefore width of the significand, is implementation-

• 64 bits, as the C++14 Language Standard allows long double to provide at least

• 80 bits, as the IEEE 754 standard allows extended precision formats (see:

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• 128 bits, as the IEEE 754 standard defines quadruple precision format

<sup>4</sup> std::numeric\_limits<float>::is\_iec559,

<sup>7</sup> std::numeric\_limits<float>::digits == 24,

<sup>11</sup> std::numeric\_limits<double>::is\_iec559,

<span id="page-24-0"></span><sup>14</sup> std::numeric\_limits<double>::digits == 53,

with a defined floating-point standard.

**Type long double shall not be used.**

The width of long double type can be either:

as much precision as type double does, or

<sup>1</sup> //% \$Id: A0-4-2.cpp 270021 2017-03-09 15:30:37Z piotr.tanski \$

[Extended-Precision-Format](#page-368-1)), or

<sup>4</sup> float f1{0.1F}; // Compliant <sup>5</sup> double f2{0.1}; // Compliant <sup>6</sup> long double f3{0.1L}; // Non-compliant

comply with a defined floating point standard.

**Rule A0-4-2 (required, implementation, automated)**

<sup>2</sup> #include <limits> <sup>3</sup> static\_assert(

<sup>6</sup> static\_assert(

<sup>10</sup> static\_assert(

<sup>13</sup> static\_assert(

**See also**

**Rationale**

defined.

**Example**

**See also**

25 of 371

<sup>3</sup> {

<span id="page-24-1"></span><sup>7</sup> }

<sup>2</sup> void fn() noexcept

9

**The implementations in the chosen compiler shall strictly comply with the**

It is important to determine whether implementations provided by the chosen compiler

Since ISO/IEC 14882:2014 C++ Language Standard the integer division and modulo operator results are no longer implementation-defined. "If both operands are nonnegative then the remainder is nonnegative; if not, the sign of the remainder is implementation-defined." from ISO/IEC 14882:2003 is no longer present in the standard since ISO/IEC 14882:2011. Note that this rule also covers modulo operator

Deducing a type of an auto variable initialized using ={} with a single element can be implemented in non-standard way on some compilers. The deduced type of such initialization should be of the variable type according to C++14 Language Standard, while C++17 Language Standard defines that it should be of an std::initializer\_list.

Other features provided by the chosen compiler also should follow the ISO/IEC

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 1-0-3 The implementation of integer division in the

**All code shall conform to ISO/IEC 14882:2014 - Programming Language C++**

The current version of the C++ language is as defined by the ISO International Standard ISO/IEC 14822:2014(E) "Information technology - Programming languages -

The C++14 is the improved version of the C++11. It is also "the state of the art" of C++

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• none

**Rationale**

**Example**

**See also**

<span id="page-25-0"></span>**6.1 General**

<span id="page-25-1"></span>**6.1.1 Scope**

**Rationale**

C++".

26 of 371

**Rule A0-4-3 (required, toolchain, automated)**

strictly follow the ISO/IEC 14882:2014 C++ Language Standard.

chosen compiler shall be determined and documented.

**Rule A1-1-1 (required, implementation, automated)**

development that is required by ISO 26262 standard [\[5\]](#page-276-8).

**and shall not use deprecated features.**

**C++14 Language Standard.**

as it is defined in terms of integer division.

14882:2014 C++ Language Standard.

Any reference in this document to "C++ Language Standard" refers to the ISO/IEC

Note that all of the deprecated features of C++ Language Standard are defined in ISO/IEC 14882:2014 - Programming Language C++ Annexes C "Compatibility" and D

<sup>1</sup> //% \$Id: A1-1-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>8</sup> // \_\_try // Non-compliant - \_\_try is a part of Visual Studio extension <sup>9</sup> try // Compliant - try keyword is a part of C++ Language Standard

<sup>15</sup> // \_\_finally // Non-compliant - \_\_finally is a part of Visual Studio

<sup>19</sup> // finally block, only try and catch blocks

C++ Standard Incorporating Technical Corrigendum 1"

**Rule M1-0-2 (required, implementation, non-automated)**

• HIC++ v4.0 [\[8\]](#page-276-4): [1.3.4 Do not use deprecated STL library features.](http://www.codingstandard.com/rule/1-3-4-do-not-use-deprecated-stl-library-features/)

<sup>18</sup> std::exception&) // Compliant - C++ Language Standard does not define

• MISRA C++ 2008 [\[6\]](#page-276-2): 1-0-1 All code shall conform to ISO/IEC 14882:2003 "The

• JSF December 2005 [\[7\]](#page-276-3): 4.4.1 All code shall conform to ISO/IEC 14882:2002(E)

• HIC++ v4.0 [\[8\]](#page-276-4): [1.1.1 Ensure that code complies with the 2011 ISO C++](http://www.codingstandard.com/section/1-1-implementation-compliance/)

**Multiple compilers shall only be used if they have a common, defined**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

14822:2014 standard.

"Compatibility features".

<sup>6</sup> std::int32\_t\* a = nullptr;

<sup>11</sup> a = new std::int32\_t[i];

**Example**

<sup>5</sup> {

<sup>10</sup> {

<sup>13</sup> }

<sup>20</sup> {

<span id="page-26-0"></span><sup>23</sup> } <sup>24</sup> }

**See also**

**interface.**

27 of 371

<sup>12</sup> // ...

<sup>16</sup> // extension <sup>17</sup> catch (

<sup>21</sup> delete[] a; <sup>22</sup> a = nullptr;

standard C++.

See MISRA C++ 2008 [\[6\]](#page-276-2)

[Language Standard.](http://www.codingstandard.com/section/1-1-implementation-compliance/)

7

14

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept> <sup>4</sup> void f(std::int32\_t i)

**A warning level of the compilation process shall be set in compliance with**

If compiler enables the high warning level, then it is able to generate useful warning messages that point out potential run-time problems during compilation time. The

Also, note that enabling the highest compiler warning level may produce numerous useless messages during compile time. It is important that the valid warning level for

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 218 Compiler warning levels will be set in

**An optimization option that disregards strict standard compliance shall not**

Enabling optimizations that disregard compliance with the C++ Language Standard may create an output program that should strictly comply to the standard no longer

**When using a compiler toolchain (including preprocessor, compiler itself, linker, C++ standard libraries) in safety-related software, the tool confidence level (TCL) shall be determined. In case of TCL2 or TCL3, the compiler shall undergo a "Qualification of a software tool", as per ISO 26262-8.11.4.6 [\[5\]](#page-276-8).**

Vulnerabilities and errors in the compiler toolchain impact the binary that is built.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

information can be used to resolve certain errors before they occur at run-time.

**Rule A1-1-2 (required, toolchain, non-automated)**

Note that it is common practice to turn warnings into errors.

**Rule A1-1-3 (required, implementation, automated)**

**Rule A1-2-1 (required, implementation, non-automated)**

the specific compiler is established in the project.

compliance with project policies.

**be turned on in the chosen compiler.**

**project policies.**

**Rationale**

**See also**

**Rationale**

valid.

**See also**

**Rationale**

28 of 371

• none

<span id="page-27-0"></span>**6.1.2 Normative references**

The following mechanisms could help to increase the Tool error Detection (TD) and

1. Achievement of MC/DC code coverage on generated project assembly code

2. Diverse implementation of safety requirements at software or even at system level

5. Extensive testing (e.g. equivalence class testing, boundary value testing), testing

Note that in most automotive applications, the compiler is evaluated TCL3 or TCL2. In case of TCL2 or TCL3, the following are typically performed (by compiler vendor or by

2. Validation of the software tool, by performing automatic compiler tests that are

Code metrics that concern i.a. project's structure, function's complexity and size of a source code shall be defined at the project level. It is also important to determine valid

• HIC++ v4.0 [\[8\]](#page-276-4): [8.3.1 Do not write functions with an excessive McCabe](http://www.codingstandard.com/rule/8-3-1-do-not-write-functions-with-an-excessive-mccabe-cyclomatic-complexity/)

• HIC++ v4.0 [\[8\]](#page-276-4): [8.3.2 Do not write functions with a high static program path count.](http://www.codingstandard.com/rule/8-3-2-do-not-write-functions-with-a-high-static-program-path-count/)

• HIC++ v4.0 [\[8\]](#page-276-4): [8.2.2 Do not declare functions with an excessive number of](http://www.codingstandard.com/rule/8-2-2-do-not-declare-functions-with-an-excessive-number-of-parameters/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

thus allowing to reduce the Tool Confidence Level:

4. Diversity at the level of operating system

1. Evaluation of the tool development process

derived from the C++ language specification

3. Usage of diverse compilers or compilation options

at several levels (e.g. unit testing, integration testing)

• ISO 26262-8 [\[5\]](#page-276-8): 11 Confidence in the use of software tools.

**Rule A1-4-1 (required, implementation, non-automated) Code metrics and their valid boundaries shall be defined.**

boundaries for each metric to define objectives of the measurement.

(e.g. two micro-controllers)

a project), see table 4 in ISO 26262-8:

<span id="page-28-0"></span>**6.1.4 Implementation compliance**

[Cyclomatic Complexity.](http://www.codingstandard.com/rule/8-3-1-do-not-write-functions-with-an-excessive-mccabe-cyclomatic-complexity/)

[parameters.](http://www.codingstandard.com/rule/8-2-2-do-not-declare-functions-with-an-excessive-number-of-parameters/)

**Example**

**See also**

**Rationale**

**See also**

29 of 371

Source code metrics needs to be measured for the project and comply with defined boundaries. This gives valuable information whether the source code is complex,

**Only those characters specified in the C++ Language Standard basic source**

"The basic source character set consists of 96 characters: the space character, the control characters representing horizontal tab, vertical tab, form feed, and new-line, plus the following 91 graphical characters: a b c d e f g h i j k l m n o p q r s t u v w x y z A B C D E F G H I J K L M N O P Q R S T U V W X Y Z 0 1 2 3 4 5 6 7 8 9 \_ { } [ ] # (

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A1-4-2 (required, implementation, non-automated)**

**Rule A2-2-1 (required, implementation, automated)**

It is permitted to use other characters inside the text of a wide string.

<sup>1</sup> // \$Id: A2-2-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>6</sup> // std::int32\_t £\_value = 10; // Non-compliant

<sup>8</sup> // Variable sum stores £ pounds // Non-compliant

**character set shall be used in the source code.**

**Rationale**

**See also**

**Rationale**

**Exception**

**Example**

**See also**

30 of 371

<sup>4</sup> {

<sup>9</sup> }

<sup>2</sup> #include <cstdint> <sup>3</sup> void fn() noexcept

• none

maintainable and efficient.

<span id="page-29-0"></span>**6.2 Lexical conventions**

) < > % : ; . ? \* + - / ^ & | ~ ! =, \ " '

<sup>5</sup> std::int32\_t sum = 0; // Compliant

<sup>7</sup> // sum += £\_value; // Non-compliant

" [C++ Language Standard [\[3\]](#page-276-1)]

<span id="page-29-1"></span>**6.2.3 Character sets**

**All code shall comply with defined boundaries of code metrics.**

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 9: Only those characters specified in the C++

Trigraphs are denoted to be a sequence of 2 question marks followed by a specified third character (e.g. ??' represents a ~character. They can cause accidental confusion

<sup>5</sup> std::cout << "Enter date ??/??/??"; // Non-compliant, ??/??/?? becomes \\??

• MISRA C++2008: Rule 2-3-1 (Required) Trigraphs shall not be used.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 11 Trigraphs will not be used.

• HIC++ v4.0 [\[8\]](#page-276-4): 2.2.1 Do not use digraphs or trigraphs.

**Rule A2-6-1 (required, implementation, automated)**

The use of digraphs may not meet developer expectations.

<sup>6</sup> // after trigraph translation

basic source character set will be used.

**Rule A2-5-1 (required, implementation, automated)**

The Trigraphs are: ??=, ??/, ??', ??(, ??), ??!, ??<, ??>, ??-.

<sup>1</sup> //% \$Id: A2-5-1.cpp 270728 2017-03-16 10:38:20Z piotr.tanski \$

<sup>10</sup> std::cout << "Enter date dd/mm/yy"; // Compliant

<span id="page-30-0"></span>**6.2.5 Trigraph sequences**

**Rationale**

**Example**

<sup>3</sup> void fn1()

<sup>8</sup> void fn2()

**See also**

**Rationale**

**Example**

31 of 371

<span id="page-30-1"></span>**6.2.6 Alternative tokens**

**Digraphs shall not be used.**

The digraphs are: <%, %>, <:, :>, %:, %:%:.

<sup>4</sup> {

<sup>7</sup> }

<sup>9</sup> {

<sup>11</sup> }

<sup>2</sup> #include <iostream>

**Trigraphs shall not be used.**

with other uses of two question marks.

<sup>1</sup> //% \$Id: A2-6-1.cpp 266557 2017-02-07 13:08:19Z piotr.tanski \$

<sup>11</sup> void fn2(A\* a[10]) // Compliant, equivalent to the above

• MISRA C++ 2008 [\[6\]](#page-276-2): advisory 2-5-1 Digraphs should not be used.

**The character \ shall not occur as a last character of a C++ comment.**

If the last character in a single-line C++ comment is \, then the comment will continue in the next line. This may lead to sections of code that are unexpectedly commented

• HIC++ v4.0 [\[8\]](#page-276-4): 2.2.1 Do not use digraphs or trigraphs.

**Rule A2-8-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A2-8-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

character occurrence in the end of C++ comment

<sup>6</sup> // Incrementing idx before the loop starts // Requirement X.X.X \\

<sup>7</sup> ++idx; // Non-compliant - ++idx was unexpectedly commented-out because of \

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• JSF December 2005 [\[7\]](#page-276-3): 4.4.1 AV Rule 12 The following digraphs will not be

<sup>7</sup> // void fn1(A\* a<:10:>) // Non-compliant

<sup>2</sup> class A

<sup>4</sup> public:

<sup>5</sup> void f2() {}

<sup>9</sup> // a<:0:>->f2();

<sup>13</sup> a[0]->f2();

used.

<span id="page-31-0"></span>**6.2.8 Comments**

**Rationale**

**Example**

<sup>2</sup> #include <cstdint> <sup>3</sup> void fn() noexcept

<sup>5</sup> std::int8\_t idx = 0;

<sup>9</sup> constexpr std::int8\_t limit = 10;

<sup>10</sup> for (; idx <= limit; ++idx)

out.

<sup>4</sup> {

8

<sup>11</sup> {

<sup>13</sup> }

<sup>12</sup> // ...

32 of 371

**See also**

<sup>3</sup> {

<sup>6</sup> };

<sup>8</sup> // <%

<sup>10</sup> // %>

<sup>12</sup> {

<sup>14</sup> }

Comments, using both C-style and C++ comments, should only be used to explain aspect of the source code. Code that is commented-out may become out of date,

Additionally, C-style comment markers do not support nesting, and for this purpose

Note that the code that is a part of a comment (e.g. for clarification of the usage of the function, for specifying function behavior) does not violate this rule. As it is not possible to determine if a commented block is a textual comment, a code example or a commented-out piece of code, this rule is not enforceable by static analysis tools.

<sup>8</sup> // \*/ // Non-compliant - C-style comments nesting is not supported,

<sup>18</sup> // ++i; // Incrementing the variable i // Non-compliant - code should not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A2-8-2 (required, implementation, non-automated)**

**Sections of code shall not be "commented out".**

which may lead to confusion while maintaining the code.

<sup>1</sup> // \$Id: A2-8-2.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>7</sup> // \* ++i; /\* incrementing the variable i \*/

commenting out code is dangerous, see: [A2-8-4.](#page-34-0)

<span id="page-32-0"></span><sup>14</sup> }

**See also**

**Rationale**

**Example**

<sup>6</sup> // /\*

<sup>12</sup> // ...

<sup>22</sup> // ...

33 of 371

<sup>25</sup> void fn3() noexcept

<sup>27</sup> std::int32\_t i = 0;

<sup>15</sup> void fn2() noexcept

<sup>17</sup> std::int32\_t i = 0;

<sup>19</sup> // be commented-out <sup>20</sup> for (; i < 10; ++i)

<sup>4</sup> {

<sup>11</sup> {

<sup>13</sup> } <sup>14</sup> }

<sup>21</sup> {

<sup>23</sup> } <sup>24</sup> }

<sup>26</sup> {

<sup>16</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> void fn1() noexcept

<sup>5</sup> std::int32\_t i = 0;

<sup>10</sup> for (; i < 10; ++i)

<sup>9</sup> // compilation error

• none

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 2-7-2 Sections of code shall not be "commented out"

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 2-7-3 Sections of code should not be "commented

**All declarations of "user-defined" types, static and non-static data members, functions and methods shall be preceded by documentation using "///"**

This is compatible with the C++ standard library documentation. This forces a programmer to provide a clarification for defined types and its data members responsibilities, methods and functions usage, their inputs and outputs specification (e.g. memory management, ownership, valid boundaries), and exceptions that could

Note that the documentation style is also supported by external tools, e.g. doxygen.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>28</sup> ++i; // Incrementing the variable i using ++i syntax // Compliant - code

<sup>29</sup> // is not commented-out, but ++i occurs in a

**Rule A2-8-3 (required, implementation, automated)**

Every declaration needs to provide a proper documentation.

<sup>1</sup> //% \$Id: A2-8-3.hpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<sup>4</sup> void f1(std::int32\_t) noexcept; // Non-compliant documentation

<sup>13</sup> /// @throw std::runtime\_error conditions to runtime\_error occur

<sup>7</sup> std::int32\_t input2); // Non-compliant documentation

<sup>30</sup> // comment too <sup>31</sup> for (; i < 10; ++i)

using C-style comments.

out" using C++ comments.

**comments and "@tag" tags.**

<sup>6</sup> std::int32\_t f2(std::int16\_t input1,

<sup>15</sup> /// @return return value description

<sup>11</sup> /// @param input1 input1 parameter description <sup>12</sup> /// @param input2 input2 parameter description

<sup>9</sup> /// @brief Function description

<sup>32</sup> {

<span id="page-33-0"></span><sup>34</sup> } <sup>35</sup> }

<sup>33</sup> // ...

**See also**

**Rationale**

be thrown.

**Example**

3

5

8

<sup>10</sup> ///

<sup>14</sup> ///

<sup>16</sup> std::int32\_t f3(

34 of 371

<sup>2</sup> #include <cstdint>

std::int16\_t input2) noexcept(false); // Compliant documentation

C(std::int32\_t input1, float input2) : x(input1), y(input2) {}

std::int16\_t input1,

 /// @brief Class responsibility class C // Compliant documentation

/// @brief Constructor description

/// @brief Method description

/// @return return value descrption

/// @brief Data member descpription

/// @brief Data member descpription

**C-style comments shall not be used.**

 /// @param input1 input1 parameter description /// @param input2 input2 parameter description

std::int const\* getX() const noexcept { return &x; }

**Rule A2-8-4 (required, implementation, automated)**

// \$Id: A2-8-4.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

// Introduces x of type std::int16\_t // Compliant

C-style comment delimiters /\* ... \*/are not supposed to be used as they make the source code less readable and introduce errors when nesting a C-style comment in

// std::int16\_t x = 0; // commented out temporarily, type too small //

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-34-0"></span>};

{

public:

///

///

private:

float y;

**See also**

**Rationale**

**Example**

{

{

{

35 of 371

the C-style comment.

std::int32\_t x = 0;

void fn(bool b1, bool b2) noexcept

#include <cstdint>

 // Compliant if (b1)

if (b2)

• none

std::int32\_t x;

<sup>14</sup> \* Do something special here // Non-compliant

<sup>22</sup> // /\* TODO: should we do something? \*/ // Non-compliant - compilation

• HIC++ v4.0 [\[8\]](#page-276-4): [2.3.1 Do not use the C comment delimiters /\\* ... \\*/.](http://www.codingstandard.com/rule/2-3-1-do-not-use-the-c-comment-delimiters/)

**Rule A2-9-1 (required, implementation, automated)**

makes include-directives and project view more readable.

**Rule M2-10-1 (required, implementation, automated)**

**Different identifiers shall be typographically unambiguous.**

• MISRA C++ 2008 [\[6\]](#page-276-2): 2-7-1 The character sequence /\* shall not be used within a

**A header file name shall be identical to a type name declared in it if it declares**

Naming a header file with a name of a type (e.g. a struct, a class, etc.) declared in it

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>19</sup> // /\* disable this code temporarily

C-style comment.

<span id="page-35-0"></span>**6.2.9 Header names**

<sup>13</sup> /\*

<sup>15</sup> \*/

<sup>20</sup> // if (b1)

<sup>23</sup> // error <sup>24</sup> // } <sup>25</sup> // \*/

**See also**

**a type.**

**Rationale**

**See also**

36 of 371

• none

<span id="page-35-1"></span>**6.2.11 Identifiers**

See MISRA C++ 2008 [\[6\]](#page-276-2)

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

**Rule A2-11-1 (required, implementation, automated)**

• Identifiers that have block scope have a more inner scope.

• Successive, nested blocks, introduce more inner scopes.

<sup>1</sup> //% \$Id: A2-11-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>6</sup> std::int32\_t sum; // Non-compliant, hides sum in outer scope

<sup>10</sup> std::int32\_t sum; // Compliant, does not hide sum in outer scope

<sup>14</sup> std::int32\_t sum; // Compliant, does not hide sum in outer scope

containing namespace does not violate the rule.

of a captured variable does not violate the rule.

**in an outer scope.**

defined as follows:

using fully-qualified id.

**Exception**

**Example**

<sup>4</sup> namespace

<sup>8</sup> class C1

<sup>12</sup> namespace n1

<sup>18</sup> void f2()

37 of 371

<sup>16</sup> std::int32\_t idx; <sup>17</sup> void f1(std::int32\_t);

<sup>20</sup> std::int32\_t max = 5;

<sup>22</sup> for (std::int32\_t idx = 0; idx < max;

<sup>5</sup> {

<sup>7</sup> }

<sup>9</sup> {

<sup>11</sup> };

<sup>13</sup> {

<sup>15</sup> }

<sup>19</sup> {

21

<sup>2</sup> #include <cstdint> <sup>3</sup> std::int32\_t sum = 0;

**Rationale**

<sup>23</sup> ++idx) // Non-compliant, hides idx in outer scope

<sup>26</sup> ++idx) // Non-compliant, hides idx in outer scope

<sup>37</sup> 10; // Compliant - j was not captured, so it does not hide

not hide an identifier declared in an outer scope.

• HIC++ v4.0 [\[8\]](#page-276-4): 3.1.1 Do not hide declarations.

**Rule M2-10-3 (required, implementation, automated)**

**Rule A2-11-2 (required, implementation, automated)**

<sup>1</sup> //% \$Id: A2-11-2.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

**A "using" name shall be a unique identifier within a namespace.**

• MISRA C++ 2008 [\[6\]](#page-276-2): required 2-10-2 Identifiers declared in an inner scope shall

• JSF December 2005 [\[7\]](#page-276-3): 4.15 AV Rule 135 Identifiers in an inner scope shall not use the same name as an identifier in an outer scope, and therefore hide that

**A typedef name (including qualification, if any) shall be a unique identifier.**

Reusing a using name either as another using name or for any other purpose may lead to developer confusion. The same using shall not be duplicated anywhere within

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>25</sup> for (std::int32\_t idx = 0; idx < max;

<sup>24</sup> {

<sup>27</sup> { <sup>28</sup> } <sup>29</sup> } <sup>30</sup> }

<sup>31</sup> void f3()

<span id="page-37-0"></span><sup>40</sup> }; <sup>41</sup> }

**See also**

**Rationale**

**Example**

<sup>3</sup> namespace n1

38 of 371

<sup>4</sup> {

a namespace.

<sup>2</sup> #include <cstdint>

 std::int32\_t i = 0; std::int32\_t j = 0; auto lambda = [i]() { std::int32\_t j =

<sup>39</sup> return i + j;

identifier.

See MISRA C++ 2008 [\[6\]](#page-276-2)

<sup>38</sup> // j in outer scope

<sup>32</sup> {

<sup>9</sup> void (\*)(void); // Non-compliant, reuses func identifier declared

<sup>16</sup> std::int32\_t); // Compliant, reuses func identifier but

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 2-10-3 (Required) A typedef name (including

• JSF December 2005 [\[7\]](#page-276-3): 4.15 AV Rule 135 Identifiers in an inner scope shall not use the same name as an identifier in an outer scope, and therefore hide that

• HIC++ v4.0 [\[8\]](#page-276-4): 2.4.1 Ensure that each identifier is distinct from any other visible

**A "user-defined" type name shall be a unique identifier within a namespace.**

Reusing a user-defined type name, either as another type or for any other purpose, may lead to developer confusion. The user-defined type name shall not be duplicated anywhere in the project, even if the declaration is identical. The term user-defined type

• MISRA C++ 2008 [\[6\]](#page-276-2): required 2-10-4 A class, union or enum name (including

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

is defined as follows: - class - struct - union - enumeration - typedef / using

<span id="page-38-1"></span><sup>7</sup> // enum class Type : std::int8\_t { }; // Non-compliant, Type name reused

<sup>1</sup> //% \$Id: A2-11-3.cpp 272338 2017-03-28 08:15:01Z piotr.tanski \$

<sup>6</sup> // struct Type { }; // Non-compliant, Type name reused

qualification, if any) shall be a unique identifier.

<span id="page-38-0"></span><sup>17</sup> // in another namespace

qualification, if any) shall be a unique identifier.

**Rule A2-11-3 (required, implementation, automated)**

<sup>5</sup> using func = void (\*)(std::int32\_t, std::int32\_t);

<sup>10</sup> // in the same namespace

<sup>15</sup> using func = void (\*)(std::int32\_t,

<sup>6</sup> void f1()

<sup>13</sup> namespace n2

**See also**

identifier.

identifier

**Rationale**

**Example**

<sup>3</sup> class Type

**See also**

39 of 371

<sup>4</sup> { <sup>5</sup> };

<sup>2</sup> #include <cstdint>

<sup>8</sup> using func =

<sup>7</sup> {

<sup>11</sup> } <sup>12</sup> }

<sup>14</sup> {

<sup>18</sup> }

• JSF December 2005 [\[7\]](#page-276-3): 4.15 AV Rule 135 Identifiers in an inner scope shall not use the same name as an identifier in an outer scope, and therefore hide that

• HIC++ v4.0 [\[8\]](#page-276-4): 2.4.1 Ensure that each identifier is distinct from any other visible

**The identifier name of a non-member object with static storage duration or**

No identifier with static storage duration should be re-used in the same namespace

This may lead to the developer or development tool confusing the identifier with another

<sup>12</sup> // static std::int32\_t globalvariable = 0; // Non-compliant - identifier reused

• MISRA C++ 2008 [\[6\]](#page-276-2): advisory 2-10-5 The identifier name of a non-member

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

object or function with static storage duration should not be reused.

**Rule A2-11-4 (required, implementation, automated)**

**static function shall not be reused within a namespace.**

<sup>1</sup> //% \$Id: A2-11-4.cpp 272338 2017-03-28 08:15:01Z piotr.tanski \$

<sup>18</sup> 0; // Compliant - identifier reused, but in another namespace

<sup>23</sup> 0; // Compliant - identifier reused, but in another namespace

identifier.

identifier

across any source files in the project.

<sup>6</sup> static std::int32\_t globalvariable = 0;

<sup>13</sup> // in ns1 namespace in f1.cpp

<sup>17</sup> static std::int32\_t globalvariable =

<sup>22</sup> static std::int32\_t globalvariable =

**Rationale**

one.

**Example**

<sup>3</sup> // f1.cpp <sup>4</sup> namespace ns1

<sup>9</sup> // f2.cpp <sup>10</sup> namespace ns1

<sup>15</sup> namespace ns2

<sup>21</sup> // f3.cpp

**See also**

40 of 371

<sup>5</sup> {

<sup>7</sup> } 8

<sup>11</sup> {

<sup>14</sup> }

<sup>16</sup> {

<sup>19</sup> } 20

<sup>2</sup> #include <cstdint>

**An identifier name of a non-member object or function with static storage**

Regardless of scope, no identifier with static storage duration should be re-used across any source files in the project. This includes objects or functions with external linkage and any objects or functions with static storage class specifier. While the compiler can understand this, the possibility exists for the developer or development tool to

**Rule A2-11-5 (advisory, implementation, automated)**

incorrectly associate unrelated variables with the same name.

<sup>1</sup> //% \$Id: A2-11-5.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

<sup>8</sup> static std::int32\_t filevariable = 5; // Compliant - identifier not reused

<sup>14</sup> // static std::int32\_t globalvariable = 0; // Non-compliant - identifier reused <sup>15</sup> static std::int16\_t modulevariable = 10; // Compliant - identifier not reused

<span id="page-40-1"></span><sup>21</sup> static void globalfunction(); // Non-compliant - identifier reused <sup>22</sup> static std::int16\_t modulevariable2 = 15; // Non-compliant - identifier reused

object or function with static storage duration should not be reused.

**Rule M2-10-6 (required, implementation, automated)**

• MISRA C++ 2008 [\[6\]](#page-276-2): advisory 2-10-5 The identifier name of a non-member

**If an identifier refers to a type, it shall not also refer to an object or a function**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**duration should not be reused.**

<sup>6</sup> static std::int32\_t globalvariable = 0;

<sup>19</sup> static std::int16\_t modulevariable2 = 20;

<sup>9</sup> static void globalfunction();

**Rationale**

**Example**

<sup>3</sup> // f1.cpp <sup>4</sup> namespace n\_s1

<sup>11</sup> // f2.cpp <sup>12</sup> namespace n\_s1

<sup>17</sup> namespace n\_s2

**See also**

**in the same scope.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-40-0"></span>**6.2.14 Literals**

41 of 371

<sup>5</sup> {

<sup>7</sup> }

10

<sup>13</sup> {

<sup>16</sup> }

<sup>18</sup> {

<sup>20</sup> }

<sup>2</sup> #include <cstdint>

**Only those escape sequences that are defined in ISO/IEC 14882:2014 shall**

The use of an undefined escape sequence leads to undefined behavior. The defined escape sequences (ISO/IEC 14882:2014) are: \', \", \?, \\, \a, \b, \f, \n, \r, \t, \v, \<Octal

• MISRA C++ 2008 [\[6\]](#page-276-2): required 2-13-1 Only those escape sequences that are

**Octal constants (other than zero) and octal escape sequences (other than**

**A "U" suffix shall be applied to all octal or hexadecimal integer literals of**

**String literals with different encoding prefixes shall not be concatenated.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Concatenation of wide and narrow string literals leads to undefined behavior.

**Rule A2-14-1 (required, implementation, automated)**

Number>, \x<Hexadecimal Number>, \U<Unicode Character Name>

<sup>1</sup> //% \$Id: A2-14-1.cpp 266557 2017-02-07 13:08:19Z piotr.tanski \$

<sup>5</sup> const std::string a = "\k"; // Non-compliant <sup>6</sup> const std::string b = "\n"; // Compliant <sup>7</sup> const std::string c = "\U0001f34c"; // Compliant

defined in ISO/IEC14882:2003 shall be used.

**Rule M2-13-2 (required, implementation, automated)**

**Rule M2-13-3 (required, implementation, automated)**

**Rule M2-13-4 (required, implementation, automated)**

**Rule A2-14-2 (required, implementation, automated)**

**Literal suffixes shall be upper case.**

**be used.**

**Rationale**

**Example**

<sup>3</sup> void f()

**See also**

**"\0" ) shall not be used.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**Rationale**

42 of 371

**unsigned type.**

<sup>4</sup> {

<span id="page-41-0"></span><sup>8</sup> }

<sup>2</sup> #include <string>

"In translation phase 6 (2.2), adjacent string-literals are concatenated. If both stringliterals have the same encoding-prefix, the resulting concatenated string literal has that encoding-prefix. If one string-literal has no encoding-prefix, it is treated as a string-literal of the same encoding-prefix as the other operand. If a UTF-8 string literal token is adjacent to a wide string literal token, the program is ill-formed. Any other concatenations are conditionally-supported with implementation-defined behavior. [ Note: This concatenation is an interpretation, not a conversion. Because the interpretation happens in translation phase 6 (after each character from a literal has been translated into a value from the appropriate character set), a string-literal's initial rawness has no effect on the interpretation or well-formedness of the concatenation.

-end note ]" [C++14 Language Standard] [\[3\]](#page-276-1)

<sup>1</sup> //% \$Id: A2-14-2.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>5</sup> u"World"; // Compliant, "u" stands for char16\_t type

<sup>9</sup> U"World"; // Compliant, "U" stands for char32\_t type

<sup>13</sup> L"World"; // Compliant, "L" stands for wchar\_t type - violates A2-14-3

<sup>28</sup> // wchar\_t mixed1[] = u"Hello" L"World"; // Non-compliant - compilation error

<sup>30</sup> // char32\_t mixed2[] = u"Hello" U"World"; // Non-compliant - compilation error

• MISRA C++ 2008 [\[6\]](#page-276-2): required 2-13-5 Narrow and wide string literals shall not be

• HIC++ v4.0 [\[8\]](#page-276-4): 2.5.1 Do not concatenate strings with different encoding prefixes

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

**Example**

<sup>4</sup> u"Hello"

<sup>8</sup> U"Hello"

<sup>12</sup> L"Hello"

<sup>17</sup> "Hello"

<sup>21</sup> "Hello"

<sup>25</sup> "Hello"

**See also**

43 of 371

<sup>3</sup> char16\_t nArray[] =

<sup>7</sup> char32\_t nArray2[] =

<sup>11</sup> wchar\_t wArray[] =

<sup>16</sup> wchar\_t mixed1[] =

<sup>20</sup> char32\_t mixed2[] =

<sup>24</sup> char16\_t mixed3[] =

<sup>14</sup> // rule.

<sup>18</sup> L"World"; // Compliant

<sup>22</sup> U"World"; // Compliant

<sup>26</sup> u"World"; // Compliant

concatenated.

2

6

10

15

19

23

27

<span id="page-42-0"></span>29

**Rule A2-14-3 (required, implementation, automated)**

**Type wchar\_t shall not be used.**

Width of wchar\_t type is implementation-defined.

<sup>2</sup> char16\_t string1[] = u"ABC"; // Compliant <sup>3</sup> char32\_t string2[] = U"DEF"; // Compliant <sup>4</sup> wchar\_t string3[] = L"GHI"; // Non-compliant

Types char16\_t and char32\_t should be used instead.

<sup>1</sup> //% \$Id: A2-14-3.cpp 266557 2017-02-07 13:08:19Z piotr.tanski \$

**Rule A3-1-1 (required, implementation, automated)**

"extern" or definitions of functions that are not declared "inline".

<sup>1</sup> //% \$Id: A3-1-1.hpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

**without violating the One Definition Rule.**

templates, typedefs, type aliases and macros.

**It shall be possible to include any header file in multiple translation units**

A header file is a file that holds declarations used in more than one translation unit and acts as an interface between separately compiled parts of a program. A header file often contains classes, object declarations, enums, functions, inline functions,

In particular, a header file is not supposed to contain or produce definitions of global objects or functions that occupy storage, especially objects that are not declared

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rationale**

**Example**

**See also**

**Rationale**

**Example**

<sup>5</sup> void f3()

44 of 371

<sup>6</sup> {

<sup>9</sup> {

<sup>2</sup> #include <cstdint>

<sup>7</sup> } // Non-compliant <sup>8</sup> static inline void f4()

<sup>3</sup> void f1(); // Compliant <sup>4</sup> extern void f2(); // Compliant

• none

<span id="page-43-0"></span>**6.3 Basic concepts**

<span id="page-43-1"></span>**6.3.1 Declarations and definitions**

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 3-1-1 It shall be possible to include any header file in

**Header files, that are defined locally in the project, shall have a file name**

This is consistent with developer expectations to provide header files with one of the

• JSF December 2005 [\[7\]](#page-276-3): 4.9.2 AV Rule 53 Header files will always have a file

**Implementation files, that are defined locally in the project, should have a file**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

multiple translation units without violating the One Definition Rule.

<sup>10</sup> } // Compliant

<sup>14</sup> } // Compliant

<sup>18</sup> namespace ns

**See also**

**Rationale**

**Example**

<span id="page-44-0"></span>**See also**

45 of 371

standard file name extensions.

 //#include <h3.h> // Compliant //#include <h1.hpp> // Compliant //#include <h2.hxx> // Compliant //#include <h4.cpp> // Non-compliant //#include <h5.c> // Non-compliant //#include <h6.hdr> // Non-compliant //#include <h7.inc> // Non-compliant

name extension of ".h".

**name extension of ".cpp".**

<sup>12</sup> void f5(T)

<sup>13</sup> {

<sup>19</sup> {

<span id="page-44-1"></span><sup>24</sup> }

<sup>11</sup> template <typename T>

<sup>15</sup> std::int32\_t a; // Non-compliant <sup>16</sup> extern std::int32\_t b; // Compliant <sup>17</sup> constexpr static std::int32\_t c = 10; // Compliant

 constexpr static std::int32\_t d = 100; // Compliant const static std::int32\_t e = 50; // Compliant static std::int32\_t f; // Non-compliant static void f6() noexcept; // Non-compliant

**Rule A3-1-2 (required, implementation, automated)**

<sup>1</sup> //% \$Id: A3-1-2.cpp 266557 2017-02-07 13:08:19Z piotr.tanski \$

**Rule A3-1-3 (advisory, implementation, automated)**

**extension of one of: ".h", ".hpp" or ".hxx".**

This is consistent with developer expectations to provide C++ implementation files with

Note that compilers support various file name extensions for C++ implementation files.

• JSF December 2005 [\[7\]](#page-276-3): 4.9.2 AV Rule 54 Implementation files will always have

**When an array with external linkage is declared, its size shall be stated**

Although it is possible to declare an array of incomplete type and access its elements,

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 3-1-3 When an array is declared, its size shall either

**All declarations of an object or function shall have compatible types.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

it is safer to do so when the size of the array can be explicitly determined.

<sup>1</sup> //% \$Id: A3-1-4.hpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

be stated explicitly or defined implicitly by initialization.

**Rule M3-2-1 (required, implementation, automated)**

**Rule M3-2-2 (required, implementation, automated)**

**The One Definition Rule shall not be violated.**

<sup>3</sup> extern std::int32\_t array1[]; // Non-compliant <sup>4</sup> extern std::int32\_t array2[42]; // Compliant

**Rationale**

**See also**

the standard file name extension.

See MISRA C++ 2008 [\[6\]](#page-276-2)

**explicitly.**

**Rationale**

**Example**

**See also**

<sup>2</sup> #include <cstdint>

<span id="page-45-0"></span>**6.3.2 One Definition Rule**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

46 of 371

a file name extension of ".cpp".

**Rule M3-1-2 (required, implementation, automated) Functions shall not be declared at block scope.**

**Rule A3-1-4 (required, implementation, automated)**

**A type, object or function that is used in multiple translation units shall be**

**Objects or functions with external linkage (including members of named**

Placing the declarations of objects and functions with external linkage in a header file

If external linkage is not needed, then the object or function is supposed to be either declared in an unnamed namespace or declared static in the implementation file. This reduces the visibility of objects and functions, which allows to reach a higher

Note that members of named namespace are by default external linkage objects.

This rule does not apply to main, or to members of unnamed namespaces.

<sup>1</sup> //% \$Id: A3-3-1.hpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>1</sup> //% \$Id: A3-3-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>4</sup> std::int32\_t a2 = 0; // Non-compliant, static keyword not used

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>3</sup> std::int32\_t a1 = 0; // Compliant, external linkage

<sup>8</sup> std::int32\_t a5; // Compliant, external linkage

means that they are intended to be accessible from other translation units.

**An identifier with external linkage shall have exactly one definition.**

**Rule M3-2-3 (required, implementation, automated)**

**Rule M3-2-4 (required, implementation, automated)**

**Rule A3-3-1 (required, implementation, automated)**

**namespaces) shall be declared in a header file.**

**declared in one and only one file.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

encapsulation and isolation.

<span id="page-46-0"></span>**6.3.3 Scope**

**Rationale**

**Exception**

**Example**

<sup>5</sup> namespace n

<sup>7</sup> void f2();

47 of 371

<sup>6</sup> {

<sup>9</sup> }

<sup>2</sup> #include <cstdint> <sup>3</sup> extern std::int32\_t a1;

<sup>4</sup> extern void f4();

<sup>2</sup> #include "A3-3-1.hpp"

static std::int32\_t a3 = 0; // Compliant, internal linkage

std::int32\_t a6 = 0; // Non-compliant, external linkage

static void f3() // Compliant, static keyword used

void f5() // Non-compliant, static keyword not used

int main(int, char\*\*) // Compliant by exception

be declared in a header file.

extern std::int32\_t a7; // Non-compliant, extern object declared in .cpp file

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 3-3-1 Objects or functions with external linkage shall

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

 std::int32\_t a4 = 0; // Compliant by exception void f1() // Compliant by exception

void f2() // Compliant, external linkage

void f4() // Compliant, external linkage

namespace

namespace n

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

<span id="page-47-0"></span>}

 f1(); n::f2(); f3(); f4(); f5();

**See also**

48 of 371

 a1 = 1; a2 = 1; a3 = 1; a4 = 1; n::a5 = 1; n::a6 = 1; a7 = 1;

 a1 = 2; a2 = 2; a3 = 2; a4 = 2; n::a5 = 2; n::a6 = 2; a7 = 2;

**Non-POD type objects with static storage duration shall not be used.**

Using global and static variables of a non-POD type makes the API of a class to be spurious about its true dependencies, as they can be accessed from any place of the source code. Using static or global variables makes the code more difficult to maintain,

Another problem is that the order in which constructors and initializers for static variables are called is only partially specified in the C++ Language Standard and can even change from build to build. This can cause issues that are difficult to find or debug.

**Rule A3-3-2 (required, implementation, automated)**

less readable and significantly less testable.

Note that the rule applies to:

• static variables

**Exception**

**Example**

<sup>6</sup> {

12

18

23

<sup>20</sup> {

<sup>19</sup> class B

<sup>21</sup> public:

49 of 371

<sup>14</sup> };

<sup>7</sup> public:

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <limits> <sup>4</sup> #include <string>

<sup>5</sup> class A // Non-POD type

<sup>10</sup> static std::string const

<sup>15</sup> std::uint8\_t A::instanceId = 0; <sup>16</sup> float const A::pi = 3.14159265359;

<sup>17</sup> std::string const A::separator = "==========";

<sup>13</sup> // Implementation

<sup>22</sup> // Implementation

• global variables (i.e. extern)

• static class member variables

• static function-scope variables

Defining "static constexpr" variables of non-POD type is permitted.

<sup>8</sup> static std::uint8\_t instanceId; // Compliant - static variable of POD type <sup>9</sup> static float const pi; // Compliant - static variable of POD type

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>11</sup> separator; // Non-compliant - static variable of nonPOD type

<sup>1</sup> // \$Id: A3-3-2.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

**Rationale**

static A a; // Non-compliant - static variable of non-POD type

std::numeric\_limits<std::int32\_t>::max(); // Compliant - static constexpr

c{}; // Compliant by exception - constexpr static variable of non-POD type

static B\* instance; // Compliant - static variable of non-POD type, because

• HIC++ v4.0 [\[8\]](#page-276-4): [3.3.1 Do not use variables with static storage duration.](http://www.codingstandard.com/section/3-3-storage-duration/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• Google C++ Style Guide [\[11\]](#page-276-7): [Static and Global Variables.](https://google.github.io/styleguide/cppguide.html#Static_and_Global_Variables)

// variable of POD type

A instance{}; // Non-compliant - static variable of non-POD type

 static A a{}; // Non-compliant static std::int32\_t counter{0}; // Compliant

private:

class C

public:

namespace

constexpr C

} // namespace

void fn() noexcept

class D // Singleton

 D(D const&) = default; D(D&&) = default;

<span id="page-49-0"></span>B\* D::instance = nullptr;

 D& operator=(D const&) = default; D& operator=(D&&) = default;

// it is a raw pointer

D() = default;

~D() = default;

constexpr C() = default;

constexpr std::int32\_t maxInt32 =

 }; 

{

 }; 

{

{

 } 

{

};

public:

private:

**See also**

50 of 371

**If a function has internal linkage then all re-declarations shall include the**

Note: Static storage duration class specifier is redundant and does not need to be

**An identifier declared to be an object or type shall be defined in a block that**

**The types used for an object, a function return type, or a function parameter shall be token-for-token identical in all declarations and re-declarations.**

**Fixed width integer types from <cstdint>, indicating the size and signedness,**

The basic numerical types of char, int, short, long are not supposed to be used,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M3-3-2 (required, implementation, automated)**

specified if a function is placed in an unnamed namespace.

**Rule M3-4-1 (required, implementation, automated)**

**Rule M3-9-1 (required, implementation, automated)**

**Rule A3-9-1 (required, implementation, automated)**

**shall be used in place of the basic numerical types.**

specific-length types from <cstdint> header need be used instead.

**static storage class specifier.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-50-0"></span>**6.3.4 Name lookup**

**minimizes its visibility.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

Fixed width integer types are:

• std::int8\_t

• std::int16\_t

• std::int32\_t

• std::int64\_t

• std::uint8\_t

• std::uint16\_t

51 of 371

<span id="page-50-1"></span>**6.3.9 Types**

**Rationale**

The wchar\_t does not need a typedef as it always maps to a type that supports wide

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 3-9-2 typedefs that indicate size and signedness

**The underlying bit representations of floating-point values shall not be used.**

**Expressions with type bool shall not be used as operands to built-in operators other than the assignment operator =, the logical operators &&, ||, !, the equality operators** == **and** ! =**, the unary & operator, and the**

**Expressions with type enum or enum class shall not be used as operands to built-in and overloaded operators other than the subscript operator [ ],**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> //% \$Id: A3-9-1.cpp 271389 2017-03-21 14:41:05Z piotr.tanski \$

should be used in place of the basic numerical types.

**Rule M3-9-3 (required, implementation, automated)**

**Rule M4-5-1 (required, implementation, automated)**

**Rule A4-5-1 (required, implementation, automated)**

• std::uint32\_t

• std::uint64\_t

**Exception**

characters.

<sup>2</sup> #include <cstdint>

 std::int32\_t i1 = 5; // Compliant int i2 = 10; // Non-compliant std::int64\_t i3 = 250; // Compliant long int i4 = 50; // Non-compliant std::int8\_t i5 = 16; // Compliant char i6 = 23; // Non-compliant

**Example**

<sup>3</sup> void f()

**See also**

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-51-0"></span>**6.4 Standard conversions**

<span id="page-51-1"></span>**6.4.5 Integral promotions**

**conditional operator.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

52 of 371

<sup>4</sup> {

<span id="page-51-2"></span><sup>11</sup> }

**the assignment operator** =**, the equality operators** == **and** ! =**, the unary &**

Enumerations, i.e. enums or enum classes, have implementation-defined

Note that only enums can be implicitly used as operands to other built-in operators, like operators +, −, ∗, etc. Enum class needs to provide definitions of mentioned operators

It is allowed to use the enumeration as operand to all built-in and overloaded operators

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

representations and they are not supposed to be used in arithmetic contexts.

**operator, and the relational operators** <**,** <=**,** >**,** >=**.**

if the enumeration satisfies the ["BitmaskType" concept](http://en.cppreference.com/w/cpp/concept/BitmaskType) [\[15\]](#page-276-9).

// \$Id: A4-5-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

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

53 of 371

{

};

{

 Red, Green, Blue,

#include <cstdint>

ColoursCount

enum Colour : std::uint8\_t

void f1() noexcept(false)

Colour colour = Red;

enum class Car : std::uint8\_t

void f2() noexcept(false)

Car car = Car::Model1;

if (colour == Green) // Compliant

if (colour == (Red + Blue)) // Non-compliant

if (colour < ColoursCount) // Compliant

in order to be used as operand.

if (car != Car::Model2) // Compliant

if (car == Car::Model3) // Compliant

if (car < Car::ModelsCount) // Compliant

Car operator+(Car lhs, Car rhs)

return Car::Model3;

void f3() noexcept(false)

Car car = Car::Model3;

enum Team : std::uint8\_t

TeamMembersCount = 4

// Implementation

 TeamMembersStart = TeamMember1, TeamMembersEnd = TeamMember2,

const char\* team[TeamMembersCount]; // Compliant

f4(team[TeamMember2]); // Compliant

void f4(const char\* teamMember)

 TeamMember1 = 0, TeamMember2 = 1, TeamMember3 = 2, TeamMember4 = 3,

 // if (car == (Car::Model1 + Car::Model2)) // Non-compliant - // operator+ not provided for Car enum class, compilation error

 if (car == (Car::Model1 + Car::Model2)) // Non-compliant - overloaded // operator+ provided, no // compilation error

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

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

<span id="page-53-0"></span>}

void f5()

// ...

**See also**

54 of 371

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 4-5-2 Expressions with type enum shall not be used as operands to built-in operators other than the subscript operator [ ], the assignment operator =, the equality operators == and !=, the unary & operator,

**Expressions with type (plain) char and wchar\_t shall not be used as operands to built-in operators other than the assignment operator =, the**

Implicit conversions, casts and arithmetic expressions may lead to data loss, e.g.

Integral expressions need to be performed on proper integral types that ensure that the data loss will not occur or appropriate guards should be used to statically detect or

and the relational operators <, <=, >, >=.

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-54-0"></span>**6.4.7 Integral conversion**

counteract such a data loss.

overflows, underflows or wrap-around.

**Rationale**

**Example**

<sup>5</sup> {

<sup>7</sup> }

<sup>9</sup> {

<sup>11</sup> {

<sup>13</sup> }

<sup>16</sup> }

<sup>18</sup> {

55 of 371

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

**Rule M4-5-3 (required, implementation, automated)**

**Rule A4-7-1 (required, implementation, automated) An integer expression shall not lead to data loss.**

<sup>1</sup> // \$Id: A4-7-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>6</sup> return (x + y); // Non-compliant - may lead to overflow

<sup>12</sup> throw std::logic\_error("Preconditions check error");

<sup>21</sup> // operation

<sup>17</sup> std::int16\_t fn3(std::int8\_t x, std::int8\_t y) noexcept

<sup>14</sup> return (x + y); // Compliant - ranges of x and y checked before the

<sup>19</sup> return (static\_cast<std::int16\_t>(x) + y); // Compliant - std::int16\_t type <sup>20</sup> // is enough for this arithmetic

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>4</sup> std::int8\_t fn1(std::int8\_t x, std::int8\_t y) noexcept

<sup>8</sup> std::int8\_t fn2(std::int8\_t x, std::int8\_t y)

<sup>10</sup> if (x > 100 || y > 100) // Range check

<sup>15</sup> // arithmetic operation

**equality operators** == **and** ! =**, and the unary & operator.**

std::uint8\_t fn4(std::uint8\_t x, std::uint8\_t y) noexcept

std::int8\_t fn5(std::int16\_t x)

std::int8\_t fn6(std::int16\_t x)

return (x \* y); // Non-compliant - may lead to wrap-around

return static\_cast<std::int8\_t>(x); // Non-compliant - data loss

return x; // Non-compliant - data loss by implicit conversion

fn2(250, 250); // Compliant - No overflow, range checks

// inside fn2() function

// std::int8\_t

std::int8\_t x11 = x9 << 5; // Non-compliant

 fn1(5, 10); // Compliant - overflow will not occur for these values std::int8\_t x2 = fn1(250, 250); // Non-compliant - Overflow occurs

 std::int16\_t x4 = fn3(250, 250); // Compliant - No overflow, arithmetic // operation underlying type is wider than

 std::uint8\_t x5 = fn4(50, 10); // Non-compliant - Wrap-around occurs std::int8\_t x6 = fn5(100); // Compliant - data loss will not occur std::int8\_t x7 = fn5(300); // Non-compliant - Data loss occurs std::int8\_t x8 = fn6(300); // Non-compliant - Data loss occurs

 std::int16\_t x10 = static\_cast<std::int16\_t>(x9 + x9); // Non-compliant x10 = x9 + x9; // Non-compliant x10 = static\_cast<std::int16\_t>(x9) + x9; // Compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

}

{

}

{

}

{

}

{

void f()

 try {

}

{

}

}

**See also**

56 of 371

std::int8\_t x1 =

std::int8\_t x3 =

catch (std::logic\_error&)

// Handle an error

std::int8\_t x9 = 150;

 std::int8\_t x12 = 127; ++x12; // Non-compliant

 std::uint8\_t x13 = 255; ++x13; // Non-compliant

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 5-0-6 An implicit integral or floating-point conversion

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 5-0-8 An explicit integral or floating-point conversion

• HIC++ v4.0 [\[8\]](#page-276-4): [4.2.2 Ensure that data loss does not demonstrably occur in an](http://www.codingstandard.com/rule/4-2-2-ensure-that-data-loss-does-not-demonstrably-occur-in-an-integral-expression/)

• C++ Core Guidelines [\[10\]](#page-276-6): [ES.46: Avoid lossy \(narrowing, truncating\) arithmetic](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-narrowingaes46-avoid-lossy-narrowing-truncating-arithmetic-conversions)

shall not increase the size of the underlying type of a cvalue expression.

shall not reduce the size of the underlying type.

**Rule M4-10-1 (required, implementation, automated)**

**Rule A4-10-1 (required, implementation, automated)**

<sup>1</sup> //% \$Id: A4-10-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>10</sup> f1(NULL); // Non-compliant - NULL used as an integer,

<sup>12</sup> // f1(nullptr); // Non-compliant - nullptr used as an integer

<sup>14</sup> f2(0); // Non-compliant - 0 used as the null posinter constant <sup>15</sup> f2(NULL); // Non-compliant - NULL used as the null pointer constant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Only nullptr literal shall be used as the null-pointer-constant.**

In C++, the literal NULL is both the null-pointer-constant and an integer type. To meet developer expectations, only nullptr pointer literal shall be used as the null-pointer-

Note that, nullptr pointer literal allows parameters forwarding via a template function.

**NULL shall not be used as an integer value.**

[integral expression.](http://www.codingstandard.com/rule/4-2-2-ensure-that-data-loss-does-not-demonstrably-occur-in-an-integral-expression/)

<span id="page-56-0"></span>**6.4.10 Pointer conversions**

See MISRA C++ 2008 [\[6\]](#page-276-2)

**Rationale**

constant.

**Example**

<sup>7</sup> void f3()

4

<sup>8</sup> {

<sup>17</sup> }

57 of 371

<sup>2</sup> #include <cstddef> <sup>3</sup> #include <cstdint>

<sup>11</sup> // compilable

<sup>5</sup> void f1(std::int32\_t); <sup>6</sup> void f2(std::int32\_t\*);

<sup>9</sup> f1(0); // Compliant

<sup>13</sup> // compilation error

<sup>18</sup> void f4(std::int32\_t\*);

<sup>16</sup> f2(nullptr); // Compliant

[conversions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-narrowingaes46-avoid-lossy-narrowing-truncating-arithmetic-conversions)

<sup>26</sup> // f5(f4, NULL); // Non-compliant - function f4(std::int32\_t) not declared

**The value of an expression shall be the same under any order of evaluation**

Apart from a few operators (notably &&, ||, ?: and ,) the order in which subexpressions are evaluated is unspecified and can vary. This means that no reliance can be placed on the order of evaluation of sub-expressions and, in particular, no reliance can be placed on the order in which side effects occur. Those points in the evaluation of an expression at which all previous side effects can be guaranteed to have taken place are called "sequencing". Sequencing and side effects are described

Note that the "order of evaluation" problem is not solved by the use of parentheses, as

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[8\]](#page-276-4): [2.5.3 Use nullptr for the null pointer constant](http://www.codingstandard.com/rule/2-5-3-use-nullptr-for-the-null-pointer-constant/)

**Literal zero (0) shall not be used as the null-pointer-constant.**

**Rule M4-10-2 (required, implementation, automated)**

**Rule A5-0-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A5-0-1.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

<sup>4</sup> // The following notes give some guidance on how dependence on order of <sup>5</sup> // evaluation may occur, and therefore may assist in adopting the rule.

<sup>19</sup> template <class F, class A>

<span id="page-57-2"></span><sup>27</sup> f5(f4, nullptr); // Compliant

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-57-0"></span>**6.5 Expressions**

**that the standard permits.**

this is not a precedence issue.

in Section 1.9(7) of ISO/IEC 14882:2014 [\[3\]](#page-276-1).

<span id="page-57-1"></span>**6.5.0 General**

**Rationale**

**Example**

58 of 371

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stack>

<sup>20</sup> void f5(F f, A a)

<sup>22</sup> f4(a);

<sup>24</sup> void f6()

**See also**

<sup>21</sup> {

<sup>23</sup> }

<sup>25</sup> {

<sup>28</sup> }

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

{

59 of 371

idx++;

// 1) Increment or decrement operators

std::uint16\_t x = arr[idx] + idx++;

std::uint8\_t x = arr[idx] + idx;

std::uint8\_t x = func(i++, i);

// parameters is evaluated first.

void f4(S\* p) noexcept(false)

p->taskStartFn(p++);

// 4) Function calls

void taskStartFn(S\* obj) noexcept(false);

 // temporary variable for the value. For example: extern std::uint16\_t g(std::uint8\_t) noexcept(false); extern std::uint16\_t z(std::uint8\_t) noexcept(false);

void f5(std::uint8\_t a) noexcept(false)

std::uint16\_t x = g(a) + z(a);

// 2) Function arguments

void f3() noexcept(false)

std::uint8\_t i = 0;

// 3) Function pointers

// dependence

 // evaluated. struct S

// As an example of what can go wrong, consider

void f1(std::uint8\_t (&arr)[10], std::uint8\_t idx) noexcept(false)

// increment operation in a separate statement. For example:

void f2(std::uint8\_t (&arr)[10], std::uint8\_t idx) noexcept(false)

// The order of evaluation of function arguments is unspecified.

// This will give different results depending on which of the functions two

// If a function is called via a function pointer there shall be no

// on the order in which function-designator and function arguments are

 // Functions may have additional effects when they are called (e.g. modifying // some global data). Dependence on order of evaluation could be avoided by // invoking the function prior to the expression that uses it, making use of a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

extern std::uint8\_t func(std::uint8\_t x, std::uint8\_t y);

 // This will give different results depending on whether arr[idx] is evaluated // before idx++ or vice versa. The problem could be avoided by putting the

 // As an example of what can go wrong, consider an expression to take two values // off a stack, subtract the second from the first, and push the result back on

// This will give different results depending on which of the pop() function

x = y = y++; // It is undefined whether the final value of y is 4 or 5

// side effect (changing the value of the volatile). It will usually be

 // The volatile type qualifier is provided in C++ to denote objects whose value // can change independently of the execution of the program (for example an // input register). If an object of volatile qualified type is accessed this may // change its value. C++ compilers will not optimize out reads of a volatile. In // addition, as far as a C++ program is concerned, a read of a volatile has a

 // necessary to access volatile data as part of an expression, which then means // there may be dependence on order of evaluation. Where possible, though, it is // recommended that volatiles only be accessed in simple assignment statements,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 // Assignments nested within expressions cause additional side effects. The best // way to avoid any possibility of this leading to a dependence on order of // evaluation is not to embed assignments within expressions. For example, the

// calls is evaluated first (because pop() has side effects).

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

 // ... x = v;

60 of 371

// could be written as

x += z(a);

// the stack:

 s.pop(); return ret;

std::uint16\_t x = g(a);

std::int32\_t ret = s.top();

s.push(pop(s) - pop(s));

void f7(std::stack<std::int32\_t>& s)

// 5) Nested assignment statements

// following is not recommended:

std::int32\_t y = 4;

// 6) Accessing a volatile

// such as the following:

volatile std::uint16\_t v;

void f8(std::int32\_t& x) noexcept(false)

void f9(std::uint16\_t& x) noexcept(false)

void f6(std::uint8\_t a) noexcept(false)

std::int32\_t pop(std::stack<std::int32\_t>& s)

 // The rule addresses the order of evaluation problem with side effects. Note // that there may also be an issue with the number of times a sub-expression is // evaluated, which is not covered by this rule. This can be a problem with // function invocations where the function is implemented as a macro. For // example, consider the following function-like macro and its invocation:

// The definition evaluates the first parameter twice if a > b but only once if

 // order in which side effects occur is undefined, the result of an operation is // otherwise well-defined and is controlled by the structure of the expression. // In the following example, f1 and f2 are floating-point variables; F3, F4

 // The addition operations are, or at least appear to be, performed in the order // determined by the position of the parentheses, i.e. firstly F4 is added to F5 // then secondly F3 is added to give the value of f1. Provided that F3, F4 and // F5 contain no side effects, their values are independent of the order in // which they are evaluated. However, the values assigned to f1 and f2 are not // guaranteed to be the same because floating-point rounding following the

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 5-0-1 The value of an expression shall be the same

**Limited dependence should be placed on C++ operator precedence rules in**

**A cvalue expression shall not be implicitly converted to a different underlying**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// a = b. The macro invocation may thus increment i either once or twice,

 // It should be noted that magnitude-dependent effects, such as those due to // floating-point rounding, are also not addressed by this rule. Although

#define MAX(a, b) (((a) > (b)) ? (a) : (b))

void f10(std::uint32\_t& i, std::uint32\_t j)

std::uint32\_t z = MAX(i++, j);

// depending on the values of i and j.

// F5 denote expressions with floating-point types.

<span id="page-60-0"></span>// addition operations are dependent on the values being added.

under any order of evaluation that the standard permits

**Rule M5-0-3 (required, implementation, automated)**

**Rule M5-0-2 (advisory, implementation, partially automated)**

// ...

// the

// and

**See also**

**type.**

61 of 371

**expressions.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

 // f1 = F3 + ( F4 + F5 ); // f2 = ( F3 + F4 ) + F5;

{

}

**An implicit integral conversion shall not change the signedness of the**

**An implicit integral or floating-point conversion shall not reduce the size of**

**There shall be no explicit floating-integral conversions of a cvalue**

Note: Standard library functions, i.e. std::floor and std::ceil, return a floating-point data

**An explicit integral or floating-point conversion shall not increase the size of**

**An explicit integral conversion shall not change the signedness of the**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>4</sup> std::int8\_t x1 = static\_cast<std::int8\_t>(f); // Compliant, x1 = -4

<sup>6</sup> static\_cast<std::int8\_t>(std::floor(f)); // Compliant, x2 = -5

<span id="page-61-0"></span><sup>8</sup> static\_cast<std::int8\_t>(std::ceill(f)); // Compliant, x3 = -4

**Rule M5-0-8 (required, implementation, automated)**

**Rule M5-0-9 (required, implementation, automated)**

**the underlying type of a cvalue expression.**

**underlying type of a cvalue expression.**

**Rule M5-0-4 (required, implementation, automated)**

**Rule M5-0-5 (required, implementation, automated) There shall be no implicit floating-integral conversions.**

**Rule M5-0-6 (required, implementation, automated)**

**Rule M5-0-7 (required, implementation, automated)**

**underlying type.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**the underlying type.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**expression.**

<sup>1</sup> void fn() noexcept

<sup>3</sup> float f = -4.5;

<sup>5</sup> std::int8\_t x2 =

<sup>7</sup> std::int8\_t x3 =

See MISRA C++ 2008 [\[6\]](#page-276-2)

type:

<sup>2</sup> {

<sup>9</sup> }

62 of 371

**If the bitwise operators ~and** << **are applied to an operand with an underlying type of unsigned char or unsigned short, the result shall be immediately cast**

**The plain char type shall only be used for the storage and use of character**

**Signed char and unsigned char type shall only be used for the storage and**

**The condition of an if-statement and the condition of an iteration statement**

If an expression with type other than bool is used in the condition of an if-statement or iteration-statement, then its result will be implicitly converted to bool. The condition expression shall contain an explicit test (yielding a result of type bool) in order to clarify

Note that if a type defines an explicit conversion to type bool, then it is said to be "contextually converted to bool" (Section 4.0(4) of ISO/IEC 14882:2014 [\[3\]](#page-276-1)) and can be

A condition of the form type-specifier-seq declarator is not required to have type bool. This exception is introduced because alternative mechanisms for achieving the same

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**use of numeric values.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

**shall have type bool.**

the intentions of the developer.

effect are cumbersome and error-prone.

**values.**

**Rationale**

**Exception**

**Example**

63 of 371

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <memory>

**Rule M5-0-10 (required, implementation, automated)**

**Rule M5-0-11 (required, implementation, automated)**

**Rule M5-0-12 (required, implementation, automated)**

**Rule A5-0-2 (required, implementation, automated)**

used as a condition of an if-statement or iteration statement.

<sup>1</sup> // \$Id: A5-0-2.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

**to the underlying type of the operand.**

 extern std::int32\_t\* fn(); extern std::int32\_t fn2();

void f() noexcept(false)

std::int32\_t\* ptr = nullptr;

std::int32\_t\* ptr = fn();

} while (true); // Compliant

// type bool.

std::unique\_ptr<std::int32\_t> uptr;

while (bool flag = fn3()) // Compliant

 if (std::int32\_t\* ptr = fn()) ; // Compliant by exception

 if (bool flag = fn3()) ; // Compliant

 if (std::int32\_t length = fn2()) ; // Compliant by exception

if (nullptr == ptr)

while ((ptr = fn()) != nullptr) // Compliant

// The following is a cumbersome but compliant example

if (!uptr) // Compliant - std::unique\_ptr defines an explicit conversion to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

while (std::int32\_t length = fn2()) // Compliant by exception

extern bool fn3();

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

64 of 371

{

}

{

}

{

}

• MISRA C++ 2008 [\[6\]](#page-276-2): 5-0-13 The condition of an if-statement and the condition

**A pointer operand and any pointer resulting from pointer arithmetic using**

Note: The next element beyond the end of an array indicates the end of the array.

**Subtraction between pointers shall only be applied to pointers that address**

>**,** >=**,** <**,** <= **shall not be applied to objects of pointer type, except where**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>55</sup> std::uint8\_t u = 8;

<sup>58</sup> ; // Non-compliant

<sup>60</sup> bool boolean1 = false; <sup>61</sup> bool boolean2 = true;

<sup>64</sup> ; // Non-compliant

<span id="page-64-0"></span><sup>67</sup> ; // Non-compliant

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

65 of 371

**elements of the same array.**

**they point to the same array.**

<sup>63</sup> if (u && (boolean1 <= boolean2))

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

56

59

62

65

<sup>68</sup> }

**See also**

<sup>57</sup> if (u)

**The declaration of objects shall contain no more than two levels of pointer**

Use of more than two levels of indirection can seriously impair the ability to understand

See MISRA C++ 2008 [\[6\]](#page-276-2)

**indirection.**

**Rationale**

**Example**

struct S

{

};

{

}

66 of 371

// Explanation of types

#include <cstdint>

 S\* ps1; // Compliant S\*\* ps2; // Compliant S\*\*\* ps3; // Non-compliant

using IntPtr = std::int8\_t\*;

 std::int8\_t\* s1; // Compliant std::int8\_t\*\* s2; // Compliant std::int8\_t\*\*\* s3; // Non-compliant

 std::int8\_t\*\* (\*pfunc1)(); // Compliant std::int8\_t\*\* (\*\*pfunc2)(); // Compliant std::int8\_t\*\* (\*\*\*pfunc3)(); // Non-compliant std::int8\_t\*\*\* (\*\*pfunc4)(); // Non-compliant

 void fn(std::int8\_t\* par1, // Compliant std::int8\_t\*\* par2, // Compliant std::int8\_t\*\*\* par3, // Non-compliant IntPtr\* par4, // Compliant IntPtr\* const\* const par5, // Non-compliant std::int8\_t\* par6[], // Compliant std::int8\_t\*\* par7[]) // Non-compliant

 std::int8\_t\* ptr1; // Compliant std::int8\_t\*\* ptr2; // Compliant std::int8\_t\*\*\* ptr3; // Non-compliant IntPtr\* ptr4; // Compliant IntPtr\* const\* const ptr5 = nullptr; // Non-compliant std::int8\_t\* ptr6[10]; // Compliant std::int8\_t\*\* ptr7[10]; // Compliant

// 1) par1 and ptr1 are of type pointer to std::int8\_t.

// 2) par2 and ptr2 are of type pointer to pointer to std::int8\_t.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A5-0-3 (required, implementation, automated)**

the behavior of the code, and therefore should be avoided.

// \$Id: A5-0-3.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>38</sup> // 3) par3 and ptr3 are of type pointer to a pointer to a pointer

<sup>41</sup> // 4) par4 and ptr4 are expanded to a type of pointer to a pointer to

<sup>43</sup> // 5) par5 and ptr5 are expanded to a type of const pointer to a const

<sup>52</sup> // converted to a pointer to the initial element of the array. This is

<sup>55</sup> // 9) ptr7 is of type array of pointer to pointer to std::int8\_t. This

• MISRA C++ 2008 [\[6\]](#page-276-2): 5-0-19 The declaration of objects shall contain no more

**Non-constant operands to a binary bitwise operator shall have the same**

**Bitwise operators shall only be applied to operands of unsigned underlying**

**Literal values shall not be used apart from type initialization, otherwise**

Avoid use of "magic" numbers and strings in expressions in preference to constant variables with meaningful names. Literal values are supposed to be used only in type

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>45</sup> // to a pointer to std::int8\_t. This is three levels and is non-compliant. <sup>46</sup> // 6) par6 is of type pointer to pointer to std::int8\_t because arrays

<sup>40</sup> // This is three levels and is non-compliant.

<sup>48</sup> // to a pointer to the initial element of the array. <sup>49</sup> // 7) ptr6 is of type pointer to array of std::int8\_t. <sup>50</sup> // 8) par7 is of type pointer to pointer to pointer to

than two levels of pointer indirection.

**Rule M5-0-20 (required, implementation, automated)**

**Rule M5-0-21 (required, implementation, automated)**

**Rule A5-1-1 (required, implementation, partially automated)**

initialization constructs, e.g. assignments and constructors.

<sup>39</sup> // to std::int8\_t.

<sup>42</sup> // std::int8\_t.

<sup>47</sup> // are converted

<span id="page-66-1"></span><sup>56</sup> // is compliant.

**underlying type.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-66-0"></span>**6.5.1 Primary expression**

**symbolic names shall be used instead.**

**See also**

**type.**

**Rationale**

67 of 371

<sup>51</sup> // std::int8\_t because arrays are

<sup>54</sup> // levels and is non-compliant.

<sup>44</sup> // pointer

<sup>53</sup> // three

The use of named constants improves both the readability and maintainability of the

It is allowed to use literal values in combination with logging mechanism.

// \$Id: A5-1-1.cpp 271929 2017-03-24 12:05:53Z piotr.tanski \$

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

void f2()

// ...

class C

 { }

public:

private:

68 of 371

std::int8\_t x;

 #include <array> #include <cstdint> #include <iostream> #include <stdexcept>

void f1() noexcept

static std::int32\_t\* globalPointer = nullptr; // Compliant - assignment

C c2(0, globalPointer); // Compliant - initialization of C object

std::array<std::int8\_t, 5> arr{{1, 2, 3, 4, 5}}; // Compliant

**Rule A5-1-2 (required, implementation, automated)**

// \$Id: A5-1-2.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

std::for\_each(v.begin(), v.end(), [&](std::int32\_t lhs) {

void fn1(const std::vector<std::int32\_t>& v)

• HIC++ v4.0 [\[8\]](#page-276-4): [5.1.1 Use symbolic names instead of literal values in code.](http://www.codingstandard.com/rule/5-1-1-use-symbolic-names-instead-of-literal-values-in-code/)

Capturing variables explicitly helps document the intention of the author. It also allows for different variables to be explicitly captured by copy or by reference within the lambda

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

It is allowed to implicitly capture variables with non-automatic storage duration.

**Variables shall not be implicitly captured in a lambda expression.**

std::int32\_t f4(std::int32\_t x, std::int32\_t y) noexcept

std::int32\_t ret = f4(2, 5); // Non-compliant

std::int32\_t\* y;

void f3() noexcept

return x + y;

void f5() noexcept

 std::int32\_t x = 2; std::int32\_t y = 5;

ret = f4(x, y); // Compliant

// ...

**See also**

**Rationale**

definition.

**Exception**

**Example**

{

 #include <algorithm> #include <cstdint> #include <vector>

sum += lhs;

69 of 371

std::uint64\_t sum = 0;

};

{

}

{

}

{

<span id="page-68-0"></span>}

 C c1; // ...

<sup>13</sup> std::for\_each(v.begin(), v.end(), [&sum](std::int32\_t lhs) {

<sup>10</sup> }); // Non-compliant

<sup>19</sup> constexpr std::uint8\_t n = 10; <sup>20</sup> static std::int32\_t j = 0;

<sup>22</sup> std::int32\_t array[n]; // Compliant

can be called without any parameters.

include (), even though it is not strictly required.

<sup>23</sup> j += 1; // Compliant by exception

**Rule A5-1-3 (required, implementation, automated)**

<sup>1</sup> // \$Id: A5-1-3.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>7</sup> auto lambda1 = [&i, &j] { ++i, ++j; }; // Non-compliant

• HIC++ v4.0 [\[8\]](#page-276-4): [5.1.4 Do not capture variables implicitly in a lambda.](http://www.codingstandard.com/rule/5-1-4-do-not-capture-variables-implicitly-in-a-lambda)

**Parameter list (possibly empty) shall be included in every lambda**

The lambda-declarator is optional in a lambda expression and results in a closure that

To avoid any visual ambiguity with other C++ constructs, it is recommended to explicitly

• HIC++ v4.0 [\[8\]](#page-276-4): [5.1.5 Include a \(possibly empty\) parameter list in every lambda](http://www.codingstandard.com/rule/5-1-5-include-a-possibly-empty-parameter-list-in-every-lambda-expression)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

11

<sup>16</sup> }

<sup>18</sup> {

<sup>12</sup> sum = 0;

<sup>17</sup> void fn2()

<sup>21</sup> [n]() {

**See also**

**expression.**

**Rationale**

**Example**

<sup>3</sup> void fn()

<sup>9</sup> ++i; <sup>10</sup> ++j;

**See also**

70 of 371

<sup>4</sup> {

<sup>12</sup> }

<sup>2</sup> #include <cstdint>

<sup>5</sup> std::int32\_t i = 0; <sup>6</sup> std::int32\_t j = 0;

<span id="page-69-1"></span><sup>11</sup> }; // Compliant

[expression](http://www.codingstandard.com/rule/5-1-5-include-a-possibly-empty-parameter-list-in-every-lambda-expression)

<sup>8</sup> auto lambda2 = [&i, &j]() {

<span id="page-69-0"></span><sup>24</sup> }; <sup>25</sup> }

<sup>14</sup> sum += lhs; <sup>15</sup> }); // Compliant

**A lambda expression object shall not outlive any of its reference-captured**

When an object is captured by reference in a lambda, lifetime of the object is not tied

If a lambda object leaves the scope of one of its reference-captured object, the execution of the lambda expression results in an undefined behavior once the

**Rule A5-1-4 (required, implementation, automated)**

<sup>1</sup> // \$Id: A5-1-4.cpp 272338 2017-03-28 08:15:01Z piotr.tanski \$

<sup>15</sup> return ([i]() mutable -> std::int32\_t { return ++i; }); // Compliant

• SEI CERT C++ [\[9\]](#page-276-5): [EXP61-CPP. A lambda object must not outlive any of its](https://www.securecoding.cert.org/confluence/display/cplusplus/EXP61-CPP.+A+lambda+object+must+not+outlive+any+of+its+reference+captured+objects)

**If a lambda expression is used in the same scope in which it has been**

Copying objects captured to lambda by value may be a performance overhead. It is correct to capture objects by reference when using the lambda expression locally only.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>20</sup> std::int32\_t i = lambda1(); // Undefined behavior

**Rule A5-1-5 (advisory, implementation, non-automated)**

**defined, the lambda should capture objects by reference.**

<span id="page-70-0"></span><sup>22</sup> i = lambda2(); // lambda2() returns 13

[reference captured objects.](https://www.securecoding.cert.org/confluence/display/cplusplus/EXP61-CPP.+A+lambda+object+must+not+outlive+any+of+its+reference+captured+objects)

**objects.**

to the lifetime of the lambda.

reference-captured object is accessed.

<sup>4</sup> std::function<std::int32\_t()> f()

<sup>12</sup> std::function<std::int32\_t()> g()

<sup>7</sup> return ([&i]() -> std::int32\_t {

**Rationale**

**Example**

<sup>5</sup> {

<sup>11</sup> }

<sup>13</sup> {

<sup>16</sup> }

<sup>18</sup> {

<sup>23</sup> }

<sup>17</sup> void fn()

**See also**

**Rationale**

71 of 371

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <functional>

<sup>8</sup> i = 100; <sup>9</sup> return i;

<sup>6</sup> std::int32\_t i = 12;

<sup>10</sup> }); // Non-compliant

<sup>14</sup> std::int32\_t i = 12;

<sup>19</sup> auto lambda1 = f();

<sup>21</sup> auto lambda2 = g();

It is permitted to capture by copy objects that size is lesser or equal to 16 bytes (i.e.

// \$Id: A5-1-5.cpp 272338 2017-03-28 08:15:01Z piotr.tanski \$

// Implementation - size of UDPClient class exceeds 16 bytes

 buffer]() // Non-compliant - it is inefficient to capture // UDPClient and buffer objects by copy in lambda

[&client, &buffer]() // Compliant - be aware that this construct

 auto lambda3 = [number1, number2]() // Compliant by exception - the size of // std::uint32\_t is 4 bytes (lesser or // equal to the size of a pointer -

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// depending on architecture)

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

{

};

72 of 371

}

{

// Code

auto lambda2 =

// Code

// Code

 #include <cstdint> #include <functional>

class UDPClient

void f1() noexcept(false)

auto lambda1 = [client,

std::uint8\_t buffer[bufferMax];

lambda1(); // lambda1 used locally only

lambda2(); // lambda2 used locally only

lambda3(); // lambda3 used locally only

std::function<void()> receiver;

void f2(std::int8\_t currentReceiver) noexcept(false)

 std::uint32\_t number1 = 10; std::uint32\_t number2 = 20;

// may introduce data races in parallel calls.

UDPClient client;

\* sizeof(std::uint32\_t)).

 constexpr std::int32\_t bufferMax = 1024; constexpr std::int8\_t receiversMax = 10;

• C++ Core Guidelines [\[10\]](#page-276-6): [F.52: Prefer capturing by reference in lambdas that](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#Rf-reference-capture)

**Return type of a non-void return type lambda expression should be explicitly**

If a non-void return type lambda expression does not specify its return type, then it may

Note that, while the return type is specified, implicit conversion between type of returned value and return type specified in the lambda expression may occur. This

[will be used locally, including passed to algorithms captured objects.](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#Rf-reference-capture)

[&client]() // Non-compliant - lambda is not used locally, client

<span id="page-72-0"></span>receiver(); // Undefined behavior, client object went out of scope

}

{

{

 }; }

// ...

**See also**

**specified.**

problem should not be ignored.

std::uint8\_t ret = 0U;

auto lambda1 = []() -> std::uint8\_t {

 auto x = lambda1(); // Type of x is std::uint8\_t auto y = lambda2(); // What is the type of y?

**Rationale**

**Example**

{

}

 #include <cstdint> void fn() noexcept

 // ... return ret; }; // Compliant auto lambda2 = []() {

 // ... return 0U;

73 of 371

if (currentReceiver < receiversMax)

// object will go out of scope

**Rule A5-1-6 (advisory, implementation, automated)**

be confusing which type it returns. It leads to developers confusion.

// \$Id: A5-1-6.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

}; // Non-compliant - returned type is not specified

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

UDPClient client;

receiver =

// Code

"The type of the lambda-expression (which is also the type of the closure object) is a

Each lambda expression has a different unique underlying type, and therefore the type is not to be used either as function argument, template argument or operand to built-in

if (typeid(lambda1) == typeid(lambda2)) // Non-compliant - types of lambda1

// v.push\_back([]() { return 1; }); // Compilation error, type of pushed

 using lambda3\_t = decltype(lambda3); // Non-compliant - lambda3\_t type can // not be used for lambda expression

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// using mylambda\_t = decltype([](){ return 1; }); // Non-compliant -

// lambda3\_t lambda4 = []() { return 2; }; // Conversion error at

if (typeid(f1) == typeid(f2)) // Compliant - types are equal

// and lambda2 are different

unique, unnamed non-union class type [...]" [C++14 Language Standard] [\[3\]](#page-276-1)

**Rule A5-1-7 (required, implementation, automated)**

// \$Id: A5-1-7.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

 auto lambda1 = []() -> std::int8\_t { return 1; }; auto lambda2 = []() -> std::int8\_t { return 1; };

std::vector<decltype(lambda1)> v; // Non-compliant

// declarations

 std::function<std::int32\_t()> f1 = []() { return 3; }; std::function<std::int32\_t()> f2 = []() { return 3; };

// lambda is different than decltype(lambda1)

auto lambda3 = []() { return 2; };

**The underlying type of lambda expression shall not be used.**

**See also**

**Rationale**

**Example**

void fn()

{

{

 } }

// ...

74 of 371

{

}

// ...

// compilation error

// compile-time

 #include <cstdint> #include <functional> #include <vector>

or overloaded operator.

• none

**Lambda expressions should not be defined inside another lambda**

Defining lambda expressions inside other lambda expressions reduces readability of

**Rule A5-1-8 (advisory, implementation, automated)**

<sup>1</sup> // \$Id: A5-1-8.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>8</sup> auto f2 = []() {}; // Non-compliant

<sup>11</sup> auto f4 = []() {}; // Non-compliant

**See also**

• none

**expression.**

**Rationale**

the code.

**Example**

<sup>3</sup> void fn1()

<sup>9</sup> f2();

<sup>12</sup> f4();

<sup>16</sup> f1();

<sup>18</sup> void fn2()

<sup>23</sup> f5();

**See also**

75 of 371

• none

<span id="page-74-0"></span>**6.5.2 Postfix expressions**

See MISRA C++ 2008 [\[6\]](#page-276-2)

**Rule M5-2-1 (required, implementation, automated)**

**Each operand of a logical &&, || shall be a postfix expression.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>4</sup> {

7

10

13

15

<sup>17</sup> }

<sup>19</sup> {

<sup>24</sup> }

<sup>2</sup> #include <cstdint>

<sup>5</sup> std::int16\_t x = 0; <sup>6</sup> auto f1 = [&x]() {

<sup>14</sup> }; // Non-compliant

<sup>20</sup> auto f5 = []() { <sup>21</sup> // Implementation <sup>22</sup> }; // Compliant

**A pointer to a virtual base class shall only be cast to a pointer to a derived**

**Casts from a base class to a derived class should not be performed on**

Implementations of dynamic\_cast mechanism are unsuitable for use with real-time

If dynamic casting is essential for your program, usage of its custom implementation should be considered. Also, usage of the dynamic\_cast can be replaced with

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

systems where low memory usage and determined performance are essential.

Note: Type is polymorphic if it declares or inherits at least one virtual function.

**Rule M5-2-2 (required, implementation, automated)**

**Rule M5-2-3 (advisory, implementation, automated)**

**Rule A5-2-1 (advisory, implementation, automated)**

<sup>1</sup> // \$Id: A5-2-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>15</sup> B\* bptr = dynamic\_cast<B\*>(aptr); // Non-compliant

**class by means of dynamic\_cast.**

**dynamic\_cast should not be used.**

polymorphism, i.e. virtual functions.

<sup>5</sup> virtual void f() noexcept;

<sup>10</sup> void f() noexcept override {}

<sup>19</sup> // Use B class interface

<sup>12</sup> void fn(A\* aptr) noexcept

<sup>17</sup> if (bptr != nullptr)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**polymorphic types.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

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

76 of 371

• C++ Core Guidelines [\[10\]](#page-276-6): [C.146: Use dynamic\\_cast where class hierarchy](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dynamic_cast)

• Journal of Computing Science and Engineering, Damian Dechev, Rabi Mahapatra, Bjarne Stroustrup: [Practical and Verifiable C++ Dynamic Cast for](http://www.stroustrup.com/fdc_jcse.pdf)

• Software-Practice and Experience, Michael Gibbs and Bjarne Stroustrup: [Fast](http://www.stroustrup.com/fast_dynamic_casting.pdf)

C-style casts are more dangerous than the C++ named conversion operators. The Cstyle casts are difficult to locate in large programs and the intent of the conversion is

• C-style casts enable most any type to be converted to most any other type without

• C-style cast syntax is difficult to identify for both reviewers and tools. Consequently, both the location of conversion expressions as well as the subsequent analysis of the conversion rationale proves difficult for C-style casts

Thus, C++ introduces casts (const\_cast, dynamic\_cast, reinterpret\_cast, and static\_cast) that address these problems. These casts are not only easy to identify,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

but they also explicitly communicate the developer's intent for applying a cast.

<sup>23</sup> // Use A class interface

[navigation is unavoidable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dynamic_cast)

[Hard Real-Time Systems.](http://www.stroustrup.com/fdc_jcse.pdf)

**Rule A5-2-2 (required, implementation, automated)**

**Traditional C-style casts shall not be used.**

Traditional C-style casts raise several concerns:

any indication of the reason for the conversion

<sup>1</sup> // \$Id: A5-2-2.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

[dynamic casting.](http://www.stroustrup.com/fast_dynamic_casting.pdf)

<span id="page-76-0"></span><sup>24</sup> } <sup>25</sup> }

**See also**

**Rationale**

not explicit.

**Example**

<sup>3</sup> class C

<sup>5</sup> public:

<sup>11</sup> public:

77 of 371

<sup>4</sup> {

<sup>8</sup> };

<sup>10</sup> {

<sup>2</sup> #include <cstdint>

<sup>9</sup> class D : public C

<sup>6</sup> explicit C(std::int32\_t) {} <sup>7</sup> virtual void fn() noexcept {}

<sup>12</sup> void fn() noexcept override {}

<sup>26</sup> C\* a4 = const\_cast<C\*>(&a3); // Compliant - violates another rule <sup>27</sup> E\* d1 = reinterpret\_cast<E\*>(a4); // Compliant - violates another rule <sup>28</sup> D\* d2 = dynamic\_cast<D\*>(a2); // Compliant - violates another rule

• MISRA C++ 2008 [\[6\]](#page-276-2): 5-2-4 C-style casts (other than void casts) and functional

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 185 C++ style casts (const\_cast, reinterpret\_cast, and static\_cast) shall be used instead of the traditional C-style

**A cast shall not remove any const or volatile qualification from the type of a**

Removal of the const or volatile qualification may not meet developer expectations as

Note that either const\_cast and traditional C-style casts that remove const or volatile

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

notation casts (other than explicit constructor calls) shall not be used.

<sup>30</sup> std::int32\_t x2 = static\_cast<std::int32\_t>(x1); // Compliant <sup>31</sup> std::int32\_t x3 = (std::int32\_t)x1; // Non-compliant

 float f1 = static\_cast<float>(x4); // Compliant float f2 = (float)x4; // Non-compliant std::int32\_t x5 = static\_cast<std::int32\_t>(f1); // Compliant std::int32\_t x6 = (std::int32\_t)f1; // Non-compliant (void)g(); // Non-compliant static\_cast<void>(g()); // Compliant

**Rule A5-2-3 (required, implementation, automated)**

<sup>1</sup> // \$Id: A5-2-3.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>13</sup> }; <sup>14</sup> class E

<sup>15</sup> { <sup>16</sup> };

<sup>18</sup> {

<sup>20</sup> }

<sup>22</sup> {

<span id="page-77-0"></span><sup>39</sup> }

**See also**

casts.

**Rationale**

**Example**

78 of 371

**pointer or reference.**

it may lead to undefined behavior.

qualification shall not be used.

<sup>19</sup> return 7;

<sup>17</sup> std::int32\_t g() noexcept

<sup>21</sup> void f() noexcept(false)

<sup>29</sup> std::int16\_t x1 = 20;

<sup>32</sup> std::int32\_t x4 = 10;

<sup>25</sup> const C a3(5);

<sup>23</sup> C a1 = C{10}; // Compliant <sup>24</sup> C\* a2 = (C\*)(&a1); // Non-compliant

 C\* a2 = const\_cast<C\*>(&a1); // Non-compliant - const qualification removed C\* a3 = (C\*)&a1; // Non-compliant - const qualification removed

(std::int32\_t\*)ptr1; // Non-compliant - volatile qualification removed

• MISRA C++ 2008 [\[6\]](#page-276-2): 5-2-5 A cast shall not remove any const or volatile

**A cast shall not convert a pointer to a function to any other pointer type,**

Use of reinterpret\_cast may violate type safety and cause the program to access a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

#include <cstdint>

{

}

{

};

{

}

{

<span id="page-78-0"></span>}

class C

public:

void f1(const char\* str) noexcept(false)

extern volatile std::int32\_t\* f3() noexcept;

std::int32\_t\* ptr2 = const\_cast<std::int32\_t\*>(

ptr1); // Non-compliant - volatile qualification removed

qualification from the type of a pointer or reference.

**Rule M5-2-6 (required, implementation, automated)**

**Rule A5-2-4 (required, implementation, automated)**

**including a pointer to function type.**

**reinterpret\_cast shall not be used.**

variable as if it were of another, unrelated type.

volatile std::int32\_t\* ptr1 = f3();

'\0'; // Non-compliant - const qualification removed

\*(const\_cast<char\*>(str)) =

explicit C(std::int32\_t) {}

void f2() noexcept(false)

C const a1 = C(10);

std::int32\_t\* ptr3 =

See MISRA C++ 2008 [\[6\]](#page-276-2)

void f4() noexcept

// ...

// ...

**See also**

**Rationale**

**Example**

79 of 371

std::int32\_t\* ptr = reinterpret\_cast<std::int32\_t\*>(&str); // Non-compliant

// \$Id: A5-2-4.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

B\* b1 = reinterpret\_cast<B\*>(ptr); // Non-compliant

A\* a1 = reinterpret\_cast<A\*>(num); // Non-compliant

B\* b2 = reinterpret\_cast<B\*>(num); // Non-compliant

// A5-2-2. Cross-cast.

num; // Compliant with this rule, but non-compliant with Rule A5-2-2.

C\* c2 = (C\*)&d; // Compliant with this rule, but non-compliant with Rule

converted to an unrelated pointer type, either directly or indirectly.

• C++ Core Guidelines [\[10\]](#page-276-6): [Type.1: Don't use reinterpret\\_cast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-reinterpretcast)

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 5-2-7 An object with pointer type shall not be

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

C\* c1 = reinterpret\_cast<C\*>(&d); // Non-compliant - cross cast

B\* b3 = &d; // Compliant - class D is a subclass of class B

 #include <cstdint> #include <string> void f1() noexcept

 std::int32\_t x; std::int32\_t y;

virtual ~B() {}

std::int32\_t x;

class C : public B

class D : public B

A\* a2 = (A\*)

D d;

**See also**

80 of 371

void f2(A\* ptr) noexcept

std::int32\_t num = 0;

std::string str = "Hello";

{

}

{

 }; class B

{

};

 { };

 { };

{

<span id="page-79-0"></span>}

struct A

public:

private:

**An object with integer type or pointer to void type shall not be converted to**

**The increment (**++**) and decrement (**−−**) operators shall not be mixed with**

**The comma operator, && operator and the || operator shall not be overloaded.**

To avoid undefined behavior, range checks should be coded to ensure that the array

This could be also achieved by accessing an array via subscript operator with constant

Note that this rule applies to C-style arrays and all other containers that access their

Also, note that calculating an address one past the last element of the array is well

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

access via pointer arithmetic or subscript operator is within defined bounds.

**Rule M5-2-8 (required, implementation, automated)**

**Rule M5-2-9 (required, implementation, automated)**

**Rule M5-2-10 (required, implementation, automated)**

**Rule M5-2-11 (required, implementation, automated)**

**Rule A5-2-5 (required, implementation, automated) An array shall not be accessed beyond its range.**

elements using input index without range-checks.

<sup>1</sup> // \$Id: A5-2-5.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

defined, but dereferencing it is not.

**A cast shall not convert a pointer type to an integral type.**

**an object with pointer type.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**Rationale**

indexes only.

**Example**

81 of 371

<sup>2</sup> #include <array>

Note: Obligation level changed.

Note: Obligation level changed.

**other operators in an expression.**

 #include <cstdint> #include <iostream> void fn1() noexcept

std::int32\_t elem1 =

std::int32\_t elem2 =

std::int32\_t elem3 =

 std::int32\_t shift = 25; std::int32\_t elem4 =

 std::int32\_t index = 0; std::cin >> index; std::int32\_t elem5 =

if (index < arraySize)

 constexpr std::int32\_t arraySize = 32; std::array<std::int32\_t, arraySize> array;

// is less than ArraySize

void fn2() noexcept

array.fill(0);

std::int32\_t elem1 =

 std::int32\_t index = 40; std::int32\_t elem2 =

std::int32\_t elem3 =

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

{

{

}

{

 } }

 try {

82 of 371

{

<sup>60</sup> for (auto&& e : array) // The std::array provides a possibility to iterate

• HIC++ v4.0 [\[8\]](#page-276-4): [5.2.1 Ensure that pointer or array access is demonstrably within](http://www.codingstandard.com/rule/5-2-1-ensure-that-pointer-or-array-access-is-demonstrably-within-bounds-of-a-valid-object/)

**An identifier with array type passed as a function argument shall not decay**

**Each operand of the ! operator, the logical && or the logical || operators**

**The unary minus operator shall not be applied to an expression whose**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>61</sup> // over its elements with range-based loop

**Rule M5-2-12 (required, implementation, automated)**

**Rule M5-3-1 (required, implementation, automated)**

**Rule M5-3-2 (required, implementation, automated)**

**Rule M5-3-3 (required, implementation, automated)**

**The unary & operator shall not be overloaded.**

<sup>54</sup> }

<sup>56</sup> {

<sup>58</sup> }

<sup>62</sup> {

<span id="page-82-1"></span><sup>64</sup> } <sup>65</sup> }

**See also**

**to a pointer.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-82-0"></span>**6.5.3 Unary expressions**

**shall have type bool.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

83 of 371

**underlying type is unsigned.**

59

<sup>55</sup> catch (std::out\_of\_range&)

<sup>63</sup> // Iterate over all elements

[bounds of a valid object.](http://www.codingstandard.com/rule/5-2-1-ensure-that-pointer-or-array-access-is-demonstrably-within-bounds-of-a-valid-object/)

<sup>57</sup> // Handle an error

**Evaluation of the operand to the sizeof operator shall not contain side**

**Evaluation of the operand to the typeid operator shall not contain side**

The operand of typeid operator is evaluated only if it is a function call which returns a

Providing side effects to typeid operator, which takes place only under special

<sup>20</sup> typeid(sideEffects()); // Non-compliant - sideEffects() function not called <sup>21</sup> typeid(A::f1()); // Non-compliant - A::f1() functions called to determine

&&[, ||, sizeof, typeid or a function passed to condition\\_variable::wait.](http://www.codingstandard.com/rule/5-1-6-do-not-code-side-effects-into-the-right-hand-operands-of-sizeof-typeid-or-a-function-passed-to-condition_variablewait/)

• HIC++ v4.0 [\[8\]](#page-276-4): [5.1.6 Do not code side effects into the right-hand operands of:](http://www.codingstandard.com/rule/5-1-6-do-not-code-side-effects-into-the-right-hand-operands-of-sizeof-typeid-or-a-function-passed-to-condition_variablewait/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M5-3-4 (required, implementation, automated)**

**Rule A5-3-1 (required, implementation, non-automated)**

circumstances, makes the code more difficult to maintain.

<sup>1</sup> // \$Id: A5-3-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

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

84 of 371

<sup>2</sup> #include <typeinfo>

<sup>5</sup> // Implementation <sup>6</sup> return true;

<sup>12</sup> virtual ~A() {}

<sup>18</sup> void f2() noexcept(false)

<sup>3</sup> bool sideEffects() noexcept

<sup>11</sup> static A& f1() noexcept { return a; }

<sup>22</sup> // the polymorphic type

<span id="page-83-0"></span>**6.5.6 Multiplicative operators**

See MISRA C++ 2008 [\[6\]](#page-276-2)

reference to a polymorphic type.

**The right hand operand of the integer division or remainder operators shall**

The result is undefined if the right hand operand of the integer division or the remainder

**Rule A5-5-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A5-5-1.cpp 272338 2017-03-28 08:15:01Z piotr.tanski \$

<sup>4</sup> std::int32\_t division1(std::int32\_t a, std::int32\_t b) noexcept

<sup>6</sup> return (a / b); // Non-compliant - value of b could be zero

<sup>14</sup> return (a / b); // Compliant - value of b checked before division

<sup>18</sup> std::int32\_t x = 20 / 0; // Non-compliant - undefined behavior

<sup>21</sup> 0); // Preconditions check will throw a runtime\_error from

• HIC++ v4.0 [\[8\]](#page-276-4): [5.5.1 Ensure that the right hand operand of the division or](http://www.codingstandard.com/section/5-5-multiplicative-operators/)

**The right hand operand of a shift operator shall lie between zero and one less than the width in bits of the underlying type of the left hand operand.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>23</sup> std::int32\_t remainder = 20 % 0; // Non-compliant - undefined behavior

<sup>8</sup> std::int32\_t division2(std::int32\_t a, std::int32\_t b)

<sup>19</sup> x = division1(20, 0); // Undefined behavior

[remainder operators is demonstrably non-zero.](http://www.codingstandard.com/section/5-5-multiplicative-operators/)

• C++ Core Guidelines [\[10\]](#page-276-6): [ES.105: Don't divide by zero.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-zeroaes105-dont-divide-by-zero)

**Rule M5-8-1 (required, implementation, partially automated)**

<sup>22</sup> // division2() function

<sup>12</sup> throw std::runtime\_error("Division by zero error");

**not be equal to zero.**

**Rationale**

**Example**

<sup>5</sup> {

<sup>7</sup> }

<sup>9</sup> {

<sup>11</sup> {

<sup>13</sup> }

<sup>16</sup> double fn()

**See also**

85 of 371

<sup>20</sup> x = division2(20,

<span id="page-84-0"></span>**6.5.8 Shift operators**

See MISRA C++ 2008 [\[6\]](#page-276-2)

<sup>15</sup> }

<sup>17</sup> {

<sup>24</sup> }

operator is zero.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

<sup>10</sup> if (b == 0)

**A pointer to member virtual function shall only be tested for equality with**

The result of equality comparison between pointer to member virtual function and anything other than null-pointer-constant (i.e. nullptr, see: [A4-10-1\)](#page-56-0) is unspecified.

• HIC++ v4.0 [\[8\]](#page-276-4): [5.7.2 Ensure that a pointer to member that is a virtual function is](http://www.codingstandard.com/rule/5-7-2-ensure-that-a-pointer-to-member-that-is-a-virtual-function-is-only-compared-with-nullptr/)

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 97.1 Neither operand of an equality operator

**The right hand operand of a logical &&, || operators shall not contain side**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

(== or !=) shall be a pointer to a virtual member function.

**Rule M5-14-1 (required, implementation, automated)**

<span id="page-85-0"></span>**6.5.10 Equality operators**

**null-pointer-constant.**

<sup>5</sup> virtual ~A() = default; <sup>6</sup> void f1() noexcept {} <sup>7</sup> void f2() noexcept {}

<sup>8</sup> virtual void f3() noexcept {}

 bool b1 = (&A::f1 == &A::f2); // Compliant bool b2 = (&A::f1 == nullptr); // Compliant bool b3 = (&A::f3 == nullptr); // Compliant bool b4 = (&A::f3 != nullptr); // Compliant bool b5 = (&A::f3 == &A::f1); // Non-compliant

[only compared \(==\) with nullptr.](http://www.codingstandard.com/rule/5-7-2-ensure-that-a-pointer-to-member-that-is-a-virtual-function-is-only-compared-with-nullptr/)

<span id="page-85-1"></span>**6.5.14 Logical AND operator**

See MISRA C++ 2008 [\[6\]](#page-276-2)

**Rationale**

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

<sup>11</sup> void fn()

**See also**

**effects.**

86 of 371

<sup>3</sup> {

<sup>9</sup> }; 10

<sup>12</sup> {

<sup>18</sup> }

**Rule A5-10-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A5-10-1.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

**The ternary conditional operator shall not be used as a sub-expression.**

operators makes the code less readable and more difficult to maintain.

<sup>12</sup> x + (i == 0 ? (x >= 0 ? x : -x) : i); // Non-compliant - nested <sup>13</sup> // conditional operator

<sup>19</sup> : (j > 0 ? j : 0)); // Non-compliant - nested conditional operator

• HIC++ v4.0 [\[8\]](#page-276-4): [5.8.1 Do not use the conditional operator \(?:\) as a sub-](http://www.codingstandard.com/rule/5-8-1-do-not-use-the-conditional-operator-as-a-sub-expression/)

**The semantic equivalence between a binary operator and its assignment**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>14</sup> // and used as a <sup>15</sup> // sub-expression

<span id="page-86-1"></span>**6.5.18 Assignment and compound assignment operation**

**Rule M5-17-1 (required, implementation, non-automated)**

<sup>1</sup> // \$Id: A5-16-1.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

<sup>9</sup> std::int32\_t i = (x >= 0 ? x : 0); // Compliant

Using the result of the ternary conditional operator as an operand or nesting conditional

<span id="page-86-0"></span>**6.5.16 Conditional operator**

<sup>3</sup> constexpr bool fn1(std::int32\_t x)

<sup>5</sup> return (x > 0); // Compliant

<sup>7</sup> std::int32\_t fn2(std::int32\_t x)

<sup>18</sup> ? (j > 0 ? i + j : i)

**operator form shall be preserved.**

[expression.](http://www.codingstandard.com/rule/5-8-1-do-not-use-the-conditional-operator-as-a-sub-expression/)

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-86-2"></span>**6.5.19 Comma operator**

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

87 of 371

**Rule A5-16-1 (required, implementation, automated)**

**Evaluation of constant unsigned integer expressions shall not lead to wrap-**

It is allowed that a condition of the form type-specifier-seq declarator uses an assignment operator. This exception is introduced because alternative mechanisms

**Floating-point expressions shall not be directly or indirectly tested for**

**Before preprocessing, a null statement shall only occur on a line by itself; it may be followed by a comment, provided that the first character following**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M5-18-1 (required, implementation, automated)**

**Rule M5-19-1 (required, implementation, automated)**

**Rule M6-2-1 (required, implementation, automated)**

**Assignment operators shall not be used in sub-expressions.**

for achieving the same effect are cumbersome and error-prone.

**Rule M6-2-3 (required, implementation, automated)**

**the null statement is a white-space character.**

**Rule M6-2-2 (required, implementation, partially automated)**

**The comma operator shall not be used.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-87-1"></span>**6.6 Statements**

Note: Obligation level changed

<span id="page-87-2"></span>**6.6.2 Expression statement**

See MISRA C++ 2008 [\[6\]](#page-276-2)

**equality or inequality.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

88 of 371

**Exception**

Note: This rule applies to bit-fields, too.

**around.**

<span id="page-87-0"></span>**6.5.20 Constant expression**

**The statement forming the body of a switch, while, do ... while or for**

**An if ( condition ) construct shall be followed by a compound statement. The else keyword shall be followed by either a compound statement, or another**

**A switch-label shall only be used when the most closely-enclosing**

**An unconditional throw or break statement shall terminate every non-empty**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-88-0"></span>**6.6.3 Compound statement or block**

See MISRA C++ 2008 [\[6\]](#page-276-2)

**if statement.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

89 of 371

**switch-clause.**

<span id="page-88-1"></span>**6.6.4 Selection statements**

**Rule M6-3-1 (required, implementation, automated)**

**Rule M6-4-1 (required, implementation, automated)**

**Rule M6-4-2 (required, implementation, automated)**

**Rule M6-4-3 (required, implementation, automated)**

**Rule M6-4-4 (required, implementation, automated)**

**Rule M6-4-5 (required, implementation, automated)**

**Rule M6-4-6 (required, implementation, automated)**

**The final clause of a switch statement shall be the default-clause.**

**compound statement is the body of a switch statement.**

**A switch statement shall be a well-formed switch statement.**

**All if ... else if constructs shall be terminated with an else clause.**

**statement shall be a compound statement.**

Note: "'The condition shall be of integral type, enumeration type, or class type. If of class type, the condition is contextually implicitly converted (Clause 4) to an integral or

**A switch statement shall have at least two case-clauses, distinct from the**

A switch statement constructed with less than two case-clauses can be expressed as

enumeration type."' [C++14 Language Standard, 6.4.2 The switch statement]

**Rule M6-4-7 (required, implementation, automated)**

**Rule A6-4-1 (required, implementation, automated)**

Note that a switch statement with no case-clauses is redundant.

// \$Id: A6-4-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

} // Non-compliant, the switch statement is redundant

if (choice == 0) // Compliant, an equivalent if statement

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

See MISRA C++ 2008 [\[6\]](#page-276-2)

**default label.**

an if statement more naturally.

void f1(std::uint8\_t choice) noexcept

void f2(std::uint8\_t choice) noexcept

} // Non-compliant, only 1 case-clause

**Rationale**

**Example**

{

}

{

{

 } else {

{

{

#include <cstdint>

switch (choice)

 default: break;

switch (choice)

 case 0: // ... break;

 default: // ... break;

// ...

90 of 371

**The condition of a switch statement shall not have bool type.**

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 6-4-8 Every switch statement shall have at least one

• HIC++ v4.0 [\[8\]](#page-276-4): [6.1.4 Ensure that a switch statement has at least two case labels,](http://www.codingstandard.com/rule/6-1-4-ensure-that-a-switch-statement-has-at-least-two-case-labels-distinct-from-the-default-label/)

**A for-loop that loops through all elements of the container and does not use**

A for-loop that simply loops through all elements of the container and does not use its loop-counter is equivalent to a range-based for statement that reduces the amount of

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>30</sup> // ...

<sup>34</sup> switch (choice)

<sup>36</sup> case 0: <sup>37</sup> // ... <sup>38</sup> break;

<sup>40</sup> case 1: <sup>41</sup> // ... <sup>42</sup> break;

<sup>44</sup> default: <sup>45</sup> // ... <sup>46</sup> break; <sup>47</sup> } // Compliant

**See also**

**Rationale**

**Example**

91 of 371

<sup>5</sup> {

8

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <iterator> <sup>4</sup> void fn() noexcept

case-clause.

<span id="page-90-0"></span>**6.6.5 Iteration statements**

[distinct from the default label.](http://www.codingstandard.com/rule/6-1-4-ensure-that-a-switch-statement-has-at-least-two-case-labels-distinct-from-the-default-label/)

**its loop-counter shall not be used.**

code to maintain correct loop semantics.

<sup>6</sup> constexpr std::int8\_t arraySize = 7;

**Rule A6-5-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A6-5-1.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

<sup>7</sup> std::uint32\_t array[arraySize] = {0, 1, 2, 3, 4, 5, 6};

<sup>33</sup> // ...

<sup>31</sup> }

<sup>35</sup> {

32

39

43

<sup>48</sup> }

for (std::int8\_t idx = 0; idx < arraySize; ++idx) // Compliant

++idx) // Compliant - for does not loop though all elements

for (std::uint32\_t\* iter = std::begin(array); iter != std::end(array);

for (std::int8\_t idx = 0; idx < arraySize; ++idx) // Non-compliant

array) // Compliant - equivalent to non-compliant loops above

for (std::int8\_t idx = 0; idx < arraySize; ++idx) // Compliant

**Rule A6-5-2 (required, implementation, automated)**

• HIC++ v4.0 [\[8\]](#page-276-4): [6.2.1 Implement a loop that only uses element values as a range-](http://www.codingstandard.com/rule/6-2-1-implement-a-loop-that-only-uses-element-values-as-a-range-based-loop/)

• C++ Core Guidelines [\[10\]](#page-276-6): [ES.71: Prefer a range-for-statement to a for-statement](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-range)

**A for loop shall contain a single loop-counter which shall not have floating-**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

for (std::int8\_t idx = 0; idx < arraySize / 2;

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

<span id="page-91-0"></span> } } }

**See also**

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

**point type.**

92 of 371

[when there is a choice.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-range)

A for loop without a loop-counter is simply a while loop. If this is the desired behavior,

Floating types, as they should not be tested for equality/inequality, are not to be used

// \$Id: A6-5-2.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

 for (std::int32\_t x = 0; x < xlimit && y < ylimit; x++, y++) // Non-compliant, two loop-counters

z += 0.1F) // Non-compliant, float with !=

for (std::int32\_t i = 0; i < ilimit; ++i) // Compliant

which shall not have floating type.

for (float z = 0.0F; z < zlimit; z += 0.1F) // Non-compliant, float with <

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 6-5-1 A for loop shall contain a single loop-counter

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

{

}

{

}

{

<span id="page-92-0"></span> } }

// ...

// ...

// ...

// ...

**See also**

93 of 371

as loop-counters.

#include <cstdint>

void fn() noexcept

std::int32\_t y = 0;

then a while loop is more appropriate.

 constexpr std::int32\_t xlimit = 20; constexpr std::int32\_t ylimit = 15; constexpr float zlimit = 2.5F;

constexpr std::int32\_t ilimit = 100;

for (float z = 0.0F; z != zlimit;

**If loop-counter is not modified by** −− **or** ++**, then, within condition, the loop-**

**The loop-counter shall be modified by one of:** −−**,** ++**,** − = n**, or** + = n**;**

Note: "n remains constant for the duration of the loop" means that "n" can be either a

**A loop-control-variable other than the loop-counter shall not be modified**

**A loop-control-variable other than the loop-counter which is modified in**

Using goto statement significantly complicates the logic, makes the code difficult to read and maintain, and may lead to incorrect resources releases or memory leaks.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**The loop-counter shall not be modified within condition or statement.**

**Rule M6-5-2 (required, implementation, automated)**

**Rule M6-5-3 (required, implementation, automated)**

**Rule M6-5-4 (required, implementation, automated)**

**Rule M6-5-5 (required, implementation, automated)**

**Rule M6-5-6 (required, implementation, automated)**

**Rule A6-6-1 (required, implementation, automated)**

**The goto statement shall not be used.**

**where** n **remains constant for the duration of the loop.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-93-0"></span>**6.6.6 Jump statements**

**Rationale**

**Example**

94 of 371

literal, a constant or constexpr value.

**within condition or expression.**

**statement shall have type bool.**

**counter shall only be used as an operand to** <=**,** <**,** > **or** >=**.**

// goto exit; // Non-compliant - jumping to exit from here crosses ptr

// \$Id: A6-6-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

#include <cstdint>

if (n < 0)

// error

delete ptr;

// ...

// ...

void f2() noexcept

void f3() noexcept

constexpr std::int32\_t loopLimit = 100;

// pointer initialization, compilation

std::int32\_t\* ptr = new std::int32\_t(n);

void f1(std::int32\_t n) noexcept

goto error; // Non-compliant

error:; // Error handling and cleanup

if ((i == j) && (j == k))

for (std::int32\_t i = 0; i < loopLimit; ++i)

for (std::int32\_t j = 0; j < loopLimit; ++j)

for (std::int32\_t k = 0; k < loopLimit; ++k)

goto loop\_break; // Non-compliant

• C++ Core Guidelines [\[10\]](#page-276-6): [ES.76: Avoid goto.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-goto)

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 189 The goto statement shall not be used.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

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

<span id="page-94-0"></span>}

{

{

{

{

 } } } }

loop\_break:; // ...

**See also**

95 of 371

// ...

• C++ Core Guidelines [\[10\]](#page-276-6): [NR.6: Don't: Place all cleanup actions at the end of a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rnr-goto-exit)

**Any label referenced by a goto statement shall be declared in the same block,**

**The goto statement shall jump to a label declared later in the same function**

**The continue statement shall only be used within a well-formed for loop.**

**Constexpr or const specifiers shall be used for immutable data declaration.**

If data is declared to be const or constexpr then its value can not be changed by

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

mistake. Also, such declaration can offer the compiler optimization opportunities.

Note that the constexpr specifier in an object declaration implies const as well.

[function and goto exit.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rnr-goto-exit)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-95-0"></span>**6.7 Declaration**

<span id="page-95-1"></span>**6.7.1 Specifiers**

**Rationale**

**Example**

<sup>4</sup> void fn()

96 of 371

<sup>5</sup> {

<span id="page-95-2"></span><sup>11</sup> }

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <limits>

<sup>8</sup> std::int16\_t x3 =

**body.**

**Rule M6-6-1 (required, implementation, automated)**

**Rule M6-6-2 (required, implementation, automated)**

**Rule M6-6-3 (required, implementation, automated)**

**Rule A7-1-1 (required, implementation, automated)**

<sup>1</sup> //% \$Id: A7-1-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>9</sup> 5; // Non-compliant - x3 is not modified but not declared as

<sup>6</sup> const std::int16\_t x1 = 5; // Compliant <sup>7</sup> constexpr std::int16\_t x2 = 5; // Compliant

<sup>10</sup> // constant (const or constexpr)

**or in a block enclosing the goto statement.**

• C++ Core Guidelines [\[10\]](#page-276-6): [ES.25: Declare objects const or constexpr unless you](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-const)

**The constexpr specifier shall be used for values that can be determined at**

The constexpr specifier declares that it is possible to evaluate the value of the function or variable at compile time, e.g. integral type overflow/underflow, configuration options or some physical constants. The compile-time evaluation can have no side effects so

Note that the constexpr specifier in an object declaration implies const, and when used

Note also that since 2014 C++ Language Standard constexpr specifier in member function declaration no longer implicitly implies that the member function is const.

**See also**

**Rationale**

**Example**

<sup>4</sup> {

<sup>6</sup> }

<sup>10</sup> {

<sup>12</sup> }

<sup>14</sup> {

<sup>13</sup> void fn()

97 of 371

<sup>2</sup> #include <cstdint>

**compile time.**

[want to modify its value later on.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-const)

it is more reliable than const expressions.

in a function declaration it implies inline.

<sup>3</sup> std::int32\_t pow1(std::int32\_t number)

<sup>5</sup> return (number \* number);

<sup>7</sup> constexpr std::int32\_t pow2(

<sup>11</sup> return (number \* number);

<sup>17</sup> std::int32\_t twoSquare =

<sup>19</sup> const std::int32\_t threeSquare =

<sup>22</sup> // can not be static\_assert-ed <sup>23</sup> constexpr std::int32\_t fiveSquare =

<sup>25</sup> static\_assert(fiveSquare == 25,

<sup>28</sup> // constexpr std::int32\_t int32Max =

**Rule A7-1-2 (required, implementation, automated)**

<sup>1</sup> //% \$Id: A7-1-2.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>8</sup> std::int32\_t number) // Possible compile-time computing <sup>9</sup> // because of constexpr specifier

<sup>18</sup> pow1(2); // Non-compliant, possible run-time evaluation

<sup>20</sup> pow1(3); // Non-compliant, possible run-time evaluation

<sup>24</sup> pow2(5); // Compliant, evaluated at compile time

<sup>15</sup> constexpr std::int16\_t i1 = 20; // Compliant, evaluated at compile-time <sup>16</sup> const std::int16\_t i2 = 20; // Non-compliant, possible run-time evaluation

<sup>21</sup> // static\_assert(threeSquare == 9, "pow1(3) did not succeed."); // Value

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>26</sup> "pow2(5) did not succeed."); // Compliant, constexpr <sup>27</sup> // evaluated at compile time

<sup>36</sup> static constexpr double pi = 3.14159265; // Compliant - value of PI can be <sup>37</sup> // determined in compile time

• C++ Core Guidelines [\[10\]](#page-276-6): [Con.5: Use constexpr for values that can be computed](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-constexpr)

**A pointer or reference parameter in a function shall be declared as pointer to**

**CV-qualifiers shall be placed on the right hand side of the type that is a**

If the type is a typedef or a using name, placing const or volatile qualifier on the left hand side may result in confusion over what part of the type the qualification applies

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**const or reference to const if the corresponding object is not modified.**

<sup>39</sup> // constexpr double e = 2.71828182; // Non-compliant - constexprs need

<sup>29</sup> // std::numeric\_limits<std::int32\_t>::max() + 1; //

<sup>30</sup> // Compliant - compilation error due to

<sup>32</sup> }

<sup>34</sup> {

38

41

<sup>43</sup> };

**See also**

**Rationale**

**Example**

98 of 371

<sup>2</sup> #include <cstdint>

<sup>3</sup> using IntPtr = std::int32\_t\*;

<sup>8</sup> std::int32\_t value1 = 10; <sup>9</sup> std::int32\_t value2 = 20;

<sup>11</sup> const IntPtr ptr1 =

<sup>4</sup> using IntConstPtr = std::int32\_t\* const; <sup>5</sup> using ConstIntPtr = const std::int32\_t\*;

<sup>6</sup> void fn(const std::uint8\_t& input) // Compliant

to.

<sup>7</sup> {

10

<sup>33</sup> class A

<sup>35</sup> public:

<sup>31</sup> // compile-time evaluation (integer overflow)

<sup>40</sup> // to be static members, compilation error

**Rule M7-1-2 (required, implementation, automated)**

**Rule A7-1-3 (required, implementation, automated)**

<sup>1</sup> // \$Id: A7-1-3.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<span id="page-97-0"></span><sup>42</sup> constexpr A() = default; // Compliant

[at compile time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-constexpr)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**typedef or a using name.**

&value1; // Non-compliant - deduced type is std::int32\_t\*

// ptr1 = &value2; // Compilation error, ptr1 is read-only variable

// ptr2 = &value2; // Compilation error, ptr2 is read-only variable

// ptr3 = &value2; // Compilation error, ptr3 is read-only variable

const ConstIntPtr ptr5 = &value1; // Non-compliant, type is const

&value1; // Compliant - type is const std::int32\_t\* const

ConstIntPtr ptr4 = &value1; // Compliant - type is const std::int32\_t\*

// std::int32\_t\* const, not const const

• HIC++ v4.0 [\[8\]](#page-276-4): [7.1.4 Place CV-qualifiers on the right hand side of the type they](http://www.codingstandard.com/rule/7-1-4-place-cv-qualifiers-on-the-right-hand-side-of-the-type-they-apply-to/)

This feature was deprecated in the 2011 C++ Language Standard [\[2\]](#page-276-10) and may be

Moreover, most compilers ignore register specifier and perform their own register

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

IntConstPtr ptr3 = &value1; // Compliant - type is std::int32\_t\* const, no

&value1; // Compliant - deduced type is std::int32\_t\* const

// additional qualifiers needed

// std::int32\_t\*

**Rule A7-1-4 (required, implementation, automated)**

// \$Id: A7-1-4.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

std::int32\_t f1(register std::int16\_t number) noexcept // Non-compliant

**The register keyword shall not be used.**

// const, not const std::int32\_t\*

<span id="page-98-0"></span>}

**See also**

**Rationale**

assignments.

#include <cstdint>

**Example**

{

}

{

99 of 371

[apply to](http://www.codingstandard.com/rule/7-1-4-place-cv-qualifiers-on-the-right-hand-side-of-the-type-they-apply-to/)

IntPtr const ptr2 =

ConstIntPtr const ptr6 =

withdrawn in a later version.

return ((number \* number) + number);

void f2(std::int16\_t number) noexcept // Compliant

 register std::int8\_t x = 10; // Non-compliant std::int32\_t result = f1(number); // Compliant

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 140 The register storage class specifier shall

**The auto specifier shall not be used apart from following cases: (1) to declare that a variable has the same type as return type of a function call, (2) to declare that a variable has the same type as initializer of non-fundamental type, (3) to declare parameters of a generic lambda expression, (4) to declare**

Using the auto specifier may lead to unexpected type deduction results, and therefore to developers confusion. In most cases using the auto specifier makes the code less

1. When declaring a variable that is initialized with a function call or initializer of non-fundamental type. Using the auto specifier for implicit type deduction in such cases will ensure that no unexpected implicit conversions will occur. In such case,

• HIC++ v4.0 [\[8\]](#page-276-4): [1.3.2 Do not use the register keyword](http://www.codingstandard.com/rule/1-3-2-do-not-use-the-register-keyword/)

**Rule A7-1-5 (required, implementation, automated)**

**a function template using trailing return type syntax.**

Note that it is allowed to use the auto specifier in following cases:

<sup>1</sup> // \$Id: A7-1-5.cpp 272338 2017-03-28 08:15:01Z piotr.tanski \$

<sup>16</sup> // is returned from v.size() method

explicit type declaration would not aid readability of the code.

2. When declaring a generic lambda expression with auto parameters

3. When declaring a function template using trailing return type syntax

<sup>10</sup> auto x1 = 5; // Non-compliant - initializer is of fundamental type <sup>11</sup> auto x2 = 0.3F; // Non-compliant - initializer is of fundamental type <sup>12</sup> auto x3 = {8}; // Non-compliant - initializer is of fundamental type

<sup>15</sup> auto x4 = v.size(); // Compliant with case (1) - x4 is of size\_t type that

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>11</sup> // ...

**See also**

**Rationale**

readable.

**Example**

<sup>5</sup> class A

100 of 371

4

<sup>6</sup> { <sup>7</sup> };

<sup>9</sup> {

13

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <vector>

<sup>8</sup> void f1() noexcept

<sup>14</sup> std::vector<std::int32\_t> v;

not be used.

<span id="page-99-0"></span><sup>12</sup> }

}; // Compliant with case (2) - lambda1 is of non-fundamental lambda

auto x5 = lambda1(); // Compliant with case (1) - x5 is of

}; // Compliant with cases (2) and (3)

auto f3(T t, U u) noexcept -> decltype(t + u) // Compliant with case (4)

• HIC++ v4.0 [\[8\]](#page-276-4): [7.1.8 Use auto id = expr when declaring a variable to have the](http://www.codingstandard.com/rule/7-1-8-use-auto-id-expr-when-declaring-a-variable-to-have-the-same-type-as-its-initializer-function-call/)

• Google C++ Style Guide [\[11\]](#page-276-7): [Use auto to avoid type names that are noisy,](https://google.github.io/styleguide/cppguide.html#auto)

The typedef specifier can not be easily used for defining alias templates. Also, the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

auto lambda1 = [](auto x, auto y) -> decltype(x + y) {

auto y1 = lambda1(5.0, 10); // Compliant with case (1)

auto B<T>::fn(T t) -> T // Compliant with case (4)

[same type as its initializer function call.](http://www.codingstandard.com/rule/7-1-8-use-auto-id-expr-when-declaring-a-variable-to-have-the-same-type-as-its-initializer-function-call/)

**Rule A7-1-6 (required, implementation, automated)**

• C++ Core Guidelines [\[10\]](#page-276-6): [Use auto.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#S-unclassified)

**The typedef specifier shall not be used.**

typedef syntax makes the code less readable.

[obvious, or unimportant.](https://google.github.io/styleguide/cppguide.html#auto)

auto a = A{}; // Compliant with case (2)

// std::uint16\_t type

auto lambda1 = []() -> std::uint16\_t {

}

{

}

{

}

{

};

{

<span id="page-100-0"></span>}

class B

 public: T fn(T t);

 // ... return t;

**See also**

**Rationale**

101 of 371

return 5U;

void f2() noexcept

return (t + u);

template <typename T>

template <typename T>

return (x + y);

template <typename T, typename U>

// expression type

For defining aliases, as well as template aliases, it is recommended to use the using

Note that active issues related to the using syntax are listed below, in the "See also"

<sup>1</sup> // \$Id: A7-1-6.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>5</sup> typedef std::int32\_t (\*fPointer1)(std::int32\_t); // Non-compliant

<sup>10</sup> // typedef std::int32\_t (\*fPointer3)(T); // Non-compliant - compilation error

• C++ Core Guidelines [\[10\]](#page-276-6): [T.43: Prefer using over typedef for defining aliases](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#t43-prefer-using-over-typedef-for-defining-aliases)

• C++ Standard Core Language Active Issues, Revision 96 [\[17\]](#page-276-11): [1554. Access and](http://www.open-std.org/jtc1/sc22/wg21/docs/cwg_active.html#1554)

• C++ Standard Core Language Defect Reports and Accepted Issues, Revision 96

Declaring an identifier on a separate line makes the identifier declaration easier to find and the source code more readable. Also, combining objects, references and pointers

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[\[17\]](#page-276-11): [1558. Unused arguments in alias template specializations.](http://open-std.org/JTC1/SC22/WG21/docs/cwg_defects.html#1558)

It is permitted to declare an identifier in initialization statement of a for loop.

<sup>7</sup> using fPointer2 = std::int32\_t (\*)(std::int32\_t); // Compliant

<span id="page-101-0"></span><sup>13</sup> using fPointer3 = std::int32\_t (\*)(T); // Compliant

**Rule A7-1-7 (required, implementation, automated) Each identifier shall be declared on a separate line.**

declarations on the same line may become confusing.

<sup>5</sup> typedef std::int32\_t\* ptr; // Compliant <sup>6</sup> typedef std::int32\_t \*pointer, value; // Non-compliant

<sup>1</sup> // \$Id: A7-1-7.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

syntax instead of the typedef.

section.

**Example**

4

6

8

11

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <type\_traits>

<sup>9</sup> // template<typename T>

<sup>12</sup> template <typename T>

[alias templates.](http://www.open-std.org/jtc1/sc22/wg21/docs/cwg_active.html#1554)

**See also**

**Rationale**

**Exception**

**Example**

102 of 371

4

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <vector>

• HIC++ v4.0 [\[8\]](#page-276-4): [7.1.1 Declare each identifier on a separate line in a separate](http://www.codingstandard.com/rule/7-1-1-declare-each-identifier-on-a-separate-line-in-a-separate-declaration/)

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 42 Each expression-statement will be on a

• C++ Core Guidelines [\[10\]](#page-276-6): [NL.20: Don't place two statements on the same line.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-stmt)

**A non-type specifier shall be placed before a type specifier in a declaration.**

Placing a non-type specifier, i.e. typedef, friend, constexpr, register, static, extern, thread\_local, mutable, inline, virtual, explicit, before type specifiers makes the source

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

{

 } 

{

{

<span id="page-102-0"></span> } }

void fn2()

// ...

**See also**

**Rationale**

**Example**

{

class C

public:

private:

103 of 371

code more readable.

 typedef std::int32\_t int1; // Compliant std::int32\_t typedef int2; // Non-compliant

 virtual inline void f1(); // Compliant inline virtual void f2(); // Compliant void virtual inline f3(); // Non-compliant

#include <cstdint>

[declaration.](http://www.codingstandard.com/rule/7-1-1-declare-each-identifier-on-a-separate-line-in-a-separate-declaration/)

separate line.

void fn1() noexcept

 std::int32\_t x = 0; // Compliant std::int32\_t y = 7, \*p1 = nullptr; // Non-compliant std::int32\_t const \*p2, z = 1; // Non-compliant

std::vector<std::int32\_t> v{1, 2, 3, 4, 5};

++iter) // Compliant by exception

for (auto iter{v.begin()}, end{v.end()}; iter != end;

**Rule A7-1-8 (required, implementation, automated)**

// \$Id: A7-1-8.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

• HIC++ v4.0 [\[8\]](#page-276-4): [7.1.3 Do not place type specifiers before non-type specifiers in a](http://www.codingstandard.com/rule/7-1-3-do-not-place-type-specifiers-before-non-type-specifiers-in-a-declaration/)

**An expression with enum underlying type shall only have values**

It is unspecified behavior if the evaluation of an expression with enum underlying type yields a value which does not correspond to one of the enumerators of the enumeration.

Additionally, other rules in this standard assume that objects of enum type only contain values corresponding to the enumerators. This rule ensures the validity of these

One way of ensuring compliance when converting to an enumeration is to use a switch

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>14</sup> std::int32\_t mutable x; // Non-compliant <sup>15</sup> mutable std::int32\_t y; // Compliant

**Rule A7-2-1 (required, implementation, automated)**

**corresponding to the enumerators of the enumeration.**

<sup>1</sup> // \$Id: A7-2-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>16</sup> };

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

104 of 371

<sup>2</sup> #include <cstdint>

<sup>12</sup> switch (number)

<sup>17</sup> break;

<sup>14</sup> case 0:

<sup>19</sup> case 1:

<sup>3</sup> enum class E : std::uint8\_t

<sup>9</sup> E convert1(std::uint8\_t number) noexcept

<sup>16</sup> result = E::Ok; // Compliant

<sup>21</sup> result = E::Repeat; // Compliant

<sup>11</sup> E result = E::Ok; // Compliant

[declaration.](http://www.codingstandard.com/rule/7-1-3-do-not-place-type-specifiers-before-non-type-specifiers-in-a-declaration/)

<span id="page-103-0"></span>**6.7.2 Enumeration declaration**

result = static\_cast<E>(val); // Non-compliant - value 3 does not

static\_cast<E>(0); // Compliant - value 0 corresponds to E::Ok

 E result = static\_cast<E>(userInput); // Non-compliant - the range of // userInput may not correspond to

result = static\_cast<E>(userInput); // Compliant - the range of

// it to E enumerator

**Rule A7-2-2 (required, implementation, automated)**

**Enumeration underlying base type shall be explicitly defined.**

// userInput checked before casting

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 7-2-1 An expression with enum underlying type shall

only have values corresponding to the enumerators of the enumeration.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// any of E's enumerators

// correspond to any of E's

// enumerators

break;

break;

break;

result =

break;

return result;

return result;

return result;

**See also**

105 of 371

 E result = E::Error; if (userInput < 3)

default:

result = E::Error; // Compliant

constexpr std::int8\_t val = 3;

E convert2(std::uint8\_t userInput) noexcept

E convert3(std::uint8\_t userInput) noexcept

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

<span id="page-104-0"></span>}

The enumeration underlying type is implementation-defined, with the only restriction that the type must be able to represent the enumeration values. Although scoped enum will implicitly define an underlying type of int, the underlying base type of enumeration should always be explicitly defined with a type that will be large enough to store all

// \$Id: A7-2-2.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

enum E4 : std::uint8\_t // Compliant - violating another rule

enum class E5 : std::uint8\_t // Non-compliant - will not compile

// E5\_1, // E5\_1 = 256 which is outside of range of underlying type

// E5\_2 // E5\_2 = 257 which is outside of range of underlying type

• HIC++ v4.0 [\[8\]](#page-276-4): [7.2.1 Use an explicit enumeration base and ensure that it is large](http://www.codingstandard.com/rule/7-2-1-use-an-explicit-enumeration-base-and-ensure-that-it-is-large-enough-to-store-all-enumerators/)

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

<span id="page-105-0"></span>};

 E10, E11, E12 };

 E20, E21, E22 };

 E30, E31, E32 };

 E40, E41, E42 };

E50 = 255,

**See also**

106 of 371

// std::uint8\_t

// std::uint8\_t

// - compilation error

// - compilation error

[enough to store all enumerators](http://www.codingstandard.com/rule/7-2-1-use-an-explicit-enumeration-base-and-ensure-that-it-is-large-enough-to-store-all-enumerators/)

If unscoped enumeration enum is declared in a global scope, then its values can redeclare constants declared with the same identifier in the global scope. This may

Using enum-class as enumeration encloses its enumerators in its inner scope and

Note that enum class enumerators disallow implicit conversion to numeric values.

// static std::int32\_t E1\_0 = 5; // E1\_0 symbol redeclaration, compilation

static std::int32\_t E20 = 5; // No redeclarations, no compilation error

f1(E11); // Implicit conversion from enum to std::int32\_t type

E2::E21)); // Only explicit conversion allows to

// f1(E2::E2\_1); // Implicit conversion not possible, compilation error

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A7-2-3 (required, implementation, automated)**

**Rationale**

**Example**

{

{

 { } 

{

 E10, E11, E12 }; 

 E20, E21, E22 }; 

// error

void f2()

f1(0);

107 of 371

#include <cstdint>

lead to developer's confusion.

prevent redeclaring identifiers from outer scope.

enum E1 : std::int32\_t // Non-compliant

enum class E2 : std::int32\_t // Compliant

extern void f1(std::int32\_t number)

f1(static\_cast<std::int32\_t>(

**Enumerations shall be declared as scoped enum classes.**

// \$Id: A7-2-3.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

• C++ Core Guidelines [\[10\]](#page-276-6): [Enum.3: Prefer class enums over "'plain"' enums.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-class)

**In an enumeration, either (1) none, (2) the first or (3) all enumerators shall be**

Explicit initialization of only some enumerators in an enumeration, and relying on

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 8-5-3 In an enumerator list, the = construct shall not be used to explicitly initialize members other than the first, unless all items are

• HIC++ v4.0 [\[8\]](#page-276-4): [7.2.2 Initialize none, the first only or all enumerators in an](http://www.codingstandard.com/rule/7-2-2-initialize-none-the-first-only-or-all-enumerators-in-an-enumeration/)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

compiler to initialize the remaining ones, may lead to developer's confusion.

<sup>37</sup> // pass E2\_1 value to f1() function

**Rule A7-2-4 (required, implementation, automated)**

<sup>1</sup> //% \$Id: A7-2-4.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>9</sup> enum class Enum2 : std::uint32\_t // Compliant (none)

<sup>15</sup> enum class Enum3 : std::uint32\_t // Compliant (the first)

<sup>21</sup> enum class Enum4 : std::uint32\_t // Compliant (all)

<span id="page-107-0"></span><sup>38</sup> }

**See also**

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

108 of 371

explicitly initialized.

[enumeration.](http://www.codingstandard.com/rule/7-2-2-initialize-none-the-first-only-or-all-enumerators-in-an-enumeration/)

<sup>2</sup> #include <cstdint>

<sup>3</sup> enum class Enum1 : std::uint32\_t

<sup>6</sup> Two = 2, // Non-compliant

**The global namespace shall only contain main, namespace declarations and**

**The identifier main shall not be used for a function other than the global**

See: [Using-directive](http://en.cppreference.com/w/cpp/language/namespace#Using-directives) [\[15\]](#page-276-9) concerns an inclusion of specific namespace with all its types,

**Multiple declarations for an identifier in the same namespace shall not**

**Using-directives and using-declarations (excluding class scope or function**

See: [Using-declaration](http://en.cppreference.com/w/cpp/language/using_declaration) [\[15\]](#page-276-9) concerns an inclusion of specific type, e.g. using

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

<span id="page-108-0"></span>**6.7.3 Namespaces**

**extern "C" declarations.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

e.g. using namespace std.

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-108-1"></span>**6.7.4 The asm declaration**

std::string.

109 of 371

**function main.**

**Rule A7-4-1 (required, implementation, automated)**

Inline assembly code restricts the portability of the code.

<sup>1</sup> // \$Id: A7-4-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

**The asm declaration shall not be used.**

<sup>3</sup> std::int32\_t fn1(std::int32\_t b) noexcept

<sup>13</sup> : "r"(b)); // Non-compliant

<sup>16</sup> std::int32\_t fn2(std::int32\_t b) noexcept

<sup>20</sup> ret += b; // Compliant - equivalent to asm(...) above

• HIC++ v4.0 [\[8\]](#page-276-4): [7.5.1 Do not use the asm declaration.](http://www.codingstandard.com/section/7-5-the-asm-declaration/)

**Rule M7-4-1 (required, implementation, non-automated)**

**Rule M7-4-2 (required, implementation, automated)**

**Rule M7-4-3 (required, implementation, automated)**

**Assembly language shall be encapsulated and isolated.**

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

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

110 of 371

<sup>11</sup> "popq %%rax" <sup>12</sup> : "=r"(ret)

<sup>14</sup> return ret;

<span id="page-109-0"></span><sup>21</sup> return ret;

**See also**

<sup>19</sup> // ...

**A function shall not return a reference or a pointer to an automatic variable**

**The address of an object with automatic storage shall not be assigned to another object that may persist after the first object has ceased to exist.**

Note: C++ specifies that binding a temporary object (e.g. automatic variable returned from a function) to a reference to const prolongs the lifetime of the temporary to the

Note: Rule 7-5-2 concerns C++11 smart pointers, i.e. std::unique\_ptr, std::shared\_ptr

**A function shall not return a reference or a pointer to a parameter that is**

"[...] Where a parameter is of const reference type a temporary object is introduced if

Any attempt to dereferencing an object which outlived its scope will lead to undefined

References to const bind to both lvalues and rvalues, so functions that accept parameters passed by reference to const should expect temporary objects too. Returning a pointer or a reference to such an object leads to undefined behavior on

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

needed (7.1.6, 2.13, 2.13.5, 8.3.4, 12.2)." [C++14 Language Standard [\[3\]](#page-276-1)]

**Rule M7-5-1 (required, implementation, non-automated)**

**Rule M7-5-2 (required, implementation, non-automated)**

**Rule A7-5-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A7-5-1.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

<sup>6</sup> explicit A(std::uint8\_t n) : number(n) {}

**(including parameters), defined within the function.**

<span id="page-110-0"></span>**6.7.5 Linkage specification**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

lifetime of the reference.

and std::weak\_ptr, too.

**Rationale**

behavior.

accessing it.

<sup>2</sup> #include <cstdint>

<sup>7</sup> ~A() { number = 0U; } <sup>8</sup> // Implementation

**Example**

<sup>3</sup> class A

<sup>5</sup> public:

<sup>10</sup> private:

111 of 371

<sup>4</sup> {

9

**passed by reference to const.**

 const A& fn1(const A& ref) noexcept // Non-compliant - the function returns a // reference to const reference parameter // which may bind to temporary objects. // According to C++14 Language Standard, it

 const A& fn2(A& ref) noexcept // Compliant - non-const reference parameter does // not bind to temporary objects, it is allowed // that the function returns a reference to such

const A\* fn3(const A& ref) noexcept // Non-compliant - the function returns a

T& fn4(T& v) // Compliant - the function will not bind to temporary objects

 const A& ref1 = fn1(a); // fn1 called with an lvalue parameter from an // outer scope, ref1 refers to valid object const A& ref2 = fn2(a); // fn2 called with an lvalue parameter from an // outer scope, ref2 refers to valid object const A\* ptr1 = fn3(a); // fn3 called with an lvalue parameter from an // outer scope, ptr1 refers to valid object

 const A& ref3 = fn4(a); // fn4 called with T = A, an lvalue parameter from // an outer scope, ref3 refers to valid object

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

const A& ref4 = fn1(A{10}); // fn1 called with an rvalue parameter

// is undefined whether a temporary object is introduced for const

// is undefined whether a temporary object is introduced for const

// a parameter

 // pointer to const reference parameter // which may bind to temporary objects. // According to C++14 Language Standard, it

std::uint8\_t number;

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

 // reference // parameter

 // ... return ref;

 // ... return ref;

 // reference // parameter

// ...

 // ... return v;

A a{5};

112 of 371

return &ref;

void f() noexcept

template <typename T>

• MISRA C++ 2008 [\[6\]](#page-276-2): A function shall not return a reference or a pointer to a

As the stack space is limited resource, use of recursion may lead to stack overflow at

Recursion in variadic template functions used to process template arguments does not violate this rule, as variadic template arguments are evaluated at compile time and the

Recursion of a constexpr function does not violate this rule, as it is evaluated at compile

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>62</sup> // (temporary), ref3 refers to destroyed object <sup>63</sup> // A const& ref5 = fn2(A{10}); // Compilation <sup>64</sup> // error - invalid initialization of non-const

<sup>66</sup> const A\* ptr2 = fn3(A{15}); // fn3 called with an rvalue parameter <sup>67</sup> // (temporary), ptr2 refers to destroyted

<sup>69</sup> // const A& ref6 = fn4(A{20}); // Compilation error - invalid

parameter that is passed by reference or const reference.

**Functions shall not call themselves, either directly or indirectly.**

run-time. It also may limit the scalability and portability of the program.

Recursion can be replaced with loops, iterative algorithms or worklists.

<sup>1</sup> // \$Id: A7-5-2.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>11</sup> number = number \* fn1(number - 1); // Non-compliant

 static std::int32\_t fn1(std::int32\_t number); static std::int32\_t fn2(std::int32\_t number); static std::int32\_t fn3(std::int32\_t number); static std::int32\_t fn4(std::int32\_t number);

<sup>7</sup> std::int32\_t fn1(std::int32\_t number)

<sup>16</sup> std::int32\_t fn2(std::int32\_t number)

**Rule A7-5-2 (required, implementation, automated)**

<sup>65</sup> // reference

<sup>68</sup> // object

<sup>71</sup> }

**See also**

**Rationale**

**Exception**

time.

<sup>8</sup> {

<sup>10</sup> {

<sup>12</sup> }

13

<sup>15</sup> }

**Example**

<sup>2</sup> #include <cstdint>

<sup>9</sup> if (number > 1)

<sup>14</sup> return number;

113 of 371

call depth is known.

<span id="page-112-0"></span><sup>70</sup> // initialization of non-const reference

for (std::int32\_t n = number; n > 1; --n) // Compliant

number = number \* fn3(number - 1); // Non-compliant

number = number \* fn3(number - 1); // Non-compliant

 return first + fn5(args...); // Compliant by exception - all of the // arguments are known during compile time

 std::int32\_t sum = fn5<std::int32\_t, std::uint8\_t, float, double>( 10, 5, 2.5, 3.5); // An example call to variadic template function

return fn5(x, --n); // Compliant by exception - recursion evaluated at

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

constexpr std::int32\_t fn7(std::int32\_t x, std::int8\_t n)

// compile time

number = number \* (n - 1);

std::int32\_t fn3(std::int32\_t number)

std::int32\_t fn4(std::int32\_t number)

template <typename T, typename... Args>

T fn5(T first, Args... args)

std::int32\_t fn6() noexcept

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

{

 // ... return sum;

if (n >= 0)

x += x;

114 of 371

{

}

{

}

{

}

return number;

if (number > 1)

return number;

if (number == 1)

return number;

T fn5(T value)

return value;

template <typename T>

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 7-5-4 Functions should not call themselves, either

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 119 Functions shall not call themselves, either

• HIC++ v4.0 [\[8\]](#page-276-4): [5.2.2 Ensure that functions do not call themselves, either directly](http://www.codingstandard.com/rule/5-2-2-ensure-that-functions-do-not-call-themselves-either-directly-or-indirectly/)

**An init-declarator-list or a member-declarator-list shall consist of a single**

**When declaring function templates, the trailing return type syntax shall be**

Use of trailing return type syntax avoids a fully qualified return type of a function along

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

directly or indirectly (i.e. recursion shall not be allowed).

**Rule M8-0-1 (required, implementation, automated)**

**init-declarator or member-declarator respectively.**

**Rule A8-2-1 (required, implementation, automated)**

**used if the return type depends on the type of parameters.**

<sup>1</sup> // \$Id: A8-2-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>68</sup> }

<sup>70</sup> }

<sup>69</sup> return x;

**See also**

directly or indirectly.

[or indirectly.](http://www.codingstandard.com/rule/5-2-2-ensure-that-functions-do-not-call-themselves-either-directly-or-indirectly/)

<span id="page-114-0"></span>**6.8 Declarators**

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-114-2"></span>**6.8.2 Ambiguity resolution**

with the typename keyword.

<sup>7</sup> using Type = std::int32\_t;

<sup>9</sup> Type f(T const&) noexcept;

<span id="page-114-1"></span>**6.8.0 General**

**Rationale**

**Example**

<sup>4</sup> class A

<sup>6</sup> public:

115 of 371

<sup>5</sup> {

8

<sup>2</sup> #include <cstdint> <sup>3</sup> template <typename T>

• HIC++ v4.0 [\[8\]](#page-276-4): [7.1.7 Use a trailing return type in preference to type](http://www.codingstandard.com/rule/7-1-7-use-a-trailing-return-type-in-preference-to-type-disambiguation-using-typename/)

**Parameters in an overriding virtual function shall either use the same default arguments as the function they override, or else shall not specify any default**

Note: Overriding non-virtual functions in a subclass is called function "hiding" or

Passing arguments via an ellipsis bypasses the type checking performed by the compiler. Additionally, passing an argument with non-POD class type leads to

Variadic templates offer a type-safe alternative for ellipsis notation. If use of a variadic template is not possible, function overloading or function call chaining can

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>13</sup> typename A<T>::Type A<T>::f(T const&) noexcept // Non-compliant

<sup>18</sup> auto A<T>::g(T const&) noexcept -> Type // Compliant

**Rule M8-3-1 (required, implementation, automated)**

**Rule A8-4-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A8-4-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

**Functions shall not be defined using the ellipsis notation.**

[disambiguation using typename.](http://www.codingstandard.com/rule/7-1-7-use-a-trailing-return-type-in-preference-to-type-disambiguation-using-typename/)

<span id="page-115-0"></span>**6.8.3 Meaning of declarators**

<sup>10</sup> Type g(T const&) noexcept;

<sup>12</sup> template <typename T>

<sup>15</sup> // Implementation

<sup>17</sup> template <typename T>

<sup>20</sup> // Implementation

**arguments.**

**Rationale**

undefined behavior.

be considered.

**Example**

116 of 371

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-115-1"></span>**6.8.4 Function definitions**

"redefining". It is prohibited by [A10-2-1.](#page-131-0)

**See also**

<sup>11</sup> };

<sup>14</sup> {

<sup>16</sup> }

<sup>19</sup> {

<sup>21</sup> }

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 8-4-1 Functions shall not be defined using the ellipsis

• C++ Core Guidelines [\[10\]](#page-276-6): [Type.8: Avoid reading from varargs or passing vararg](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#SS-type)

**The identifiers used for the parameters in a re-declaration of a function shall**

**All exit paths from a function with non-void return type shall have an explicit**

In a function with non-void return type, return expression gives the value that the function returns. The absence of a return with an expression leads to undefined

A function may additionally exit due to exception handling (i.e. a throw statement).

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[8\]](#page-276-4): [14.1.1 Use variadic templates rather than an ellipsis.](http://www.codingstandard.com/section/14-1-template-declarations/)

[arguments. Prefer variadic template parameters instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#SS-type)

**Rule M8-4-2 (required, implementation, automated)**

**Rule A8-4-2 (required, implementation, automated)**

**be identical to those in the declaration.**

**return statement with an expression.**

behavior (and the compiler may not give an error).

<sup>4</sup> std::int32\_t f1() noexcept // Non-compliant

<sup>7</sup> std::int32\_t f2(std::int32\_t x) noexcept(false)

<sup>1</sup> // \$Id: A8-4-2.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>3</sup> void print1(char\* format, ...) // Non-compliant - variadic arguments are used

<sup>9</sup> void print2(const First& first, const Rest&... args) // Compliant

2

<sup>4</sup> {

<sup>6</sup> } 7

<sup>10</sup> {

<sup>12</sup> }

<sup>5</sup> // ...

<span id="page-116-0"></span><sup>11</sup> // ...

**See also**

**Rationale**

**Exception**

**Example**

117 of 371

<sup>5</sup> { <sup>6</sup> }

<sup>8</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

notation.

See MISRA C++ 2008 [\[6\]](#page-276-2)

<sup>8</sup> template <typename First, typename... Rest>

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 8-4-3 All exit paths from a function with non-void

• SEI CERT C++ [\[9\]](#page-276-5): [MSC52-CPP. Value-returning functions must return a value](https://www.securecoding.cert.org/confluence/display/cplusplus/MSC52-CPP.+Value-returning+functions+must+return+a+value+from+all+exit+paths)

**A function identifier shall either be used to call the function or it shall be**

**In an initialization list, the order of initialization shall be following: (1) virtual base classes in depth and left to right order of the inheritance graph, (2) direct base classes in left to right order of inheritance list, (3) non-static data**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

return type shall have an explicit return statement with an expression.

**Rule M8-4-4 (required, implementation, automated)**

**Rule M8-5-1 (required, implementation, automated)**

**Rule A8-5-1 (required, implementation, automated)**

**All variables shall have a defined value before they are used.**

**members in the order they were declared in the class definition.**

<sup>11</sup> throw std::logic\_error("Logic Error"); // Compliant by exception

<sup>20</sup> throw std::logic\_error("Logic Error"); // Compliant by exception

<sup>9</sup> if (x > 100)

<sup>14</sup> return x; // Compliant

<sup>18</sup> if (x > 100 || y > 100)

<sup>24</sup> return (y - x); // Compliant

<sup>26</sup> return (x - y); // Compliant

[from all exit paths.](https://www.securecoding.cert.org/confluence/display/cplusplus/MSC52-CPP.+Value-returning+functions+must+return+a+value+from+all+exit+paths)

**preceded by &.**

<span id="page-117-0"></span>**6.8.5 Initilizers**

118 of 371

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

<sup>16</sup> std::int32\_t f3(std::int32\_t x, std::int32\_t y)

<sup>10</sup> {

<sup>12</sup> }

13

<sup>15</sup> }

<sup>17</sup> {

<sup>19</sup> {

<sup>21</sup> }

<sup>23</sup> {

<sup>25</sup> }

<span id="page-117-1"></span><sup>27</sup> }

<sup>22</sup> if (y > x)

**See also**

To avoid confusion and possible use of uninitialized data members, it is recommended

Regardless of the order of member initializers in a initialization list, the order of

• Virtual base classes in depth and left to right order of the inheritance graph.

Note that "The order of derivation is relevant only to determine the order of default initialization by constructors and cleanup by destructors." [C++14 Language Standard

• Direct non-virtual base classes in left to right order of inheritance list.

• Non-static member data in order of declaration in the class definition.

// C() : A(), B() { } // Non-compliant - incorrect order of initialization

class F : public virtual A, public B, public virtual D, public E

F() : A(), D(), B(), E(), number1(0), number2(0U) {} // Compliant

: B(), E(), A(), D(), number1(oth.number1), number2(oth.number2)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

that the initialization list matches the actual initialization order.

// \$Id: A8-5-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

**Rationale**

[\[3\]](#page-276-1)]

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

119 of 371

{

F(F const& oth)

 } // Non-compliant - incorrect // order of initialization

**Example**

 #include <cstdint> #include <string>

class C : public virtual B, public A

C() : B(), A(), s() {} // Compliant

initialization is always:

• HIC++ v4.0 [\[8\]](#page-276-4)[:12.4.4 Write members in an initialization list in the order in which](http://www.codingstandard.com/rule/12-4-4-write-members-in-an-initialization-list-in-the-order-in-which-they-are-declared/)

**Braces shall be used to indicate and match the structure in the non-zero**

**Braced-initialization {}, without equals sign, shall be used for variable**

Braced-initialization using {} braces is simpler and less ambiguous than other forms of initialization. It is also safer, because it does not allow narrowing conversions for

The use of an equals sign for initialization misleads into thinking that an assignment is taking place, even though it is not. For built-in types like int, the difference is academic, but for user-defined types, it is important to explicitly distinguish initialization from

Note that most vexing parse is a form of syntactic ambiguity resolution in C++, e.g. "Class c()" could be interpreted either as a variable definition of class "Class" or a

Note that in order to avoid grammar ambiguities, it is highly recommended to use only

If a class declares both a constructor taking std::initializer\_list argument and a constructor which invocation will be ignored in favor of std::initializer\_list constructor,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

35

<span id="page-119-0"></span><sup>39</sup> };

<sup>36</sup> private:

**See also**

<sup>37</sup> std::int32\_t number1; <sup>38</sup> std::uint8\_t number2;

[they are declared](http://www.codingstandard.com/rule/12-4-4-write-members-in-an-initialization-list-in-the-order-in-which-they-are-declared/)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**initialization.**

**Rationale**

**Exception**

**Example**

120 of 371

<sup>2</sup> #include <cstdint>

<sup>4</sup> void f1() noexcept

<sup>3</sup> #include <initializer\_list>

**Rule M8-5-2 (required, implementation, automated)**

**Rule A8-5-2 (required, implementation, automated)**

numeric values, and it is immune to C++'s most vexing parse.

assignment, because different function calls are involved.

function declaration which returns an object of type "Class".

this rule is not violated by calling a constructor using () parentheses.

<sup>1</sup> // \$Id: A8-5-2.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

braced-initialization {} within templates.

**initialization of arrays and structures.**

 7.9; // Non-compliant - x1 becomes 7 without compilation error // std::int32\_t y {7.9}; // Compliant - compilation error, narrowing

std::int8\_t x3 = {50}; // Non-compliant - std::int8\_t x3 {50} is equivalent

1.0; // Non-compliant - implicit conversion from double to std::int8\_t

std::int8\_t x5 = 300; // Non-compliant - narrowing occurs implicitly

A(std::int32\_t first, std::int32\_t second) : x{first}, y{second} {}

C(std::int32\_t first, std::int32\_t second) : x{first}, y{second} {}

C(std::initializer\_list<std::int32\_t> list) : x{0}, y{0} {}

A a1{1, 5}; // Compliant - calls constructor of class A

B b1{5, 0}; // Compliant - struct members initialization

// C(std::int32\_t, std::int32\_t) constructor

// called with an empty initializer\_list

A a2 = {1, 5}; // Non-compliant - calls a default constructor of class A

// and not copy constructor or assignment operator.

C c1{2, 2}; // Compliant - C(std::initializer\_list<std::int32\_t>)

C c2(2, 2); // Compliant by exception - this is the only way to call

C c3{{}}; // Compliant - C(std::initializer\_list<std::int32\_t>) constructor

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

{

}

{

};

{

 }; class C

{

};

{

class A

public:

private:

struct B

public:

private:

 std::int32\_t x; std::int32\_t y;

 std::int16\_t x; std::int16\_t y;

 std::int32\_t x; std::int32\_t y;

void f2() noexcept

A a3(1, 5); // Non-compliant

// constructor is

// called

// is

121 of 371

std::int32\_t x1 =

std::int8\_t x4 =

std::int8\_t x2{50}; // Compliant

std::int8\_t x6(x5); // Non-compliant

// and more readable

<sup>56</sup> C c4({2, 2}); // Compliant by exception -

<sup>58</sup> // constructor is called

<sup>65</sup> T v2{x}; // Compliant - v2 is a variable

<sup>60</sup> template <typename T, typename U> <sup>61</sup> void f1(T t, U u) noexcept(false)

<sup>64</sup> T v1(x); // Non-compliant

<sup>63</sup> std::int32\_t x = 0;

<sup>67</sup> // Compilation error

[ambiguities.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namert-castat68-use--rather-than--within-templates-to-avoid-ambiguities)

objects.

**initialization.**

always be of std::initializer\_list type.

**Rationale**

**Example**

122 of 371

<sup>5</sup> {

<sup>2</sup> #include <cstdint>

<sup>4</sup> void fn() noexcept

<sup>3</sup> #include <initializer\_list>

<sup>69</sup> void f3() noexcept

**See also**

<sup>59</sup> };

<sup>62</sup> {

<sup>68</sup> };

<sup>70</sup> {

<sup>72</sup> }

<sup>57</sup> // C(std::initializer\_list<std::int32\_t>)

<sup>66</sup> // auto y = T(u); // Non-compliant - is it construction or cast?

<sup>71</sup> f1(0, "abcd"); // Compile-time error, cast from const char\* to int

• C++ Core Guidelines [\[10\]](#page-276-6): [ES.23 Prefer the {} initializer syntax.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-list)

**Rule A8-5-3 (required, implementation, automated)**

will be introduced into the C++ Language Standard with C++17.

<sup>1</sup> // \$Id: A8-5-3.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>7</sup> // not compliant with A8-5-2.

• C++ Core Guidelines [\[10\]](#page-276-6): [T.68: Use {} rather than \(\) within templates to avoid](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namert-castat68-use--rather-than--within-templates-to-avoid-ambiguities)

• Effective Modern C++ [\[12\]](#page-276-12): Item 7. Distinguish between () and {} when creating

**A variable of type auto shall not be initialized using {} or ={} braced-**

If an initializer of a variable of type auto is enclosed in braces, then the result of type deduction may lead to developer confusion, as the variable initialized using {} or ={} will

Note that some compilers, e.g. GCC or Clang, can implement this differently initializing a variable of type auto using {} will deduce an integer type, and initializing using ={} will deduce a std::initializer\_list type. This is desirable type deduction which

<sup>6</sup> auto x1(10); // Compliant - the auto-declared variable is of type int, but

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>8</sup> auto x2{10}; // Non-compliant - according to C++14 standard the

<sup>12</sup> // non-compliant with A8-5-2.

initialization of a class with a list of its elements.

<sup>11</sup> A(std::initializer\_list<std::int32\_t> list)

<sup>13</sup> // of objects

<sup>1</sup> // \$Id: A8-5-4.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

<sup>15</sup> std::int8\_t x5{10}; // Compliant

<sup>16</sup> }

**See also**

**Rationale**

**Example**

<sup>6</sup> class A

<sup>8</sup> public:

<sup>7</sup> {

<sup>14</sup> {

<sup>16</sup> }

17

<sup>15</sup> // ...

<sup>18</sup> private:

123 of 371

<sup>2</sup> #include <algorithm> <sup>3</sup> #include <cstdint>

<sup>5</sup> #include <vector>

<sup>4</sup> #include <initializer\_list>

<sup>9</sup> A() : x(0), y(0) {}

objects.

<sup>9</sup> // auto-declared variable is of type std::initializer\_list. <sup>10</sup> // However, it can behave differently on different compilers. <sup>11</sup> auto x3 = 10; // Compliant - the auto-declared variable is of type int, but

<sup>13</sup> auto x4 = {10}; // Non-compliant - the auto-declared variable is of type <sup>14</sup> // std::initializer\_list, non-compliant with A8-5-2.

• Effective Modern C++ [\[12\]](#page-276-12): Item 2. Understand auto type deduction.

**Rule A8-5-4 (advisory, implementation, non-automated)**

**defined in classes that internally store a collection of objects.**

to avoid implicit calls to wrongly deduced constructor candidate of a class.

<sup>10</sup> A(std::int32\_t first, std::int32\_t second) : x(first), y(second) {}

<sup>12</sup> : x(0), y(0) // Non-compliant - class A does not store a collection

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• Effective Modern C++ [\[12\]](#page-276-12): Item 7. Distinguish between () and {} when creating

**A constructor taking parameter of type std::initializer\_list shall only be**

If an object is initialized using {} braced-initialization, the compiler strongly prefers constructor taking parameter of type std::initializer\_list to other constructors. Usage of constructors taking parameter of type std::initializer\_list needs to be limited in order

A class that internally stores a collection of objects is the case in which constructors taking parameter of type std::initializer\_list are reasonable, allowing readable

B(std::int32\_t size, std::int32\_t value) : collection(size, value) {}

list) // Compliant - class B stores a collection of objects

: array{0} // Compliant - class C stores a collection of objects

: C{list} // Compliant - class D inherits a collection of objects

: container{list} // Compliant - class E stores class C which

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// stores a collection of objects

 std::int32\_t x; std::int32\_t y;

B() : collection() {}

: collection(

B(std::initializer\_list<std::int32\_t> list)

std::vector<std::int32\_t> collection;

C(std::initializer\_list<std::int32\_t> list)

static constexpr std::int32\_t size = 100;

D(std::initializer\_list<std::int32\_t> list)

E(std::initializer\_list<std::int32\_t> list)

// from class C

std::copy(list.begin(), list.end(), array);

 }; class B

{

public:

 { }

private:

public:

{

}

private:

public:

 { } }; class E

public:

 { }

124 of 371

E() : container() {}

{

class D : public C

D() : C() {}

};

{

C() : array{0} {}

std::int32\_t array[size];

 }; class C

{

 A a2{{}}; // Calls A::A(std::initializer\_list<std::int32\_t>) A a3{0, 1}; // Calls A::A(std::initializer\_list<std::int32\_t>)

 B b2{{}}; // Calls B::B(std::initializer\_list<std::int32\_t>) B b3{1, 2}; // Calls B::B(std::initializer\_list<std::int32\_t>)

 C c2{{}}; // Calls C::C(std::initializer\_list<std::int32\_t>) C c3{1, 2, 3}; // Calls C::C(std::initializer\_list<std::int32\_t>)

 D d2{{}}; // Calls D::D(std::initializer\_list<std::int32\_t>) D d3{1, 2, 3}; // Calls D::D(std::initializer\_list<std::int32\_t>)

 E e2{{}}; // Calls E::E(std::initializer\_list<std::int32\_t>) E e3{1, 2, 3}; // Calls E::E(std::initializer\_list<std::int32\_t>)

**Rule M9-3-1 (required, implementation, automated)**

• Effective Modern C++ [\[12\]](#page-276-12): Item 7. Distinguish between () and {} when creating

**Const member functions shall not return non-const pointers or references**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

A a4(0, 1); // Calls A::A(std::int32\_t, std::int32\_t)

B b4(10, 0); // Calls B::B(std::int32\_t, std::int32\_t)

private:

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

C container;

void f1() noexcept

void f2() noexcept

void f3() noexcept

void f4() noexcept

void f5() noexcept

**See also**

objects.

<span id="page-124-0"></span>**6.9 Classes**

**to class-data.**

125 of 371

<span id="page-124-1"></span>**6.9.3 Member function**

A a1{}; // Calls A::A()

B b1{}; // Calls B::B()

C c1{}; // Calls C::C()

D d1{}; // Calls D::D()

E e1{}; // Calls E::E()

Note: "The class-data for a class is all non-static member data and any resources

**Member functions shall not return non-const "raw" pointers or references to**

By implementing class interfaces with member functions the implementation retains more control over how the object state can be modified and helps to allow a class to be maintained without affecting clients. Returning a handle to data that is owned by the class allows for clients to modify the state of the object without using an interface.

Note that this rule applies to data that are owned by the class (i.e. are class-data). Nonconst handles to objects that are shared between different classes may be returned.

Classes that mimic smart pointers and containers do not violate this rule.

<sup>11</sup> getX() noexcept // Non-compliant - x is a resource owned by the A class

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A9-3-1.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

<sup>23</sup> number = 15; // External modification of private class data

<sup>8</sup> explicit A(std::int32\_t number) : x(number) {}

acquired in the constructor or released in the destructor." [MISRA C++ 2008 [\[6\]](#page-276-2)]

See MISRA C++ 2008 [\[6\]](#page-276-2)

**Rationale**

See: [Ownership](#page-365-1).

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <memory> <sup>4</sup> #include <utility>

<sup>9</sup> // Implementation <sup>10</sup> std::int32\_t&

<sup>13</sup> return x;

<sup>17</sup> std::int32\_t x;

<sup>19</sup> void fn1() noexcept

<sup>22</sup> std::int32\_t& number = a.getX();

**Exception**

**Example**

<sup>5</sup> class A

<sup>7</sup> public:

<sup>6</sup> {

<sup>12</sup> {

<sup>14</sup> }

<sup>16</sup> private:

<sup>21</sup> A a{10};

126 of 371

15

<sup>18</sup> };

<sup>20</sup> {

<sup>24</sup> }

Note: This rule applies to smart pointers, too.

**Rule A9-3-1 (required, implementation, automated)**

**private or protected data owned by the class.**

explicit B(std::shared\_ptr<std::int32\_t> ptr) : sharedptr(std::move(ptr)) {}

noexcept // Compliant - sharedptr is a variable being shared between

std::shared\_ptr<std::int32\_t> ptr = std::make\_shared<std::int32\_t>(10);

\*ptr = 50; // External modification of ptr which shared between b1 and b2

\*shared = 100; // External modification of ptr which shared between b1 and

noexcept // Non-compliant - only unique\_ptr is const, the object that

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

: ownedptr{std::make\_unique<std::int32\_t>(number)}

const std::unique\_ptr<std::int32\_t>& getOwnedPtr() const

const std::int32\_t& getData() const noexcept // Compliant

// it is pointing to is modifiable

std::unique\_ptr<std::int32\_t> ownedptr;

std::shared\_ptr<std::int32\_t> getSharedPtr() const

std::shared\_ptr<std::int32\_t> sharedptr;

class B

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

127 of 371

};

{

public:

// Implementation

return ownedptr;

return \*ownedptr;

void fn3() noexcept

public:

// Implementation

// instances

return sharedptr;

// instances

auto shared = b1.getSharedPtr();

// b2 instances

explicit C(std::int32\_t number)

void fn2() noexcept

 B b1{ptr}; B b2{ptr};

{

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 9-3-2 Member functions shall not return non-const

**If a member function can be made static then it shall be made static,**

Note: Static methods can only modify static members of a class, they are not able to

Note: Const methods can only modify static members of a class or mutable-declared

**When the absolute positioning of bits representing a bit-field is required,**

**Bit-fields shall be either unsigned integral, or enumeration (with underlying**

Explicitly declaring a bit-field unsigned prevents unexpected sign extension, overflows

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>76</sup> const std::int32\_t& data = c.getData();

handles to class-data.

See MISRA C++ 2008 [\[6\]](#page-276-2)

access data of a class instance.

members of a class instance.

**Unions shall not be used.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**type of unsigned integral type).**

and implementation-defined behavior.

<span id="page-127-0"></span>**6.9.5 Unions**

<span id="page-127-1"></span>**6.9.6 Bit-fields**

**Rationale**

128 of 371

<span id="page-127-2"></span><sup>80</sup> }

**See also**

<sup>79</sup> \*ptr = 20; // Internal data of class C modified

**Rule M9-3-3 (required, implementation, automated)**

**Rule M9-5-1 (required, implementation, automated)**

**Rule M9-6-1 (required, implementation, non-automated)**

**Rule A9-6-1 (required, implementation, automated)**

**then the behavior and packing of bit-fields shall be documented.**

**otherwise if it can be made const then it shall be made const.**

<sup>77</sup> // data = 20; // Can not modify data, it is a const reference <sup>78</sup> const std::unique\_ptr<std::int32\_t>& ptr = c.getOwnedPtr();

Note that if a bit-field has enumeration type, then the enumeration base needs to be

declared of an explicitly unsigned type.

// \$Id: A9-6-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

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

void fn() noexcept

c.f1 = E1::E11;

**Example**

{

{

{

{

{

};

{

C c;

129 of 371

 E11, E12, E13 };

 E21, E22, E23 };

 E31, E32, E33 }; enum E4

 E41, E42, E43 }; class C

public:

enum class E3

#include <cstdint>

enum class E1 : std::uint8\_t

enum class E2 : std::int16\_t

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 154 Bit-fields shall have explicitly unsigned

• HIC++ v4.0 [\[8\]](#page-276-4): [9.2.1 Declare bit-fields with an explicitly unsigned integral or](http://www.codingstandard.com/section/9-2-bit-fields/)

**Class shall not be derived from more than one base class which is not an**

Multiple inheritance exposes derived class to multiple implementations. This makes

<sup>21</sup> public B // Non-compliant - A and B are both not interface classes

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>48</sup> }

**See also**

integral or enumeration types only.

**Rule A10-1-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A10-1-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

[enumeration type.](http://www.codingstandard.com/section/9-2-bit-fields/)

<span id="page-129-0"></span>**6.10 Derived Classes**

**interface class.**

**Rationale**

**Example**

<sup>3</sup> class A

<sup>5</sup> public:

<sup>8</sup> private:

<sup>14</sup> public:

<sup>17</sup> private:

130 of 371

<sup>4</sup> {

7

<sup>11</sup> }; <sup>12</sup> class B

<sup>13</sup> {

16

<sup>19</sup> };

<sup>22</sup> { <sup>23</sup> };

<sup>2</sup> #include <cstdint>

<sup>9</sup> std::int32\_t x{0}; <sup>10</sup> std::int32\_t y{0};

<sup>18</sup> std::int32\_t x{0};

<sup>20</sup> class C : public A,

<span id="page-129-1"></span>**6.10.1 Multiple base Classes**

the code more difficult to maintain.

<sup>6</sup> void f1() noexcept(false) {}

<sup>15</sup> void f2() noexcept(false) {}

See: [Diamond-Problem](#page-368-2), [Interface-Class](#page-368-3)

<sup>42</sup> public E // Non-compliant - A and B are both not interface classes

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 88 Multiple inheritance shall only be allowed in the following restricted form: n interfaces plus m private implementations, plus at

• HIC++ v4.0 [\[8\]](#page-276-4): [10.3.1 Ensure that a derived class has at most one base class](http://www.codingstandard.com/section/10-3-abstract-classes/)

• C++ Core Guidelines [\[10\]](#page-276-6): [C.135: Use multiple inheritance to represent multiple](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-mi-interfaceac135-use-multiple-inheritance-to-represent-multiple-distinct-interfaces)

**A base class shall only be declared virtual if it is used in a diamond hierarchy.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>47</sup> public E // Compliant - D and E are interface classes

**Rule M10-1-1 (advisory, implementation, automated) Classes should not be derived from virtual bases.**

**Rule M10-1-2 (required, implementation, automated)**

<sup>24</sup> class D

<sup>26</sup> public:

<sup>33</sup> public:

<sup>27</sup> virtual ~D() = 0;

<sup>36</sup> virtual ~E() = 0;

<sup>39</sup> class F : public A, <sup>40</sup> public B, <sup>41</sup> public D,

<sup>45</sup> class G : public A, <sup>46</sup> public D,

**See also**

<sup>28</sup> virtual void f3() noexcept = 0; <sup>29</sup> virtual void f4() noexcept = 0;

<sup>37</sup> virtual void f5() noexcept = 0;

<sup>34</sup> static constexpr std::int32\_t value{10};

most one protected implementation.

[which is not an interface class.](http://www.codingstandard.com/section/10-3-abstract-classes/)

[distinct interfaces.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-mi-interfaceac135-use-multiple-inheritance-to-represent-multiple-distinct-interfaces)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

131 of 371

<sup>25</sup> {

<sup>30</sup> }; <sup>31</sup> class E

<sup>32</sup> {

35

<sup>38</sup> };

<sup>43</sup> { <sup>44</sup> };

<span id="page-130-0"></span><sup>48</sup> { <sup>49</sup> };

**An accessible base class shall not be both virtual and non-virtual in the same**

**All accessible entity names within a multiple inheritance hierarchy should be**

**Non-virtual member functions shall not be redefined in derived classes.**

<sup>14</sup> f() noexcept // Non-compliant - f() function from A class hidden by B class

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>17</sup> void g() noexcept override // Compliant - g() function from A class

<sup>18</sup> // overridden by B class

A non-virtual member function specifies an invariant over the hierarchy. It cannot be overridden in derived classes, but it can be hidden by a derived class member (data or function) with the same identifier. The effect of this hiding is to defeat polymorphism by causing an object to behave differently depending on which interface is used to

**Rule M10-1-3 (required, implementation, automated)**

**Rule M10-2-1 (advisory, implementation, automated)**

**Rule A10-2-1 (required, implementation, automated)**

manipulate it, resulting in unnecessary complexity and error.

<sup>1</sup> // \$Id: A10-2-1.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

**hierarchy.**

**unique.**

**Rationale**

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

<sup>12</sup> public: <sup>13</sup> void

<sup>15</sup> { <sup>16</sup> }

<sup>19</sup> { <sup>20</sup> } <sup>21</sup> };

132 of 371

<sup>10</sup> class B : public A

<sup>3</sup> {

<sup>8</sup> }; 9

<sup>11</sup> {

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

<sup>5</sup> virtual ~A() = default; <sup>6</sup> void f() noexcept {}

<sup>7</sup> virtual void g() noexcept {}

<span id="page-131-0"></span>**6.10.2 Member name lookup**

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 94 An inherited nonvirtual function shall not be

• C++ Core Guidelines [\[10\]](#page-276-6): [ES.12: Do not reuse names in nested scopes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-reuse)

**Virtual function declaration shall contain exactly one of the three specifiers:**

Specifying more than one of these three specifiers along with virtual function

It is recommended to use the virtual specifier only for new virtual function declaration, the override specifier for overrider declaration, and the final specifier for final overrider

<sup>7</sup> virtual void g() noexcept final = 0; // Non-compliant - virtual final pure

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A10-3-1 (required, implementation, automated)**

declaration is redundant and a potential source of errors.

Note that this applies to virtual destructors and virtual operators, too.

<sup>1</sup> // \$Id: A10-3-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>8</sup> // function is redundant

<sup>10</sup> h() noexcept final // Non-compliant - function is virtual and final

<sup>5</sup> virtual ~A() {} // Compliant <sup>6</sup> virtual void f() noexcept = 0; // Compliant

<sup>13</sup> virtual void k() noexcept // Compliant

<sup>22</sup> void fn1(A& object) noexcept

<sup>27</sup> void fn2() noexcept

<sup>24</sup> object.f(); // Calls f() function from A <sup>25</sup> object.g(); // Calls g() function from B

redefined in a derived class.

**(1) virtual, (2) override, (3) final.**

<span id="page-132-0"></span>**6.10.3 Virtual functions**

<sup>23</sup> {

<sup>26</sup> }

<sup>28</sup> {

<sup>31</sup> }

<sup>29</sup> B b; <sup>30</sup> fn1(b);

**See also**

**Rationale**

declaration.

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

<sup>9</sup> virtual void

<sup>3</sup> {

<sup>11</sup> { <sup>12</sup> }

<sup>14</sup> {

133 of 371

}

 { }

 { }

{

 } };

 { }

 { }

 { }

 { }

 { }

{

<span id="page-133-0"></span> } };

// ...

**See also**

134 of 371

return \*this;

public:

{

// ...

return \*this;

void k() noexcept override

class B : public A

virtual void j() noexcept {}

virtual void m() noexcept // Compliant

virtual void z() noexcept // Compliant

virtual A& operator+=(A const& rhs) noexcept // Compliant

virtual void f() noexcept override // Non-compliant - function is specified

final // Non-compliant - function is specified with override and final

void j() noexcept // Non-compliant - virtual function but not marked as

 A& operator+=(A const& rhs) noexcept override // Compliant - to override // the operator correctly, // its signature needs to be // the same as in the base

• C++ Core Guidelines [\[10\]](#page-276-6): [C.128: Virtual functions should specify exactly one of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

// with virtual and override

virtual void m() noexcept // Compliant - violates A10-3-2

// class

~B() override {} // Compliant

void z() noexcept override // Compliant

// overrider

[virtual, override, or final.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

**Each overriding virtual function shall be declared with the override or final**

Explicit use of the override or final specifier enables the compiler to catch mismatch of

Also, note that this rule applies to a pure virtual function which overrides another pure

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

types and names between base and derived classes virtual functions.

Note that this rule applies to virtual destructor overriders, too.

// \$Id: A10-3-2.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

**Rule A10-3-2 (required, implementation, automated)**

**specifier.**

virtual function.

virtual ~A() {}

class B : public A

 virtual void f() noexcept = 0; virtual void g() noexcept {} virtual void z() noexcept {}

 ~B() override {} // Compliant void f() noexcept // Non-compliant

virtual A& operator+=(A const& oth) = 0;

virtual void g() noexcept // Non-compliant

B& operator+=(A const& oth) override // Compliant

 ~C() {} // Non-compliant void f() noexcept override // Compliant

void g() noexcept override // Compliant

void z() noexcept override // Compliant

**Example**

class A

public:

{

};

{

public:

 { }

 { }

 { }

{

 } };

 { }

public:

135 of 371

{

return \*this;

class C : public A

**Rationale**

• HIC++ v4.0 [\[8\]](#page-276-4): [10.2.1 Use the override special identifier when overriding a virtual](http://www.codingstandard.com/rule/10-2-1-use-the-override-special-identifier-when-overriding-a-virtual-function/)

• C++ Core Guidelines [\[10\]](#page-276-6): [C.128: Virtual functions should specify exactly one of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

Declaring a class as final explicitly specifies that the class cannot be inherited. Declaring a virtual function inside a class specifies that the function can be overriden

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 { }

 { }

{

<span id="page-135-0"></span> } };

**See also**

**Rationale**

**Example**

class A

public:

public:

 { }

 { }

<span id="page-135-1"></span> { } };

136 of 371

virtual ~A() = default;

class B final : public A

 virtual void f() noexcept = 0; virtual void g() noexcept {}

void f() noexcept final // Compliant

void g() noexcept override // Non-compliant

 virtual void h() noexcept = 0; // Non-compliant virtual void z() noexcept // Non-compliant

{

};

{

return \*this;

[function](http://www.codingstandard.com/rule/10-2-1-use-the-override-special-identifier-when-overriding-a-virtual-function/)

[virtual, override, or final.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

in the inherited class, which is inconsistent.

void z() noexcept override // Compliant

C& operator+=(A const& oth) // Non-compliant

**Rule A10-3-3 (required, implementation, automated) Virtual functions shall not be introduced in a final class.**

// \$Id: A10-3-3.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

• HIC++ v4.0 [\[8\]](#page-276-4): [9.1.5 Do not introduce virtual functions in a final class.](http://www.codingstandard.com/rule/9-1-5-do-not-introduce-virtual-functions-in-a-final-class/)

If an overloaded operator is declared virtual in a base class A, then in its subclasses B and C identical arguments list needs to be provided for the overriders. This allows to call an assignment operator of class B that takes an argument of type C which may

Note that this rule applies to all assignment operators, as well to copy and move

B& operator=(A const& oth) override // It needs to take an argument of type

 B& operator+=(A const& oth) override // It needs to take an argument of // type A& in order to override

C& operator=(A const& oth) override // It needs to take an argument of type

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// A& in order to override

**Rule A10-3-5 (required, implementation, automated) A user-defined assignment operator shall not be virtual.**

// \$Id: A10-3-4.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

 virtual A& operator=(A const& oth) = 0; // Non-compliant virtual A& operator+=(A const& rhs) = 0; // Non-compliant

// A& in order to override

**See also**

**Rationale**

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

137 of 371

public:

{

class B : public A

return \*this;

return \*this;

return \*this;

return \*this;

class C : public A

B& operator-=(B const& oth) // Compliant

{

};

{

lead to undefined behavior.

assignment operators.

 C& operator+=(A const& oth) override // It needs to take an argument of // type A& in order to override

// D& operator=(D const& oth) override // Compile time error - this method

// D& operator+=(D const& oth) override // Compile time error - this method

 b = c; // Calls B::operator= and accepts an argument of type C b += c; // Calls B::operator+= and accepts an argument of type C c = b; // Calls C::operator= and accepts an argument of type B c += b; // Calls C::operator+= and accepts an argument of type B // b -= c; // Compilation error, because of types mismatch. Expected

// c -= b; // Compilation error, because of types mismatch. Expected

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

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

{

<span id="page-137-0"></span>}

// signature

// signature

void fn() noexcept

// behavior

// behavior

 B b2; C c2; b -= b2; c -= c2;

**See also**

138 of 371

• none

return \*this;

return \*this;

// class D : public A

// return \*this;

// return \*this;

C& operator-=(C const& oth) // Compliant

// does not override because of different

// does not override because of different

**A virtual function shall only be overridden by a pure virtual function if it is**

**Rule M10-3-3 (required, implementation, automated)**

See: [A10-3-2](#page-133-0) for pure virtual function overriders declaration.

**Rule M11-0-1 (required, implementation, automated) Member data in non-POD class types shall be private.**

**Rule A11-0-1 (advisory, implementation, automated)**

**A non-POD type should be defined as class.**

See: [POD-type](#page-367-0), [Standard-Layout-Class](#page-367-1), [Trivially-Copyable](#page-367-2)

its invariant, interface and could provide custom-defined constructors.

<sup>4</sup> class A // Compliant - A provides user-defined constructors, invariant and

<sup>1</sup> // \$Id: A11-0-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>7</sup> std::int32\_t x; // Data member is private by default

<sup>10</sup> static constexpr std::int32\_t maxValue = <sup>11</sup> std::numeric\_limits<std::int32\_t>::max();

<sup>16</sup> A& operator=(A const&) = default; <sup>17</sup> A& operator=(A&&) = default;

<sup>13</sup> explicit A(std::int32\_t number) : x(number) {}

Types that are not POD types are supposed to be defined as class objects, as a class specifier forces the type to provide private access control for all its members by default. This is consistent with developer expectations, because it is expected that a class has

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**itself declared as pure virtual.**

<span id="page-138-0"></span>**6.11 Member access control**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-138-1"></span>**6.11.0 General**

**Rationale**

**Example**

<sup>6</sup> {

<sup>9</sup> public:

139 of 371

8

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <limits>

<sup>5</sup> // interface

<sup>12</sup> A() : x(maxValue) {}

<sup>14</sup> A(A const&) = default; <sup>15</sup> A(A&&) = default;

std::int32\_t getX() const noexcept { return x; }

 static constexpr std::int32\_t maxValue = std::numeric\_limits<std::int32\_t>::max();

 B& operator=(B const&) = default; B& operator=(B&&) = default;

explicit B(std::int32\_t number) : x(number) {}

std::int32\_t getX() const noexcept { return x; }

struct C // Compliant - POD type defined as struct

[if the data members can vary independently.](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#c2-use-class-if-the-class-has-an-invariant-use-struct-if-the-data-members-can-vary-independently)

**Rule A11-0-2 (required, implementation, automated)**

void setX(std::int32\_t number) noexcept { x = number; }

std::int32\_t x; // Need to provide private access specifier for x member

class D // Compliant - POD type defined as class, but not compliant with

• C++ Core Guidelines [\[10\]](#page-276-6): [C.2: Use class if the class has an invariant; use struct](https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md#c2-use-class-if-the-class-has-an-invariant-use-struct-if-the-data-members-can-vary-independently)

• stackoverflow.com [\[16\]](#page-276-13): [When should you use a class vs a struct in C++?](http://stackoverflow.com/questions/54585/when-should-you-use-a-class-vs-a-struct-in-c)

**another struct or class, (4) not inherit from another struct or class.**

**A type defined as struct shall: (1) provide only public data members, (2) not provide any special member functions or methods, (3) not be a base of**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void setX(std::int32\_t number) noexcept { x = number; }

struct B // Non-compliant - non-POD type defined as struct

};

{

};

{

};

{

<span id="page-139-0"></span>};

public:

**See also**

140 of 371

private:

 std::int32\_t x; std::int32\_t y;

// M11-0-1

 std::int32\_t x; std::int32\_t y;

public:

B() : x(maxValue) {}

 B(B const&) = default; B(B&&) = default;

This is consistent with developer expectations that a class provides its invariant, interface and encapsulation guarantee, while a struct is only an aggregate without any

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rationale**

class-like features.

See: [POD-type](#page-367-0).

 #include <cstdint> struct A // Compliant

std::int32\_t x;

std::uint8\_t x;

 float x = 0.0f; std::int32\_t y = 0; std::uint8\_t z = 0U;

std::int32\_t x;

std::int32\_t y;

std::int32\_t z;

std::int32\_t x;

struct E // Non-compliant

void fn() noexcept {}

void f1() noexcept(false) {}

struct F : public D // Non-compliant

struct B // Compliant

struct C // Compliant

struct D // Non-compliant

double y;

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

};

 { };

public:

protected:

private:

public:

private:

141 of 371

A a;

An example of a struct type is POD type.

// \$Id: A11-0-2.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

• stackoverflow.com [\[16\]](#page-276-13): [When should you use a class vs a struct in C++?](http://stackoverflow.com/questions/54585/when-should-you-use-a-class-vs-a-struct-in-c)

Friend declarations reduce encapsulation and result in code that is more difficult to

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 70 A class will have friends only when a function or object requires access to the private elements of the class, but is unable to be

**If a class defines any special member function "=default", "=delete" or with a**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A11-3-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A11-3-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<sup>13</sup> B const operator+(B const& lhs, B const& rhs) // Compliant

a member of the class for logical or efficiency reasons.

• HIC++ v4.0 [\[8\]](#page-276-4): [11.2.1 Do not use friend declarations.](http://www.codingstandard.com/rule/11-2-1-do-not-use-friend-declarations/)

**Rule A12-0-1 (required, implementation, automated)**

<span id="page-141-1"></span>**6.12 Special member functions**

<sup>6</sup> friend A const operator+(A const& lhs, A const& rhs); // Non-compliant

**Friend declarations shall not be used.**

**See also**

**Rationale**

maintain.

**Example**

<sup>2</sup> class A

<sup>4</sup> public:

<sup>10</sup> public:

**See also**

<sup>5</sup> A& operator+=(A const& oth);

<sup>11</sup> B& operator+=(B const& oth);

<sup>15</sup> // Implementation

<span id="page-141-2"></span>**6.12.0 General**

142 of 371

<sup>3</sup> {

<sup>7</sup> }; <sup>8</sup> class B

<sup>9</sup> {

<sup>12</sup> };

<sup>14</sup> {

<sup>16</sup> }

<span id="page-141-0"></span>**6.11.3 Friends**

**function definition, then all of the special member functions shall be defined.**

Semantics of all of the special member functions are closely related to each other. If any special member function needs to be non-default, then all others need to be

Also, note that the rule allows to follow "the rule of zero" for types that do not need to

Note that this rule is also known as "the rule of five" or "the rule of six".

<sup>1</sup> // \$Id: A12-0-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<sup>23</sup> struct C // Compliant - no special functions are defined

<sup>3</sup> class A // Compliant - the class A follow the "Rule of six" rule

<sup>13</sup> class B // Non-compliant - some special functions are defined but not all of

• C++ Core Guidelines [\[10\]](#page-276-6): [C.21: If you define or =delete any default operation,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-five)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rationale**

defined too.

**Example**

<sup>5</sup> public:

<sup>4</sup> {

<sup>12</sup> };

<sup>15</sup> {

19

<sup>22</sup> };

<sup>24</sup> {

<sup>26</sup> };

<sup>2</sup> #include <cstdint>

<sup>7</sup> ~A() = default;

<sup>10</sup> A(A&&) = delete;

<sup>14</sup> // them

<sup>16</sup> public: <sup>17</sup> B(); <sup>18</sup> ~B();

<sup>20</sup> private:

**See also**

143 of 371

<sup>8</sup> A(A const&) = default;

<sup>21</sup> std::int32\_t\* pointer;

<sup>25</sup> std::int32\_t number;

<span id="page-142-0"></span>**6.12.1 Constructors**

[define or =delete them all.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-five)

<sup>11</sup> A& operator=(A&&) = delete;

define any special member function.

<sup>6</sup> A(); // Non-default constructor

<sup>9</sup> A& operator=(A const&) = default;

**Constructors shall explicitly initialize all virtual base classes, all direct non-**

A constructor of a class is supposed to completely initialize its object. Explicit initialization of all virtual base classes, direct non-virtual base classes and non-static

data members reduces the risk of an invalid state after successful construction.

<sup>17</sup> : Base{}, j{0} // Non-compliant - VirtualBase base class and member

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 12-1-2 All constructors of a class should explicitly call a constructor for all of its immediate base classes and all virtual base classes.

• HIC++ v4.0 [\[8\]](#page-276-4)[:12.4.2 Ensure that a constructor initializes explicitly all base](http://www.codingstandard.com/rule/12-4-2-ensure-that-a-constructor-initializes-explicitly-all-base-classes-and-non-static-data-members/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A12-1-1 (required, implementation, automated)**

**virtual base classes and all non-static data members.**

<sup>1</sup> // \$Id: A12-1-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<sup>10</sup> class A : public virtual VirtualBase, public Base

<sup>18</sup> // i not initialized

[classes and non-static data members.](http://www.codingstandard.com/rule/12-4-2-ensure-that-a-constructor-initializes-explicitly-all-base-classes-and-non-static-data-members/)

<sup>13</sup> A() : VirtualBase{}, Base{}, i{0}, j{0} // Compliant

**Rationale**

**Example**

<sup>3</sup> class Base

<sup>4</sup> {

<sup>6</sup> };

<sup>8</sup> { <sup>9</sup> };

<sup>11</sup> {

<sup>12</sup> public:

<sup>14</sup> { <sup>15</sup> }

<sup>19</sup> { <sup>20</sup> }

<sup>22</sup> private:

**See also**

144 of 371

21

<span id="page-143-0"></span><sup>26</sup> };

<sup>2</sup> #include <cstdint>

<sup>7</sup> class VirtualBase

<sup>16</sup> A(A const& oth)

<sup>23</sup> std::int32\_t i; <sup>24</sup> std::int32\_t j;

<sup>27</sup> std::int32\_t A::k{0};

<sup>25</sup> static std::int32\_t k;

<sup>5</sup> // Implementation

**An object's dynamic type shall not be used from the body of its constructor**

Note: This rule prohibits both direct and indirect usage of object's dynamic type from

**Both NSDMI and a non-static member initializer in a constructor shall not be**

Since 2011 C++ Language Standard it is allowed to initialize a non-static member along with the declaration of the member in the class body using NSDMI ("non-static data member initializer"). To avoid possible confusion which values are actually used, if any member is initialized by NSDMI or with a constructor, then all others should be

The move and copy constructors are exempt from this rule, because these constructors

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M12-1-1 (required, implementation, automated)**

**Rule A12-1-2 (required, implementation, automated)**

<sup>1</sup> // \$Id: A12-1-2.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

<sup>7</sup> A() : i1{0}, i2{0} // Compliant - i1 and i2 are initialized by the <sup>8</sup> // constructor only. Not compliant with A12-1-3

**or destructor.**

**Rationale**

**Exception**

**Example**

<sup>4</sup> class A

<sup>9</sup> { <sup>10</sup> }

<sup>6</sup> public:

<sup>13</sup> private:

<sup>19</sup> public:

<sup>22</sup> private:

145 of 371

<sup>5</sup> {

12

<sup>16</sup> }; <sup>17</sup> class B

<sup>18</sup> {

21

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <utility>

<sup>11</sup> // Implementation

<sup>14</sup> std::int32\_t i1; <sup>15</sup> std::int32\_t i2;

<sup>20</sup> // Implementation

<sup>23</sup> std::int32\_t i1{0};

See MISRA C++ 2008 [\[6\]](#page-276-2)

its constructor or destructor.

**used in the same type.**

initialized the same way.

copy the existing values from other objects.

• HIC++ v4.0 [\[8\]](#page-276-4)[:12.4.3 Do not specify both an NSDMI and a member initializer in](http://www.codingstandard.com/rule/12-4-3-do-not-specify-both-an-nsdmi-and-a-member-initializer-in-a-constructor-for-the-same-non-static-member/)

**If all user-defined constructors of a class initialize data members with constant values that are the same across all constructors, then data**

Using NSDMI lets the compiler to generate the function that can be more efficient than a user-defined constructor that initializes data member variables with pre-defined

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

0}; // Compliant - both i1 and i2 are initialized by NSDMI only

C() : i2{0} // Non-compliant - i1 is initialized by NSDMI, i2 is in

C(C const& oth) : i1{oth.i1}, i2{oth.i2} // Compliant by exception

i2{std::move(oth.i2)} // Compliant by exception

[a constructor for the same non static member](http://www.codingstandard.com/rule/12-4-3-do-not-specify-both-an-nsdmi-and-a-member-initializer-in-a-constructor-for-the-same-non-static-member/)

**Rule A12-1-3 (required, implementation, automated)**

**members shall be initialized using NSDMI instead.**

// \$Id: A12-1-3.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

A() : x(0), y(0.0F), str() // Non-compliant

// member in member initializer list

std::int32\_t i2{

 }; class C

{

public:

 { }

 { }

 { }

private:

**See also**

**Rationale**

**Example**

class A

 { }

public:

146 of 371

{

constant values.

 #include <cstdint> #include <string>

<span id="page-145-0"></span>};

C(C&& oth)

// Implementation

 std::int32\_t i1{0}; std::int32\_t i2;

: i1{std::move(oth.i1)},

C(std::int32\_t i, float f, std::string s) : x(i), y(f), str(s) // Compliant

0; // Non-compliant - there's a constructor that initializes C

float y = 0.0F; // Non-compliant - there's a constructor that initializes C

• C++ Core Guidelines [\[10\]](#page-276-6): [C.45: Don't define a default constructor that only](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)

**All constructors that are callable with a single argument of fundamental type**

The explicit keyword prevents the constructor from being used to implicitly convert a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::string str = ""; // Non-compliant - there's a constructor that

[initializes data members; use in-class member initializers instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)

<span id="page-146-0"></span>// initializes C class with user input

**Rule A12-1-4 (required, implementation, automated)**

// ...

private:

 public: // ...

private:

public:

 { }

 { } // ...

private:

**See also**

**Rationale**

147 of 371

std::int32\_t x =

};

float y;

std::int32\_t x;

std::string str;

 std::int32\_t x = 0; // Compliant float y = 0.0F; // Compliant std::string str = ""; // Compliant

C() : x(0), y(0.0F), str() // Compliant

// class with user input

// class with user input

**shall be declared explicit.**

fundamental type to the class type.

 }; class B

{

 }; class C

{

// \$Id: A12-1-4.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

explicit A(std::int32\_t number) : x(number) {} // Compliant

B(std::int32\_t number) : x(number) {} // Non-compliant

// f1(10); // Compilation error - because of explicit constructor it is not

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 12-1-3 (Required) All constructors that are callable

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

with a single argument of fundamental type shall be declared explicit.

f2(20); // No compilation error - implicit conversion occurs

See: [Fundamental-Types](#page-368-4).

**Example**

class A

public:

private:

public:

private:

std::int32\_t x;

void f1(A a) noexcept

void f2(B b) noexcept

// to type of class A

void f3() noexcept

f1(A(10));

f2(B(20));

**See also**

148 of 371

std::int32\_t x;

{

 }; class B

{

};

 { }

 { }

{

}

#include <cstdint>

 A(A const&) = default; A(A&&) = default;

 B(B const&) = default; B(B&&) = default;

A& operator=(A const&) = default;

 B& operator=(B const&) = default; B& operator=(B&&) = default;

// possible to implicitly convert integer

A& operator=(A&&) = default;

**Destructor of a base class shall be public virtual, public override or protected**

If an object is supposed to be destroyed through a pointer or reference to its base class, the destructor in the base class needs to be virtual. Otherwise, destructors for

Note that if it is prohibited to destroy an object through a pointer or reference to its base

**Rule A12-4-1 (required, implementation, automated)**

class, the destructor in the base class is supposed to be protected.

// \$Id: A12-4-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

 delete obj1; // Only destructor of class A will be invoked delete obj2; // Both destructors of D and C will be invoked

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-148-0"></span>**6.12.4 Destructors**

derived types will not be invoked.

~A() // Non-compliant

virtual ~C() // Compliant

class B : public A

class D : public C

~E(); // Compliant

void f1(A\* obj1, C\* obj2)

class F : public E

protected:

// ...

149 of 371

**non-virtual.**

**Rationale**

**Example**

class A

 { } };

public:

{

 { }; class C

{

 { }; class E

{

};

 { };

{

}

public:

 { } };

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 78 All base classes with a virtual function shall

• HIC++ v4.0 [\[8\]](#page-276-4): [12.2.1 Declare virtual, private or protected the destructor of a](http://www.codingstandard.com/section/12-2-destructors/)

• C++ Core Guidelines [\[10\]](#page-276-6): [C.35: A base class destructor should be either public](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual)

• C++ Core Guidelines [\[10\]](#page-276-6): [Discussion: Make base class destructors public and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namesd-dtoradiscussion-make-base-class-destructors-public-and-virtual-or-protected-and-nonvirtual)

**If a public destructor of a class is non-virtual, then the class should be**

If a public destructor of a class is non-virtual (i.e. no virtual, override or final keyword), then the class is not supposed to be used as a base class in inheritance hierarchy.

Note that a destructor needs to be virtual in a base class in order to correctly destroy

<sup>2</sup> class A // Non-compliant - class A should not be used as a base class because

<sup>14</sup> class B final // Compliant - class B can not be used as a base class, because

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>15</sup> // it is declared final, and it should not be derived

<sup>36</sup> void f2()

**See also**

<sup>38</sup> A\* a = new B; <sup>39</sup> C\* c = new D; <sup>40</sup> f1(a, c);

**declared final.**

<sup>4</sup> // not declared final

<sup>10</sup> A& operator=(A const&) = default; <sup>11</sup> A& operator=(A&&) = default;

<sup>8</sup> A(A const&) = default; <sup>9</sup> A(A&&) = default;

**Rationale**

**Example**

<sup>6</sup> public:

<sup>7</sup> A() = default;

<sup>5</sup> {

<sup>13</sup> };

<sup>17</sup> {

<sup>18</sup> public:

150 of 371

define a virtual destructor.

[type used as a base class.](http://www.codingstandard.com/section/12-2-destructors/)

[and virtual, or protected and nonvirtual.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual)

**Rule A12-4-2 (advisory, implementation, automated)**

an instance of a derived class through a pointer to the base class.

<sup>1</sup> // \$Id: A12-4-2.cpp 270924 2017-03-17 14:50:50Z piotr.tanski \$

<sup>3</sup> // its destructor is not virtual, but it is

<sup>12</sup> ~A() = default; // Public non-virtual destructor

<sup>16</sup> // because its destructor is not virtual

[virtual, or protected and nonvirtual.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namesd-dtoradiscussion-make-base-class-destructors-public-and-virtual-or-protected-and-nonvirtual)

<sup>37</sup> {

<span id="page-149-0"></span><sup>41</sup> }

class C // Compliant - class C is not final, and its destructor is virtual. It

// class BA : public B // Compilation error - can not derive from final base

B() = default;

};

{

};

 { };

 //{ //};

 { };

{

}

// class B

public:

C() = default;

class AA : public A

class CA : public C

void fn() noexcept

 A& ref1 = obj1; C& ref2 = obj2;

 AA obj1; CA obj2;

**See also**

151 of 371

• none

<span id="page-150-0"></span>**6.12.6 Initialization**

 C(C const&) = default; C(C&&) = default;

 B(B const&) = default; B(B&&) = default;

 B& operator=(B const&) = default; B& operator=(B&&) = default;

// can be used as a base class

 C& operator=(C const&) = default; C& operator=(C&&) = default;

ref1.~A(); // Calls A::~A() only

ref2.~C(); // Calls both CA::~CA() and C::~C()

**Rule A12-6-1 (required, implementation, automated)**

**initialized using member initializers.**

**All class data members that are initialized by the constructor shall be**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

~B() = default; // Public non-virtual destructor

virtual ~C() = default; // Public virtual destructor

Using the constructor's member initializers is more efficient than assigning a copy of passed values to data members in the constructor's body. Also, it supports the

Note that if a data member is already initialized using member initializer, then changing

programmer to prevent "data usage before initialization" errors.

// \$Id: A12-6-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

A(std::int32\_t n, std::string s) : number{n}, str{s} // Compliant

B(std::int32\_t n, std::string s) // Non-compliant - no member initializers

C(std::int32\_t n, std::string s) : number{n}, str{s} // Compliant

str.begin() + 1); // This does not violate the rule

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

n += 1; // This does not violate the rule

its value in the constructor's body does not violate this rule.

**Rationale**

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

{

}

private:

152 of 371

 }; class C

{

{

 }; class B

{

 #include <cstdint> #include <string>

// Implementation

 number = n; str = s;

// Implementation

 std::int32\_t number; std::string str;

str.erase(str.begin(),

// Implementation

std::int32\_t number;

 std::int32\_t number; std::string str;

• C++ Core Guidelines [\[10\]](#page-276-6): [C.49: Prefer initialization to assignment in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-initialize)

**If the behavior of a user-defined special member function is identical to implicitly defined special member function, then it shall be defined "=default"**

If a user-defined version of a special member function is the same as would be provided by the compiler, it will be less error prone and more maintainable to replace it with

See: [Implicitly-Defined-Default-Constructor](#page-369-0), [Implicitly-Defined-](#page-369-1)[Copy-Constructor](#page-369-1), [Implicitly-Defined-Move-Constructor](#page-369-2), [Implicitly-Defined-Copy-Assignment-Operator](#page-369-3), [Implicitly-Defined-](#page-369-4)

"=default" definition or leave it undefined to let the compiler define it implicitly.

Note that this rule applies to all special member functions of a class.

<sup>1</sup> // \$Id: A12-7-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

[Move-Assignment-Operator](#page-369-4), [Implicitly-Defined-Destructor](#page-370-0)

<sup>8</sup> A(std::int32\_t first, std::int32\_t second) : x(first), y(second) {} //

<sup>16</sup> y(oth.y) // Non-compliant - equivalent to the implicitly

<sup>17</sup> // defined copy constructor

<sup>9</sup> // -

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>43</sup> std::string str;

[constructors.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-initialize)

**or be left undefined.**

<span id="page-152-0"></span>**6.12.7 Construction and destructions**

**Rule A12-7-1 (required, implementation, automated)**

**See also**

**Rationale**

**Example**

<sup>4</sup> class A

<sup>6</sup> public:

<sup>5</sup> {

<sup>18</sup> { <sup>19</sup> }

153 of 371

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <utility>

Compliant

 // anyway, such // a constructor // cannot be // defaulted. A(const A& oth) : x(oth.x),

<sup>7</sup> A() : x(0), y(0) {} // Compliant

<sup>44</sup> };

oth.y)) // Non-compliant - equivalent to the implicitly

~A() // Non-compliant - equivalent to the implicitly defined destructor

B(std::int32\_t first, std::int32\_t second) : x(first), y(second) {} //

default; // Compliant - equivalent to the copy constructor of class A

 default; // Compliant - equivalent to the move constructor of class A ~B() = default; // Compliant - equivalent to the destructor of class A

 D() : ptr(nullptr) {} // Compliant - this is not equivalent to what the // implicitly defined default constructor would do

// constructor is needed to perform deep copy on ptr variable

// needed to delete allocated memory

D(const D&) = default; // Shallow copy will be performed, user-defined copy

D(D&&) = default; // ptr variable will be moved, so ptr will still point to

~D() = default; // ptr will not be deleted, the user-defined destructor is

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// defined move constructor

 B() {} // Non-compliant - x and y are not initialized // should be replaced with: B() : x{0}, y{0} {}

A(A&& oth)

 { }

 { }

private:

public:

B(B&&) =

private:

public:

public:

154 of 371

 std::int32\_t x; std::int32\_t y;

Compliant B(const B&) =

 std::int32\_t x; std::int32\_t y;

 C() = default; // Compliant C(const C&) = default; // Compliant C(C&&) = default; // Compliant

D(C\* p) : ptr(p) {} // Compliant

// the same object

 }; class B

{

 }; class C

{

 }; class D

{

: x(std::move(oth.x)),

y(std::move(

• HIC++ v4.0 [\[8\]](#page-276-4): [12.5.2 Define special members =default if the behavior is](http://www.codingstandard.com/rule/12-5-2-define-special-members-default-if-the-behavior-is-equivalent/)

• C++ Core Guidelines [\[10\]](#page-276-6): [C.80: Use =default if you have to be explicit about](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault)

**Move and copy constructors shall only move and respectively copy base**

It is expected behavior that the move/copy constructors are only used to move/copy the object of the class type and eventually set copied-from or moved-from object to a

Move and copy constructors of an object are frequently called by STL algorithms and containers, so they are not supposed to provide any performance overhead or side

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>74</sup> class E // Compliant - special member functions definitions are not needed as

<sup>75</sup> // class E uses only implicit definitions

70

<sup>73</sup> };

<sup>76</sup> { <sup>77</sup> };

<sup>71</sup> private: <sup>72</sup> C\* ptr;

**See also**

**Rationale**

valid state.

**Example**

<sup>4</sup> class A

<sup>9</sup> { <sup>10</sup> }

<sup>6</sup> public:

<sup>12</sup> private:

155 of 371

<sup>5</sup> {

11

<sup>14</sup> }; <sup>15</sup> class B

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <utility>

<sup>7</sup> // Implementation

<sup>13</sup> std::int32\_t x;

[equivalent.](http://www.codingstandard.com/rule/12-5-2-define-special-members-default-if-the-behavior-is-equivalent/)

[using the default semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault)

<span id="page-154-0"></span>**6.12.8 Copying and moving class objects**

**Rule A12-8-1 (required, implementation, automated)**

effects that could affect moving or copying the object.

<sup>8</sup> A(A const& oth) : x(oth.x) // Compliant

<sup>1</sup> // \$Id: A12-8-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

**classes and data members of a class, without any side effects.**

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 12-8-1 A copy constructor shall only initialize its base

• HIC++ v4.0 [\[8\]](#page-276-4): [12.5.3 Ensure that a user defined move/copy constructor only](http://www.codingstandard.com/rule/12-5-3-ensure-that-a-user-defined-movecopy-constructor-only-movescopies-base-and-member-objects/)

**User-defined copy and move assignment operators should use user-defined**

Using a non-throwing swap operation in the copy and move assignment operators helps to achieve Strong Exception Safety. Each assignment operator is also simplified

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

classes and the nonstatic members of the class of which it is a member.

 oth.ptr = nullptr; // Compliant - this is not a side-effect, in this // case it is essential to leave moved-from object // in a valid state, otherwise double deletion will

{

public:

{

}

private:

public:

// ...

{

}

private:

**See also**

**Rationale**

**Example**

156 of 371

 #include <cstdint> #include <utility>

<span id="page-155-0"></span>};

 }; class C

{

// Implementation

~B() { delete ptr; }

std::int32\_t\* ptr;

// Implementation

std::int32\_t x;

C(C const& oth) : x(oth.x)

**no-throw swap function.**

// occur.

B(B&& oth) : ptr(std::move(oth.ptr)) // Compliant

x = x % 2; // Non-compliant - unrelated side-effect

[moves/copies base and member objects.](http://www.codingstandard.com/rule/12-5-3-ensure-that-a-user-defined-movecopy-constructor-only-movescopies-base-and-member-objects/)

**Rule A12-8-2 (advisory, implementation, automated)**

because it does not require check for assignment to itself.

// \$Id: A12-8-2.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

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

public:

{

}

}

{

157 of 371

{

 std::int32\_t\* ptr1; std::int32\_t\* ptr2;

if (this != &oth)

return \*this;

if (this != &oth)

 }; class B

{

public:

A(const A& oth)

A(A&& oth) noexcept

A& operator=(const A& oth) & // Compliant

A& operator=(A&& oth) & noexcept // Compliant

static void swap(A& lhs, A& rhs) noexcept

B& operator=(const B& oth) & // Non-compliant

ptr1 = new std::int32\_t(\*oth.ptr1);

// a memory leak of ptr1

B& operator=(B&& oth) & noexcept // Non-compliant

\*oth.ptr2); // Exception thrown here results in

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

ptr2 = new std::int32\_t(

 std::swap(lhs.ptr1, rhs.ptr1); std::swap(lhs.ptr2, rhs.ptr2);

// ...

// ...

A tmp(oth);

 swap(\*this, tmp); return \*this;

 A tmp(std::move(oth)); swap(\*this, tmp); return \*this;

{

• HIC++ v4.0 [\[8\]](#page-276-4): [12.5.6 Use an atomic, non-throwing swap operation to implement](http://www.codingstandard.com/rule/12-5-6-use-an-atomic-non-throwing-swap-operation-to-implement-the-copy-and-move-assignment-operators/)

Except in rare circumstances, an object will be left in an unspecified state after its values has been moved into another object. Accessing data members of such object

It is permitted to access internals of a moved-from object if it is guaranteed to be left in

The following Standard Template Library functions are guaranteed to leave the moved-

• move construction, move assignment, "converting" move construction and

• move construction, move assignment, "converting" move construction,

• move construction and move assignment from a std::unique\_ptr of

• move construction, move assignment, "converting" move construction and

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>55</sup> {

<sup>60</sup> }

<sup>65</sup> private:

**See also**

**Rationale**

**Exception**

158 of 371

a well-specified state.

from object in a well-specified state:

std::shared\_ptr type

• std::move() of std::basic\_ios type

<sup>63</sup> }

61

64

<span id="page-157-0"></span><sup>68</sup> };

<sup>56</sup> ptr1 = std::move(oth.ptr1); <sup>57</sup> ptr2 = std::move(oth.ptr2);

[the copy and move assignment operators](http://www.codingstandard.com/rule/12-5-6-use-an-atomic-non-throwing-swap-operation-to-implement-the-copy-and-move-assignment-operators/)

**Moved-from object shall not be read-accessed.**

may result in abnormal behavior and portability concerns.

"converting" move assignment of std::unique\_ptr type

"converting" move assignment of std::shared\_ptr type

"converting" move assignment of std::weak\_ptr type

• move constructor and move assignment of std::basic\_filebuf type

**Rule A12-8-3 (required, implementation, partially automated)**

<sup>58</sup> oth.ptr1 = nullptr; <sup>59</sup> oth.ptr2 = nullptr;

<sup>62</sup> return \*this;

<sup>66</sup> std::int32\_t\* ptr1; <sup>67</sup> std::int32\_t\* ptr2;

• move construction, move assignment, "converting" move construction and

• move constructor and move assignment of std::thread type

• move constructor and move assignment of std::unique\_lock type

• move constructor and move assignment of std::shared\_lock type

• move constructor and move assignment of std::promise type

• move constructor and move assignment of std::future type

"converting" move assignment of std::shared\_future type

<sup>1</sup> // \$Id: A12-8-3.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>12</sup> // value after move operation

<sup>17</sup> std::unique\_ptr<std::int32\_t> ptr2{std::move(ptr1)};

**Example**

<sup>6</sup> void f1()

<sup>10</sup> // ...

<sup>14</sup> void f2()

**See also**

**Rationale**

159 of 371

<sup>7</sup> {

<sup>13</sup> }

<sup>15</sup> {

<span id="page-158-0"></span><sup>22</sup> }

 #include <cstdint> #include <iostream> #include <memory> #include <string>

<sup>8</sup> std::string s1{"string"}; <sup>9</sup> std::string s2{std::move(s1)};

**using copy semantics.**

• move constructor and move assignment of std::packaged\_task type

<sup>11</sup> std::cout << s1 << "\n"; // Non-compliant - s1 does not contain "string"

<sup>16</sup> std::unique\_ptr<std::int32\_t> ptr1 = std::make\_unique<std::int32\_t>(0);

<sup>18</sup> std::cout << ptr1.get() << std::endl; // Compliant by exception - move <sup>19</sup> // construction of std::unique\_ptr <sup>20</sup> // leaves moved-from object in a

• SEI CERT C++ [\[9\]](#page-276-5): [EXP63-CPP Do not rely on the value of a moved-from object.](https://www.securecoding.cert.org/confluence/display/cplusplus/EXP63-CPP.+Do+not+rely+on+the+value+of+a+moved-from+object)

**Move constructor shall not initialize its class members and base classes**

Data members or base classes initialization in move constructor needs to be done with move semantics. Move construction is an optimization strategy and the copyinitialization for data members and base classes will have negative impact on the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

program's performance, as well as it does not meet developer expectations.

<sup>21</sup> // well-specified state

**Rule A12-8-4 (required, implementation, automated)**

In move constructor, copy initialization for data members of scalar types does not

: x(oth.x), // Compliant by exception, std::int32\_t is of scalar

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

: x(oth.x), // Compliant by exception

s(std::move(oth.s)) // Compliant

// \$Id: A12-8-4.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

 : x(std::move(oth.x)), // Compliant s(std::move(oth.s)) // Compliant

**Exception**

**Example**

class A

 public: // ... A(A&& oth)

{

 { }

private:

 public: // ... B(B&& oth)

 { }

private:

 public: // ... C(C&& oth)

 { }

private:

160 of 371

std::int32\_t x = 0;

 std::int32\_t x; std::string s;

 }; class C

{

 std::int32\_t x; std::string s;

// type

s(oth.s) // Non-compliant

 }; class B

{

violate this rule.

 #include <cstdint> #include <string>

See: [Scalar-Types](#page-369-5).

• SEI CERT C++ [\[9\]](#page-276-5): [OOP11-CPP Do not copy-initialize members or base classes](https://www.securecoding.cert.org/confluence/display/cplusplus/OOP11-CPP.+Do+not+copy-initialize+members+or+base+classes+from+a+move+constructor)

**A copy assignment and a move assignment operators shall handle self-**

User-defined copy assignment operator and move assignment operator need to prevent self-assignment, so the operation will not leave the object in an indeterminate state. If the given parameter is the same object as the local object, destroying object-local resources will invalidate them. It violates the copy/move assignment

Note that STL containers assume that self-assignment of an object is correctly handled.

Self-assignment problem can also be solved using swap operators. See rule: [A12-8-2.](#page-155-0)

<sup>21</sup> aPtr = new A(\*oth.aPtr); // If this is the self-copy case, then <sup>22</sup> // the oth.a\_ptr is already deleted

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

Otherwise it may lead to unexpected behavior of an STL container.

<sup>1</sup> // \$Id: A12-8-5.cpp 271773 2017-03-23 13:16:53Z piotr.tanski \$

<sup>14</sup> B& operator=(B const& oth) // Non-compliant

<sup>45</sup> std::string s = "Default string";

[from a move constructor.](https://www.securecoding.cert.org/confluence/display/cplusplus/OOP11-CPP.+Do+not+copy-initialize+members+or+base+classes+from+a+move+constructor)

**Rule A12-8-5 (required, implementation, automated)**

<span id="page-160-0"></span><sup>46</sup> };

**See also**

**assignment.**

**Rationale**

postconditions.

**Example**

<sup>4</sup> struct A

<sup>12</sup> public: <sup>13</sup> // ...

<sup>19</sup> try <sup>20</sup> {

<sup>23</sup> }

<sup>25</sup> {

161 of 371

<sup>16</sup> i = oth.i; <sup>17</sup> delete aPtr;

<sup>24</sup> catch (std::bad\_alloc&)

<sup>15</sup> {

<sup>5</sup> {

<sup>9</sup> }; <sup>10</sup> class B

<sup>11</sup> {

18

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

<sup>6</sup> std::int32\_t number; <sup>7</sup> std::int32\_t\* ptr; <sup>8</sup> // Implementation

aPtr = nullptr;

return \*this;

 std::int16\_t i = 0; A\* aPtr = nullptr;

if (this != &oth)

 i = oth.i; delete aPtr; aPtr = tmpPtr;

return \*this;

if (this != &oth)

 i = oth.i; delete aPtr; aPtr = tmpPtr;

return \*this;

 std::int16\_t i = 0; A\* aPtr = nullptr;

C& operator=(C const& oth) // Compliant

A\* tmpPtr = new A(\*oth.aPtr);

C& operator=(C&& oth) // Compliant

A\* tmpPtr = new A{std::move(\*oth.aPtr)};

• SEI CERT C++ [\[9\]](#page-276-5): [OOP54-CPP Gracefully handle self-assignment.](https://www.securecoding.cert.org/confluence/display/cplusplus/OOP54-CPP.+Gracefully+handle+self-assignment)

• C++ Core Guidelines [\[10\]](#page-276-6): [C.62: Make copy assignment safe for self-assignment.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerc-copy-selfac62-make-copy-assignment-safe-for-self-assignment)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

}

private:

public:

{

}

{

}

private:

**See also**

162 of 371

}

}

{

<span id="page-161-0"></span>};

{

}

 }; class C

{

**Copy and move constructors and copy assignment and move assignment operators shall be declared protected or defined "=delete" in base class.**

Invoking copy or move constructor or copy assignment or move assignment operator from the top of a class hierarchy bypasses the underlying implementations. This results

**Rule A12-8-6 (required, implementation, automated)**

in "slicing" where only the base sub-objects being copied or moved.

// \$Id: A12-8-6.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

**Rationale**

**Example**

{

};

 { };

{

};

 { };

{

public:

163 of 371

public:

protected:

public:

 #include <memory> #include <utility> #include <vector>

A() = default;

virtual ~A() = 0;

class B : public A

 C() = default; virtual ~C() = 0;

class D : public C

 E() = default; virtual ~E() = 0;

class A // Abstract base class

class C // Abstract base class

class E // Abstract base class

 A(A const&) = default; // Non-compliant A(A&&) = default; // Non-compliant

 A& operator=(A const&) = default; // Non-compliant A& operator=(A&&) = default; // Non-compliant

 C(C const&) = default; // Compliant C(C&&) = default; // Compliant C& operator=(C const&) = default; // Compliant C& operator=(C&&) = default; // Compliant

 E(E const&) = delete; // Compliant E(E&&) = delete; // Compliant E& operator=(E const&) = delete; // Compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

E& operator=(E&&) = delete; // Compliant

 G(G const&) = default; // Non-compliant G(G&&) = default; // Non-compliant G& operator=(G const&) = default; // Non-compliant G& operator=(G&&) = default; // Non-compliant

\*ptr1 = \*ptr2; // Partial assignment only

\*ptr7 = \*ptr8; // Partial assignment only

\*ptr7 = std::move(\*ptr8); // Partial move only

//\*ptr3 = \*ptr4; // Compilation error - copy assignment operator of class C

//\*ptr3 = std::move(\*ptr4); // Compilation error - move assignment operator

//\*ptr5 = \*ptr6; // Compilation error - use of deleted copy assignment

//\*ptr5 = std::move(\*ptr6); // Compilation error - use of deleted move

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

\*ptr1 = std::move(\*ptr2); // Partial move only

class G // Non-abstract base class

};

 { };

{

};

 { };

{

public:

class F : public E

G() = default;

class H : public G

void fn1() noexcept

 A\* ptr1 = &obj1; A\* ptr2 = &obj2;

 C\* ptr3 = &obj3; C\* ptr4 = &obj4;

// is protected

 E\* ptr5 = &obj5; E\* ptr6 = &obj6;

 G\* ptr7 = &obj7; G\* ptr8 = &obj8;

// assignment operator

class I // Non-abstract base class

// operator

 H obj7; H obj8;

164 of 371

}

{

// of class C is protected

 B obj1; B obj2;

 D obj3; D obj4;

 F obj5; F obj6;

virtual ~G() = default;

public:

protected:

};

{

};

{

<span id="page-164-0"></span>}

**See also**

165 of 371

public:

 I() = default; ~I() = default;

class J : public I

 J() = default; ~J() = default;

void fn2() noexcept

std::vector<I> v1;

std::vector<J> v2;

// constructor of I class

 J(J const&) = default; J(J&&) = default;

 J& operator=(J const&) = default; J& operator=(J&&) = default;

 I(I const&) = default; // Compliant I(I&&) = default; // Compliant I& operator=(I const&) = default; // Compliant I& operator=(I&&) = default; // Compliant

// constructor of I class, slicing does not occur

v2.push\_back(J{}); // No compilation error

std::vector<std::unique\_ptr<I>> v3;

[protected or define it =delete.](http://www.codingstandard.com/rule/12-5-8-make-the-copy-assignment-operator-of-an-abstract-class-protected-or-define-it-delete/)

// v1.push\_back(J{}); // Compilation-error on calling a deleted move

// v1.push\_back(I{}); // Compilation-error on calling a deleted move

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 12-8-2 The copy assignment operator shall be

• HIC++ v4.0 [\[8\]](#page-276-4): [12.5.8 Make the copy assignment operator of an abstract class](http://www.codingstandard.com/rule/12-5-8-make-the-copy-assignment-operator-of-an-abstract-class-protected-or-define-it-delete/)

• C++ Core Guidelines [\[10\]](#page-276-6): [C.67: A base class should suppress copying, and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerc-copy-virtualac67-a-base-class-should-suppress-copying-and-provide-a-virtual-clone-instead-if-copying-is-desired)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 v3.push\_back(std::unique\_ptr<I>{}); // No compilation error v3.push\_back(std::make\_unique<I>()); // No compilation error v3.push\_back(std::make\_unique<J>()); // No compilation error v3.emplace\_back(); // No compilation error

declared protected or private in an abstract class.

[provide a virtual clone instead if "'copying"' is desired.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerc-copy-virtualac67-a-base-class-should-suppress-copying-and-provide-a-virtual-clone-instead-if-copying-is-desired)

**Assignment operators should be declared with the ref-qualifier &.**

**Rule A12-8-7 (advisory, implementation, automated)**

User declared assignment operators differ from built-in operators in a way that they accept rvalues as parameters, which is confusing. Adding & to the function declaration prohibits rvalue parameters and ensures that all of the calls can only be made on lvalue

Note that this rule applies to all assignment operators, e.g. operator=(), operator\*=(),

f1() \*= 10; // Temporary result of f1() multiplied by 10. No compile-time

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// f2() \*= 10; // Compile-time error due to ref-qualifier

objects, which results with the same behavior as for built-in types.

// \$Id: A12-8-7.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

A& operator\*=(std::int32\_t i) // Non-compliant

B& operator\*=(std::int32\_t) & // Compliant

**Rationale**

operator+=.

#include <cstdint>

A() = default;

return \*this;

// ...

A f1() noexcept

return A{};

B() = default;

return \*this;

std::int32\_t f3() noexcept

// error.

int main(int, char\*\*)

// ...

B f2() noexcept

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

166 of 371

public:

public:

{

• HIC++ v4.0 [\[8\]](#page-276-4): [12.5.7 Declare assignment operators with the ref-qualifier &.](http://www.codingstandard.com/rule/12-5-7-declare-assignment-operators-with-the-ref-qualifier/)

A programmer has limited control on the types of parameters passed to user-defined conversion operators. Also, it is implementation-defined whether fixed-size types from

Note that user-defined literals are not widespread in C++ Standard Library. They are used to convert literals to objects of type std::chrono::duration (i.e. h, min, s, ms, us,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<cstdint> header are compatible with the types allowed by user-defined literals.

<sup>42</sup> // f3() \*= 10; // Compile-time error on built-in type

• cppreference.com [\[15\]](#page-276-9): [Assignment operators.](http://en.cppreference.com/w/cpp/language/operator_assignment)

**Rule A13-1-1 (required, implementation, automated)**

User-defined literals permits only following types for parameter lists:

<sup>41</sup> ;

**See also**

**Rationale**

• const char\*

• long double

• char

• wchar\_t

• char16\_t

• char32\_t

**Example**

167 of 371

• unsigned long long int

• const char\*, std::size\_t

• const wchar\_t\*, std::size\_t

• const char16\_t\*, std::size\_t

• const char32\_t\*, std::size\_t

ns), std::complex and basic\_string.

<span id="page-166-0"></span>**6.13 Overloading**

<span id="page-166-1"></span>**6.13.1 Overloadable declarations**

**User-defined literals shall not be used.**

<sup>43</sup> }

constexpr std::uint64\_t operator"" \_m(std::uint64\_t meters) // Non-compliant

// std::uint64\_t meters = 300\_m; // Compilation error - uint64\_t has

**Rule A13-1-2 (required, implementation, automated)**

// \$Id: A13-1-2.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

constexpr long double operator"" \_m(long double meters) // Compliant

constexpr long double operator"" \_kg(long double kilograms) // Compliant

constexpr long double operator"" m(long double meters) // Non-compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**underscore followed by one or more letters.**

provided by the standard library.

 // type, not compatible with user-defined literals. On 64-bit machines, // uint64\_t is defined as unsigned long, and not unsigned long long

**User defined suffixes of the user defined literal operators shall start with**

Suffixes that do not begin with the underscore character are reserved for operators

// \$Id: A13-1-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

 constexpr unsigned long long int operator"" \_ft( unsigned long long int feet) // Non-compliant

unsigned long long int feets = 200\_ft;

#include <cstdint>

 // Implementation return feet;

 // Implementation return meters;

void fn() noexcept

// invalid

**See also**

**Rationale**

**Example**

 // Implementation return meters;

 // Implementation return kilograms;

 // Implementation return meters;

168 of 371

{

}

{

}

{

• none

{

}

{

}

{

<span id="page-167-0"></span>}

**User defined literals operators shall only perform conversion of passed**

It is expected behavior that the user-defined literals operators are only used to convert passed parameters to the type of declared return value. User-defined literals are not

}

{

}

{

}

void fn()

**See also**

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

169 of 371

 #include <cstdint> #include <iostream>

struct Temperature

• none

**parameters.**

 // Implementation return kilograms;

 long double weight = 20.0\_kg; long double distance = 204.8\_m;

 constexpr long double operator"" kilograms( long double kilograms) // Non-compliant

supposed to provide any other side-effects.

unsigned long long int volume;

return Cube(volume); // Compliant

unsigned long long int kelvins;

return Temperature(kelvins); // Compliant

static void sumDistances(std::int32\_t distance)

**Rule A13-1-3 (required, implementation, automated)**

// \$Id: A13-1-3.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

constexpr Cube operator"" \_m3(unsigned long long int volume)

constexpr explicit Cube(unsigned long long int v) : volume(v) {}

constexpr explicit Temperature(unsigned long long int k) : kelvins(k) {}

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

constexpr Temperature operator"" \_K(unsigned long long int kelvins)

static std::int32\_t overallDistance = 0;

Distance operator"" \_m(long double meters)

return Distance(meters / 1000);

<span id="page-169-0"></span>**6.13.2 Declaration matching**

void operator"" \_print(const char\* str)

// side-effect

explicit Distance(long double kms) : kilometers(kms) {}

**Rule A13-2-1 (required, implementation, automated)**

**An assignment operator shall return a reference to "this".**

// \$Id: A13-2-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

A& operator=(const A&) & // Compliant

sumDistances(meters); // Non-compliant - function has a side-effect

// does not perform conversion and has a

std::cout << str << '\n'; // Non-compliant - user-defined literal operator

Returning a type "T&" from an assignment operator is consistent with the C++ Standard

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

overallDistance += distance;

long double kilometers;

}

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

170 of 371

{

 public: // ...

// ...

return \*this;

{

**Example**

• none

struct Distance

• HIC++ v4.0 [\[8\]](#page-276-4): [13.2.2 Ensure that the return type of an overloaded binary](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

• C++ Core Guidelines [\[10\]](#page-276-6): [F.47: Return T& from assignment operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerf-assignment-opaf47-return-t-from-assignment-operators)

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

 public: // ...

// ...

return \*this;

{

 } }; 

class C

{

 } }; 

class D

{

<span id="page-170-0"></span> } };

 public: // ...

// ...

**See also**

**Rationale**

**Example**

171 of 371

C++ Standard Library.

See: [prvalue](#page-369-6).

return this;

{

 public: // ...

// ...

return \*this;

{

#include <cstdint>

return A{};

return 0;

return A{};

return A{};

**See also**

**Rationale**

Library.

class A

 { }; 

{

**Example**

#include <cstdint>

return true;

172 of 371

return new A{};

A operator+(A const&, A const&) noexcept // Compliant

A operator&(A const&, A const&)noexcept // Compliant

std::int32\_t operator/(A const&, A const&) noexcept // Compliant

const A operator-(A const&, std::int32\_t) noexcept // Non-compliant

• HIC++ v4.0 [\[8\]](#page-276-4): [13.2.2 Ensure that the return type of an overloaded binary](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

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

<span id="page-171-0"></span>}

class A

<sup>12</sup> bool operator<(A const&, A const&) noexcept // Compliant

<sup>24</sup> A operator>=(A const&, A const&) noexcept // Non-compliant

[operator matches the built-in counterparts.](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

developer's confusion on which function will be called.

<sup>1</sup> // \$Id: A13-3-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

**Rule A13-3-1 (required, implementation, automated)**

<sup>16</sup> bool operator!=(A const& lhs, A const& rhs) noexcept // Compliant

<sup>20</sup> std::int32\_t operator>(A const&, A const&) noexcept // Non-compliant

<sup>28</sup> const A& operator<=(A const& lhs, A const& rhs) noexcept // Non-compliant

• HIC++ v4.0 [\[8\]](#page-276-4): [13.2.2 Ensure that the return type of an overloaded binary](http://www.codingstandard.com/rule/13-2-2-ensure-that-the-return-type-of-an-overloaded-binary-operator-matches-the-built-in-counterparts/)

**A function that contains "forwarding reference" as its argument shall not be**

A template parameter that is declared "T&&" (Scott Meters called it a "universal reference", while C++ Language Standard calls it a "forwarding reference") will deduce for any type. Overloading functions with "forwarding reference" argument may lead to

Declaring an overloading function that takes a "forwarding reference" parameter to be

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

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

<sup>14</sup> return false;

<sup>22</sup> return -1;

<sup>26</sup> return A{};

<sup>30</sup> return lhs;

**See also**

<sup>18</sup> return !(operator==(lhs, rhs));

<span id="page-172-0"></span>**6.13.3 Overload resolution**

"=delete" does not violate this rule.

<sup>4</sup> void f1(T&& t) noexcept(false)

**overloaded.**

**Rationale**

**Exception**

**Example**

173 of 371

<sup>2</sup> #include <cstdint> <sup>3</sup> template <typename T>

<sup>8</sup> std::int32\_t&& t) noexcept // Non-compliant - overloading a function with

<sup>9</sup> // forwarding reference

<sup>16</sup> void f2(std::int32\_t&) = delete; // Compliant by exception

**Rule A13-5-1 (required, implementation, automated)**

<sup>26</sup> // f2(x); // Compilation error, the overloading function is deleted

• HIC++ v4.0 [\[8\]](#page-276-4): [13.1.2 If a member of a set of callable functions includes a](http://www.codingstandard.com/rule/13-1-2-if-a-member-of-a-set-of-callable-functions-includes-a-universal-reference-parameter-ensure-that-one-appears-in-the-same-position-for-all-other-members/) [universal reference parameter, ensure that one appears in the same position for](http://www.codingstandard.com/rule/13-1-2-if-a-member-of-a-set-of-callable-functions-includes-a-universal-reference-parameter-ensure-that-one-appears-in-the-same-position-for-all-other-members/)

• Effective Modern C++ [\[12\]](#page-276-12): Item 26. Avoid overloading on universal references.

**If "operator[]" is to be overloaded with a non-const version, const version**

A non-const overload of the subscript operator allows an object to be modified, by returning a reference to member data, but it does not allow reading from const objects. The const version of "operator[]" needs to be implemented to ensure that the operator

Note that one can provide a const version of operator[] (to support read-only access to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>5</sup> { <sup>6</sup> }

<sup>10</sup> { <sup>11</sup> }

<sup>14</sup> { <sup>15</sup> }

17

<sup>19</sup> {

<sup>27</sup> }

**See also**

**Rationale**

**Example**

174 of 371

<sup>7</sup> void f1(

<sup>12</sup> template <typename T>

<sup>18</sup> int main(int, char\*\*)

<sup>20</sup> std::int32\_t x = 0;

<sup>13</sup> void f2(T&& t) noexcept(false)

<sup>21</sup> f1(x); // Calls f1(T&&) with T = int& <sup>22</sup> f1(+x); // Calls f1(std::int32\_t&&) <sup>23</sup> f1(0); // Calls f1(std::int32\_t&&)

<sup>25</sup> f2(0); // Calls f2(T&&) with T = int

[all other members.](http://www.codingstandard.com/rule/13-1-2-if-a-member-of-a-set-of-callable-functions-includes-a-universal-reference-parameter-ensure-that-one-appears-in-the-same-position-for-all-other-members/)

<span id="page-173-0"></span>**6.13.5 Overloaded operators**

**shall also be implemented.**

can be invoked on a const object.

elements), but without a non-const version.

<sup>24</sup> f1(0U); // Calls f1(T&&) with T = unsigned int

// \$Id: A13-5-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

std::int32\_t index) // Compliant - non-const version

std::int32\_t index) const // Compliant - const version

 #include <cstdint> class Container1

std::int32\_t& operator[](

std::int32\_t operator[](

return container[index];

return container[index];

std::int32\_t container[maxSize];

 e = c2[0]; // Const version called // c2[0] = 20; // Compilation error

static constexpr std::int32\_t maxSize = 10;

[implement both const and non-const versions.](http://www.codingstandard.com/rule/13-2-4-when-overloading-the-subscript-operator-operator-implement-both-const-and-non-const-versions/)

**Rule A13-6-1 (required, implementation, automated)**

static constexpr std::int32\_t maxSize = 10;

 std::int32\_t e = c1[0]; // Non-const version called c1[0] = 20; // Non-const version called

class Container2 // Non-compliant - only non-const version of operator[]

std::int32\_t& operator[](std::int32\_t index) { return container[index]; }

• HIC++ v4.0 [\[8\]](#page-276-4): [13.2.4 When overloading the subscript operator \(operator\[\]\)](http://www.codingstandard.com/rule/13-2-4-when-overloading-the-subscript-operator-operator-implement-both-const-and-non-const-versions/)

**Digit sequences separators ' shall only be used as follows: (1) for decimal,**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

{

public:

{

}

{

}

private:

void fn() noexcept

Container1 c1;

Container1 const c2{};

// implemented

std::int32\_t container[maxSize];

<span id="page-174-0"></span>**6.13.6 Build-in operators**

};

{

}

{

};

public:

private:

**See also**

175 of 371

**every 3 digits, (2) for hexadecimal, every 2 digits, (3) for binary, every 4 digits.**

Since C++14 Language Standard it is allowed (optionally) to separate any two digits in digit sequences with separator '. However, to meet developer expectations, usage of

• for decimal values, separator can be placed every 3 digits, e.g. 3'000'000,

• for hexadecimal values, separator can be placed every 2 digits, e.g.

• for binary values, separator can be placed very 4 digits, e.g. 0b1001'1101'0010

separator in integer and floating-point digit sequences should be unified:

<sup>1</sup> // \$Id: A13-6-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

• ISO 26262-6 [\[4\]](#page-276-14): 8.4.4 e) readability and comprehensibility

**Rule A14-1-1 (advisory, implementation, non-automated)**

**A template should check if a specific template argument is suitable for this**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 std::uint32\_t decimal1 = 3'000'000; // Compliant std::uint32\_t decimal2 = 4'500; // Compliant std::uint32\_t decimal3 = 54'00'30; // Non-compliant float decimal4 = 3.141'592'653; // Compliant float decimal5 = 3.1'4159'265'3; // Non-compliant std::uint32\_t hex1 = 0xFF'FF'FF'FF; // Compliant std::uint32\_t hex2 = 0xFAB'1'FFFFF; // Non-compliant std::uint8\_t binary1 = 0b1001'0011; // Compliant std::uint8\_t binary2 = 0b10'00'10'01; // Non-compliant

**Rationale**

**Example**

<sup>4</sup> {

<sup>14</sup> }

**See also**

• none

<span id="page-175-0"></span>**6.14 Templates**

<span id="page-175-2"></span>**6.14.1 Template parameters**

<span id="page-175-1"></span>**6.14.0 General**

**template.**

176 of 371

<sup>2</sup> #include <cstdint> <sup>3</sup> void fn() noexcept

3.141'592'653

0xFF'FF'FF'FF

If a template class or function requires specific characteristics from a template type (e.g. if it is move constructible, copyable, etc.), then it needs to check whether the type matches the requirements to detect possible faults. The goal of this rule is to ensure that a template defines all of the preconditions that a template argument needs to fulfill

without having any information about the specific class.

This can be achieved in compile time using static\_assert assertion.

"Given template type is not copy constructible."); // Compliant

"Given template type is not trivially copy constructible.");

"Given template type is not trivially move constructible.");

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

static\_assert(std::is\_trivially\_copy\_constructible<T>(),

static\_assert(std::is\_trivially\_move\_constructible<T>(),

// \$Id: A14-1-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

**Rationale**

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

177 of 371

static\_assert(

A(A const&) = delete;

B(B const&) = default;

A& operator=(A const&) = delete;

B& operator=(B const&) = default;

void f1(T const& obj) noexcept(false)

std::is\_copy\_constructible<T>(),

B& operator=(B&&) = default;

A& operator=(A&&) = delete;

"Given template type is not trivially copy assignable.");

"Given template type is not trivially move assignable.");

 D(D const&) = default; // Non-compliant - T may not be copyable D& operator=(D const&) = default; // Non-compliant - T may not be copyable D(D&&) = default; // Non-compliant - T may not be movable D& operator=(D&&) = default; // Non-compliant - T may not be movable

// f1<A>(a); // Class A is not copy constructible, compile-time error

// D<A> d2 = d1; // Class D can not be copied, because class A is not

// C<A> c1; // Class A can not be used for template class C, compile-time

// D<A> d3 = std::move(d1); // Class D can not be moved, because class A is

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

f1<B>(b); // Class B is copy constructible

// copyable, compile=time error occurs

// not movable, compile-time error occurs

C<B> c2; // Class B can be used for template class C

static\_assert(std::is\_trivially\_copy\_assignable<T>(),

static\_assert(std::is\_trivially\_move\_assignable<T>(),

};

{

};

{

// Compliant

C() = default;

C(C&&) = default;

template <typename T>

D() = default;

void f2() noexcept

// error occurs

D<B> d6 = std::move(d4);

C(C const&) = default;

C& operator=(C const&) = default;

C& operator=(C&&) = default;

public:

 private: T c;

class D

public:

 private: T d;

 A a; B b;

// occurs

D<A> d1;

 D<B> d4; D<B> d5 = d4;

**See also**

178 of 371

}

• C++ Core Guidelines [\[10\]](#page-276-6): [T.150: Check that a class matches a concept using](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-check-class)

**A copy constructor shall be declared when there is a template constructor**

Note: Move constructor will not be generated implicitly if a user defines a copy

**A copy assignment operator shall be declared when there is a template**

**In a class template with a dependent base, any name that may be found in**

**A type used as a template argument shall provide all members that are used**

If a type used as a template argument does not provide all the members used by the template, the instantiation of the template will result in an ill-formed program. It is not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

clear for developer whether the template should be used with the type.

<sup>1</sup> // \$Id: A14-7-1.cpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

**that dependent base shall be referred to using a qualified-id or this->.**

**assignment operator with a parameter that is a generic parameter.**

[static\\_assert.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-check-class)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-178-1"></span>**6.14.6 Name resolution**

See MISRA C++ 2008 [\[6\]](#page-276-2)

**by the template.**

**Rationale**

**Example**

179 of 371

<sup>2</sup> #include <cstdint>

constructor.

<span id="page-178-0"></span>**6.14.5 Template declarations**

**Rule M14-5-2 (required, implementation, automated)**

**with a single parameter that is a generic parameter.**

**Rule M14-5-3 (required, implementation, automated)**

**Rule M14-6-1 (required, implementation, automated)**

<span id="page-178-2"></span>**6.14.7 Template instantiation and specialization**

**Rule A14-7-1 (required, implementation, automated)**

void setProperty(std::int32\_t x) noexcept { property = x; }

D<A> d1; // Compliant - struct A provides all needed members

// d2.f2(); // Compilation error - no 'property' in struct B

D<C> d3; // Non-compliant - struct C does not provide property

// d3.f2(); // Compilation error - no property in struct C

D<B> d2; // Non-compliant - struct B does not provide needed members

// d2.f3(); // Compilation error - no member named 'doSomething' in struct

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

class A

public:

private:

struct B

public:

class D

{

}

{

 } }; 

{

public:

T t;

void f3()

T t;

 d1.f1(); d1.f2(); d1.f3();

d2.f1();

d3.f1();

d3.f3();

180 of 371

// B

 void f1() {} void f2()

void doSomething() noexcept {}

void doSomething() noexcept {}

std::int32\_t property;

template <typename T>

t.setProperty(0);

t.doSomething();

void fn() noexcept

{

};

 { }; class C

{

};

{

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 14-7-2 (Required) For any given template specialization, an explicit instantiation of the template with the template arguments used in the specialization shall not render the program ill-formed.

**All partial and explicit specializations for a template shall be declared in the**

Note: If no partial or explicit specializations for a template are needed, then they do

**The set of function overloads should not contain function templates,**

If a function template or function specialization and a non-template overloading function are equivalent after overload resolution, the non-template overloading function will be

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M14-7-3 (required, implementation, automated)**

**same file as the declaration of their primary template.**

**Rule M14-8-1 (required, implementation, automated)**

**Rule A14-8-1 (advisory, implementation, automated)**

**Overloaded function templates shall not be explicitly specialized.**

**functions specializations and non-template overloading functions.**

chosen by the compiler. This may be inconsistent with developer expectations.

This rule does not apply to copy constructors or copy assignment operators.

<sup>1</sup> // \$Id: A14-8-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<span id="page-180-1"></span><sup>54</sup> }

**See also**

See MISRA C++ 2008 [\[6\]](#page-276-2)

not have to be declared.

See MISRA C++ 2008 [\[6\]](#page-276-2)

**Rationale**

**Exception**

**Example**

<sup>4</sup> void f1(T t)

181 of 371

<sup>5</sup> {

<sup>7</sup> }

<sup>2</sup> #include <cstdint> <sup>3</sup> template <typename T>

<sup>6</sup> // Implementation

<sup>8</sup> void f1(std::int16\_t n)

<span id="page-180-0"></span>**6.14.8 Function template specializations**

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

}

// Implementation

std::int16\_t x = 0;

template <typename T>

// Implementation

// Implementation

// Implementation

void fn2() noexcept

void f2(std::int16\_t n)

std::int16\_t x = 0;

f2<std::int16\_t>(x +

void f3(std::int16\_t n)

void f3(std::int32\_t n)

std::int16\_t x = 0;

template <typename T>

void f4(T t)

182 of 371

// Implementation

// Implementation

void fn3() noexcept

void f2<std::int16\_t>(std::int16\_t n)

void f2(T t)

template <>

 f1(x); // f1(std::int16\_t) is called f1(x + 10); // f1(T) is called with T = int

 f2(x); // f2(std::int16\_t) is called f2(x + 10); // f2(T) is called with T = int

 f3(x); // f3(std::int16\_t) is called f3(x + 10); // f3(std::int32\_t) is called

f2<>(x + 10); // explicit call to f2(T) with T = int

f2<>(x); // explicit call to f2<std::int16\_t>(std::int16\_t)

10); // explicit call to f2<std::int16\_t>(std::int16\_t)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

f1<>(x); // explicit call to f1(T) with T = short int

f1<>(x + 10); // explicit call to f1(T) with T = int

void fn1() noexcept

<sup>71</sup> f4(x); // f4(T) with T = short int is called

<sup>73</sup> f4<std::int16\_t>(x + 100); // explicit call to f4(T) with T = short int

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 14-8-2 (Advisory) The viable function set for a function call should either contain no function specializations, or only contain function

"The exception handling mechanism can provide an effective and clear means of handling error conditions, particularly where a function needs to return both some desired result together with an indication of success or failure. However, because of its ability to transfer control back up the call tree, it can also lead to code that is difficult to understand. Hence it is required that the mechanism is only used to capture behavior that is in some sense undesirable, and which is not expected to be seen in

"The preferred mechanism for reporting errors in a C++ program is exceptions rather than using error codes. A number of core language facilities, including dynamic\_cast, operator new(), and typeid, report failures by throwing exceptions. In addition, the C++ standard library makes heavy use of exceptions to report several different kinds of failures. Few C++ programs manage to avoid using some of these facilities." [ISO C++

Consequently, C++ programs need to be prepared for exceptions to occur and need to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>72</sup> f4(x + 10); // f4(T) with T = int is called

<sup>60</sup> {

<sup>62</sup> }

<sup>65</sup> {

<sup>67</sup> }

<sup>69</sup> {

<sup>74</sup> }

**See also**

<sup>63</sup> template <>

<sup>61</sup> // Implementation

<sup>66</sup> // Implementation

<sup>70</sup> std::int16\_t x = 0;

specializations.

Core Guidelines].

183 of 371

handle each appropriately.

**Challenges of using exceptions**

<span id="page-182-0"></span>**6.15 Exception handling**

**Advantages of using exceptions**

normal program execution." [MISRA C++ 2008]

**Issue: Solution:**

<sup>68</sup> void fn4() noexcept

<sup>64</sup> void f4<std::int16\_t>(std::int16\_t n)

Correctness of the exception handling Exception handling mechanism is implemented by

Hidden control flow ISO 26262-6 (Table \*) recommends "no hidden

Additional exit point from functions ISO 26262-6 (Table \*) highly recommends "one

safety requirements.

assigned task.

to maintain.

Code readability If exceptions are used correctly, in particularly by

Impact on runtime performance If a function does not throw an exception (i.e. error

thrown.

Impact on worst-case execution time The [A15-0-7](#page-197-0) rule requires that the

— AUTOSAR CONFIDENTIAL —

Exception safety and program state consistency after exception is

thrown

184 of 371

AUTOSAR AP Release 17-03

the compiler (by its library functions and machine code generator) and defined by the C++ Language Standard. Rule [A1-2-1](#page-27-0) requires that the compiler (including its exception handling routines), when used for safety-related software, meets appropriate

data flow or control flow" for ASIL A software and highly recommends it for ASIL B/C/D. Therefore, the Rule [A15-0-1](#page-185-0) prohibits the usage of exceptions for normal control flow of software - they are allowed only for errors where a function failed to perform its

entry and one exit point in subprograms and functions" for ASIL A software. Therefore, the Rule [A15-0-1](#page-185-0) prohibits the usage of exceptions for normal control flow of software - they are allowed only for errors where a function failed to perform its assigned task. Moreover, AUTOSAR C++ Coding Guidelines does not force developers to strictly follow single-point of exit approach as it does not necessarily make the code more readable or easier

using checked and unchecked exception types, see Rules: [A15-0-4](#page-193-0) and [A15-0-5,](#page-195-0) the code is easier to read and maintain than if using error codes. It avoids

The Rule [A15-0-2](#page-188-0) requires that functions provide at least "basic exception safety" (Note: this C++ term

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

185 of 371

implementation

AUTOSAR AP Release 17-03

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

<sup>15</sup> "Computed CRC is invalid."); // Non-compliant - CheckMessageCRC()

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

greatly enhancing reliability." [Effective Java 2nd Edition [\[14\]](#page-276-15)]

in particular concerning the use of unchecked and checked exceptions.

**Rule A15-0-1 (required, implementation, non-automated)**

the corresponding exception." [The C++ Programming Language [\[13\]](#page-276-16)]

<sup>1</sup> //% \$Id: A15-0-1.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

<sup>16</sup> // was able to perform <sup>17</sup> // its task, nothing exceptional about its invalid result

**–** runtime\_error

<span id="page-185-0"></span>**6.15.0 General**

**Rationale**

function.

**Example**

<sup>8</sup> {

<sup>13</sup> {

186 of 371

11

 #include <fstream> #include <stdexcept> #include <string> #include <vector>

exception when an error is detected.

<sup>6</sup> std::uint8\_t computeCrc(std::string& msg); <sup>7</sup> bool isMessageCrcCorrect1(std::string& message)

<sup>10</sup> std::uint8\_t receivedCRC = message.at(0);

<sup>12</sup> if (computedCRC != receivedCRC)

<sup>14</sup> throw std::logic\_error(

<sup>9</sup> std::uint8\_t computedCRC = computeCrc(message);

false; // Compliant - if CRC is not correct, then return "false"

 throw std::logic\_error("Preconditions are not met."); // Compliant - // SendData() was // not able to // perform its

 "Timeout on sending a message has been reached."); // Compliant - // SendData() // did not // perform its

std::int32\_t findIndex(std::vector<std::int32\_t>& v, std::int32\_t x) noexcept

if (v.at(i) == x) // v.at() throws an std::out\_of\_range exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// task

// task

}

return true;

isCorrect =

return isCorrect;

if (message.empty())

// Implementation

if (sendTimeoutReached)

bool isCorrect = true;

bool isMessageCrcCorrect2(std::string& message)

std::uint8\_t receivedCRC = message.at(0);

if (computedCRC != receivedCRC)

void sendData(std::string message)

bool sendTimeoutReached = false;

throw std::runtime\_error(

std::size\_t size = v.size();

for (std::size\_t i = 0U; i < size; ++i)

std::uint8\_t computedCRC = computeCrc(message);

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

{

187 of 371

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

// value in vector

// value in vector

bool readFile(std::string& filename) noexcept

std::ifstream file(filename, std::ios\_base::in);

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

188 of 371

if (!file.good())

throw std::runtime\_error(

throw std::runtime\_error(

}

{

}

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

std::uint32\_t x) // Non-compliant - inefficient and less readable version

std::uint32\_t x) // Compliant - the same functionality as fn1() function

• MISRA C++ 2008 [\[6\]](#page-276-2): 15-0-1 (Document) Exceptions shall only be used for error

• Effective Java 2nd Edition [\[14\]](#page-276-15): [Item 57: Use exceptions only for exceptional](http://jtechies.blogspot.com/2012/07/item-57-use-exceptions-only-for.html)

**At least the basic guarantee for exception safety shall be provided for all operations. In addition, each function may offer either the strong guarantee**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[10\]](#page-276-6): [E.3: Use exceptions for error handling only](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-errors)

• The C++ Programming Language [\[13\]](#page-276-16), 13.1.1. Exceptions

**Rule A15-0-2 (required, implementation, partially automated)**

// than its obvious alternative, e.g. fn2()

void fn1(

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

<span id="page-188-0"></span> } }

**See also**

189 of 371

{

void fn2(

if (x < 10)

{

Exceptions introduce additional data flow into a program. It is important to consider all the effects of code taking such paths to always recover from an exception error properly

"Well-designed functions are exception safe, meaning they offer at least the basic exception safety guarantee (i.e., the basic guarantee). Such functions assure callers that even if an exception is thrown, program invariants remain intact (i.e., no data structures are corrupted) and no resources are leaked. Functions offering the strong exception safety guarantee (i.e., the strong guarantee) assure callers that if an exception arises, the state of the program remains as it was prior to the call." [effective

The C++ standard library always provides one of the following guarantees for its

• Basic guarantee for all operations: The basic invariants of all objects are maintained, and no resources, such as memory, are leaked. In particular, the basic invariants of every built-in and standard-library type guarantee that you can

• Strong guarantee for key operations: in addition to providing the basic guarantee,

• Nothrow guarantee for some operations: in addition to providing the basic

guarantee, some operations are guaranteed not to throw any exception.

Nothrow means in this context that the function not only does not exit with an exception,

<sup>9</sup> copyBad(rhs); // Non-compliant - if an exception is thrown, an object

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>11</sup> copyGood(rhs); // Compliant - full object will be properly copied or

operations, the same needs to be followed by code compliant to the guidelines. "

destroy an object or assign to it after every standard-library operation

either the operation succeeds, or it has no effect.

<sup>1</sup> //% \$Id: A15-0-2.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

<sup>10</sup> // will be left in an indeterminate state

<sup>12</sup> // none of its properties will be changed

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

190 of 371

<sup>5</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <cstring>

<sup>7</sup> C1(const C1& rhs)

<sup>14</sup> ~C1() { delete[] e; }

<sup>17</sup> if (this != &rhs)

<sup>15</sup> void copyBad(const C1& rhs)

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

191 of 371

 { }

 }; class A

{

};

{

// be thrown

// thrown

void copyGood(const C1& rhs)

std::int32\_t\* eTmp = nullptr;

a2 = new A; // If memory allocation for a2 fails, catch-block will

• SEI CERT C++ [\[9\]](#page-276-5): [ERR56-CPP. Guarantee exception safety](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR56-CPP.+Guarantee+exception+safety)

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

192 of 371

 #include <cstdint> #include <stdexcept>

strong exception safety.

<span id="page-191-0"></span>};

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

 vec2.push\_back(A(i)); // Compliant - constructor of A(0) throws for // i = 0, but in this case strong exception // safety is guaranteed. While push\_back()

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

#include <vector>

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

193 of 371

<sup>55</sup> // offers strong exception safety guarantee, <sup>56</sup> // push\_back can only succeed to add a new <sup>57</sup> // element or fails and does not change the

**Rule A15-0-4 (required, implementation, non-automated)**

instances of unchecked exceptions category. Such problems include:

It is not possible to recover from such errors in a meaningful way.

<sup>1</sup> //% \$Id: A15-0-4.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

<sup>4</sup> class InvalidArguments : public std::logic\_error // Compliant - invalid <sup>5</sup> // arguments error is <sup>6</sup> // "unchecked" exception

<sup>11</sup> class OutOfMemory : public std::bad\_alloc // Compliant - insufficient memory <sup>12</sup> // error is "unchecked" exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**caller cannot reasonably be expected to recover.**

**Unchecked exceptions shall be used to represent errors from which the**

Problems that are unpreventable and not expected by the caller are represented with

• Software errors, i.e. preconditions/postconditions violations, arithmetic errors, failed assertions, sanity checks or invalid variable access, that in C++ are represented by logic\_error, bad\_exception, bad\_cast and bad\_typeid exceptions

• Internal errors of the executable (like VirtualMachineError of Java language), that in C++ are represented by bad\_alloc and bad\_array\_new\_length exceptions

<sup>58</sup> // container

<sup>61</sup> catch (std::invalid\_argument& e)

<sup>63</sup> // Handle an exception

or their subclasses

<sup>9</sup> using std::logic\_error::logic\_error;

<sup>59</sup> } <sup>60</sup> }

<sup>62</sup> {

<sup>64</sup> }

<span id="page-193-0"></span><sup>66</sup> return 0;

**See also**

**Rationale**

**Example**

<sup>7</sup> {

<sup>10</sup> };

<sup>13</sup> {

<sup>8</sup> public:

194 of 371

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

• none

65

<sup>67</sup> }

class DivisionByZero : public std::logic\_error // Compliant - division by zero

"Division by zero error"); // Unchecked exception thrown correctly

// error is "unchecked"

 class CommunicationError : public std::logic\_error // Non-compliant - // communication error // should be "checked"

double division(std::int32\_t a, std::int32\_t b) noexcept(false)

throw OutOfMemory(); // Unchecked exception thrown correctly

 throw InvalidArguments("Invalid parameters passed"); // Unchecked // exception // thrown // correctly

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// exception

public:

public:

public:

 // ... if (b == 0)

// ...

// ...

// ...

{

 } }

// ...

195 of 371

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

using std::bad\_alloc::bad\_alloc;

using std::logic\_error::logic\_error;

// exception but defined to be "unchecked"

using std::logic\_error::logic\_error;

void allocate(std::uint32\_t bytes) noexcept(false)

void sendData(std::int32\_t socket) noexcept(false)

void initializeSocket() noexcept(false)

bool validParameters = true;

bool isSentSuccessfully = true;

if (!validParameters)

throw DivisionByZero(

<sup>69</sup> throw CommunicationError("Could not send data"); // Unchecked exception <sup>70</sup> // thrown when checked <sup>71</sup> // exception should

• Effective Java: [Item 58: Use checked exceptions for recoverable conditions and](http://thefinestartist.com/effective-java/58) [runtime exceptions for programming errors,](http://thefinestartist.com/effective-java/58) [Item 60: Favor the use of standard](http://jtechies.blogspot.com/2012/07/item-60-favor-use-of-standard.html)

**Checked exceptions shall be used to represent errors from which the caller**

All expected by the caller, but also reasonable to recover from, problems are represented with instances of checked exceptions, in C++ represented by instances or subclasses of std::exception and std::runtime\_error exceptions. Such problems include input/output and other application's runtime errors. It is possible to handle such errors

"Overuse of checked exceptions can make an API far less pleasant to use. If a method throws one or more checked exceptions, the code that invokes the method must handle the exceptions in one or more catch blocks, or it must declare that it throws the exceptions and let them propagate outward. Either way, it places a nontrivial burden

The burden is justified if the exceptional condition cannot be prevented by proper use of the API and the programmer using the API can take some useful action once confronted with the exception. Unless both of these conditions hold, an unchecked

<sup>72</sup> // be.

**Rule A15-0-5 (required, implementation, non-automated)**

exception is more appropriate." [Effective Java 2nd Edition [\[14\]](#page-276-15)]

<sup>1</sup> //% \$Id: A15-0-5.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

<sup>5</sup> : public std::exception // Compliant - communication error is "checked"

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>8</sup> explicit CommunicationError(const char\* message) : msg(message) {} <sup>9</sup> CommunicationError(CommunicationError const&) noexcept = default;

**can reasonably be expected to recover.**

65

<sup>66</sup> // ...

<sup>68</sup> {

<span id="page-195-0"></span><sup>73</sup> } <sup>74</sup> }

**See also**

**Rationale**

[exceptions](http://jtechies.blogspot.com/2012/07/item-60-favor-use-of-standard.html)

in a meaningful way.

on the programmer.

**Example**

<sup>6</sup> {

<sup>7</sup> public:

196 of 371

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept> <sup>4</sup> class CommunicationError

<sup>67</sup> if (!isSentSuccessfully)

CommunicationError& operator=(CommunicationError const&) noexcept = default;

~CommunicationError() override = default;

using CommunicationError::CommunicationError;

using std::runtime\_error::runtime\_error;

// is "checked"

const char\* what() const noexcept override { return msg; }

: public CommunicationError // Compliant - bus error is "checked"

class Timeout : public std::runtime\_error // Compliant - communication timeout

 class PreconditionsError : public std::exception // Non-compliant - error on // preconditions check should // be "unchecked" but is // defined to be "checked"

void fn1(std::uint8\_t\* buffer, std::uint8\_t bufferLength) noexcept(false)

"Could not send data"); // Checked exception thrown correctly

void fn2(std::uint8\_t\* buffer, std::uint8\_t bufferLength) noexcept(false)

 throw PreconditionsError(); // An exception thrown on preconditions // check failure should be "Unchecked", but

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// PreconditionsError is "Checked"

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

197 of 371

{

private:

public:

public:

class BusError

const char\* msg;

// Implementation

bool sentSuccessfully = true;

throw CommunicationError(

bool initSuccessfully = true;

bool sentSuccessfully = true;

if (!initSuccessfully)

if (!sentSuccessfully)

<sup>67</sup> "Could not send data"); // Checked exception thrown correctly

<sup>73</sup> throw Timeout("Timeout reached"); // Checked exception thrown correctly

<sup>84</sup> "Resource is busy now"); // Checked exception thrown correctly

• Effective Java: [Item 58 - Use checked exceptions for recoverable conditions and](http://thefinestartist.com/effective-java/58)

**An analysis shall be performed to analyze the failure modes of exception handling. In particular, the following failure modes shall be analyzed: (a) worst time execution time not existing or cannot be determined, (b) stack not correctly unwound, (c) exception not thrown, other exception thrown, wrong catch activated, (d) memory not available while exception handling.**

Note that the worst-case execution time and behavior of exception handling can be hardware specific. This rule requires only that the exception handling is deterministic

Note: this analysis can be performed by the compiler supplier or it can be done by the

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>61</sup> bool isTimeout = false;

<sup>64</sup> if (!sentSuccessfully)

<sup>76</sup> void fn3(std::uint8\_t\* buffer) noexcept(false)

[runtime exceptions for programming errors.](http://thefinestartist.com/effective-java/58)

in the sense that it has a deterministic behavior.

**Rule A15-0-6 (required, verification, non-automated)**

<sup>78</sup> bool isResourceBusy = false;

<sup>83</sup> throw std::runtime\_error(

<sup>81</sup> if (isResourceBusy)

<sup>66</sup> throw BusError(

62

69

<sup>63</sup> // ...

<sup>70</sup> // ...

<sup>80</sup> // ...

**See also**

**Rationale**

project.

**See also**

198 of 371

• none

<sup>82</sup> {

<span id="page-197-0"></span><sup>85</sup> } <sup>86</sup> }

<sup>71</sup> if (isTimeout)

<sup>65</sup> {

<sup>68</sup> }

<sup>72</sup> {

<sup>74</sup> } <sup>75</sup> }

<sup>77</sup> {

79

**Exception handling mechanism shall guarantee a deterministic worst-case**

Compilers, i.e. GCC or Clang, uses dynamic memory allocation in order to allocate currently thrown exception in their exception handling mechanism implementations. This causes a non-deterministic execution time and run-time allocation errors. A possible working approach is to modify the memory allocator so that the dynamic

A static code analysis can search for a use of dynamic memory in the implementation of the try/catch mechanism of the compiler, to show if worst-case time cannot be ensured.

GCC compiler uses following gcc library's functions to provide exception handling

• Specific stack unwinding functions, i.e. \_Unwind\_RaiseException,

\_Unwind\_Resume, \_Unwind\_DeleteException, etc.

<sup>1</sup> //% \$Id: A15-0-7.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

<sup>13</sup> extern "C" void\* \_\_cxa\_allocate\_exception\_dynamically(size\_t thrownSize)

<sup>17</sup> malloc(size)); // Non-compliant - dynamic memory allocation used

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

memory does not need to be obtained (from OS) when an exception is thrown.

**Rule A15-0-7 (required, implementation, partially automated)**

**time execution time.**

mechanism routines:

• \_\_cxa\_throw

• \_\_cxa\_allocate\_exception

<sup>6</sup> // Exception's structure implementation

<sup>8</sup> extern "C" void fatalError(const char\* msg)

<sup>10</sup> // Reports an error and terminates the program

<sup>15</sup> size\_t size = thrownSize + sizeof(\_\_cxa\_exception); <sup>16</sup> \_\_cxa\_exception\* buffer = static\_cast<\_\_cxa\_exception\*>(

• \_\_cxa\_free\_exception

• \_\_cxa\_begin\_catch

• \_\_cxa\_end\_catch

**Example**

<sup>5</sup> {

<sup>7</sup> };

<sup>9</sup> {

<sup>11</sup> } 12

<sup>14</sup> {

18

<sup>20</sup> {

<sup>2</sup> #include <cstdlib> <sup>3</sup> #include <cstring> <sup>4</sup> struct \_\_cxa\_exception

<sup>19</sup> if (!buffer)

199 of 371

**Rationale**

<sup>21</sup> fatalError("Not enough memory to allocate exception!");

<sup>33</sup> extern "C" void\* \_\_cxa\_allocate\_exception\_statically(size\_t thrownSize)

<sup>36</sup> \_\_cxa\_exception\* buffer = static\_cast<\_\_cxa\_exception\*>(static\_malloc( <sup>37</sup> size)); // Compliant - memory allocation on static memory pool used

<sup>24</sup> memset(buffer, 0, sizeof(\_\_cxa\_exception));

<sup>30</sup> // Allocates memory using static memory pool

<sup>44</sup> memset(buffer, 0, sizeof(\_\_cxa\_exception));

**particular the exceptions processing.**

<sup>35</sup> size\_t size = thrownSize + sizeof(\_\_cxa\_exception);

<sup>41</sup> fatalError("Not enough memory to allocate exception!");

**Rule A15-0-8 (required, implementation, non-automated)**

**A worst-case execution time (WCET) analysis shall be performed to determine maximum execution time constraints of the software, covering in**

Some systems require a guarantee that an action will be performed within predictable time constraints. Such real-time systems are allowed to use exception handling mechanism only if there is a tool support for accurate predicting such maximum time

"Before deciding that you cannot afford or don't like exception-based error handling, have a look at the alternatives; they have their own complexities and problems. Also, as far as possible, measure before making claims about efficiency." [C++ Core Guidelines]

• MISRA C++ 2008 [\[6\]](#page-276-2): 15-0-1 (Document) Exceptions shall only be used for error

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

<sup>27</sup> extern "C" void\* static\_malloc(size\_t size)

<sup>22</sup> }

<sup>25</sup> return buffer + 1;

<sup>29</sup> void\* mem = NULL;

<sup>31</sup> return mem;

<sup>39</sup> if (!buffer)

<sup>45</sup> return buffer + 1;

23

<sup>26</sup> }

<sup>28</sup> {

<sup>32</sup> }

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

200 of 371

handling.

• none

• open-std.org [\[17\]](#page-276-11): [ISO/IEC TR 18015:2006\(E\). Technical Report on C++](http://www.open-std.org/jtc1/sc22/wg21/docs/TR18015.pdf)

[Performance](http://www.open-std.org/jtc1/sc22/wg21/docs/TR18015.pdf)

**Rationale**

unique.

<sup>4</sup> class A

<sup>10</sup> public:

<sup>14</sup> void f1()

<sup>18</sup> void f2()

<sup>22</sup> void f3()

<sup>27</sup> void f4()

201 of 371

<sup>5</sup> {

<sup>7</sup> };

<sup>9</sup> {

<sup>13</sup> };

<sup>15</sup> {

<sup>17</sup> }

<sup>19</sup> {

<sup>21</sup> }

<sup>23</sup> {

<sup>26</sup> }

**Example**

<sup>2</sup> #include <memory> <sup>3</sup> #include <stdexcept>

<sup>6</sup> // Implementation

<sup>12</sup> // Implementation

<sup>8</sup> class MyException : public std::logic\_error

<sup>11</sup> using std::logic\_error::logic\_error;

<sup>25</sup> // std::exception thrown

<span id="page-200-0"></span>**6.15.1 Throwing an exception**

**Rule A15-1-1 (required, implementation, automated)**

programmers are already familiar.". [Effective Java 2nd Edition [\[14\]](#page-276-15)]

from std::exception base class shall be used for exceptions.

<sup>1</sup> //% \$Id: A15-1-1.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>16</sup> throw - 1; // Non-compliant - integer literal thrown

<sup>20</sup> throw nullptr; // Non-compliant - null-pointer-constant thrown

<sup>24</sup> throw A(); // Non-compliant - user-defined type that does not inherit from

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Only instances of types derived from std::exception shall be thrown.**

If an object that inherits from std::exception is thrown, there's a guarantee that it serves to document the cause of an exception in an unified way. Also, "it makes your code easier to learn and re-use, because it matches established conventions with which

This means that only standard library exceptions or user-defined exceptions that inherit

Note that direct instances of std::exception are not to be thrown as they can not be

"Logic Error"}; // Compliant - std library exception thrown

 throw MyException{"Logic Error"}; // Compliant - user-defined type that // inherits from std::exception thrown

 std::logic\_error("Logic Error")); // Non-compliant - shared\_ptr does // not inherit from std::exception

// std::shared\_ptr<std::exception> type will not

• HIC++ v4.0 [\[8\]](#page-276-4): [15.1.1 Only use instances of std::exception for exceptions](http://www.codingstandard.com/rule/15-1-1-only-use-instances-of-stdexception-for-exceptions)

• C++ Core Guidelines [\[10\]](#page-276-6): [E.14: Use purpose-designed user-defined types as](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)

• Effective Java 2nd Edition [\[14\]](#page-276-15): [Item 60: Favor the use of standard exceptions](http://jtechies.blogspot.com/2012/07/item-60-favor-use-of-standard.html)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

catch (std::shared\_ptr<std::exception>& e) // An exception of

{

}

{

}

{

}

{

void f5()

void f6()

void f7()

f6();

 try {

}

{

}

{

<span id="page-201-0"></span> } }

**See also**

202 of 371

throw std::logic\_error{

throw std::make\_shared<std::exception>(

catch (std::exception& e) // An exception of

// be caught here

// Handle an exception

// unable to access

 // std::shared\_ptr<std::exception> // type will be caught here, but

[exceptions \(not built-in types\)](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)

**Rule A15-1-2 (required, implementation, automated)**

**An exception object shall not be a pointer.**

// std::logic\_error information

// Handle an exception

If an exception object of pointer type is thrown and that pointer refers to a dynamically created object, then it may be unclear which function is responsible for destroying it,

If an exception object of pointer type is thrown and that pointer refers to an automatic variable, it allows using a variable after its destruction, leading to undefined behavior.

**Rationale**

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

203 of 371

#include <cstdint>

// Implementation

void fn(std::int16\_t i)

and when. This may lead to memory leak.

This ambiguity does not exist if a copy of the object is thrown.

//% \$Id: A15-1-2.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

throw a1; // Compliant - copyable object thrown

throw A(); // Compliant - copyable object thrown

throw a2; // Compliant - copyable object thrown

throw & a1; // Non-compliant - pointer type thrown

throw a3; // Non-compliant - pointer type thrown

throw(\*a3); // Compliant - memory leak occurs, violates other rules

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• MISRA C++ 2008 [\[6\]](#page-276-2): 15-0-2 An exception object should not have pointer type.

• C++ Core Guidelines [\[10\]](#page-276-6): [E.13: Never throw while being the direct owner of an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-throw)

**Control shall not be transferred into a try or catch block using a goto or a**

**The assignment-expression of a throw statement shall not itself cause an**

**An empty throw (throw;) shall only be used in the compound statement of a**

Defining unique exceptions in the project significantly simplifies debug process.

An exception is considered to be unique if at least one of the following conditions is

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>45</sup> throw new A; // Non-compliant - pointer type thrown

**Rule M15-0-3 (required, implementation, automated)**

**Rule M15-1-1 (required, implementation, automated)**

**Rule M15-1-2 (required, implementation, automated)**

**Rule M15-1-3 (required, implementation, automated)**

**Rule A15-1-3 (advisory, implementation, automated)**

**All thrown exceptions should be unique.**

<sup>41</sup> }

<span id="page-203-0"></span><sup>46</sup> } <sup>47</sup> }

<sup>43</sup> else <sup>44</sup> {

**See also**

[object](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-throw)

**switch statement.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

**exception to be thrown.**

**NULL shall not be thrown explicitly.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**catch handler.**

**Rationale**

fulfilled:

204 of 371

42

• The error message (i.e. message itself, error code, etc.) of the exception does

• The type of the exception does not occur in any other place in the project

not occur in any other place in the project

 static std::string composeMessage(const char\* file, const char\* func, std::int32\_t line,

//% \$Id: A15-1-3.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

const std::string& message) noexcept

s << "(" << file << ", " << func << ":" << line << "): " << message;

throw std::logic\_error("Error"); // Non-compliant - both exception type and

throw std::logic\_error("f3(): preconditions were not met"); // Compliant -

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 // error // message is // unique

// error message are not unique

"Error"); // Compliant - exception type is unique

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

void f1()

// ...

void f2()

// ...

void f3()

// ...

// ...

// ...

205 of 371

 \_\_FILE\_\_, \_\_func\_\_, \_\_LINE\_\_,

 #include <iostream> #include <sstream> #include <stdexcept> #include <string>

std::stringstream s;

throw std::logic\_error("Error");

throw std::invalid\_argument(

void f4() noexcept(false)

void f5() noexcept(false)

throw std::logic\_error(composeMessage(

return s.str();

"postconditions were not met")); // Compliant - error message is unique

std::cout << e.what() << '\n'; // Only f3() throws this type of

// function threw

// function threw

// which function threw

**Rule A15-1-4 (required, implementation, partially automated)**

// exception, it is easy to deduce which

 std::cout << e.what() << '\n'; // f1() and f2() throw exactly the same // exceptions, unable to deduce which

 std::cout << e.what() << '\n'; // Debugging process simplified, because // of unique error message it is known

• Effective Java 2nd Edition [\[14\]](#page-276-15): [Item 63: Include failure-capture information in](http://jtechies.blogspot.com/2012/07/item-63-include-failure-capture.html)

**If a function exits with an exception, then before a throw, the function shall place all objects/resources that the function constructed in valid states or it**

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

}

{

<span id="page-205-0"></span> } }

**See also**

206 of 371

 try {

 f4(); f5();

 f1(); f2(); f3();

void f6() noexcept

catch (std::invalid\_argument& e)

catch (std::logic\_error& e)

catch (std::logic\_error& e)

[detail messages](http://jtechies.blogspot.com/2012/07/item-63-include-failure-capture.html)

**shall delete them.**

If the only handler to dynamically allocated memory or system resource (e.g. file, lock, network connection or thread) goes out of scope due to throwing an exception, memory leak occurs. Memory leaks lead to performance degradation, security violations and

Allocated memory or system resource can be released by explicit call to resource deinitialization or memory deallocation function (such as operator delete), before each return/try/break/continue statement. However, this solution is error prone and difficult

The recommended way of releasing dynamically allocated objects and resources is to follow RAII ("'Resource Acquisition Is Initialization"') design pattern, also known as Scope-Bound Resource Management or "Constructor Acquires, Destructor Releases" (CADRe). It allows to bind the life cycle of the resource to the lifetime of a scope-bound object. It guarantees that resources are properly deinitialized and released when data

Examples of RAII design pattern that significantly simplifies releasing objects/resources on throwing an exception are C++ smart pointers: std::unique\_ptr

<sup>1</sup> //% \$Id: A15-1-4.cpp 272338 2017-03-28 08:15:01Z piotr.tanski \$

<sup>8</sup> std::logic\_error\* e = new std::logic\_error("Logic Error 1");

<sup>14</sup> throw(\*e); // Non-compliant - fVeryBad() is not able to clean-up

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rationale**

software crashes.

flow reaches the end of the scope.

and std::shared\_ptr.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <memory> <sup>4</sup> #include <stdexcept>

<sup>5</sup> extern std::uint32\_t f1(); <sup>6</sup> void fVeryBad() noexcept(false)

<sup>10</sup> std::uint32\_t i = f1();

<sup>21</sup> void fBad() noexcept(false)

<sup>25</sup> std::uint32\_t i = f1();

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

<sup>13</sup> {

<sup>16</sup> }

<sup>18</sup> // ... <sup>19</sup> delete e;

<sup>24</sup> // ...

<sup>27</sup> if (i < 10)

207 of 371

to maintain.

 throw std::logic\_error("Logic Error 2"); // Non-compliant - exits from // fBad() without cleaning-up // allocated resources and // causes a memory leak

 throw std::runtime\_error("Runtime Error 3"); // Non-compliant - exits // from fBad() without // cleaning-up allocated // resources and causes a

delete x; // Deallocates claimed resource only in the end of fBad() scope

 delete y; // Deletes allocated resource before throwing an exception throw std::logic\_error("Logic Error 4"); // Compliant - deleting y // variable before exception // leaves the fGood() scope

 delete y; // Deletes allocated resource before throwing an exception throw std::runtime\_error("Runtime Error 5"); // Compliant - deleting y

delete y; // Deletes allocated resource before throwing an exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 // variable before // exception leaves the

// fGood() scope

// again, difficult to maintain

// fGood() scope

 "Invalid Argument 1"); // Compliant - deleting // y variable before // exception leaves the

throw std::invalid\_argument(

// memory leak

{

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

208 of 371

else if (i < 20)

void fGood() noexcept(false)

std::uint32\_t i = f1();

std::int32\_t\* y = new std::int32\_t(0);

delete y; // Deallocates claimed resource also in the end of fGood() scope

std::unique\_ptr<std::int32\_t> z = std::make\_unique<std::int32\_t>(0);

 throw std::logic\_error("Logic Error 6"); // Compliant - leaving the // fBest() scope causes // deallocation of all

 throw std::runtime\_error("Runtime Error 3"); // Compliant - leaving the // fBest() scope causes // deallocation of all // automatic variables, // unique\_ptrs, too

 "Invalid Argument 2"); // Compliant - leaving the fBest() scope // causes deallocation of all automatic

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// variables, unique\_ptrs,

}

// ...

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

209 of 371

~CRaii()

 delete x; x = nullptr;

throw std::invalid\_argument(

// z is deallocated automatically here, too

class CRaii // Simple class that follows RAII pattern

CRaii(std::int32\_t\* pointer) noexcept : x(pointer) {}

void fBest() noexcept(false)

std::uint32\_t i = f1();

// automatic variables, unique\_ptrs, too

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

 throw std::logic\_error("Logic Error 7"); // Compliant - leaving the // fBest2() scope causes a1 // variable deallocation

 throw std::runtime\_error("Runtime Error 4"); // Compliant - leaving the // fBest2() scope causes

"Invalid Argument 3"); // Compliant - leaving the fBest2() scope

• SEI CERT C++ [\[9\]](#page-276-5): [ERR57-CPP. Do not leak resources when handling](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR57-CPP.+Do+not+leak+resources+when+handling+exceptions)

An execution boundary is the delimitation between code compiled by differing compilers, including different versions of a compiler produced by the same vendor. For instance, a function may be declared in a header file but defined in a library that is loaded at runtime. The execution boundary is between the call site in the executable

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// causes a1 variable deallocation

• C++ Core Guidelines [\[10\]](#page-276-6): [E.6: Use RAII to prevent leaks.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-raii)

**Rule A15-1-5 (required, implementation, non-automated)**

**Exceptions shall not be thrown across execution boundaries.**

// automatically

 // a1 variable // deallocation // automatically

std::int32\_t\* x;

void fBest2() noexcept(false)

std::uint32\_t i = f1();

CRaii a1(new std::int32\_t(10));

};

{

{

}

{

}

{

}

// ...

**See also**

**Rationale**

210 of 371

[exceptions](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR57-CPP.+Do+not+leak+resources+when+handling+exceptions)

}

// ...

if (i < 10)

else if (i < 20)

else if (i < 30)

throw std::invalid\_argument(

// automatically

<span id="page-209-0"></span>// a1 is deallocated automatically here, too

and the function implementation in the library. Such boundaries are also called ABI (application binary interface) boundaries because they relate to the interoperability of

Throwing an exception across an execution boundary requires that both sides of the execution boundary use the same ABI for exception handling, which may be difficult to

If it can be ensured that the execution boundaries use the same ABI for exception handling routines on both sides, then throwing an exception across these execution

• SEI CERT C++ [\[9\]](#page-276-5): [ERR59-CPP. Do not throw an exception across execution](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR59-CPP.+Do+not+throw+an+exception+across+execution+boundaries)

**Constructors that are not noexcept shall not be invoked before program**

Before the program starts executing the body of main function, it is in a start-up phase, constructing and initializing static objects. There is nowhere an exception handler can be placed to catch exceptions thrown during this phase, so if an exception is thrown it

Such errors may be more difficult to find because an error message can not be logged,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

leads to the program being terminated in an implementation-defined manner.

due to lack of exception handling mechanism during static initialization.

<sup>1</sup> //% \$Id: A15-2-1.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

application binaries.

boundaries is allowed.

[boundaries](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR59-CPP.+Do+not+throw+an+exception+across+execution+boundaries)

<span id="page-210-0"></span>**6.15.2 Constructors and destructors**

**Rule A15-2-1 (required, implementation, automated)**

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

<sup>6</sup> public:

<sup>9</sup> // ...

<sup>13</sup> // ...

211 of 371

<sup>5</sup> {

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

<sup>7</sup> A() noexcept : x(0)

<sup>11</sup> explicit A(std::int32\_t n) : x(n)

<sup>14</sup> throw std::runtime\_error("Unexpected error");

A(std::int32\_t i, std::int32\_t j) noexcept : x(i + j)

 static A a1; // Compliant - default constructor of type A is noexcept static A a2(5); // Non-compliant - constructor of type A throws, and the

static A a3(5, 10); // Compliant - constructor of type A is noexcept, it

• SEI CERT C++ [\[9\]](#page-276-5): [ERR51-CPP. Handle all exceptions.](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR58-CPP.+Handle+all+exceptions+thrown+before+main%28%29+begins+executing)

**Rule A15-2-2 (required, implementation, partially automated)**

Leaving the constructor with invalid object state leads to undefined behavior.

**If a constructor is not noexcept and the constructor cannot finish object initialization, then it shall deallocate the object's resources and it shall throw**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// handles exceptions internally

// exception will not be caught by the handler in main function

throw std::runtime\_error("Error");

catch (std::exception& e)

}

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

<span id="page-211-0"></span>return 0;

**See also**

**Rationale**

**Example**

212 of 371

**an exception.**

 : a1(new A), a2(new A) // Non-compliant - if a2 memory allocation // fails, a1 will never be deallocated

 noexcept : a1(pA1), a2(pA2) // Compliant - memory allocated outside of C1 // constructor, and no exceptions can be thrown

a2 = new A; // If memory allocation for a2 fails, catch-block will

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

throw; // Non-compliant - whenever a2 allocation throws an

// exception, a1 will never be deallocated

C2() noexcept(false) : a1(nullptr), a2(nullptr)

//% \$Id: A15-2-2.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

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

213 of 371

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

214 of 371

 a1 = new A; a2 = new A;

 delete a1; a1 = nullptr; delete a2; a2 = nullptr; file.close();

std::ofstream file;

C4() : x(0), y(0)

// correct values

checkPreconditions(x,

if (x < 0 || x > 1000)

C4(std::int32\_t first, std::int32\_t second)

static void checkPreconditions(std::int32\_t x,

noexcept(false) : x(first), y(second)

if (!file.good())

catch (std::exception& e)

{

• C++ Core Guidelines [\[10\]](#page-276-6): [C.42: If a constructor cannot construct a valid object,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-throw)

**Exceptions shall be raised only after start-up and before termination.**

**Unchecked exceptions should be handled only in main or thread's main**

Unchecked exceptions (e.g. bad\_alloc, out\_of\_range, length\_error, invalid\_argument) either are a consequence of faulty logic within the program or are unpreventable and the program can not recover from them with meaningful action. In this case, propagate the exception up the call tree to the main (or thread's main) function where one common

This rule does not apply to C++ Standard Library, as it can provide different error

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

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

<span id="page-214-0"></span>**6.15.3 Handling an exception**

See MISRA C++ 2008 [\[6\]](#page-276-2)

handler will be executed.

**functions.**

**Rationale**

**Exception**

**Example**

215 of 371

<sup>105</sup> "Preconditions of class C4 were not met");

<sup>111</sup> "Preconditions of class C4 were not met");

**Rule M15-3-1 (required, implementation, automated)**

**Rule A15-3-1 (advisory, implementation, automated)**

handling mechanisms that depend on user input or usage.

<sup>1</sup> //% \$Id: A15-3-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>116</sup> std::int32\_t x; // Acceptable range: <0; 1000> <sup>117</sup> std::int32\_t y; // Acceptable range: <0; 1000>

class OutOfMemory : public std::logic\_error // Unchecked exception

 catch (OutOfMemory& e) // Non-compliant - program is not able to handle an // OutOfMemory error in a meaningful way, the error

throw; // Non-compliant - it is inefficient to catch and re-throw an

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

f1(); // Compliant - OutOfMemory error can not be handled in f4()

 #include <cstdint> #include <stdexcept>

void f1() noexcept(false)

// Handle an exception

void f3() noexcept(false)

catch (OutOfMemory& e)

void f4() noexcept(false)

int main(int, char\*\*)

// Nothing to do, just re-throw

// error that can not be handled in f3()

using std::logic\_error::logic\_error;

throw OutOfMemory("Not enough memory");

// will still exist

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

 try {

f4();

216 of 371

{

}

{

 // ... try {

 // ... f1();

{

f1();

public:

// ...

void f2() noexcept

 catch (OutOfMemory& e) // Compliant - OutOfMemory caught in main() function // so the program can clean-up and exit correctly

**If a function throws a checked exception, it shall be handled when**

Provide checked exception handlers only for functions that actually are able to take recovery actions. Implementing meaningless exception handlers that only re-throw

**meaningful actions can be taken, otherwise it shall be propagated.**

caught exception results in a code that is inefficient and difficult to maintain.

// Report the error and exit from the program correctly

**Rule A15-3-2 (required, implementation, non-automated)**

//% \$Id: A15-3-2.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

/// @throw CommunicationError Exceptional communication errors

std::cerr << "Communication error occured" << std::endl;

throw; // Non-compliant - exception is not handled, just re-thrown

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 extern void send(std::uint8\_t\* buffer) noexcept(false); void sendData1(std::uint8\_t\* data) noexcept(false)

class CommunicationError : public std::exception

}

{

}

<span id="page-216-0"></span>return 0;

**See also**

**Rationale**

**Example**

{

};

{

 try {

}

{

 } }

217 of 371

 #include <cstdint> #include <iostream> #include <stdexcept>

// Implementation

send(data);

catch (CommunicationError& e)

 extern void busRestart() noexcept; extern void bufferClean() noexcept;

void sendData2(std::uint8\_t\* data) noexcept(false)

• none

}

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

<span id="page-217-0"></span> } }

**See also**

218 of 371

• none

{

{

send(data);

bufferClean();

void f1() noexcept

catch (CommunicationError& e)

std::uint8\_t\* buffer = nullptr;

catch (CommunicationError& e)

catch (CommunicationError& e)

void sendData3(std::uint8\_t\* data) noexcept

// Compliant - exception is fully handled

sendData2(buffer);

busRestart();

send(data);

 bufferClean(); busRestart();

// fully handled

std::cerr << "Communication error occured" << std::endl;

std::cerr << "Communication error occured" << std::endl;

std::cerr << "Communication error occured" << std::endl;

// Compliant - including SendData2() exception handler, exception is now

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

throw; // Compliant - exception is partially handled and re-thrown

**There shall be at least one exception handler to catch all otherwise**

If a program throws an unhandled exception in main function, as well as in init thread function, the program terminates in an implementation-defined manner. In particular, it is implementation-defined whether the call stack is unwound, before termination, so the destructors of any automatic objects may or may not be executed. By enforcing the provision of a "last-ditch catch-all", the developer can ensure that the program

Note that the objective of the previous rule is that a program should catch all exceptions that it is expected to throw. This rule's objective is to ensure that exceptions that were

**Rule A15-3-3 (required, implementation, automated)**

//% \$Id: A15-3-3.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

char\*\*) // Non-compliant - unexpected exceptions are not caught

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**unhandled exceptions.**

terminates in a consistent manner.

int mainGood(int, char\*\*) // Compliant

catch (std::runtime\_error& e)

// Handle runtime errors

catch (std::logic\_error& e)

// Handle logic errors

catch (std::exception& e)

// Handle all expected exceptions

// Handle all unexpected exceptions

not expected are also caught.

**Rationale**

**Example**

{

 try {

}

{

}

{

}

{

}

{

}

}

{

 try {

219 of 371

catch (...)

return 0;

int mainBad(int,

#include <stdexcept>

// program code

// program code

catch (std::runtime\_error& e)

// Handle runtime errors

catch (std::logic\_error& e)

// Handle logic errors

catch (std::exception& e)

// Handle all expected exceptions

void threadMainGood() // Compliant

// Handle all expected exception

// Handle all unexpected exception

// Handle all expected exceptions

catch all otherwise unhandled exceptions.

• SEI CERT C++ [\[9\]](#page-276-5): [ERR51-CPP. Handle all exceptions](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR51-CPP.+Handle+all+exceptions)

void threadMainBad() // Non-compliant - unexpected exceptions are not caught

// Uncaught unexpected exception will cause an immediate program termination

• MISRA C++ 2008 [\[6\]](#page-276-2): 15-3-2 There should be at least one exception handler to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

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

**See also**

220 of 371

}

{

catch (...)

**Catch-all (ellipsis and std::exception) handlers shall be used only in (a) main, (b) task main functions, (c) in functions that are supposed to isolate independent components and (d) when calling third-party code that uses**

Catching an exception through catch-all handlers does not provide any detailed information about caught exception. This does not allow to take meaningful actions to recover from an exception other than to re-throw it. This is inefficient and results in

extern std::int32\_t fn(); // Prototype of external third-party library function

• Effective Java 2nd Edition [\[14\]](#page-276-15): [Item 65: Don't ignore exceptions](http://jtechies.blogspot.com/2012/07/item-65-dont-ignore-exceptions.html)

**Rule A15-3-4 (required, implementation, non-automated)**

**exceptions not according to AUTOSAR C++14 guidelines.**

//% \$Id: A15-3-4.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

// Handle all unexpected exceptions from fn() function

fn(); // Non-compliant - can not be sure whether fn() throws or not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rationale**

**Example**

{

 try {

}

{

 } }

{

}

{

}

{

{

// ...

// ...

 #include <stdexcept> #include <thread>

void f1() noexcept(false)

std::int32\_t ret = fn();

catch (...) // Compliant

void f2() noexcept(false)

throw std::underflow\_error("Error");

std::int32\_t ret =

else if (ret < 20)

else if (ret < 30)

if (ret < 10)

// ...

221 of 371

code that is difficult to maintain.

 catch (std::exception& e) // Non-compliant - caught exception is too // general, no information which error occured

catch (...) // Non-compliant - no information about the exception

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

throw std::overflow\_error("Error");

throw std::range\_error("Error");

void f3() noexcept(false)

// Nothing to do

void f4() noexcept(false)

// Nothing to do

class ExecutionManager

 ExecutionManager() = default; void execute() noexcept(false)

catch (std::exception& e) // Compliant

// Handle all expected exceptions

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

{

public:

 try {

}

{

}

222 of 371

f3();

// ...

{

{

f2();

throw;

f3();

throw;

{

 else {

catch (...) // Compliant

void threadMain() noexcept

catch (...) // Compliant

int main(int, char\*\*)

// Handle all unexpected exceptions

catch (std::exception& e) // Compliant

// Handle all unexpected exceptions

ExecutionManager execManager;

std::thread t(&threadMain);

catch (std::exception& e) // Compliant

// Handle all unexpected exceptions

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// Handle all expected exceptions

execManager.execute();

catch (...) // Compliant

// Handle all expected exceptions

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

{

}

return 0;

**See also**

223 of 371

• none

<span id="page-222-0"></span>}

// ...

// ...

 // ... f4();

{

f3();

// ...

{

**Handlers of a function-try-block implementation of a class constructor or destructor shall not reference non-static members from this class or its**

**Each exception explicitly thrown in the code shall have a handler of a**

**A class type exception shall be caught by reference or const reference.**

<sup>23</sup> catch (const std::logic\_error& e) // Compliant - caught by const reference

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

If a class type exception object is caught by value, slicing occurs. That is, if the exception object is of a derived class and is caught as the base, only the base class's functions (including virtual functions) can be called. Also, any additional member data in the derived class cannot be accessed. If the exception is caught by reference or

**Rule M15-3-3 (required, implementation, automated)**

**Rule M15-3-4 (required, implementation, automated)**

**Rule A15-3-5 (required, implementation, automated)**

<sup>1</sup> //% \$Id: A15-3-5.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

**compatible type in all call paths that could lead to that point.**

**bases.**

**Rationale**

**Example**

<sup>6</sup> public:

<sup>9</sup> {

<sup>11</sup> } <sup>12</sup> };

<sup>14</sup> {

<sup>13</sup> void fn()

<sup>17</sup> // ...

<sup>19</sup> // ...

224 of 371

<sup>15</sup> try <sup>16</sup> {

<sup>21</sup> }

22

<sup>5</sup> {

<sup>2</sup> #include <iostream> <sup>3</sup> #include <stdexcept>

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

const reference, slicing does not occur.

<sup>4</sup> class Exception : public std::runtime\_error

<sup>7</sup> using std::runtime\_error::runtime\_error;

<sup>10</sup> return "Exception error message";

<sup>18</sup> throw std::runtime\_error("Error");

<sup>20</sup> throw Exception("Error");

<sup>8</sup> const char\* what() const noexcept(true) override

<sup>27</sup> catch (std::runtime\_error& e) // Compliant - caught by reference

<sup>32</sup> throw e; // The exception re-thrown is of its original type

<sup>29</sup> std::cout << e.what() << "\n"; // "Error" or "Exception error message"

<sup>37</sup> e) // Non-compliant - derived types will be caught as the base type

<sup>41</sup> << "\n"; // Will always call what() method from std::runtime\_error <sup>42</sup> throw e; // The exception re-thrown is of the std::runtime\_error type,

• SEI CERT C++ [\[9\]](#page-276-5): [ERR61-CPP. Catch exceptions by lvalue reference](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR61-CPP.+Catch+exceptions+by+lvalue+reference)

• MISRA C++ 2008 [\[6\]](#page-276-2): 15-3-5 A class type exception shall always be caught by

• C++ Core Guidelines [\[10\]](#page-276-6): [E.15: Catch exceptions from a hierarchy by reference](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-ref)

**Where multiple handlers are provided in a single try-catch statement or function-try-block for a derived class and some or all of its bases, the**

**Where multiple handlers are provided in a single try-catch statement or**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**function-try-block, any ellipsis (catch-all) handler shall occur last.**

<sup>24</sup> {

<sup>26</sup> }

<sup>28</sup> {

<sup>33</sup> }

<sup>38</sup> {

<span id="page-224-1"></span><sup>44</sup> } <sup>45</sup> }

**See also**

<sup>35</sup> catch (

<sup>39</sup> std::cout

34

<sup>25</sup> // Handle exception

<sup>36</sup> std::runtime\_error

<sup>40</sup> << e.what()

reference.

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

225 of 371

<span id="page-224-0"></span>**6.15.4 Exception specifications**

<sup>30</sup> // will be printed, depending upon the

<sup>43</sup> // not the original exception type

**Rule M15-3-6 (required, implementation, automated)**

**handlers shall be ordered most-derived to base class.**

**Rule M15-3-7 (required, implementation, automated)**

<sup>31</sup> // actual type of thrown object

This feature was deprecated in the 2011 C++ Language Standard (See: [Deprecating](http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2010/n3051.html)

1. Run-time checking: Exception specifications are checked at runtime, so the program does not guarantee that all exceptions will be handled. The run-time

2. Run-time overhead: Run-time checking requires the compiler to produce

3. Unusable in generic code: It is not possible to know what types of exceptions may be thrown from templates arguments operations, so a precise exception

In place of dynamic exception-specification, use noexcept specification that allows to

**Rule A15-4-1 (required, implementation, automated) Dynamic exception-specification shall not be used.**

Main issues with dynamic exception specifications are:

failure mode does not lend itself to recovery.

additional code that hampers optimizations.

declare whether a function throws or does not throw exceptions.

<sup>1</sup> //% \$Id: A15-4-1.cpp 270728 2017-03-16 10:38:20Z piotr.tanski \$

<sup>8</sup> void f4() throw(std::runtime\_error); // Non-compliant - dynamic

<sup>3</sup> void f1() noexcept; // Compliant - note that noexcept is the same as

<sup>5</sup> void f2() throw(); // Non-compliant - dynamic exception-specification is

<sup>11</sup> ...); // Non-compliant - dynamic exception-specification is deprecated

• open-std.org [\[17\]](#page-276-11): [open std Deprecating Exception Specifications](http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2010/n3051.html)

• C++ Core Guidelines [\[10\]](#page-276-6): [E.12: Use noexcept when exiting a function because](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

specification cannot be written.

<sup>4</sup> // noexcept(true)

<sup>9</sup> // exception-specification is deprecated

<sup>7</sup> void f3() noexcept(false); // Compliant

<sup>13</sup> void f6() noexcept(noexcept(T())); // Compliant

[of a throw is impossible or unacceptable](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept)

• mill22: [A Pragmatic Look at Exception Specifications](http://www.gotw.ca/publications/mill22.htm)

<sup>6</sup> // deprecated

**Rationale**

**Example**

<sup>2</sup> #include <stdexcept>

<sup>10</sup> void f5() throw(

**See also**

226 of 371

<span id="page-225-0"></span><sup>12</sup> template <class T>

[Exception Specifications\)](http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2010/n3051.html).

**If a function is declared to be noexcept, noexcept(true) or noexcept(<true**

If a function declared to be noexcept, noexcept(true) or noexcept(true condition) throws an exception, then std::terminate() is called immediately. It is implementation-defined

To ensure that the rule is not violated, if function's noexcept specification can not be

 throw std::runtime\_error("Error"); // Non-compliant - f1 declared to be // noexcept, but exits with exception. // This leads to std::terminate() call

false) // Compliant - no information whether library\_func() throws or not

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A15-4-2 (required, implementation, automated)**

**condition>), then it shall not exit with an exception.**

determined, then always declare it to be noexcept(false).

whether the call stack is unwound before std::terminate() is called.

//% \$Id: A15-4-2.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

"Error"); // Compliant - exception will not leave f2

throw std::runtime\_error("Error"); // Compliant

**Rationale**

**Example**

// library.h

// ...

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

}

// ...

#include <stdexcept>

 void libraryFunc(); // project.cpp void f1() noexcept

void f2() noexcept(true)

throw std::runtime\_error(

catch (std::runtime\_error& e)

// Handle runtime error

void f3() noexcept(false)

void f4() noexcept(

libraryFunc();

**See also**

227 of 371

• MISRA C++ 2008 [\[6\]](#page-276-2): 15-5-3 The terminate() function shall not be called implicitly.

• HIC++ v4.0 [\[8\]](#page-276-4): [15.3.2 Ensure that a program does not result in a call to](http://www.codingstandard.com/rule/15-3-2-ensure-that-a-program-does-not-result-in-a-call-to-stdterminate/)

• SEI CERT C++ [\[9\]](#page-276-5): [ERR50-CPP. Do not abruptly terminate the program](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR50-CPP.+Do+not+abruptly+terminate+the+program)

**Function's noexcept specification shall be either identical or more restrictive**

If any declaration of a function has a noexcept specification, other declarations of the same function have to specify either the same or more restrictive noexcept-

specification. The same restriction apply to all overriders of a member function.

// void fn() noexcept(false) // Non-compliant - different exception specifier

// void A::f() noexcept(false) // Non-compliant - different exception specifier

// void A::g() noexcept // Non-compliant - different exception specifier than

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A15-4-3 (required, implementation, automated)**

//% \$Id: A15-4-3.cpp 270728 2017-03-16 10:38:20Z piotr.tanski \$

**across all translation units and all overriders.**

[std::terminate](http://www.codingstandard.com/rule/15-3-2-ensure-that-a-program-does-not-result-in-a-call-to-stdterminate/)

**Rationale**

**Example**

// f1.hpp

// f1.cpp

// f2.cpp

public:

{

}

// {

 // } class A

{

};

{

}

{

void fn() noexcept;

// #include <f1.hpp>

// Implementation

// #include <f1.hpp>

void f() noexcept;

// than in declaration

// Implementation

// in declaration

228 of 371

void g() noexcept(false);

virtual void v1() noexcept = 0;

void A::f() noexcept // Compliant

virtual void v2() noexcept(false) = 0;

void A::g() noexcept(false) // Compliant

// Implementation

void fn() noexcept // Compliant

<sup>40</sup> // void v1() noexcept(false) override // Non-compliant - looser exception

**A declaration of non-throwing function shall contain noexcept specification.**

Noexcept specification is a method for a programmer to inform the compiler whether or not a function should throw exceptions. The compiler can use this information to enable certain optimizations on non-throwing functions as well as enable the noexcept operator, which can check at compile time if a particular expression is declared to throw

Noexcept specification is also a method to inform other programmers that a function

A non-throwing function needs to declare noexcept specifier. A function that may or may not throw exceptions depending on a template argument, needs to explicitly

Note that it is assumed that a function which does not contain explicit noexcept specification throws exceptions, similarly to functions that declare noexcept(false)

<sup>4</sup> void f1(); // Compliant - f1, without noexcept specification, declares to throw

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>34</sup> // Implementation

<sup>42</sup> // non-compilable

<sup>44</sup> // Implementation

<sup>48</sup> // Implementation

<sup>39</sup> void v1() noexcept override // Compliant

<sup>46</sup> void v2() noexcept override // Compliant

**Rule A15-4-4 (required, implementation, automated)**

specify its behavior using noexcept(<condition>) specifier.

<sup>1</sup> //% \$Id: A15-4-4.cpp 271715 2017-03-23 10:13:51Z piotr.tanski \$

<sup>41</sup> // specifier in derived method,

<sup>36</sup> class B : public A

<sup>35</sup> }

<sup>37</sup> {

<sup>38</sup> public:

<sup>43</sup> {

<sup>45</sup> }

<sup>47</sup> {

<span id="page-228-0"></span><sup>49</sup> } <sup>50</sup> };

**See also**

**Rationale**

any exceptions.

specifier.

**Example**

229 of 371

<sup>2</sup> #include <iostream> <sup>3</sup> #include <stdexcept>

does not throw any exceptions.

<sup>5</sup> // exceptions implicitly

• none

 void f2() noexcept; // Compliant - f2 does not throw exceptions void f3() noexcept(true); // Compliant - f3 does not throw exceptions void f4() noexcept(false); // Compliant - f4 declares to throw exceptions void f5() noexcept // Compliant - f5 does not throw exceptions

f1(); // Exception handling needed, f1 has no noexcept specification

f2(); // Exception handling not needed, f2 is noexcept

f3(); // Exception handling not needed, f3 is noexcept(true)

f4(); // Exception handling needed, f4 is noexcept(false)

 void f6() noexcept(noexcept(T())); // Compliant - function f6() may be // noexcept(true) or noexcept(false) // depending on constructor of class T

A() noexcept(noexcept(T())) // Compliant - constructor of class A may be

true) // Compliant - constructor of class C1 does not throw exceptions

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// noexcept(true) or noexcept(false) depending on

{

 try {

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

230 of 371

 { } // ...

public:

{

catch (std::exception& e)

// Handle exceptions

catch (std::exception& e)

// Handle exceptions

// constructor of class T

template <class T>

template <class T>

<sup>61</sup> C2() // Compliant - constructor of class C2 throws exceptions

<sup>66</sup> void f7() noexcept // Compliant - f7 does not throw exceptions

**Rule A15-4-5 (required, implementation, automated)**

 std::cout << noexcept(A<C1>()) << '\n'; // prints '1' - constructor of // A<C1> class is noexcept(true) // because constructor of C1 class // is declared to be noexcept(true) std::cout << noexcept(A<C2>()) << '\n'; // prints '0' - constructor of // A<C2> class is noexcept(false) // because constructor of C2 class

<sup>75</sup> // has no noexcept specifier

**Checked exceptions that could be thrown from a function shall be specified together with the function declaration using the "@throw ExceptionName description" syntax, and they shall be identical in all function declarations**

In C++ language, all exceptions are unchecked, because the compiler does not force to either handle the exception or specify it. Because dynamic-exception specification is obsolete and error prone, an alternative mechanism of specifying checked exceptions using C++ comments along with function declarations is used. It is a concept that is

When analyzing a given function f, a static code analysis needs to analyze functions invoked by f and analyze if they throw any checked exceptions that are not caught by f

Within generic code, it is not generally possible to know what types of exceptions may be thrown from operations on template arguments, so a precise exception specification

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

cannot be written. Therefore, this rule does not apply for templates.

<sup>1</sup> //% \$Id: A15-4-5.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

<sup>57</sup> };

<sup>59</sup> {

<sup>58</sup> class C2

<sup>60</sup> public:

<sup>62</sup> { <sup>63</sup> } <sup>64</sup> // ...

<sup>65</sup> };

<sup>67</sup> {

<sup>76</sup> }

**See also**

**Rationale**

**Exception**

**Example**

231 of 371

• none

**and for all its overriders.**

based on Java exception handling mechanism.

and not listed by f in the function comment.

 #include <cstdint> #include <stdexcept>

// Implementation

// Implementation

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

std::uint8\_t\* buffer,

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

{

public:

void send1(

// ...

// ...

// ...

// ...

void send2(

// ...

// ...

// ...

232 of 371

// Implementation

class CommunicationError : public std::exception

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

<sup>57</sup> /// @throw MemoryPartitioningError Memory partitioning error prevents message

<sup>61</sup> std::uint8\_t bufferLength) noexcept(false) // Non-compliant - additional <sup>62</sup> // checked exceptions are

• Effective Java 2nd Edition [\[14\]](#page-276-15): [Item 62: Document all exceptions thrown by each](http://jtechies.blogspot.com/2012/07/item-62-document-all-exceptions-thrown.html)

**Unchecked exceptions should not be specified together with a function**

Unchecked exceptions are those which do not have an appropriate application-specific handling by the caller - it is only needed to catch them in main (or in task main functions). Specifying them is a significant overhead, while they do not bring added value and they restrict the evolution of functions. Such exceptions can occur anywhere in a program, and in a typical one they can be very numerous. Having to add such

Specifying unchecked exceptions in function declarations by C++ Standard Library does not violate this rule. Standard library can not know if an exception is meaningful

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

exceptions in every method declaration would reduce a program's clarity.

<sup>1</sup> //% \$Id: A15-4-6.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

<sup>4</sup> class InvalidInitParameters : public std::logic\_error

<sup>7</sup> using std::logic\_error::logic\_error;

<sup>54</sup> /// @throw CommunicationError Communication error

<sup>63</sup> // specified

**Rule A15-4-6 (advisory, implementation, automated)**

<sup>56</sup> /// @throw Timeout On send timeout exception

<sup>55</sup> /// @throw BusError Bus error

<sup>66</sup> throw CommunicationError();

<sup>68</sup> throw Timeout("Timeout reached");

<sup>58</sup> /// from being sent.

<sup>60</sup> std::uint8\_t\* buffer,

<sup>59</sup> void send3(

<sup>65</sup> // ...

<sup>67</sup> // ...

<sup>69</sup> // ...

**See also**

[method](http://jtechies.blogspot.com/2012/07/item-62-document-all-exceptions-thrown.html)

**declaration.**

**Rationale**

**Exception**

for the caller.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <stdexcept>

**Example**

<sup>6</sup> public:

233 of 371

<sup>5</sup> {

<sup>53</sup> };

<sup>64</sup> {

<sup>70</sup> }

<sup>9</sup> /// @throw InvalidInitParameters Error caused by passing invalid initialization

<sup>11</sup> void send1(std::uint8\_t\* buffer, std::uint8\_t bufferLengtd) noexcept(

<sup>17</sup> void send2(std::uint8\_t\* buffer, std::uint8\_t bufferLengtd) noexcept(

<sup>12</sup> false) // Non-compliant - unchecked exception documented

<sup>18</sup> false) // Compliant - unchecked exception not documented

**Rule A15-5-1 (required, implementation, automated)**

will terminate in an implementation-defined manner.

type values could be already modified or partially modified.

use the copy constructor rather than the move constructor.

be specified to explicitly state that it can not throw any exception.

this destructor, for example within a try-catch block.

**A class destructor, "delete" operators, move constructor, move assignment operator and "swap" function shall not exit with an exception. They shall be**

When an exception is thrown, the call stack is unwound up to the point where the exception is to be handled. The destructors for all automatic objects declared between the point where the exception is thrown and where it is to be handled will be invoked. If one of these destructors or "delete" operators exits with an exception, then the program

Move constructor and move assignment operator are intended to be noexcept. If they throw exceptions, strong exception safety can not be guaranteed, because the original

The standard-library containers and algorithms will not work correctly if a swap of two

Note that if move constructor is not noexcept, then the standard library containers will

Note that it is acceptable for a destructor to throw an exception that is handled within

Also, note that a destructor is noexcept by default, but the keyword noexcept needs to

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>15</sup> throw InvalidInitParameters("Invalid parameters");

<sup>21</sup> throw InvalidInitParameters("Invalid parameters");

<sup>8</sup> };

<sup>13</sup> {

<sup>16</sup> }

<sup>19</sup> {

<sup>22</sup> }

<sup>10</sup> /// parameters

<sup>14</sup> // ...

<sup>20</sup> // ...

**See also**

**Rationale**

234 of 371

• none

<span id="page-233-0"></span>**6.15.5 Special functions**

**all specified as "noexcept".**

elements exits with an exception.

//% \$Id: A15-5-1.cpp 270728 2017-03-16 10:38:20Z piotr.tanski \$

noexcept // Compliant - move constructor declared to be noexcept

~C1() noexcept // Compliant - no exceptions thrown from destructor

noexcept // Compliant - move constructor declared to be noexcept

"Error"); // Exception will not leave move constructor

C2& operator=(C2&& rhs) noexcept // Compliant - move assignment operator

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// declared to be noexcept

// declared to be noexcept

// with an exception

C1& operator=(C1&& rhs) noexcept // Compliant - move assignment operator

void swap(C1& lhs, C1& rhs) noexcept // Compliant - swap function does not exit

**Example**

class C1

public:

 { }

{

}

 { } };

{

}

{

class C2

public:

 try {

}

{

 } }

 try {

235 of 371

// ...

{

{

{

#include <stdexcept>

 C1() = default; C1(C1&& rhs)

return \*this;

// Implementation

 C2() = default; C2(C2&& rhs)

// ...

throw std::runtime\_error(

catch (std::exception& e)

// Handle runtime error

throw std::runtime\_error(

"Error"); // Exception will not leave assignment operator

~C2() // Non-compliant - the destructor does not contain the noexcept

"Error"); // Exception will not leave the destructor

false) // Non-compliant - swap function declared to be noexcept(false)

// exception

C3(C3&& rhs) // Non-compliant - move constructor throws

~C3() // Non-compliant - destructor exits with an exception

 throw std::runtime\_error("Swap function failed"); // Non-compliant - swap // function exits with an

C3& operator=(C3&& rhs) // Non-compliant - move assignment operator throws

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

}

{

}

}

{

 try {

}

{

 } } };

// ...

// Implementation

C3() = default;

// ...

// ...

return \*this;

return \*this;

// specification

catch (std::exception& e)

// Handle runtime error

throw std::runtime\_error(

catch (std::exception& e)

// Handle runtime error

void swap(C2& lhs, C2& rhs) noexcept(

throw std::runtime\_error("Error");

throw std::runtime\_error("Error");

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

236 of 371

<sup>107</sup> throw std::runtime\_error("Error"); // Non-compliant - operator delete

• MISRA C++ 2008 [\[6\]](#page-276-2): 15-5-1 A class destructor shall not exit with an exception.

• C++ Core Guidelines [\[10\]](#page-276-6): [E.16: Destructors, deallocation, and swap must never](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

**Program shall not be abruptly terminated. In particular, an implicit or explicit invocation of std::abort(), std::quick\_exit(), std::\_Exit(), std::terminate() shall**

Functions that are used to terminate the program in an immediate fashion, i.e. std::abort(), std::quick\_exit(), std::\_Exit(), do so without calling exit handlers or calling destructors of automatic, thread or static storage duration objects. It is implementationdefined whether opened streams are flushed and closed, and temporary files are

The std::terminate() function calls std::abort() implicitly in its terminate handler, and it

Calling an std::exit() function from main() or from task main functions is acceptable,

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[8\]](#page-276-4): [15.2.1 Do not throw an exception from a destructor](http://www.codingstandard.com/rule/15-2-1-do-not-throw-an-exception-from-a-destructor/)

**Rule A15-5-2 (required, implementation, partially automated)**

is implementation-defined whether or not stack unwinding will occur.

<sup>1</sup> //% \$Id: A15-5-2.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

because it properly deallocates resources and calls std::atexit() handlers.

<sup>108</sup> // exits with an exception

<sup>102</sup> throw std::runtime\_error("Error");

<sup>104</sup> static void operator delete(void\* ptr, std::size\_t sz)

<sup>113</sup> C3 c1; // program terminates when c1 is destroyed

<span id="page-236-0"></span><sup>116</sup> delete c2; // program terminates when c2 is deleted

[fail,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail) [C.85: Make swap noexcept](https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerc-swap-noexceptac85-make-swap-noexcept)

<sup>103</sup> }

<sup>105</sup> {

<sup>109</sup> } <sup>110</sup> };

<sup>112</sup> {

<sup>117</sup> }

<sup>111</sup> void fn()

<sup>115</sup> // ...

**See also**

<sup>106</sup> // ...

<sup>114</sup> C3\* c2 = new C3;

**not be done.**

**Rationale**

removed.

**Exception**

**Example**

237 of 371

<sup>2</sup> #include <cstdlib> <sup>3</sup> #include <exception>

<sup>4</sup> void f1() noexcept(false);

f1(); // A call to throwing f1() may result in an implicit call to

f1(); // Handles all exceptions from f1() and does not re-throw

std::exit(0); // Call std::exit() function which safely cleans up resources

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void f2() // Non-compliant

void f3() // Compliant

// std::terminate()

// Handle an exception

void f5() // Compliant by exception

f4("f1() function failed");

if (std::atexit(&f2) != 0)

if (std::atexit(&f3) != 0)

// Handle an error

// Handle an error

void f4(const char\* log)

// Report a log error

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

 } }

{

}

{

}

 // ... return 0;

**See also**

238 of 371

{

<span id="page-237-0"></span>}

f1();

catch (...)

int main(int, char\*\*)

catch (...)

• MISRA C++ 2008 [\[6\]](#page-276-2): 15-5-3 (Required) The terminate() function shall not be

• HIC++ v4.0 [\[8\]](#page-276-4): [15.3.2 Ensure that a program does not result in a call to](http://www.codingstandard.com/rule/15-3-2-ensure-that-a-program-does-not-result-in-a-call-to-stdterminate/)

• SEI CERT C++ [\[9\]](#page-276-5): [ERR50-CPP. Do not abruptly terminate the program](https://www.securecoding.cert.org/confluence/display/cplusplus/ERR50-CPP.+Do+not+abruptly+terminate+the+program)

It is implementation-defined whether the call stack is unwound before std::terminate() is called. There is no guarantee that the destructors of automatic thread or static storage

These are following ways to call std::terminate() function implicitly, according to

1. an exception is thrown and not caught (it is implementation-defined whether any

2. an exception is thrown during exception handling (e.g. from a destructor of some local object, or from a function that had to be called during exception handling)

3. the constructor or the destructor of a static or thread-local object throws an

5. a noexcept specification is violated (it is implementation-defined whether any

6. a dynamic exception specification is violated and the default handler for

7. a non-default handler for std::unexpected throws an exception that violates the previously violated dynamic exception specification, if the specification does not

8. std::nested\_exception::rethrow\_nested is called for an object that isn't holding a

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

9. an exception is thrown from the initial function of std::thread

<sup>1</sup> //% \$Id: A15-5-3.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

10. a joinable std::thread is destroyed or assigned to

4. a function registered with std::atexit or std::at\_quick\_exit throws an exception

**Rule A15-5-3 (required, implementation, automated)**

**The std::terminate() function shall not be called implicitly.**

called implicitly.

[std::terminate](http://www.codingstandard.com/rule/15-3-2-ensure-that-a-program-does-not-result-in-a-call-to-stdterminate/)

duration objects will be called.

exception

[\(std::terminate\(\) in CppReference](http://en.cppreference.com/w/cpp/error/terminate) [\[15\]](#page-276-9)):

stack unwinding is done in this case)

stack unwinding is done in this case)

std::unexpected is executed

include std::bad\_exception

captured exception

**Example**

239 of 371

<sup>2</sup> #include <stdexcept> <sup>3</sup> #include <thread> <sup>4</sup> extern bool f1();

**Rationale**

 throw std::runtime\_error("Error2"); // Non-compliant - std::terminate() // called on throwing an exception // from noexcept(true) destructor

A a; // Throws an exception from a's constructor and does not handle it in

std::thread t(&threadFunc); // Non-compliant - std::terminate() called

f2(); // Non-compliant - std::terminate() called if there is no

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

// on throwing an exception from

// thread\_func()

// active exception to be re-thrown by f2

throw std::logic\_error("Error4");

class A

{

 } ~A() {

 } }; class B

{

 } };

{

}

{

}

{

void f2()

throw;

void f3()

{

}

 else {

240 of 371

 try {

void threadFunc()

if (f1())

// thread\_func()

public:

// ...

{

public:

// ...

// ...

A() noexcept(false)

~B() noexcept(false)

throw std::runtime\_error("Error1");

throw std::runtime\_error("Error3");

{

<sup>60</sup> B b; // Non-compliant - std::terminate() called on throwing an <sup>61</sup> // exception from b's destructor during exception handling

<sup>68</sup> // during program's start-up phase

<sup>67</sup> static A a; // Non-compliant - std::terminate() called on throwing an exception

• MISRA C++ 2008 [\[6\]](#page-276-2): 15-5-3 (Required) The terminate() function shall not be

**The pre-processor shall only be used for unconditional and conditional file inclusion and include guards, and using the following directives: (1) #ifndef, (2) #ifdef, (3) #if, (4) #if defined, (5) #elif, (6) #else, (7) #define, (8) #endif, (9)**

C++ provides safer, more readable and easier to maintain ways of achieving what is often done using the pre-processor. The pre-processor does not obey the linkage, lookup and function call semantics. Instead, constant objects, constexprs, inline

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>71</sup> f3(); // Non-compliant - std::terminate() called if std::logic\_error is

<sup>56</sup> } <sup>57</sup> }

<sup>59</sup> {

<sup>65</sup> } <sup>66</sup> }

<sup>70</sup> {

<sup>74</sup> }

62

<sup>58</sup> catch (...)

<sup>63</sup> // ... <sup>64</sup> f2();

<sup>69</sup> int main(int, char\*\*)

<sup>72</sup> // thrown

<span id="page-240-1"></span>**6.16.0 General**

**#include.**

**Rationale**

**Example**

241 of 371

3

called implicitly.

<span id="page-240-0"></span>**6.16 Preprocessing directives**

functions and templates are to be used.

**Rule A16-0-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A16-0-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$ <sup>2</sup> #pragma once // Non-compliant - implementation-defined feature

<sup>4</sup> #ifndef HEADER\_FILE\_NAME // Compliant - include guard <sup>5</sup> #define HEADER\_FILE\_NAME // Compliant - include guard

<sup>73</sup> return 0;

**See also**

#include <cstdint> // Compliant - unconditional file inclusion

#include <windows.h> // Compliant - conditional file inclusion

#if defined VERSION && VERSION > 2011L // Compliant

 #define MAX\_ARRAY\_SIZE 1024U // Non-compliant #ifndef MAX\_ARRAY\_SIZE // Non-compliant

#elif VERSION > 1998L // Compliant

#endif // Compliant

 #endif // Non-compliant #undef MAX\_ARRAY\_SIZE // Non-compliant

std::int16\_t y) noexcept; // Non-compliant - not a file inclusion

#include <array> // Compliant - conditional file inclusion

#include <vector> // Compliant - conditional file inclusion

#error "MAX\_ARRAY\_SIZE has not been defined" // Non-compliant

#define MIN(a, b) (((a) < (b)) ? (a) : (b)) // Non-compliant

 #define STARTIF if( // Non-compliant - language redefinition #define HEADER "filename.h" // Non-compliant - string literal

#ifdef \_\_linux\_\_ // Non-compliant - ifdef not used for file inclusion

#elif WIN32 // Non-compliant - elif not used for file inclusion

#else // Non-compliant - else not used for file inclusion

#elif \_\_APPLE\_\_ // Non-compliant - elif not used for file inclusion

#endif // Non-compliant - endif not used for file inclusion or include guards

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 #define PLUS2(X) ((X) + 2) // Non-compliant - function should be used instead #define PI 3.14159F // Non-compliant - constexpr should be used instead #define std ::int32\_t long // Non-compliant - 'using' should be used instead

{

// ...

// ...

// ...

// ...

242 of 371

void fn2() noexcept

#ifdef WIN32

 #ifdef WIN32 std::int32\_t fn1( std::int16\_t x,

#endif

#endif

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 16-2-1 The pre-processor shall only be used for file

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 16-2-2 C++ macros shall only be used for: include

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 26 Only the following pre-processor directives

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 27 #ifndef, #define and #endif will be used to prevent multiple inclusions of the same header file. Other techniques to prevent

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 28 The #ifndef and #endif pre-processor directives will only be used as defined in AV Rule 27 to prevent multiple inclusions

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 29 The #define pre-processor directive shall not be used to create inline macros. Inline functions shall be used instead.

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 30 The #define pre-processor directive shall not be used to define constant values. Instead, the const qualifier shall be applied to

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 31 The #define pre-processor directive will only be used as part of the technique to prevent multiple inclusions of the same

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 32 The #include pre-processor directive will

• HIC++ v4.0 [\[8\]](#page-276-4): [16.1.1 Use the preprocessor only for implementing include](http://www.codingstandard.com/rule/16-1-1-use-the-preprocessor-only-for-implementing-include-guards-and-including-header-files-with-include-guards/)

**#include directives in a file shall only be preceded by other pre-processor**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Macros shall only be #define'd or #undef'd in the global namespace.**

<sup>57</sup> } 58

**See also**

<span id="page-242-0"></span><sup>59</sup> #endif // Compliant - include guard

of the same header file.

header file.

**directives or comments.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

243 of 371

inclusion and include guards.

guards, type qualifiers, or storage class specifiers.

shall be used: 1. #ifndef 2. #define 3. #endif 4. #include.

the multiple inclusions of header files will not be used.

variable declarations to specify constant values.

[guards, and including header files with include guards.](http://www.codingstandard.com/rule/16-1-1-use-the-preprocessor-only-for-implementing-include-guards-and-including-header-files-with-include-guards/)

**Rule M16-0-1 (required, implementation, automated)**

**Rule M16-0-2 (required, implementation, automated)**

only be used to include header (\*.h) files.

**Arguments to a function-like macro shall not contain tokens that look like**

Note: Function-like macros are anyway not allowed, see [A16-0-1.](#page-240-1) This rule is kept in

**In the definition of a function-like macro, each instance of a parameter shall be enclosed in parentheses, unless it is used as the operand of # or ##.**

Note: Function-like macros are anyway not allowed, see [A16-0-1.](#page-240-1) This rule is kept in

**Undefined macro identifiers shall not be used in #if or #elif pre-processor**

Note: "#if" and "#elif" are anyway only allowed for conditional file inclusion, see [A16-0-](#page-240-1)

**If the # token appears as the first token on a line, then it shall be immediately**

**The defined pre-processor operator shall only be used in one of the two**

Note: "#if defined" is anyway only allowed for conditional file inclusion, see [A16-0-1.](#page-240-1)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule M16-0-5 (required, implementation, automated)**

**Rule M16-0-6 (required, implementation, automated)**

**Rule M16-0-7 (required, implementation, automated)**

[1.](#page-240-1) This rule is kept in case [A16-0-1](#page-240-1) is disabled in a project.

**Rule M16-0-8 (required, implementation, automated)**

**Rule M16-1-1 (required, implementation, automated)**

This rule is kept in case [A16-0-1](#page-240-1) is disabled in a project.

**followed by a pre-processing token.**

**directives, except as operands to the defined operator.**

**pre-processing directives.**

case [A16-0-1](#page-240-1) is disabled in a project.

case [A16-0-1](#page-240-1) is disabled in a project.

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**standard forms.**

244 of 371

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-243-0"></span>**6.16.1 Conditional inclusion**

**All #else, #elif and #endif pre-processor directives shall reside in the same**

Note: "#if", "#elif", "#else" and "#ifded" are anyway only allowed for conditional file

**The ', ", /\*, //, \ characters shall not occur in a header file name or in**

It is undefined behavior if the ', ", /\*, //, \\ characters are used in #include

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 16-2-4 The ', ", /\* or // characters shall not occur in a

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 16-2-5 The \character shall not occur in a header file

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

inclusion, see [A16-0-1.](#page-240-1) This rule is kept in case [A16-0-1](#page-240-1) is disabled in a project.

**Rule M16-1-2 (required, implementation, automated)**

**Rule M16-2-3 (required, implementation, automated)**

**Rule A16-2-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A16-2-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>3</sup> // #include <directory/headerfile.hpp> // Compliant

<sup>5</sup> // #include "directory/headerfile.hpp" // Compliant

<span id="page-244-1"></span><sup>10</sup> // #include <directory\\headerfile.hpp> // Non-compliant

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-244-0"></span>**6.16.2 Source file inclusion**

See MISRA C++ 2008 [\[6\]](#page-276-2)

**#include directive.**

**Rationale**

**Example**

**See also**

245 of 371

name.

2

**Include guards shall be provided.**

directive, between < and > or " " delimiters.

<sup>4</sup> // #include <headerfile.hpp> // Compliant

 // #include "headerfile.hpp" // Compliant // #include <directory/\*.hpp> // Non-compliant // #include <header'file.hpp> // Non-compliant // #include <"headerfile.hpp"> // Non-compliant

header file name.

**file as the #if or #ifdef directive to which they are related.**

Presence of unused include directives considerably slows down compilation phase,

<sup>2</sup> #include <algorithm> // Non-compliant - nothing from algorithm header file is

<sup>3</sup> #include <array> // Non-compliant - nothing from array header file is used

• HIC++ v4.0 [\[8\]](#page-276-4): [16.1.5 Include directly the minimum number of headers required](http://www.codingstandard.com/rule/16-1-5-include-directly-the-minimum-number-of-headers-required-for-compilation/)

All header files that define types used in a file should be included explicitly. Relying on inclusion dependencies of other header files makes the code more difficult to maintain.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A16-2-3 (required, implementation, non-automated) All used include directives shall be explicitly stated.**

<sup>4</sup> #include <cstdint> // Compliant - std::int32\_t, std::uint8\_t are used

**Rule A16-2-2 (required, implementation, automated)**

makes the code base larger and introduces unneeded dependencies.

<sup>1</sup> // \$Id: A16-2-2.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

**There shall be no unused include directives.**

<sup>5</sup> #include <iostream> // Compliant - cout is used

<sup>7</sup> #include <vector> // Compliant - vector is used

<sup>6</sup> #include <stdexcept> // Compliant - out\_of\_range is used

**Rationale**

**Example**

used

<sup>8</sup> void fn1() noexcept

<sup>10</sup> std::int32\_t x = 0;

<sup>12</sup> std::uint8\_t y = 0;

<sup>15</sup> void fn2() noexcept(false)

<sup>21</sup> std::uint8\_t idx = 3;

[for compilation.](http://www.codingstandard.com/rule/16-1-5-include-directly-the-minimum-number-of-headers-required-for-compilation/)

<sup>24</sup> catch (std::out\_of\_range& e)

<sup>19</sup> std::vector<std::int32\_t> v;

<sup>22</sup> std::int32\_t value = v.at(idx);

<sup>26</sup> std::cout << e.what() << '\n';

<sup>9</sup> {

<sup>14</sup> }

<sup>16</sup> {

<sup>11</sup> // ...

<sup>13</sup> // ...

<sup>17</sup> try <sup>18</sup> {

<sup>23</sup> }

<sup>25</sup> {

<span id="page-245-0"></span><sup>27</sup> } <sup>28</sup> }

**See also**

**Rationale**

246 of 371

<sup>20</sup> // ...

Note that in header files some include directives could be easily replaced with forward

// \$Id: A16-2-3.hpp 271696 2017-03-23 09:23:09Z piotr.tanski \$

 // out\_of\_range included // implicitly through <array>

m\_array; // Compliant - <array> included explicitly

**Rule M16-3-1 (required, implementation, automated)**

**There shall be at most one occurrence of the # or ## operators in a single**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::int32\_t m\_x; // Compliant - <cstdint> included explicitly

using std::out\_of\_range::out\_of\_range;

class B; // Compliant - type B can be included using forward declaration

: public std::out\_of\_range // Non-compliant - <stdexcept> which defines

declarations.

 #ifndef HEADER\_HPP #define HEADER\_HPP

 #include <array> #include <cstdint>

 // std::into // the header file

class OutOfRangeException

// Interface of class A

std::array<std::uint32\_t, 10>

<span id="page-246-0"></span>**6.16.3 Macro replacement**

**macro definition.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

**Example**

{

 }; 

{

 }; 

#endif

public:

class A

public:

private:

B\* m\_b;

**See also**

247 of 371

• none

Note: Operators # and ## are anyway not allowed, see [M16-3-2.](#page-246-0) This rule is kept in

Using the pre-processor #error directive may lead to code that is complicated and not clear for developers. The #error directive can not be applied to templates as it will not

Static assertion, similarly to #error directive, provides a compile-time error checking. However, static\_assert behaves correctly in all C++ concepts and makes the code

Note: "#error" is anyway not allowed, see [A16-0-1.](#page-240-1) This rule is kept in case [A16-0-1](#page-240-1) is

case [M16-3-2](#page-246-0) is disabled in a project.

**#error directive shall not be used.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-247-0"></span>**6.16.6 Error directive**

disabled in a project.

<sup>4</sup> constexpr std::int32\_t value = 0;

<sup>6</sup> #error "Incorrect value" // Non-compliant

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <type\_traits>

<sup>8</sup> void f1() noexcept

<sup>13</sup> template <typename T>

<sup>5</sup> #if value > 10

<sup>7</sup> #endif

<sup>11</sup> // ...

<sup>18</sup> // ...

**See also**

248 of 371

• none

<sup>14</sup> void f2(T& a)

<sup>9</sup> {

<sup>12</sup> }

<sup>15</sup> {

<sup>19</sup> }

**Example**

**Rationale**

**Rule M16-3-2 (advisory, implementation, automated)**

**Rule A16-6-1 (required, implementation, automated)**

more readable and does not rely on pre-processor directives.

<sup>1</sup> // \$Id: A16-6-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>10</sup> static\_assert(value <= 10, "Incorrect value"); // Compliant

<sup>17</sup> "f2() function requires copying"); // Compliant

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>16</sup> static\_assert(std::is\_copy\_constructible<T>::value,

**The # and ## operators should not be used.**

be evaluated as a per-instance template deduction.

The #pragma directive is implementation-defined and causes the implementation to

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 16-6-1 All uses of the #pragma directive shall be

**Reserved identifiers, macros and functions in the C++ standard library shall**

It is generally bad practice to #undef a macro that is defined in the standard library. It is also bad practice to #define a macro name that is a C++ reserved identifier, or C++ keyword or the name of any macro, object or function in the standard library. For example, there are some specific reserved words and function names that are known to give rise to undefined behavior if they are redefined or undefined, including defined,

Refer to C++ Language Standard for a list of the identifiers that are reserved. Generally,

Note that this rule applies regardless of which header files, if any, are actually included.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

\_\_LINE\_\_, \_\_FILE\_\_, \_\_DATE\_\_, \_\_TIME\_\_, \_\_STDC\_\_, errno and assert.

all identifiers that begin with the underscore character are reserved.

<span id="page-248-0"></span>**6.16.7 Pragma directive**

**Rationale**

**Example**

5

7

<sup>6</sup> // ...

<sup>8</sup> #endif

**See also**

<sup>4</sup> #define A16\_7\_1\_HPP

documented.

<span id="page-248-2"></span>**6.17.1 General**

**Rationale**

**Example**

249 of 371

**Rule A16-7-1 (required, implementation, automated)**

<sup>1</sup> // \$Id: A16-7-1.hpp 270497 2017-03-14 14:58:50Z piotr.tanski \$ <sup>2</sup> // #pragma once // Non-compliant - implementation-defined manner

<sup>3</sup> #ifndef A16\_7\_1\_HPP // Compliant - equivalent to #pragma once directive

**The #pragma directive shall not be used.**

behave in implementation-defined manner.

<span id="page-248-1"></span>**6.17 Library introduction - partial**

**not be defined, redefined or undefined.**

**Rule A17-0-1 (required, implementation, automated)**

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 17-0-1 Reserved identifiers, macros and functions in

the standard library shall not be defined, redefined or undefined.

**The names of standard library functions shall not be overridden.**

**The names of standard library macros and objects shall not be reused.**

**All project's code including used libraries (including standard and userdefined libraries) and any third-party user code shall conform to the**

Note that library code can be provided as source code or be provided in a compiled

As for any rule in this standard, a deviation procedure can be performed for this rule and the project needs to argue what are the measures ensuring that non-compliant

1. interference from the non-compliant code (for example, a library function

<span id="page-249-1"></span>2. residual errors in non-compliant code resulting with its wrong outputs, which are subsequently used (for example, a library function delivers wrong return value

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

<span id="page-249-0"></span><sup>2</sup> #undef \_\_TIME\_\_ // Non-compliant <sup>3</sup> #define \_\_LINE\_\_ 20 // Non-compliant

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**Rationale**

**Exception**

**See also**

250 of 371

• none

**See also**

**Rule M17-0-5 (required, implementation, automated)**

**Rule A17-1-1 (required, implementation, non-automated)**

// \$Id: A17-1-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

// function is a wrapper.

throw std::system\_error(errno, std::system\_category());

FILE\* handle = fopen(filename, "rb");

// C++ code

void fn1(const char\* filename) // Compliant - C code is isolated; fn1()

fn1("filename.txt"); // Compliant - fn1() allows you to use C code like

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Use of the C Standard Library shall be encapsulated and isolated.**

The C Standard Library leaves the responsibility for handling errors, data races and security concerns up to developers. Therefore, use of the C Standard Library needs to be separated and wrapped with functions that will be fully responsible for all specific

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-250-0"></span>**6.17.2 The C standard library**

checks and error handling.

See: [A6-6-1.](#page-93-0)

**Rationale**

**Example**

{

{

 } // ...

 } 

{

 try {

}

 #include <cerrno> #include <cstdio> #include <cstring> #include <iostream> #include <stdexcept>

if (handle == NULL)

fclose(handle);

void fn2() noexcept

// ...

251 of 371

**The setjmp macro and the longjmp function shall not be used.**

std::cerr << "Error: " << e.code() << " - " << e.what() << '\n';

std::int32\_t fn3(const char\* filename) noexcept // Non-compliant - placing C

std::cerr << "An error occured: " << errno << " - " << strerror(errno)

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 19-3-1 The error indicator errno shall not be used.

• JSF December 2005 [\[7\]](#page-276-3): Chapter 4.5.1: Standard Libraries, AV Rule 17 - AV Rule

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• HIC++ v4.0 [\[8\]](#page-276-4): [17.2.1 Wrap use of the C Standard Library.](http://www.codingstandard.com/rule/17-2-1-wrap-use-of-the-c-standard-library/)

The corresponding section in the C++14 standard provides a glossary only.

catch (std::system\_error& e)

 // functions calls along with C++ // code forces a developer to be // responsible for C-specific error // handling, explicit resource

FILE\* handle = fopen(filename, "rb");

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

// cleanup, etc.

if (handle == NULL)

fclose(handle);

fclose(handle);

fclose(handle);

return errno;

25.

252 of 371

<span id="page-251-0"></span>**6.17.3 Definitions**

**See also**

catch (std::system\_error& e)

catch (std::exception& e)

 << '\n'; return errno;

The corresponding chapter in the C++ standard defines the fundamental support

**The C library facilities shall only be accessed through C++ library headers.**

C libraries (e.g. <stdio.h>) also have corresponding C++ libraries (e.g. <cstdio>). This

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 18-0-1 (Required) The C library shall not be used.

**The library functions atof, atoi and atol from library <cstdlib> shall not be**

These functions have undefined behavior associated with them when the string cannot

Since C++11 Language Standard, new numeric conversion functions [\(See: std::stoi,](http://en.cppreference.com/w/cpp/string/basic_string/stol)

[std::stol, std::stoll](http://en.cppreference.com/w/cpp/string/basic_string/stol) [\[15\]](#page-276-9)) were introduced. They guarantee defined behavior.

<sup>7</sup> return atoi(str); // Non-compliant - undefined behavior if str can not

<sup>12</sup> return std::stoi(str); // Compliant - throws a std::invalid\_argument <sup>13</sup> // exception if str can not be converted

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A18-0-2.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>10</sup> std::int32\_t f2(std::string const& str) noexcept(false)

• HIC++ v4.0 [\[8\]](#page-276-4): [1.3.3 Do not use the C Standard Library .h headers.](http://www.codingstandard.com/rule/1-3-3-do-not-use-the-c-standard-library-h-headers/)

libraries, including integer types, dynamic memory, start and termination.

<span id="page-252-0"></span>**6.18 Language support library - partial**

**Rule A18-0-1 (required, implementation, automated)**

**Rule A18-0-2 (required, implementation, automated)**

rule requires that the C++ version is used.

<sup>5</sup> std::int32\_t f1(const char\* str) noexcept

<sup>8</sup> // be converted

<span id="page-252-1"></span>**6.18.0 General**

**Rationale**

**See also**

**used.**

**Rationale**

**Example**

<sup>6</sup> {

<sup>9</sup> }

<sup>11</sup> {

<span id="page-252-2"></span><sup>14</sup> }

**See also**

253 of 371

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <cstdlib> <sup>4</sup> #include <string>

be converted.

• MISRA C++ 2008 [\[6\]](#page-276-2): Rule 18-0-2 The library functions atof, atoi and atol from

**The library functions abort, exit, getenv and system from library <cstdlib>**

library <cstdlib> shall not be used.

**shall not be used.**

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

See MISRA C++ 2008 [\[6\]](#page-276-2)

**Rationale**

function.

**See also**

<span id="page-253-0"></span>**6.18.1 Types**

**Rationale**

254 of 371

not be used.

**Rule M18-0-3 (required, implementation, automated)**

**Rule M18-0-4 (required, implementation, automated)**

**Rule M18-0-5 (required, implementation, automated)**

**Rule A18-0-3 (required, implementation, automated)**

**Rule A18-1-1 (advisory, implementation, automated)**

**C-style arrays should not be used.**

**The time handling functions of library <ctime> shall not be used.**

**The unbounded functions of library <cstring> shall not be used.**

**The library <clocale> (locale.h) and the setlocale function shall not be used.**

A call to the setlocale function introduces a data race with other calls to setlocale

It may also introduce a data race with calls to functions that are affected by the current locale settings: fprintf, isprint, iswdigit, localeconv, tolower, fscanf, ispunct, iswgraph, mblen, toupper, isalnum, isspace, iswlower, mbstowcs, towlower, isalpha, isupper, iswprint, mbtowc, towupper, isblank, iswalnum, iswpunct, setlocale, wcscoll, iscntrl, iswalpha, iswspace, strcoll, wcstod, isdigit, iswblank, iswupper, strerror, wcstombs, isgraph, iswcntrl, iswxdigit, strtod, wcsxfrm, islower, iswctype, isxdigit, strxfrm, wctomb.

• JSF December 2005 [\[7\]](#page-276-3): AV Rule 19 <locale.h> and the setlocale function shall

C-style array is implicitly convertible to raw pointer and easily loses information about its size. This construct is unsafe, unmaintainable and is a source of potential errors.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

For fixed-size, stack-allocated arrays, std::array is supposed to be used instead. The

It is allowed to declare a static constexpr data member of a C-style array type.

<sup>12</sup> std::sort(a2.begin(), a2.end()); // More readable and maintainable way of

<sup>18</sup> static constexpr std::uint8\_t array[]{0, 1, 2}; // Compliant by exception

• C++ Core Guidelines [\[10\]](#page-276-6): [ES.27: Use std::array or stack\\_array for arrays on the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-stackaes27-use-stdarray-or-stackarray-for-arrays-on-the-stack)

• C++ Core Guidelines [\[10\]](#page-276-6): [SL.con.1: Prefer using STL array or vector instead of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namersl-arraysaslcon1-prefer-using-stl-array-or-vector-instead-of-a-c-array)

The std::vector<bool> specialization does not work with all STL algorithms as expected. In particular operator[] does not return a contiguous sequence of elements

The C++ Language Standard guarantees that elements of an STL container can be

Note that fixed-size std::array of bools, std::deque<bool> or creating POD wrapper for

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>13</sup> // working with STL algorithms

STL library std::array is designed to work with STL algorithms.

<sup>1</sup> // \$Id: A18-1-1.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

<sup>8</sup> std::int32\_t a1[size]; // Non-compliant <sup>9</sup> std::array<std::int32\_t, size> a2; // Compliant

**Rule A18-1-2 (required, implementation, automated)**

safely concurrently modified, except for an std::vector<bool>.

bool type and using it with std::vector are possible alternatives.

**The std::vector<bool> shall not be used.**

**Exception**

**Example**

<sup>10</sup> // ...

<sup>6</sup> {

<sup>14</sup> }

<sup>16</sup> {

<span id="page-254-0"></span><sup>19</sup> };

<sup>15</sup> class A

<sup>17</sup> public:

**See also**

**Rationale**

**Example**

255 of 371

[stack.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-stackaes27-use-stdarray-or-stackarray-for-arrays-on-the-stack)

[a C array.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namersl-arraysaslcon1-prefer-using-stl-array-or-vector-instead-of-a-c-array)

as it does for other types.

 #include <algorithm> #include <array> #include <cstdint> void fn() noexcept

<sup>7</sup> const std::uint8\_t size = 10;

<sup>11</sup> std::sort(a1, a1 + size);

The std::auto\_ptr smart pointer is deprecated since C++11 Language Standard and it

The std::auto\_ptr provides unusual copy semantics and it can not be placed in STL

<sup>7</sup> std::auto\_ptr<std::int32\_t> ptr1(new std::int32\_t(10)); // Non-compliant

• HIC++ v4.0 [\[8\]](#page-276-4): [1.3.4 Do not use deprecated STL library features.](http://www.codingstandard.com/rule/1-3-4-do-not-use-deprecated-stl-library-features/)

Memory allocated for array type needs to be deallocated using delete[] syntax. Shared pointers do not have such information, and it is not possible to pass a custom array

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> // \$Id: A18-1-2.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

• HIC++ v4.0 [\[8\]](#page-276-4): [17.1.1 Do not use std::vector<bool>.](http://www.codingstandard.com/rule/17-1-1-do-not-use-stdvector/)

**Rule A18-1-3 (required, implementation, automated)**

is planned to be withdrawn in C++17 Language Standard.

containers. It is recommended to use std::unique\_ptr instead.

<sup>1</sup> // \$Id: A18-1-3.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>9</sup> std::make\_unique<std::int32\_t>(10); // Compliant <sup>10</sup> std::vector<std::auto\_ptr<std::int32\_t>> v; // Non-compliant

**Rule A18-1-4 (required, implementation, automated) The std::shared\_ptr shall not refer to an array type.**

<sup>6</sup> std::vector<std::uint8\_t> v1; // Compliant <sup>7</sup> std::vector<bool> v2; // Non-compliant

**The std::auto\_ptr shall not be used.**

<sup>8</sup> std::unique\_ptr<std::int32\_t> ptr2 =

• cppreference.com [\[15\]](#page-276-9): [std::auto\\_ptr.](http://en.cppreference.com/w/cpp/memory/auto_ptr)

deleter to std::make\_shared function.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <vector> <sup>4</sup> void fn() noexcept

<sup>5</sup> {

<span id="page-255-0"></span><sup>8</sup> }

**See also**

**Rationale**

**Example**

<sup>6</sup> {

<span id="page-255-1"></span><sup>11</sup> }

**See also**

**Rationale**

256 of 371

 #include <cstdint> #include <memory> #include <vector> void fn() noexcept

An std::array or std::vector can be used instead of the raw array type.

// \$Id: A18-1-4.cpp 271752 2017-03-23 12:07:07Z piotr.tanski \$

**Example**

class A

// error

 { };

{

}

{

}

**See also**

**Rationale**

257 of 371

 #include <array> #include <memory> #include <vector>

void f1() noexcept(false)

 A cArray[10]; // Compliant std::shared\_ptr<A> ptr1(

std::shared\_ptr<std::array<A, 10>> ptr4 =

std::shared\_ptr<std::vector<A>> ptr5 =

std::make\_shared<std::array<A, 10>>(); // Compliant

std::make\_shared<std::vector<A>>(10, A()); // Compliant

std::shared\_ptr<A> ptr2(

void f2() noexcept(false)

std::unique\_ptr<A> ptr2{

std::unique\_ptr<A[]> ptr3 =

// such constructor in class A

Note that it is allowed to use the std::unique\_ptr with T[] template argument.

cArray); // Non-compliant - ptr1 will not delete all of its elements

 new A[10]); // Non-compliant - ptr2 will not delete all of its elements // std::shared\_ptr<A[]> ptr3(new A[10]); // Non-compliant - compilation

// std::unique\_ptr<A> ptr1 = std::make\_unique<A>(10); // Non-compliant - no

new A[10]}; // Non-compliant - ptr2 will not delete all of its elements

std::make\_unique<A[]>(10); // Compliant - std::unique\_ptr provides a

• HIC++ v4.0 [\[8\]](#page-276-4): [17.3.4 Do not create smart pointers of array type.](http://www.codingstandard.com/rule/17-3-4-do-not-create-smart-pointers-of-array-type/)

**The std::unique\_ptr shall not be passed to a function by const reference.**

A parameter of type const std::unique\_ptr& provides constness benefits for std::unique\_ptr only, not for an object it is pointing to. This may lead to confusion

Instead, const pointer or const reference to the underlying object should be passed.

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-256-0"></span>// specialization for T[] types

whether a function is allowed to modify the underlying pointer or not.

**Rule A18-1-5 (required, implementation, automated)**

// \$Id: A18-1-5.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

void fn1(std::unique\_ptr<std::int32\_t> ptr) // Compliant

void fn2(std::unique\_ptr<std::int32\_t>& ptr) // Compliant

// fn2() is explicitly allowed to make a ptr to refer to a different object

// fn3 takes ptr by const reference but still it is able to make a ptr to

std::unique\_ptr<std::int32\_t> ptr = std::make\_unique<std::int32\_t>(0);

• HIC++ v4.0 [\[8\]](#page-276-4): [8.2.4 Do not pass std::unique\\_ptr by const reference.](http://www.codingstandard.com/rule/8-2-4-do-not-pass-stdunique_ptr-by-const-reference/)

• C++ Core Guidelines [\[10\]](#page-276-6): [R.33: Take a unique\\_ptr<widget>& parameter to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-reseatar33-take-a-uniqueptrwidget-parameter-to-express-that-a-function-reseats-thewidget)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

void fn3(const std::unique\_ptr<std::int32\_t>& ptr) // Non-compliant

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

void fn5()

 fn2(ptr); fn3(ptr);

**See also**

258 of 371

fn4(ptr.get());

 #include <cstdint> #include <memory>

// fn1() now owns ptr

// refer to a different object

\*ptr = 10; // No compilation error

// fn4 takes a const raw pointer

//\*ptr = 10; // Compilation error

fn1(std::make\_unique<std::int32\_t>(0));

[express that a function reseats the widget.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-reseatar33-take-a-uniqueptrwidget-parameter-to-express-that-a-function-reseats-thewidget)

<span id="page-257-0"></span>**6.18.2 Implementation properties**

void fn4(const std::int32\_t\* ptr) // Compliant

The dynamic memory management provides flexible mechanism of allocating and deallocating blocks of memory during run-time phase of the program. The application is allowed to acquire as much memory as it needs in its current state, and return it once

Moreover, this is a convenient way of extending lifetime of objects outside the functions where the objects were created. In other words, a function can create objects on dynamic memory and then exit and the objects that were created in the dynamic

The dynamic memory management uses the Operating System routines to allocate and deallocate memory, what introduces several issues. Therefore, the AUTOSAR C++14 Coding Guidelines defines specific rules for appropriate usage and

Memory leaks RAII design pattern usage is highly recommended

Memory fragmentation Memory allocator used in the project needs to

Invalid memory access C-style functions malloc/calloc/realloc must not be

[5-5\)](#page-264-0).

— AUTOSAR CONFIDENTIAL —

[\(A18-5-5\)](#page-264-0).

for managing resource and memory acquisition and release [\(A18-5-2\)](#page-260-0). It is prohibited to make calls to new and delete operators explicitly, to force programmers to assign each allocated memory block to manager object which deallocates the memory automatically on leaving its scope. Also, the form of delete operator used for memory deallocation needs to match the form of new operator used for memory allocation [\(A18-5-3\)](#page-263-0).

guarantee that no memory fragmentation occurs

used in the project, so memory block can not be accessed as it would be of another type. Memory allocator used in the project needs to guarantee that objects do not overlap in the physical storage [\(A18-](#page-264-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

memory are preserved and can be used subsequently by other functions.

**Rule M18-2-1 (required, implementation, automated)**

**The macro offsetof shall not be used.**

<span id="page-258-0"></span>**6.18.5 Dynamic memory management**

implementation of dynamic memory management.

<span id="page-258-1"></span>**Issue: Solution:**

**Challenges arising due to dynamic memory usage**

See MISRA C++ 2008 [\[6\]](#page-276-2)

the memory is not used.

259 of 371

Erroneous memory allocations The application program needs to define the

Not deterministic execution time of memory

allocation and deallocation

**Rationale**

behavior.

**Exception**

**Example**

<sup>8</sup> \*p1 = 0;

260 of 371

<sup>10</sup> // Compliant

<sup>5</sup> {

9

12

calloc functions.

implementations.

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <cstdlib>

<sup>6</sup> // Non-compliant

<sup>4</sup> void f1() noexcept(false)

<sup>11</sup> std::int32\_t\* p2 = new std::int32\_t(0);

[\(A18-5-5\)](#page-264-0).

[\(A18-5-7\)](#page-266-0).

**Table 6.2: Challenged of dynamic memory usage**

C-style allocation/deallocation using malloc/calloc/realloc/free functions is not type safe

Note that invoking free function on a pointer allocated with new, as well as invoking delete on a pointer allocated with malloc/realloc/calloc function, result in undefined

Also, note that realloc function should only be used on memory allocated via malloc or

This rule does not apply to dynamic memory allocation/deallocation performed in userdefined overloads of new and delete operators or malloc and free functions custom

<sup>7</sup> std::int32\_t\* p1 = static\_cast<std::int32\_t\*>(malloc(sizeof(std::int32\_t)));

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A18-5-1 (required, implementation, automated)**

and does not invoke class's constructors and destructors.

<sup>1</sup> // \$Id: A18-5-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

**Functions malloc, calloc, realloc and free shall not be used.**

AUTOSAR AP Release 17-03

maximum amount of dynamic memory it needs, so running out of memory must not occur during faultless execution. The memory would be preallocated before run-time phase of the program

Memory allocator used in the project needs to guarantee that memory allocation and deallocation are executed within defined time constraints that are appropriate for the response time constraints defined for the real-time system and its programs

static\_cast<std::int32\_t\*>(calloc(10, sizeof(std::int32\_t)));

static\_cast<std::int32\_t\*>(realloc(array1, 10 \* sizeof(std::int32\_t)));

std::int32\_t\* p1 = static\_cast<std::int32\_t\*>(malloc(sizeof(std::int32\_t)));

• HIC++ v4.0 [\[8\]](#page-276-4): [5.3.2 Allocate memory using new and release it using delete.](http://www.codingstandard.com/rule/5-3-2-allocate-memory-using-new-and-release-it-using-delete/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• C++ Core Guidelines [\[10\]](#page-276-6): [R.10: Avoid malloc\(\) and free\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-mallocfree)

**Rule A18-5-2 (required, implementation, partially automated)**

**Operators new and delete shall not be called explicitly.**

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

delete p1;

**See also**

261 of 371

void f2() noexcept(false)

// Non-compliant - undefined behavior

void operator delete(void\* ptr) noexcept

std::free(ptr); // Compliant by exception

 std::int32\_t\* p2 = new std::int32\_t(0); // Compliant free(p2); // Non-compliant - undefined behavior

std::int32\_t\* array1 =

std::int32\_t\* array2 =

std::int32\_t\* array3 = new std::int32\_t[10];

}

{

}

{

<span id="page-260-0"></span>}

If a resource returned by operator new is assigned to a raw pointer, then a developer's

It is highly recommended to follow RAII design pattern or use manager objects that

If the result of explicit resource allocation using new operator is immediately given to a manager object or a RAII class which does not provide a safe alternative for memory

This rule does not apply to dynamic memory allocation/deallocation performed in user-

mistake, an exception or a return may lead to memory leak.

• std::unique\_ptr along with std::make\_unique

• std::shared\_ptr along with std::make\_shared

allocation, then it is not a violation of the rule.

<sup>20</sup> return 1; // Memory leak could occur here

<sup>23</sup> return errorCode; // Memory leak could occur here

<sup>1</sup> // \$Id: A1-7-2.cpp 270728 2017-03-16 10:38:20Z piotr.tanski \$

<sup>10</sup> new std::int32\_t{0}; // Non-compliant - new called explicitly

<sup>14</sup> throw std::runtime\_error{"Error"}; // Memory leak could occur here

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

defined RAII classes and managers.

<sup>7</sup> std::int32\_t errorCode{0};

<sup>9</sup> std::int32\_t\* ptr =

<sup>12</sup> if (errorCode != 0)

<sup>18</sup> if (errorCode != 0)

<sup>25</sup> std::int32\_t fn2()

262 of 371

<sup>27</sup> std::int32\_t errorCode{0};

manage the lifetime of variables with dynamic storage duration, e.g.:

**Rationale**

• std::string

• std::vector

**Exception**

**Example**

<sup>11</sup> // ...

<sup>13</sup> {

<sup>15</sup> } <sup>16</sup> // ...

<sup>19</sup> {

<sup>21</sup> } <sup>22</sup> // ...

<sup>24</sup> }

<sup>26</sup> {

17

<sup>6</sup> {

8

 #include <cstdint> #include <memory> #include <vector> std::int32\_t fn1()

std::unique\_ptr<std::int32\_t> ptr1 = std::make\_unique<std::int32\_t>(

// alternative for dynamic array

throw std::runtime\_error{"Error"}; // No memory leaks

0); // Compliant - alternative for 'new std::int32\_t(0)'

 0}); // Non-compliant - unique\_ptr provides make\_unique // function which shall be used instead of explicit

std::unique\_ptr<std::int32\_t> ptr2(new std::int32\_t{

std::make\_shared<std::int32\_t>(0); // Compliant

std::vector<std::int32\_t> array; // Compliant

// new operator

if (errorCode != 0)

if (errorCode != 0)

 template <typename T> class ObjectManager

// Implementation

std::int32\_t fn3()

if (errorCode != 0)

if (errorCode != 0)

std::int32\_t errorCode{0};

std::shared\_ptr<std::int32\_t> ptr3 =

return 1; // No memory leaks

return errorCode; // No memory leaks

~ObjectManager() { delete object; }

ObjectManager<std::int32\_t> manager{

explicit ObjectManager(T\* obj) : object{obj} {}

new std::int32\_t{0}}; // Compliant by exception

throw std::runtime\_error{"Error"}; // No memory leak

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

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

263 of 371

public:

 private: T\* object;

• C++ Core Guidelines [\[10\]](#page-276-6): [R.11: Avoid calling new and delete explicitly.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-newdeletear11-avoid-calling-new-and-delete-explicitly)

• C++ Core Guidelines [\[10\]](#page-276-6): [R.12: Immediately give the result of an explicit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-immediate-allocar12-immediately-give-the-result-of-an-explicit-resource-allocation-to-a-manager-object)

• C++ Core Guidelines [\[10\]](#page-276-6): [ES.60: Avoid new and delete outside resource](hhttp://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-newaes60-avoid-new-and-delete-outside-resource-management-functions)

**The form of delete operator shall match the form of new operator used to**

Plain and array forms of new and delete operators must not be mixed. If new or new[] operator was used to allocate the memory, then respectively delete or delete[] operator

return 1; // No memory leak

[management functions.](hhttp://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-nameres-newaes60-avoid-new-and-delete-outside-resource-management-functions)

is supposed to be used to deallocate it.

**allocate the memory.**

return errorCode; // No memory leak

[resource allocation to a manager object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerr-immediate-allocar12-immediately-give-the-result-of-an-explicit-resource-allocation-to-a-manager-object)

**Rule A18-5-3 (required, implementation, automated)**

// \$Id: A18-5-3.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

// memory for an array

 std::int32\_t\* object = new std::int32\_t{0}; std::int32\_t\* array = new std::int32\_t[10];

delete[] array; // Compliant

new std::int32\_t[10]; // new[] operator used to allocate the

delete array; // Non-compliant - delete[] operator supposed to be used

std::int32\_t\* object = new std::int32\_t{0}; // new operator used to

// integer type

// allocate the memory for an

delete[] object; // Non-compliant - delete operator supposed to be used

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

 } // ...

**See also**

**Rationale**

**Example**

void fn1()

// ...

void fn2()

// ...

void fn3()

// ...

264 of 371

{

}

{

}

{

#include <cstdint>

std::int32\_t\* array =

<span id="page-263-0"></span>}

• HIC++ v4.0 [\[8\]](#page-276-4): [5.3.3 Ensure that the form of delete matches the form of new](http://www.codingstandard.com/rule/5-3-3-ensure-that-the-form-of-delete-matches-the-form-of-new-used-to-allocate-the-memory/)

**If a project has sized or unsized version of operator "delete" globally defined,**

Since C++14 Language Standard it is allowed to overload both sized and unsized versions of the "delete" operator. Sized version provides more efficient way of memory deallocation than the unsized one, especially when the allocator allocates in size

<sup>25</sup> delete object; // Compliant

[used to allocate the memory.](http://www.codingstandard.com/rule/5-3-3-ensure-that-the-form-of-delete-matches-the-form-of-new-used-to-allocate-the-memory/)

**Rule A18-5-4 (required, implementation, automated)**

categories instead of storing the size nearby the object.

<sup>1</sup> //% \$Id: A1-7-4.cpp 270728 2017-03-16 10:38:20Z piotr.tanski \$

<sup>4</sup> void\* ptr) noexcept // Compliant - sized version is defined

<sup>10</sup> std::size\_t size) noexcept // Compliant - unsized version is defined

**Rule A18-5-5 (required, implementation, partially automated)**

**Memory management functions shall ensure the following: (a) deterministic behavior resulting with the existence of worst-case execution time, (b) avoiding memory fragmentation, (c) avoid running out of memory, (d) avoiding mismatched allocations or deallocations, (e) no dependence on**

Memory management errors occur commonly and they can affect application stability and correctness. The main problems of dynamic memory management are as

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**then both sized and unsized versions shall be defined.**

<span id="page-264-1"></span><sup>26</sup> }

**See also**

**Rationale**

**Example**

<sup>5</sup> {

<sup>7</sup> }

<sup>11</sup> {

<sup>13</sup> }

<sup>2</sup> #include <cstdlib> <sup>3</sup> void operator delete(

<sup>6</sup> std::free(ptr);

<span id="page-264-0"></span><sup>12</sup> std::free(ptr);

<sup>9</sup> void\* ptr,

**See also**

**Rationale**

following:

265 of 371

• none

**non-deterministic calls to kernel.**

<sup>8</sup> void operator delete(

• Non deterministic worst-case execution time of allocation and deallocation

Custom memory management functions (custom allocators) need to address all of this

To ensure the worst-case execution time, the memory management functions need to

To prevent running out of memory, an executable is supposed to define its maximal

Memory management functions include operators new and delete, as well as lowlevel functions malloc and free. Nevertheless code written in C++ language uses new and delete operators, and direct use of malloc and free operations do not occur, some libraries, e.g. exception handling mechanism routines of libgcc uses malloc and free functions directly and omits new and delete operators usage. Custom memory management functionality needs to provide custom implementation of C++ new and delete operators, as well as implementation of malloc and free operations to hide

memory needs, which are pre-allocated for this executable during its startup.

incorrect dynamic memory allocation/deallocation in linked libraries.

<sup>7</sup> void\* mallocBad(size\_t size) // Non-compliant, malloc from libc does not <sup>8</sup> // guarantee deterministic execution time

<sup>14</sup> void freeBad(void\* ptr) // Non-compliant, malloc from libc does not guarantee

<sup>21</sup> void\* mallocGood(size\_t size) // Compliant - custom malloc implementation that <sup>22</sup> // will guarantee deterministic execution time

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<sup>1</sup> //% \$Id: A18-5-1.cpp 270728 2017-03-16 10:38:20Z piotr.tanski \$

<sup>10</sup> void\* (\*libc\_malloc)(size\_t) = dlsym(RTLD\_NEXT, "malloc");

<sup>15</sup> // deterministic execution time

<sup>17</sup> void (\*libc\_free)(void\*) = dlsym(RTLD\_NEXT, "free");

• Invalid memory access

• Memory fragmentation

• Running out of memory

**Example**

<sup>3</sup> #define \_\_GNU\_SOURCE <sup>4</sup> #include <dlfcn.h> <sup>5</sup> #include <cstddef>

<sup>18</sup> libc\_free(ptr);

<sup>11</sup> return libc\_malloc(size);

2

6

<sup>9</sup> {

<sup>12</sup> } 13

<sup>16</sup> {

<sup>19</sup> } 20

<sup>23</sup> {

266 of 371

• Mismatched allocations and deallocations

problems for the project and all libraries used in the project.

be executed without context switch and without syscalls.

<sup>24</sup> // Custom implementation that provides deterministic worst-case execution

<sup>28</sup> void freeGood(void\* ptr) // Compliant - custom malloc implementation that will

<sup>31</sup> // Custom implementation that provides deterministic worst-case execution

**An analysis shall be performed to analyze the failure modes of dynamic memory management. In particular, the following failure modes shall be analyzed: (a) non-deterministic behavior resulting with nonexistence of worst-case execution time, (b) memory fragmentation, (c) running out of memory, (d) mismatched allocations and deallocations, (e) dependence on**

The worst-case execution time and behavior of memory management functions are specific to each implementation. In order to use dynamic memory in the project, an analysis needs to be done to determine possible errors and worst-case execution time

Note that standard C++ implementation violates some of this requirements. However,

**If non-realtime implementation of dynamic memory management functions is used in the project, then memory shall only be allocated and deallocated**

If worst-case execution time of memory management functions can not be determined, then dynamic memory usage is prohibited during realtime program phase, but it can

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

listed problems can be addressed by implementing a custom memory allocator.

**Rule A18-5-7 (required, implementation, non-automated)**

be used e.g. during initialization or non-realtime state transitions.

<sup>29</sup> // guarantee deterministic execution time

**Rule A18-5-6 (required, implementation, non-automated)**

**non-deterministic calls to kernel.**

of allocation and deallocation functions.

**during non-realtime program phases.**

<sup>25</sup> // time

<span id="page-266-0"></span><sup>32</sup> // time

**See also**

**Rationale**

**See also**

**Rationale**

**Example**

267 of 371

See: [Real-time](#page-365-2).

• none

• none

<sup>26</sup> } 27

<sup>30</sup> {

<sup>33</sup> }

//% \$Id: A18-5-3.cpp 270728 2017-03-16 10:38:20Z piotr.tanski \$

i}; // Non-compliant - allocation in a phase that

new std::int32\_t{0}; // Compliant- allocating in start-up phase

 std::make\_unique<std::int32\_t>(0); // Compliant std::vector<std::int32\_t> vec; // Compliant vec.reserve(10); // Compliant

——————————————————————————

**Rule M18-7-1 (required, implementation, automated)**

**The signal handling facilities of <csignal> shall not be used.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

delete i; // Non-compliant - deallocation in a phase that requires

 #include <cstdint> #include <memory> #include <vector>

while (true)

{

{

{

}

{

 } }

}

}

{

return retCode;

int main(int, char\*\*)

return code;

• none

**See also**

268 of 371

std::int8\_t appMainLoop() noexcept

for (std::int8\_t i = 0; i < 10; ++i)

// requires real-time

arr[i] = new std::int32\_t{

// real-time

std::unique\_ptr<std::int32\_t> ptr =

std::int8\_t code = appMainLoop();

<span id="page-267-0"></span>**6.18.9 Other runtime support**

static std::int32\_t\* object =

 std::int8\_t retCode = 0; std::int32\_t\* arr[10];

 // Implementation for (auto& i : arr)

Using the std::bind function makes the function call less readable and may lead to the developer confusing one function parameter with another. Also, compilers are less

auto function = std::bind(&fn, std::placeholders::\_1, y); // Non-compliant

• Effective Modern C++ [\[12\]](#page-276-12): Item 34: Prefer lambdas to std::bind

**Forwarding values to other functions shall be done via: (1) std::move if**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Rule A18-9-2 (required, implementation, automated)**

**Rule A18-9-1 (required, implementation, automated)**

likely to inline the functions that are created using std::bind.

// \$Id: A18-9-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

It is recommended to use lambda expressions instead.

See MISRA C++ 2008 [\[6\]](#page-276-2)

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

<span id="page-268-0"></span>}

 #include <cstdint> #include <functional>

// Implementation

// Implementation

void f1() noexcept

double y = 0.0;

 A const a{}; function(a);

void f2() noexcept

 fn(a, y); }; // Compliant

 A const a{}; lambda(a);

// ...

**See also**

269 of 371

double y = 0.0;

// ...

**The std::bind shall not be used.**

void fn(A const& a, double y) noexcept

auto lambda = [](A const& a) -> void {

**the value is an rvalue reference, (2) std::forward if the value is forwarding**

The std::move function unconditionally casts an rvalue reference to rvalue, while the std::forward function does the same if and only if the argument was initialized with an

• std::move should be used for forwarding rvalue references to other functions, as

• std::forward should be used for forwarding forwarding references to other

Note that parameter of type "auto&&" is also considered as a forwarding reference for

functions, as forwarding reference might be bound to lvalue or rvalue

: str(std::move(s)) // Compliant - forwarding rvalue reference

fn1(std::forward<T>(param)); // Compliant - forwarding forwarding reference

fn1(std::move(param)); // Non-compliant - forwarding forwarding reference

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

rvalue. Both functions should be used as follows:

rvalue reference always bounds to rvalue

// \$Id: A18-9-2.cpp 271927 2017-03-24 12:01:35Z piotr.tanski \$

**reference.**

the purpose of this rule.

explicit A(std::string&& s)

**Rationale**

**Example**

class A

public:

private:

std::string str;

void fn1(const B& lval)

void fn1(B&& rval)

 template <typename T> void fn2(T&& param)

 template <typename T> void fn3(T&& param)

{

 { }

 }; class B

 { };

 { }

 { }

{

}

{

270 of 371

 #include <cstdint> #include <string> #include <utility>

• HIC++ v4.0 [\[8\]](#page-276-4)[:17.3.2 Use std::forward to forward universal references](http://www.codingstandard.com/rule/17-3-2-use-stdforward-to-forward-universal-references/)

**The std::move shall not be used on objects declared const or const&.**

If an object is declared const or const&, then it will actually never be moved using the

• HIC++ v4.0 [\[8\]](#page-276-4): [17.3.1 Do not use std::move on objects declared with const or](http://www.codingstandard.com/rule/17-3-1-do-not-use-stdmove-on-objects-declared-with-const-or-const-type/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

• Effective Modern C++ [\[12\]](#page-276-12): Item 25. Use std::move on rvalue references,

<sup>34</sup> // via std::move

 fn2(b2); // fn1(const B&) is called fn2(std::move(b1)); // fn1(B&&) is called fn3(b2); // fn1(B&&) is called fn3(std::move(b1)); // fn1(B&&) is called

std::forward on universal references.

**Rule A18-9-3 (required, implementation, automated)**

<sup>1</sup> // \$Id: A18-9-3.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>10</sup> A a2 = a1; // Compliant - copy constructor is called <sup>11</sup> A a3 = std::move(a1); // Non-compliant - copy constructor is called <sup>12</sup> // implicitly instead of move constructor

**Rule A18-9-4 (required, implementation, automated)**

**An argument to std::forward shall not be subsequently used.**

<sup>35</sup> }

<sup>37</sup> {

<span id="page-270-0"></span><sup>44</sup> }

<sup>38</sup> B b1;

<sup>36</sup> void fn4() noexcept

<sup>39</sup> B& b2 = b1;

**See also**

**Rationale**

std::move.

**Example**

<sup>3</sup> class A

<sup>7</sup> void f1()

**See also**

271 of 371

<sup>4</sup> {

<sup>6</sup> };

<sup>8</sup> {

<span id="page-270-1"></span><sup>13</sup> }

<sup>2</sup> #include <utility>

<sup>9</sup> const A a1{};

<sup>5</sup> // Implementation

[const& type.](http://www.codingstandard.com/rule/17-3-1-do-not-use-stdmove-on-objects-declared-with-const-or-const-type/)

Depending on the value category of parameters used in the call, std::forward may result in a move of the parameter. When the value is an lvalue, modifications to the parameter will affect the argument of the caller. If the value is an rvalue, the value may

• HIC++ v4.0 [\[8\]](#page-276-4): [17.3.3 Do not subsequently use the argument to std::forward.](http://www.codingstandard.com/rule/17-3-3-do-not-subsequently-use-the-argument-to-stdforward/)

be in indeterminate state after the call to std::forward.

<sup>12</sup> f1(std::forward<T1>(t1), std::forward<T2>(t2));

<span id="page-271-0"></span>**6.19 Diagnostics library - partial**

<span id="page-271-2"></span>**6.23 Containers library - partial**

**Rule M19-3-1 (required, implementation, automated)**

**Rule A23-0-1 (required, implementation, automated)**

**An iterator shall not be implicitly converted to const\_iterator.**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**The error indicator errno shall not be used.**

<sup>1</sup> // \$Id: A18-9-4.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

**Rationale**

**Example**

<sup>7</sup> // ...

**See also**

<sup>8</sup> };

<sup>11</sup> {

<sup>14</sup> };

<sup>2</sup> #include <cstdint> <sup>3</sup> #include <iostream> <sup>4</sup> #include <utility>

<sup>5</sup> template <typename T1, typename T2> <sup>6</sup> void f1(T1 const& t1, T2& t2){

<sup>9</sup> template <typename T1, typename T2>

<sup>10</sup> void f2(T1&& t1, T2&& t2)

<sup>13</sup> ++t2; // Non-compliant

<span id="page-271-1"></span>**6.19.4 Error numbers**

See MISRA C++ 2008 [\[6\]](#page-276-2)

<span id="page-271-3"></span>**6.23.1 General**

272 of 371

The Standard Template Library introduced methods for returning const iterators to containers. Making a call to these methods and immediately assigning the value they

return to a const\_iterator, removes implicit conversions.

void fn1(std::vector<std::int32\_t>& v) noexcept

void fn2(std::vector<std::int32\_t>& v) noexcept

void fn3(std::vector<std::int32\_t>& v) noexcept

for (auto iter{v.cbegin()}, end{v.cend()}; iter != end;

for (std::vector<std::int32\_t>::const\_iterator iter{v.begin()},

• HIC++ v4.0 [\[8\]](#page-276-4): [17.4.1 Use const container calls when result is immediately](http://www.codingstandard.com/rule/17-4-1-use-const-container-calls-when-result-is-immediately-converted-to-a-const-iterator/)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

//% \$Id: A23-0-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

for (std::vector<std::int32\_t>::const\_iterator iter{v.cbegin()},

**Rationale**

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

273 of 371

{

{

// ...

// ...

 end{v.end()}; iter != end;

++iter) // Non-compliant

[converted to a const iterator.](http://www.codingstandard.com/rule/17-4-1-use-const-container-calls-when-result-is-immediately-converted-to-a-const-iterator/)

 #include <cstdint> #include <vector>

 end{v.cend()}; iter != end;

++iter) // Compliant

++iter) // Compliant

An "attacker" who fully or partially controls the content of an application's buffer can crash the process, view the content of the stack, view memory content, write to random

This rule concerns network inputs, as well as inputs that are received from other

processes or other software components over IPC or through component APIs.

<sup>5</sup> void f1(const char\* name) // name restricted to 256 or fewer characters

<sup>20</sup> name); // Non-compliant - no additional check for overflows

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

<span id="page-273-0"></span>**6.27 Input/output library - partial**

**Rule M27-0-1 (required, implementation, automated)**

**The stream input/output library <cstdio> shall not be used.**

**Rule A27-0-1 (required, implementation, non-automated) Inputs from independent components shall be validated.**

memory locations or execute code with permissions of the process.

<sup>1</sup> // \$Id: A27-0-1.cpp 271687 2017-03-23 08:57:35Z piotr.tanski \$

<sup>7</sup> static const char format[] = "Name: %s ."; <sup>8</sup> size\_t len = strlen(name) + sizeof(format);

<span id="page-273-1"></span>**6.27.1 General**

**Rationale**

**Example**

<sup>6</sup> {

10

15

21

<sup>12</sup> {

<sup>14</sup> }

<sup>23</sup> {

<sup>25</sup> }

<sup>27</sup> {

274 of 371

<sup>2</sup> #include <string.h> <sup>3</sup> #include <cstdint> <sup>4</sup> #include <cstdio>

<sup>9</sup> char\* msg = new char[len];

<sup>11</sup> if (msg == nullptr)

<sup>16</sup> std::int32\_t ret = <sup>17</sup> snprintf(msg, <sup>18</sup> len, <sup>19</sup> format,

<sup>22</sup> if (ret < 0)

<sup>13</sup> // Handle an error

<sup>24</sup> // Handle an error

<sup>28</sup> // Handle truncated output

<sup>26</sup> else if (ret >= len)

See MISRA C++ 2008 [\[6\]](#page-276-2)

 fprintf(stderr, format, name); // Compliant - untrusted input passed as one // of the variadic arguments, not as part of

• SEI CERT C++ [\[9\]](#page-276-5): [FIO30-C. Exclude user input from format strings.](https://www.securecoding.cert.org/confluence/display/c/FIO30-C.+Exclude+user+input+from+format+strings)

**A C-style string shall guarantee sufficient space for data and the null**

To prevent buffer overflows, it needs to be ensured that the destination is of sufficient

Note that C-style string requires additional space for null character to indicate the end

std::cin >> buffer; // Non-compliant - this could lead to a buffer overflow

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

std::cin >> string1 >> string2; // Compliant - no buffer overflows

// vulnerable format string

**Rule A27-0-2 (required, implementation, automated)**

size to hold the character data to be copied and the null terminator.

of the string, while the C++ std::basic\_string does that implicitly.

// \$Id: A27-0-2.cpp 270728 2017-03-16 10:38:20Z piotr.tanski \$

}

fprintf(stderr, msg);

void f2(const char\* name)

static const char format[] = "Name: %s .";

delete[] msg;

}

{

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

275 of 371

 #include <iostream> #include <string> void f1() noexcept

char buffer[10];

void f2() noexcept

char buffer[32];

 std::string string1; std::string string2;

void f3(std::istream& in) noexcept

in.read(buffer, sizeof(buffer));

std::string str(buffer); // Non-compliant - if 'buffer' is not null

// to undefined behavior.

std::string str(buffer, in.gcount()); // Compliant

[space for character data and the null terminator.](https://www.securecoding.cert.org/confluence/display/cplusplus/STR50-CPP.+Guarantee+that+storage+for+strings+has+sufficient+space+for+character+data+and+the+null+terminator)

// terminated, then constructing std::string leads

• SEI CERT C++ [\[9\]](#page-276-5): [STR50-CPP. Guarantee that storage for strings has sufficient](https://www.securecoding.cert.org/confluence/display/cplusplus/STR50-CPP.+Guarantee+that+storage+for+strings+has+sufficient+space+for+character+data+and+the+null+terminator)

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

}

{

}

catch (std::ios\_base::failure&)

void f4(std::istream& in) noexcept

in.read(buffer, sizeof(buffer));

catch (std::ios\_base::failure&)

// Handle an error

// Handle an error

char buffer[32];

}

{

 try {

}

{

}

**See also**

276 of 371

}

[1] *ISO/IEC 14882:2003, The C++ Standard Incorporating Technical Corrigendum 1*,

<span id="page-276-10"></span>[2] *ISO/IEC 14882:2011, ISO International Standard ISO/IEC 14882:2011(E) - Programming Language C++*, International Organization of Standardization, 2011.

<span id="page-276-1"></span>[3] *ISO/IEC 14882:2014, ISO International Standard ISO/IEC 14882:2014(E) - Programming Language C++*, International Organization for Standardization, 2016.

<span id="page-276-14"></span>[4] *ISO 26262-6, Road vehicles - Functional safety - Part 6: Product development at*

<span id="page-276-8"></span>[5] *ISO 26262-8, Road vehicles - Functional safety - Part 8: Supporting processes*,

<span id="page-276-2"></span>[6] *MISRA C++:2008 Guidelines for the use of the C++ language in critical systems*,

<span id="page-276-3"></span>[7] *Joint Strike Fighter Air Vehicle C++ Coding Standards for the System Development and Demonstration Program*, Document Number 2RDU00001 Rev C, Lockheed

<span id="page-276-4"></span>[8] *High Integrity C++ Coding Standard Version 4.0*, Programming Research Ltd, 2013.

<span id="page-276-5"></span>[9] *Software Engineering Institute CERT C++ Coding Standard*, Software Engineering

<span id="page-276-16"></span>[12] Scott Meyers, *Effective Modern C++*, ISBN: 978-1-491-90399-5, O'Reilly, 2015.

[13] Bjarne Stroustrup, *The C++ Programming Language, Fourth Edition*, ISBN: 978-

<span id="page-276-15"></span>[14] Joshua Bloch, *Effective Java, Second Edition*, ISBN: 978-0321356680, Addison-

<span id="page-276-9"></span>[15] *cppreference.com, online reference for the C and C++ languages and standard*

<span id="page-276-11"></span>[17] *open-std.org, site holding a number of web pages for groups producing open*

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

*the software level*, International Organization for Standardization, 2011.

International Organization for Standardization, 2003.

International Organization for Standardization, 2011.

Institute Division at Carnegie Mellon University, 2016.

<span id="page-276-13"></span>[16] *stackoverflow.com, community of programmers*, 2017

<span id="page-276-12"></span>[11] *Google C++ Style Guide*, Google, 2017.

0-321-56384-2, Addison-Wesley, 2013.

<span id="page-276-7"></span><span id="page-276-6"></span>[10] Bjarne Stroustrup, Herb Sutter, *C++ Core Guidelines*, 2017.

Martin Corporation, 2005.

Wesley, 2008

*libraries*, 2017

*standards*, 2017

277 of 371

The Motor Industry Software Reliability Association, 2008.

<span id="page-276-0"></span>**7 References**

**Bibliography**

This section demonstrates the traceability of AUTOSAR C++14 rules to existing

1. Identical (only for MISRA C++): the rule text, rationale, exceptions, code example are identical. Only the rule classification can be different. There can be also an

2. Small differences: the content of the rule is included by AUTOSAR C++14 rules

3. Significant differences: the content of the rule is included by AUTOSAR C++14

4. Rejected: the rule in the referred document is rejected by AUTOSAR C++14

5. Implemented (only for ISO 26262): An ISO 26262 clause is implemented by the

MISRA C++:2008 [\[6\]](#page-276-2) is a required prerequisite for readers of the document. MISRA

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

<span id="page-277-0"></span>**A Traceability to existing standards**

important C++ coding standards and to ISO 26262.

For each rule, the relation is identified:

with minor differences.

AUTOSAR C++14 rules.

0-1-1 (Required) A project shall not

0-1-2 (Required) A project shall not

0-1-3 (Required) A project shall not

0-1-4 (Required) A project shall not contain non-volatile POD variables

0-1-5 (Required) A project shall not contain unused type declarations.

guidelines.

the two standards.

contain unreachable code.

contain infeasible paths.

contain unused variables.

having only one use.

278 of 371

additional note with clarifications.

rules with significant differences.

<span id="page-277-1"></span>**A.1 Traceability to MISRA C++:2008**

C++:2008 can be purchased over MISRA web store.

**MISRA Rule: Relation type: Related**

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

279 of 371

be documented.

AUTOSAR AP Release 17-03

reformulated.

Rule divided into: (1) Identical rule with obligation level "Advisory", (2) Rule with obligation level

which applies to static functions and private methods.

"Required"

2 - Small differences [A0-1-1](#page-17-2) Example reworked.

[A0-1-2](#page-19-0)

2 - Small differences [A0-1-2](#page-19-0) Rationale

1 - Identical [M0-1-8](#page-20-0) -

1 - Identical [M0-1-9](#page-20-0) -

1 - Identical [M0-1-11](#page-22-2) -

1 - Identical [M0-1-12](#page-22-2) -

1 - Identical [M0-2-1](#page-22-0) -

1 - Identical [M0-3-1](#page-22-1) -

1 - Identical [M0-3-2](#page-22-1) -

1 - Identical [M0-4-1](#page-23-0) -

1 - Identical [M0-4-2](#page-23-0) -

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

280 of 371

C++ comments.

AUTOSAR AP Release 17-03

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

in [A2-2-1.](#page-29-1)

3 - Significant differences [A0-4-1](#page-23-0) Specified that

2 - Small differences [A1-1-1](#page-25-1) Specified that the

3 - Significant differences [A0-4-2](#page-24-0) Specified that

4 - Rejected - Rule rejected. The

2 - Small differences [A2-5-1](#page-30-0) All trigraphs listed

3 - Significant differences [A2-8-4](#page-34-0) Using the C-style

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A2-8-1](#page-31-0) Commenting-

2 - Small differences [A2-8-1](#page-31-0) Obligation

1 - Identical [M2-10-1](#page-35-1) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A2-6-1](#page-30-1) Obligation

1 - Identical [M1-0-2](#page-26-0) -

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

281 of 371

compatible types.

declared at block scope.

AUTOSAR AP Release 17-03

rationale. Example

name" changed to "A user-defined type name". Example extended.

level changed to

to ISO/IEC 14882:2014.

reformulated. Example extended.

this rule applies to arrays with external linkage only.

"Required". Rationale reformulated.

extended.

enum

2 - Small differences [A2-11-1](#page-35-1) Added a note to

2 - Small differences [A2-11-3](#page-38-0) "A class, union or

2 - Small differences [A2-14-1](#page-40-0) Standard changed

2 - Small differences [A2-14-2](#page-41-0) Example extended.

2 - Small differences [A3-1-4](#page-44-0) Specified that

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A3-1-1](#page-43-1) Rationale

3 - Significant differences [A2-11-4](#page-38-1) Obligation

1 - Identical [M2-10-6](#page-40-1) -

1 - Identical [M2-13-2](#page-41-0) -

1 - Identical [M2-13-3](#page-41-0) -

1 - Identical [M2-13-4](#page-41-0) -

1 - Identical [M3-1-2](#page-44-0) -

1 - Identical [M3-2-1](#page-45-0) -

— AUTOSAR CONFIDENTIAL —

1 - Identical [M2-10-3](#page-37-0) -

1 - Identical [M3-2-2](#page-45-0) -

1 - Identical [M3-2-3](#page-45-0) -

1 - Identical [M3-2-4](#page-45-0) -

1 - Identical [M3-3-2](#page-49-0) -

1 - Identical [M3-4-1](#page-50-0) -

1 - Identical [M3-9-1](#page-50-1) -

3 - Significant differences [M3-9-1](#page-50-1) Rule

1 - Identical [M3-9-3](#page-51-2) -

1 - Identical [M4-5-1](#page-51-1) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A4-5-1](#page-51-1) Changed the rule

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A3-3-1](#page-46-0) Added a note to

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

282 of 371

AUTOSAR AP Release 17-03

rationale. Example

title and rationale reformulated to use types from <cstdint> header file. All types that should be used were listed. Example changed.

so it applies to enum classes too.

Rationale reformulated. Example extended.

extended.

1 - Identical [M4-5-3](#page-53-0) -

1 - Identical [M4-10-1](#page-56-0) -

1 - Identical [M4-10-2](#page-57-2) -

1 - Identical [M5-0-2](#page-60-0) -

1 - Identical [M5-0-3](#page-60-0) -

1 - Identical [M5-0-4](#page-60-0) -

1 - Identical [M5-0-5](#page-60-0) -

1 - Identical [M5-0-6](#page-60-0) -

1 - Identical [M5-0-7](#page-60-0) -

1 - Identical [M5-0-8](#page-61-0) -

1 - Identical [M5-0-9](#page-61-0) -

1 - Identical [M5-0-10](#page-61-0) -

1 - Identical [M5-0-11](#page-61-0) -

1 - Identical [M5-0-12](#page-61-0) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

1 - Identical [A5-0-1](#page-57-1) Example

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

283 of 371

the unary & operator.

constant.

standard permits.

different underlying type.

a cvalue expression.

of a cvalue expression.

of a cvalue expression.

used as an integer value.

AUTOSAR AP Release 17-03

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

284 of 371

calls) shall not be used.

bool.

bool.

array.

array.

same array.

AUTOSAR AP Release 17-03

2 - Small differences [A5-0-2](#page-61-0) Example extended.

1 - Identical [M5-0-14](#page-64-0) -

1 - Identical [M5-0-15](#page-64-0) -

1 - Identical [M5-0-16](#page-64-0) -

1 - Identical [M5-0-17](#page-64-0) -

1 - Identical [M5-0-18](#page-64-0) -

1 - Identical [M5-0-20](#page-66-1) -

1 - Identical [M5-0-21](#page-66-1) -

1 - Identical [M5-2-1](#page-74-0) -

1 - Identical [M5-2-2](#page-74-0) -

1 - Identical [M5-2-3](#page-74-0) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A5-2-2](#page-76-0) Rule

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A5-0-3](#page-64-0) Example changed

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

285 of 371

AUTOSAR AP Release 17-03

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

2 - Small differences [A5-2-3](#page-77-0) Added a note to

1 - Identical [M5-2-6](#page-78-0) -

3 - Significant differences [A5-2-4](#page-78-0) Rule

1 - Identical [M5-2-8](#page-79-0) -

1 - Identical [M5-2-11](#page-79-0) -

1 - Identical [M5-2-12](#page-82-1) -

1 - Identical [M5-3-1](#page-82-0) -

1 - Identical [M5-3-2](#page-82-0) -

1 - Identical [M5-3-3](#page-82-0) -

1 - Identical [M5-3-4](#page-82-0) -

1 - Identical [M5-8-1](#page-84-0) -

1 - Identical [M5-14-1](#page-85-1) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M5-2-9](#page-79-0) Obligation

2 - Small differences [M5-2-10](#page-79-0) Obligation

1 - Identical [M5-17-1](#page-86-1) -

1 - Identical [M5-18-1](#page-86-2) -

1 - Identical [M6-2-1](#page-87-2) -

1 - Identical [M6-2-2](#page-87-2) -

1 - Identical [M6-2-3](#page-87-2) -

1 - Identical [M6-3-1](#page-88-0) -

1 - Identical [M6-4-1](#page-88-1) -

1 - Identical [M6-4-2](#page-88-1) -

1 - Identical [M6-4-3](#page-88-1) -

1 - Identical [M6-4-4](#page-88-1) -

1 - Identical [M6-4-5](#page-88-1) -

1 - Identical [M6-4-6](#page-88-1) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M5-19-1](#page-87-0) Obligation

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

286 of 371

AUTOSAR AP Release 17-03

level changed to

"Required".

1 - Identical [M6-4-7](#page-88-1) -

1 - Identical [M6-5-2](#page-92-0) -

1 - Identical [M6-5-3](#page-92-0) -

1 - Identical [M6-5-4](#page-92-0) -

1 - Identical [M6-5-5](#page-92-0) -

1 - Identical [M6-5-6](#page-92-0) -

1 - Identical [M6-6-1](#page-94-0) -

1 - Identical [M6-6-2](#page-94-0) -

1 - Identical [M6-6-3](#page-94-0) -

— AUTOSAR CONFIDENTIAL —

4 - Rejected The goto statement

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A6-4-1](#page-88-1) Rule reformulated.

2 - Small differences [A6-5-2](#page-91-0) Additional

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

287 of 371

for the duration of the loop.

shall not have floating type.

type.

6-

>=.

or statement.

or expression.

6-

bool.

AUTOSAR AP Release 17-03

Example reworked.

note about floating types added. Rule

shall not be used, see: [A6-6-1.](#page-93-0) There can be more than one break in an iteration statement.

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

288 of 371

function.

AUTOSAR AP Release 17-03

approach does not

improve readability, maintainability and testability. A function can have multiple points of

[A7-1-1,](#page-95-1) [A7-1-2](#page-95-2) that concern constexpr and const

specifiers.

necessarily

exit.

4 - Rejected Single point of exit

4 - Rejected - Rule replaced with

2 - Small differences [A7-1-2](#page-95-2) Example extended.

1 - Identical [M7-1-2](#page-97-0) -

1 - Identical [M7-3-1](#page-108-0) -

1 - Identical [M7-3-2](#page-108-0) -

1 - Identical [M7-3-3](#page-108-0) -

1 - Identical [M7-3-4](#page-108-0) -

1 - Identical [M7-3-5](#page-108-0) -

1 - Identical [M7-3-6](#page-108-0) -

1 - Identical [M7-4-1](#page-109-0) -

1 - Identical [M7-4-2](#page-109-0) -

1 - Identical [M7-4-3](#page-109-0) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

1 - Identical [M7-5-1](#page-110-0) -

2 - Small differences [M7-5-2](#page-110-0) Added

3 - Significant differences [A7-5-2](#page-112-0) Rule reformulated

2 - Small differences [A7-5-1](#page-110-0) Obligation

1 - Identical [M8-0-1](#page-114-1) -

1 - Identical [M8-3-1](#page-115-0) -

1 - Identical [M8-4-2](#page-116-0) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A8-4-1](#page-115-1) Rationale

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

289 of 371

specify any default arguments.

the function.

to exist.

indirectly.

or const reference.

AUTOSAR AP Release 17-03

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

290 of 371

9-3-

AUTOSAR AP Release 17-03

int.

reformulated. Example reworked.

improved.

Example reworked.

changed. New rule introduced: [A9-6-](#page-127-1)

changed. New rule introduced: [A9-6-](#page-127-1)

[1.](#page-127-1)

[1.](#page-127-1)

so it applies to void return type functions. Example reworked so there is no throwing an exception of type

2 - Small differences [A8-4-2](#page-116-0) Rule reformulated

3 - Significant differences [A7-2-4](#page-107-0) Rule and rationale

1 - Identical [M8-4-4](#page-117-1) -

1 - Identical [M8-5-1](#page-117-0) -

1 - Identical [M8-5-2](#page-119-0) -

1 - Identical [M9-3-1](#page-124-1) -

1 - Identical [M9-3-3](#page-127-2) -

1 - Identical [M9-5-1](#page-127-0) -

1 - Identical [M9-6-1](#page-127-1) -

— AUTOSAR CONFIDENTIAL —

4 - Rejected - Permitted types

4 - Rejected - Permitted types

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A9-3-1](#page-124-1) Explanation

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

291 of 371

of more than one bit.

a diamond hierarchy.

AUTOSAR AP Release 17-03

[1.](#page-127-1)

changed. New rule introduced: [A9-6-](#page-127-1)

inheritance is not

covered by [A10-1-1](#page-129-1) and [A10-3-1](#page-132-0)

reformulated so the

specifier should be used instead of virtual keyword. Example reworked.

level changed to "Required". Rule reformulated to cover non-static class data

members. Rationale reformulated. Example reworked.

override

allowed.

4 - Rejected - Permitted types

4 - Rejected - Rule already

3 - Significant differences [A10-3-2](#page-133-0) Rule and rationale

1 - Identical [M10-1-1](#page-130-0) -

1 - Identical [M10-1-3](#page-130-0) -

1 - Identical [M10-2-1](#page-131-0) -

1 - Identical [M10-3-3](#page-137-0) -

1 - Identical [M11-0-1](#page-138-1) -

1 - Identical [M12-1-1](#page-143-0) -

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A12-1-1](#page-142-0) Obligation

2 - Small differences [A12-1-4](#page-146-0) Example reworked.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected - Multiple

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

292 of 371

which it is a member.

12-

12-

AUTOSAR AP Release 17-03

to cover move constructors, too. Rationale reformulated. Example reworked.

to cover move

operators and all

classes. Rationale reformulated. Example reworked.

to cover move constructors, too. Rationale reformulated. Example reworked.

ADL functionality is allowed. It is also used in STL for overloaded operators lookup in e.g. out streams, STL containers.

assignment

base

3 - Significant differences [A12-8-1](#page-154-0) Rule reformulated

3 - Significant differences [A12-8-6](#page-161-0) Rule reformulated

3 - Significant differences [A12-8-1](#page-154-0) Rule reformulated

4 - Rejected - Usage of the

1 - Identical [M14-5-2](#page-178-0) -

1 - Identical [M14-5-3](#page-178-0) -

1 - Identical [M14-6-1](#page-178-1) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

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

293 of 371

translation unit.

least once.

program ill-formed.

specialized.

AUTOSAR AP Release 17-03

ADL functionality is allowed. It is also used in STL for overloaded operators lookup in e.g. out streams, STL containers.

use all of the public methods of a class.

to explicitly state what is required. Example reworked.

reformulated. Example significantly reworked.

example significantly extended.

level changed, rule reformulated.

4 - Rejected - Usage of the

4 - Rejected - It is allowed to not

3 - Significant differences [A14-7-1](#page-178-2) Rule reformulated

3 - Small differences [A14-8-1](#page-180-0) Rule slightly

3 - Significant differences [A15-0-1](#page-185-0) Rule reformulated,

3 - Significant differences [A15-1-2](#page-201-0) Obligation

1 - Identical [M15-0-3](#page-203-0) -

1 - Identical [M15-1-1](#page-203-0) -

1 - Identical [M15-1-2](#page-203-0) -

1 - Identical [M15-1-3](#page-203-0) -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

1 - Identical [M14-7-3](#page-180-1) -

1 - Identical [M14-8-1](#page-180-0) -

1 - Identical [M15-3-1](#page-214-0) -

1 - Identical [M15-3-3](#page-222-0) -

1 - Identical [M15-3-4](#page-222-0) -

1 - Identical [M15-3-6](#page-224-1) -

1 - Identical [M15-3-7](#page-224-1) -

2 - Small differences [A15-3-3](#page-217-0) Obligation level

2 - Small differences [A15-3-5](#page-222-0) Possibility to catch

4 - Rejected - Dynamic exception

3 - Significant differences [A15-5-1](#page-233-0) Rule significantly

4-Rejected - Dynamic exception

2 - Small differences [A15-5-3](#page-237-0) Rationale and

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

294 of 371

AUTOSAR AP Release 17-03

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

1 - Identical [M16-0-1](#page-242-0) -

1 - Identical [M16-0-2](#page-242-0) -

4 - Rejected - The

4 - Rejected - The

1 - Identical [M16-0-5](#page-242-0) -

1 - Identical [M16-0-6](#page-242-0) -

1 - Identical [M16-0-7](#page-242-0) -

1 - Identical [M16-0-8](#page-242-0) -

1 - Identical [M16-1-1](#page-243-0) -

1 - Identical [M16-1-2](#page-243-0) -

4 - Rejected - The

4 - Rejected - The

1 - Identical [M16-2-3](#page-244-0) -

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

295 of 371

used.

AUTOSAR AP Release 17-03

rule replaced with global rule: [A16-0-](#page-240-1)

rule replaced with global rule: [A16-0-](#page-240-1)

rule replaced with global rule: [A16-0-](#page-240-1)

rule replaced with global rule: [A16-0-](#page-240-1)

[1.](#page-240-1)

[1.](#page-240-1)

[1.](#page-240-1)

[1.](#page-240-1)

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

296 of 371

not be used.

shall not be used.

file name.

file name.

16-6-

AUTOSAR AP Release 17-03

5.

4.

MISRA Rule 16-2-

level changed to

Merged with MISRA Rule 16-2-

forms allowed by the C++ Language Standard; No need for a new rule.

directive shall not be used, see: [A16-](#page-248-0)

replaced with [A17-](#page-249-0) [0-2](#page-249-0) saying that all code shall conform

AUTOSAR C++14 Coding Guidelines.

alternatives added into rationale.

[7-1.](#page-248-0)

to

"Required".

2 - Small differences [A16-2-1](#page-244-0) Merged with

4 - Rejected - These are the only

4 - Rejected - The #pragma

2 - Small differences [A17-0-1](#page-248-2) Example extended.

4 - Rejected - The rule

2 - Small differences [A18-0-1](#page-252-1) Rule reformulated.

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A18-0-2](#page-252-1) Compliant

2 - Small differences [A16-2-1](#page-244-0) Obligation

1 - Identical [M16-3-1](#page-246-0) -

1 - Identical [M16-3-2](#page-246-0) -

1 - Identical [M17-0-2](#page-249-0) -

1 - Identical [M17-0-3](#page-249-0) -

1 - Identical [M17-0-5](#page-249-1) -

— AUTOSAR CONFIDENTIAL —

1 - Identical [M18-0-3](#page-252-2) -

1 - Identical [M18-0-4](#page-252-2) -

1 - Identical [M18-0-5](#page-252-2) -

1 - Identical [M18-2-1](#page-257-0) -

1 - Identical [M18-7-1](#page-267-0) -

1 - Identical [M19-3-1](#page-271-1) -

1 - Identical [M27-0-1](#page-273-1) -

**Table A.1: MISRA C++**

The following table demonstrates the traceability to High Integrity C++ Coding Standard Version 4.0 [\[8\]](#page-276-4). This is not considered as a reproduction, but a mean to compare the

This document complies with the conditions of use of HIC++ v4.0, as any rule in this

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M0-1-1](#page-17-2)

2 - Small differences [M0-1-9](#page-20-0)

2 - Small differences [M4-5-1](#page-51-1)

document that is based on HIC++ v4.0 refers to the related HIC++ v4.0 rule.

**HIC++ Rule: Relation type: Related**

1.3.2 Do not use the register keyword. 2 - Small differences [A7-1-4](#page-98-0)

4 - Rejected - Dynamic heap

**rule:**

2 - Small differences [A1-1-1](#page-25-1) Specified that the

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

18-0-3 (Required) The library functions abort, exit, getenv and system from library <cstdlib> shall not be used.

18-0-4 (Required) The time handling functions of library <ctime> shall not be

18-0-5 (Required) The unbounded functions of library <cstring> shall not

18-2-1 (Required) The macro offsetof

18-4-1 (Required) Dynamic heap memory allocation shall not be used.

18-7-1 (Required) The signal handling facilities of <csignal> shall not be used.

19-3-1 (Required) The error indicator

0-1 (Required) The stream input/output library <cstdio> shall not be used.

<span id="page-296-0"></span>**A.2 Traceability to HIC++ v4.0**

1.1.1 Ensure that code complies with the 2011 ISO C++ Language Standard.

1.2.1 Ensure that all statements are

1.2.2 Ensure that no expression or

1.3.1 Do not use the increment operator (++) on a variable of type bool

sub-expression is redundant.

errno shall not be used.

two standards.

reachable.

297 of 371

used.

be used.

27-

shall not be used.

AUTOSAR AP Release 17-03

memory allocation usage is allowed conditionally, see: [A18-5-1,](#page-258-1) [A18-5-2,](#page-260-0)

[A18-5-3.](#page-263-0)

**Comment:**

14882:2014

code shall conform to ISO/IEC

2.2.1 Do not use digraphs or trigraphs. 2 - Small differences [A2-5-1,](#page-30-0) [A2-](#page-30-1)

2.3.2 Do not comment out code. 2 - Small differences [A2-8-2](#page-32-0)

3.1.1 Do not hide declarations. 2 - Small differences [A2-11-1](#page-35-1)

2 - Small differences [A18-0-1](#page-252-1)

2 - Small differences [A15-4-1](#page-224-0)

2 - Small differences [A2-8-4](#page-34-0)

2 - Small differences [M2-10-1](#page-35-1)

2 - Small differences [A2-14-2](#page-41-0)

2 - Small differences [M2-13-2](#page-41-0)

2 - Small differences [A4-10-1](#page-56-0)

2 - Small differences [M3-1-2](#page-44-0)

2 - Small differences [M7-5-1](#page-110-0)

2 - Small differences [M7-5-2](#page-110-0)

2 - Small differences [A3-9-1,](#page-50-1)

3.4.3 Use RAII for resources. 4 - Rejected AUTOSAR C++

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A1-1-1,](#page-25-1) [A18-](#page-255-0)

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

298 of 371

storage duration.

AUTOSAR AP Release 17-03

Coding Guidelines does not introduce rules related to coding style or

POD type objects

Coding Guidelines does not define rules for coding patterns. Note that usage of RAII is recommended, see: [A15-1-4.](#page-205-0)

only.

naming convention.

[1-3,](#page-255-0) [A18-9-1](#page-267-0)

4 - Rejected AUTOSAR C++

[6-1](#page-30-1)

3 - Significant differences [A3-3-2](#page-47-0) Limited to non-

[M3-9-3,](#page-51-2) [M5-](#page-64-0) [0-15,](#page-64-0) [M5-0-](#page-66-1) [21,](#page-66-1) [M9-5-1,](#page-127-0) [M18-2-1](#page-257-0)

2 - Small differences [M5-2-12](#page-82-1)

2 - Small differences [M2-13-2](#page-41-0)

2 - Small differences [A4-7-1,](#page-54-0) [M5-](#page-60-0)

2 - Small differences [A4-7-1,](#page-54-0) [M5-](#page-60-0)

2 - Small differences [A5-1-1](#page-66-0)

2 - Small differences [A5-0-1](#page-57-1)

2 - Small differences [A5-1-2](#page-68-0)

2 - Small differences [A5-1-3](#page-69-0)

2 - Small differences [A5-2-5](#page-79-0)

2 - Small differences [A7-5-2](#page-112-0)

2 - Small differences [M5-3-2](#page-82-0)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A5-3-1,](#page-82-0) [M5-](#page-82-0)

2 - Small differences [A5-](#page-57-1)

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

299 of 371

conversion.

expression.

floating point type.

standard library functions.

literal values in code.

in a lambda.

expression.

condition\_variable::wait.

of a valid object.

AUTOSAR AP Release 17-03

are related: [M5-0-](#page-60-0) [3,](#page-60-0) [M5-0-5,](#page-60-0) [M5-0-6,](#page-60-0)

The condition\_variable::wait is not yet covered, this will be addressed in future when C++ libraries are analyzed.

new and delete shall not be used explicitly, see:

[A18-5-2.](#page-260-0)

[M5-0-7,](#page-60-0)

[0-4,](#page-60-0) [M5-0-6,](#page-60-0) [M5-0-9](#page-61-0)

[0-1,](#page-57-1) [M5-2-1,](#page-74-0) [M5-2-10,](#page-79-0)

[3-4,](#page-82-0) [M5-14-1](#page-85-1)

2 - Small differences [A18-5-1](#page-258-1) Note that operators

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[0-6](#page-60-0)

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

300 of 371

to the next label.

from the default label.

AUTOSAR AP Release 17-03

new and delete shall not be used explicitly, see:

an expression to an enumeration type, but an expression shall have a value that corresponds to an enumerator of the enumeration, see: [A7-2-1.](#page-103-0)

Note that the dynamic\_cast is unsuitable for use with real-time

systems.

[A18-5-2.](#page-260-0)

2 - Small differences [A18-5-3](#page-263-0) Note that operators

[2-2,](#page-76-0) [A5-2-3,](#page-77-0) [A5-2-4](#page-78-0)

[2-3,](#page-74-0) [A5-2-1](#page-74-0)

4 - Rejected It is allowed to cast

2 - Small differences [A5-2-1,](#page-74-0) [A5-](#page-76-0)

3 - Small differences [M5-2-2,](#page-74-0) [M5-](#page-74-0)

2 - Small differences [A5-5-1](#page-83-0)

2 - Small differences [M5-0-21](#page-66-1)

2 - Small differences [M6-2-2](#page-87-2)

2 - Small differences [A5-10-1](#page-85-0)

2 - Small differences [A5-16-1](#page-86-0)

2 - Small differences [M6-4-2](#page-88-1)

2 - Small differences [M6-4-5](#page-88-1)

2 - Small differences [A6-4-1](#page-88-1)

2 - Small differences [A6-5-1](#page-90-0)

2 - Small differences [A6-5-2](#page-91-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M6-3-1,](#page-88-0) [M6-](#page-88-1)

[4-1](#page-88-1)

2 - Small differences [M6-5-3](#page-92-0)

2 - Small differences [M6-6-1](#page-94-0)

2 - Small differences [A8-4-2](#page-116-0)

2 - Small differences [M3-4-1](#page-50-0)

2 - Small differences [A7-1-7](#page-101-0)

2 - Small differences [A7-1-8](#page-102-0)

2 - Small differences [A7-1-3](#page-97-0)

2 - Small differences [A8-2-1](#page-114-2)

3 - Significant differences [A7-1-5](#page-99-0) The

7.1.5 Do not inline large functions. 4 - Rejected Code metrics are

— AUTOSAR CONFIDENTIAL —

7.1.2 Use const whenever possible. 2 - Small differences [A7-1-1,](#page-95-1) [A7-](#page-95-2)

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

301 of 371

AUTOSAR AP Release 17-03

loop.

alter a control or counter variable within condition or statement of a

not covered by AUTOSAR C++ Coding Guidelines.

Coding Guidelines forces to use typedefs for built-in numerical types.

rule is formulated

type conversion return type of lambda expression needs to be specified explicitly, see: [A5-1-6.](#page-72-0)

differently.

3 - Significant differences [M6-5-3](#page-92-0) It is prohibited to

[1-2](#page-95-2)

3 - Significant differences [A3-9-1](#page-50-1) AUTOSAR C++

4 - Rejected To avoid implicit

2 - Small differences [A7-2-2](#page-104-0)

2 - Small differences [A7-2-4](#page-107-0)

2 - Small differences [A3-1-1,](#page-43-1) [M3-](#page-45-0)

2 - Small differences [A3-1-1,](#page-43-1) [M3-](#page-45-0)

2 - Small differences [M3-9-1](#page-50-1)

2 - Small differences [A18-1-5](#page-256-0)

— AUTOSAR CONFIDENTIAL —

[2-2](#page-45-0)

[2-4](#page-45-0)

3 - Significant differences [A5-0-3](#page-64-0) At most two levels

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

302 of 371

7.3.1 Do not use using directives. 2 - Small differences [M7-3-4](#page-108-0)

7.5.1 Do not use the asm declaration. 2 - Small differences [A7-4-1](#page-108-1)

store all enumerators.

in the main source file.

single header file.

pointer indirection.

AUTOSAR AP Release 17-03

to use the static\_assert instead of #error

directive.

3 - Significant differences [A16-6-1](#page-247-0) It is recommended

2 - Small differences [A13-3-1,](#page-172-0)

2 - Small differences [M8-5-1,](#page-117-0)

2 - Small differences [M8-5-2](#page-119-0)

2 - Small differences [M9-3-3](#page-127-2)

2 - Small differences [M8-3-1](#page-115-0)

2 - Small differences [A10-3-3](#page-135-0)

2 - Small differences [A9-6-1](#page-127-1)

2 - Small differences [A10-3-2](#page-133-0)

2 - Small differences [M11-0-1](#page-138-1)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M9-3-1,](#page-124-1) [A9-](#page-124-1)

3 - Significant differences [A9-3-1](#page-124-1) It

[3-1](#page-124-1)

3 - Significant differences [A10-1-1](#page-129-1) Inheritance

2 - Small differences [A10-1-1](#page-129-1) Note that

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[A18-9-3](#page-270-0)

[A12-8-3](#page-157-0)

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

11.2.1 Do not use friend declarations. 2 - Small differences [A11-3-1](#page-141-0)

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

303 of 371

explicit disambiguation.

overriding a virtual function.

AUTOSAR AP Release 17-03

default arguments is allowed with some restrictions, see e.g. [M8-3-1.](#page-115-0)

is allowed to return non-const handles to static data.

from more than one base class is

the definition of an interface changed, see: [Interface-](#page-368-3)

prohibited.

[Class](#page-368-3).

3 - Significant differences [A12-1-4](#page-146-0)

2 - Small differences [M12-1-1](#page-143-0)

2 - Small differences [A12-1-1](#page-142-0)

2 - Small differences [A8-5-1](#page-117-0)

3 - Significant differences [A12-0-1](#page-141-2)

2 - Small differences [A12-7-1](#page-152-0)

2 - Small differences [A12-8-1](#page-154-0)

2 - Small differences [A12-8-1](#page-154-0)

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

defined conversions.

operator new and delete.

non-static data members.

the same non static member.

reduce code duplication.

classes.

objects.

operator.

constructor.

304 of 371

as a base class.

constructed.

AUTOSAR AP Release 17-03

a base class shall be public virtual, public override or

protected non-virtual.

and

for a new rule.

member initializer list in one class is

principle; There is no need for a new

Coding Guidelines

additional functions to be noexcept.

requires

not allowed.

design

rule.

3 - Significant differences [A12-4-1](#page-148-0) Destructor of

4 - Rejected There is no need

2 - Significant differences [A12-1-2](#page-143-0) Using both NSDMI

4 - Rejected Non-generic

3 - Significant differences [A15-5-1](#page-233-0) AUTOSAR C++

2 - Small differences [A12-8-2](#page-155-0)

2 - Small differences [A12-8-7](#page-164-0)

2 - Small differences [M7-3-5](#page-108-0)

2 - Small differences [M5-2-11,](#page-79-0)

2 - Small differences [A13-5-1](#page-173-0)

2 - Small differences [M14-7-3](#page-180-1)

2 - Small differences [M14-8-1](#page-180-0)

4 - Rejected

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A13-](#page-169-0)

3 - Significant differences [A12-8-6](#page-161-0) AUTOSAR C++

3 - Significant differences [A13-3-1](#page-172-0) A function taking

[M5-3-3](#page-82-0)

4 - Rejected Non-generic

4 - Rejected Non-generic

3 - Significant differences [A8-4-1](#page-115-1) AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[2-1,](#page-169-0) [A13-2-](#page-170-0) [2,](#page-170-0) [A13-2-3](#page-171-0)

12.5.6 Use an atomic, non-throwing swap operation to implement the copy and move assignment operators.

12.5.7 Declare assignment operators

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

const and non-const versions.

all other related operators.

than an ellipsis.

with other templates.

instantiated template.

305 of 371

with the ref-qualifier &.

or define it =delete.

called.

other members.

special semantics.

the built-in counterparts.

AUTOSAR AP Release 17-03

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

4 - Rejected

17.1.1 Do not use std::vector<bool>. 2 - Small differences [A18-1-2](#page-254-0)

2 - Small differences [A15-1-1](#page-200-0)

2 - Small differences [A15-5-1](#page-233-0)

2 - Small differences [M15-3-3](#page-222-0)

2 - Small differences [A15-5-2,](#page-236-0)

2 - Small differences [A17-1-1](#page-250-0)

2 - Small differences [A18-9-3](#page-270-0)

2 - Small differences [A18-9-2](#page-268-0)

2 - Small differences [A18-9-4](#page-270-1)

— AUTOSAR CONFIDENTIAL —

[A15-5-3](#page-237-0)

3 - Significant differences [A16-2-1](#page-244-0) Path specifier /is

4 - Rejected The rule defines a

4 - Rejected There shall be

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

3 - Significant differences [A16-0-1](#page-240-1) Conditional

15.1.1 Only use instances of

15.2.1 Do not throw an exception from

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

result in a call to std::terminate.

std::exception for exceptions.

a destructor.

guards.

directives.

for all other headers.

for compilation.

Library.

306 of 371

universal references.

argument to std::forward.

function try block.

AUTOSAR AP Release 17-03

and unconditional file inclusion is

allowed to specify a path relative to path passed to the

coding style.

these are the only forms allowed by the C++ Language Standard. No need for a new rule.

no unused include directives, however all needed headers shall be included explicitly. See: [A16-2-2,](#page-244-1) [A16-2-3.](#page-245-0)

allowed.

compiler.

Anyway,

17.3.4 Do not create smart pointers of

17.3.5 Do not create an rvalue

17.4.1 Use const container calls when result is immediately converted to a

17.4.2 Use API calls that construct

17.5.1 Do not ignore the result of std::remove, std::remove\_if or

18.1.1 Do not use platform specific

18.2.1 Use high\_integrity::thread in

reference of std::array.

const iterator.

std::unique.

multi-threading facilities.

place of std::thread.

307 of 371

objects in place.

array type.

AUTOSAR AP Release 17-03

concerns std::shared\_ptr, because std::unique\_ptr provides partial specialization for

array types.

reference.

reference.

saying that passing std::array by rvalue reference would be less efficient than passing it by

However, usage depends on the case, and it should be allowed to pass std::array by rvalue

[2](#page-260-0) prohibits explicit calls to new and delete operators, std::make\_shared, std::make\_unique and similar constructions are recommended.

chapter is not yet covered, this will be addressed in

high\_integrity::thread is not part of the C++ Language

future.

Standard.

hint

3 - Significant differences [A18-1-4](#page-255-1) This especially

4 - Rejected The rule is only a

2 - Small differences [A23-0-1](#page-271-3)

2 - Small differences [A0-1-2](#page-19-0)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A18-5-2](#page-260-0) [A18-5-](#page-260-0)

5 - Not yet analyzed The "Concurrency"

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected The

18.2.2 Synchronize access to data shared between threads using a single

18.2.3 Do not share volatile data

18.2.4 Use std::call\_once rather than the Double-Checked Locking pattern.

18.3.1 Within the scope of a lock, ensure that no static path results in a

18.3.2 Ensure that order of nesting of

18.3.3 Do not use

18.3.4 Only use std::unique\_lock when std::lock\_guard cannot be used.

18.3.5 Do not access the members of

locks in a project forms a DAG.

lock of the same mutex.

std::recursive\_mutex.

std::mutex directly.

308 of 371

lock.

between threads.

AUTOSAR AP Release 17-03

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

— AUTOSAR CONFIDENTIAL —

**Table A.2: HIC++ v4.0**

The following table demonstrates the traceability to Joint Strike Fighter Air Vehicle C++ Coding Standard [\[7\]](#page-276-3). This is not considered as a reproduction, but a mean to compare

5 - Not yet analyzed

2 - Small differences [A1-1-1](#page-25-1)

2 - Small differences [A2-2-1](#page-29-1)

2 - Small differences [A2-6-1](#page-30-1)

2 - Small differences [M2-13-4](#page-41-0)

2 - Small differences [M0-3-1](#page-22-1)

2 - Small differences [M19-3-1](#page-271-1)

2 - Small differences [M18-2-1](#page-257-0)

2 - Small differences [A18-0-3](#page-252-2)

2 - Small differences [M17-0-5](#page-249-1)

— AUTOSAR CONFIDENTIAL —

Note that the copyright of JSF-AV 2005 allows an unlimited distribution anyway.

**JSF Rule: Relation type: Related**

AV Rule 11 Trigraphs will not be used. 2 - Small differences [A2-5-1](#page-30-0)

18.4.1 Do not use std::condition\_variable\_any on

<span id="page-308-0"></span>**A.3 Traceability to JSF**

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

character set will be used. [...].

the two standards.

not be used [...].

letters.

programming).

SEAL 1) code.

309 of 371

shall not be used.

a std::mutex

AUTOSAR AP Release 17-03

chapter is not yet covered, this will be addressed in

future.

**Comment:**

type only, [A2-14-3.](#page-42-0)

5 - Not yet analyzed The "Concurrency"

**rule:**

4 - Rejected Agreed for wchar\_t

4 - Rejected JSF-specific rule.

2 - Small differences [M18-7-1](#page-267-0)

2 - Small differences [M27-0-1](#page-273-1)

2 - Small differences [A18-0-2](#page-252-1)

2 - Small differences [M18-0-3](#page-252-2)

2 - Small differences [M18-0-4](#page-252-2)

2 - Small differences [A16-0-1](#page-240-1)

2 - Small differences [A16-0-1,](#page-240-1)

2 - Small differences [A16-0-1](#page-240-1)

2 - Small differences [A16-0-1](#page-240-1)

2 - Small differences [A16-0-1](#page-240-1)

2 - Small differences [A16-0-1](#page-240-1)

2 - Small differences [A16-0-1](#page-240-1)

2 - Small differences [A3-3-1](#page-46-0)

— AUTOSAR CONFIDENTIAL —

4 - Rejected Including

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

files using quotes is also possible.

[M16-2-3](#page-244-0)

AV Rule 21 The signal handling facilities of <signal.h> shall not be

AV Rule 22 The input /output library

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

<stdio.h> shall not be used.

<stdlib.h> shall not be used.

<time.h> shall not be used.

shall not be used.

#include.

not be used.

used instead.

specify constant values.

include header (\*.h) files.

include header files.

310 of 371

file.

used.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

AV Rule 43 Tabs should be avoided. 4 - Rejected Coding style is not

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M16-2-3](#page-244-0)

2 - Small differences [M3-2-4,](#page-45-0) [A3-](#page-46-0)

2 - Small differences [M3-2-4,](#page-45-0) [A3-](#page-46-0)

[3-1](#page-46-0)

[3-1](#page-46-0)

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

4 - Rejected Coding style is not

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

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

AV Rule 35 A header file will contain a mechanism that prevents multiple

AV Rule 36 Compilation dependencies should be minimized when possible.

AV Rule 37 Header (include) files should include only those header files that are required for them to successfully compile. Files that are only used by the associated .cpp file should be placed in the .cpp file - not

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

inclusions of itself.

the .h file.

forward declarations.

or function definitions.

a separate line.

characters.

311 of 371

types, and templates used.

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

312 of 371

letter "n" with the letter "h".

lowercase.

AUTOSAR AP Release 17-03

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

3 - Significant differences [A3-1-2](#page-44-1)

2 - Small differences [A16-2-1](#page-244-0)

2 - Small differences [A3-1-3](#page-44-0)

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M6-3-1](#page-88-0)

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

313 of 371

braces form an empty block.

before and after the block.

before the private section).

last argument).

specifier.

AUTOSAR AP Release 17-03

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

3 - Significant differences [A11-0-2](#page-139-0)

3 - Significant differences [A11-0-1](#page-138-1)

2 - Small differences [M11-0-1](#page-138-1)

— AUTOSAR CONFIDENTIAL —

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M9-3-3](#page-127-2)

2 - Small differences [M12-1-1](#page-143-0)

2 - Small differences [A12-6-1](#page-150-0)

2 - Small differences [A8-5-1](#page-117-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected Friend declarations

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

AV Rule 77 A copy constructor shall copy all data members and bases that affect the class invariant (a data element representing a cache, for example, would not need to be copied).

items or nontrivial destructors.

begins or after its lifetime ends.

or any of its constructors.

accessible operation.

body of a constructor.

the class.

314 of 371

shall be explicitly disallowed.

const.

reasons.

initialized.

AUTOSAR AP Release 17-03

are prohibited, see:

[A11-3-1.](#page-141-0)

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

3 - Significant differences [A10-1-1](#page-129-1)

2 - Small differences [M10-1-3](#page-130-0)

4 - Rejected Virtual inheritance

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

should not be used, see: [M10-1-1.](#page-130-0)

2 - Small differences [A12-4-1](#page-148-0)

2 - Small differences [A12-8-5](#page-160-0)

AV Rule 77.1 A copy constructor shall copy all data members and bases that affect the class invariant (a data element representing a cache, for example, would not need to be copied).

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

AV Rule 88.1 A stateful virtual base shall be explicitly declared in each

AV Rule 89 A base class shall not be both virtual and non-virtual in the same

AV Rule 90 Heavily used interfaces should be minimal, general

AV Rule 91 Public inheritance will be used to implement "is-a" relationships.

based on abstract classes.

one protected implementation.

derived class that accesses it.

destructor.

destructor.

reasonable semantics.

conventional manner.

terms of the other.

concepts.

hierarchy.

315 of 371

and abstract.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A10-2-1](#page-131-0)

2 - Small differences [M8-3-1](#page-115-0)

2 - Small differences [M5-2-12](#page-82-1)

2 - Small differences [M7-3-1](#page-108-0)

3 - Significant differences [M7-3-4,](#page-108-0) [M7-](#page-108-0)

[3-6](#page-108-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

AV Rule 92 A subtype (publicly derived classes) will conform to the following guidelines with respect to all classes involved in the polymorphic assignment of different subclass instances to the same variable or parameter during the execution of the system: (1) Preconditions of derived methods must be at least as weak as the preconditions of the methods they override. (2) Postconditions of derived methods must be at least as strong as the postconditions of the methods they override. In other words, subclass methods must expect less and deliver more than the base class methods they override. This rule implies that subtypes will conform to the Liskov

Substitution Principle.

public inheritance.

derived class.

should be used.

some namespace.

arguments.

316 of 371

AV Rule 93 "has-a" or "is-implementedin-terms-of" relationships will be modeled through membership or non-

AV Rule 94 An inherited nonvirtual function shall not be redefined in a

AV Rule 95 An inherited default parameter shall never be redefined.

AV Rule 97 Arrays shall not be used in interfaces. Instead, the Array class

AV Rule 97.1 Neither operand of an equality operator (== or !=) shall be a pointer to a virtual member function.

AV Rule 98 Every nonlocal name, except main(), should be placed in

AV Rule 99 Namespaces will not be nested more than two levels deep.

AV Rule 100 Elements from a namespace should be selected as follows: (a) using declaration or explicit qualification for few (approximately five) names, (b) using directive for many names.

AV Rule 101 Templates shall be reviewed as follows: (1) with respect to the template in isolation considering assumptions or requirements placed on its arguments, (2) with respect to all functions instantiated by actual AUTOSAR AP Release 17-03

To be discussed.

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

2 - Small differences [M3-1-2](#page-44-0)

2 - Small differences [A8-4-1](#page-115-1)

2 - Small differences [M7-5-2](#page-110-0)

2 - Small differences [A8-4-2](#page-116-0)

2 - Small differences [A8-4-2](#page-116-0)

4 - Rejected Code metrics are

4 - Rejected Multiple points of

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

not covered by AUTOSAR C++ Coding Guidelines.

exit are permitted by AUTOSAR C++ Coding Guidelines.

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

AV Rule 111 A function shall not return a pointer or reference to a non-static

AV Rule 112 Function return values should not

AV Rule 113 Functions will have a

AV Rule 114 All exit points of valuereturning functions shall be through

AV Rule 115 If a function returns error information, then that error information

AV Rule 116 Small, concrete-type arguments (two or three words in size) should be passed by value if changes made to formal parameters should not be reflected in the calling function.

AV Rule 117 Arguments should be passed by reference if NULL values

instantiations.

dependence

minimized.

appropriate.

local object.

single exit point.

return statements.

will be tested.

are not possible.

317 of 371

used.

declared at file scope.

intended to be inlined.

7 arguments will not be used.

obscure resource ownership.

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

2 - Small differences [A2-8-2](#page-32-0)

3 - Significant differences [A2-8-3](#page-33-0)

4 - Rejected

2 - Small differences [A7-5-2](#page-112-0)

4 - Rejected Code metrics are

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

not covered by AUTOSAR C++ Coding Guidelines.

AV Rule 117.1 An object should be passed as const T& if the function should not change the value of the

AV Rule 117.2 An object should be passed as T& if the function may

AV Rule 118 Arguments should be passed via pointers if NULL values are

AV Rule 118.1 An object should be passed as const T\* if its value should

AV Rule 118.2 An object should be passed as T\* if its value may be

AV Rule 119 Functions shall not call themselves, either directly or indirectly (i.e. recursion shall not be allowed).

AV Rule 120 Overloaded operations or methods should form families that use the same semantics, share the same name, have the same purpose, and that are differentiated by formal

AV Rule 121 Only functions with 1 or 2 statements should be considered

AV Rule 122 Trivial accessor and mutator functions should be inlined.

AV Rule 123 The number of accessor and mutator functions should be

AV Rule 124 Trivial forwarding

AV Rule 125 Unnecessary temporary

AV Rule 126 Only valid C++ style

AV Rule 127 Code that is not used (commented out) shall be deleted.

AV Rule 128 Comments that document actions or sources (e.g. tables, figures, paragraphs, etc.) outside of the file being documented will not be allowed.

AV Rule 129 Comments in header files should describe the externally visible behavior of the functions or classes

functions should be inlined.

objects should be avoided.

comments (//) shall be used.

being documented.

318 of 371

candidates for inline functions.

change the value of the object.

object.

possible.

modified.

parameters.

minimized.

not be modified.

4 - Rejected

4 - Rejected

4 - Rejected

4 - Rejected

3 - Significant differences [A2-8-3](#page-33-0)

2 - Small differences [A2-11-1](#page-35-1)

2 - Small differences [M3-4-1](#page-50-0)

3 - Significant differences [A3-3-1](#page-46-0)

2 - Small differences [M3-3-2](#page-49-0)

2 - Small differences [M3-2-3](#page-45-0)

2 - Small differences [A7-1-4](#page-98-0)

2 - Small differences [M8-5-1](#page-117-0)

2 - Small differences [M3-4-1](#page-50-0)

2 - Small differences [M8-5-2](#page-119-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

AV Rule 130 The purpose of every line of executable code should be explained by a comment, although one comment may describe more than one

AV Rule 131 One should avoid stating in comments what is better stated in code (i.e. do not simply repeat what

AV Rule 132 Each variable declaration, typedef, enumeration value, and structure member will be commented.

AV Rule 133 Every source file will be documented with an introductory comment that provides information on the file name, its contents, and any program-required information (e.g. legal statements,

AV Rule 134 Assumptions (limitations) made by functions should be documented in the

AV Rule 135 Identifiers in an inner scope shall not use the same name as an identifier in an outer scope, and

AV Rule 136 Declarations should be at

AV Rule 137 All declarations at file scope should be static where possible.

AV Rule 138 Identifiers shall not simultaneously have both internal and external linkage in the same translation

AV Rule 139 External objects will not be declared in more than one file.

AV Rule 140 The register storage class

AV Rule 141 A class, structure, or enumeration will not be declared in the

AV Rule 142 All variables shall be

AV Rule 143 Variables will not be introduced until they can be initialized

AV Rule 144 Braces shall be used to indicate and match the structure in the non-zero initialization of arrays and

copyright information, etc).

therefore hide that identifier.

the smallest feasible scope.

specifier shall not be used.

definition of its type.

initialized before use.

with meaningful values.

structures.

319 of 371

function's preamble.

unit.

line of code.

is in the code).

2 - Small differences [A7-2-4](#page-107-0)

2 - Small differences [A0-4-1](#page-23-0)

2 - Small differences [M3-9-3](#page-51-2)

2 - Small differences [M2-13-2](#page-41-0)

2 - Small differences [A5-1-1](#page-66-0)

2 - Small differences [A9-6-1](#page-127-1)

2 - Small differences [M5-14-1](#page-85-1)

2 - Small differences [M5-2-1](#page-74-0)

2 - Small differences [M5-2-11,](#page-79-0)

2 - Small differences [M6-2-1](#page-87-2)

[M5-3-3](#page-82-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

AV Rule 153 Unions shall not be used. 2 - Small differences [M9-5-1](#page-127-0)

AV Rule 145 In an enumerator list, the "=" construct shall not be used to explicitly initialize members other than the first, unless all items are explicitly

AV Rule 146 Floating point implementations shall comply with a defined floating point standard. The standard that will be

AV Rule 147 The underlying bit representations of floating point numbers shall not be used in any way by the programmer.

AV Rule 148 Enumeration types shall be used instead of integer types (and constants) to select from a limited

AV Rule 149 Octal constants (other

AV Rule 150 Hexadecimal constants will be represented using all uppercase

AV Rule 151 Numeric values in code will not be used; symbolic values will

AV Rule 151.1 A string literal shall not

AV Rule 152 Multiple variable declarations shall not be allowed on the same line.

AV Rule 154 Bit-fields shall have explicitly unsigned integral or enumeration types only.

AV Rule 155 Bit-fields will not be used to pack data into a word for the sole

AV Rule 156 All the members of a structure (or class) shall be named and shall only be accessed via their names.

AV Rule 157 The right hand operand of a && or ||operator shall not contain side

AV Rule 158 The operands of a logical && or ||shall be parenthesized if the operands contain binary operators.

AV Rule 159 Operators ||, &&, and unary & shall not be overloaded.

AV Rule 160 An assignment expression shall be used only as the expression in an expression statement.

purpose of saving space.

than zero) shall not be used.

used is the ANSI/IEEE Std 754

initialized.

series of choices.

be used instead.

be modified.

effects.

320 of 371

letters.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

2 - Small differences [M5-8-1](#page-84-0)

2 - Small differences [M5-3-2](#page-82-0)

2 - Small differences [M5-3-4](#page-82-0)

3 - Significant differences [A0-4-2](#page-24-0)

2 - Small differences [M5-18-1](#page-86-2)

3 - Significant differences [A5-0-3](#page-64-0)

3 - Significant differences [A5-0-3](#page-64-0)

2 - Small differences [M5-0-18](#page-64-0)

2 - Small differences [M7-5-2](#page-110-0)

4 - Rejected Only nullptr

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

constant shall be used, see: [A4-10-](#page-56-0)

[1.](#page-56-0)

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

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

AV Rule 171 Relational operators shall not be applied to pointer types except where both operands are of the same type and point to: (a) the same object, (b) the same function, (c) members of the same object, or (d) elements of the same array (including one past the end

AV Rule 173 The address of an object with automatic storage shall not be assigned to an object which persists after the object has ceased to exist.

AV Rule 174 The null pointer shall not

AV Rule 175 A pointer shall not be compared to NULL or be assigned

AV Rule 176 A typedef will be used to simplify program syntax when

AV Rule 177 User-defined conversion

or comparison operations.

not be used.

negative value.

contain side effects.

taken into account.

of the same array).

be de-referenced.

NULL; use plain 0 instead.

declaring function pointers.

functions should be avoided.

321 of 371

not be used.

expression.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

2 - Small differences [M5-0-5](#page-60-0)

2 - Small differences [A5-2-2](#page-76-0)

2 - Small differences [M0-1-1](#page-17-2)

2 - Small differences [M0-1-9](#page-20-0)

3 - Significant differences [A6-6-1](#page-93-0)

2 - Small differences [A6-6-1](#page-93-0)

2 - Small differences [M6-4-5](#page-88-1)

2 - Small differences [M6-4-2](#page-88-1)

— AUTOSAR CONFIDENTIAL —

4 - Rejected The continue

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

statement usage is allowed within forloops, see: [M6-6-3.](#page-94-0)

AV Rule 178 Down casting (casting from base to derived class) shall only be allowed through one of the following mechanism: (a) Virtual functions that act like dynamic casts (most likely useful in relatively simple cases), (b) Use of the visitor (or similar) pattern (most likely useful in complicated

AV Rule 179 A pointer to a virtual base class shall not be converted to a

AV Rule 180 Implicit conversions that may result in a loss of information shall

AV Rule 181 Redundant explicit casts

AV Rule 182 Type casting from any type to or from pointers shall not be

AV Rule 183 Every possible measure should be taken to avoid type casting.

AV Rule 184 Floating point numbers shall not be converted to integers unless such a conversion is a specified algorithmic requirement or is necessary for a hardware interface.

Rule 185 C++ style casts (const\_cast, reinterpret\_cast, and static\_cast) shall be used instead of the traditional C-

AV Rule 186 There shall be no

AV Rule 187 All non-null statements shall potentially have a side-effect.

AV Rule 188 Labels will not be used,

AV Rule 189 The goto statement shall

AV Rule 190 The continue statement

AV Rule 191 The break statement shall not be used (except to terminate the

AV Rule 192 All if, else if constructs will contain either a final else clause or a comment indicating why a final else

cases of a switch statement).

clause is not necessary.

322 of 371

except in switch statements.

pointer to a derived class.

cases)

not be used.

used.

AV

style casts.

not be used.

shall not be used.

unreachable code.

will not be used.

2 - Small differences [M6-4-3,](#page-88-1) [M6-](#page-88-1)

2 - Small differences [M6-4-6](#page-88-1)

2 - Small differences [M6-4-7](#page-88-1)

2 - Small differences [A6-4-1](#page-88-1)

2 - Small differences [M6-5-2](#page-92-0)

3 - Significant differences [A6-5-2](#page-91-0)

2 - Small differences [M6-5-3](#page-92-0)

2 - Small differences [M6-2-2](#page-87-2)

2 - Small differences [M5-19-1,](#page-87-0)

2 - Small differences [A5-0-1](#page-57-1)

[A7-1-2](#page-95-2)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

[4-5](#page-88-1)

AV Rule 193 Every non-empty case clause in a switch statement shall be terminated with a break statement.

AV Rule 194 All switch statements that do not intend to test for every enumeration value shall contain a final

AV Rule 195 A switch expression will

AV Rule 196 Every switch statement will have at least two cases and a

AV Rule 197 Floating point variables shall not be used as loop counters.

AV Rule 198 The initialization expression in a for loop will perform no actions other than to initialize the value

AV Rule 199 The increment expression in a for loop will perform no action other than to change a single loop parameter

AV Rule 200 Null initialize or increment expressions in for loops will not be used; a while loop will be used instead.

AV Rule 201 Numeric variables being used within a for loop for iteration counting shall not be modified in the

AV Rule 202 Floating point variables shall not be tested for exact equality or

AV Rule 203 Evaluation of expressions shall not lead to overflow/underflow (unless required algorithmically and then should be heavily documented).

AV Rule 204 A single operation with side-effects shall only be used in the following contexts: 1. by itself 2. the right-hand side of an assignment 3. a condition 4. the only argument expression with a side-effect in a function call 5. condition of a loop 6. switch condition 7. single part of a

AV Rule 204.1 The value of an expression shall be the same under any order of evaluation that the

AV Rule 205 The volatile keyword shall not be used unless directly interfacing

not represent a Boolean value.

of a single for loop parameter.

to the next value for the loop.

default clause.

potential default.

body of the loop.

chained operation.

standard permits.

with hardware.

323 of 371

inequality.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A5-0-1](#page-57-1)

3 - Significant differences [M5-0-15](#page-64-0) Pointer arithmetic

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A18-5-3](#page-263-0)

2 - Small differences [A3-9-1](#page-50-1)

4 - Rejected C++

AV Rule 206 Allocation/deallocation from/to the free store (heap) shall not

AV Rule 207 Unencapsulated global

AV Rule 208 C++ exceptions shall not be used (i.e. throw, catch and try shall

AV Rule 209 The basic types of int, short, long, float and double shall not be used, but specificlength equivalents should be typedef'd accordingly for each compiler, and these type names used in the code.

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

occur after initialization.

data will be avoided.

not be used.)

endian

specifiers, etc.)

particular addresses.

in any special way.

shall not be done.

run-time errors.

324 of 371

expressions.

be used.

specifier.

AUTOSAR AP Release 17-03

exceptions may be used conditionally.

may be used for array indexing.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

**Table A.3: JSF**

The following table demonstrates the traceability to SEI CERT C++ Coding Standard [\[9\]](#page-276-5). This is not considered as a reproduction, but a mean to compare the two standards.

Note that the copyright of SEI CERT C++ Coding Standard allows an unlimited

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M7-5-2](#page-110-0)

2 - Small differences [M3-9-1](#page-50-1)

2 - Small differences [A8-4-1](#page-115-1)

2 - Small differences [A13-1-2,](#page-167-0)

2 - Small differences [A8-5-2](#page-119-0)

3 - Significant differences [A18-5-3,](#page-263-0)

**rule:**

[A17-0-1](#page-248-2)

[A18-5-4](#page-264-1)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

**Comment:**

**SEI CERT Rule: Relation type: Related**

3 - Significant differences [A1-1-2](#page-26-0)

AV Rule 218 Compiler warning levels will be set in compliance with project

AV Rule 219 All tests applied to a base class interface shall be applied to all derived class interfaces as well. If the derived class poses stronger postconditions/invariants, then the new postconditions /invariants shall be substituted in the derived class tests.

AV Rule 220 Structural coverage algorithms shall be applied against

AV Rule 221 Structural coverage of a class within an inheritance hierarchy containing virtual functions shall include testing every possible resolution for each set of identical

<span id="page-324-0"></span>**A.4 Traceability to SEI CERT C++**

policies.

flattened classes.

polymorphic references.

distribution anyway.

object.

variadic function.

same scope.

DCL55-

boundary.

325 of 371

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

appropriate storage durations.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

2 - Small differences [M7-3-3](#page-108-0)

2 - Small differences [M3-2-2](#page-45-0)

2 - Small differences [A5-0-2,](#page-61-0) [M6-](#page-87-2)

2 - Small differences [A5-0-1](#page-57-1)

3 - Significant differences [M5-3-4,](#page-82-0) [A5-](#page-82-0)

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

4 - Rejected Use

[2-1](#page-87-2)

4 - Rejected Use of

[3-1](#page-82-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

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

EXP46-C. Do not use a bitwise operator with a Boolean-like operand.

EXP47-C. Do not call va\_arg with an

EXP50-CPP. Do not depend on the order of evaluation for side effects.

EXP51-CPP. Do not delete an array through a pointer of the incorrect type.

EXP52-CPP. Do not rely on side effects

EXP53-CPP. Do not read uninitialized

EXP54-CPP. Do not access an object

in unevaluated operands.

outside of its lifetime.

memory.

326 of 371

argument of the incorrect type.

in selection statements.

initialization of static objects.

or deallocation functions.

standard namespaces.

file.

rule.

type.

data.

pointers.

temporary lifetime.

AUTOSAR AP Release 17-03

Coding Guidelines specifies more functions that need to be noexcept.

of bitwise operators

to following cases: [M5-0-10,](#page-61-0) [M5-0-20,](#page-66-1)

variable arguments are prohibited, see:

restricted

[M5-0-21.](#page-66-1)

[A8-4-1.](#page-115-1)

2 - Significant differences [A15-5-1](#page-233-0) AUTOSAR C++

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

2 - Small differences [A5-1-4](#page-69-1)

2 - Small differences [A12-8-3](#page-157-0)

2 - Small differences [A4-7-1](#page-54-0)

2 - Small differences [A5-5-1](#page-83-0)

2 - Small differences [M5-8-1](#page-84-0)

3 - Significant differences [A3-9-1](#page-50-1)

2 - Small differences [A7-2-1](#page-103-0)

3 - Significant differences [A5-2-5](#page-79-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M5-2-8,](#page-79-0) [M5-](#page-79-0)

2 - Small differences [A4-7-1,](#page-54-0) [M5-](#page-87-0)

3 - Significant differences [A4-7-1,](#page-54-0) [M5-](#page-64-0)

2 - Small differences [A5-2-3](#page-77-0)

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

INT33-C. Ensure that division and remainder operations do not result in

INT34-C. Do not shift an expression by a negative number of bits or by greater than or equal to the number of bits that

INT35-C. Use correct integer

INT36-C. Converting a pointer to

INT50-CPP. Do not cast to an out-of-

CTR50-CPP. Guarantee that container indices and iterators are within the

object's value representation.

in lost or misinterpreted data.

of a moved-from object.

operations do not wrap.

divide-by-zero errors.

exist in the operand.

integer or integer to pointer.

range enumeration value.

precisions.

valid range.

327 of 371

pointers to incomplete classes.

correct type to va\_start.

types and members.

EXP60-CPP.

objects.

overflow.

cv-unqualified type.

AUTOSAR AP Release 17-03

variable arguments are prohibited, see:

is prohibited, see:

[A8-4-1.](#page-115-1)

[M18-2-1.](#page-257-0)

4 - Rejected Use of

4 - Rejected Use of offsetof()

[19-1](#page-87-0)

[0-15](#page-64-0)

[2-9](#page-79-0)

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

CTR53-CPP. Use valid iterator ranges. 3 - Significant differences [M5-0-16,](#page-64-0)

3 - Significant differences [M5-0-16,](#page-64-0)

3 - Significant differences [M5-0-16,](#page-64-0)

3 - Significant differences [M5-0-16,](#page-64-0)

3 - Significant differences [A5-2-5](#page-79-0)

3 - Significant differences [M5-0-15](#page-64-0)

3 - Significant differences [M5-0-15](#page-64-0)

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

STR32-C. Do not pass a non-nullterminated character sequence to a library function that expects a string

STR34-C. Cast characters to unsigned char before converting to larger integer

STR37-C. Arguments to character-handling functions must be representable as an unsigned char.

STR38-C. Do not confuse narrow and wide character strings and functions.

STR51-CPP. Do not attempt to create

STR52-CPP. Use valid references, pointers, and iterators to reference

a std::string from a null pointer.

elements of a basic\_string.

objects should not be mutable.

not form invalid pointers.

scaled integer to a pointer.

elements of a container.

functions do not overflow.

would overflow.

objects.

predicate.

object.

ARR38-

string literals.

sizes.

328 of 371

AUTOSAR AP Release 17-03

[M5-0-17](#page-64-0)

[M5-0-17](#page-64-0)

[M5-0-17](#page-64-0)

[M5-0-17](#page-64-0)

4 - Rejected Use of C-style

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

arrays, apart from static constexpr

is prohibited. See:

members,

[A18-1-1.](#page-253-0)

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A15-](#page-188-0)

STR53-CPP. Range check element

MEM31-C. Free dynamically allocated memory when no longer needed.

MEM34-C. Only free memory allocated

MEM35-C. Allocate sufficient memory

Do not modify the alignment of objects

MEM50-CPP. Do not access freed

MEM51-CPP. Properly deallocate dynamically allocated resources.

Detect and handle memory allocation

MEM53-CPP. Explicitly construct and destruct objects when manually

MEM54-CPP. Provide placement new with properly aligned pointers to

Honor replacement dynamic storage

MEM56-CPP. Do not store an alreadyowned pointer value in an unrelated

MEM57-CPP. Avoid using default operator new for over-aligned types.

managing object lifetime.

sufficient storage capacity.

management requirements.

MEM55-CPP.

smart pointer.

329 of 371

access.

dynamically.

for an object.

MEM36-C.

memory.

MEM52-CPP.

errors.

by calling realloc().

AUTOSAR AP Release 17-03

of [A5-2-5.](#page-79-0)

[A18-5-1.](#page-258-1)

[A18-5-1.](#page-258-1)

operators

[A18-5-4.](#page-264-1)

malloc, calloc and realloc functions is prohibited, see:

malloc, calloc and realloc functions is prohibited, see:

memory allocation and deallocation

limited by [A18-5-2,](#page-260-0)

use of operators new and delete is

object lifetime also covered by [A18-5-](#page-258-1)

prohibited. Managing

[1,](#page-258-1) [A18-5-3.](#page-263-0)

3 - Significant differences [A5-2-5](#page-79-0) The specific case

4 - Rejected Use of

4 - Rejected Use of

3 - Significant differences [A18-5-3](#page-263-0) Use of

[0-2,](#page-188-0) [A15-2-](#page-211-0) [2,](#page-211-0) [A15-3-3,](#page-217-0) [A15-5-3](#page-237-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected [A18-5-2](#page-260-0) Explicit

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

3 - Small differences [M0-3-2,](#page-22-1)

2 - Small differences [A15-5-2,](#page-236-0)

2 - Small differences [M17-0-5](#page-249-1)

— AUTOSAR CONFIDENTIAL —

4 - Rejected Use of the errno

4 - Rejected Use of the errno

[A15-0-3](#page-191-0)

[A15-5-3](#page-237-0)

[A15-5-3](#page-237-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

is prohibited, see:

is prohibited, see:

[M19-3-1.](#page-271-1)

[M19-3-1.](#page-271-1)

2 - Small differences [A27-0-1](#page-273-1)

FIO50-CPP. Do not alternately input and output from a file stream without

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

ERR30-C. Set errno to zero before calling a library function known to set errno, and check errno only after the function returns a value indicating

ERR32-C. Do not rely on indeterminate

ERR33-C. Detect and handle standard

ERR50-CPP. Do not abruptly terminate

ERR52-CPP. Do not use setjmp() or

argument that has side effects.

FIO38-C. Do not copy a FILE object. 5 - Not yet analyzed

FIO46-C. Do not access a closed file. 5 - Not yet analyzed FIO47-C. Use valid format strings. 5 - Not yet analyzed

ERR51-CPP. Handle all exceptions. 2 - Small differences [A15-3-3,](#page-217-0)

an intervening positioning call.

no longer needed.

format strings.

when successful.

fgetws() failure.

longer needed.

failure.

values of errno.

library errors.

the program.

longjmp().

330 of 371

files.

WEOF.

2 - Small differences [M15-3-6,](#page-224-1)

2 - Small differences [A15-0-2](#page-188-0)

2 - Small differences [A15-2-1](#page-210-0)

2 - Small differences [A15-1-5](#page-209-0)

3 - Significant differences [A15-5-3](#page-237-0)

2 - Small differences [A15-3-5](#page-222-0)

2 - Small differences [M12-1-1](#page-143-0)

2 - Small differences [A12-8-6,](#page-161-0)

2 - Small differences [A12-4-1,](#page-148-0)

2 - Small differences [A8-5-1](#page-117-0)

2 - Small differences [A12-8-5](#page-160-0)

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A15-](#page-188-0)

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

OOP50-CPP. Do not invoke virtual functions from constructors or

OOP51-CPP. Do not slice derived

OOP52-CPP. Do not delete a polymorphic object without a

Write constructor member initializers in

OOP54-CPP. Gracefully handle self-

OOP55-CPP. Do not use pointer-to-member operators to access

OOP56-CPP. Honor replacement

be nothrow copy constructible.

when handling exceptions.

execution boundaries.

lvalue reference.

string to a number.

virtual destructor.

the canonical order.

nonexistent members.

handler requirements.

331 of 371

copy assignment.

OOP53-CPP.

block handler.

specifications.

safety.

ERR59-

ERR62-

destructors.

objects.

derived to least derived.

AUTOSAR AP Release 17-03

blocks is anyway not recommended. See: [A15-3-5.](#page-222-0)

dynamic exception specification is prohibited, see:

[4-1.](#page-224-0) The noexcept specifier should be used instead.

[A15-](#page-224-0)

3 - Significant differences [M15-3-3](#page-222-0) Use of function-try-

[M15-3-7](#page-224-1)

3 - Significant differences [A15-4-2](#page-225-0) Use of

[0-2,](#page-188-0) [A15-1-](#page-201-0) [2,](#page-201-0) [A15-1-4](#page-205-0)

[A15-3-5](#page-222-0)

[A12-4-2](#page-149-0)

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

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

4 - Rejected Use of signal

4 - Rejected Use of time

4 - Rejected Error indicator

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

handling facilities of <csignal> is prohibited, see:

handling functions of <ctime> is prohibited, see:

errno, setjmp() and variadic arguments shall not be used, see: [M19-3-1,](#page-271-1) [M17-0-5,](#page-249-1) [A8-4-1.](#page-115-1)

[M18-7-1.](#page-267-0)

[M18-0-4.](#page-252-2)

2 - Small differences [A12-8-1](#page-154-0)

OOP57-CPP. Prefer special member functions and overloaded operators to

OOP58-CPP. Copy operations must

CON50-CPP. Do not destroy a mutex

CON51-CPP. Ensure actively held locks are released on exceptional

CON52-CPP. Prevent data races when accessing bit-fields from multiple

CON53-CPP. Avoid deadlock by

CON54-CPP. Wrap functions that can

CON55-CPP. Preserve thread safety and liveness when using condition

CON56-CPP. Do not speculatively lock a non-recursive mutex that is already

CON33-C. Avoid race conditions when

CON37-C. Do not call signal() in a

CON40-C. Do not refer to an atomic

CON41-C. Wrap functions that can fail

CON43-C. Do not allow data races in

MSC33-C. Do not pass invalid data to

MSC38-C. Do not treat a predefined identifier as an object if it might only be

variable twice in an expression.

locking in a predefined order.

spuriously wake up in a loop.

owned by the calling thread.

using library functions.

multithreaded program

spuriously in a loop.

multithreaded code.

the asctime() function.

implemented as a macro.

332 of 371

C Standard Library functions.

not mutate the source object.

while it is locked.

conditions.

threads.

variables.

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

5 - Not yet analyzed

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A8-4-2](#page-116-0)

2 - Small differences [A6-5-2](#page-91-0)

3 - Significant differences [M5-0-5,](#page-60-0) [M5-](#page-60-0)

3 - Significant differences [M5-0-5,](#page-60-0) [M5-](#page-60-0)

4 - Rejected In

2 - Small differences [M3-9-3](#page-51-2)

3 - Significant differences [A15-5-2,](#page-236-0)

3 - Significant differences [A18-0-3,](#page-252-2)

MSC39-C. Do not call va\_arg() on a va\_list that has an indeterminate value.

MSC50-CPP. Do not use std::rand() for generating pseudorandom numbers.

MSC51-CPP. Ensure your random number generator is properly seeded.

MSC52-CPP. Value-returning functions must return a value from all exit paths.

MSC53-CPP. Do not return from a

MSC54-CPP. A signal handler must be

FLP30-C. Do not use floating-point

FLP32-C. Prevent or detect domain and range errors in math functions.

FLP34-C. Ensure that floating-point conversions are within range of the

FLP36-C. Preserve precision when converting integral values to floating-

FLP37-C. Do not use object representations to compare

ENV30-C. Do not modify the object referenced by the return value of

ENV31-C. Do not rely on an environment pointer following an

ENV32-C. All exit handlers must return

ENV34-C. Do not store pointers returned by certain

ENV33-C. Do not call system(). 5 - Not yet analyzed

operation that may invalidate it.

function declared [[noreturn]].

variables as loop counters.

a plain old function.

new type.

point type.

normally.

functions.

333 of 371

floating-point values.

certain functions.

MSC40-C. Do not violate constraints. 5 - Not yet analyzed

AUTOSAR AP Release 17-03

variadic arguments is prohibited, see:

handling facilities of <csignal> is prohibited, see:

general, a project shall not rely on environmentspecific

implementations.

[M18-7-1.](#page-267-0)

[A8-4-1.](#page-115-1)

4 - Rejected Use of

4 - Rejected Use of signal

[0-6,](#page-60-0) [M5-0-7](#page-60-0)

[0-6,](#page-60-0) [M5-0-7](#page-60-0)

[A15-5-3](#page-237-0)

[M19-3-1](#page-271-1)

5 - Not yet analyzed

**Table A.4: SEI CERT C++**

The following table demonstrates the traceability to C++ Core Guidelines [\[10\]](#page-276-6). This is

[P.1: Express ideas directly in code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-direct) 4 - Rejected The rule is vague.

[P.3: Express intent.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-what) 4 - Rejected The rule is vague.

— AUTOSAR CONFIDENTIAL —

not considered as a reproduction, but a mean to compare the two standards.

**C++ Core Guidelines Rule: Relation type: Related**

[P.2: Write in ISO Standard C++.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-Cplusplus) 2 - Small differences [A0-4-3](#page-24-1)

Note that the [copyright of C++ Core Guidelines](https://github.com/isocpp/CppCoreGuidelines/blob/master/LICENSE) allows a derivative work anyway.

SIG31-C. Do not access shared

SIG34-C. Do not call signal() from within interruptible signal handlers.

SIG35-C. Do not return from a computational exception

PRE30-C. Do not create a universal character name

C. Avoid side effects in arguments to

PRE32-C. Do not use preprocessor directives in invocations of function-like

<span id="page-333-0"></span>**A.5 Traceability to C++ Core Guidelines**

objects in signal handlers.

signal handler.

PRE31-

macros.

334 of 371

unsafe macros.

through concatenation.

AUTOSAR AP Release 17-03

handling facilities of <csignal> is prohibited, see:

handling facilities of <csignal> is prohibited, see:

handling facilities of <csignal> is prohibited, see:

like macros is prohibited, see:

Defining functionlike macros is prohibited, see:

[M18-7-1.](#page-267-0)

[M18-7-1.](#page-267-0)

[M18-7-1.](#page-267-0)

[A16-0-1.](#page-240-1)

[A16-0-1.](#page-240-1)

**Comment:**

4 - Rejected Use of signal

4 - Rejected Use of signal

4 - Rejected Use of signal

3 - Significant differences Defining function-

**rule:**

3 - Significant differences [M0-3-1](#page-22-1)

2 - Small differences [A7-1-1](#page-95-1)

5 - Not yet analyzed - -

[I.1: Make interfaces explicit.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-explicit) 4 - Rejected The rule is vague.

[I.5: State preconditions \(if any\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-pre) 4 - Rejected The rule is vague.

[I.7: State postconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-post) 4 - Rejected The rule is vague.

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A14-1-1](#page-175-2)

2 - Small differences [A15-0-1](#page-185-0)

5 - Not yet analyzed - -

3 - Significant differences [A0-1-2,](#page-19-0) [M0-](#page-22-1)

[P.4: Ideally, a program should be](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-typesafe)

[P.5: Prefer compile-time checking to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-compile-time)

[P.6: What cannot be checked at](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-run-time) [compile time should be checkable at](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-run-time)

[P.10: Prefer immutable data to mutable](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-mutable)

[P.11: Encapsulate messy constructs,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-library) [rather than spreading through the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-library)

[I.4: Make interfaces precisely and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-typed)

[I.6: Prefer Expects\(\) for expressing](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-expects)

[I.8: Prefer Ensures\(\) for expressing](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-ensures)

[If an interface is a template, document](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-concepts)

[I.10: Use exceptions to signal a failure](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-except)

[I.11: Never transfer ownership by a raw](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-raw)

[I.12: Declare a pointer that must not be](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-nullptr)

[its parameters using concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-concepts)

[to perform a required task.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-except)

[P.7: Catch run-time errors early.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-early) 3 - Significant differences [A0-](#page-19-0)

[P.8: Don't leak any resources.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-leak) 3 - Significant differences [A18-](#page-258-1)

[I.2 Avoid global variables.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-global) 2 - Small differences [A3-3-2](#page-47-0) [I.3: Avoid singletons.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-singleton) 2 - Small differences [A3-3-2](#page-47-0)

[P.9: Don't waste time or space.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-waste) 3 - Significant differences [M0-1-1,](#page-17-2) [A0-](#page-17-2)

[statically type safe.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-typesafe)

[run-time checking.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-compile-time)

[run time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-run-time)

[data.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-mutable)

[code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rp-library)

[strongly typed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-typed)

[preconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-expects)

[postconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-ensures)

[pointer \(T\\*\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-raw)

335 of 371

[null as not\\_null.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-nullptr)

[I.9:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-concepts)

AUTOSAR AP Release 17-03

by: [A5-2-1,](#page-74-0) [A5-2-](#page-76-0) [2,](#page-76-0) [A5-2-4,](#page-78-0) [M5-2-](#page-82-1) [12,](#page-82-1) [A8-5-2,](#page-119-0) [M9-5-1](#page-127-0)

part of Language

part of Language

part of Language

Standard.

Standard.

Standard.

3 - Significant differences The rule is covered

[3-2](#page-22-1)

[1-2,](#page-19-0) [M0-3-2,](#page-22-1) [A5-2-5,](#page-79-0) [A15-](#page-193-0) [0-4,](#page-193-0) [A15-0-5](#page-195-0)

[5-1,](#page-258-1) [A18-5-](#page-260-0) [2,](#page-260-0) [A15-1-4](#page-205-0)

[1-1,](#page-17-2) [M0-1-8,](#page-20-0) [M0-1-9](#page-20-0)

4 - Rejected The rule is vague.

4 - Rejected Expects() is not

4 - Rejected Ensures() is not

4 - Rejected The not\_null is not

2 - Small differences [M5-2-12](#page-82-1)

3 - Significant differences [A3-3-2](#page-47-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

4 - Rejected AUTOSAR C++

2 - Small differences [A7-1-2](#page-95-2)

2 - Small differences [A15-4-4](#page-228-0)

[F.8: Prefer pure functions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-pure) 5 - Not yet analyzed - -

— AUTOSAR CONFIDENTIAL —

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[F.3: Keep functions short and simple.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-single) 4 - Rejected AUTOSAR C++

3 - Significant differences [A10-1-1](#page-129-1) Multiple

[I.13: Do not pass an array as a single](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-array)

[I.22: Avoid complex initialization of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-global-init)

[I.23: Keep the number of function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-nargs)

[I.24: Avoid adjacent unrelated](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-unrelated)

[I.25: Prefer abstract classes as](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-abstract)

[I.26: If you want a cross-compiler ABI,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-abi)

[F.1: "Package" meaningful operations](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-package)

[F.2: A function should perform a single](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-logical)

[F.4: If a function may have to be](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-constexpr) [evaluated at compile time, declare it](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-constexpr)

[F.5: If a function is very small and time-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-inline)

[F.6: If your function may not throw,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-noexcept)

[F.7: For general use, take T\\* or T&](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-smart) [arguments rather than smart pointers.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-smart)

[F.15: Prefer simple and conventional](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-conventional)

[F.16: For "in" parameters, pass](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-in) [cheaply-copied types by value and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-in)

[F.17: For "in-out" parameters, pass by](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-inout)

[ways of passing information.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-conventional)

[others by reference to const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-in)

[reference to non-const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-inout)

336 of 371

[parameters of the same type.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-unrelated)

[interfaces to class hierarchies.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-abstract)

[use a C-style subset.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-abi)

[logical operation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-logical)

[constexpr.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-constexpr)

[critical, declare it inline.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-inline)

[declare it noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-noexcept)

[as carefully named functions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-package)

[pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-array)

[global objects.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-global-init)

[arguments low.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ri-nargs)

AUTOSAR AP Release 17-03

Coding Guidelines does not define code metrics, see:

inheritance limited to only one base class, but multiple interface classes can be inherited.

Coding Guidelines does not define code metrics, see:

Coding Guidelines does not define code metrics, see:

[A1-4-1.](#page-28-0)

[A1-4-1.](#page-28-0)

[A1-4-1.](#page-28-0)

4 - Rejected AUTOSAR C++

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

3 - Significant differences [M5-2-12](#page-82-1) The owner<T\*> is

4 - Rejected The not\_null<T> is

4 - Rejected Neither

4 - Rejected Neither

4 - R - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M7-5-2](#page-110-0)

[F.45: Don't return a T&&.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ref-ref) 5 - Not yet analyzed - -

[F.46: int is the return type for main\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-main) 5 - Not yet analyzed - -

— AUTOSAR CONFIDENTIAL —

[F.18: For "consume" parameters, pass](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-consume) [by X&& and std::move the parameter.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-consume)

[F.19: For "forward" parameters, pass](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-forward) [by TP&& and only std::forward the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-forward)

[F.20: For "out" output values, prefer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out) [return values to output parameters.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out)

[F.21: To return multiple "out" values,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out-multi) [prefer returning a tuple or struct.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-out-multi)

[F.22: Use T\\* or owner<T\\*> to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-ptr)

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

[designate a single object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-ptr)

["null" is not a valid value.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-nullptr)

[parameter.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-forward)

[F.25:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-string)

[ownership.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-shared_ptr)

[\(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ptr)

[object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-dangle)

[isn't needed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-return-ref)

[operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-assignment-op)

337 of 371

AUTOSAR AP Release 17-03

not

not

Standard.

Standard.

Standard.

Standard.

are

part of Language

part of Language

the span<T> nor the span\_p<T> are part of Language

the zstring nor the not\_null<zstring>

part of Language

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

2 - Small differences [M11-0-1,](#page-138-1)

[C.9: Minimize exposure of members.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-private) 3 - Significant differences [M9-3-1,](#page-124-1) [A9-](#page-124-1)

[C.11: Make concrete types regular.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-regular) 5 - Not yet analyzed - -

— AUTOSAR CONFIDENTIAL —

2 - Small differences [M9-3-3](#page-127-2)

3 - Significant differences [A5-1-2](#page-68-0) AUTOSAR C++

3 - Significant differences Class shall be used

[A11-0-1](#page-138-1)

2 - Small differences [A12-0-1](#page-141-2) Following "the rule

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[3-1,](#page-124-1) [M11-0-1](#page-138-1)

of

zero" is permitted if no special member functions need to

be defined.

2 - Small differences [A5-1-5](#page-70-0)

2 - Small differences [A5-1-4](#page-69-1)

[F.50: Use a lambda when a function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-capture-vs-overload) [won't do \(to capture local variables, or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-capture-vs-overload)

[F.51: Where there is a choice, prefer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-default-args) [default arguments over overloading.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-default-args)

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

[C.20: If you can avoid defining default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-zero)

[using a class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-interface)

[same statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-standalone)

[hierarchies.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-concrete)

[operations, do.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-zero)

338 of 371

[member is non-public.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-class)

[representation of a class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-member)

[structures \(structs or classes\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-org)

[including passed to algorithms.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-reference-capture)

[or passed to another thread.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-value-capture)

[to write a local function\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rf-capture-vs-overload)

AUTOSAR AP Release 17-03

Coding Guidelines prohibits implicit variables capturing into a lambda

for all non-POD types (see: [A11-](#page-138-1) [0-1\)](#page-138-1), and a struct for types defined in

expression.

[A11-0-2.](#page-139-0)

2 - Small differences [A12-0-1](#page-141-2)

2 - Small differences [A12-1-1,](#page-142-0)

2 - Small differences [A12-4-1](#page-148-0)

2 - Small differences [A15-2-2](#page-211-0)

2 - Small differences [A15-2-2](#page-211-0)

2 - Small differences [A12-1-3,](#page-145-0)

2 - Small differences [A12-1-4](#page-146-0)

2 - Small differences [A8-5-1](#page-117-0)

— AUTOSAR CONFIDENTIAL —

5 - Not yet analyzed - -

5 - Not yet analyzed - -

4 - Rejected Non-generic

[A12-7-1](#page-152-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 - Not yet analyzed - -

5 - Not yet analyzed - -

4 - Rejected Non-generic

4 - Rejected The rule is vague.

4 - Rejected The rule is vague.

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

[C.42: If a constructor cannot construct](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-throw) [a valid object, throw an exception.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-throw)

[C.43: Ensure that a class has a default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default0)

[C.44: Prefer default constructors to be](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default00)

[Don't define a default constructor that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default) [only initializes data members; use in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)[class member initializers instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)

[C.46: By default, declare single-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-explicit)

[C.47: Define and initialize member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-order) [variables in the order of member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-order)

[argument constructors explicit.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-explicit)

[C.36: A destructor may not fail.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-fail) 2 - Small differences [A15-5-1](#page-233-0) [C.37: Make destructors noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-noexcept) 2 - Small differences [A15-5-1](#page-233-0)

[member, define a destructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ptr2)

[protected and nonvirtual.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-virtual)

[has an invariant.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-ctor)

[constructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default0)

[C.45:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default)

[declaration.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-order)

339 of 371

[fully initialized object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-complete)

[simple and non-throwing.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-default00)

[them all.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-five)

[consistent.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-matched)

[destruction.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor)

[destructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-release)

[might be owning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-dtor-ptr)

AUTOSAR AP Release 17-03

design

rule.

design

rule.

principle; There is no need for a new

principle; There is no need for a new

[A12-8-1](#page-154-0)

2 - Small differences [A12-6-1](#page-150-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

2 - Small differences [A10-3-5,](#page-135-1)

2 - Small differences [A12-8-5](#page-160-0)

2 - Small differences [A10-3-5,](#page-135-1)

2 - Small differences [A12-8-1,](#page-154-0)

2 - Small differences [A12-8-5](#page-160-0)

2 - Small differences [A15-5-1](#page-233-0)

2 - Small differences [A12-8-6](#page-161-0)

2 - Small differences [A12-7-1](#page-152-0)

2 - Small differences [M12-1-1](#page-143-0)

— AUTOSAR CONFIDENTIAL —

5 - Not yet analyzed - -

[C.48: Prefer in-class initializers to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-in-class-initializer) [member initializers in constructors for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-in-class-initializer)

[C.49: Prefer initialization to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-initialize)

[C.50: Use a factory function if](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-factory) [you need "virtual behavior" during](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-factory)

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

[instead if copying" is desired.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-virtual)

[wanting an alternative\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delete)

[constructors and destructors.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-ctor-virtual)

[C.61: A copy operation should copy.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-semantic) 2 - Small differences [A12-8-1,](#page-154-0)

[assignment in constructors.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-initialize)

[constructors of a class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-delegating)

[and return by non-const&.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-assignment)

[initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-factory)

[initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-inheriting)

[self-assignment.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-copy-self)

[self-assignment.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-self)

[noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-noexcept)

[semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eqdefault)

340 of 371

[return by non-const&.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-move-assignment)

[constant initializers.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-in-class-initializer)

AUTOSAR AP Release 17-03

with

design

rule.

Coding Guidelines states that NSDMI shall not be mixed

member initializer list of constructors, see: [A12-1-2.](#page-143-0)

principle; There is no need for a new

3 - Significant differences [A12-1-3](#page-145-0) AUTOSAR C++

4 - Rejected Non-generic

[A13-2-1](#page-169-0)

[A12-8-2](#page-155-0)

[A13-2-1](#page-169-0)

[A12-8-4](#page-158-0)

[C.84: A swap function may not fail.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-swap-fail) 2 - Small differences [A15-5-1](#page-233-0) [C.85: Make swap noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-swap-noexcept) 2 - Small differences [A15-5-1](#page-233-0)

[C.87: Beware of == on base classes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq-base) 5 - Not yet analyzed - -

[C.89: Make a hash noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-hash) 5 - Not yet analyzed - -

[C.83: For value-like types, consider](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-swap) [providing a noexcept swap function.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-swap)

[C.86: Make](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq) == [symmetric with respect to operand](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq)

[C.120: Use class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-domain) [hierarchies to represent concepts with](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-domain) [inherent hierarchical structure \(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-domain)

[C.121: If a base class is used as an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-abstract) [interface, make it a pure abstract class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-abstract)

[C.122: Use abstract classes as](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-separation) [interfaces when complete separation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-separation) [of interface and implementation is](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-separation)

[C.126: An abstract class typically](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-abstract-ctor)

[C.127: A class with a virtual function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dtor) [should have a virtual or protected](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dtor)

[C.128: Virtual functions should specify](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override) [exactly one of virtual, override, or final.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-override)

[C.129: When](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-kind) [designing a class hierarchy, distinguish](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-kind) [between implementation inheritance](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-kind)

[doesn't need a constructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-abstract-ctor)

[and interface inheritance.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-kind)

[needed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-separation)

[destructor.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dtor)

341 of 371

[types and noexcept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rc-eq)

AUTOSAR AP Release 17-03

function is explicitly recommended for copy and move

assignment operators only.

design

rule.

Coding

definition,

[Class](#page-368-3).

design

rule.

design

rule.

design

rule.

principle; There is no need for a new

Guidelines defines an interface class

see: [Interface-](#page-368-3)

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

3 - Significant differences [A12-8-2](#page-155-0) The swap

5 - Not yet analyzed - -

4 - Rejected Non-generic

4 - Rejected Non-generic

4 - Rejected Non-generic

4 - Rejected Non-generic

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A12-4-1](#page-148-0)

2 - Small differences [A10-3-1](#page-132-0)

— AUTOSAR CONFIDENTIAL —

2 - Small differences AUTOSAR C++

[C.131: Avoid trivial getters and setters.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-get) 4 - Rejected All members

[C.133: Avoid protected data.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-protected) 3 - Significant differences [M11-0-1](#page-138-1) All members

2 - Small differences [A12-8-6](#page-161-0)

2 - Small differences [M11-0-1,](#page-138-1)

2 - Small differences [A10-1-1](#page-129-1)

4 - Rejected Non-generic

[A11-0-2](#page-139-0)

4 - Rejected It is allowed to use

4 - Rejected Multiple

5 - Not yet analyzed - -

5 - Not yet analyzed - -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M8-3-1](#page-115-0)

2 - Small differences [A5-2-1](#page-74-0)

[C.139: Use final sparingly.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-final) 4 - Rejected Non-generic

— AUTOSAR CONFIDENTIAL —

[C.130: Redefine or prohibit copying](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-copy) [for a base class; prefer a virtual clone](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-copy)

[C.132: Don't make a function virtual](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-virtual)

[C.134: Ensure all non-const data](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-public) [members have the same access level.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-public)

[C.135: Use multiple inheritance to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-interface) [represent multiple distinct interfaces.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-interface)

[C.136: Use multiple inheritance to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-implementation) [represent the union of implementation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-implementation)

[C.137: Use virtual bases to avoid](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-vbase)

[C.138: Create an overload set for a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-using) [derived class and its bases with using.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-using)

[C.140: Do not provide different default](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-virtual-default-argac140-do-not-provide-different-default-arguments-for-a-virtual-function-and-an-overrider) [arguments for a virtual function and an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-virtual-default-argac140-do-not-provide-different-default-arguments-for-a-virtual-function-and-an-overrider)

[C.145: Access polymorphic objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-poly) [through pointers and references.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-poly)

[C.146: Use dynamic\\_cast where class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dynamic_cast) [hierarchy navigation is unavoidable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-dynamic_cast)

[overly general base classes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-vbase)

[function instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-copy)

[without reason.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-virtual)

[attributes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-mi-implementation)

[overrider.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#a-namerh-virtual-default-argac140-do-not-provide-different-default-arguments-for-a-virtual-function-and-an-overrider)

342 of 371

AUTOSAR AP Release 17-03

in non-POD types shall be private.

principle; There is no need for a new

in non-POD types shall be private.

implementation inheritance is

by AUTOSAR C++ Coding Guidelines, it allows only multiple interface

virtual inheritance only in a diamond hierarchy, see: [M10-1-1,](#page-130-0) [M10-1-2.](#page-130-0)

principle; There is no need for a new

prohibited

inheritance.

design

rule.

design

rule.

2 - Small differences [A18-5-2](#page-260-0)

2 - Small differences [A18-5-2](#page-260-0)

2 - Small differences [A18-5-2](#page-260-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

4 - Rejected Design

4 - Rejected Design

3 - Significant differences [M5-3-3](#page-82-0) The unary

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[C.164: Avoid conversion operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-conversion) 5 - Not yet analyzed - -

— AUTOSAR CONFIDENTIAL —

[C.147: Use dynamic\\_cast to a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ptr-cast) [reference type when failure to find the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ptr-cast) [required class is considered an error.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ptr-cast)

[C.148: Use dynamic\\_cast to a pointer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ref-cast) [type when failure to find the required](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ref-cast) [class is considered a valid alternative.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-ref-cast)

[C.149: Use unique\\_ptr or shared\\_ptr](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-smart) [to avoid forgetting to delete objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-smart)

[C.150: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_unique) [make\\_unique\(\) to construct objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_unique)

[C.151: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_shared) [make\\_shared\(\) to construct objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_shared)

[C.152: Never assign a pointer to an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-array) [array of derived class objects to a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-array)

[C.160: Define operators primarily to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-conventional)

[C.161: Use nonmember functions for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-symmetric)

[C.162: Overload operations that are](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-equivalent)

[C.163: Overload only for operations](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-equivalent-2)

[C.165: Use using for customization](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-custom)

[C.166: Overload unary & only as part](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-address-of) [of a system of smart pointers and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-address-of)

[C.168: Define overloaded operators in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-namespace) [the namespace of their operands.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-namespace)

[Use an operator for an operation with](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-overload)

[C.170: If you feel like overloading a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-lambda)

[lambda, use a generic lambda.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-lambda)

[its conventional meaning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-overload)

[created using new.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-smart)

[owned by unique\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_unique)

[owned by shared\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-make_shared)

[mimic conventional usage.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-conventional)

[that are roughly equivalent.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-equivalent-2)

[pointer to its base.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rh-array)

[symmetric operators.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-symmetric)

[roughly equivalent.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-equivalent)

[points.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-custom)

[C.167:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-overload)

343 of 371

[references.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ro-address-of)

AUTOSAR AP Release 17-03

should not be used, see: [A5-2-1.](#page-74-0)

should not be used, see: [A5-2-1.](#page-74-0)

& operator shall not be overloaded.

principle; There is no need for a new

principle; There is no need for a new rule. Creating generic lambda expressions is allowed, see: [A7-1-](#page-99-0)

rule.

[5.](#page-99-0)

4 - Rejected The dynamic\_cast

4 - Rejected The dynamic\_cast

[C.180: Use unions to save memory.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-union) 4 - Rejected Unions shall not be

5 - Not yet analyzed - -

4 - Rejected Design

4 - Rejected Design

2 - Small differences [A7-2-3](#page-105-0)

— AUTOSAR CONFIDENTIAL —

4 - Rejected Unions shall not be

3 - Significant differences [A16-0-1](#page-240-1) Usage of macros is

4 - Rejected AUTOSAR C++

3 - Significant differences [A7-2-3](#page-105-0) Enum classes shall

4 - Rejected AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[C.181: Avoid "naked" unions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Ru-naked) 2 - Small differences [M9-5-1](#page-127-0)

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

344 of 371

AUTOSAR AP Release 17-03

used, see: [M9-5-1.](#page-127-0)

used, see: [M9-5-1.](#page-127-0)

principle; There is no need for a new

principle; There is no need for a new

Coding Guidelines does not introduce rules related to coding style or

be used instead of enums; it is not allowed to declare unnamed enum

Coding Guidelines

a programmer to specify the

base type explicitly, as only fixed-width numeric types shall be used. See: [A3-](#page-50-1)

prohibited.

rule.

rule.

naming convention.

class.

forces

[9-1.](#page-50-1)

underlying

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

[only when necessary.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Renum-value)

[owning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-ptr)

[owning.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-ref)

[unnecessarily.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-scoped)

[explicitly.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-newdelete)

345 of 371

[manager object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-immediate-alloc)

[expression statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-single-alloc)

[allocation/deallocation pairs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-pair)

AUTOSAR AP Release 17-03

enumerators values should be

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

POD type objects with static storage duration besides static constexpr

specified.

rule.

rule.

rule.

rule.

rule.

non-

variables.

3 - Significant differences [A7-2-4](#page-107-0) It is defined how

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

[R.6: Avoid non-const global variables.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-global) 3 - Significant differences [A3-3-2](#page-47-0) There shall be no

2 - Small differences [A18-5-2](#page-260-0)

2 - Small differences [A18-5-2](#page-260-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[R.10: Avoid malloc\(\) and free\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-mallocfree) 2 - Small differences [A18-5-1](#page-258-1)

[R.14: ??? array vs. pointer parameter.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-ap) 2 - Small differences [M5-2-12](#page-82-1)

— AUTOSAR CONFIDENTIAL —

4 - Rejected Design

4 - Rejected Design

5 - Not yet analyzed - -

5 - Not yet analyzed - -

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

[R.20: Use unique\\_ptr or shared\\_ptr to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-owner)

[R.21: Prefer](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-unique) [unique\\_ptr over shared\\_ptr unless you](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-unique)

[R.22: Use make\\_shared\(\) to make](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-make_shared)

[R.23: Use make\\_unique\(\) to make](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-make_unique)

[R.24: Use std::weak\\_ptr to break](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-weak_ptr)

[R.30: Take](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrparam) [smart pointers as parameters only to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrparam) [explicitly express lifetime semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrparam)

[R.31: If you have non-std smart](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smart) [pointers, follow the basic pattern from](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smart)

[R.32: Take a unique\\_ptr<widget>](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-uniqueptrparam) [parameter to express that a function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-uniqueptrparam) [assumes ownership of a widget.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-uniqueptrparam)

[R.33: Take a unique\\_ptr<widget>&](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-reseat) [parameter to express that a function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-reseat)

[R.34: Take a shared\\_ptr<widget>](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-owner) [parameter to express that a function is](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-owner)

[R.35: Take a shared\\_ptr<widget>&](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam) [parameter to express that a function](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam) [might reseat the shared pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam)

[R.36: Take a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-const) [const shared\\_ptr<widget>& parameter](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-const) [to express that it might retain a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-const) [reference count to the object ???.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-const)

[reseats thewidget.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-reseat)

[part owner.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-sharedptrparam-owner)

346 of 371

[represent ownership.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-owner)

[need to share ownership.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-unique)

[shared\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-make_shared)

[unique\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-make_unique)

[std.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smart)

[cycles of shared\\_ptrs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-weak_ptr)

AUTOSAR AP Release 17-03

rule.

rule.

rule.

rule.

rule.

rule.

rule.

rule.

rule.-

rule.

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

2 - Small differences [M3-4-1](#page-50-0) As an exeception

4 - Rejected AUTOSAR C++

3 - Significant differences [A7-1-5](#page-99-0) It is

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[R.37: Do not pass a pointer or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrget) [reference obtained from an aliased](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrget)

[ES.1: Prefer the standard library to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lib) [other libraries and to "handcrafted](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lib)

[ES.2: Prefer suitable abstractions to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-abstr) [direct use of language features.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-abstr)

[ES.6: Declare names in for-statement](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-cond) [initializers and conditions to limit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-cond)

[ES.7: Keep common and local names](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-length) [short, and keep uncommon and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-length)

[ES.10: Declare one name \(only\) per](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-one)

[ES.11: Use auto to avoid redundant](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-auto)

[ES.12: Do not reuse names in nested](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-reuse)

[ES.21: Don't introduce a variable \(or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-introduce) [constant\) before you need to use it.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-introduce)

[repetition of type names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-auto)

[declaration.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-one)

[scopes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-reuse)

347 of 371

[nonlocal names longer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-length)

[ES.5: Keep scopes small.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-scope) 2 - Small differences [M3-4-1](#page-50-0)

[ES.8: Avoid similar-looking names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-name-similar) 2 - Small differences [M2-10-1](#page-35-1)

[ES.20: Always initialize an object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-always) 2 - Small differences [M8-5-1](#page-117-0)

[ES.9: Avoid ALL\\_CAPS names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-not-CAPS) 4 - Rejected AUTOSAR C++

2 - Small differences [A7-1-7](#page-101-0)

2 - Small differences [A2-11-1](#page-35-1)

2 - Small differences [M3-4-1](#page-50-0)

— AUTOSAR CONFIDENTIAL —

[smart pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rr-smartptrget)

[code".](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lib)

[scope.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-cond)

AUTOSAR AP Release 17-03

rule.

rule.

rule.

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

from the [A7-](#page-101-0) [1-7,](#page-101-0) it is allowed to declare variables in for-statement initializer.

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

not recommended to use the auto specifier, but it is

naming convention.

naming convention.

allowed.

[ES.23: Prefer the {} initializer syntax.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-list) 2 - Small differences [A8-5-2](#page-119-0)

2 - Small differences [M3-4-1,](#page-50-0) [M8-](#page-117-0)

3 - Significant differences [A18-](#page-260-0)

2 - Small differences [A7-1-1](#page-95-1)

5 - Not yet analyzed - -

2 - Small differences [M2-10-1](#page-35-1)

2 - Small differences [A8-4-1](#page-115-1)

— AUTOSAR CONFIDENTIAL —

[5-1](#page-117-0)

4 - Rejected Implementation

3 - Significant differences [A18-1-1](#page-253-0) C-style arrays shall

2 - Small differences [A16-0-1](#page-240-1) Usage of macros is

2 - Small differences [A16-0-1](#page-240-1) Usage of macros is

4 - Rejected AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[5-2,](#page-260-0) [A15-1-](#page-205-0) [4,](#page-205-0) [A18-1-3](#page-255-0)

[ES.22: Don't declare a variable until](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-init) [you have a value to initialize it with.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-init)

[ES.24: Use a unique\\_ptr<T> to hold](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-unique)

[ES.25: Declare an object const or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-const) [constexpr unless you want to modify its](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-const)

[ES.26: Don't use a variable for two](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-recycle)

[ES.27: Use std::array or stack\\_array](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-stack)

[ES.28: Use lambdas](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lambda-init) [for complex initialization, especially of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lambda-init)

[ES.30: Don't use macros for program](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-macros)

[ES.31: Don't use macros for constants](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-macros2)

[ES.32: Use ALL\\_CAPS for all macro](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ALL_CAPS)

[ES.33: If you must use macros, give](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-MACROS)

[ES.34: Don't define a \(C-style\)](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ellipses)

[pointers.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-unique)

[value later on.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-const)

[unrelated purposes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-recycle)

[for arrays on the stack.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-stack)

[const variables.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-lambda-init)

[text manipulation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-macros)

[them unique names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-MACROS)

[variadic function.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ellipses)

348 of 371

[or "functions".](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-macros2)

[names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ALL_CAPS)

AUTOSAR AP Release 17-03

AUTOSAR C++ Coding Guidelines does not force a programmer to use std::unique\_ptr, it is just highly recommended within examples and rationales.

principle; There is no need for a new

not be used, and it is recommended to use std::array

rule.

instead.

prohibited.

prohibited.

naming convention.

Coding Guidelines does not introduce rules related to coding style or

[ES.75: Avoid do-statements.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-do) 5 - Not yet analyzed - -

[ES.85: Make empty statements visible.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-empty) 2 - Small differences [M6-3-1,](#page-88-0) [M6-](#page-88-1)

4 - Rejected

— AUTOSAR CONFIDENTIAL —

[ES.76: Avoid goto.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-goto) 2 - Small differences [A6-6-1](#page-93-0)

[ES.70: Prefer a switch-statement to an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-switch-if) [if-statement when there is a choice.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-switch-if)

[ES.71: Prefer a range-for-statement to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-range) [a for-statement when there is a choice.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-range)

[ES.72: Prefer a for-statement to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-while) [a while-statement when there is an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-while)

[ES.73: Prefer a while-statement to a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-while-for) [for-statement when there is no obvious](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-while-for)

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

[precedence, parenthesize.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-parens)

[undefined order of evaluation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-order)

[and straightforward.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-ptr)

[symbolic constants.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-magic)

[ES.40: Avoid complicated expressions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-complicated) 4 - Rejected

[obvious loop variable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-while)

[loop variable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-while-for)

[statement.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-for-init)

[with a break.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-break)

[loops.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-loop-counter)

[NULL.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-nullptr)

349 of 371

AUTOSAR AP Release 17-03

The switch

shall have at least two case-clauses, distinct from the default label. See:

to use range-based for statement to replace equivalent for-statements.

for-loop contains a loop-counter.

each identifier is defined in a block that minimizes its

visibility.

statement

[A6-4-1.](#page-88-1)

4 - Rejected Design principle;

3 - Significant differences [A6-5-1](#page-90-0) It is recommended

3 - Significant differences [A6-5-2](#page-91-0) It is required that a

3 - Significant differences [M3-4-1](#page-50-0) It is required that

[4-1,](#page-88-1) [M6-4-1](#page-88-1)

5 - Not yet analyzed - -

2 - Small differences [M6-4-5](#page-88-1)

2 - Small differences [M6-5-3](#page-92-0)

2 - Small differences [A5-0-1](#page-57-1)

2 - Small differences [A5-0-1](#page-57-1)

2 - Small differences [A5-1-1](#page-66-0)

2 - Small differences [A4-10-1](#page-56-0)

2 - Small differences [A4-7-1,](#page-54-0) [M5-](#page-60-0)

[0-6](#page-60-0)

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 - Not yet analyzed - -

2 - Small differences [A5-2-2](#page-76-0)

3 - Significant differences [A12-](#page-157-0)

2 - Small differences [A18-5-2](#page-260-0)

2 - Small differences [A18-5-3](#page-263-0)

2 - Small differences [M5-0-16](#page-64-0)

2 - Small differences [M5-0-21](#page-66-1)

[Per.1: Don't optimize without reason.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-reason) 4 - Rejected Implementation

[Per.2: Don't optimize prematurely.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-Knuth) 4 - Rejected Implementation

— AUTOSAR CONFIDENTIAL —

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

[ES.48: Avoid casts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-casts) 2 - Small differences [A5-2-1,](#page-74-0) [A5-](#page-76-0)

[ES.50: Don't cast away const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-casts-const) 2 - Small differences [A5-2-3](#page-77-0)

[ES.63: Don't slice.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-slice) 3 - Significant differences [A12-8-6,](#page-161-0)

[ES.103: Don't overflow.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-overflow) 2 - Small differences [A4-7-1](#page-54-0) [ES.104: Don't underflow.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-underflow) 2 - Small differences [A4-7-1](#page-54-0) [ES.105: Don't divide by zero.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-zero) 2 - Small differences [A5-5-1](#page-83-0)

[ES.49: If you must use a cast, use a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-casts-named)

[ES.55: Avoid the need for range](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-range-checking)

[ES.56: Write std::move\(\) only when](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-move) [you need to explicitly move an object](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-move)

[ES.60: Avoid new and delete outside](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-new) [resource management functions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-new)

[ES.61: Delete arrays using delete\[\]](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-del)

[ES.62: Don't compare pointers into](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-arr2)

[ES.100: Don't mix signed and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-mix)

[ES.101: Use unsigned types for bit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-unsigned)

[ES.102: Use signed types for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-signed)

[Per.3: Don't optimize something that's](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-critical)

[Per.4: Don't assume that complicated](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-simple) [code is necessarily faster than simple](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-simple)

[not performance critical.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-critical)

[code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-simple)

350 of 371

[and non-arrays using delete.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-del)

[named cast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-casts-named)

[checking.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-range-checking)

[to another scope.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-move)

[different arrays.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-arr2)

[unsigned arithmetic.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-mix)

[manipulation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-unsigned)

[arithmetic.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Res-signed)

AUTOSAR AP Release 17-03

Vulnerabilities of std::move() are

The functionalities that could lead to slicing were

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

rule.

rule.

rule.

rule.

prohibited.

explained.

[2-2,](#page-76-0) [A5-2-3,](#page-77-0) [A5-2-4](#page-78-0)

[8-3,](#page-157-0) [A18-9-](#page-268-0) [2,](#page-268-0) [A18-9-3](#page-270-0)

[A15-3-5](#page-222-0)

4 - Rejected Implementation

4 - Rejected Implementation

[Per.7: Design to enable optimization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-efficiency) 4 - Rejected Design

[Per.19: Access memory predictably.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-access) 5 - Not yet analyzed - -

[Per.10: Rely on the static type system.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-type) 4 - Rejected Implementation

[CP.2: Avoid data races.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-races) 5 - Not yet analyzed The "Concurrency

— AUTOSAR CONFIDENTIAL —

[Per.5: Don't assume that low-level](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-low) [code is necessarily faster than high-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-low)

[Per.6: Don't make claims about](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-measure) [performance without measurements.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-measure)

[CP.1: Assume that your code will run](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-multi) [as part of a multi-threaded program.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-multi)

[CP.3: Minimize explicit sharing of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data)

[CP.4: Think in terms of tasks, rather](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-task)

[writable data.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data)

[than threads.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-task)

351 of 371

[level code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rper-low)

AUTOSAR AP Release 17-03

rule.

rule.

rule.

rule.

future.

future.

future.

future.

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

4 - Rejected Implementation

4 - Rejected Implementation

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

[CP.8: Don't try to use volatile for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-volatile)

[CP.20: Use RAII, never plain](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-raii)

[CP.21: Use std::lock\(\) to acquire](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lock)

[CP.22: Never call unknown code while](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-unknown) [holding a lock \(e.g., a callback\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-unknown)

[CP.23: Think of a joining thread as a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-join)

[CP.24: Think of a detached thread as a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-detach)

[CP.25: Prefer gsl::raii\\_thread over](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-raii_thread) [std::thread unless you plan to detach\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-raii_thread)

[synchronization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-volatile)

[lock\(\)/unlock\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-raii)

[multiple mutexes.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lock)

[scoped container.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-join)

[global container.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-detach)

352 of 371

AUTOSAR AP Release 17-03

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

55 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

[CP.26: Prefer gsl::detached\\_thread](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-detached_thread) [over std::thread if you plan to detach\(\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-detached_thread)

[CP.27: Use plain std::thread for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-thread) [threads that detach based on a run-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-thread)

[CP.28: Remember to join scoped](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-join-undetached) [threads that are not detach\(\)ed.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-join-undetached)

[CP.30: Do not pass pointers to local](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#RRconc-pass)

[CP.31: Pass small amounts of data](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data-by-value) [between threads by value, rather than](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data-by-value)

[\[CP.32: To share ownership between](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-shared) [unrelated threads use shared\\_ptr.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-shared)

[variables to non-raii\\_threads.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#RRconc-pass)

[by reference or pointer.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-data-by-value)

353 of 371

[time condition \(only\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-thread)

AUTOSAR AP Release 17-03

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

[CP.40: Minimize context switching.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-switch) 5 - Not yet analyzed The "Concurrency

— AUTOSAR CONFIDENTIAL —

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

354 of 371

AUTOSAR AP Release 17-03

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

55 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

[CP.102: Carefully study the literature.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-literature) 5 - Not yet analyzed The "Concurrency

[CP.100: Don't](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lockfree) [use lock-free programming unless you](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lockfree)

[CP.101: Distrust your](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-distrust) [hardware/compiler combination.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-distrust)

[CP.110: Do not write your own double](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double)[checked locking for initialization.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double)

[CP.111: Use a conventional pattern](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double-pattern) [if you really need double-checked](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double-pattern)

[CP.200: Use volatile only to talk to non-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-volatile2)

[E.1: Develop an error-handling](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-design)

[E.2: Throw an exception to signal that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-throw) [a function can't perform its assigned](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-throw)

[E.3: Use exceptions for error handling](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-errors)

[strategy early in a design.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-design)

[locking.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-double-pattern)

[C++ memory.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-volatile2)

[task.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-throw)

[only.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-errors)

355 of 371

[absolutely have to.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconc-lockfree)

AUTOSAR AP Release 17-03

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

and Parallelism" chapter is not yet covered, this will be addressed in

principle; There is no need for a new

future.

future.

future.

future.

future.

future.

rule.

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

5 - Not yet analyzed The "Concurrency

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

4 - Rejected Design

2 - Small differences [A15-0-1](#page-185-0)

2 - Small differences [A15-0-1](#page-185-0)

— AUTOSAR CONFIDENTIAL —

[E.6: Use RAII to prevent leaks.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-raii) 4 - Rejected Design

[E.7: State your preconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-precondition) 4 - Rejected Design

[E.8: State your postconditions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-postcondition) 4 - Rejected Design

4 - Rejected Design

2 - Small differences [A15-2-2](#page-211-0)

2 - Small differences [A15-4-4](#page-228-0)

2 - Small differences [A15-3-5](#page-222-0)

2 - Small differences [A15-5-1](#page-233-0)

— AUTOSAR CONFIDENTIAL —

3 - Significant differences [A15-1-4](#page-205-0) It is required to

3 - Significant differences [A15-1-1](#page-200-0) It is

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[E.4: Design your error-handling](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-design-invariants)

[E.5: Let a constructor establish an](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-invariant)

[E.12: Use noexcept when exiting](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept) [a function because of a throw is](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept)

[E.13: Never throw while being the](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-throw)

[E.14: Use purpose-designed user](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)[defined types as exceptions \(not built-](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)

[Catch exceptions from a hierarchy by](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-ref)

[E.16: Destructors, deallocation, and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

[impossible or unacceptable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-noexcept)

[direct owner of an object.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-throw)

[in types\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-types)

[E.15:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-ref)

[reference.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-exception-ref)

356 of 371

[swap must never fail.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-never-fail)

[invariant, and throw if it cannot.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-invariant)

[strategy around invariants.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-design-invariants)

AUTOSAR AP Release 17-03

rule.

rule.

rule.

rule.

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

release all acquired resources and objects before a throw or a return

required that userdefined exceptions

from std::exception

statement.

inherit

class.

2 - Small differences [A15-3-1,](#page-214-0)

[E.17: Don't try to catch every](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-not-always)

[E.18: Minimize the use of explicit](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-catch)

[E.19: Use a final\\_action object to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-finally) [express cleanup if no suitable resource](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-finally)

[E.25: If you can't throw](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-raii) [exceptions, simulate RAII for resource](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-raii)

[E.26: If you can't throw exceptions,](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-crash)

[E.27: If you can't throw exceptions, use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-codes)

[E.28: Avoid error handling based on](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw)

[Con.1: By default, make objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-immutable)

[Con.2: By default, make member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-fct)

[try/catch.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-catch)

[handle is available.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-finally)

[management.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-raii)

[consider failing fast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-crash)

[error codes systematically.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw-codes)

[global state \(e.g. errno\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-no-throw)

[immutable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-immutable)

357 of 371

[functions const.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-fct)

[exception in every function.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Re-not-always)

AUTOSAR AP Release 17-03

AUTOSAR C++ Coding Guidelines introduces checked and unchecked

Whether they

be propagated or caught, It depends on the type of an

principle; There is no need for a new

finally is not part of the C++ Language

pattern; There is no need for a new rule. On the other hand, usage of RAII is recommended in the example of the

principle; There is no need for a new

Coding Guidelines does not force any specific error

mechanism. It requires that every error information will be tested, see:

exceptions.

exception.

rule.

Standard.

[A15-1-4.](#page-205-0)

rule.

handling

[M0-3-2.](#page-22-1)

should

[A15-3-2](#page-216-0)

4 - Rejected Implementation

3 - Rejected the RAII is a coding

4 - Rejected Implementation

4 - Rejected AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M19-3-1](#page-271-1)

2 - Small differences [M9-3-3](#page-127-2)

— AUTOSAR CONFIDENTIAL —

5 - Not yet analyzed - -

4 - Rejected The

5 - Not yet analyzed - -

5 - Not yet analyzed - -

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Design

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A7-1-2](#page-95-2)

[Con.3: By default, pass pointers and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-ref)

[Con.4: Use const to define objects](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-const) [with values that do not change after](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-const)

[Con.5: Use constexpr for values that](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-constexpr) [can be computed at compile time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-constexpr)

[T.1: Use templates to raise the level of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-raise)

[T.2: Use templates to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-algo) [express algorithms that apply to many](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-algo)

[T.3: Use templates to express](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-cont)

[T.4: Use templates to express syntax](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-expr)

[T.5: Combine](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-generic-oo) [generic and OO techniques to amplify](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-generic-oo)

[T.10: Specify concepts for all template](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-concepts)

[T.11: Whenever possible use standard](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-std-concepts)

[T.12: Prefer concept names over auto](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-auto)

[T.13: Prefer the shorthand notation for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-shorthand) [simple, single-type argument](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-shorthand)

[their strengths, not their costs.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-generic-oo)

[references to consts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-ref)

[abstraction of code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-raise)

[argument types.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-algo)

[containers and ranges.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-cont)

[tree manipulation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-expr)

[arguments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-concepts)

[concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-std-concepts)

[concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-shorthand)

358 of 371

[for local variables.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-auto)

[construction.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rconst-const)

AUTOSAR AP Release 17-03

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

principle; There is no need for a new

part of the C++14

part of the C++14

part of the C++14

part of the C++14

rule.

rule.

rule.

rule.

rule.

Language Standard.

Language Standard.

Language Standard.

Language Standard.

[T.22: Specify axioms for concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-axiom) 4 - Rejected Concepts are not

[T.20: Avoid "concepts" without](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-low)

[T.21: Require a complete set of](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#RT-operations)

[T.23: Differentiate a refined concept](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-refine) [from its more general case by adding](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-refine)

[T.24: Use tag classes or traits to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag) [differentiate concepts that differ only in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag)

[T.25: Avoid complementary](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-not)

[T.26: Prefer to define concepts in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-use) [terms of use-patterns rather than](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-use)

[T.40: Use function objects to pass](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-fo)

[T.41: Require only essential properties](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-essential)

[T.42: Use template aliases to simplify](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-alias) [notation and hide implementation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-alias)

[T.43: Prefer using over typedef for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-using)

[T.44: Use function templates to deduce](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-deduce) [class template argument types \(where](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-deduce)

[meaningful semantics.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-low)

[operations for a concept.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#RT-operations)

[new use patterns..](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-refine)

[semantics..](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag)

[constraints.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-not)

[simple syntax.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-use)

[details.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-alias)

[feasible\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-deduce)

359 of 371

[defining aliases.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-using)

[operations to algorithms.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-fo)

[in a template's concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-essential)

AUTOSAR AP Release 17-03

part of the C++14

part of the C++14

part of the C++14

part of the C++14

part of the C++14

part of the C++14

part of the C++14

principle; There is no need for a new

part of the C++14

Language Standard.

Language Standard.

Language Standard.

Language Standard.

Language Standard.

Language Standard.

Language Standard.

rule.

Language Standard.

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Concepts are not

4 - Rejected Implementation

4 - Rejected Concepts are not

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

5 - Not yet analyzed - -

5 - Not yet analyzed - -

2 - Small differences [A7-1-6](#page-100-0)

— AUTOSAR CONFIDENTIAL —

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

5 - Not yet analyzed - -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

— AUTOSAR CONFIDENTIAL —

2 - Small differences [A8-4-1](#page-115-1)

2 - Small differences [A14-1-1,](#page-175-2)

2 - Small differences [A8-5-2](#page-119-0)

4 - Rejected Implementation

[A14-7-1](#page-178-2)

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

[T.81: Do not mix hierarchies and](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-array)

[T.83: Do not declare a member](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-virtual)

[T.84: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-abi) [a non-template core implementation to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-abi) [provide an ABI-stable interface.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-abi)

[T.100: Use variadic templates when](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic) [you need a function that takes a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic) [variable number of arguments of a](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic)

[T.103: Don't use variadic templates for](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic-not)

[T.120: Use](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-metameta) [template metaprogramming only when](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-metameta)

[T.121: Use template](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-emulate) [metaprogramming primarily to emulate](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-emulate)

[T.122: Use templates \(usually template](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tmp) [aliases\) to compute types at compile](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tmp)

[T.123: Use constexpr functions to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-fct) [compute values at compile time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-fct)

[homogeneous argument lists.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic-not)

[implementations of a function.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag-dispatch)

[templates to avoid ambiguities.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-cast)

[with common names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-visible)

[erasure.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-erasure)

[dependencies.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-depend)

[base class.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-nondependent)

[T.65:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tag-dispatch)

[members \(SCARY\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-scary)

[customization point.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-customization)

[function template virtual.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-virtual)

[variety of types.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-variadic)

[you really need to.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-metameta)

[concepts.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-emulate)

[time.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-tmp)

360 of 371

[hierarchy.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-hier)

[arrays.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-array)

AUTOSAR AP Release 17-03

principle; There is no need for a new

rule.

4 - Rejected

[CPL.1: Prefer C++ to C.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-C) 2 - Small differences [A17-1-1,](#page-250-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

3 - Significant differences [A3-1-2,](#page-44-1) [A3-](#page-44-0)

2 - Small differences [A3-1-1](#page-43-1)

2 - Small differences [M3-2-2,](#page-45-0) [A3-](#page-46-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

5 - Not yet analyzed - -

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [M16-0-1](#page-242-0)

2 - Small differences [M7-3-6](#page-108-0)

2 - Small differences [M16-2-3](#page-244-0)

2 - Small differences [M7-3-3](#page-108-0)

— AUTOSAR CONFIDENTIAL —

[A14-8-1](#page-180-0)

[A18-0-1](#page-252-1)

[1-3](#page-44-0)

[3-1](#page-46-0)

For header file names, AUTOSAR C++ Coding Guidelines allows either ".h", ".hpp" or ".hxx" extension.

2 - Small differences [M14-8-1,](#page-180-0)

2 - Small differences [A14-1-1](#page-175-2)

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

[used in multiple source files.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-declaration-header)

[file\(s\) that defines its interface.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-consistency)

[declarations in a file.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-include-order)

[among source files.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-cycles)

[concept using static\\_assert.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-check-class)

[compile the C code as C++.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-subset)

[TMP facilities.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-std-tmp)

[existing library.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lib)

[place only.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-lambda)

[templates.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-specialize-function)

[interfaces.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rcpl-interface)

[convention.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-file-suffix)

[definitions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-inline)

[a header file.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-using-directive)

[files.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-guards)

[a header.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rs-unnamed)

361 of 371

[potential for reuse.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-name)

[simplify notation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-var)

[nongeneric code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rt-nongeneric)

4 - Rejected Design

5 - Not yet analyzed Not yet analyzed,

2 - Small differences [A18-1-1](#page-253-0)

2 - Small differences [M5-2-2](#page-74-0)

2 - Small differences [A5-2-3](#page-77-0)

2 - Small differences [A5-2-2](#page-76-0)

2 - Small differences [M8-5-1](#page-117-0)

2 - Small differences [M8-5-1](#page-117-0)

2 - Small differences [M9-5-1](#page-127-0)

2 - Small differences [A8-4-1](#page-115-1)

2 - Small differences [M5-0-15](#page-64-0)

2 - Small differences [A5-2-5](#page-79-0)

— AUTOSAR CONFIDENTIAL —

5 - Not yet analyzed - -

4 - Rejected AUTOSAR C++

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

[SL.1: Use libraries wherever possible.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-lib) 4 - Rejected Design

[SL.io.50: Avoid endl.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rio-endl) 5 - Not yet analyzed - -

[Type.1: Don't use reinterpret\\_cast.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-reinterpretcast) 2 - Small differences [A5-2-4](#page-78-0)

[Bounds.3: No array-to-pointer decay.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-decay) 2 - Small differences [M5-2-12](#page-82-1)

[SL.2: Prefer the standard library to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-sl)

[SL.con.1: Prefer using STL array or](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-arrays)

[SL.con.2: Prefer using STL vector by](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-vector) [default unless you have a reason to](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-vector)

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

[dynamic\\_cast instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-downcast)

[away const \(i.e., at all\).](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-constcast)

[has been initialized.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-init)

[Use span instead.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-arithmetic)

[bounds-checked.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-stdlib)

362 of 371

[constant expressions.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-bounds-arrayindex)

[be clearly stated in code.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-comments)

[variable.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-memberinit)

[other libraries.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rsl-sl)

[Type.2:](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Pro-type-downcast)

AUTOSAR AP Release 17-03

rule.

rule.

principle; There is no need for a new

principle; There is no need for a new

this rule will be address later.

Coding Guidelines does not introduce rules related to coding style or

naming convention.

[NL.2: State intent in comments.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-comments-intent) 4 - Rejected AUTOSAR C++

[NL.3: Keep comments crisp.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-comments-crisp) 4 - Rejected AUTOSAR C++

[NL.8: Use a consistent naming style.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name) 4 - Rejected AUTOSAR C++

— AUTOSAR CONFIDENTIAL —

[NL.4: Maintain a consistent indentation](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-indent)

[NL.5 Don't encode type information in](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-type)

[NL.7: Make the length of a name](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-length) [roughly proportional to the length of its](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-length)

[style.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-indent)

[names.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-type)

[scope.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-name-length)

363 of 371

AUTOSAR AP Release 17-03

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

[NL.10: Avoid CamelCase.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-camel) 4 - Rejected AUTOSAR C++

[NL.15: Use spaces sparingly.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-space) 4 - Rejected AUTOSAR C++

[NL.17: Use K&R-derived layout.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-knr) 4 - Rejected AUTOSAR C++

2 - Small differences [M2-10-1](#page-35-1)

— AUTOSAR CONFIDENTIAL —

[NL.9: Use ALL\\_CAPS for macro](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-all-caps)

[NL.16: Use a conventional class](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-order)

[NL.18: Use C++-style declarator](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-ptr)

[NL.19: Avoid names that are easily](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-misread)

[NL.20: Don't place two statements on](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-stmt)

[layout.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-ptr)

[misread.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-misread)

364 of 371

[the same line.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-stmt)

[member declaration order.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-order)

[names only.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-all-caps)

AUTOSAR AP Release 17-03

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

Coding Guidelines does not introduce rules related to coding style or

declarations only.

naming convention.

naming convention.

naming convention.

naming convention.

naming convention.

naming convention.

4 - Rejected AUTOSAR C++

4 - Rejected AUTOSAR C++

4 - Rejected AUTOSAR C++

3 - Significant differences [A7-1-7](#page-101-0) It is required for

**Table A.5: ISOCPP**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

2 - Small differences [A7-1-7](#page-101-0)

5 - Not yet analyzed - -

5 - Not yet analyzed - -

[NL.21: Declare one name \(only\) per](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-dcl)

[NL.25: Don't use void as an argument](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-void)

[NL.26: Use conventional const](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-const)

[declaration.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-dcl)

[type.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-void)

[notation.](http://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines#Rl-const)

365 of 371

<span id="page-365-2"></span>Real-time application (RTA) A real-time application is a program that guarantees response

cvalue expression An expression that should not undergo further conversions, either

<span id="page-365-1"></span>Ownership Ownership of a resource means that the resource's lifetime is

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

implicitly or explicitly, is called a cvalue expression.

hardware platform.

MISRA Motor Industry Software Reliability Association.

instance lifetime.

HIC++ High Integrity C++ Coding Standard.

within defined time constraints. The latency must be less than a defined value, usually measured in seconds or milliseconds. Whether or not a given application program qualifies as an RTA depends on the worst-case execution time (WCET) - the maximum length of time a defined task requires on a given

fully managed by the single class instance or tied with the class

<span id="page-365-0"></span>**B Glossary**

366 of 371

**Abbreviation / Acronym: Description:**

program.

unit where it is odr-used.

requires it to be complete.

long as all of the following is true:

One definition rule The rule states that:

AUTOSAR AP Release 17-03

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

367 of 371

declarations, but only one definition is allowed.

<span id="page-367-0"></span>POD Type POD (Plain Old Data) type is the type that is compatible with

• has no virtual functions

• has a trivial destructor • has a default constructor

members

• has no virtual base classes

directly in its binary form.

<span id="page-367-2"></span>Trivially Copyable Class A class that:

<span id="page-367-1"></span>Standard-Layout Class A class that:

368 of 371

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

<span id="page-368-0"></span>Dataflow Anomaly The state of a variable at a point in a program can be described using the following terms:

an expression).

before the specified use.

never subsequently used.

with no intermediate use.

Dead Code Dead code (also known as redundant code) consists of evaluated

Unreachable Code Unreachable code is code to which there is no syntactic (control

<span id="page-368-2"></span>Diamond Problem The "diamond problem" is an ambiguity that arises when two

<span id="page-368-3"></span>Interface class An interface class is a class which has following properties:

constexpr

basic formats.

requirement.

369 of 371

<span id="page-368-1"></span>Extended precision format The IEEE Standard for Floating-Point Arithmetic (IEEE 754)

<span id="page-368-4"></span>Fundamental types C++ built-in types defined in C++ Language Standard [\[3\]](#page-276-1) in

— AUTOSAR CONFIDENTIAL —

See: [Wikipedia.org](https://en.wikipedia.org/wiki/Multiple_inheritance) for more details.

a value.

defined:

indirectly.

AUTOSAR AP Release 17-03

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

<span id="page-369-5"></span>Scalar types A scalar type is a type that provides built-in functionality for the

• floating point types

lvalue An lvalue represents an object that occupies identifiable location

xvalue An xvalue refers to an object, usually near the end of its lifetime, so that its resources may be moved.

<span id="page-369-6"></span>prvalue A prvalue is an rvalue that is not an xvalue, e.g. a literal (such as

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

<span id="page-369-0"></span>Implicitly-defined default

<span id="page-369-1"></span>Implicitly-defined copy

<span id="page-369-2"></span>Implicitly-defined move

<span id="page-369-3"></span>Implicitly-defined copy

<span id="page-369-4"></span>Implicitly-defined move

assignment operator

assignment operator

370 of 371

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

<span id="page-370-0"></span>Implicitly-defined destructor Implicitly-defined destructor has an empty body. After the body of

the destructors of all virtual bases.

**Table B.1: table:acronyms**

— AUTOSAR CONFIDENTIAL —

Document ID 839: AUTOSAR\_RS\_CPP14Guidelines

371 of 371

the destructor is executed, the destructors for all non-static nonvariant data members of the class are called, in reverse order of declaration. Then it calls destructors of all direct non-virtual base classes, in reverse order of construction, and then it calls