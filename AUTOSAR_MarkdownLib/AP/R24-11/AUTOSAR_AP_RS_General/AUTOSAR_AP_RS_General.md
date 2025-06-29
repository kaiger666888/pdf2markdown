**Document Title** General Requirements specific to

1 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Adaptive Platform

**Document Identification No** 714

Adaptive Platform

Platform

• Clarifications in relation to AP

**–** Versioning of Service Interface **–** Definition of rollback semantics

• Own namespace for Platform Extension

• Naming conventions for L&T Context ID

**–** The use of noexcept

stabilization

**–** Thread Safety

• MISRA C++ 2023

interfaces

• Clarifications

• Clarifications

published

5

2 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

• Uptracing to RS Main fixed

for vendor-specific use

member functions added

• Support of C++ 14 added

• No content changes.

• More design guidelines added

• Guidance on error handling added

• More design guidelines for special

• the sub-namespace ::internal is reserved

• Changed Document Status from Final to

• More design guidelines added

added

**Document Change History**

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

Platform

• More details to clause 1 Scope of

requirements putted below chapter 4.2

• Former chapter 4.3 on Design

Non-functional requirements

revised: [\[RS\\_AP\\_00111\]](#page-8-0),

deleted: [RS\_AP\_00117],

added: [\[RS\\_AP\\_00127\]](#page-25-0),

[RS\_AP\_00118]

[\[RS\\_AP\\_00111\]](#page-8-0)

ISO/IEC 14882

• Minor fixes

• Initial release

3 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

• Following requirements have been

[RS\_AP\_00113], [\[RS\\_AP\\_00114\]](#page-9-0), [\[RS\\_AP\\_00115\]](#page-11-0), [\[RS\\_AP\\_00122\]](#page-13-0), [\[RS\\_AP\\_00120\]](#page-15-0), [\[RS\\_AP\\_00121\]](#page-15-1), [\[RS\\_AP\\_00124\]](#page-16-0), [\[RS\\_AP\\_00125\]](#page-16-1)

• Following requirements have been

• Following requirements have been

[\[RS\\_AP\\_00128\]](#page-30-0), [\[RS\\_AP\\_00129\]](#page-26-0), [\[RS\\_AP\\_00130\]](#page-8-1), [RS\_AP\_00131], [\[RS\\_AP\\_00132\]](#page-34-0), [\[RS\\_AP\\_00134\]](#page-35-0)

• Text entry for Supporting Material for

• Text entry for Supporting Material for [\[RS\\_AP\\_00114\]](#page-9-0) only refers now to

• Description of [\[RS\\_AP\\_00115\]](#page-11-0) revised

• Description of [\[RS\\_AP\\_00116\]](#page-13-1), [RS\_AP\_00117], [RS\_AP\_00118], [\[RS\\_AP\\_00120\]](#page-15-0), [\[RS\\_AP\\_00121\]](#page-15-1), [\[RS\\_AP\\_00124\]](#page-16-0), [\[RS\\_AP\\_00125\]](#page-16-1) revised (in general "all ara libraries" changed to "all functional clusters").

document given

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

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

[5 Requirements Tracing](#page-39-0) 40

[6 References](#page-41-0) 42

[A Change History of this Document](#page-42-0) 43

5 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

[A.1 Change History of this document according to AUTOSAR Release 24-11](#page-42-1) 43 [A.1.1 Added Requirements in R24-11](#page-42-2) . . . . . . . . . . . . . . . . . 43 [A.1.2 Changed Requirements in R24-11](#page-42-3) . . . . . . . . . . . . . . . . 43 [A.1.3 Deleted Requirements in R24-11](#page-43-0) . . . . . . . . . . . . . . . . . 44 [A.2 Change History of this document according to AUTOSAR Release 23-11](#page-43-1) 44 [A.2.1 Added Requirements in R23-11](#page-43-2) . . . . . . . . . . . . . . . . . 44 [A.2.2 Changed Requirements in R23-11](#page-44-0) . . . . . . . . . . . . . . . . 45 [A.2.3 Deleted Requirements in R23-11](#page-44-1) . . . . . . . . . . . . . . . . . 45 [A.3 Change History of this document according to AUTOSAR Release 22-11](#page-44-2) 45 [A.3.1 Added Requirements in R22-11](#page-44-3) . . . . . . . . . . . . . . . . . 45 [A.3.2 Changed Requirements in R22-11](#page-44-4) . . . . . . . . . . . . . . . . 45 [A.3.3 Deleted Requirements in R22-11](#page-45-0) . . . . . . . . . . . . . . . . . 46 [A.4 Change History of this document according to AUTOSAR Release 21-11](#page-45-1) 46 [A.4.1 Added Requirements in R21-11](#page-45-2) . . . . . . . . . . . . . . . . . 46 [A.4.2 Changed Requirements in R21-11](#page-45-3) . . . . . . . . . . . . . . . . 46 [A.4.3 Deleted Requirements in R21-11](#page-46-0) . . . . . . . . . . . . . . . . . 47 [A.5 Change History of this document according to AUTOSAR Release 20-11](#page-46-1) 47 [A.5.1 Added Requirements in R20-11](#page-46-2) . . . . . . . . . . . . . . . . . 47 [A.5.2 Changed Requirements in R20-11](#page-46-3) . . . . . . . . . . . . . . . . 47 [A.5.3 Deleted Requirements in R20-11](#page-47-0) . . . . . . . . . . . . . . . . . 48 [A.6 Change History of this document according to AUTOSAR Release 19-11](#page-47-1) 48 [A.6.1 Added Requirements in 19-11](#page-47-2) . . . . . . . . . . . . . . . . . . 48 [A.6.2 Changed Requirements in 19-11](#page-47-3) . . . . . . . . . . . . . . . . . 48 [A.6.3 Deleted Requirements in 19-11](#page-48-0) . . . . . . . . . . . . . . . . . . 49

[5.1 Trace Groups](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[4.1 Functional overview](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Non-functional Requirements](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.2.1 Design Requirements](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.2 Error handling](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [4.2.3 The use of noexcept](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [4.2.4 Thread Safety](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [4.2.5 Versioning of Service Interface API](#page-38-0) . . . . . . . . . . . . . . . 39

**Contents**

Platform

<span id="page-5-0"></span>**1 Scope of this document**

The goal of this document is to define a common set of basic requirements that apply to all **SWS documents** of the Adaptive Platform. Adaptive applications and functional

6 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

cluster internals does not need to comply to these requirements.

Platform

<span id="page-6-0"></span>**2 Conventions to be used**

([\[1\]](#page-41-1)).

Traceability ([\[1\]](#page-41-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

7 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

Platform

<span id="page-7-0"></span>**3 Acronyms and Abbreviations**

that are not included in the AUTOSAR Glossary ([\[2\]](#page-41-2)).

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to AP\_RS\_General

<span id="page-7-2"></span>failure transparent • operations are guaranteed to succeed. If an error occurs, it will be handled

<span id="page-7-3"></span>conditionally noexcept A noexcept specifier with an argument that conditionally evaluates to either true

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

8 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

<span id="page-7-1"></span>standard Violation AUTOSAR defines standardized Violations applicable for multiple

• it has no defined errors nor exceptions

*noexcept(noexcept(T(std::forward<Args>(args)...)))*

FunctionalClusters in [\[3,](#page-41-3) AP SWS Core].

internally and not observed by the caller of the operation

• it is noexcept and does not have a Result nor Future return type

or false. E.g., *noexcept(std::is\_nothrow\_move\_constructible<T>)* or

Platform

<span id="page-8-2"></span>**4 Requirements Specification**

<span id="page-8-4"></span>**4.2 Non-functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00150](#page-39-1)

d

c

d

c

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

**programming environment**

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-2)

–

environment

*Supporting Material:*

<span id="page-8-0"></span>**[RS\_AP\_00111] Source Code Portability Support**

Adaptive Platform.

*Description:* The AUTOSAR Adaptive platform shall support source code portability for

*Use Case:* Integration of Adaptive Applications developed on different implementations of

<span id="page-8-1"></span>**[RS\_AP\_00130] AUTOSAR Adaptive Platform shall represent a rich and modern**

*Description:* AUTOSAR Adaptive Platform shall represent a rich and modern programming

9 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

Adaptive Platform allows successful compilation and linking of an Adaptive Application that uses ARA only as specified in the standard. No changes to the

The implementation may provide proprietary, non-ARA interfaces, as long as

Programmer productivity is an important aspect of any software framework. By providing and using advanced types and APIs, productivity is improved, and the

Some of these advanced types and APIs might be originally designed by AUTOSAR, whereas others might be back-ported from more recent C++

source code, and no conditional compilation constructs need to be be necessary for this if the application only uses constructs from the designated

AUTOSAR Adaptive applications.

minimum C++ language version.

they do not contradict the AP standard.

platform's attractiveness increases.

standards than defined by [\[RS\\_AP\\_00114\]](#page-9-0).

*Rationale:* Allow reuse of existing Adaptive Applications in another project.

<span id="page-8-3"></span>**4.1 Functional overview**

Platform

<span id="page-9-1"></span>**4.2.1 Design Requirements**

*Dependencies:* RS\_Main\_00513

d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

c

d

<span id="page-9-0"></span>**[RS\_AP\_00114] C++ interface shall be compatible with C++14**

support newer build systems).

ISO/IEC 14882

*Upstream requirements:* [RS\\_Main\\_00011,](#page-39-5) [RS\\_Main\\_00350](#page-39-6)

<span id="page-9-2"></span>**[RS\_AP\_00151] C++ Core Guidelines**

*Description:* The interface of AUTOSAR Adaptive Platform shall be compatible with C++14.

performance-critical and real-time applications.

The interface of AUTOSAR Adaptive platform is designed to be compatible with C++14 due to high availability of C++14 compiler for embedded devices. Nevertheless projects are free to use newer C++ version like C++17. Adaptive Platform vendors may restrict their package to a newer C++ version (e.g. to

AUTOSAR C++ APIs should follow the "C++ Core Guidelines" of May 11, 2024.

guidelines defined in RS-General [\[4\]](#page-41-4) and/or MISRA C++:2023 Guidelines [\[5\]](#page-41-5) (see [\[RS\\_AP\\_00167\]](#page-10-0)) shall overrule the "C++ Core Guidelines" in case of conflict. If a part of the AUTOSAR C++ API cannot follow the "C++ Core Guidelines" for some other reason, its specification shall state the rationale (how this is done in detail, shall be aligned with the Architecture group)

The exceptions for hard-real-time systems shall apply. The AUTOSAR

programmers writing simpler, more efficient, more maintainable code.

*Rationale:* These guidelines are well accepted in the market. Their aim is to help C++

10 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

"C++ Core Guidelines" of May 11, 2024 [\[6\]](#page-41-6)

To manage the complexity of the application development, the Adaptive platform shall support object-oriented programming. C++ is the programming language which supports object-oriented programming and is best suited for

*Upstream requirements:* [RS\\_Main\\_00001,](#page-39-3) [RS\\_Main\\_00060](#page-39-4)

Platform

AUTOSAR C++ APIs shall follow the MISRA C++:2023 Guidelines for the use

The AUTOSAR guidelines defined in RS-General [\[4\]](#page-41-4) shall overrule the "MISRA C++:2023 Guidelines" [\[5\]](#page-41-5) in case of conflict. If a part of the AUTOSAR C++ API cannot follow the " MISRA C++:2023 Guidelines" [\[5\]](#page-41-5) for some other reason, its specification shall state the rationale (how this is done in detail, shall

MISRA C++:2023 Guidelines for the use C+:17 in critical systems; Published in

<span id="page-10-1"></span>**[RS\_AP\_00150]Provide only interfaces that are intended to be used by AUTOSAR**

• Implementation inheritance in the public APIs

• C++ SFINAE techniques of any kind

details are on the platform vendor.

AUTOSAR interfaces shall not define implementation details such as:

• Classes, functions etc. that are not used in the application level or in platform

• Class members with access specifier: private (except where the class *'borrows'* the specification from the corresponding specification in ISO and that ISO specification has standardized private members. AUTOSAR is

Provide only narrow interfaces to avoid coupling to implementation details. Hide implementation details because by AUTOSAR definition the implementation

therefore mandated to define those private members) see [\[3\]](#page-41-3)

11 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

<span id="page-10-0"></span>**[RS\_AP\_00167] MISRA C++:2023**

d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

–

c

d

*Rationale:* – *Dependencies:* – *Use Case:* –

*Upstream requirements:* [RS\\_Main\\_00011,](#page-39-5) [RS\\_Main\\_00350](#page-39-6)

October 2023 [\[5\]](#page-41-5)

*Upstream requirements:* [RS\\_Main\\_00011,](#page-39-5) [RS\\_Main\\_00350](#page-39-6)

extension APIs

**Applications and Functional Clusters**

C++:17 in critical systems [\[5\]](#page-41-5).

be aligned with the Architecture group)

Platform

<span id="page-11-1"></span>The [top-level C++ namespace](#page-11-1) "ara" is reserved globally for use by

• Sub-namespaces below the own namespace are allowed (except the

Inside "service" Functional Clusters, the namespace applies only to

The [top-level C++ namespace](#page-11-1) "apext" is reserved globally for use by

• Within this "apext" namespace each Functional Cluster "may" have one own namespace named as per [SWS\_CORE\_90025]. A namespace not in

• Sub-namespaces below the own namespace are allowed (except the

• Within this "ara" namespace each Functional Cluster shall have one own namespace named as per [SWS\_CORE\_90025]. A namespace not in

<span id="page-11-0"></span>**[RS\_AP\_00115] Public namespaces**

d

c

d

c

*Description:*

*Use Case:* –

*Description:*

*Dependencies:* – *Use Case:* –

*Upstream requirements:* [RS\\_Main\\_00500,](#page-39-7) [RS\\_Main\\_00150](#page-39-1)

AUTOSAR application interfaces.

[SWS\_CORE\_90025] is forbidden.

• All names shall use lower-case only.

AUTOSAR Platform Extension Interfaces.

[SWS\_CORE\_90025] is forbidden.

• All names shall use lower-case only.

• Underscores may be used.

*Rationale:* Harmonized look and feel.

namespace internal see [\[RS\\_AP\\_00154\]](#page-12-0))

*Dependencies:* [\[RS\\_AP\\_00115\]](#page-11-0) defines the namespaces for the application interfaces.

12 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

• Underscores may be used.

ServiceInterfaces

<span id="page-11-2"></span>**[RS\_AP\_00174] PlatformExtension namespaces** *Upstream requirements:* [RS\\_Main\\_00500,](#page-39-7) [RS\\_Main\\_00150](#page-39-1)

*Rationale:* Harmonized look and feel.

namespace internal see [\[RS\\_AP\\_00154\]](#page-12-0))

Platform

<span id="page-12-0"></span>**[RS\_AP\_00154] Internal namespaces**

d

c

*Rationale:* – *Dependencies:* – *Use Case:* –

*Upstream requirements:* [RS\\_Main\\_00500,](#page-39-7) [RS\\_Main\\_00150](#page-39-1)

*Description:* Within each Functional Cluster's namespace, the sub-namespace :: internal shall be reserved for vendor-specific use.

13 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

Platform

All Functional Clusters should provide a self-contained header file for each public class. The header file name shall be derived from the class name.

• Scoped enums, non-member functions, and exceptions are not required to

• If including multiple classes in one header file is imperative for usability this is also allowed. The header file name in this case shall be derived from one of

<https://google.github.io/styleguide/cppguide.html>

For all Functional Clusters: the name of their public types - classes, structs,

• underscores shall not be used. Except for fixed width integer types, postfix \_t

**exception:** all requirements and expectations that the C++ language standard or the C++ standard library place on the naming of certain symbols shall be heeded for all types and functions. Examples: nested type definitions that help

with template metaprogramming such as value\_type, size\_type etc.

5

14 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

All header file names shall have the extension .h.

have a self-contained header file.

the included class names.

Google C++ Style Guide:

*Upstream requirements:* [RS\\_Main\\_00500,](#page-39-7) [RS\\_Main\\_00150](#page-39-1)

shall not be used.

type aliases, and type template parameters • shall be standardized in upper-camel case.

Further the following exception is given:

• capitalized acronyms shall be used as single words.

<span id="page-13-1"></span>**[RS\_AP\_00116] Header file name**

d

*Description:*

*Dependencies:* – *Use Case:* –

<span id="page-13-0"></span>**[RS\_AP\_00122] Type names**

*Supporting Material:*

*Description:*

*Rationale:* – *Dependencies:* –

*Use Case:* Harmonized look and feel.

c

d

*Upstream requirements:* [RS\\_Main\\_00500,](#page-39-7) [RS\\_Main\\_00150](#page-39-1)

Additional information:

*Rationale:* Harmonized look and feel.

Platform

4

15 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

**CamelCase:** see [\[7\]](#page-41-7)

**Google C++ Style Guide:** see [\[9\]](#page-41-9)

**STL:** see [\[8\]](#page-41-8)

*Supporting Material:*

c

Platform

For all Functional Clusters: the name of their public methods and functions shall use upper-camel case. Further underscores shall not be used.

**exception 1:** any function that fundamentally replicates a function which has been defined by an external standard (including, but not limited to, the C++ standard) shall keep that external standard's naming rules for that function, and for all symbols associated with it, including any external functions that

**exception 2:** all requirements and expectations that the C++ language

For the exceptions mentioned above the following rationals are given:

by the C++ standard. Amongst these are: all operator functions,

standard or the C++ standard library place on the naming of certain symbols

**Rational for exception 2:** Certain special member functions and types cannot adopt the principal AUTOSAR naming rules, because their naming is defined

begin()/end() and all their variations, and virtual functions inherited from base

For all Functional Clusters: the name of parameters in public methods shall use

lower camel case. Further underscores shall not be used. Capitalized

16 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

Capitalized acronyms shall be used as single words.

Further the following exceptions are given:

are highly integrated with it.

shall be heeded for all functions.

classes of the C++ standard library.

**Google C++ Style Guide:** see [\[9\]](#page-41-9)

acronyms shall be used as single words.

**CamelCase:** see [\[7\]](#page-41-7)

*Upstream requirements:* [RS\\_Main\\_00500,](#page-39-7) [RS\\_Main\\_00150](#page-39-1)

CamelCase: see [\[7\]](#page-41-7)

**STL:** see [\[8\]](#page-41-8)

<span id="page-15-1"></span>**[RS\_AP\_00121] Parameter names**

*Rationale:* Harmonized look and feel.

<span id="page-15-0"></span>**[RS\_AP\_00120] Method and Function names**

d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c

d

c

*Dependencies:* – *Use Case:* –

*Upstream requirements:* [RS\\_Main\\_00500,](#page-39-7) [RS\\_Main\\_00150](#page-39-1)

Platform

For all Functional Clusters: the name of their public variables (like Common Variable names, Class Data Members and Struct Data Members) shall use lower camel case. Further underscores shall not be used. Capitalized

For all Functional Clusters: the name of public enumerations shall use upper-camel case. The individual enumerators and constants shall be written with a leading "k" followed by upper-camel case. Further underscores shall

Out parameters shall not be used for returning values except for "expensive" in-place modifications. An example for such an exception would be the

repeated retrieval of very large values using the same buffer to avoid repeated

5

17 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

not be used. Capitalized acronyms shall be used as single words.

<span id="page-16-0"></span>**[RS\_AP\_00124] Variable names**

*Rationale:* Harmonized look and feel.

*Rationale:* Harmonized look and feel.

<span id="page-16-2"></span>**[RS\_AP\_00141] Usage of out parameters**

*Upstream requirements:* [RS\\_Main\\_00150](#page-39-1)

*Rationale:* Harmonized look and feel.

d

c

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Upstream requirements:* [RS\\_Main\\_00500,](#page-39-7) [RS\\_Main\\_00150](#page-39-1)

CamelCase: see [\[7\]](#page-41-7)

<span id="page-16-1"></span>**[RS\_AP\_00125] Enumerator and constant names** *Upstream requirements:* [RS\\_Main\\_00500,](#page-39-7) [RS\\_Main\\_00150](#page-39-1)

CamelCase: see [\[7\]](#page-41-7)

memory allocations.

acronyms shall be used as single words.

Platform

4

18 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

*Usage of out parameters*.

to output parameters.

• See Architectural Decision in FO\_EXP\_SWArchitecturalDecisions [\[10\]](#page-41-10)

• C++ Core Guidelines [\[6\]](#page-41-6): F.20: For "out" output values, prefer return values

*Supporting Material:*

c

Platform

All API function specifications shall give the exact list of standardized errors (linked to the ErrorDomains which define them) that can originate from them, and which situations can cause which of those errors. Furthermore, for return values (especially integral, floating-point, enumeration, and string), the exact

APIs can be extended with vendor-specific error codes. These are not part of

<span id="page-18-0"></span>**[RS\_AP\_00119] Return values / application errors**

Additional information:

range of possible values shall be specified.

the AUTOSAR SWS specifications.

<span id="page-18-1"></span>**[RS\_AP\_00138] Return type of asynchronous function calls**

<span id="page-18-2"></span>**[RS\_AP\_00139] Return type of synchronous function calls**

*Description:* Asynchronous function calls that need to return a value, or that can potentially fail should use ara::core::Future as return type.

*Description:* Synchronous function calls that can potentially fail should use ara::core::

5

19 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

Result as return type and use it for returning both values and errors.

*Upstream requirements:* [RS\\_Main\\_00150](#page-39-1)

*Rationale:* Harmonized look and feel.

–

*Upstream requirements:* [RS\\_Main\\_00150](#page-39-1)

*Rationale:* Harmonized look and feel.

–

*Upstream requirements:* [RS\\_Main\\_00150](#page-39-1)

*Rationale:* Harmonized look and feel.

d

*Description:*

*Supporting Material:*

c

d

c

d

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Supporting Material:*

Platform

4

20 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

*Supporting Material:*

c

–

Platform

<span id="page-20-0"></span>**[RS\_AP\_00142] Handling of unsuccessful operations** *Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00011](#page-39-5)

non-recoverable ones.

*Description:* Functional Clusters shall differentiate recoverable unsuccessful operations from

<span id="page-20-2"></span>**[RS\_AP\_00153] Assignment operators should restrict "this" to lvalues**

*Description:* All specifications of assignment operators should be declared with the

Assigning to temporaries is rarely, if ever, useful, and is more likely the result of a programming mistake. Adding the "&" ref-qualifier lets the compiler detect

If the construction of an object can fail in a way that is recoverable by the caller, the class shall have named constructors returning a Result in addition to its regular constructors. Unless other considerations apply, the name of a named constructor should be *Create*, and its arguments shall be the same as those of the corresponding regular constructor. Named constructors shall be marked as

5

21 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

d

c

d

c

d

*Rationale:* – *Dependencies:* – *Use Case:* –

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-2)

*Use Case:* Safety-related projects

ref-qualifier &.

and reject such code.

HIC++ v4.0, see [\[11\]](#page-41-11)

<span id="page-20-1"></span>**[RS\_AP\_00144] Availability of a named constructor**

*Rationale:* All objects should be valid after their construction.

noexcept.

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012,](#page-39-9) [RS\\_Main\\_00350](#page-39-6)

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:* – *Use Case:* –

*Dependencies:* –

Platform

4

22 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

object, throw an exception.

• See Architectural Decision in FO\_EXP\_SWArchitecturalDecisions [\[10\]](#page-41-10) *Usage of named constructors for exception-less object creation*

• C++ Core Guidelines [\[6\]](#page-41-6): C.42: If a constructor cannot construct a valid

*Supporting Material:*

c

Platform

The rule of five shall apply. If it is necessary to define or =delete any copy, move, or destructor function, define or =delete them all. It is necessary to define own constructors, if the default (or implicit created) constructors will not

• See Architectural Decision in FO\_EXP\_SWArchitecturalDecisions [\[10\]](#page-41-10) *Usage of named constructors for exception-less object creation*

**–** C.41: A constructor should create a fully initialized object

23 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

**–** C.21: If you define or =delete any copy, move, or destructor function, define

<span id="page-22-0"></span>**[RS\_AP\_00145] Availability of special member functions**

create valid and fully initialized object.

• C++ Core Guidelines [\[6\]](#page-41-6):

or =delete them all

*Upstream requirements:* [RS\\_Main\\_00011](#page-39-5)

*Rationale:* Consistency.

*Dependencies:* – *Use Case:* –

d

*Description:*

*Supporting Material:*

c

Platform

<span id="page-23-0"></span>**[RS\_AP\_00146] Classes whose construction requires interaction by the ARA**

*Rationale:* To show the intent that this class is not intended to be constructable by the

*of named constructors for exception-less object creation*

<span id="page-23-1"></span>**[RS\_AP\_00147] Classes that are created with an InstanceSpecifier as an argu-**

• set copy constructor and operator to deleted,

*Rationale:* To only have one way to construct the object and register the internals.

argument shall define the [standard Violation](#page-7-1) InstanceSpecifierMappingIntegrityViolation [SWS\_CORE\_13003] defined in [\[3,](#page-41-3) AP SWS Core].

5

24 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

<span id="page-23-2"></span>**[RS\_AP\_00170] InstanceSpecifierMappingIntegrityViolation** d

*of named constructors for exception-less object creation*

A class which is not intended to be constructable by application shall delete the default constructor. This does not apply to abstract base classes, as they are

See Architectural Decision in FO\_EXP\_SWArchitecturalDecisions [\[10\]](#page-41-10) *Usage*

Classes that are created with an ara::core::InstanceSpecifier as an

• optionally have a non-throwing move constructor and operator (noexcept).

See Architectural Decision in FO\_EXP\_SWArchitecturalDecisions [\[10\]](#page-41-10) *Usage*

Constructors or named constructors that have an InstanceSpecifier as an

Additional information: The [standard Violation](#page-7-1) text shall be taken from the [Violation](#page-7-1) message itself (i.e. the Doxygen Tag has no message text)

**framework**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

d

c

d

c

*Upstream requirements:* [RS\\_Main\\_00011](#page-39-5)

application.

**ment are not copyable, but at most movable.**

argument shall:

*Upstream requirements:* [RS\\_Main\\_00011](#page-39-5)

not constructable by definition.

Platform

4

execution is in line with the strategy to fail early.

argument shall define the [standard Violation](#page-7-1)

execution is in line with the strategy to fail early.

argument shall define the [standard Violation](#page-7-1)

execution is in line with the strategy to fail early.

25 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

mapping does not match the expected type of PortInterface: *{portInterfaceTypeName}* referenced by a *{mappingTypeName}*."

The rationale to treat this as a [Violation](#page-7-1) is that this is seen as an integration error which anyway cannot be handled by the caller of the API. Aborting

Constructors or named constructors that have an InstanceSpecifier as an

PortInterfaceMappingViolation [SWS\_CORE\_13004] defined in [\[3,](#page-41-3)

Additional information: The [standard Violation](#page-7-1) text shall be: "The type of

The rationale to treat this as a [Violation](#page-7-1) is that this is seen as an integration error which anyway cannot be handled by the caller of the API. Aborting

Constructors or named constructors that have an InstanceSpecifier as an

ProcessMappingViolation [SWS\_CORE\_13005] defined in [\[3,](#page-41-3) AP SWS

Additional information: The [standard Violation](#page-7-1) text shall be taken from the [Violation](#page-7-1) message itself (i.e. the Doxygen Tag has no message text)

The rationale to treat this as a [Violation](#page-7-1) is that this is seen as an integration error which anyway cannot be handled by the caller of the API. Aborting

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

c

*Dependencies:* – *Use Case:* –

–

<span id="page-24-1"></span>**[RS\_AP\_00172] ProcessMappingViolation** d

Core].

–

c

*Dependencies:* – *Use Case:* –

–

<span id="page-24-0"></span>**[RS\_AP\_00171] PortInterfaceMappingViolation** d

AP SWS Core].

Platform

<span id="page-25-2"></span>**[RS\_AP\_00173] InstanceSpecifierAlreadyInUseViolation** d

defined in [\[3,](#page-41-3) AP SWS Core].

argument shall define the [standard Violation](#page-7-1)

execution is in line with the strategy to fail early.

<span id="page-25-1"></span>**[RS\_AP\_00157] Existence of a copy constructor and a copy assignment** d

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012,](#page-39-9) [RS\\_Main\\_00350](#page-39-6)

core provides the equivalent types.

*Description:* Classes for which the copy operation can fail with a recoverable error shall not implement copy constructors nor copy assignments.

*Description:* ARA interface shall use ara::core types instead of C++ standard types if ara::

*Use Case:* The ara::core types shall define common types in AP. Furthermore, it allows

26 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

platform vendors to e.g. make use of own allocators for safety related projects.

Constructors or named constructors that have an InstanceSpecifier as an

InstanceSpecifierAlreadyInUseViolation [SWS\_CORE\_13006]

Additional information: The [standard Violation](#page-7-1) text shall be taken from the [Violation](#page-7-1) message itself (i.e. the Doxygen Tag has no message text)

The rationale to treat this as a [Violation](#page-7-1) is that this is seen as an integration error which anyway cannot be handled by the caller of the API. Aborting

*Description:*

*Rationale:*

*Supporting Material:*

c

c

d

c

*Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

–

–

–

<span id="page-25-0"></span>**[RS\_AP\_00127] Usage of ara::core types**

Platform

<span id="page-26-1"></span>**[RS\_AP\_00143] Use 32-bit integral types by default**

*Description:* Type aliases to integral types, and scoped enum base types should prefer

<span id="page-26-0"></span>**[RS\_AP\_00129] Public types defined by functional clusters shall be designed to**

Public types defined by functional clusters shall be designed to allow implementation without dynamic memory allocation after the init-phase (i.e.

after reaching Execution State Running of Execution Management).

27 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

Memory allocator used in the project needs to guarantee that memory

allocation and deallocation are executed within defined time constraints that are appropriate for the response time constraints defined for the real-time system

See Architectural Decision in FO\_EXP\_SWArchitecturalDecisions [\[10\]](#page-41-10) *Dynamic*

32-bit types over 16-bit or 8-bit ones. *Rationale:* Many CPUs lack instructions to handle such types efficiently.

**allow implementation without dynamic memory allocation**

and its programs.

*memory allocation*.

*Use Case:* Safety related projects

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012,](#page-39-9) [RS\\_Main\\_00350](#page-39-6)

*Upstream requirements:* [RS\\_Main\\_00002](#page-39-10)

–

d

c

d

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

Platform

APIs shall be designed in a way that the ownership of each data is unique. This is achieved either by transferring ownership between caller and callee (e.g. by means of std::move) or by creating a copy of data at the receiver. In case of ownership transfer usage of unique\_ptr instead of shared\_ptr shall be used. In case of asynchronous operations the type ara::core::Future shall be used

See Architectural Decision in FO\_EXP\_SWArchitecturalDecisions [\[10\]](#page-41-10) *Use of*

The default encoding of any string type (like ara::core::String or ara:: core::StringView) in the ARA interfaces shall be UTF-8. In case the encoding is deviating from UTF-8, it shall be documented in the API definition

Any reference of an API on application level to another element in the model shall refer to the other element using an ara::core::InstanceSpecifier. Modeling shall be done with PortPrototypes. No alternative methods of creating references to other elements in the model, such as FC-defined IDs are allowed.

5

28 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

<span id="page-27-0"></span>**[RS\_AP\_00135] Avoidance of shared ownership**

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c

d

c

d

*Dependencies:* – *Use Case:* –

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012,](#page-39-9) [RS\\_Main\\_00350](#page-39-6)

to avoid introduction of own shared states.

*local proxy objects for shared access to objects*.

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012,](#page-39-9) [RS\\_Main\\_00350](#page-39-6)

(including the rationale as a note).

*Use Case:* Compatibility of strings in the platform

UTF-8: ISO/IEC 10646

<span id="page-27-2"></span>**[RS\_AP\_00137] Connecting run-time interface with model**

*Rationale:* Decoupling of interfaces and harmonized look and feel.

for destruction) to manage.

<span id="page-27-1"></span>**[RS\_AP\_00136] Usage of string types**

*Rationale:* Harmonized usage

*Upstream requirements:* [RS\\_Main\\_00150](#page-39-1)

*Rationale:* Unique ownership is conceptually simpler and more predictable (responsibility

Platform

4

Access to modeled resources shall be granted only to the process that is assigned to the given InstanceSpecifier mapped to the resource, otherwise it

ARA types shall use the "final specifier", unless they are meant to be used as a base class. All virtual functions of a non-final class that are not intended to be

See Architectural Decision in FO\_EXP\_SWArchitecturalDecisions [\[10\]](#page-41-10) *Types*

*Dependencies:* – *Use Case:* –

–

<span id="page-28-1"></span>**[RS\_AP\_00158] IAM access violations** d

*Dependencies:* PortPrototype Process-Mapping

<span id="page-28-0"></span>**[RS\_AP\_00140] Usage of "final specifier"**

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012](#page-39-9)

overwritten by a user of the API shall be final.

tional clusters are themselves meant to be used as base classes.

*Rationale:* Clear expression of the design (class hierarchy). Avoid problems that arise

when deriving of a type which is not prepared for sub-classing.

*defined in the Adaptive Runtime for Applications should be final*.

Note: The child classes of ara::core::Exception specified in the individual func-

29 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

shall be treated as a Violation.

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c

c

d

c

Platform

APIs shall document the lifetime of their arguments if they deviate from the

Additional information: If the lifetime has to be documented, the description

The according RQ of the "C++ core guidelines" are too weak .. (they state, that it needs to be made sure that a default argument is always the same) ... this

C++ Core Guidelines [\[6\]](#page-41-6): C.140: Do not provide different default arguments for

would lead to code duplication with dependencies and high risks of inconsistencies, which can easily lead to unexpected behavior.

standard lifetime (valid in the context of the function call).

• the argument is only valid in the context of the function call.

shall start with "**Lifetime:**" in a new line.

• is passing its ownership, or

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012](#page-39-9)

There is no need to document if the argument

<span id="page-29-0"></span>**[RS\_AP\_00148] Default arguments are not allowed in virtual functions**

*Description:* Default arguments shall not be used at all in virtual functions.

a virtual function and an overrider

*Rationale:* Avoidance of cluster-specific initialization functions.

<span id="page-29-2"></span>**[RS\_AP\_00155] Avoidance of cluster-specific initialization functions**

*Description:* If a cluster needs an explicit initialization/de-initialization, it shall use ara:: core::Initialize/ara::core::Deinitialize.

5

30 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

<span id="page-29-1"></span>**[RS\_AP\_00161] Arguments with an extended lifetime** *Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012](#page-39-9)

d

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Dependencies:* –

c

d

c

d

*Rationale:* – *Dependencies:* – *Use Case:* –

–

*Upstream requirements:* [RS\\_Main\\_00011](#page-39-5)

Platform

4

*Description:* Context IDs short names shall be 4 characters long with a prefix "#" (U+0023)

All AUTOSAR-defined context IDs are restricted to 4 ASCII characters in order to remain compatible with v1 of the DLT protocol, which only supports context

See [PRS\_Dlt\_01054] for the reserved Prefix in [\[12,](#page-41-12) Log and Trace Protocol

and predefined for each Functional Cluster.

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012,](#page-39-9) [RS\\_Main\\_00350](#page-39-6)

*Description:* Interfaces shall be designed to report recoverable errors via a suitable return type, such as ara::core::Result or ara::core::Future.

*Rationale:* Few compilers in the market allows to use exceptions in safety related projects.

• avoid "general error"-kinds of errors, e.g. *kGeneralError, kGenericError, kInter-*

31 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

*nalError* - always strive to describe concrete error conditions.

*Use Case:* –

–

*Upstream requirements:* [RS\\_Main\\_00500](#page-39-7)

*Use Case:* Avoid naming clashes.

<span id="page-30-2"></span>**[RS\_AP\_00156] Naming conventions for L&T Context ID**

IDs of 4 chars length.

Specification]

*Dependencies:* See [SWS\_CORE\_90024] for the resulting names.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

<span id="page-30-1"></span>**4.2.2 Error handling**

*Dependencies:* –

*Supporting Material:*

<span id="page-30-0"></span>**[RS\_AP\_00128] Error reporting**

*Use Case:* Safety-related projects

–

**Guidelines on recoverable errors:**

c

d

c

d

c

Platform

Note: It is recommended that error codes are recoverable and not too generic, but also not too specific. It is recommended to use the same error code for the same error reaction. e.g. lost daemon connection, link down, IPC corrupt, TCP/IP driver error, buffer overflow should be merged to the general communication error

• for error codes originating from a 3rd-party standard (e.g. ISO), prefer to take over those error code names as close to the original definitions as possible, even if that violates other of these guidelines (prefer to follow AR formatting, though,

> Functions with standardized recoverable errors or exceptions shall use a doxygen tag to classify the error behavior into one of the following:"rollback

• rollback semantics: Operations can fail, but are guaranteed to have no

• no rollback semantics: Failed operations can result in negative side effects, but all invariants are preserved and there are no resource leaks (including memory leaks). This case is assumed to be the default, e.g. due to lack of

to enable harmonized error handling and avoid undefined behavior.

*Rationale:* Defining a set of pre-defined types of recoverable errors is an essential aspect

negative side effects, leaving original data values intact.

Appendix E: Standard-Library Exception Safety in [\[13\]](#page-41-13)

**Guidelines on classification of recoverable error:** Rollback semantics should be restricted to no negative side effects. This should be the default for all functions that are not explicitly failure transparent. In the following see examples of side effects in

• Negative side effect by sending a message incorrectly or with corrupted content

• Negative side effect by involving active network communication (using ara::com

• No negative side effect: get..() method - there are no negative side effects on the

32 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

methods) because this may impact the communication server

• No side effect: e.g. transmission of a message is not started at all.

in ara::com.

d

*Description:*

*Use Case:*

*Supporting Material:*

communication:

server

c

*Dependencies:* –

e.g. follow the *kCamelCase* formatting)

• avoid to define error codes for non-recoverable errors

<span id="page-31-0"></span>**[RS\_AP\_00160] Classification of Behavior for Recoverable Error** *Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012,](#page-39-9) [RS\\_Main\\_00350](#page-39-6)

semantics" or "no rollback semantics"

further knowledge

Safety Profiles: [\[14\]](#page-41-14)

Platform

In case there are functions that have no rollback semantics, they have to explicitly

• operations are guaranteed to succeed. If an error occurs, it will be handled inter-

• it is noexcept and does not have a ara::core::Result nor ara::core::

specify this per error code.

Future return type

d

c

In case a function is failure transparent,

• it has no defined errors nor exceptions

**Guidelines on the usage of error codes:**

error.

*Use Case:* Safety-related projects

–

*Dependencies:* –

*Supporting Material:*

nally and not observed by the caller of the operation

<span id="page-32-0"></span>**[RS\_AP\_00149] Error handling for non-initialized Functional Cluster** *Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012,](#page-39-9) [RS\\_Main\\_00350](#page-39-6)

*Description:* Error codes for non-initialized Functional Cluster (i.e. when ara::core:: Initialize has not been called) shall be avoided.

*Rationale:* A call to a non-initialized API is treated as a violation because it is a systematic

The foundation for the classification is what a user of the API has to consider. In the failure transparent case there are no possible error scenarios. So, the user can expect the function to always succeed. This is the most convenient case possible from a user perspective. The other two possible classes are defined per standardized error (which can be an exception or ErrorCode). In case a specific error has rollback semantics a user does not have to make special considerations while attempting to recover from the situation, because the state of the system did not change due to this failed call. Particularly, retrying the call can be done without issues. In contrast to this, in a situation without rollback semantics, additional considerations have to be made. The state of the system cannot be assumed to be the same as before the call. As a consequence, the user might have to manually trigger a more complex response.

For example if *ara::per::ResetKeyValueStorage* fails with the error *kAuthentication-Failed* this has rollback semantics. The state of the system is the same before as after this failed call. However, in the case of the error *kOutOfStorageSpace* on the same function it is not prescribed by the standard that the state must not have changed - hence the no rollback semantics classification. In that situation a user has to assume that some of the key-value pairs were reset while for others the reset could not

33 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

Platform

be done due to missing physical storage space. In this case the user might have to release some storage that is not strictly required and only then retry to reset the Key-ValueStorage. Only after the call was successfully executed can a consistent state be

• avoid "...Error" suffixes, e.g. *kBadSomethingError* - all these enum values are

• prefer singular to plural form, e.g. prefer *kInvalidArgument* over *kInvalidArgu-*

• prefer to omit predicates, e.g. prefer *kSomethingNotValid* over *kSome-*

• American English has to be used: e.g. modeled(AE) over modelled(BE)

• get rid of redundant suffixes like "error" (e.g. by more fine-grained errors), or "is". Example: Communication\*Is\*Lost\*Error\* vs CommunicationLost (last should be

• verbs should be avoided. If it is unavoidable past is preferred, e.g. ...Failed and

• Prefer to phrase "failed-effort"-kind of error codes as "<Something>Failed", as

• Prefer <Subject><Adverb> over <Adjective><Subject>, e.g. "ResourceBusy"

Since the error handling strategy in the AP is intended to be used in an exceptionless context many considerations that apply to "normal" C++ code and libraries do not apply to the AP. Therefore the guidance on the use of noexcept contradicts the strategy taken

Since errors are communicated through the ara::core::Result and ara:: core::Future types as well as Violations instead of Exceptions, it is possible (even the default) to have functions with defined error conditions that still can not throw exceptions. This is the biggest difference in how the noexcept specifer needs to be interpreted depending on the context: In the context of AP noexcept does not mean that the function can not fail! Since there is the ara::core::Result and ara:: core::Future error mechanism it is usually harmful to also allow exceptions. This is because it introduces inefficiencies. Also users of the API might have to also consider

34 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

opposed to e.g. "CouldNot<something>" or "FailedTo<something>"

• prefer to omit verbs, e.g. prefer *kFileNotFound* over *kFile\*Was\*NotFound*

errors, there is no need to mention "Error" again

*ments*, even if multiple arguments may be affected

assumed.

**Guidelines on error naming:**

*thing\*Is\*NotValid*

used)

not ...Fails

canceled(AE) over cancelled(BE)

rather than "BusyResource"

Exceptions which would make the API hard to use.

<span id="page-33-0"></span>**4.2.3 The use of noexcept**

e.g., in the C++ STL.

Platform

,

In contrast to the C++ standard, the AP specification tries to avoid undefined behavior wherever possible. One key mechanism for that are Violations ( [SWS\_CORE\_00021] ) that indicate nonrecoverable errors. Violations are often used in places where the C++ standard would define undefined behavior. That adds to gap between the two worlds, since a function with a defined violation can still have a wide contract and thus

potentially be noexcept.

*Rationale:* – *Dependencies:* –

*Supporting Material:*

d

c

d

c

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* –

*Status:* OBSOLETE

*Use Case:* Safety-related projects

*Status:* OBSOLETE

*Use Case:* Safety-related projects

N3279: see [\[15\]](#page-41-15)

"narrow contract".

the container must not be empty.

<span id="page-34-1"></span>**[RS\_AP\_00133] noexcept behavior of move and swap operations**

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012,](#page-39-9) [RS\\_Main\\_00350](#page-39-6)

should use a conditional noexcept specification.

35 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

<span id="page-34-0"></span>**[RS\_AP\_00132] noexcept behavior of API functions**

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012,](#page-39-9) [RS\\_Main\\_00350](#page-39-6)

*Description:* Each library function having a wide contract that cannot throw or shall never throw should be marked as unconditionally noexcept.

> A function has a "wide contract" if it does not specify any undefined behavior. It therefore does not put any additional runtime constraints on its arguments, any object state, or any global state. The opposite of a "wide contract" is called a

> An example of a function with a wide contract would be ara::core::Vector <T>::size(). An example of a function with a narrow contract would be ara::core::Vector<T>::front(), because it has the precondition that

> If a library swap function, move-constructor, or move-assignment operator is conditionally-wide (i.e. can be proven to not throw by applying the noexcept operator) then it should be marked as conditionally noexcept. No other function

Platform

<span id="page-35-0"></span>**[RS\_AP\_00134] noexcept behavior of class destructors**

"noexcept" specifier.

N3279: see [\[15\]](#page-41-15)

<span id="page-35-2"></span>**[RS\_AP\_00159] usage of "noexcept" specifier** d

**Additional Constraints:**

<span id="page-35-1"></span>below the spec item)

(i.e."noexcept(true)").

class

*Use Case:* Safety-related projects

–

• More specific requirements:

specific requirements" cases.

*Use Case:* Safety-related projects

d

c

*Rationale:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00010,](#page-39-8) [RS\\_Main\\_00012,](#page-39-9) [RS\\_Main\\_00350](#page-39-6)

*Description:* Class destructor shall not throw. They shall use an explicitly supplied

Functions shall be annotated using the "noexcept" specifier

shall be [non-throwing](#page-35-1) (i.e."noexcept(true)").

**–** Should still prefer the use of "noexcept(true)"

Examples of functions that are intend to support error handling with exceptions:

36 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

• Functions should be [non-throwing](#page-35-1) (i.e."noexcept(true)"), except functions that are intended to support error handling with exceptions. (Note: See list

**–** Functions that return an ara::core::Result or ara::core::Future

assignment operators, move assignment operators, and other operators

• Special case: Functions that are templated or are members of a templated

**–** May additionally also use [conditionally noexcept](#page-7-3) in the "More

The use of a restrictive noexcept specifier wherever feasible restricts the to expected error behavior to the AP-specific exceptionless solutions and thus make the API more deterministic, more performant, and simpler to use.

• Constructors that explicitly define exceptions shall be "noexcept(false)". • Functions that are [failure transparent](#page-7-2) shall be [non-throwing](#page-35-1)

**–** Default constructors, copy constructors, move constructors, copy

shall be [non-throwing](#page-35-1) (i.e."noexcept(true)") if they exist.

Platform

• ara::core::Future::get

<span id="page-36-0"></span>**4.2.4 Thread Safety**

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

c

c

• ara::core::Result::ValueOrThrow

<span id="page-36-1"></span>**[RS\_AP\_00163] Reentrancy of Functions** d

–

–

*Rationale:* Usability, concurrency.

<span id="page-36-2"></span>**[RS\_AP\_00164] Thread-safety of Functions** d

table describing the function.

<span id="page-36-3"></span>**[RS\_AP\_00165] Concurrent Use of Different Objects** d

*Description:* AUTOSAR APIs shall be designed such that different instances of AUTOSAR API classes can be used concurrently from different threads.

5

37 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

• ara::core::ErrorCode::ThrowAsException

• ara::core::ErrorDomain::ThrowAsException and overriding functions

*Description:* AUTOSAR API functions specified by Functional Clusters in Adaptive Platform shall be considered not reentrant unless stated otherwise.

thread-safety is sufficient, more appropriate, and easier to understand.

AUTOSAR API functions shall specify whether the function is thread-safe or not thread-safe by using either "thread-safe" or "not thread-safe" value in the API

*Rationale:* In almost all cases where reentrancy is specified, a specification of

Platform

4

thread-safety specification of the overridden function.

the overriding function has to be also thread-safe.

Functions that override other functions specified in ara shall adhere to the

That means if the overridden function is not thread-safe the overriding function can be not thread-safe or thread-safe. If the overridden function is thread-safe

Callback functions shall define the "Thread-safety" property in their API table.

In the case of notification callbacks registered at runtime, the following pattern

/// @arthreadsafety{%%%} <this is the thread-safety of how the

/// @arthreadsafety{%%%} <this is the thread-safety of this ara-API> ara::core::Result<void> SetExampleCallback(ExampleCallback callback);

using ExampleCallback = std::function<void(void)>;

38 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Rationale:* – *Dependencies:* – *Use Case:* –

c

*Rationale:* – *Dependencies:* – *Use Case:* –

c

–

–

<span id="page-37-1"></span>**[RS\_AP\_00169] Thread-safety of Overriding Functions** d

<span id="page-37-0"></span>**[RS\_AP\_00162] Thread-safety of the Callback Function** d

callback has to be implemented>

Additional Information:

has to be used:

Additional Information:

Platform

<span id="page-38-0"></span>**4.2.5 Versioning of Service Interface API**

distinguish between the different versions of a service.

<span id="page-38-1"></span>**[RS\_AP\_00166] Versioning of ServiceInterfaces** d

minorVersion numbers.

changes are introduced.

changes are introduced.

*Description:*

*Supporting Material:*

c

*Rationale:* – *Dependencies:* – *Use Case:* –

–

On the Adaptive Platform the client and the provider of a service rely on a contract which covers the service interface and behavior. The interface and the behavior of a service may change over time. Therefore, service contract versioning shall be used to

> Every Functional Cluster of the Adaptive Platform that provides a Service Interface shall also provide its version which consists of a majorVersion and a

The majorVersion number shall be increased when backwards-incompatible

The minorVersion number shall be increased when backwards-compatible

39 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

Platform

[\[RS\\_AP\\_00132\]](#page-34-0) [\[RS\\_AP\\_00133\]](#page-34-1) [\[RS\\_AP\\_00134\]](#page-35-0) [\[RS\\_AP\\_00135\]](#page-27-0) [\[RS\\_AP\\_00136\]](#page-27-1) [\[RS\\_AP\\_00140\]](#page-28-0) [\[RS\\_AP\\_00142\]](#page-20-0) [\[RS\\_AP\\_00144\]](#page-20-1) [\[RS\\_AP\\_00148\]](#page-29-0) [\[RS\\_AP\\_00149\]](#page-32-0) [\[RS\\_AP\\_00160\]](#page-31-0) [\[RS\\_AP\\_00161\]](#page-29-1)

[\[RS\\_AP\\_00147\]](#page-23-1) [\[RS\\_AP\\_00150\]](#page-10-1) [\[RS\\_AP\\_00151\]](#page-9-2)

[\[RS\\_AP\\_00132\]](#page-34-0) [\[RS\\_AP\\_00133\]](#page-34-1) [\[RS\\_AP\\_00134\]](#page-35-0) [\[RS\\_AP\\_00135\]](#page-27-0) [\[RS\\_AP\\_00136\]](#page-27-1) [\[RS\\_AP\\_00140\]](#page-28-0) [\[RS\\_AP\\_00144\]](#page-20-1) [\[RS\\_AP\\_00148\]](#page-29-0) [\[RS\\_AP\\_00149\]](#page-32-0)

[\[RS\\_AP\\_00111\]](#page-8-0) [\[RS\\_AP\\_00115\]](#page-11-0) [\[RS\\_AP\\_00116\]](#page-13-1) [\[RS\\_AP\\_00119\]](#page-18-0) [\[RS\\_AP\\_00120\]](#page-15-0) [\[RS\\_AP\\_00121\]](#page-15-1) [\[RS\\_AP\\_00122\]](#page-13-0) [\[RS\\_AP\\_00124\]](#page-16-0) [\[RS\\_AP\\_00125\]](#page-16-1) [\[RS\\_AP\\_00137\]](#page-27-2) [\[RS\\_AP\\_00138\]](#page-18-1) [\[RS\\_AP\\_00139\]](#page-18-2) [\[RS\\_AP\\_00141\]](#page-16-2) [\[RS\\_AP\\_00154\]](#page-12-0) [\[RS\\_AP\\_00174\]](#page-11-2)

[\[RS\\_AP\\_00132\]](#page-34-0) [\[RS\\_AP\\_00133\]](#page-34-1) [\[RS\\_AP\\_00134\]](#page-35-0) [\[RS\\_AP\\_00135\]](#page-27-0) [\[RS\\_AP\\_00136\]](#page-27-1) [\[RS\\_AP\\_00144\]](#page-20-1) [\[RS\\_AP\\_00149\]](#page-32-0) [\[RS\\_AP\\_00150\]](#page-10-1) [\[RS\\_AP\\_00151\]](#page-9-2)

[\[RS\\_AP\\_00115\]](#page-11-0) [\[RS\\_AP\\_00116\]](#page-13-1) [\[RS\\_AP\\_00120\]](#page-15-0) [\[RS\\_AP\\_00121\]](#page-15-1) [\[RS\\_AP\\_00122\]](#page-13-0) [\[RS\\_AP\\_00124\]](#page-16-0) [\[RS\\_AP\\_00125\]](#page-16-1) [\[RS\\_AP\\_00154\]](#page-12-0) [\[RS\\_AP\\_00156\]](#page-30-2)

[\[RS\\_AP\\_00155\]](#page-29-2) [\[RS\\_AP\\_00167\]](#page-10-0)

[\[RS\\_AP\\_00160\]](#page-31-0) [\[RS\\_AP\\_00161\]](#page-29-1)

[\[RS\\_AP\\_00160\]](#page-31-0) [\[RS\\_AP\\_00167\]](#page-10-0)

[\[RS\\_AP\\_00130\]](#page-8-1) [\[RS\\_AP\\_00153\]](#page-20-2)

[\[RS\\_AP\\_00114\]](#page-9-0)

[\[RS\\_AP\\_00174\]](#page-11-2)

<span id="page-39-0"></span>**5 Requirements Tracing**

<span id="page-39-10"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software

<span id="page-39-4"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-39-1"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-39-2"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-39-7"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

functionality

<span id="page-39-3"></span>**Requirement Description Satisfied by [RS\_Main\_00001]** Real-Time System Software Platform [\[RS\\_AP\\_00114\]](#page-9-0)

> platform for high performance computing platforms

Communication Interface

deployment and reallocation of AUTOSAR Application Software

software standards and consolidate de-facto standards for basic software

ments of these.

The following table references the requirements specified in [\[16\]](#page-41-16) and links to the fulfill-

<span id="page-39-8"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_AP\\_00127\]](#page-25-0) [\[RS\\_AP\\_00128\]](#page-30-0) [\[RS\\_AP\\_00129\]](#page-26-0)

<span id="page-39-5"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_AP\\_00142\]](#page-20-0) [\[RS\\_AP\\_00145\]](#page-22-0) [\[RS\\_AP\\_00146\]](#page-23-0)

<span id="page-39-9"></span>**[RS\_Main\_00012]** Highly Available Systems Support [\[RS\\_AP\\_00127\]](#page-25-0) [\[RS\\_AP\\_00128\]](#page-30-0) [\[RS\\_AP\\_00129\]](#page-26-0)

<span id="page-39-6"></span>**[RS\_Main\_00350]** Documented Software Architecture [\[RS\\_AP\\_00127\]](#page-25-0) [\[RS\\_AP\\_00128\]](#page-30-0) [\[RS\\_AP\\_00129\]](#page-26-0)

**Table 5.1: Requirements Tracing**

40 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

[\[RS\\_AP\\_00143\]](#page-26-1)

Platform

**Defined Trace Groups**

**TG\_AP\_GeneralNonFunctional** [\[RS\\_AP\\_00111\]](#page-8-0) [\[RS\\_AP\\_00114\]](#page-9-0) [\[RS\\_AP\\_00115\]](#page-11-0) [\[RS\\_AP\\_00116\]](#page-13-1) [\[RS\\_AP\\_00119\]](#page-18-0)

**Table 5.2: Trace Groups of this document**

41 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

[\[RS\\_AP\\_00120\]](#page-15-0) [\[RS\\_AP\\_00121\]](#page-15-1) [\[RS\\_AP\\_00122\]](#page-13-0) [\[RS\\_AP\\_00124\]](#page-16-0) [\[RS\\_AP\\_00125\]](#page-16-1) [\[RS\\_AP\\_00127\]](#page-25-0) [\[RS\\_AP\\_00128\]](#page-30-0) [\[RS\\_AP\\_00129\]](#page-26-0) [\[RS\\_AP\\_00130\]](#page-8-1) [\[RS\\_AP\\_00132\]](#page-34-0) [\[RS\\_AP\\_00133\]](#page-34-1) [\[RS\\_AP\\_00134\]](#page-35-0) [\[RS\\_AP\\_00135\]](#page-27-0) [\[RS\\_AP\\_00136\]](#page-27-1) [\[RS\\_AP\\_00137\]](#page-27-2) [\[RS\\_AP\\_00138\]](#page-18-1) [\[RS\\_AP\\_00139\]](#page-18-2) [\[RS\\_AP\\_00140\]](#page-28-0) [\[RS\\_AP\\_00141\]](#page-16-2) [\[RS\\_AP\\_00142\]](#page-20-0) [\[RS\\_AP\\_00143\]](#page-26-1) [\[RS\\_AP\\_00144\]](#page-20-1) [\[RS\\_AP\\_00145\]](#page-22-0) [\[RS\\_AP\\_00146\]](#page-23-0) [\[RS\\_AP\\_00147\]](#page-23-1) [\[RS\\_AP\\_00148\]](#page-29-0) [\[RS\\_AP\\_00149\]](#page-32-0) [\[RS\\_AP\\_00150\]](#page-10-1) [\[RS\\_AP\\_00151\]](#page-9-2) [\[RS\\_AP\\_00153\]](#page-20-2) [\[RS\\_AP\\_00154\]](#page-12-0) [\[RS\\_AP\\_00155\]](#page-29-2) [\[RS\\_AP\\_00156\]](#page-30-2) [\[RS\\_AP\\_00157\]](#page-25-1) [\[RS\\_AP\\_00158\]](#page-28-1) [\[RS\\_AP\\_00159\]](#page-35-2) [\[RS\\_AP\\_00160\]](#page-31-0) [\[RS\\_AP\\_00161\]](#page-29-1) [\[RS\\_AP\\_00162\]](#page-37-0) [\[RS\\_AP\\_00163\]](#page-36-1) [\[RS\\_AP\\_00164\]](#page-36-2) [\[RS\\_AP\\_00165\]](#page-36-3) [\[RS\\_AP\\_00166\]](#page-38-1) [\[RS\\_AP\\_00167\]](#page-10-0) [\[RS\\_AP\\_00169\]](#page-37-1) [\[RS\\_AP\\_00170\]](#page-23-2) [\[RS\\_AP\\_00171\]](#page-24-0) [\[RS\\_AP\\_00172\]](#page-24-1) [\[RS\\_AP\\_00173\]](#page-25-2) [\[RS\\_AP\\_00174\]](#page-11-2)

<span id="page-40-0"></span>**5.1 Trace Groups**

**Identifier Included Requirements**

Platform

<span id="page-41-0"></span>**6 References**

1911700104

[lines.md](https://github.com/isocpp/CppCoreGuidelines/blob/50afe02/CppCoreGuidelines.md)

<span id="page-41-7"></span>[7] Camel case

<span id="page-41-9"></span>[9] Cpp Styleguide

no. P2816R0)

<span id="page-41-16"></span>[16] Main Requirements

AUTOSAR\_FO\_RS\_Main

<span id="page-41-2"></span>[2] Glossary

<span id="page-41-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_SWS\_Core

AUTOSAR\_AP\_RS\_General

<span id="page-41-8"></span>[8] Standard Template Library

<span id="page-41-11"></span>[11] High Integrity C++ (HIC++) v4.0

<span id="page-41-12"></span>[12] Log and Trace Protocol Specification

<span id="page-41-3"></span>[3] Specification of Adaptive Platform Core

<span id="page-41-6"></span>[6] C++ Core Guidelines of May 11, 2024

<https://en.wikipedia.org/wiki/CamelCase>

[https://en.wikipedia.org/wiki/Standard\\\_Template\\\_Library](https://en.wikipedia.org/wiki/Standard_Template_Library)

AUTOSAR\_FO\_EXP\_SWArchitecturalDecisions

AUTOSAR\_FO\_PRS\_LogAndTraceProtocol

<span id="page-41-14"></span><span id="page-41-13"></span>[13] The C++ Programming Language (PDF) (3rd ed.)

<span id="page-41-15"></span>[15] Conservative use of noexcept in the Library

[https://google.github.io/styleguide/cppguide.html\#Type\\\_Names](https://google.github.io/styleguide/cppguide.html#Type_Names)

<span id="page-41-10"></span>[10] Explanation of Adaptive and Classic Platform Software Architectural Decisions

<https://www.perforce.com/resources/qac/high-integrity-cpp-coding-standard>

[14] Safety Profiles: Type-and-resource Safe programming in ISO Standard C++ (Doc.

42 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2011/n3279.pdf>

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-41-4"></span>[4] General Requirements specific to Adaptive Platform

<span id="page-41-5"></span>[5] MISRA C++:2023: Guidelines for the use of C++17 in critical systems, ISBN 978-

[https://github.com/isocpp/CppCoreGuidelines/blob/50afe02/CppCoreGuide-](https://github.com/isocpp/CppCoreGuidelines/blob/50afe02/CppCoreGuidelines.md)

Platform

<span id="page-42-0"></span>**A Change History of this Document**

[\[RS\\_AP\\_00157\]](#page-25-1) Existence of a copy constructor and a copy assignment

[\[RS\\_AP\\_00160\]](#page-31-0) Classification of Behavior for Recoverable Error

**lease 24-11**

**Number Heading**

<span id="page-42-2"></span>**A.1.1 Added Requirements in R24-11**

[\[RS\\_AP\\_00158\]](#page-28-1) IAM access violations

[\[RS\\_AP\\_00163\]](#page-36-1) Reentrancy of Functions [\[RS\\_AP\\_00164\]](#page-36-2) Thread-safety of Functions

[\[RS\\_AP\\_00167\]](#page-10-0) MISRA C++:2023

[\[RS\\_AP\\_00159\]](#page-35-2) usage of "noexcept" specifier

[\[RS\\_AP\\_00161\]](#page-29-1) Arguments with an extended lifetime [\[RS\\_AP\\_00162\]](#page-37-0) Thread-safety of the Callback Function

[\[RS\\_AP\\_00165\]](#page-36-3) Concurrent Use of Different Objects [\[RS\\_AP\\_00166\]](#page-38-1) Versioning of ServiceInterfaces

[\[RS\\_AP\\_00169\]](#page-37-1) Thread-safety of Overriding Functions [\[RS\\_AP\\_00170\]](#page-23-2) InstanceSpecifierMappingIntegrityViolation

[\[RS\\_AP\\_00173\]](#page-25-2) InstanceSpecifierAlreadyInUseViolation

[\[RS\\_AP\\_00171\]](#page-24-0) PortInterfaceMappingViolation [\[RS\\_AP\\_00172\]](#page-24-1) ProcessMappingViolation

[\[RS\\_AP\\_00174\]](#page-11-2) PlatformExtension namespaces

[\[RS\\_AP\\_00111\]](#page-8-0) Source Code Portability Support

[\[RS\\_AP\\_00119\]](#page-18-0) Return values / application errors [\[RS\\_AP\\_00120\]](#page-15-0) Method and Function names

<span id="page-42-3"></span>**A.1.2 Changed Requirements in R24-11**

[\[RS\\_AP\\_00115\]](#page-11-0) Public namespaces [\[RS\\_AP\\_00116\]](#page-13-1) Header file name

[\[RS\\_AP\\_00121\]](#page-15-1) Parameter names [\[RS\\_AP\\_00122\]](#page-13-0) Type names

**Number Heading**

<span id="page-42-1"></span>**A.1 Change History of this document according to AUTOSAR Re-**

**Table A.1: Added Requirements in R24-11**

5

43 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

Platform

4

implementation without dynamic memory allocation

[\[RS\\_AP\\_00146\]](#page-23-0) Classes whose construction requires interaction by the ARA framework

**Table A.2: Changed Requirements in R24-11**

**Table A.3: Deleted Requirements in R24-11**

<span id="page-43-1"></span>**A.2 Change History of this document according to AUTOSAR Re-**

44 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

copyable, but at most movable.

Applications and Functional Clusters

[\[RS\\_AP\\_00149\]](#page-32-0) Error handling for non-initialized Functional Cluster

[\[RS\\_AP\\_00155\]](#page-29-2) Avoidance of cluster-specific initialization functions

[\[RS\\_AP\\_00156\]](#page-30-2) Naming conventions for L&T Context ID

Public types defined by functional clusters shall be designed to allow

Classes that are created with an InstanceSpecifier as an argument are not

Provide only interfaces that are intended to be used by AUTOSAR

**Number Heading**

[\[RS\\_AP\\_00129\]](#page-26-0)

[\[RS\\_AP\\_00147\]](#page-23-1)

[\[RS\\_AP\\_00150\]](#page-10-1)

[\[RS\\_AP\\_00124\]](#page-16-0) Variable names

[\[RS\\_AP\\_00125\]](#page-16-1) Enumerator and constant names

[\[RS\\_AP\\_00132\]](#page-34-0) noexcept behavior of API functions

[\[RS\\_AP\\_00135\]](#page-27-0) Avoidance of shared ownership

[\[RS\\_AP\\_00144\]](#page-20-1) Availability of a named constructor [\[RS\\_AP\\_00145\]](#page-22-0) Availability of special member functions

[\[RS\\_AP\\_00140\]](#page-28-0) Usage of "final specifier" [\[RS\\_AP\\_00141\]](#page-16-2) Usage of out parameters

[\[RS\\_AP\\_00151\]](#page-9-2) C++ Core Guidelines

<span id="page-43-0"></span>**A.1.3 Deleted Requirements in R24-11**

[RS\_AP\_00152] Faults inside constructor.

<span id="page-43-2"></span>**A.2.1 Added Requirements in R23-11**

**Number Heading**

**lease 23-11**

none

[\[RS\\_AP\\_00134\]](#page-35-0) noexcept behavior of class destructors

[\[RS\\_AP\\_00133\]](#page-34-1) noexcept behavior of move and swap operations

Platform

Classes that are created with an InstanceSpecifier as an argument are not

<span id="page-44-0"></span>**A.2.2 Changed Requirements in R23-11**

[\[RS\\_AP\\_00115\]](#page-11-0) Public namespaces.

<span id="page-44-1"></span>**A.2.3 Deleted Requirements in R23-11**

<span id="page-44-3"></span>**A.3.1 Added Requirements in R22-11**

<span id="page-44-4"></span>**A.3.2 Changed Requirements in R22-11**

[\[RS\\_AP\\_00141\]](#page-16-2) Usage of out parameters.

[\[RS\\_AP\\_00143\]](#page-26-1) Use 32-bit integral types by default. [\[RS\\_AP\\_00145\]](#page-22-0) Availability of special member functions.

**lease 22-11**

**Number Heading**

**Number Heading**

[\[RS\\_AP\\_00132\]](#page-34-0) noexcept behavior of API functions [\[RS\\_AP\\_00144\]](#page-20-1) Availability of a named constructor.

[\[RS\\_AP\\_00156\]](#page-30-2) Naming conventions for L&T Context ID.

[\[RS\\_AP\\_00156\]](#page-30-2) Naming conventions for L&T Context ID.

[\[RS\\_AP\\_00114\]](#page-9-0) C++ interface shall be compatible with C++14. [\[RS\\_AP\\_00137\]](#page-27-2) Connecting run-time interface with model.

copyable, but at most movable.

**Table A.4: Changed Requirements in R23-11**

<span id="page-44-2"></span>**A.3 Change History of this document according to AUTOSAR Re-**

**Table A.5: Added Requirements in R22-11**

[\[RS\\_AP\\_00146\]](#page-23-0) Classes whose construction requires interaction by the ARA framework. 5

45 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

**Number Heading**

[\[RS\\_AP\\_00147\]](#page-23-1)

none

Platform

4

**Table A.6: Changed Requirements in R22-11**

<span id="page-45-1"></span>**A.4 Change History of this document according to AUTOSAR Re-**

Provide only interfaces that are intended to be used by AUTOSAR

The AUTOSAR Adaptive Platform shall support source code portability for

Public types defined by functional clusters shall be designed to allow

[\[RS\\_AP\\_00148\]](#page-29-0) Default arguments are not allowed in virtual functions.

[\[RS\\_AP\\_00153\]](#page-20-2) Assignment operators should restrict "this" to lvalues

[\[RS\\_AP\\_00155\]](#page-29-2) Avoidance of cluster-specific initialization functions.

AUTOSAR Adaptive applications.

[\[RS\\_AP\\_00133\]](#page-34-1) noexcept behavior of move and swap operations

applications and other Functional Clusters.

**Table A.7: Added Requirements in R21-11**

implementation without dynamic memory allocation.

5

46 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

Classes which are created by an InstanceSpecifer shall not be copyable, but

**Number Heading**

**lease 21-11**

**Number Heading**

[\[RS\\_AP\\_00150\]](#page-10-1)

[\[RS\\_AP\\_00111\]](#page-8-0)

[\[RS\\_AP\\_00129\]](#page-26-0)

<span id="page-45-0"></span>**A.3.3 Deleted Requirements in R22-11**

<span id="page-45-2"></span>**A.4.1 Added Requirements in R21-11**

[\[RS\\_AP\\_00149\]](#page-32-0) Guidance on error handling.

[\[RS\\_AP\\_00151\]](#page-9-2) C++ Core Guidelines. [RS\_AP\_00152] Faults inside constructor.

[\[RS\\_AP\\_00154\]](#page-12-0) Internal namespaces.

<span id="page-45-3"></span>**A.4.2 Changed Requirements in R21-11**

[\[RS\\_AP\\_00115\]](#page-11-0) Public namespaces.

**Number Heading**

at most movable.

[\[RS\\_AP\\_00147\]](#page-23-1)

none

Platform

4

[\[RS\\_AP\\_00146\]](#page-23-0) Classes whose construction requires interaction by the ARA framework.

**Table A.8: Changed Requirements in R21-11**

<span id="page-46-1"></span>**A.5 Change History of this document according to AUTOSAR Re-**

[\[RS\\_AP\\_00146\]](#page-23-0) Classes whose construction requires interaction by the ARA framework.

**Table A.9: Added Requirements in R20-11**

5

47 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

Classes which are created by an InstanceSpecifer shall not be copyable, but

Classes which are created by an InstanceSpecifer shall not be copyable, but

**Number Heading**

[\[RS\\_AP\\_00147\]](#page-23-1)

none

[\[RS\\_AP\\_00135\]](#page-27-0) Avoidance of shared ownership.

[\[RS\\_AP\\_00141\]](#page-16-2) Usage of out parameters.

<span id="page-46-0"></span>**A.4.3 Deleted Requirements in R21-11**

<span id="page-46-2"></span>**A.5.1 Added Requirements in R20-11**

<span id="page-46-3"></span>**A.5.2 Changed Requirements in R20-11**

**Number Heading**

[\[RS\\_AP\\_00143\]](#page-26-1) Use 32-bit integral types by default. [\[RS\\_AP\\_00144\]](#page-20-1) Availability of a named constructor. [\[RS\\_AP\\_00145\]](#page-22-0) Availability of special member functions.

at most movable.

[\[RS\\_AP\\_00114\]](#page-9-0) C++ interface shall be compatible with C++14.

**lease 20-11**

**Number Heading**

[\[RS\\_AP\\_00147\]](#page-23-1)

[\[RS\\_AP\\_00140\]](#page-28-0) Usage of "final specifier" in ara types.

[\[RS\\_AP\\_00144\]](#page-20-1) Availability of a named constructor. [\[RS\\_AP\\_00145\]](#page-22-0) Availability of special member functions.

at most movable.

Platform

4

**Table A.10: Changed Requirements in R20-11**

<span id="page-47-1"></span>**A.6 Change History of this document according to AUTOSAR Re-**

**Table A.11: Added Requirements in 19-11**

5

48 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

mentation without dynamic memory allocation.

Public types defined by functional clusters shall be designed to allow imple-

**Number Heading**

**lease 19-11**

**Number Heading**

<span id="page-47-0"></span>**A.5.3 Deleted Requirements in R20-11**

<span id="page-47-2"></span>**A.6.1 Added Requirements in 19-11**

[\[RS\\_AP\\_00136\]](#page-27-1) Usage of string types.

[\[RS\\_AP\\_00141\]](#page-16-2) Usage of out parameters.

<span id="page-47-3"></span>**A.6.2 Changed Requirements in 19-11**

**Number Heading** [\[RS\\_AP\\_00115\]](#page-11-0) Namespaces. [\[RS\\_AP\\_00116\]](#page-13-1) Header file name.

[\[RS\\_AP\\_00122\]](#page-13-0) Type names.

[\[RS\\_AP\\_00133\]](#page-34-1) noexcept behavior of move and swap operations

[\[RS\\_AP\\_00137\]](#page-27-2) Connecting run-time interface with model. [\[RS\\_AP\\_00138\]](#page-18-1) Return type of asynchronous function calls. [\[RS\\_AP\\_00139\]](#page-18-2) Return type of synchronous function calls. [\[RS\\_AP\\_00140\]](#page-28-0) Usage of "final specifier" in ara types.

[\[RS\\_AP\\_00142\]](#page-20-0) Handling of unsuccessful operations.

[\[RS\\_AP\\_00119\]](#page-18-0) Return values / application errors.

[\[RS\\_AP\\_00127\]](#page-25-0) Usage of ara::core types.

[\[RS\\_AP\\_00135\]](#page-27-0) Avoidance of shared ownership.

[\[RS\\_AP\\_00129\]](#page-26-0)

none

Platform

4

mentation without dynamic memory allocation.

[RS\_AP\_00113] API specification shall comply with selected coding guidelines.

[RS\_AP\_00131] Use of verbal forms to express requirement levels.

**Table A.12: Changed Requirements in 19-11**

**Table A.13: Deleted Requirements in 19-11**

49 of 49 Document ID 714: AUTOSAR\_AP\_RS\_General

Public types defined by functional clusters shall be designed to allow imple-

**Number Heading**

[\[RS\\_AP\\_00129\]](#page-26-0)

[\[RS\\_AP\\_00128\]](#page-30-0) Error reporting.

<span id="page-48-0"></span>**A.6.3 Deleted Requirements in 19-11**

**Number Heading**

[\[RS\\_AP\\_00132\]](#page-34-0) noexcept behavior of API functions [\[RS\\_AP\\_00134\]](#page-35-0) noexcept behavior of class destructors Platform