• More design guidelines for special

member functions added • Support of C++ 14 added

Final to published

• No content changes.

• More design guidelines added • Changed Document Status from

**Document Title** General Requirements specific to

**Document Change History**

1 of 25 Document ID 714: AUTOSAR\_RS\_General

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 714

Adaptive Platform

Platform

• More details to clause 1 Scope of

requirements putted below chapter 4.2 Non-functional requirements • Following requirements have been

[RS\_AP\_00113], [\[RS\\_AP\\_00114\]](#page-8-0), [\[RS\\_AP\\_00115\]](#page-9-0), [\[RS\\_AP\\_00122\]](#page-10-0), [\[RS\\_AP\\_00120\]](#page-11-0), [\[RS\\_AP\\_00121\]](#page-11-1), [\[RS\\_AP\\_00124\]](#page-12-0), [\[RS\\_AP\\_00125\]](#page-12-1) • Following requirements have been

• Former chapter 4.3 on Design

revised: [\[RS\\_AP\\_00111\]](#page-7-0),

deleted: [RS\_AP\_00117],

added: [\[RS\\_AP\\_00127\]](#page-17-0),

• Following requirements have been

[\[RS\\_AP\\_00128\]](#page-14-0), [\[RS\\_AP\\_00129\]](#page-17-1), [\[RS\\_AP\\_00130\]](#page-7-1), [RS\_AP\_00131], [\[RS\\_AP\\_00132\]](#page-14-1), [\[RS\\_AP\\_00134\]](#page-15-0)

• Text entry for Supporting Material for

• Text entry for Supporting Material for [\[RS\\_AP\\_00114\]](#page-8-0) only refers now to

• Description of [\[RS\\_AP\\_00115\]](#page-9-0)

• Description of [\[RS\\_AP\\_00116\]](#page-9-1),

[RS\_AP\_00117], [RS\_AP\_00118], [\[RS\\_AP\\_00120\]](#page-11-0), [\[RS\\_AP\\_00121\]](#page-11-1), [\[RS\\_AP\\_00124\]](#page-12-0), [\[RS\\_AP\\_00125\]](#page-12-1) revised (in general "all ara libraries" changed to "all functional clusters").

[RS\_AP\_00118]

[\[RS\\_AP\\_00111\]](#page-7-0)

ISO/IEC 14882

revised

• Minor fixes

• Initial release

2 of 25 Document ID 714: AUTOSAR\_RS\_General

document given

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 25 Document ID 714: AUTOSAR\_RS\_General

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Platform

[1 Scope of this document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and Abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-2) 8

[5 Requirements Tracing](#page-20-0) 21

[6 References](#page-22-0) 23

[7 Change History of this Document](#page-23-0) 24

4 of 25 Document ID 714: AUTOSAR\_RS\_General

[7.1 Change History of this document according to AUTOSAR Release 19-11](#page-23-1) 24 [7.1.1 Added Traceables in 19-11](#page-23-2) . . . . . . . . . . . . . . . . . . . 24 [7.1.2 Changed Traceables in 19-11](#page-23-3) . . . . . . . . . . . . . . . . . . 24 [7.1.3 Deleted Traceables in 19-11](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [7.2 Change History of this document according to AUTOSAR Release 20-11](#page-24-1) 25 [7.2.1 Added Traceables in R20-11](#page-24-2) . . . . . . . . . . . . . . . . . . 25 [7.2.2 Changed Traceables in R20-11](#page-24-3) . . . . . . . . . . . . . . . . . 25 [7.2.3 Deleted Traceables in R20-11](#page-24-4) . . . . . . . . . . . . . . . . . 25

[4.1 Functional overview](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Non-functional Requirements](#page-7-4) . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Design Requirements](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

Platform

<span id="page-4-0"></span>**1 Scope of this document**

The goal of this document is to define a common set of basic requirements that apply to all **SWS documents** of the Adaptive Platform. Adaptive applications and functional

5 of 25 Document ID 714: AUTOSAR\_RS\_General

cluster internals does not need to comply to these requirements.

Platform

<span id="page-5-0"></span>**2 Conventions to be used**

([\[1\]](#page-22-1)).

Traceability ([\[1\]](#page-22-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 25 Document ID 714: AUTOSAR\_RS\_General

Platform

<span id="page-6-0"></span>**3 Acronyms and Abbreviations**

included in the [\[2,](#page-22-2) AUTOSAR glossary].

There are no acronyms and abbreviations relevant within this document that are not

7 of 25 Document ID 714: AUTOSAR\_RS\_General

Platform

<span id="page-7-2"></span>**4 Requirements Specification**

<span id="page-7-4"></span>**4.2 Non-functional Requirements**

*Rationale:* Ensure reuse of existing IPs.

**portability for AUTOSAR Adaptive applications.** d

Adaptive Platform.

<span id="page-7-0"></span>**[RS\_AP\_00111] The AUTOSAR Adaptive Platform shall support source code**

*Use Case:* Integration of Adaptive Applications developed on different implementations of

from the designated minimum C++ language version.

<span id="page-7-1"></span>**[RS\_AP\_00130] AUTOSAR Adaptive Platform shall represent a rich and modern**

*Description:* AUTOSAR Adaptive Platform shall represent a rich and modern programming

8 of 25 Document ID 714: AUTOSAR\_RS\_General

namespace ara or any of its sub-namespaces.

Any implementation of the Adaptive Platform shall allow successful compilation and linking of an Adaptive Application that uses ARA only as specified in the standard. No changes to the source code, and no conditional compilation constructs shall be necessary for this, if the application only uses constructs

The implementation may provide proprietary, non-ARA interfaces, as long as they are not contradicting with the AP standard. However, an implementation shall not add declarations or definitions that are not specified in an SWS to the

Programmer productivity is an important aspect of any software framework. By providing and using advanced types and APIs, productivity is improved, and the

Some of these advanced types and APIs might be originally designed by AUTOSAR, whereas others might be back-ported from more recent C++

*Description:* The AUTOSAR Adaptive platform shall support source code portability.

<span id="page-7-3"></span>**4.1 Functional overview**

*Type:* valid

*Dependencies:* –

*Supporting Material:*

c*[\(RS\\_Main\\_00150\)](#page-20-1)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-20-2)*

*Rationale:*

*Use Case:*

*Supporting Material:*

**programming environment.** d

environment

–

platform's attractiveness increases.

standards than defined by [\[RS\\_AP\\_00114\]](#page-8-0).

Platform

<span id="page-8-1"></span>**4.2.1 Design Requirements**

*Dependencies:* RS\_Main\_00513

*Type:* valid

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00513\)](#page-21-0)*

<span id="page-8-0"></span>**[RS\_AP\_00114] C++ interface shall be compatible with C++14.** d

support newer build systems).

ISO/IEC 14882

*Description:* The interface of AUTOSAR Adaptive Platform shall be compatible with C++14.

performance-critical and real-time applications.

9 of 25 Document ID 714: AUTOSAR\_RS\_General

The interface of AUTOSAR Adaptive platform is designed to be compatible with C++14 due to high availability of C++14 compiler for embedded devices. Nevertheless projects are free to use newer C++ version like C++17. Adaptive Platform vendors may restrict their package to a newer C++ version (e.g. to

To manage the complexity of the application development, the Adaptive platform shall support object-oriented programming. C++ is the programming language which supports object-oriented programming and is best suited for

Platform

The namespace of Adaptive Platform in global scope shall be "ara". Within "ara" namespace each Functional Cluster shall have exactly one own

namespace with its shortname (defined in [\[3\]](#page-22-3)). No other namespaces directly below "ara" are allowed. All names shall use lower-case only. Underscores may

All Functional Clusters shall provide a self-contained header file for each public class (except scoped enum and exceptions). The header file name shall be

<https://google.github.io/styleguide/cppguide.html>

10 of 25 Document ID 714: AUTOSAR\_RS\_General

<span id="page-9-0"></span>**[RS\_AP\_00115] Namespaces.** d

be used. *Rationale:* Harmonized look and feel.

–

c*[\(RS\\_Main\\_00500,](#page-21-1) [RS\\_Main\\_00150\)](#page-20-1)*

<span id="page-9-1"></span>**[RS\_AP\_00116] Header file name.** d

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-21-1) [RS\\_Main\\_00150\)](#page-20-1)*

derived from the class name.

Google C++ Style Guide:

All header file names shall have the extensions .h.

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

Platform

For all Functional Clusters the name of their public types - classes, structs, type

• underscores shall not be used. Except for fixed width integer types,

**exception:** all requirements and expectations that the C++ language standard or the C++ standard library place on the naming of certain symbols shall be heeded for all types and functions. Examples: nested type definitions that help

aliases, and type template parameters

postfix \_t shall not be used.

Further the following exception is given:

• shall be standardized in upper camel case.

• capitalized acronyms shall be used as single words.

with template metaprogramming such as value\_type, size\_type etc.

11 of 25 Document ID 714: AUTOSAR\_RS\_General

<span id="page-10-0"></span>**[RS\_AP\_00122] Type names.** d

*Type:* valid

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* –

*Use Case:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-21-1) [RS\\_Main\\_00150\)](#page-20-1)*

**CamelCase:** see [\[4\]](#page-22-4)

**Google C++ Style Guide:** see [\[6\]](#page-22-6)

**STL:** see [\[5\]](#page-22-5)

Platform

For all Functional Clusters, the name of their public methods and functions shall use upper camel case. Further underscores shall not be used. Capitalized

**exception 1:** any function that fundamentally replicates a function which has been defined by an external standard (including, but not limited to, the C++ standard) shall keep that external standard's naming rules for that function, and for all symbols associated with it, including any external

**exception 2:** all requirements and expectations that the C++ language

For the exceptions mentioned above the following rationals are given:

standard or the C++ standard library place on the naming of certain

**Rational for exception 2:** Certain special member functions and types cannot adopt the principal AUTOSAR naming rules, because their naming is defined by the C++ standard. Amongst these are: all operator functions, begin()/end() and all their variations, and virtual functions inherited from

For all Functional Clusters, the name of parameters in public methods shall use

lower camel case. Further underscores shall not be used. Capitalized

12 of 25 Document ID 714: AUTOSAR\_RS\_General

<span id="page-11-0"></span>**[RS\_AP\_00120] Method and Function names.** d

**CamelCase:** see [\[4\]](#page-22-4)

**Google C++ Style Guide:** see [\[6\]](#page-22-6)

acronyms shall be used as single words.

**STL:** see [\[5\]](#page-22-5)

c*[\(RS\\_Main\\_00500,](#page-21-1) [RS\\_Main\\_00150\)](#page-20-1)*

<span id="page-11-1"></span>**[RS\_AP\_00121] Parameter names.** d

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-21-1) [RS\\_Main\\_00150\)](#page-20-1)*

CamelCase: see [\[4\]](#page-22-4)

acronyms shall be used as single words. Further the following exceptions are given:

functions that are highly integrated with it.

symbols shall be heeded for all functions.

base classes of the C++ standard library.

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* – *Use Case:* – Platform

For all Functional Clusters, the name of their public variables (like Common Variable names, Class Data Members and Struct Data Members) shall use lower camel case. Further underscores shall not be used. Capitalized

For all Functional Clusters, the name of public enumerations shall use upper camel case. The individual enumerators and constants shall be written with a leading "k" followed by upper camel case. Further underscores shall not be

used. Capitalized acronyms shall be used as single words.

*Description:* Out parameters can be used for inplace modifications but shall not be used for

13 of 25 Document ID 714: AUTOSAR\_RS\_General

C++ Core Guidelines [\[7\]](#page-22-7): F.20: For "out" output values, prefer return values to

acronyms shall be used as single words.

<span id="page-12-0"></span>**[RS\_AP\_00124] Variable names.** d

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-21-1) [RS\\_Main\\_00150\)](#page-20-1)*

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-21-1) [RS\\_Main\\_00150\)](#page-20-1)*

<span id="page-12-2"></span>**[RS\_AP\_00141] Usage of out parameters.** d

*Rationale:* Harmonized look and feel.

returning values.

output parameters.

CamelCase: see [\[4\]](#page-22-4)

<span id="page-12-1"></span>**[RS\_AP\_00125] Enumerator and constant names.** d

CamelCase: see [\[4\]](#page-22-4)

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00150\)](#page-20-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

Platform

All API function specifications shall give the exact list of errors (linked to the ErrorDomains which define them) that can originate from them, and which situations can cause which of those errors. Furthermore, for return values (especially integral, floating-point, enumeration, and string), the exact range of

<span id="page-13-0"></span>**[RS\_AP\_00119] Return values / application errors.** d

*Rationale:* Harmonized look and feel.

*Rationale:* Harmonized look and feel.

*Rationale:* Harmonized look and feel.

–

–

–

possible values shall be specified.

<span id="page-13-1"></span>**[RS\_AP\_00138] Return type of asynchronous function calls.** d

<span id="page-13-2"></span>**[RS\_AP\_00139] Return type of synchronous function calls.** d

*Description:* Asynchronous function calls that need to return a value, or that can potentially

*Description:* Synchronous function calls that can potentially fail should use ara::core::Result as return type and use it for returning both values and errors.

14 of 25 Document ID 714: AUTOSAR\_RS\_General

fail should use ara::core::Future as return type.

*Type:* valid

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00150\)](#page-20-1)*

*Type:* valid

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00150\)](#page-20-1)*

*Type:* valid

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00150\)](#page-20-1)*

*Supporting Material:*

*Supporting Material:*

*Description:*

*Supporting Material:*

Platform

<span id="page-14-2"></span>**[RS\_AP\_00142] Handling of unsuccessful operations.** d

non-recoverable ones.

*Description:* Functional Clusters shall differentiate recoverable unsuccessful operations from

*Description:* Interfaces shall be designed to report recoverable errors via a suitable return type, such as ara::core::Result or ara::core::Future.

*Description:* Each library function having a wide contract that cannot throw or shall never throw should be marked as unconditionally noexcept.

An example of a function with a wide contract would be

15 of 25 Document ID 714: AUTOSAR\_RS\_General

precondition that the container must not be empty.

A function has a "wide contract" if it does not specify any undefined behavior. It therefore does not put any additional runtime constraints on its arguments, any object state, or any global state. The opposite of a "wide contract" is called a

ara::core::Vector<T>::size(). An example of a function with a narrow contract would be ara::core::Vector<T>::front(), because it has the

This requirement is based on the "Adopted Guidelines" from the document

*Rationale:* Few compilers in the market allows to use exceptions in safety related projects.

*Type:* valid

*Rationale:* – *Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Rationale:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

–

c*[\(RS\\_Main\\_00010,](#page-20-3) [RS\\_Main\\_00011\)](#page-20-4)*

*Use Case:* Safety-related projects

–

*Use Case:* Safety-related projects

"narrow contract".

N3279: see [\[8\]](#page-22-8)

c*[\(RS\\_Main\\_00010,](#page-20-3) [RS\\_Main\\_00012,](#page-20-5) [RS\\_Main\\_00350\)](#page-20-6)*

c*[\(RS\\_Main\\_00010,](#page-20-3) [RS\\_Main\\_00012,](#page-20-5) [RS\\_Main\\_00350\)](#page-20-6)*

<span id="page-14-1"></span>**[RS\_AP\_00132] noexcept behavior of API functions** d

<span id="page-14-0"></span>**[RS\_AP\_00128] Error reporting.** d

*Supporting Material:*

Platform

<span id="page-15-0"></span>**[RS\_AP\_00134] noexcept behavior of class destructors** d

"noexcept" specifier.

N3279: see [\[8\]](#page-22-8)

c*[\(RS\\_Main\\_00010,](#page-20-3) [RS\\_Main\\_00012,](#page-20-5) [RS\\_Main\\_00350\)](#page-20-6)*

<span id="page-15-1"></span>**[RS\_AP\_00133] noexcept behavior of move and swap operations** d

should use a conditional noexcept specification.

If a library swap function, move-constructor, or move-assignment operator is conditionally-wide (i.e. can be proven to not throw by applying the noexcept operator) then it should be marked as conditionally noexcept. No other function

If the construction of an object can fail in a way that is recoverable by the caller, the class shall have named constructors returning a Result in addition to its regular constructors. Unless other considerations apply, the name of a named constructor should be *Create*, and its arguments shall be the same as those of

C++ Core Guidelines [\[7\]](#page-22-7): C.42: If a constructor cannot construct a valid object,

16 of 25 Document ID 714: AUTOSAR\_RS\_General

*Use Case:* Safety-related projects

*Use Case:* Safety-related projects

N3279: see [\[8\]](#page-22-8)

<span id="page-15-2"></span>**[RS\_AP\_00144] Availability of a named constructor.** d

the corresponding regular constructor.

*Rationale:* All objects should be valid after their construction.

throw an exception.

*Description:* No class destructor should throw. They should use an explicitly supplied

*Type:* valid

*Rationale:* – *Dependencies:* –

*Type:* valid

*Rationale:* – *Dependencies:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

c*()*

Platform

<span id="page-16-0"></span>**[RS\_AP\_00145] Availability of special member functions.** d

create valid and fully initialized object.

define or =delete them all

to be constructible by the application.

C++ Core Guidelines [\[7\]](#page-22-7):

The rule of five shall apply. If it is necessary to define or =delete any copy, move, or destructor function, define or =delete them all. It is necessary to define own constructors, if the default (or implicit created) constructors will not

• C.21: If you define or =delete any copy, move, or destructor function,

A class which is not intended to be constructible by application shall delete the ¯ default constructor. Rationale: To show the intent that this class is not intended

• C.41: A constructor should create a fully initialized object

<span id="page-16-1"></span>**[RS\_AP\_00146] Classes whose construction requires interaction by the ARA**

<span id="page-16-2"></span>**[RS\_AP\_00147] Classes which are created by an InstanceSpecifer shall not be**

*Description:* Classes which are created by an InstanceSpecifer shall not be copyable, but

17 of 25 Document ID 714: AUTOSAR\_RS\_General

*Rationale:* To only have one way to construct the object and register the internals.

may be non-throwing movable (noexcept).

*Type:* valid

*Dependencies:* – *Use Case:* –

*Rationale:* Consistency.

*Description:*

*Supporting Material:*

**framework.** d

*Description:*

*Supporting Material:*

c*()*

*Type:* valid

*Rationale:* – *Dependencies:* – *Use Case:* –

–

**copyable, but at most movable.** d

–

*Type:* valid

*Dependencies:* – *Use Case:* –

*Supporting Material:*

c*()*

c*()*

Platform

<span id="page-17-0"></span>**[RS\_AP\_00127] Usage of ara::core types.** d

–

–

c*[\(RS\\_Main\\_00002,](#page-20-7) [RS\\_Main\\_00513\)](#page-21-0)*

*Use Case:* Safety related projects

c*[\(RS\\_Main\\_00010,](#page-20-3) [RS\\_Main\\_00012,](#page-20-5) [RS\\_Main\\_00350\)](#page-20-6)*

<span id="page-17-2"></span>**[RS\_AP\_00143] Use 32-bit integral types by default.** d

32-bit types over 16-bit or 8-bit ones. *Rationale:* Many CPUs lack instructions to handle such types efficiently.

**allow implementation without dynamic memory allocation.** d

and its programs.

c*[\(RS\\_Main\\_00010,](#page-20-3) [RS\\_Main\\_00012,](#page-20-5) [RS\\_Main\\_00350\)](#page-20-6)*

*Description:* ARA interface shall use ara::core types instead of C++ standard types if

*Use Case:* The ara::core types shall define common types in AP. Furthermore, it allows

*Description:* Type aliases to integral types, and scoped enum base types should prefer

<span id="page-17-1"></span>**[RS\_AP\_00129] Public types defined by functional clusters shall be designed to**

18 of 25 Document ID 714: AUTOSAR\_RS\_General

Public types defined by functional clusters shall be designed to allow implementation without dynamic memory allocation after the init-phase (i.e.

after reaching Execution State Running of Execution Management).

Memory allocator used in the project needs to guarantee that memory

allocation and deallocation are executed within defined time constraints that are appropriate for the response time constraints defined for the real-time system

platform vendors to e.g. make use of own allocators for safety related projects.

ara::core provides the equivalent types.

*Type:* valid

*Rationale:* – *Dependencies:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Supporting Material:*

Platform

APIs shall be designed in a way that the ownership of each data is unique. This is achieved either by transferring ownership between caller and callee (e.g. by means of std::move) or by creating a copy of data at the receiver. In case of ownership transfer usage of unique\_ptr instead of shared\_ptr shall be used. In case of asynchronous operations the type ara::core::Future shall be used to

<span id="page-18-0"></span>**[RS\_AP\_00135] Avoidance of shared ownership.** d

avoid introduction of own shared states.

for destruction) to manage.

c*[\(RS\\_Main\\_00010,](#page-20-3) [RS\\_Main\\_00012,](#page-20-5) [RS\\_Main\\_00350\)](#page-20-6)*

*Use Case:* Compatibility of strings in the platform

UTF-8: ISO/IEC 10646

c*[\(RS\\_Main\\_00010,](#page-20-3) [RS\\_Main\\_00012,](#page-20-5) [RS\\_Main\\_00350\)](#page-20-6)*

c*[\(RS\\_Main\\_00160,](#page-20-8) [RS\\_Main\\_00150,](#page-20-1) [RS\\_Main\\_00513\)](#page-21-0)*

<span id="page-18-2"></span>**[RS\_AP\_00137] Connecting run-time interface with model.** d

*Rationale:* Decoupling of interfaces and harmonized look and feel.

(including the rationale as a note).

*Rationale:* Unique ownership is conceptually simpler and more predictable (responsibility

The default encoding of any string type (like ara::core::String or

ara::core::StringView) in the ARA interfaces shall be UTF-8. In case the encoding is deviating from UTF-8, it shall be documented in the API definition

Any reference of an API on application level to another element in the model shall refer to the other element using an ara::core::InstanceSpecifier. Modeling

references to other elements in the model, such as FC-defined IDs are allowed.

shall be done with PortPrototypes. No alternative methods of creating

19 of 25 Document ID 714: AUTOSAR\_RS\_General

*Type:* valid

*Dependencies:* – *Use Case:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* – *Use Case:* –

–

–

<span id="page-18-1"></span>**[RS\_AP\_00136] Usage of string types.** d

*Rationale:* Harmonized usage

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

Platform

<span id="page-19-0"></span>**[RS\_AP\_00140] Usage of "final specifier" in ara types.** d

base class.

–

c*[\(RS\\_Main\\_00010,](#page-20-3) [RS\\_Main\\_00012\)](#page-20-5)*

*Description:* ARA types shall use the "final specifier", unless they are meant to be used as a

when deriving of a type which is not prepared for sub-classing.

20 of 25 Document ID 714: AUTOSAR\_RS\_General

*Rationale:* Clear expression of the design (class hierarchy). Avoid problems that arise

*Type:* valid

*Dependencies:* – *Use Case:* –

*Supporting Material:*

Platform

<span id="page-20-0"></span>**5 Requirements Tracing**

ments of these.

The following table references the requirements specified in [\[9\]](#page-22-9) and links to the fulfill-

**Requirement Description Satisfied by**

support the development of highly available

reallocation of AUTOSAR Application Software

support according methods to demonstrate the achievement of safety related properties

standards and consolidate de-facto standards for

21 of 25 Document ID 714: AUTOSAR\_RS\_General

high performance computing platforms

<span id="page-20-7"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software platform for

related systems

<span id="page-20-4"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

systems

<span id="page-20-5"></span>**[RS\_Main\_00012]** AUTOSAR shall provide a software platform to

<span id="page-20-1"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-20-8"></span>**[RS\_Main\_00160]** AUTOSAR shall provide means to describe

<span id="page-20-2"></span>**[RS\_Main\_00420]** AUTOSAR shall use established software

basic software functionality

interfaces of the entire system

<span id="page-20-6"></span>**[RS\_Main\_00350]** AUTOSAR specifications shall be analyzable and

<span id="page-20-3"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

Platform

AUTOSAR AP R20-11

[\[RS\\_AP\\_00143\]](#page-17-2)

[\[RS\\_AP\\_00127\]](#page-17-0) [\[RS\\_AP\\_00128\]](#page-14-0) [\[RS\\_AP\\_00129\]](#page-17-1) [\[RS\\_AP\\_00132\]](#page-14-1) [\[RS\\_AP\\_00134\]](#page-15-0) [\[RS\\_AP\\_00135\]](#page-18-0) [\[RS\\_AP\\_00136\]](#page-18-1) [\[RS\\_AP\\_00140\]](#page-19-0) [\[RS\\_AP\\_00142\]](#page-14-2)

[\[RS\\_AP\\_00142\]](#page-14-2)

[\[RS\\_AP\\_00127\]](#page-17-0) [\[RS\\_AP\\_00128\]](#page-14-0) [\[RS\\_AP\\_00129\]](#page-17-1) [\[RS\\_AP\\_00132\]](#page-14-1) [\[RS\\_AP\\_00134\]](#page-15-0) [\[RS\\_AP\\_00135\]](#page-18-0) [\[RS\\_AP\\_00136\]](#page-18-1) [\[RS\\_AP\\_00140\]](#page-19-0)

[\[RS\\_AP\\_00111\]](#page-7-0) [\[RS\\_AP\\_00115\]](#page-9-0) [\[RS\\_AP\\_00116\]](#page-9-1) [\[RS\\_AP\\_00119\]](#page-13-0) [\[RS\\_AP\\_00120\]](#page-11-0) [\[RS\\_AP\\_00121\]](#page-11-1) [\[RS\\_AP\\_00122\]](#page-10-0) [\[RS\\_AP\\_00124\]](#page-12-0) [\[RS\\_AP\\_00125\]](#page-12-1) [\[RS\\_AP\\_00137\]](#page-18-2) [\[RS\\_AP\\_00138\]](#page-13-1) [\[RS\\_AP\\_00139\]](#page-13-2) [\[RS\\_AP\\_00141\]](#page-12-2)

[\[RS\\_AP\\_00137\]](#page-18-2)

[\[RS\\_AP\\_00127\]](#page-17-0) [\[RS\\_AP\\_00128\]](#page-14-0) [\[RS\\_AP\\_00129\]](#page-17-1) [\[RS\\_AP\\_00132\]](#page-14-1) [\[RS\\_AP\\_00134\]](#page-15-0) [\[RS\\_AP\\_00135\]](#page-18-0) [\[RS\\_AP\\_00136\]](#page-18-1)

[\[RS\\_AP\\_00130\]](#page-7-1)

<span id="page-21-1"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions [\[RS\\_AP\\_00115\]](#page-9-0)

22 of 25 Document ID 714: AUTOSAR\_RS\_General

<span id="page-21-0"></span>**[RS\_Main\_00513]** AUTOSAR shall support language bindings for

different programming languages

Platform

AUTOSAR AP R20-11

[\[RS\\_AP\\_00116\]](#page-9-1) [\[RS\\_AP\\_00120\]](#page-11-0) [\[RS\\_AP\\_00121\]](#page-11-1) [\[RS\\_AP\\_00122\]](#page-10-0) [\[RS\\_AP\\_00124\]](#page-12-0) [\[RS\\_AP\\_00125\]](#page-12-1)

[\[RS\\_AP\\_00114\]](#page-8-0) [\[RS\\_AP\\_00137\]](#page-18-2) [\[RS\\_AP\\_00143\]](#page-17-2)

<span id="page-22-0"></span>**6 References**

<span id="page-22-2"></span>[2] Glossary

<span id="page-22-4"></span>[4] Camel case

<span id="page-22-6"></span>[6] Cpp Styleguide

<span id="page-22-7"></span>[7] C++ Core Guidelines

<span id="page-22-9"></span>[9] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-22-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-22-5"></span>[5] Standard Template Library

<span id="page-22-3"></span>[3] Functional Cluster Shortnames

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TR\_FunctionalClusterShortnames

[https://en.wikipedia.org/wiki/Standard\\_Template\\_Library](https://en.wikipedia.org/wiki/Standard_Template_Library)

[https://google.github.io/styleguide/cppguide.html#Type\\_Names](https://google.github.io/styleguide/cppguide.html#Type_Names)

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2011/n3279.pdf>

23 of 25 Document ID 714: AUTOSAR\_RS\_General

<https://github.com/isocpp/CppCoreGuidelines/blob/master/CppCoreGuidelines.md>

<https://en.wikipedia.org/wiki/CamelCase>

<span id="page-22-8"></span>[8] Conservative use of noexcept in the Library

Platform

<span id="page-23-0"></span>**7 Change History of this Document**

[\[RS\\_AP\\_00133\]](#page-15-1) noexcept behavior of move and swap operations

[\[RS\\_AP\\_00137\]](#page-18-2) Connecting run-time interface with model. [\[RS\\_AP\\_00138\]](#page-13-1) Return type of asynchronous function calls. [\[RS\\_AP\\_00139\]](#page-13-2) Return type of synchronous function calls. [\[RS\\_AP\\_00140\]](#page-19-0) Usage of "final specifier" in ara types.

[\[RS\\_AP\\_00142\]](#page-14-2) Handling of unsuccessful operations.

[\[RS\\_AP\\_00119\]](#page-13-0) Return values / application errors.

[\[RS\\_AP\\_00132\]](#page-14-1) noexcept behavior of API functions [\[RS\\_AP\\_00134\]](#page-15-0) noexcept behavior of class destructors

[\[RS\\_AP\\_00127\]](#page-17-0) Usage of ara::core types.

[\[RS\\_AP\\_00135\]](#page-18-0) Avoidance of shared ownership.

[\[RS\\_AP\\_00136\]](#page-18-1) Usage of string types.

[\[RS\\_AP\\_00141\]](#page-12-2) Usage of out parameters.

<span id="page-23-3"></span>**7.1.2 Changed Traceables in 19-11**

**Number Heading** [\[RS\\_AP\\_00115\]](#page-9-0) Namespaces. [\[RS\\_AP\\_00116\]](#page-9-1) Header file name.

[\[RS\\_AP\\_00122\]](#page-10-0) Type names.

[\[RS\\_AP\\_00128\]](#page-14-0) Error reporting.

[\[RS\\_AP\\_00129\]](#page-17-1)

**lease 19-11**

<span id="page-23-2"></span>**7.1.1 Added Traceables in 19-11**

**Number Heading**

<span id="page-23-1"></span>**7.1 Change History of this document according to AUTOSAR Re-**

**Table 7.1: Added Traceables in 19-11**

mentation without dynamic memory allocation.

**Table 7.2: Changed Traceables in 19-11**

24 of 25 Document ID 714: AUTOSAR\_RS\_General

Public types defined by functional clusters shall be designed to allow imple-

Platform

<span id="page-24-0"></span>**7.1.3 Deleted Traceables in 19-11**

[RS\_AP\_00113] API specification shall comply with selected coding guidelines.

**Table 7.3: Deleted Traceables in 19-11**

<span id="page-24-1"></span>**7.2 Change History of this document according to AUTOSAR Re-**

[\[RS\\_AP\\_00146\]](#page-16-1) Classes whose construction requires interaction by the ARA framework.

mentation without dynamic memory allocation.

**Table 7.5: Changed Traceables in R20-11**

25 of 25 Document ID 714: AUTOSAR\_RS\_General

**Table 7.4: Added Traceables in R20-11**

Classes which are created by an InstanceSpecifer shall not be copyable, but

Public types defined by functional clusters shall be designed to allow imple-

[RS\_AP\_00131] Use of verbal forms to express requirement levels.

**Number Heading**

**lease 20-11**

**Number Heading**

[\[RS\\_AP\\_00147\]](#page-16-2)

[\[RS\\_AP\\_00129\]](#page-17-1)

none

<span id="page-24-2"></span>**7.2.1 Added Traceables in R20-11**

<span id="page-24-3"></span>**7.2.2 Changed Traceables in R20-11**

<span id="page-24-4"></span>**7.2.3 Deleted Traceables in R20-11**

**Number Heading**

[\[RS\\_AP\\_00143\]](#page-17-2) Use 32-bit integral types by default. [\[RS\\_AP\\_00144\]](#page-15-2) Availability of a named constructor. [\[RS\\_AP\\_00145\]](#page-16-0) Availability of special member functions.

at most movable.

[\[RS\\_AP\\_00114\]](#page-8-0) C++ interface shall be compatible with C++14.

Platform