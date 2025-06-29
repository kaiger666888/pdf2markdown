**Document Title** General Requirements specific to

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• No content changes.

document given

• More details to clause 1 Scope of

requirements putted below chapter 4.2 Non-functional requirements • Following requirements have been

[\[RS\\_AP\\_00113\]](#page-9-0), [\[RS\\_AP\\_00114\]](#page-9-1), [\[RS\\_AP\\_00115\]](#page-10-0), [\[RS\\_AP\\_00122\]](#page-11-0), [\[RS\\_AP\\_00120\]](#page-12-0), [\[RS\\_AP\\_00121\]](#page-12-1), [\[RS\\_AP\\_00124\]](#page-13-0), [\[RS\\_AP\\_00125\]](#page-13-1) • Following requirements have been

• Former chapter 4.3 on Design

revised: [\[RS\\_AP\\_00111\]](#page-7-0),

deleted: [RS\_AP\_00117],

added: [\[RS\\_AP\\_00127\]](#page-14-0),

• Following requirements have been

[\[RS\\_AP\\_00128\]](#page-14-1), [\[RS\\_AP\\_00129\]](#page-15-0), [\[RS\\_AP\\_00130\]](#page-7-1), [\[RS\\_AP\\_00131\]](#page-8-0), [\[RS\\_AP\\_00132\]](#page-14-2), [\[RS\\_AP\\_00134\]](#page-14-3)

Document ID 714: AUTOSAR\_RS\_General

[RS\_AP\_00118]

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 714

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

1 of 18

Adaptive Platform

AUTOSAR AP Release 19-03

• Text entry for Supporting Material for

• Text entry for Supporting Material for [\[RS\\_AP\\_00114\]](#page-9-1) only refers now to

• Description of [\[RS\\_AP\\_00115\]](#page-10-0)

• Description of [\[RS\\_AP\\_00116\]](#page-10-1),

[RS\_AP\_00117], [RS\_AP\_00118], [\[RS\\_AP\\_00120\]](#page-12-0), [\[RS\\_AP\\_00121\]](#page-12-1), [\[RS\\_AP\\_00124\]](#page-13-0), [\[RS\\_AP\\_00125\]](#page-13-1) revised (in general "all ara libraries" changed to "all functional clusters").

Document ID 714: AUTOSAR\_RS\_General

[\[RS\\_AP\\_00111\]](#page-7-0)

ISO/IEC 14882

revised

• Minor fixes

• Initial release

— AUTOSAR CONFIDENTIAL —

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

2 of 18

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management AUTOSAR AP Release 19-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 18

writing from the publisher.

AUTOSAR AP Release 19-03

[1 Scope of this document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and Abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-2) 8

[5 Requirements Tracing](#page-16-0) 17

[6 References](#page-17-0) 18

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

[4.1 Functional overview](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Non-functional Requirements](#page-7-4) . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Design Requirements](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

4 of 18

AUTOSAR AP Release 19-03

<span id="page-4-0"></span>**1 Scope of this document**

5 of 18

The goal of this document is to define a common set of basic requirements that apply to all **SWS documents** of the Adaptive Platform. Adaptive applications and functional

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

cluster internals does not need to comply to these requirements.

AUTOSAR AP Release 19-03

<span id="page-5-0"></span>**2 Conventions to be used**

([\[1\]](#page-17-1)).

6 of 18

Traceability ([\[1\]](#page-17-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

AUTOSAR AP Release 19-03

<span id="page-6-0"></span>**3 Acronyms and Abbreviations**

included in the [\[2,](#page-17-2) AUTOSAR glossary].

7 of 18

There are no acronyms and abbreviations relevant within this document that are not

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

AUTOSAR AP Release 19-03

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

— AUTOSAR CONFIDENTIAL —

namespace ara or any of its sub-namespaces.

Any implementation of the Adaptive Platform shall allow successful compilation and linking of an Adaptive Application that uses ARA only as specified in the standard. No changes to the source code, and no conditional compilation constructs shall be necessary for this, if the application only uses constructs

The implementation may provide proprietary, non-ARA interfaces, as long as they are not contradicting with the AP standard. However, an implementation shall not add declarations or definitions that are not specified in an SWS to the

Programmer productivity is an important aspect of any software framework. By providing and using advanced types and APIs, productivity is improved, and the

Document ID 714: AUTOSAR\_RS\_General

Some of these advanced types and APIs might be originally designed by AUTOSAR, whereas others might be back-ported from more recent C++

*Description:* The AUTOSAR Adaptive platform shall support source code portability.

<span id="page-7-3"></span>**4.1 Functional overview**

*Type:* draft

*Dependencies:* –

*Supporting Material:*

c*[\(RS\\_Main\\_00150\)](#page-16-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-16-2)*

*Rationale:*

*Use Case:*

*Supporting Material:*

8 of 18

**programming environment.** d

environment

–

platform's attractiveness increases.

standards than defined by [\[RS\\_AP\\_00114\]](#page-9-1).

AUTOSAR AP Release 19-03

<span id="page-8-0"></span>**[RS\_AP\_00131] Use of verbal forms to express requirement levels.** d

indicate requirements.

issues.

issues.

TPS\_STDT\_00053

modifies the force of these words.

prohibition of the specification.

weighed before choosing a different course.

(except, of course, for the feature the option provides.)

— AUTOSAR CONFIDENTIAL —

The following verbal forms for the expression of obligation shall be used to

Note that the requirement level of the document in which they are used

this document are to be interpreted as follows, based on [\[3\]](#page-17-3).

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the definition is an absolute requirement of the specification due to legal

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition is an absolute prohibition of the specification due to legal

• SHALL: This phrase, or the adjective "REQUIRED", means that the

• SHALL NOT: This phrase means that the definition is an absolute

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with this label.

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item.

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an

implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option

Document ID 714: AUTOSAR\_RS\_General

definition is an absolute requirement of the specification.

*Type:* draft

*Description:*

*Rationale:*

*Supporting Material:*

9 of 18

*Dependencies:* – *Use Case:* –

c*[\(RS\\_STDT\\_00014\)](#page-16-3)*

AUTOSAR AP Release 19-03

<span id="page-9-0"></span>**[RS\_AP\_00113] API specification shall comply with selected coding guidelines.**

best practices for the safe and secure implementations.

*Description:* The interface of AUTOSAR Adaptive Platform shall be compatible with C++11.

performance-critical and real-time applications.

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

*Rationale:* Use of appropriate coding guidelines are essential and also critical in

safety/security related systems.

<span id="page-9-1"></span>**[RS\_AP\_00114] C++ interface shall be compatible with C++11.** d

support newer build systems).

ISO/IEC 14882

systems" [\[4\]](#page-17-4)

c*[\(RS\\_Main\\_00500,](#page-16-4) [RS\\_Main\\_00010\)](#page-16-5)*

*Dependencies:* RS\_Main\_00513

API specification shall comply with coding guideline "Guidelines for the use of the C++14 language in critical and safety-related systems" in order to adopt

"Guidelines for the use of the C++14 language in critical and safety-related

The interface of AUTOSAR Adaptive platform is designed to be compatible with C++11 due to high availability of C++11 compiler for embedded devices. Nevertheless projects are free to use newer C++ version like C++14. Adaptive Platform vendors may restrict their package to a newer C++ version (e.g. to

To manage the complexity of the application development, the Adaptive platform shall support object-oriented programming. C++ is the programming language which supports object-oriented programming and is best suited for

<span id="page-9-2"></span>**4.2.1 Design Requirements**

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Description:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

10 of 18

c*[\(RS\\_Main\\_00513\)](#page-16-6)*

d

AUTOSAR AP Release 19-03

The namespace of Adaptive Platform in global scope shall be "ara". Within "ara" namespace each Functional Cluster shall have exactly one own namespace with its shortname (defined in [\[5\]](#page-17-5)). No other namespaces below "ara" are allowed. All names shall use lower-case only. Underscores may be

All Functional Clusters shall provide a self-contained header file for each public class (except scoped enum and exceptions). The header file name shall be derived from the class name as recommended by Google C++ Style Guide.

<https://google.github.io/styleguide/cppguide.html>

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

All header file names shall have the extensions .h.

<span id="page-10-0"></span>**[RS\_AP\_00115] Namespaces.** d

used. *Rationale:* Harmonized look and feel.

–

c*[\(RS\\_Main\\_00500,](#page-16-4) [RS\\_Main\\_00150\)](#page-16-1)*

<span id="page-10-1"></span>**[RS\_AP\_00116] Header file name.** d

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-16-4) [RS\\_Main\\_00150\)](#page-16-1)*

Google C++ Style Guide:

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

11 of 18

AUTOSAR AP Release 19-03

For all Functional Clusters the name of their public types - classes, structs, type

• underscores shall not be used. Except for fixed width integer types,

**exception:** all requirements and expectations that the C++ language standard or the C++ standard library place on the naming of certain symbols shall be heeded for all types and functions. Examples: nested type definitions that help

aliases, enums, and type template parameters

postfix \_t shall not be used.

Further the following exception is given:

• shall be standardized in upper camel case.

• capitalized acronyms shall be used as single words.

with template metaprogramming such as value\_type, size\_type etc.

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

<span id="page-11-0"></span>**[RS\_AP\_00122] Type names.** d

*Type:* draft

*Description:*

*Supporting Material:*

12 of 18

*Rationale:* – *Dependencies:* –

*Use Case:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-16-4) [RS\\_Main\\_00150\)](#page-16-1)*

**CamelCase:** see [\[6\]](#page-17-6)

**Google C++ Style Guide:** see [\[8\]](#page-17-8)

**STL:** see [\[7\]](#page-17-7)

AUTOSAR AP Release 19-03

For all Functional Clusters, the name of their public methods and functions shall use upper camel case. Further underscores shall not be used. Capitalized

**exception 1:** any function that fundamentally replicates a function which has been defined by an external standard (including, but not limited to, the C++ standard) shall keep that external standard's naming rules for that function, and for all symbols associated with it, including any external

**exception 2:** all requirements and expectations that the C++ language

For the exceptions mentioned above the following rationals are given:

standard or the C++ standard library place on the naming of certain

**Rational for exception 2:** Certain special member functions and types cannot adopt the principal AUTOSAR naming rules, because their naming is defined by the C++ standard. Amongst these are: all operator functions, begin()/end() and all their variations, and virtual functions inherited from

For all Functional Clusters, the name of parameters in public methods shall use

lower camel case. Further underscores shall not be used. Capitalized

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

<span id="page-12-0"></span>**[RS\_AP\_00120] Method and Function names.** d

**CamelCase:** see [\[6\]](#page-17-6)

**Google C++ Style Guide:** see [\[8\]](#page-17-8)

acronyms shall be used as single words.

**STL:** see [\[7\]](#page-17-7)

c*[\(RS\\_Main\\_00500,](#page-16-4) [RS\\_Main\\_00150\)](#page-16-1)*

<span id="page-12-1"></span>**[RS\_AP\_00121] Parameter names.** d

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-16-4) [RS\\_Main\\_00150\)](#page-16-1)*

CamelCase: see [\[6\]](#page-17-6)

acronyms shall be used as single words. Further the following exceptions are given:

functions that are highly integrated with it.

symbols shall be heeded for all functions.

base classes of the C++ standard library.

*Type:* draft

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

13 of 18

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* – AUTOSAR AP Release 19-03

For all Functional Clusters, the name of their public variables (like Common Variable names, Class Data Members and Struct Data Members) shall use lower camel case. Further underscores shall not be used. Capitalized

For all Functional Clusters, the name of public enumerations shall use upper camel case. The individual enumerators and constants shall be written with a leading "k" followed by upper camel case. Further underscores shall not be

For return values and application errors, the condition(s) when they are returned shall be specified. Furthermore for each return value the list of valid

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

used. Capitalized acronyms shall be used as single words.

acronyms shall be used as single words.

<span id="page-13-0"></span>**[RS\_AP\_00124] Variable names.** d

*Rationale:* Harmonized look and feel.

<span id="page-13-1"></span>c*[\(RS\\_Main\\_00500,](#page-16-4) [RS\\_Main\\_00150\)](#page-16-1)*

*Rationale:* Harmonized look and feel.

<span id="page-13-2"></span>c*[\(RS\\_Main\\_00500,](#page-16-4) [RS\\_Main\\_00150\)](#page-16-1)*

*Rationale:* Harmonized look and feel.

–

CamelCase: see [\[6\]](#page-17-6)

**[RS\_AP\_00125] Enumerator and constant names.** d

CamelCase: see [\[6\]](#page-17-6)

**[RS\_AP\_00119] Return values / application errors.** d

output parameter(s) shall be specified.

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00150\)](#page-16-1)*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

14 of 18

AUTOSAR AP Release 19-03

Interfaces in AP shall be designed to use ara::result for checked exceptions or any other recoverable error. Unchecked exceptions should only be used for

Each library function having a wide contract (e.g. logging APIs), should be standardized as unconditionally noexcept. In general the noexcept keyword shall be handled with care (see also document "Conservative use of noexcept

*Rationale:* Few compilers in the market allows to use exceptions in safety related projects.

<span id="page-14-1"></span>**[RS\_AP\_00128] Use of exceptions in API.** d

*Use Case:* Saftey-related projects

*Use Case:* Saftey-related projects

–

non-recoverable errors.

**[RS\_AP\_00132] Usage of noexcept keyword.** d

N3279: see [\[9\]](#page-17-9)

N3279: see [\[9\]](#page-17-9)

<span id="page-14-0"></span>**[RS\_AP\_00127] Usage of ara::core types.** d

in the Library" N3279).

<span id="page-14-3"></span>**[RS\_AP\_00134] Library destructors shall be tagged with noexcept.** d

(nonthrowing) exception specification.

*Description:* No library destructor should throw. They shall use the implicitly supplied

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

*Type:* draft

*Dependencies:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

*Supporting Material:*

*Use Case:* Common sense

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

c*()*

15 of 18

<span id="page-14-2"></span>c*()*

AUTOSAR AP Release 19-03

*Description:* ARA interface shall use ara::core types instead of C++ standard types if

*Use Case:* The ara::core types shall define common types in AP. Furthermore, it allows

<span id="page-15-0"></span>**[RS\_AP\_00129] Public types defined by functional clusters shall be designed to**

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

Public types defined by functional clusters shall be designed to allow implementation without dynamic memory allocation after the init-phase (i.e.

after reaching Execution State Running of Execution Management).

Rule A18-5-7 of "Guidelines for the use of the C++14 language in critical and

platform vendors to e.g. make use of own allocators for safety related projects.

ara::core provides the equivalent types.

**allow implementation without dynamic memory allocation.** d

safety-related systems" [\[4\]](#page-17-4)

*Type:* draft

*Rationale:* – *Dependencies:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

–

*Use Case:* Safety related projects

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

16 of 18

c*()*

AUTOSAR AP Release 19-03

<span id="page-16-0"></span>**5 Requirements Tracing**

ments of these.

17 of 18

The following table references the requirements specified in [\[10\]](#page-17-10) and links to the fulfill-

**Requirement Description Satisfied by**

reallocation of AUTOSAR Application Software

standards and consolidate de-facto standards for

<span id="page-16-4"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions [\[RS\\_AP\\_00113\]](#page-9-0)

<span id="page-16-3"></span>**[RS\_STDT\_00014]** No description [\[RS\\_AP\\_00131\]](#page-8-0)

— AUTOSAR CONFIDENTIAL —

<span id="page-16-5"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

related systems

<span id="page-16-1"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-16-2"></span>**[RS\_Main\_00420]** AUTOSAR shall use established software

basic software functionality

<span id="page-16-6"></span>**[RS\_Main\_00513]** AUTOSAR shall support language bindings for

different programming languages

AUTOSAR AP Release 19-03

[\[RS\\_AP\\_00113\]](#page-9-0)

[\[RS\\_AP\\_00111\]](#page-7-0) [\[RS\\_AP\\_00115\]](#page-10-0) [\[RS\\_AP\\_00116\]](#page-10-1) [\[RS\\_AP\\_00119\]](#page-13-2) [\[RS\\_AP\\_00120\]](#page-12-0) [\[RS\\_AP\\_00121\]](#page-12-1) [\[RS\\_AP\\_00122\]](#page-11-0) [\[RS\\_AP\\_00124\]](#page-13-0) [\[RS\\_AP\\_00125\]](#page-13-1)

[\[RS\\_AP\\_00130\]](#page-7-1)

[\[RS\\_AP\\_00115\]](#page-10-0) [\[RS\\_AP\\_00116\]](#page-10-1) [\[RS\\_AP\\_00120\]](#page-12-0) [\[RS\\_AP\\_00121\]](#page-12-1) [\[RS\\_AP\\_00122\]](#page-11-0) [\[RS\\_AP\\_00124\]](#page-13-0) [\[RS\\_AP\\_00125\]](#page-13-1)

[\[RS\\_AP\\_00114\]](#page-9-1)

Document ID 714: AUTOSAR\_RS\_General

<span id="page-17-0"></span>**6 References**

<span id="page-17-2"></span>[2] Glossary

tems

<span id="page-17-6"></span>[6] Camel case

<span id="page-17-8"></span>[8] Cpp Styleguide

<span id="page-17-10"></span>[10] Main Requirements

18 of 18

AUTOSAR\_RS\_Main

<span id="page-17-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

http://www.ietf.org/rfc/rfc2119.txt

AUTOSAR\_RS\_CPP14Guidelines

AUTOSAR\_TR\_FunctionalClusterShortnames

<https://en.wikipedia.org/wiki/CamelCase>

<span id="page-17-9"></span>[9] Conservative use of noexcept in the Library

<span id="page-17-5"></span>[5] Functional Cluster Shortnames

<span id="page-17-7"></span>[7] Standard Template Library

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-17-3"></span>[3] Key words for use in RFCs to Indicate Requirement Levels

[https://en.wikipedia.org/wiki/Standard\\_Template\\_Library](https://en.wikipedia.org/wiki/Standard_Template_Library)

[https://google.github.io/styleguide/cppguide.html#Type\\_Names](https://google.github.io/styleguide/cppguide.html#Type_Names)

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2011/n3279.pdf>

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

<span id="page-17-4"></span>[4] Guidelines for the use of the C++14 language in critical and safety-related sys-

AUTOSAR AP Release 19-03