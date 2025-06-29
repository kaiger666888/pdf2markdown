**Document Title** General Requirements specific to

1 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Document Identification No** 714

Adaptive Platform

Platform

• Naming conventions for L&T Context ID

**Document Change History**

• Clarifications

• Clarifications

published

• Uptracing to RS Main fixed

for vendor-specific use

member functions added

• Support of C++ 14 added

• No content changes.

document given

• More design guidelines added

• More details to clause 1 Scope of

• Former chapter 4.3 on Design

Non-functional requirements

revised: [\[RS\\_AP\\_00111\]](#page-8-0),

deleted: [RS\_AP\_00117],

[RS\_AP\_00118]

5

2 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

• Following requirements have been

[RS\_AP\_00113], [\[RS\\_AP\\_00114\]](#page-9-0), [\[RS\\_AP\\_00115\]](#page-10-0), [\[RS\\_AP\\_00122\]](#page-11-0), [\[RS\\_AP\\_00120\]](#page-12-0), [\[RS\\_AP\\_00121\]](#page-12-1), [\[RS\\_AP\\_00124\]](#page-13-0), [\[RS\\_AP\\_00125\]](#page-13-1)

• Following requirements have been

5

• Guidance on error handling added

• More design guidelines for special

• the sub-namespace ::internal is reserved

• Changed Document Status from Final to

requirements putted below chapter 4.2

• More design guidelines added

added

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

Platform

4 • Following requirements have been

[\[RS\\_AP\\_00128\]](#page-22-0), [\[RS\\_AP\\_00129\]](#page-19-1), [\[RS\\_AP\\_00130\]](#page-8-1), [RS\_AP\_00131], [\[RS\\_AP\\_00132\]](#page-15-0), [\[RS\\_AP\\_00134\]](#page-15-1)

• Text entry for Supporting Material for

• Text entry for Supporting Material for [\[RS\\_AP\\_00114\]](#page-9-0) only refers now to

• Description of [\[RS\\_AP\\_00115\]](#page-10-0) revised

• Description of [\[RS\\_AP\\_00116\]](#page-11-1), [RS\_AP\_00117], [RS\_AP\_00118], [\[RS\\_AP\\_00120\]](#page-12-0), [\[RS\\_AP\\_00121\]](#page-12-1), [\[RS\\_AP\\_00124\]](#page-13-0), [\[RS\\_AP\\_00125\]](#page-13-1) revised (in general "all ara libraries" changed to "all functional clusters").

added: [\[RS\\_AP\\_00127\]](#page-19-0),

[\[RS\\_AP\\_00111\]](#page-8-0)

ISO/IEC 14882

• Minor fixes

• Initial release

3 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Platform

[1 Scope of this document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms and Abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-2) 9

[5 Requirements Tracing](#page-24-0) 25

[6 References](#page-25-0) 26

[7 Change History of this Document](#page-26-0) 27

5 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

[7.1 Change History of this document according to AUTOSAR Release 23-11](#page-26-1) 27 [7.1.1 Added Requirements in R23-11](#page-26-2) . . . . . . . . . . . . . . . . . 27 [7.1.2 Changed Requirements in R23-11](#page-26-3) . . . . . . . . . . . . . . . . 27 [7.1.3 Deleted Requirements in R23-11](#page-26-4) . . . . . . . . . . . . . . . . . 27 [7.2 Change History of this document according to AUTOSAR Release 22-11](#page-26-5) 27 [7.2.1 Added Requirements in R22-11](#page-26-6) . . . . . . . . . . . . . . . . . 27 [7.2.2 Changed Requirements in R22-11](#page-27-0) . . . . . . . . . . . . . . . . 28 [7.2.3 Deleted Requirements in R22-11](#page-27-1) . . . . . . . . . . . . . . . . . 28 [7.3 Change History of this document according to AUTOSAR Release 21-11](#page-27-2) 28 [7.3.1 Added Requirements in R21-11](#page-27-3) . . . . . . . . . . . . . . . . . 28 [7.3.2 Changed Requirements in R21-11](#page-28-0) . . . . . . . . . . . . . . . . 29 [7.3.3 Deleted Requirements in R21-11](#page-28-1) . . . . . . . . . . . . . . . . . 29 [7.4 Change History of this document according to AUTOSAR Release 20-11](#page-28-2) 29 [7.4.1 Added Requirements in R20-11](#page-28-3) . . . . . . . . . . . . . . . . . 29 [7.4.2 Changed Requirements in R20-11](#page-29-0) . . . . . . . . . . . . . . . . 30 [7.4.3 Deleted Requirements in R20-11](#page-29-1) . . . . . . . . . . . . . . . . . 30 [7.5 Change History of this document according to AUTOSAR Release 19-11](#page-29-2) 30 [7.5.1 Added Requirements in 19-11](#page-29-3) . . . . . . . . . . . . . . . . . . 30 [7.5.2 Changed Requirements in 19-11](#page-29-4) . . . . . . . . . . . . . . . . . 30 [7.5.3 Deleted Requirements in 19-11](#page-30-0) . . . . . . . . . . . . . . . . . . 31

[4.1 Functional overview](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Non-functional Requirements](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.2.1 Design Requirements](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.2 Error handling](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

**Contents**

Platform

<span id="page-5-0"></span>**1 Scope of this document**

The goal of this document is to define a common set of basic requirements that apply to all **SWS documents** of the Adaptive Platform. Adaptive applications and functional

6 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

cluster internals does not need to comply to these requirements.

Platform

<span id="page-6-0"></span>**2 Conventions to be used**

([\[1\]](#page-25-1)).

Traceability ([\[1\]](#page-25-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

7 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

Platform

<span id="page-7-0"></span>**3 Acronyms and Abbreviations**

included in the [\[2,](#page-25-2) AUTOSAR glossary].

There are no acronyms and abbreviations relevant within this document that are not

8 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

Platform

<span id="page-8-2"></span>**4 Requirements Specification**

<span id="page-8-4"></span>**4.2 Non-functional Requirements**

*Rationale:* Ensure reuse of existing IPs.

**portability for AUTOSAR Adaptive applications.** d

Adaptive Platform.

<span id="page-8-0"></span>**[RS\_AP\_00111] The AUTOSAR Adaptive Platform shall support source code**

*Use Case:* Integration of Adaptive Applications developed on different implementations of

from the designated minimum C++ language version.

namespace ara or any of its direct sub-namespaces.

<span id="page-8-1"></span>**[RS\_AP\_00130] AUTOSAR Adaptive Platform shall represent a rich and modern**

*Description:* AUTOSAR Adaptive Platform shall represent a rich and modern programming

9 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

Any implementation of the Adaptive Platform shall allow successful compilation and linking of an Adaptive Application that uses ARA only as specified in the standard. No changes to the source code, and no conditional compilation constructs shall be necessary for this, if the application only uses constructs

The implementation may provide proprietary, non-ARA interfaces, as long as they are not contradicting with the AP standard. However, an implementation shall not add declarations or definitions that are not specified in an SWS to the

Programmer productivity is an important aspect of any software framework. By providing and using advanced types and APIs, productivity is improved, and the

Some of these advanced types and APIs might be originally designed by AUTOSAR, whereas others might be back-ported from more recent C++

*Description:* The AUTOSAR Adaptive platform shall support source code portability.

<span id="page-8-3"></span>**4.1 Functional overview**

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00150\)](#page-24-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-24-2)*

**programming environment.** d

–

environment

platform's attractiveness increases.

standards than defined by [\[RS\\_AP\\_00114\]](#page-9-0).

Platform

<span id="page-9-1"></span>**4.2.1 Design Requirements**

*Dependencies:* RS\_Main\_00513

c*[\(RS\\_Main\\_00001,](#page-24-3) [RS\\_Main\\_00060\)](#page-24-4)*

<span id="page-9-2"></span>**[RS\_AP\_00151] C++ Core Guidelines.** d

MISRA C++.

c*[\(RS\\_Main\\_00011,](#page-24-5) [RS\\_Main\\_00350\)](#page-24-6)*

"C++ Core Guidelines" [\[3\]](#page-25-3):

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

<span id="page-9-0"></span>**[RS\_AP\_00114] C++ interface shall be compatible with C++14.** d

support newer build systems).

ISO/IEC 14882

*Description:* The interface of AUTOSAR Adaptive Platform shall be compatible with C++14.

performance-critical and real-time applications.

The interface of AUTOSAR Adaptive platform is designed to be compatible with C++14 due to high availability of C++14 compiler for embedded devices. Nevertheless projects are free to use newer C++ version like C++17. Adaptive Platform vendors may restrict their package to a newer C++ version (e.g. to

To manage the complexity of the application development, the Adaptive platform shall support object-oriented programming. C++ is the programming language which supports object-oriented programming and is best suited for

AUTOSAR C++ APIs should follow the "C++ Core Guidelines".

https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines

10 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

The exceptions for hard-real-time systems shall apply. The AUTOSAR guidelines defined in RS-General shall overrule the "C++ Core Guidelines" in case of conflict. If a part of the AUTOSAR C++ API cannot follow the "C++ Core Guidelines" for some other reason, its specification shall state the rationale (how this is done in detail, shall be aligned with the Architecture group)

These guidelines are well accepted in the market. Their aim is to help C++ programmers writing simpler, more efficient, more maintainable code.

Specific guidelines for the automotive domain for C++ 14 are not available. When the upcoming version of the MISRA C++ standard is published, this decision/requirement may be replaced by a decision/requirement to follow

Platform

<span id="page-10-1"></span>**[RS\_AP\_00150]Provide only interfaces that are intended to be used by AUTOSAR**

level or in platform extension APIs

• C++ SFINAE techniques of any kind

• Private members of classes

details are on the platform vendor.

• Implementation inheritance in the public APIs

It is explicitly prohibited to standardize implementation details, like:

• Classes, base-classes, functions etc. that are not used on the application

Provide only narrow interfaces to avoid coupling to implementation details. Hide implementation details because by AUTOSAR definition the implementation

The namespace of Adaptive Platform in global scope shall be "ara". Within "ara" namespace each Functional Cluster shall have exactly one own

*Description:* Within each Functional Cluster's namespace, the sub-namespace ::internal

11 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

shall be reserved for vendor-specific use.

namespace with its shortname (defined in [\[4\]](#page-25-4)). No other namespaces directly below "ara" are allowed. All names shall use lower-case only. Underscores may

**applications and other Functional Clusters.** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

–

c*[\(RS\\_Main\\_00011,](#page-24-5) [RS\\_Main\\_00350\)](#page-24-6)*

<span id="page-10-0"></span>**[RS\_AP\_00115] Public namespaces.** d

be used. *Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-24-7) [RS\\_Main\\_00150\)](#page-24-1)*

c*[\(RS\\_Main\\_00500,](#page-24-7) [RS\\_Main\\_00150\)](#page-24-1)*

<span id="page-10-2"></span>**[RS\_AP\_00154] Internal namespaces.** d

Platform

All Functional Clusters shall provide a self-contained header file for each public class (except scoped enum and exceptions). The header file name shall be

For all Functional Clusters the name of their public types - classes, structs, type

• underscores shall not be used. Except for fixed width integer types, postfix \_t

**exception:** all requirements and expectations that the C++ language standard or the C++ standard library place on the naming of certain symbols shall be heeded for all types and functions. Examples: nested type definitions that help

with template metaprogramming such as value\_type, size\_type etc.

12 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

<https://google.github.io/styleguide/cppguide.html>

<span id="page-11-1"></span>**[RS\_AP\_00116] Header file name.** d

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-24-7) [RS\\_Main\\_00150\)](#page-24-1)*

*Use Case:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-24-7) [RS\\_Main\\_00150\)](#page-24-1)*

**STL:** see [\[6\]](#page-25-6)

**CamelCase:** see [\[5\]](#page-25-5)

**Google C++ Style Guide:** see [\[7\]](#page-25-7)

<span id="page-11-0"></span>**[RS\_AP\_00122] Type names.** d

derived from the class name.

Google C++ Style Guide:

shall not be used.

aliases, and type template parameters

Further the following exception is given:

• shall be standardized in upper camel case.

• capitalized acronyms shall be used as single words.

All header file names shall have the extensions .h.

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* –

*Dependencies:* – *Use Case:* – Platform

For all Functional Clusters, the name of their public methods and functions shall use upper camel case. Further underscores shall not be used. Capitalized

**exception 1:** any function that fundamentally replicates a function which has been defined by an external standard (including, but not limited to, the C++ standard) shall keep that external standard's naming rules for that function, and for all symbols associated with it, including any external functions that

**exception 2:** all requirements and expectations that the C++ language

For the exceptions mentioned above the following rationals are given:

by the C++ standard. Amongst these are: all operator functions,

standard or the C++ standard library place on the naming of certain symbols

**Rational for exception 2:** Certain special member functions and types cannot adopt the principal AUTOSAR naming rules, because their naming is defined

begin()/end() and all their variations, and virtual functions inherited from base

For all Functional Clusters, the name of parameters in public methods shall use

lower camel case. Further underscores shall not be used. Capitalized

13 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

<span id="page-12-0"></span>**[RS\_AP\_00120] Method and Function names.** d

acronyms shall be used as single words. Further the following exceptions are given:

are highly integrated with it.

shall be heeded for all functions.

classes of the C++ standard library.

**Google C++ Style Guide:** see [\[7\]](#page-25-7)

acronyms shall be used as single words.

**CamelCase:** see [\[5\]](#page-25-5)

**STL:** see [\[6\]](#page-25-6)

c*[\(RS\\_Main\\_00500,](#page-24-7) [RS\\_Main\\_00150\)](#page-24-1)*

<span id="page-12-1"></span>**[RS\_AP\_00121] Parameter names.** d

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-24-7) [RS\\_Main\\_00150\)](#page-24-1)*

CamelCase: see [\[5\]](#page-25-5)

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* – Platform

For all Functional Clusters, the name of their public variables (like Common Variable names, Class Data Members and Struct Data Members) shall use lower camel case. Further underscores shall not be used. Capitalized

For all Functional Clusters, the name of public enumerations shall use upper camel case. The individual enumerators and constants shall be written with a leading "k" followed by upper camel case. Further underscores shall not be

Out parameters shall not be used for returning values except for "expensive" in-place modifications. An example for such an exception would be the

repeated retrieval of very large values using the same buffer to avoid repeated

• See ArcDecision in FO\_EXP\_SWArchitecturalDecisions [\[8\]](#page-25-8) *Usage of out*

• C++ Core Guidelines [\[3\]](#page-25-3): F.20: For "out" output values, prefer return values

14 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

used. Capitalized acronyms shall be used as single words.

acronyms shall be used as single words.

<span id="page-13-0"></span>**[RS\_AP\_00124] Variable names.** d

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-24-7) [RS\\_Main\\_00150\)](#page-24-1)*

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-24-7) [RS\\_Main\\_00150\)](#page-24-1)*

<span id="page-13-2"></span>**[RS\_AP\_00141] Usage of out parameters.** d

*Rationale:* Harmonized look and feel.

CamelCase: see [\[5\]](#page-25-5)

<span id="page-13-1"></span>**[RS\_AP\_00125] Enumerator and constant names.** d

CamelCase: see [\[5\]](#page-25-5)

memory allocations.

*parameters*.

to output parameters.

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00150\)](#page-24-1)*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* – Platform

All API function specifications shall give the exact list of errors (linked to the ErrorDomains which define them) that can originate from them, and which situations can cause which of those errors. Furthermore, for return values (especially integral, floating-point, enumeration, and string), the exact range of

<span id="page-14-0"></span>**[RS\_AP\_00119] Return values / application errors.** d

*Rationale:* Harmonized look and feel.

*Rationale:* Harmonized look and feel.

*Rationale:* Harmonized look and feel.

–

–

–

possible values shall be specified.

<span id="page-14-1"></span>**[RS\_AP\_00138] Return type of asynchronous function calls.** d

<span id="page-14-2"></span>**[RS\_AP\_00139] Return type of synchronous function calls.** d

*Description:* Asynchronous function calls that need to return a value, or that can potentially

*Description:* Synchronous function calls that can potentially fail should use ara::core::Result as return type and use it for returning both values and errors.

15 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

fail should use ara::core::Future as return type.

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00150\)](#page-24-1)*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00150\)](#page-24-1)*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00150\)](#page-24-1)*

*Supporting Material:*

*Supporting Material:*

Platform

<span id="page-15-3"></span>**[RS\_AP\_00142] Handling of unsuccessful operations.** d

non-recoverable ones.

<span id="page-15-0"></span>**[RS\_AP\_00132] noexcept behavior of API functions** d

"narrow contract".

the container must not be empty.

<span id="page-15-1"></span>**[RS\_AP\_00134] noexcept behavior of class destructors** d

*Description:* No class destructor should throw. They should use an explicitly supplied

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012,](#page-24-9) [RS\\_Main\\_00350\)](#page-24-6)*

"noexcept" specifier.

N3279: see [\[9\]](#page-25-9)

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012,](#page-24-9) [RS\\_Main\\_00350\)](#page-24-6)*

<span id="page-15-2"></span>**[RS\_AP\_00133] noexcept behavior of move and swap operations** d

should use a conditional noexcept specification.

5

16 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

*Rationale:* – *Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* –

*Rationale:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

–

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00011\)](#page-24-5)*

*Use Case:* Safety-related projects

*Use Case:* Safety-related projects

*Supporting Material:*

*Description:* Functional Clusters shall differentiate recoverable unsuccessful operations from

*Description:* Each library function having a wide contract that cannot throw or shall never throw should be marked as unconditionally noexcept.

> A function has a "wide contract" if it does not specify any undefined behavior. It therefore does not put any additional runtime constraints on its arguments, any object state, or any global state. The opposite of a "wide contract" is called a

> An example of a function with a wide contract would be ara::core::Vector <T>::size(). An example of a function with a narrow contract would be ara::core::Vector<T>::front(), because it has the precondition that

> If a library swap function, move-constructor, or move-assignment operator is conditionally-wide (i.e. can be proven to not throw by applying the noexcept operator) then it should be marked as conditionally noexcept. No other function

Platform

4

<span id="page-16-1"></span>**[RS\_AP\_00153] Assignment operators should restrict "this" to lvalues** d

*Description:* All specifications of assignment operators should be declared with the

Assigning to temporaries is rarely, if ever, useful, and is more likely the result of a programming mistake. Adding the "&" ref-qualifier lets the compiler detect

If the construction of an object can fail in a way that is recoverable by the caller, the class shall have named constructors returning a Result in addition to its regular constructors. Unless other considerations apply, the name of a named constructor should be *Create*, and its arguments shall be the same as those of the corresponding regular constructor. Named constructors shall be marked as

• See ArcDecision in FO\_EXP\_SWArchitecturalDecisions [\[8\]](#page-25-8) *Usage of named*

• C++ Core Guidelines [\[3\]](#page-25-3): C.42: If a constructor cannot construct a valid

*Rationale:* – *Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-24-2)*

*Dependencies:* – *Use Case:* –

*Use Case:* Safety-related projects

*Use Case:* Safety-related projects

noexcept.

N3279: see [\[9\]](#page-25-9)

ref-qualifier &.

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012,](#page-24-9) [RS\\_Main\\_00350\)](#page-24-6)*

and reject such code.

HIC++ v4.0, see [\[10\]](#page-25-10)

<span id="page-16-0"></span>**[RS\_AP\_00144] Availability of a named constructor.** d

*Rationale:* All objects should be valid after their construction.

object, throw an exception.

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012,](#page-24-9) [RS\\_Main\\_00350\)](#page-24-6)*

*constructors for exception-less object creation*

17 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

Platform

Calling a constructor that may throw exceptions as part of its defined behavior shall result in a compilation error if the compiler toolchain does not support exceptions. The compilation error shall result from a static\_assert with the error

Unintended calls to constructors that may throw exceptions are detected at compile time. static\_assert is the only viable option. Declaring the constructor protected or private is more complicated. Moreover, static\_assert supports a

The rule of five shall apply. If it is necessary to define or =delete any copy, move, or destructor function, define or =delete them all. It is necessary to define own constructors, if the default (or implicit created) constructors will not

• See ArcDecision in FO\_EXP\_SWArchitecturalDecisions [\[8\]](#page-25-8) *Usage of named*

**–** C.21: If you define or =delete any copy, move, or destructor function, define

message "This constructor requires exception support.".

customized error message which explicitly states the cause.

<span id="page-17-0"></span>**[RS\_AP\_00152] Faults inside constructor.** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

–

*Rationale:* Consistency.

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00011\)](#page-24-5)*

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012,](#page-24-9) [RS\\_Main\\_00350\)](#page-24-6)*

<span id="page-17-1"></span>**[RS\_AP\_00145] Availability of special member functions.** d

• C++ Core Guidelines [\[3\]](#page-25-3):

or =delete them all

create valid and fully initialized object.

*constructors for exception-less object creation*

**–** C.41: A constructor should create a fully initialized object

18 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

Platform

<span id="page-18-0"></span>**[RS\_AP\_00146] Classes whose construction requires interaction by the ARA**

*Rationale:* To show the intent that this class is not intended to be constructible by the

<span id="page-18-1"></span>**[RS\_AP\_00147] Classes that are created with an InstanceSpecifier as an argu-**

19 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

*constructors for exception-less object creation*

• set copy constructor and operator to deleted,

*Rationale:* To only have one way to construct the object and register the internals.

*constructors for exception-less object creation*

not constructable by definition.

application.

**ment are not copyable, but at most movable.** d

A class which is not intended to be constructible by application shall delete the ¯ default constructor. This does not apply to abstract base classes, as they are

See ArcDecision in FO\_EXP\_SWArchitecturalDecisions [\[8\]](#page-25-8) *Usage of named*

Classes that are created with an InstanceSpecifer as an argument shall:

• optionally have a non-throwing move constructor and operator (noexcept).

See ArcDecision in FO\_EXP\_SWArchitecturalDecisions [\[8\]](#page-25-8) *Usage of named*

**framework.** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00011\)](#page-24-5)*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00011\)](#page-24-5)*

Platform

<span id="page-19-0"></span>**[RS\_AP\_00127] Usage of ara::core types.** d

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012,](#page-24-9) [RS\\_Main\\_00350\)](#page-24-6)*

<span id="page-19-2"></span>**[RS\_AP\_00143] Use 32-bit integral types by default.** d

32-bit types over 16-bit or 8-bit ones. *Rationale:* Many CPUs lack instructions to handle such types efficiently.

**allow implementation without dynamic memory allocation.** d

and its programs.

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012,](#page-24-9) [RS\\_Main\\_00350\)](#page-24-6)*

*Use Case:* Safety related projects

*allocation*.

–

–

*Rationale:* – *Dependencies:* –

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00002\)](#page-24-10)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

*Description:* ARA interface shall use ara::core types instead of C++ standard types if

*Use Case:* The ara::core types shall define common types in AP. Furthermore, it allows

*Description:* Type aliases to integral types, and scoped enum base types should prefer

<span id="page-19-1"></span>**[RS\_AP\_00129] Public types defined by functional clusters shall be designed to**

20 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

Public types defined by functional clusters shall be designed to allow implementation without dynamic memory allocation after the init-phase (i.e.

after reaching Execution State Running of Execution Management).

Memory allocator used in the project needs to guarantee that memory

allocation and deallocation are executed within defined time constraints that are appropriate for the response time constraints defined for the real-time system

See ArcDecision in FO\_EXP\_SWArchitecturalDecisions [\[8\]](#page-25-8) *Dynamic memory*

platform vendors to e.g. make use of own allocators for safety related projects.

ara::core provides the equivalent types.

Platform

APIs shall be designed in a way that the ownership of each data is unique. This is achieved either by transferring ownership between caller and callee (e.g. by means of std::move) or by creating a copy of data at the receiver. In case of ownership transfer usage of unique\_ptr instead of shared\_ptr shall be used. In case of asynchronous operations the type ara::core::Future shall be used to

See ArcDecision in FO\_EXP\_SWArchitecturalDecisions [\[8\]](#page-25-8) *Use of local proxy*

<span id="page-20-0"></span>**[RS\_AP\_00135] Avoidance of shared ownership.** d

avoid introduction of own shared states.

*objects for shared access to objects*.

(including the rationale as a note).

<span id="page-20-2"></span>**[RS\_AP\_00137] Connecting run-time interface with model.** d

*Rationale:* Decoupling of interfaces and harmonized look and feel.

for destruction) to manage.

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012,](#page-24-9) [RS\\_Main\\_00350\)](#page-24-6)*

*Use Case:* Compatibility of strings in the platform

UTF-8: ISO/IEC 10646

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012,](#page-24-9) [RS\\_Main\\_00350\)](#page-24-6)*

<span id="page-20-1"></span>**[RS\_AP\_00136] Usage of string types.** d

*Rationale:* Harmonized usage

*Rationale:* Unique ownership is conceptually simpler and more predictable (responsibility

The default encoding of any string type (like ara::core::String or

ara::core::StringView) in the ARA interfaces shall be UTF-8. In case the encoding is deviating from UTF-8, it shall be documented in the API definition

Any reference of an API on application level to another element in the model shall refer to the other element using an ara::core::InstanceSpecifier. Modeling

references to other elements in the model, such as FC-defined IDs are allowed.

shall be done with PortPrototypes. No alternative methods of creating

21 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00150\)](#page-24-1)*

–

*Dependencies:* –

*Dependencies:* – *Use Case:* – Platform

<span id="page-21-0"></span>**[RS\_AP\_00140] Usage of "final specifier" in ara types.** d

base class.

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012\)](#page-24-9)*

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012\)](#page-24-9)*

–

*Dependencies:* PRS\_Dlt\_01054

*Use Case:* Avoid naming clashes.

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00011\)](#page-24-5)*

*Supporting Material:*

*Rationale:*

*Description:* ARA types shall use the "final specifier", unless they are meant to be used as a

when deriving of a type which is not prepared for sub-classing.

See ArcDecision in FO\_EXP\_SWArchitecturalDecisions [\[8\]](#page-25-8) *Types defined in*

The according RQ of the "C++ core guidelines" are too weak .. (they state, that it needs to be made sure that a default argument is always the same) ... this

C++ Core Guidelines [\[3\]](#page-25-3): C.140: Do not provide different default arguments for

would lead to code duplication with dependencies and high risks of inconsistencies, which can easily lead to unexpected behavior.

*Rationale:* Clear expression of the design (class hierarchy). Avoid problems that arise

*the Adaptive Runtime for Applications should be final*.

<span id="page-21-1"></span>**[RS\_AP\_00148] Default arguments are not allowed in virtual functions.** d

*Description:* Default arguments shall not be used at all in virtual functions.

a virtual function and an overrider

*Description:* If a cluster needs an explicit (de)initialization, it shall use

*Rationale:* Avoidance of cluster-specific initialization functions.

<span id="page-21-3"></span>**[RS\_AP\_00156] Naming conventions for L&T Context ID.** d

IDs of 4 chars length.

ara::core::(De)/Initialize.

<span id="page-21-2"></span>**[RS\_AP\_00155] Avoidance of cluster-specific initialization functions.** d

*Description:* Context IDs short names shall be 4 characters long with a prefix "#" (U+0023)

5

22 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

and predefined for each Functioanl Cluster in TR-FunctionalClusterList [\[4\]](#page-25-4).

All AUTOSAR-defined context IDs are restricted to 4 ASCII characters in order to remain compatible with v1 of the DLT protocol, which only supports context

Platform

4

*Description:* Interfaces shall be designed to report recoverable errors via a suitable return type, such as ara::core::Result or ara::core::Future.

*Rationale:* Few compilers in the market allows to use exceptions in safety related projects.

• avoid "general error"-kinds of errors, e.g. *kGeneralError, kGenericError, kInter-*

Note: It is recommended that error codes are recoverable and not too generic, but also not too specific. It is recommended to use the same error code for the same error reaction. e.g. lost daemon connection, link down, IPC corrupt, TCP/IP driver error, buffer overflow should be merged to the general communication error

• for error codes originating from a 3rd-party standard (e.g. ISO), prefer to take over those error code names as close to the original definitions as possible, even if that violates other of these guidelines (prefer to follow AR formatting, though,

*Description:* Error codes for non-initialized Functional Cluster (i.e. when ara::core::Initialize()

*Rationale:* A call to a non-initialized API is treated as a violation because it is a systematic

5

23 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

*nalError* - always strive to describe concrete error conditions.

*Supporting Material:*

c*[\(RS\\_Main\\_00500\)](#page-24-7)*

<span id="page-22-1"></span>**4.2.2 Error handling**

*Dependencies:* –

in ara::com.

*Dependencies:* –

*Supporting Material:*

–

<span id="page-22-0"></span>**[RS\_AP\_00128] Error reporting.** d

*Use Case:* Safety-related projects

–

**Guidelines on recoverable errors:**

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012,](#page-24-9) [RS\\_Main\\_00350\)](#page-24-6)*

e.g. follow the *kCamelCase* formatting)

<span id="page-22-2"></span>**[RS\_AP\_00149] Guidance on error handling.** d

error.

*Use Case:* Safety-related projects

• avoid to define error codes for non-recoverable errors

has not been called) shall be avoided.

Platform

4

• avoid "...Error" suffixes, e.g. *kBadSomethingError* - all these enum values are

• prefer singular to plural form, e.g. prefer *kInvalidArgument* over *kInvalidArgu-*

• prefer to omit predicates, e.g. prefer *kSomethingNotValid* over *kSome-*

• American English has to be used: e.g. modeled(AE) over modelled(BE)

• get rid of redundant suffixes like "error" (e.g. by more fine-grained errors), or "is". Example: Communication\*Is\*Lost\*Error\* vs CommunicationLost (last should be

• verbs should be avoided. If it is unavoidable past is preferred, e.g. ...Failed and

• Prefer to phrase "failed-effort"-kind of error codes as "<Something>Failed", as

• Prefer <Subject><Adverb> over <Adjective><Subject>, e.g. "ResourceBusy"

24 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

opposed to e.g. "CouldNot<something>" or "FailedTo<something>"

• prefer to omit verbs, e.g. prefer *kFileNotFound* over *kFile\*Was\*NotFound*

*Supporting Material:*

–

**Guidelines on error naming:**

*thing\*Is\*NotValid*

used)

not ...Fails

canceled(AE) over cancelled(BE)

rather than "BusyResource"

c*[\(RS\\_Main\\_00010,](#page-24-8) [RS\\_Main\\_00012,](#page-24-9) [RS\\_Main\\_00350\)](#page-24-6)*

errors, there is no need to mention "Error" again

*ments*, even if multiple arguments may be affected

Platform

,

[\[RS\\_AP\\_00132\]](#page-15-0) [\[RS\\_AP\\_00133\]](#page-15-2) [\[RS\\_AP\\_00134\]](#page-15-1) [\[RS\\_AP\\_00135\]](#page-20-0) [\[RS\\_AP\\_00136\]](#page-20-1) [\[RS\\_AP\\_00140\]](#page-21-0) [\[RS\\_AP\\_00142\]](#page-15-3) [\[RS\\_AP\\_00144\]](#page-16-0) [\[RS\\_AP\\_00148\]](#page-21-1)

[\[RS\\_AP\\_00147\]](#page-18-1) [\[RS\\_AP\\_00150\]](#page-10-1) [\[RS\\_AP\\_00151\]](#page-9-2)

[\[RS\\_AP\\_00132\]](#page-15-0) [\[RS\\_AP\\_00133\]](#page-15-2) [\[RS\\_AP\\_00134\]](#page-15-1) [\[RS\\_AP\\_00135\]](#page-20-0) [\[RS\\_AP\\_00136\]](#page-20-1) [\[RS\\_AP\\_00140\]](#page-21-0) [\[RS\\_AP\\_00144\]](#page-16-0) [\[RS\\_AP\\_00148\]](#page-21-1) [\[RS\\_AP\\_00149\]](#page-22-2)

[\[RS\\_AP\\_00111\]](#page-8-0) [\[RS\\_AP\\_00115\]](#page-10-0) [\[RS\\_AP\\_00116\]](#page-11-1) [\[RS\\_AP\\_00119\]](#page-14-0) [\[RS\\_AP\\_00120\]](#page-12-0) [\[RS\\_AP\\_00121\]](#page-12-1) [\[RS\\_AP\\_00122\]](#page-11-0) [\[RS\\_AP\\_00124\]](#page-13-0) [\[RS\\_AP\\_00125\]](#page-13-1) [\[RS\\_AP\\_00137\]](#page-20-2) [\[RS\\_AP\\_00138\]](#page-14-1) [\[RS\\_AP\\_00139\]](#page-14-2)

[\[RS\\_AP\\_00132\]](#page-15-0) [\[RS\\_AP\\_00133\]](#page-15-2) [\[RS\\_AP\\_00134\]](#page-15-1) [\[RS\\_AP\\_00135\]](#page-20-0) [\[RS\\_AP\\_00136\]](#page-20-1) [\[RS\\_AP\\_00144\]](#page-16-0) [\[RS\\_AP\\_00149\]](#page-22-2) [\[RS\\_AP\\_00150\]](#page-10-1) [\[RS\\_AP\\_00151\]](#page-9-2)

[\[RS\\_AP\\_00115\]](#page-10-0) [\[RS\\_AP\\_00116\]](#page-11-1) [\[RS\\_AP\\_00120\]](#page-12-0) [\[RS\\_AP\\_00121\]](#page-12-1) [\[RS\\_AP\\_00122\]](#page-11-0) [\[RS\\_AP\\_00124\]](#page-13-0) [\[RS\\_AP\\_00125\]](#page-13-1) [\[RS\\_AP\\_00154\]](#page-10-2) [\[RS\\_AP\\_00156\]](#page-21-3)

[\[RS\\_AP\\_00149\]](#page-22-2) [\[RS\\_AP\\_00152\]](#page-17-0)

[\[RS\\_AP\\_00141\]](#page-13-2) [\[RS\\_AP\\_00154\]](#page-10-2)

[\[RS\\_AP\\_00130\]](#page-8-1) [\[RS\\_AP\\_00153\]](#page-16-1)

<span id="page-24-0"></span>**5 Requirements Tracing**

<span id="page-24-10"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software

<span id="page-24-4"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-24-1"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-24-2"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-24-7"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

functionality

<span id="page-24-3"></span>**Requirement Description Satisfied by [RS\_Main\_00001]** Real-Time System Software Platform [\[RS\\_AP\\_00114\]](#page-9-0)

> platform for high performance computing platforms

Communication Interface

deployment and reallocation of AUTOSAR Application Software

software standards and consolidate de-facto standards for basic software

ments of these.

The following table references the requirements specified in [\[11\]](#page-25-11) and links to the fulfill-

<span id="page-24-8"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_AP\\_00127\]](#page-19-0) [\[RS\\_AP\\_00128\]](#page-22-0) [\[RS\\_AP\\_00129\]](#page-19-1)

<span id="page-24-5"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_AP\\_00142\]](#page-15-3) [\[RS\\_AP\\_00145\]](#page-17-1) [\[RS\\_AP\\_00146\]](#page-18-0)

<span id="page-24-9"></span>**[RS\_Main\_00012]** Highly Available Systems Support [\[RS\\_AP\\_00127\]](#page-19-0) [\[RS\\_AP\\_00128\]](#page-22-0) [\[RS\\_AP\\_00129\]](#page-19-1)

<span id="page-24-6"></span>**[RS\_Main\_00350]** Documented Software Architecture [\[RS\\_AP\\_00127\]](#page-19-0) [\[RS\\_AP\\_00128\]](#page-22-0) [\[RS\\_AP\\_00129\]](#page-19-1)

**Table 5.1: RequirementsTracing**

25 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

[\[RS\\_AP\\_00143\]](#page-19-2)

[\[RS\\_AP\\_00155\]](#page-21-2)

[\[RS\\_AP\\_00152\]](#page-17-0)

[\[RS\\_AP\\_00114\]](#page-9-0)

[\[RS\\_AP\\_00152\]](#page-17-0)

Platform

<span id="page-25-0"></span>**6 References**

<span id="page-25-2"></span>[2] Glossary

<span id="page-25-5"></span>[5] Camel case

<span id="page-25-7"></span>[7] Cpp Styleguide

<span id="page-25-11"></span>[11] Main Requirements

<span id="page-25-1"></span>[1] Standardization Template

<span id="page-25-3"></span>[3] C++ Core Guidelines

<span id="page-25-6"></span>[6] Standard Template Library

<span id="page-25-10"></span>[10] High Integrity C++ (HIC++) v4.0

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-25-4"></span>[4] List of Adaptive Platform Functional Clusters AUTOSAR\_AP\_TR\_FunctionalClusterList

<https://en.wikipedia.org/wiki/CamelCase>

[https://en.wikipedia.org/wiki/Standard\\_Template\\_Library](https://en.wikipedia.org/wiki/Standard_Template_Library)

AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

<span id="page-25-9"></span>[9] Conservative use of noexcept in the Library

[https://google.github.io/styleguide/cppguide.html#Type\\_Names](https://google.github.io/styleguide/cppguide.html#Type_Names)

<span id="page-25-8"></span>[8] Explanation of Adaptive and Classic Platform Software Architectural Decisions

<https://www.perforce.com/resources/qac/high-integrity-cpp-coding-standard>

26 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2011/n3279.pdf>

<https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md>

Platform

<span id="page-26-0"></span>**7 Change History of this Document**

**lease 23-11**

**Number Heading**

[\[RS\\_AP\\_00147\]](#page-18-1)

none

none

<span id="page-26-2"></span>**7.1.1 Added Requirements in R23-11**

<span id="page-26-3"></span>**7.1.2 Changed Requirements in R23-11**

[\[RS\\_AP\\_00115\]](#page-10-0) Public namespaces.

<span id="page-26-4"></span>**7.1.3 Deleted Requirements in R23-11**

<span id="page-26-6"></span>**7.2.1 Added Requirements in R22-11**

**lease 22-11**

**Number Heading**

[\[RS\\_AP\\_00132\]](#page-15-0) noexcept behavior of API functions [\[RS\\_AP\\_00144\]](#page-16-0) Availability of a named constructor.

[\[RS\\_AP\\_00156\]](#page-21-3) Naming conventions for L&T Context ID.

[\[RS\\_AP\\_00156\]](#page-21-3) Naming conventions for L&T Context ID.

copyable, but at most movable.

**Table 7.1: Changed Requirements in R23-11**

<span id="page-26-5"></span>**7.2 Change History of this document according to AUTOSAR Re-**

**Table 7.2: Added Requirements in R22-11**

27 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

<span id="page-26-1"></span>**7.1 Change History of this document according to AUTOSAR Re-**

Classes that are created with an InstanceSpecifier as an argument are not

Platform

<span id="page-27-0"></span>**7.2.2 Changed Requirements in R22-11**

[\[RS\\_AP\\_00141\]](#page-13-2) Usage of out parameters.

<span id="page-27-1"></span>**7.2.3 Deleted Requirements in R22-11**

<span id="page-27-3"></span>**7.3.1 Added Requirements in R21-11**

[\[RS\\_AP\\_00149\]](#page-22-2) Guidance on error handling.

[\[RS\\_AP\\_00151\]](#page-9-2) C++ Core Guidelines. [\[RS\\_AP\\_00152\]](#page-17-0) Faults inside constructor.

[\[RS\\_AP\\_00154\]](#page-10-2) Internal namespaces.

**lease 21-11**

**Number Heading**

[\[RS\\_AP\\_00150\]](#page-10-1)

[\[RS\\_AP\\_00143\]](#page-19-2) Use 32-bit integral types by default. [\[RS\\_AP\\_00145\]](#page-17-1) Availability of special member functions.

at most movable.

[\[RS\\_AP\\_00114\]](#page-9-0) C++ interface shall be compatible with C++14. [\[RS\\_AP\\_00137\]](#page-20-2) Connecting run-time interface with model.

[\[RS\\_AP\\_00146\]](#page-18-0) Classes whose construction requires interaction by the ARA framework.

**Table 7.3: Changed Requirements in R22-11**

<span id="page-27-2"></span>**7.3 Change History of this document according to AUTOSAR Re-**

Provide only interfaces that are intended to be used by AUTOSAR

[\[RS\\_AP\\_00148\]](#page-21-1) Default arguments are not allowed in virtual functions.

[\[RS\\_AP\\_00153\]](#page-16-1) Assignment operators should restrict "this" to lvalues

[\[RS\\_AP\\_00155\]](#page-21-2) Avoidance of cluster-specific initialization functions.

applications and other Functional Clusters.

**Table 7.4: Added Requirements in R21-11**

28 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

Classes which are created by an InstanceSpecifer shall not be copyable, but

**Number Heading**

[\[RS\\_AP\\_00147\]](#page-18-1)

none

Platform

The AUTOSAR Adaptive Platform shall support source code portability for

Classes which are created by an InstanceSpecifer shall not be copyable, but

Classes which are created by an InstanceSpecifer shall not be copyable, but

Public types defined by functional clusters shall be designed to allow

implementation without dynamic memory allocation.

[\[RS\\_AP\\_00146\]](#page-18-0) Classes whose construction requires interaction by the ARA framework.

**Table 7.5: Changed Requirements in R21-11**

<span id="page-28-2"></span>**7.4 Change History of this document according to AUTOSAR Re-**

[\[RS\\_AP\\_00146\]](#page-18-0) Classes whose construction requires interaction by the ARA framework.

**Table 7.6: Added Requirements in R20-11**

29 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

<span id="page-28-0"></span>**7.3.2 Changed Requirements in R21-11**

[\[RS\\_AP\\_00115\]](#page-10-0) Public namespaces.

[\[RS\\_AP\\_00135\]](#page-20-0) Avoidance of shared ownership.

[\[RS\\_AP\\_00141\]](#page-13-2) Usage of out parameters.

<span id="page-28-1"></span>**7.3.3 Deleted Requirements in R21-11**

<span id="page-28-3"></span>**7.4.1 Added Requirements in R20-11**

[\[RS\\_AP\\_00143\]](#page-19-2) Use 32-bit integral types by default. [\[RS\\_AP\\_00144\]](#page-16-0) Availability of a named constructor. [\[RS\\_AP\\_00145\]](#page-17-1) Availability of special member functions.

at most movable.

**lease 20-11**

**Number Heading**

[\[RS\\_AP\\_00147\]](#page-18-1)

[\[RS\\_AP\\_00140\]](#page-21-0) Usage of "final specifier" in ara types.

[\[RS\\_AP\\_00144\]](#page-16-0) Availability of a named constructor. [\[RS\\_AP\\_00145\]](#page-17-1) Availability of special member functions.

at most movable.

AUTOSAR Adaptive applications.

[\[RS\\_AP\\_00133\]](#page-15-2) noexcept behavior of move and swap operations

**Number Heading**

[\[RS\\_AP\\_00111\]](#page-8-0)

[\[RS\\_AP\\_00129\]](#page-19-1)

[\[RS\\_AP\\_00147\]](#page-18-1)

none

Platform

Public types defined by functional clusters shall be designed to allow imple-

<span id="page-29-0"></span>**7.4.2 Changed Requirements in R20-11**

<span id="page-29-1"></span>**7.4.3 Deleted Requirements in R20-11**

<span id="page-29-3"></span>**7.5.1 Added Requirements in 19-11**

[\[RS\\_AP\\_00136\]](#page-20-1) Usage of string types.

[\[RS\\_AP\\_00141\]](#page-13-2) Usage of out parameters.

<span id="page-29-4"></span>**7.5.2 Changed Requirements in 19-11**

**Number Heading** [\[RS\\_AP\\_00115\]](#page-10-0) Namespaces. [\[RS\\_AP\\_00116\]](#page-11-1) Header file name.

[\[RS\\_AP\\_00114\]](#page-9-0) C++ interface shall be compatible with C++14.

[\[RS\\_AP\\_00133\]](#page-15-2) noexcept behavior of move and swap operations

[\[RS\\_AP\\_00137\]](#page-20-2) Connecting run-time interface with model. [\[RS\\_AP\\_00138\]](#page-14-1) Return type of asynchronous function calls. [\[RS\\_AP\\_00139\]](#page-14-2) Return type of synchronous function calls. [\[RS\\_AP\\_00140\]](#page-21-0) Usage of "final specifier" in ara types.

[\[RS\\_AP\\_00142\]](#page-15-3) Handling of unsuccessful operations.

[\[RS\\_AP\\_00119\]](#page-14-0) Return values / application errors.

[\[RS\\_AP\\_00135\]](#page-20-0) Avoidance of shared ownership.

mentation without dynamic memory allocation.

**Table 7.7: Changed Requirements in R20-11**

<span id="page-29-2"></span>**7.5 Change History of this document according to AUTOSAR Re-**

**Table 7.8: Added Requirements in 19-11**

5

30 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

**Number Heading**

**lease 19-11**

**Number Heading**

[\[RS\\_AP\\_00129\]](#page-19-1)

none

Platform

4

mentation without dynamic memory allocation.

[RS\_AP\_00113] API specification shall comply with selected coding guidelines.

[RS\_AP\_00131] Use of verbal forms to express requirement levels.

**Table 7.9: Changed Requirements in 19-11**

**Table 7.10: Deleted Requirements in 19-11**

31 of 31 Document ID 714: AUTOSAR\_AP\_RS\_General

Public types defined by functional clusters shall be designed to allow imple-

**Number Heading** [\[RS\\_AP\\_00122\]](#page-11-0) Type names.

[\[RS\\_AP\\_00129\]](#page-19-1)

[\[RS\\_AP\\_00128\]](#page-22-0) Error reporting.

<span id="page-30-0"></span>**7.5.3 Deleted Requirements in 19-11**

**Number Heading**

[\[RS\\_AP\\_00127\]](#page-19-0) Usage of ara::core types.

[\[RS\\_AP\\_00132\]](#page-15-0) noexcept behavior of API functions [\[RS\\_AP\\_00134\]](#page-15-1) noexcept behavior of class destructors Platform