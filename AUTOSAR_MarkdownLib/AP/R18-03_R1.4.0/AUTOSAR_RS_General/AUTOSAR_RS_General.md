• Text entry for Supporting Material for

• Text entry for Supporting Material for RS\_AP\_00114 only refers now to

• Description of RS\_AP\_00115 revised

Document ID 714: AUTOSAR\_RS\_General

• Description of RS\_AP\_00116, RS\_AP\_00117, RS\_AP\_00118, RS\_AP\_00120, RS\_AP\_00121, RS\_AP\_00124, RS\_AP\_00125 revised (in general "all ara libraries" changed to "all functional clusters").

RS\_AP\_00111

ISO/IEC 14882

• Minor fixes

• Initial release

— AUTOSAR CONFIDENTIAL —

**Document Title** General Requirements specific to

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 714

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 12

Adaptive Platform

AUTOSAR AP Release 18-03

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

2 of 12

writing from the publisher.

AUTOSAR AP Release 18-03

[1 Scope of this document](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Requirements Tracing](#page-6-0) 7

[4 Requirements specification](#page-7-0) 8

[4.1 Architecture Requirements](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Non-functional Requirements](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . 8 [\[RS\\_AP\\_00111\] The AUTOSAR Adaptive platform shall support source](#page-7-3)

[4.3 Design Requirements](#page-7-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [\[RS\\_AP\\_00113\] API specification shall comply with selected coding](#page-7-5)

[5 References](#page-11-0) 12

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

[\[RS\\_AP\\_00114\] C++ binding shall be compatible with C++11.](#page-7-6) . . . . . . 8 [\[RS\\_AP\\_00115\] Standardized scope/namespace definition](#page-8-0) . . . . . . . 9 [\[RS\\_AP\\_00116\] Header file name](#page-8-1) . . . . . . . . . . . . . . . . . . . . . 9 [\[RS\\_AP\\_00117\] Class and structure names](#page-8-2) . . . . . . . . . . . . . . . . 9 [\[RS\\_AP\\_00122\] Type names](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . 10 [\[RS\\_AP\\_00120\] Method and Function names](#page-9-1) . . . . . . . . . . . . . . . 10 [\[RS\\_AP\\_00121\] Parameter names](#page-9-2) . . . . . . . . . . . . . . . . . . . . . 10 [\[RS\\_AP\\_00124\] Variable names](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . 10 [\[RS\\_AP\\_00125\] Enumerator and constant names](#page-10-0) . . . . . . . . . . . . 11 [\[RS\\_AP\\_00118\] Exceptions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [\[RS\\_AP\\_00119\] Return values / application errors](#page-10-2) . . . . . . . . . . . . 11

[code portability for AUTOSAR Adaptive applications.](#page-7-3) . . . . . 8

[guidelines.](#page-7-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[1.1 Document Conventions](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

3 of 12

AUTOSAR AP Release 18-03

<span id="page-3-0"></span>**1 Scope of this document**

4 of 12

to all SWS documents of the Adaptive Platform.

The goal of this document is to define a common set of basic requirements that apply

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

AUTOSAR AP Release 18-03

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

<span id="page-4-0"></span>**1.1 Document Conventions**

([\[1\]](#page-11-1)).

5 of 12

Traceability ([\[1\]](#page-11-1)).

AUTOSAR AP Release 18-03

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

included in the [\[2,](#page-11-2) AUTOSAR glossary].

6 of 12

There are no acronyms and abbreviations relevant within this document that are not

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

AUTOSAR AP Release 18-03

<span id="page-6-0"></span>**3 Requirements Tracing**

ments of these.

7 of 12

The following table references the requirements specified in [\[3\]](#page-11-3) and links to the fulfill-

**Requirement Description Satisfied by**

reallocation of AUTOSAR Application Software

<span id="page-6-2"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions [\[RS\\_AP\\_00113\]](#page-7-5)

— AUTOSAR CONFIDENTIAL —

<span id="page-6-3"></span>**[RS\_Main\_00030]** AUTOSAR shall support development processes for safety related systems

<span id="page-6-1"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-6-4"></span>**[RS\_Main\_00513]** AUTOSAR shall support language bindings for

different programming languages

AUTOSAR AP Release 18-03

[\[RS\\_AP\\_00113\]](#page-7-5)

[\[RS\\_AP\\_00111\]](#page-7-3) [\[RS\\_AP\\_00115\]](#page-8-0) [\[RS\\_AP\\_00116\]](#page-8-1) [\[RS\\_AP\\_00117\]](#page-8-2) [\[RS\\_AP\\_00118\]](#page-10-1) [\[RS\\_AP\\_00119\]](#page-10-2) [\[RS\\_AP\\_00120\]](#page-9-1) [\[RS\\_AP\\_00121\]](#page-9-2) [\[RS\\_AP\\_00122\]](#page-9-0) [\[RS\\_AP\\_00124\]](#page-9-3) [\[RS\\_AP\\_00125\]](#page-10-0)

[\[RS\\_AP\\_00115\]](#page-8-0) [\[RS\\_AP\\_00116\]](#page-8-1) [\[RS\\_AP\\_00117\]](#page-8-2) [\[RS\\_AP\\_00120\]](#page-9-1) [\[RS\\_AP\\_00121\]](#page-9-2) [\[RS\\_AP\\_00122\]](#page-9-0) [\[RS\\_AP\\_00124\]](#page-9-3) [\[RS\\_AP\\_00125\]](#page-10-0)

[\[RS\\_AP\\_00114\]](#page-7-6)

Document ID 714: AUTOSAR\_RS\_General

<span id="page-7-0"></span>**4 Requirements specification**

<span id="page-7-1"></span>**4.1 Architecture Requirements**

*Type:* draft

*Dependencies:* –

*Supporting Material:*

c*[\(RS\\_Main\\_00150\)](#page-6-1)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Description:*

*Supporting Material:*

8 of 12

d

<span id="page-7-2"></span>**4.2 Non-functional Requirements**

*Rationale:* Ensure reuse of existing IPs.

specified.

systems"

c*[\(RS\\_Main\\_00500,](#page-6-2) [RS\\_Main\\_00030\)](#page-6-3)*

<span id="page-7-4"></span>**4.3 Design Requirements**

**portability for AUTOSAR Adaptive applications.** d

<span id="page-7-3"></span>**[RS\_AP\_00111] The AUTOSAR Adaptive platform shall support source code**

*Use Case:* Integration of applications on a platform, one of them delivered as source code.

constructs from the designated minimum C++ language version.

<span id="page-7-5"></span>**[RS\_AP\_00113] API specification shall comply with selected coding guidelines.**

best practices for the safe and secure implementations.

*Rationale:* Enhance readability and maintainability of specification.

<span id="page-7-6"></span>**[RS\_AP\_00114] C++ binding shall be compatible with C++11.** d

*Description:* The AUTOSAR Adaptive platform shall be compatible with C++11.

— AUTOSAR CONFIDENTIAL —

Any implementation of the AUTOSAR Adaptive Platform shall allow successful compilation and linking of an Adaptive Application that uses ARA only as specified in the standard. No changes to the source code, and no conditional compilation constructs shall be necessary for this, if the application only uses

The implementation may provide proprietary, non-ARA interfaces, as long as they are not contradicting with the AP standard. However, an implementation shall not add declarations or definitions that are not specified in an SWS to namespace ara or to a namespace within namespace ara unless otherwise

API specification shall comply with coding guideline "Guidelines for the use of the C++14 language in critical and safety-related systems" in order to adopt

"Guidelines for the use of the C++14 language in critical and safety-related

Document ID 714: AUTOSAR\_RS\_General

*Description:* The AUTOSAR Adaptive platform shall support source code portability

AUTOSAR AP Release 18-03

The AUTOSAR Adaptive platform standard is designed to be compatible with C++11 due to high availability of C++11 compiler for embedded devices. Nevertheless projects are free to use newer C++ version like C++14. Adaptive platform vendors can restrict their package to a newer C++ version (e.g. to

To master the complexity of the application development, the AUTOSAR Adaptive platform shall support object-oriented programming. C++ is the programming language, which supports object-oriented programming and is

The namespace of adaptive platform in global scope shall be "ara". Within "ara" namespace each functional cluster shall have exactly one own namespace with its shortname (defined in [\[4\]](#page-11-4)). No other namespaces below "ara" are permitted.

All functional clusters shall provide a self-contained header file for each public class (except scoped enum and exceptions). The header file name shall be derived from the class name as recommended by Google C++ Style Guide.

For all functional clusters the name of their public classes and structures shall be standardized in PascalCase. Further underscores shall not be used.

Document ID 714: AUTOSAR\_RS\_General

best suited for memory-constrained and real-time applications.

All names shall be all lower-case. Underscores can be used.

All header file names shall have the extensions .h.

*Material:* Google C++ Style Guide [https://google.github.io/styleguide/cppguide.html]

Capitalized acronyms shall be used as single words.

— AUTOSAR CONFIDENTIAL —

support newer build systems).

<span id="page-8-0"></span>**[RS\_AP\_00115] Standardized scope/namespace definition** d

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

*Description:*

9 of 12

c*[\(RS\\_Main\\_00513\)](#page-6-4)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Dependencies:* RS\_Main\_00513

*Material:* ISO/IEC 14882

*Rationale:* Harmonized look and feel.

<span id="page-8-1"></span>c*[\(RS\\_Main\\_00500,](#page-6-2) [RS\\_Main\\_00150\)](#page-6-1)* **[RS\_AP\_00116] Header file name** d

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-6-2) [RS\\_Main\\_00150\)](#page-6-1)*

*Rationale:* Harmonized look and feel.

<span id="page-8-2"></span>**[RS\_AP\_00117] Class and structure names** d

AUTOSAR AP Release 18-03

For all functional clusters the name of their types shall be standardized in PascalCase. Further underscores shall not be used. Capitalized acronyms

For all functional clusters the name of their public methods and functions shall be standardized in PascalCase. Further underscores shall not be used.

For all functional clusters the name of parameters in methods shall be standardized in lower camel case. Further underscores shall not be used.

For all functional clusters the name of their variables (like Common Variable names, Class Data Members and Struct Data Members) shall be standardized in lower camel case. Further underscores shall not be used. Capitalized

Document ID 714: AUTOSAR\_RS\_General

Capitalized acronyms shall be used as single words.

Capitalized acronyms shall be used as single words.

acronyms shall be used as single words.

— AUTOSAR CONFIDENTIAL —

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

*Description:*

10 of 12

*Material:* https://en.wikipedia.org/wiki/PascalCase

*Material:* https://en.wikipedia.org/wiki/PascalCase

*Material:* https://en.wikipedia.org/wiki/PascalCase

*Material:* https://en.wikipedia.org/wiki/CamelCase

<span id="page-9-1"></span>**[RS\_AP\_00120] Method and Function names** d

shall be used as single words.

c*[\(RS\\_Main\\_00500,](#page-6-2) [RS\\_Main\\_00150\)](#page-6-1)*

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-6-2) [RS\\_Main\\_00150\)](#page-6-1)*

*Rationale:* Harmonized look and feel.

<span id="page-9-2"></span>c*[\(RS\\_Main\\_00500,](#page-6-2) [RS\\_Main\\_00150\)](#page-6-1)* **[RS\_AP\_00121] Parameter names** d

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-6-2) [RS\\_Main\\_00150\)](#page-6-1)*

<span id="page-9-3"></span>**[RS\_AP\_00124] Variable names** d

<span id="page-9-0"></span>**[RS\_AP\_00122] Type names** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

AUTOSAR AP Release 18-03

For all functional clusters the name of enumerations shall be standardized in PascalCase. The individual enumerators and constants shall be written with a leading "k" followed by PascalCase. Further underscores shall not be used.

For all functional clusters the 'checked exceptions' shall be standardized and documented: when they are thrown and what is the rationale. The type names for exceptions, that are fully specified in AUTOSAR SWS specifications (i.e. not

For return values and application errors the condition(s) when they are returned shall be specified. Furthermore for each return value the list of valid output

Document ID 714: AUTOSAR\_RS\_General

— AUTOSAR CONFIDENTIAL —

derived from the configuration), shall include the suffix "Exception". Adaptive Platform Vendors can add 'unchecked exceptions' on their own if

*Dependencies:* For adaptive services it is done via 'extended application error'.

Capitalized acronyms shall be used as single words.

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-6-2) [RS\\_Main\\_00150\)](#page-6-1)*

*Rationale:* Harmonized look and feel.

c*[\(RS\\_Main\\_00500,](#page-6-2) [RS\\_Main\\_00150\)](#page-6-1)*

necessary. *Rationale:* Harmonized look and feel.

*Rationale:* Harmonized look and feel.

<span id="page-10-2"></span>**[RS\_AP\_00119] Return values / application errors** d

parameter(s) shall be specified.

<span id="page-10-1"></span>**[RS\_AP\_00118] Exceptions** d

*Type:* draft

*Use Case:* –

c*[\(RS\\_Main\\_00150\)](#page-6-1)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00150\)](#page-6-1)*

*Material:* https://en.wikipedia.org/wiki/CamelCase

<span id="page-10-0"></span>**[RS\_AP\_00125] Enumerator and constant names** d

*Material:* https://en.wikipedia.org/wiki/PascalCase

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting Material:*

*Description:*

*Supporting*

11 of 12

AUTOSAR AP Release 18-03

<span id="page-11-0"></span>**5 References**

<span id="page-11-2"></span>[2] Glossary

12 of 12

<span id="page-11-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-11-4"></span>[4] Functional Cluster Shortnames

<span id="page-11-3"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TR\_FunctionalClusterShortnames

— AUTOSAR CONFIDENTIAL —

Document ID 714: AUTOSAR\_RS\_General

AUTOSAR AP Release 18-03