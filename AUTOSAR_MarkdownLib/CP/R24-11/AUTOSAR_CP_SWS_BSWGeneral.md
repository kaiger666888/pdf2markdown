• Removal of Transient Faults

Modules"

editorial changes

Profiling Support of

editorial changes

published

5

1 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

• Added Appendix "List of Basic Software

• Update permissions for GetApplicationID

• Add chapter "Debugging, Tracing, and

• Minor corrections / clarifications /

BasicSoftwareComponents"

• Removed compiler abstraction

• Add Security events chapter

• Minor corrections / clarifications /

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Changed Document Status from Final to

**Document Title** General Specification of Basic

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 578

Software Modules

• Introduce C99 standard in AUTOSAR

• Changed Document Status from Final to

• Changed Document Status from Final to

• Changed Document Status from Final to

• Incorporation of Intrusion Detection

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Include guard for header files

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Changed to MISRA C 2012 Standard

• Debugging support marked as obsolete

• Debugging support was removed

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

System Manager concept

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

published

published

published

• Meta Data handling

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

2 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

• Update in error handling classification

• Updated due to SupportForPBLAndPB-

• Update in initialization function

• Minor corrections / clarifications / editorial changes; For details please

• Update of include file structure and required header files requirement

• Update of inter-module version check: removed REVISION/PATCH\_VERSION

• Formating and spelling corrections

• Modified the Published Information

• Added the NULL pointer checking

• Removed the "Fixed cyclic", "Variable cyclic" and "On pre condition" from the Scheduled Functions description

• Moved declarations of MainFunctions and BswModuleClientServerEntrys from

refer to the BWCStatement

from the required check

the module header files to

RTE/BswScheduler

mechanism description

• Editorial changes

• Initial release

3 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

definitions

requirements

concept

specification

SECUConfiguration

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and abbreviations](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-30-0) 31

[7 Functional specification](#page-36-0) 37

5 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

[7.1 General implementation specification](#page-36-1) . . . . . . . . . . . . . . . . . . . 37 [7.1.1 Conformance to MISRA C and C standard](#page-36-2) . . . . . . . . . . 37 [7.1.2 Conformance to AUTOSAR Basic Software Requirements](#page-36-3) . 37 [7.1.3 Conformance to AUTOSAR Methodology](#page-37-0) . . . . . . . . . . . 38 [7.1.4 Platform independency](#page-37-1) . . . . . . . . . . . . . . . . . . . . . 38 [7.1.5 Configurability](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.1.6 Various naming conventions](#page-39-0) . . . . . . . . . . . . . . . . . . 40 [7.1.7 Configuration parameters](#page-40-0) . . . . . . . . . . . . . . . . . . . . 41 [7.1.8 Shared code](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.1.9 Global data](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.1.10 Usage of macros and inline functions](#page-42-0) . . . . . . . . . . . . . 43 [7.1.11 Calling Scheduled functions \(Main processing functions\)](#page-42-1) . . 43

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.1 File structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Module implementation prefix](#page-14-2) . . . . . . . . . . . . . . . . . . 15 [5.1.2 Module implementation files](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [5.1.3 Imported and exported information](#page-17-0) . . . . . . . . . . . . . . . 18 [5.1.4 BSW Module Description](#page-17-1) . . . . . . . . . . . . . . . . . . . . 18 [5.1.5 Module documentation](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19 [5.1.6 Code file structure](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.1.6.1 Implementation source](#page-20-1) . . . . . . . . . . . . . . . . . 21 [5.1.6.2 Link time configuration source](#page-22-0) . . . . . . . . . . . . . 23 [5.1.6.3 Post-build time configuration source](#page-23-0) . . . . . . . . . 24 [5.1.6.4 Interrupt frame implementation source](#page-24-0) . . . . . . . . 25 [5.1.7 Header file structure](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [5.1.7.1 Implementation header](#page-25-1) . . . . . . . . . . . . . . . . . 26 [5.1.7.2 Application Header File](#page-28-0) . . . . . . . . . . . . . . . . 29 [5.1.8 Version check](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[1.1 Traceability](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.2 Document conventions](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[7.1.12 Exclusive areas](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.1.13 Callouts](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.1.14 AUTOSAR Interfaces](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . 45 [7.1.15 Interrupt service routines](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46 [7.1.16 Restricted OS functionality access](#page-46-0) . . . . . . . . . . . . . . . 47 [7.1.17 Access to hardware registers](#page-49-0) . . . . . . . . . . . . . . . . . . 50 [7.1.18 Data types](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.1.18.1 AUTOSAR Standard Types](#page-50-1) . . . . . . . . . . . . . . 51 [7.1.18.2 Platform Specific Types](#page-50-2) . . . . . . . . . . . . . . . . 51 [7.1.19 Distributed execution on multi-partitioned systems](#page-52-0) . . . . . . 53 [7.2 Error Handling](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.2.1 Classification](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.2.2 Development errors](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [7.2.2.1 Synopsis](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.2.2.2 Documentation](#page-54-2) . . . . . . . . . . . . . . . . . . . . . 55 [7.2.2.3 Configuration](#page-54-3) . . . . . . . . . . . . . . . . . . . . . . 55 [7.2.2.4 Reporting](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.2.3 Runtime errors](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.2.3.1 Synopsis](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.2.3.2 Documentation](#page-57-0) . . . . . . . . . . . . . . . . . . . . . 58 [7.2.3.3 Configuration](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . 58 [7.2.3.4 Reporting](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.2.4 Extended production errors and production errors](#page-58-0) . . . . . . 59 [7.2.4.1 Synopsis Production errors](#page-58-1) . . . . . . . . . . . . . . 59 [7.2.4.2 Synopsis Extended production errors](#page-58-2) . . . . . . . . . 59 [7.2.4.3 Documentation](#page-59-0) . . . . . . . . . . . . . . . . . . . . . 60 [7.2.4.4 Configuration](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . 60 [7.2.4.5 Reporting](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.2.4.6 Example use case: Error is detected and notified](#page-62-0) . . 63 [7.2.5 Specific topics](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.2.5.1 Implementation specific errors](#page-62-2) . . . . . . . . . . . . . 63 [7.2.5.2 Handling of Symbolic Name Values](#page-62-3) . . . . . . . . . . 63

[7.3 Security events](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.3.1 Synopsis](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.3.2 Documentation](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.3.3 Configuration](#page-64-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.3.4 Reporting](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [7.4 Meta Data Handling](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [7.5 Debugging, Tracing, and Profiling Support of BasicSoftwareComponents](#page-67-0) 68

[8 API specification](#page-68-0) 69

6 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

[8.1 Imported types](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.2 Type definitions](#page-68-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.3 Function definitions](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.3.1 General specification on API functions](#page-70-1) . . . . . . . . . . . . . 71 [8.3.2 Initialization function](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . 73

[8.3.3 De-Initialization function](#page-73-0) . . . . . . . . . . . . . . . . . . . . . 74 [8.3.4 Get Version Information](#page-74-0) . . . . . . . . . . . . . . . . . . . . . 75 [8.4 Callback notifications](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.5 Scheduled functions](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.6 Expected Interfaces](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.6.1 Mandatory Interfaces](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . 80 [8.6.2 Optional Interfaces](#page-79-2) . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.6.3 Configurable interfaces](#page-79-3) . . . . . . . . . . . . . . . . . . . . . 80 [8.7 Service Interfaces](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81

[9 Sequence diagrams](#page-81-0) 82

[10 Configuration specification](#page-82-0) 83

[A List of Basic Software Modules](#page-94-0) 95

[B Change History](#page-98-0) 99

[R22-11](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [B.1.1 Added Specification Items in R22-11](#page-98-2) . . . . . . . . . . . . . . 99 [B.1.2 Changed Specification Items in R22-11](#page-98-3) . . . . . . . . . . . . 99 [B.1.3 Deleted Specification Items in R22-11](#page-98-4) . . . . . . . . . . . . . 99

[R23-11](#page-98-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [B.2.1 Added Specification Items in R23-11](#page-98-6) . . . . . . . . . . . . . . 99 [B.2.2 Changed Specification Items in R23-11](#page-98-7) . . . . . . . . . . . . 99 [B.2.3 Deleted Specification Items in R23-11](#page-98-8) . . . . . . . . . . . . . 99

[B.1 Change History of this document according to AUTOSAR Release](#page-98-1)

[B.2 Change History of this document according to AUTOSAR Release](#page-98-5)

7 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

[A.1 Libraries](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [A.2 Modules](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [A.3 SpecialFiles](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98

[10.1 Introduction to configuration specification](#page-82-1) . . . . . . . . . . . . . . . . . 83 [10.1.1 Configuration and configuration parameters](#page-82-2) . . . . . . . . . . 83 [10.1.2 Variants](#page-82-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [10.1.3 Containers](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [10.1.4 Configuration parameter tables](#page-83-1) . . . . . . . . . . . . . . . . . 84 [10.1.4.1 General section:](#page-84-0) . . . . . . . . . . . . . . . . . . . . 85 [10.1.4.2 Configuration parameter section:](#page-84-1) . . . . . . . . . . . 85 [10.1.4.3 Section of included/referenced containers:](#page-85-0) . . . . . . 86 [10.1.5 Configuration class labels](#page-85-1) . . . . . . . . . . . . . . . . . . . . 86 [10.2 General configuration specification](#page-86-0) . . . . . . . . . . . . . . . . . . . . 87 [10.2.1 Configuration files](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.2.2 Implementation names for configuration parameters](#page-86-2) . . . . . 87 [10.2.3 Pre-compile time configuration](#page-87-0) . . . . . . . . . . . . . . . . . 88 [10.2.4 Link time configuration](#page-87-1) . . . . . . . . . . . . . . . . . . . . . 88 [10.2.5 Post-build time configuration](#page-88-0) . . . . . . . . . . . . . . . . . . 89 [10.2.6 Configuration variants](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . 90 [10.3 Published Information](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 91

[B.3 Change History of this document according to AUTOSAR Release](#page-99-0)

8 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

[R24-11](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [B.3.1 Added Specification Items in R24-11](#page-99-1) . . . . . . . . . . . . . . 100 [B.3.2 Changed Specification Items in R24-11](#page-99-2) . . . . . . . . . . . . 100 [B.3.3 Deleted Specification Items in R24-11](#page-99-3) . . . . . . . . . . . . . 100

<span id="page-8-0"></span>**1 Introduction and functional overview**

specification, which is valid for various BSW modules.

<span id="page-8-1"></span>**1.1 Traceability**

ity" for further information.

monospace font, e.g. const.

stance: SRS\_BSW\_00009.

braces.

<span id="page-8-2"></span>**1.2 Document conventions**

italic font, e.g. *Module implementation prefix*.

[\[1\]](#page-11-2).

tion.

This document is the general basic software specification on AUTOSAR Basic Software modules. It complements the specification of BSW modules with as a common

The *Specification items* from this document describe the work products from the *BSW Module* implementation or their parts with regard to the *Basic Software Requirements*, which are described in AUTOSAR General Requirements on Basic Software Modules

For every *BSW Module*, the traceability between *Specification items* and *Basic Software Requirements* is in scope of this document and the according *BSW Module* Soft-

The *BSW Module* implementation must guarantee traceability to the corresponding *Specification items* of this document and of the corresponding *BSW Module* specifica-

Some *Specification items* are not applicable to every *BSW Module*. In such a case, its description explicitly mentions the condition for its applicability. If no condition is

Please refer to AUTOSAR Standardization Template [\[2\]](#page-11-3), chapter "Support for traceabil-

Code examples, symbols and other technical terms in general are typeset in

Terms and expressions defined in AUTOSAR Glossary [\[3\]](#page-11-4), within this specification (see chapter [2](#page-10-0) - *Acronyms and abbreviations*) or in related documentation are typeset in

The *Basic Software Requirements* are described in document SRS BSW General [\[1\]](#page-11-2). These are referenced using SRS\_BSW\_<n> where <n> is its requirement id. For in-

Every *Specification item* starts with **[SWS\_BSW\_<nr>]**, where <nr> is its unique identifier number of the Specification item. This number is followed by the *Specification item* title. The scope of the *Specification item* description is marked with half brackets and is followed by the list of related requirements from SRS BSW General, between

9 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

ware Specification. See also chapter [6](#page-30-0) - *Requirements traceability*.

mentioned, the *Specification item* is applicable for all *BSW Modules*.

Example:

**[SWS\_BSW\_<nr>]** Specification item title

dSpecification item description.c(SRS\_BSW\_<nr1>, SRS\_BSW\_<nr2>)

tions from the according document, for instance [SWS\_CANIF\_00001].

References to *Specification items* from other AUTOSAR documents use the conven-

10 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

[Software Modules"](#page-94-0), column "AUTOSAR SW layer".

case notation. Definition of CamelCase according to

*abbreviation* <MA> is the *Module abbreviation* <Ma>

*module implementation prefix* <MIP> is the *Module implementation prefix* <Mip> ([\[SWS\\_BSW\\_00102\]](#page-14-4))

AUTOSAR Layered Software Architecture [\[4\]](#page-11-5)

"Camel case (...) *is the practice of writing phrases without spaces or punctuation, indicating the separation of words with a single capitalized letter, and the first word starting with*

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

Abbreviation / Acronym: Description:

BSW driver For a list of BSW drivers see [Appendix](#page-94-0) [A](#page-94-0) ["List of Basic](#page-94-0)

<Ie> Implementation specific file name extension, see

<Ma> *Module abbreviation*, see [\[SWS\\_BSW\\_00101\]](#page-14-3).

<MA> *Capitalized module abbreviation*. The *Capitalized module*

MCAL The MCAL, Microcontroller Abstraction Layer, is defined in

<Mip> *Module implementation prefix*, see [\[SWS\\_BSW\\_00102\]](#page-14-4). <MIP> *Capitalized module implementation prefix*. The *Capitalized*

Module implementation prefix *Module implementation prefix*, see [\[SWS\\_BSW\\_00102\]](#page-14-4).

11 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

Module abbreviation *Module abbreviation*, see [\[SWS\\_BSW\\_00101\]](#page-14-3).

WCET Worst case execution time. BSWMD Basic Software Module Description SWCD Software Component Description

Camel case This document does not aim to specify rules for the camel

Wikipedia:

*either case. (...).*" Example: GetVersionInfo

[\[SWS\\_BSW\\_00103\]](#page-16-0).

completely written in upper case.

completely written in upper case.

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-7"></span>[6] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<span id="page-11-8"></span>[7] Specification of Memory Mapping

<span id="page-11-11"></span>[10] Specification of ECU Configuration

<span id="page-11-12"></span>[11] Software Component Template

<span id="page-11-13"></span>[12] Specification of Operating System AUTOSAR\_CP\_SWS\_OS

<span id="page-11-15"></span>[14] Specification of Default Error Tracer

<span id="page-11-9"></span>[8] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

MISRA\_C\_2012.pdf

<span id="page-11-5"></span>[4] Layered Software Architecture

<span id="page-11-3"></span>[2] Standardization Template

<span id="page-11-4"></span>[3] Glossary

10-1

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-2"></span>[1] General Requirements on Basic Software Modules

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_CP\_TPS\_BSWModuleDescriptionTemplate

<span id="page-11-10"></span>[9] Guidelines for the use of the C language in critical systems, ISBN 978-1-906400-

12 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-11-6"></span>[5] Basic Software Module Description Template

AUTOSAR\_CP\_SWS\_MemoryMapping

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

<span id="page-11-14"></span>[13] Specification of Platform Types for Classic Platform

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-11-16"></span>[15] Specification of Diagnostic Event Manager

<span id="page-11-17"></span>[16] Requirements on Intrusion Detection System

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-12-0"></span>[17] Requirements on Debugging, Tracing and Profiling support of AUTOSAR Compo-

13 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

nents

AUTOSAR\_CP\_RS\_DebugTraceProfile

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-2"></span>**4.2 Applicability to car domains**

*Modules*, whenever the conditions specified are not fulfilled.

This specification is common to all AUTOSAR *BSW Modules* (see [Appendix](#page-94-0) [A](#page-94-0) ["List](#page-94-0) [of Basic Software Modules"](#page-94-0)) and contains only general *Specification items* on *BSW Modules*. Some of these specification items may not be relevant to particular *BSW*

This document can be used for all domain applications when AUTOSAR Basic Soft-

14 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-13-1"></span>**4.1 Limitations**

ware modules are used.

<span id="page-14-0"></span>**5 Dependencies to other modules**

specification.

CAN Interface).

<span id="page-14-1"></span>**5.1 File structure**

[\[SWS\\_BSW\\_00103\]](#page-16-0).

ten in upper case.

<Ma>[\_<vi>\_<ai>]

<span id="page-14-2"></span>**5.1.1 Module implementation prefix**

when necessary, additional vendor specific information.

[Modules"](#page-94-0) within the column "Module Abbreviation".

<span id="page-14-3"></span>**[SWS\_BSW\_00101] Module abbreviation** *Upstream requirements:* [SRS\\_BSW\\_00300](#page-31-0)

Appendix "List of Basic Software Modules".c

This specification is common to all AUTOSAR *BSW Modules* (see [Appendix](#page-94-0) [A](#page-94-0) ["List of](#page-94-0) [Basic Software Modules"](#page-94-0)) and contains only general *Specification items*, which complement every single *BSW Module* specification. It shall not be used as a standalone

Example: The CAN Interface module is specified by this specification (*General Specification for BSW Modules*) and by the document *Specification on CAN Interface* (SWS

This specification does not completely define the *BSW Module* file structure. Nevertheless, names of implementation files not specified here must anyway follow

The *BSW Module implementation prefix* is used to form various identifiers used in work products of the *BSW Module* implementation, e.g. API names, parameter names, symbols and file names. This prefix is mainly formed by the *Module abbreviation* and,

The list of *Module abbreviations* is available in [Appendix](#page-94-0) [A](#page-94-0) ["List of Basic Software](#page-94-0)

dThe *Module abbreviation* <Ma> of a *BSW Module* shall be the same as defined in

The *Capitalized module abbreviation* <MA> is the *Module abbreviation* completely writ-

Examples of BSW *Module abbreviations*: EcuM, CanIf, OS, Com. The corresponding

d*The Module implementation prefix* <Mip> shall be formed in the following way:

15 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Capitalized module abbreviations* are ECUM, CANIF, OS, COM.

<span id="page-14-4"></span>**[SWS\_BSW\_00102] Module implementation prefix** *Upstream requirements:* [SRS\\_BSW\\_00300,](#page-31-0) [SRS\\_BSW\\_00347](#page-32-0)

Where <Ma> is the *Module abbreviation* of the *BSW Module* ([\[SWS\\_BSW\\_00101\]](#page-14-3)), <vi> is its vendorId and <ai> is its vendorApiInfix. The sub part in square brackets [\_<vi>\_<ai>] is omitted if no vendorApiInfix is defined for the *BSW Module*. For Complex Drivers and transformers, the <Mip> is directly derived from the

The elements vendorId and vendorApiInfix are defined in *BSW Module Description Template* [\[5\]](#page-11-6). Their usage may be obligatory in some situations, like in case of multiple instantiation of BSW Driver modules. These constraints are not in scope of

The element apiServicePrefix is defined in *BSW Module Description Template*

The *Capitalized module implementation prefix* <MIP> is the *Module implementation*

In some situations, the *Module implementation prefix* is written in the same way as the *Module abbreviation*. Nevertheless, their meanings are different: The usage of *Module implementation prefix* is requested whenever a differentiation within the same module type could be necessary, e.g. to differentiate symbols from different module instances.

• FrIf: Prefix for FlexRay Interface module implementation, where no vendorId

• Eep\_21\_LDExt: Prefix for EEPROM driver implementation, where vendorApi-

This specification defines the following file types. Some of these types are mandatory

5

16 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

for all *BSW Modules*, other depend on the according *BSW Module* specification:

**File type, for all** *BSW Modules* **Classification Example: Com** *Module documentation* mandatory Not defined.

*Implementation source* mandatory Com.c *Implementation header* mandatory Com.h *Pre-compile time configuration source* conditional Com\_Cfg.c

*BSW Module description* mandatory Not defined. See [\[5\]](#page-11-6).

Infix and vendorId are identified by "LDExt" and "21" respectively.

apiServicePrefix.c

SWS BSW General.

*prefix* completely written in upper case.

Examples of *Module implementation prefixes*:

and vendorApiInfix are defined.

• FrIf: FlexRay Interface module abbreviation

• Eep: EEPROM driver module abbreviation

Examples of *Module abbreviations*:

<span id="page-15-0"></span>**5.1.2 Module implementation files**

[\[5\]](#page-11-6).

4

**Table 5.1: Module Implementation Files**

Note that according to AUTOSAR Methodology [\[6\]](#page-11-7) it is possible to deliver a *BSW Module* with its object files and only part of the source code. See also [\[SWS\\_BSW\\_00117\]](#page-37-2).

dThe name of all *BSW Module* implementation files shall be formed in the following

The sup-part in square brackets [\_<Ie>] is an optional implementation specific file name extension. The first wildcard \* is empty or replaced according to the different types of files specified for the module, e.g. \_Cfg, \_Lcfg, \_PBcfg, \_Irq. The second

*Implementation sources* for Can Interface module with vendor specific file name exten-

dFile names shall be considered case sensitive regardless of the file system in which

dIt shall not be allowed to name any two files so that they only differ by the case of their

17 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Link time configuration source* conditional Com\_Lcfg.c *Post-build time configuration source* conditional Com\_PBcfg.c *Interrupt frame implementation source* conditional Gpt\_Irq.c

<span id="page-16-0"></span>**[SWS\_BSW\_00103] General file naming convention**

wildcard \* is replaced by the file name extension.c

sions added: CanIf\_MainFncs.c, CanIf\_Api.c.

<span id="page-16-1"></span>**[SWS\_BSW\_00170] File names are case sensitive**

<span id="page-16-2"></span>**[SWS\_BSW\_00171] File names are non-ambiguous**

*Upstream requirements:* [SRS\\_BSW\\_00464](#page-34-0)

*Upstream requirements:* [SRS\\_BSW\\_00465](#page-34-1)

*Upstream requirements:* [SRS\\_BSW\\_00300](#page-31-0)

way:

Example:

they are used.c

letters.c

<Mip>[\_<Ie>]\*.\*

<span id="page-17-0"></span>**5.1.3 Imported and exported information**

is required to fulfill its functional requirements.c

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-31-1)

ules.

**Note:**

<span id="page-17-2"></span>**[SWS\_BSW\_00104] Restrict imported information**

<span id="page-17-3"></span>**[SWS\_BSW\_00105] Restrict exported information**

header files that is explicitly needed by other modules.c

*Upstream requirements:* [SRS\\_BSW\\_00302](#page-31-2)

file used by the *NVRAM Manager*.

<span id="page-17-1"></span>**5.1.4 BSW Module Description**

dThe *BSW Module* shall import only the necessary information (i.e. header files) that

Note that the availability of other modules in the basic software depends on the used configuration. This has to be considered before including header files of these mod-

Example: The BSW module implementation is generated by an AUTOSAR toolchain. The module generator has to check before including header files of other modules if the respective module is available in the system according to the used configuration.

dThe *BSW Module* shall export only that kind of information in their corresponding

This is necessary to avoid modules importing or exporting functionality that could be

Example: The *NVRAM Manager* does not need to know all processor registers just because some implementation has included the processor register file in another header

After the module configuration, some imported or exported information may also be-

*Upstream requirements:* [SRS\\_BSW\\_00423,](#page-33-0) [SRS\\_BSW\\_00426,](#page-34-2) [SRS\\_BSW\\_00427,](#page-34-3) [SRS\\_BSW\\_-](#page-32-1)

dThe *BSW Module description* (.arxml) shall be provided for the module according to

18 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

come unnecessary, as part of the implementation may be disabled.

the AUTOSAR Specification of BSW Module Description Template [\[5\]](#page-11-6).c

<span id="page-17-4"></span>**[SWS\_BSW\_00001] Provide BSW Module description**

[00334](#page-32-1)

misused. Also compile time might possibly be shortened through this restriction.

This specification does not define any file of the package structure for the *BSW Module Description*, as this delivery is specified in *AUTOSAR Specification of BSW Module*

dThe *BSW Module documentation* shall be provided with the *BSW Module* implemen-

• Cover sheet with title, version number, date, company, document status, docu-

• Change history with version number, date, company, change description, docu-

• Configuration description with parameter, description, unit, valid range, default

• Memory footprint (RAM, ROM, stack size) together with the module configuration, platform information, compiler and compiler options, which were used for the

19 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Description Template* [\[5\]](#page-11-6).

ment name;

ment status;

• Examples for:

calculation.

c

• Functional overview;

tation.

<span id="page-18-0"></span>**5.1.5 Module documentation**

The following content shall be part of it:

• Table of contents (navigable);

• Source file list and description;

• Deviations to specification

• Deviations to requirements;

• Used resources (interrupts, µC peripherals etc.);

value, relation to other parameters.

**–** The correct usage of the API;

The following content may be part of it:

**–** The configuration of the module.

• Integration description (OS, interface to other modules etc.);

<span id="page-18-1"></span>**[SWS\_BSW\_00002] Provide BSW Module documentation** *Upstream requirements:* [SRS\\_BSW\\_00009,](#page-30-1) [SRS\\_BSW\\_00010](#page-31-3)

*If possible the Memory footprint documentation may include a dependency formula between configuration elements and used memory (e.g. each configured DTC addi-*

<span id="page-19-1"></span>**[SWS\_BSW\_00003] Provide information on supported microcontroller and used**

dIf the *BSW Module* implementation depends on microcontroller, then the *BSW Module*

• Tool chain options which were used for development / qualification of module

The scheduling strategy that is built inside the *BSW Modules* shall be compatible with the strategy used in the system. To achieve this, the scheduling strategy of module

dThe *BSW Module documentation* shall provide information about the execution order of his *Scheduled functions*, i.e. for every one of these functions, if it has to be executed in a specific order or sequence with respect to other *BSW Scheduled* function (or

The *BSW Module* own specification provides further details on the intended sequence order of its *Scheduled functions*. This information shall be considered in documentation

dThe *BSW Module* implementation shall provide configuration rules and constraints in the *Module documentation* to enable plausibility checks of configuration during ECU

20 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-19-2"></span>**[SWS\_BSW\_00054] Document calling sequence of** *Scheduled functions*

<span id="page-19-0"></span>**[SWS\_BSW\_00061] Document configuration rules and constraints**

*tionally requires x bytes ROM and y bytes RAM).*

*documentation* shall also contain the following information:

• Microcontroller stepping (mask revision), if relevant

implementation shall be accordingly documented:

*Upstream requirements:* [SRS\\_BSW\\_00428](#page-34-4)

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-31-4)

configuration time where possible.c

*Upstream requirements:* [SRS\\_BSW\\_00341](#page-32-2)

• Microcontroller vendor

• Microcontroller family

• Microcontroller derivative

• Tool chain name and version

**tool chain**

c

functions).c

either.

The code file structure for the *BSW Module implementation* is provided in this chapter.

The Implementation source provides the implementation for functionality of the *BSW*

dThe code file structure shall contain one or more files for the implementation of the provided *BSW Module* functionality: the *Implementation source* files. The file names

**[SWS\_BSW\_00060] Declarations within** *Implementation source* **files are restricted** dThe *Implementation source* files of the *BSW Module* shall declare all constants, global data types and functions that are only used by the module internally.

To allow the compiler to check for consistency between declaration and definition of global variables and functions, the *Implementation source* shall include its own header

dThe module *Implementation source* files of the *BSW Module* shall include its own

The *Memory mapping header* is necessary to enable the *BSW Module* to access the

21 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

module specific functionality provided by the *BSW Memory Mapping* [\[7\]](#page-11-8).

Source code is not delivered; various post-build configuration sets are delivered.

Note that the file structure delivered to user may be different.

<span id="page-20-2"></span>**[SWS\_BSW\_00004] Provide** *Implementation source* **files**

Pre-link time configuration parameters are an exception of this rule.c

<span id="page-20-3"></span>**[SWS\_BSW\_00005] Include** *Implementation header*

*Upstream requirements:* [SRS\\_BSW\\_00346](#page-32-3)

*Implementation header*.c

<span id="page-20-0"></span>**5.1.6 Code file structure**

<span id="page-20-1"></span>**5.1.6.1 Implementation source**

*Upstream requirements:* [SRS\\_BSW\\_00346](#page-32-3)

shall be formed in the following way:

<Mip>[\_<Ie>].cc

Example:

*Module*.

file.

<span id="page-21-2"></span>**[SWS\_BSW\_00006] Include** *Memory mapping header*

<span id="page-21-1"></span>**[SWS\_BSW\_00007] Include** *Module interlink header*

*header of Diagnostic Event Manager (Dem)* is necessary:

For further information, see chapter [7.2](#page-53-0) - *Error Handling*.

*Upstream requirements:* [SRS\\_BSW\\_00409](#page-33-2)

*Diagnostic Event Manager* (Dem.h).c

See also [\[SWS\\_BSW\\_00104\]](#page-17-2).

<span id="page-21-0"></span>**[SWS\_BSW\_00008] Include** *Implementation header* **of** *Dem*

dThe *Implementation source* files of the *BSW Module* shall include the *BSW Memory*

The *Module interlink header* is necessary in order to access the module specific func-

dIf the *BSW Module* uses BSW Scheduler API or if it implements BswSchedulableEntitys, then the corresponding *Implementation source* files shall include the *Module interlink header* file in order to access the module specific functionality pro-

The *Module Interlink Header* (SchM\_<Mip>.h) defines the Basic Software Scheduler API and any associated data structures that are required by the Basic Software Scheduler implementation [\[8\]](#page-11-9). BswSchedulableEntity0s are defined in BSW Module

The CAN Driver *Module implementation* file Can\_21\_EXT.c includes the header file

To retrieve *Production error* EventID symbols and their values the *Implementation*

dIf the *BSW Module* reports errors to *Dem*, then the corresponding *Implementation source* files of the *BSW Module* shall include the *Implementation header* of *Dem -*

To access callbacks from other modules, the according *module headers* must be included either. It must be taken in consideration that some headers are not necessary if the usage of the according callbacks is not part of implementation after configuration.

22 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

The Fee *Module implementation* file Fee.c includes the header file SchM\_Fee.h.

*Upstream requirements:* [SRS\\_BSW\\_00437](#page-34-5)

*mapping header* (<Mip>\_MemMap.h).c

tionality provided by the BSW Scheduler.

*Upstream requirements:* [SRS\\_BSW\\_00415](#page-33-1)

vided by the BSW Scheduler.c

Description Template [\[5\]](#page-11-6).

SchM\_Can\_21\_EXT.h.

Examples:

<span id="page-22-4"></span>**[SWS\_BSW\_00010] Include** *module headers*

dIf the *BSW Module* implementation calls *Callback functions* from other modules, then the *Implementation source* files of the *BSW Module* shall include the *module headers* from all modules defining the called *Callback functions*. *In case the callback functions are located on application layer, then the BSW module shall include the RTE exported*

The implementation of *Interrupt service routines called* from *Interrupt frames* is done

dIf the *BSW Module* implements *Interrupt Service Routines*, then these routines shall

dIf the *BSW Module* implements *Interrupt Service Routines*, then these routines should be implemented in a file or in files separated from the remaining implementation.c

The *Link time configuration source* contains definitions of link time configuration pa-

dIf the *BSW Module* implementation contains link time configuration parameters defined as const, the code file structure shall contain one or more files for their definition: the *Link time configuration source* files. The file names shall be formed in the following

23 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*The inclusion of application header file is specified in* [\[SWS\\_BSW\\_00023\]](#page-25-2).

in the *Implementation source*. See also [\[SWS\\_BSW\\_00021\]](#page-24-1).

be implemented in one or more of its Implementation source files.c

<span id="page-22-3"></span>**[SWS\_BSW\_00013] Provide** *Link time configuration source* **files**

<span id="page-22-2"></span>**[SWS\_BSW\_00181] Implement ISRs in a separate file**

*Upstream requirements:* [SRS\\_BSW\\_00447](#page-34-6)

*application header file instead*.c

<span id="page-22-1"></span>**[SWS\_BSW\_00017] Implement ISRs** *Upstream requirements:* [SRS\\_BSW\\_00314](#page-31-5)

*Upstream requirements:* [SRS\\_BSW\\_00314](#page-31-5)

<span id="page-22-0"></span>**5.1.6.2 Link time configuration source**

*Upstream requirements:* [SRS\\_BSW\\_00346](#page-32-3)

<Mip>[\_<Ie>]\_Lcfg.c or <Mip>[\_<Ie>]\_Cfg.cc

rameters for the *BSW Module*.

way:

<span id="page-23-2"></span>**[SWS\_BSW\_00014] Define all** *Link time configuration parameters*

dThe *Link time configuration source* shall contain definitions for all link time configura-

The *Post-build time configuration source* contains definitions of post-build time config-

dIf the *BSW Module* implementation contains post-build time configuration parameters, then the code file structure shall contain one or more files for their definition: the *Postbuild time configuration source* files. The file names shall be formed in the following

dThe *Post-build time configuration source* files shall contain definitions for all post-build time configuration parameters specified for this module. Definitions of Precompile and Linktime configuration parameters may as well be placed in *Post-build time configura-*

Rationale for adding Precompile and Linktime configuration parameters in *Post-build*

**Use Case 1:** In case a new configuration container is introduced in Postbuild time all the Precompile and Linktime which may exist in this configuration container may be

**Use Case 2:** In case a configuration container is implemented as one struct in c-code that contains at least one postbuild configurable parameter the entire struct needs to

24 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-23-1"></span>**[SWS\_BSW\_00015] Provide** *Post-build time configuration source* **files**

<span id="page-23-3"></span>**[SWS\_BSW\_00063] Define all** *Post-build time configuration parameters*

*Upstream requirements:* [SRS\\_BSW\\_00380](#page-33-3)

tion parameters specified for this module.c

See also chapter [10.2.4](#page-87-1) - *Link time configuration*.

<span id="page-23-0"></span>**5.1.6.3 Post-build time configuration source**

uration parameters for the *BSW Module*.

*Upstream requirements:* [SRS\\_BSW\\_00346](#page-32-3)

*Upstream requirements:* [SRS\\_BSW\\_00380](#page-33-3)

See also chapter [10.2.5](#page-88-0) - *Post-build time configuration*.

be placed in the Post-build time configuration source files.

<Mip>[\_<Ie>]\_PBcfg.cc

*time configuration source* files:

assigned a new value.

*tion source* files.c

way:

<span id="page-24-0"></span>**5.1.6.4 Interrupt frame implementation source**

done within the *Implementation source* ([\[SWS\\_BSW\\_00017\]](#page-22-1))

*source* files. The file names shall be formed in the following way:

<span id="page-24-1"></span>**[SWS\_BSW\_00021] Implement** *Interrupt frame routines*

*rupt frame* routines specified for this *BSW Module*.c

routines of the *BSW Module*.

*Upstream requirements:* [SRS\\_BSW\\_00314](#page-31-5)

*Upstream requirements:* [SRS\\_BSW\\_00314](#page-31-5)

*Upstream requirements:* [SRS\\_BSW\\_00314](#page-31-5)

*Implementation Header* of this *BSW Module*.c

in the *Implementation source*. See also [\[SWS\\_BSW\\_00017\]](#page-22-1).

<Mip>[\_<Ie>]\_Irq.cc

also [\[SWS\\_BSW\\_00018\]](#page-27-0).

*tation source*

The *Interrupt frame implementation source* contains implementation of *Interrupt frame*

The implementation of *Interrupt frames*, done within the *Interrupt frame implementation source*, is separated from the implementation of *Interrupt service routines*, which is

This separation enables flexibility in the usage of different compilers and or OS integrations. For instance, the interrupt could be realized as ISR frame of the operating system or implemented directly without changing the driver code. The service routine can be called directly during module test without the need of causing an interrupt.

dIf the *BSW Module* implements *Interrupt frames*, then the code file structure shall contain one or more files for their implementation: the *Interrupt frame implementation*

dThe *Interrupt frame implementation source* shall contain implementation of all *Inter-*

The declaration of *Interrupt frames* routines is done in the *Implementation header*. See

<span id="page-24-3"></span>**[SWS\_BSW\_00019] Include** *Implementation Header* **to** *Interrupt frame implemen-*

dThe *Interrupt frame implementation source* files of a *BSW Module* shall include the

The implementation of *Interrupt service routines* called from *Interrupt frames* is done

25 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-24-2"></span>**[SWS\_BSW\_00016] Provide** *Interrupt frame implementation* **source files**

The *Implementation header* of the *BSW Module* provides the declaration of the modules' API. This header file or files are included by other modules that use the *BSW*

dThe header file structure shall contain one or more files that provide the declaration of functions from the *BSW Module* API: the *Implementation header* files. The file names

**[SWS\_BSW\_00110] Content of** *Implementation header* dThe *Implementation header* files may contain extern declarations of constants, global data and services. They shall at least contain those declarations of constants, global data and services

To avoid double and inconsistent definition of data types in both *BSW Module* and Software Components, common data types are defined in the *RTE Type* header file. This file is included in *BSW Module* indirectly through its *Application Types Header File*.

<span id="page-25-2"></span>**[SWS\_BSW\_00023] Include** *Application Types Header File* **to** *Implementation*

dIf the *BSW Module* implements AUTOSAR Services, then it shall include its *Applica-*

The *Application Types Header File* is named Rte\_<swc>\_Type.h, where <swc> is the Short Name of the according Software Component Type. More information about this file can be found in the Specification of RTE [\[8\]](#page-11-9) - section "Application Types Header

The same data Data Type NvM\_RequestResultType is used in BSW C-API NvM\_GetErrorStatus and in the AUTOSAR Interface NvMService operation GetErrorStatus (OUT NvM\_RequestResultType RequestResultPtr). This

26 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*tion Types Header File* in its *Implementation header* file or files.c

<span id="page-25-3"></span>**[SWS\_BSW\_00020] Provide** *Implementation header* **file**

<span id="page-25-0"></span>**5.1.7 Header file structure**

*Modules*' API.

<Mip>[\_<Ie>].h

*header*

File".

Example:

implies:

<span id="page-25-1"></span>**5.1.7.1 Implementation header**

*Upstream requirements:* [SRS\\_BSW\\_00346](#page-32-3)

At least the file <Mip>.h shall be available.c

that are available to users of the *BSW Module*.c

*Upstream requirements:* [SRS\\_BSW\\_00447](#page-34-6)

shall be formed in the following way:

• The proper types shall be generated in Rte\_Type.h.

NvM.h) via Rte\_NvM\_Type.h

*Upstream requirements:* [SRS\\_BSW\\_00348](#page-32-4)

Status.

Std\_Types.h).c

*tation header* file or files.c

*header*

*types*.

• Rte\_Type.h shall be included in Implementation header of BSW Module (

• Rte\_Type.h shall be included in the application types header file (Rte\_<swc>\_Type.h) of SW-C modules that are using the service GetError

This header is included in the application header file (Rte\_<swc>.h), which is used by the SW-C implementation. These headers are generated by the *RTE Generator*.

<span id="page-26-0"></span>**[SWS\_BSW\_00024] Include** *AUTOSAR Standard Types Header* **to** *Implementation*

dIf the *BSW Module* implementation uses AUTOSAR Standard Types, then its *Implementation header* file or files shall include the *AUTOSAR Standard Types Header* (

For more information on *AUTOSAR Standard Types*, see also chapter [7.1.18](#page-50-0) - *Data*

**[SWS\_BSW\_00048] Declare** *API services* **in** *Implementation header* dIf the *BSW Module* implements *API services*, then their declaration shall be done in its *Implemen-*

dIf there are callouts that are specified or configured to be used in the *BSW Module*, then the declarations of these APIs shall be provided in <Mip>\_Externals.h. This

27 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

The *AUTOSAR Standard Types Header* includes the following header:

• *Platform Specific Types Header* (Platform\_Types.h)

See also [8.3.1](#page-70-1) - *General specification on API functions*.

<span id="page-26-1"></span>**[SWS\_BSW\_00254] Provide** *Externals header* **file**

*Upstream requirements:* [SRS\\_BSW\\_00463](#page-34-7)

header should be self-contained.c

<sup>1</sup> /\* File: Os\_External.h \*/

<sup>3</sup> /\* Callout declaration \*/ <sup>4</sup> void ErrorHook ( StatusType );

Example: Operating System

<sup>2</sup> ...

<sup>5</sup> ...

• The implementer of the callout can include <Mip>\_Externals.h to get the dec-

• If the implementer declares the callout on its side, it has to make sure the decla-

• If Post-Build variants are used, the declarations of the callouts used in the differ-

dIf the *BSW Module* implements *Interrupt frame routines* ([\[SWS\\_BSW\\_00021\]](#page-24-1)), then

dIf the *BSW Module* implements *Interrupt Service Routines (ISR)*, then their declaration

dIf the *BSW Module* implements *Interrupt Service Routines (ISR)* and provides declarations for both interrupt categories CAT1 and CAT2, then the interrupt category shall

**[SWS\_BSW\_00210] Exclusion of MainFunction and BswModuleClientServerEntrys from the Implementation header** dThe module header files shall not include the prototype declarations of MainFunctions and BswModuleClientServerEntrys

**[SWS\_BSW\_00249] Include guard** dAll header files (except memory mapping header

28 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

files) shall protect themselves against multiple inclusions in the following way:

<span id="page-27-2"></span>**[SWS\_BSW\_00068] Support** *Interrupt Service Routines categories 1 and 2*

ration does not differ ([\[SWS\\_BSW\\_00136\]](#page-44-2)).

<span id="page-27-0"></span>**[SWS\_BSW\_00018] Declare** *Interrupt frame routines*

<span id="page-27-1"></span>**[SWS\_BSW\_00043] Declare** *Interrupt Service Routines*

shall be done in its *Implementation header* file or files.c

See also chapter [7.1.15](#page-45-0) - *Interrupt service routines*.

that are expected to be invoked by the *RTE/BswScheduler*.c

*Upstream requirements:* [SRS\\_BSW\\_00314](#page-31-5)

*Upstream requirements:* [SRS\\_BSW\\_00439](#page-34-8)

*Upstream requirements:* [SRS\\_BSW\\_00439](#page-34-8)

be selectable via configuration.c

<sup>1</sup> #ifndef identifier <sup>2</sup> #define identifier

<sup>4</sup> /\* content \*/

*start of file*

3

5

<sup>6</sup> #endif

ent variants shall be available in <Mip>\_Externals.h.

their declaration shall be done in its *Implementation header* file or files.c

**Notes:**

laration.

The identifer that is used shall be unique across all header files in the project. There

If the *BSW Module* implements *AUTOSAR Services*, the according *Application Header File* is generated with the RTE. This file provides interfaces for the interaction of the *BSW Module* with the RTE. The Application Header File is named Rte\_<swc>.h,

dIf the *BSW Module* implements *AUTOSAR Services*, then it shall include its *Applica-*

dThe *Application Header File* shall not be included in *BSW Module* files that are in-

If the *Application Header File* is included in module files which are included directly or indirectly by other modules, other Services or CDDs would also include several *Application Header Files* and this is not supported by RTE. See *Specification of RTE*

More information about the *Application Header File* can be found in the *Specification*

Note that the application header file includes by its own the *Application Types Header*

29 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*File*. See *Specification of RTE* [\[8\]](#page-11-9), [SWS\_Rte\_07131], and [\[SWS\\_BSW\\_00023\]](#page-25-2).

where <swc> is the *Short Name* of the according *Software Component Type*.

<span id="page-28-2"></span>**[SWS\_BSW\_00069] Restrict inclusion for** *Application Header File*

<span id="page-28-1"></span>**[SWS\_BSW\_00025] Include** *Application Header File*

*tion Header File* in module files using RTE interfaces.c

[\[8\]](#page-11-9) - section "File Contents", requirement [SWS\_Rte\_01006].

may be only comments outside of the #ifndef - #endif bracket.c

*end of file*

3

5 <sup>6</sup> ... 7

Example: File header.h <sup>1</sup> #ifndef HEADER\_H <sup>2</sup> #define HEADER\_H

<sup>8</sup> /\* HEADER\_H \*/

<span id="page-28-0"></span>**5.1.7.2 Application Header File**

*Upstream requirements:* [SRS\\_BSW\\_00447](#page-34-6)

*Upstream requirements:* [SRS\\_BSW\\_00447](#page-34-6)

cluded directly or indirectly by other modules.c

*of RTE* [\[8\]](#page-11-9) - section "Application Header File".

<sup>9</sup> #endif

<sup>4</sup> /\* implementation of header.h \*/

The integration of AUTOSAR *BSW Modules* is supported by the execution of *Inter Module Checks*: Each *BSW Module* performs a pre-processor check of the versions of all imported include files. During configuration, a methodology supporting tool checks whether the version numbers of all integrated modules belong to the same AUTOSAR major and minor release, i.e. if all modules are from the same AUTOSAR baseline. If

The execution of *Inter Module Checks* is necessary to avoid integration of incompatible

dThe *BSW Module* shall perform *Inter Module Checks* to avoid integration of incompatible files: For every included header file that does not belong to this module, the following Published information elements ([\[SWS\\_BSW\\_00059\]](#page-91-0)) shall be verified through

• Major AUTOSAR Release Number (<MIP>\_AR\_RELEASE\_MAJOR\_VERSION)

• Minor AUTOSAR Release Number (<MIP>\_AR\_RELEASE\_MINOR\_VERSION)

If the values are not identical to the values expected by the implementation of this

Note: The intention of the AUTOSAR standard is to keep revisions of the same

For some modules a general types header (e.g. Can\_GeneralTypes.h) exists which contain types which are shared between different modules and/or multiple instances of one module (e.g. multiple Can drivers from different vendors). In systems with multiple instances (e.g. multiple Can drivers from different vendors) it is the responsibility of the project integrator to ensure that content of the general types headers fits to the multiple drivers. This is realized by merging the different general types header files into one. This merged header can then provide the version check macros (e.g. a CAN\_AR\_RELEASE\_MINOR\_VERSION), the drivers will use the infixed macros for

30 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

modules. Version conflicts are then detected in early integration phase.

<span id="page-29-1"></span>**[SWS\_BSW\_00036] Perform** *Inter Module Checks*

*Upstream requirements:* [SRS\\_BSW\\_00004](#page-30-2)

module, an error shall be reported.c

AUTOSAR Major and Minor release compatible.

<span id="page-29-0"></span>**5.1.8 Version check**

not, an error is reported.

pre-processor checks:

their defines/checks.

For every *BSW Module*, both the according BSW specification and this document (*SWS BSW General*) satisfy requirements from AUTOSAR General Requirements on

1 "Not applicable." "See module's SWS." Requirement is not applicable for

2 "Not applicable." Specified Requirement is not applicable for

3 Specified "See module's SWS." Requirement is applicable to *BSW*

4 "Satisfied by SWS BSW General" Specified Requirement is applicable to *BSW*

5 Specified Specified Requirement is applicable to *BSW*

The following tables reference the requirements specified in [\[1\]](#page-11-2) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

5

31 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

ment this means that this requirement is not fulfilled by this document.

version and identification information

pre-processor check of the versions of all imported include files

language shall conform to the MISRA

documented according to a common

above the µC Abstraction Layer (MCAL) shall not be processor and

compiler dependent.

C 2012 Standard.

**Requirement Description Satisfied by**

<span id="page-30-5"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-30-2"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-30-4"></span>**[SRS\_BSW\_00006]** The source code of software modules

<span id="page-30-3"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

<span id="page-30-1"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

standard.

*Basic Software Modules* [\[1\]](#page-11-2). The following situations are possible:

*Module SWS SWS BSW General*

<span id="page-30-0"></span>**6 Requirements Tracing**

*Requirement traceability from:*

AUTOSAR CP R24-11

*Result for BSW Module implementation:*

*BSW Module*. The module implementation can ignore specification items from *SWS BSW General* that are tracing to this requirement. Please attempt also to comments in module's own SWS

*Module*. The module specific SWS satisfies this requirement.

*Module*. SWS BSW General satisfies this requirement.

*Module*. Both general SWS and module specific SWS are needed to satisfy this requirement. I.e. module specific specification items complement general specification items from SWS BSW General.

*BSW Module*.

document.

[\[SWS\\_BSW\\_00059\]](#page-91-0) [\[SWS\\_BSW\\_00256\]](#page-91-1)

[\[SWS\\_BSW\\_00036\]](#page-29-1)

[\[SWS\\_BSW\\_00119\]](#page-38-1)

[\[SWS\\_BSW\\_00115\]](#page-36-4)

[\[SWS\\_BSW\\_00002\]](#page-18-1)

[\[SWS\\_BSW\\_00002\]](#page-18-1)

[\[SWS\\_BSW\\_00150\]](#page-72-1)

[\[SWS\\_BSW\\_00116\]](#page-37-3)

[\[SWS\\_BSW\\_00157\]](#page-86-3)

[\[SWS\\_BSW\\_00061\]](#page-19-0)

[\[SWS\\_BSW\\_00029\]](#page-39-1)

[\[SWS\\_BSW\\_00103\]](#page-16-0)

[\[SWS\\_BSW\\_00104\]](#page-17-2)

[\[SWS\\_BSW\\_00105\]](#page-17-3)

[\[SWS\\_BSW\\_00120\]](#page-50-3)

[\[SWS\\_BSW\\_00121\]](#page-38-2)

[\[SWS\\_BSW\\_00129\]](#page-41-2)

[\[SWS\\_BSW\\_00131\]](#page-42-3)

[\[SWS\\_BSW\\_00016\]](#page-24-2) [\[SWS\\_BSW\\_00017\]](#page-22-1) [\[SWS\\_BSW\\_00018\]](#page-27-0) [\[SWS\\_BSW\\_00019\]](#page-24-3) [\[SWS\\_BSW\\_00021\]](#page-24-1) [\[SWS\\_BSW\\_00181\]](#page-22-2)

[\[SWS\\_BSW\\_00059\]](#page-91-0) [\[SWS\\_BSW\\_00256\]](#page-91-1)

[\[SWS\\_BSW\\_00137\]](#page-45-1) [\[SWS\\_BSW\\_00182\]](#page-46-1)

[\[SWS\\_BSW\\_00101\]](#page-14-3) [\[SWS\\_BSW\\_00102\]](#page-14-4)

4

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

Basic SW module shall be readable

service routines shall be done by the Operating System, complex drivers or

Modules shall provide configuration rules and constraints to enable

component that is not required in the ECU shall be configurable at

Modules shall only import the necessary information

needed by other modules

Modules shall only export information

Modules shall use only AUTOSAR data types instead of native C data

<span id="page-31-14"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_BSW\\_00146\]](#page-68-3)

<span id="page-31-10"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_BSW\\_00130\]](#page-42-2)

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

separate the interrupt frame definition

5

32 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

Module file shall provide version numbers in the header file

from the service routine

shall be compiler and platform

SW Modules shall be documented for a defined configuration for all supported platforms.

<span id="page-31-3"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic

<span id="page-31-15"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-31-6"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-31-16"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

<span id="page-31-12"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-31-4"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

modules

<span id="page-31-8"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-31-0"></span>**[SRS\_BSW\_00300]** Unique Name of Basic Software Modules

<span id="page-31-1"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-31-2"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

<span id="page-31-13"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

types

<span id="page-31-7"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

<span id="page-31-9"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-31-11"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

<span id="page-31-5"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

<span id="page-31-17"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

independent

configuration

for human beings

plausibility checks

pre-compile-time

[\[SWS\\_BSW\\_00162\]](#page-92-0)

[\[SWS\\_BSW\\_00049\]](#page-71-0)

[\[SWS\\_BSW\\_00167\]](#page-45-2)

[\[SWS\\_BSW\\_00127\]](#page-41-3)

[\[SWS\\_BSW\\_00167\]](#page-45-2)

[\[SWS\\_BSW\\_00003\]](#page-19-1)

[\[SWS\\_BSW\\_00117\]](#page-37-2)

[\[SWS\\_BSW\\_00056\]](#page-88-1)

[\[SWS\\_BSW\\_00020\]](#page-25-3)

[\[SWS\\_BSW\\_00153\]](#page-77-1)

[\[SWS\\_BSW\\_00024\]](#page-26-0)

[\[SWS\\_BSW\\_00120\]](#page-50-3)

[\[SWS\\_BSW\\_00172\]](#page-76-1)

[\[SWS\\_BSW\\_00173\]](#page-76-2)

[\[SWS\\_BSW\\_00073\]](#page-62-4) [\[SWS\\_BSW\\_00255\]](#page-54-4)

[\[SWS\\_BSW\\_00046\]](#page-60-0) [\[SWS\\_BSW\\_00066\]](#page-60-1)

[\[SWS\\_BSW\\_00004\]](#page-20-2) [\[SWS\\_BSW\\_00005\]](#page-20-3) [\[SWS\\_BSW\\_00013\]](#page-22-3) [\[SWS\\_BSW\\_00015\]](#page-23-1)

[\[SWS\\_BSW\\_00102\]](#page-14-4) [\[SWS\\_BSW\\_00126\]](#page-41-4)

[\[SWS\\_BSW\\_00153\]](#page-77-1) [\[SWS\\_BSW\\_00154\]](#page-78-0)

4

**Requirement Description Satisfied by**

parameters for validity

Basic Software Modules shall be enumerated according specific rules

Modules shall check passed API

routines and functions that are running in interrupt context shall be

<span id="page-32-7"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_BSW\\_00125\]](#page-40-1)

Modules shall avoid the duplication of

specified if it is called from interrupt

<span id="page-32-6"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_BSW\\_00124\]](#page-39-2)

<span id="page-32-1"></span>**[SRS\_BSW\_00334]** Machine readable module description [\[SWS\\_BSW\\_00001\]](#page-17-4) [\[SWS\\_BSW\\_00238\]](#page-80-1)

<span id="page-32-12"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_BSW\\_00042\]](#page-55-0) [\[SWS\\_BSW\\_00045\]](#page-56-3)

<span id="page-32-19"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR

<span id="page-32-14"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-32-9"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-32-8"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

code

<span id="page-32-10"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

<span id="page-32-13"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-32-2"></span>**[SRS\_BSW\_00341]** Module documentation shall contains

even mixed

set of module files

<span id="page-32-18"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-32-5"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

<span id="page-32-3"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-32-0"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-32-4"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-32-11"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

<span id="page-32-15"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-32-16"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-32-17"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

have parameters

all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

Modules shall provide at least a basic

instances of BSW drivers shall be in

and compiler specific scope shall be placed and organized in a single type

callback functions are allowed to

AUTOSAR Basic Software Module shall be named according the defined

5

33 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

constants shall be placed and organized in a standard type header

context or not

kept short

[\[SWS\\_BSW\\_00059\]](#page-91-0) [\[SWS\\_BSW\\_00161\]](#page-92-1)

[\[SWS\\_BSW\\_00059\]](#page-91-0) [\[SWS\\_BSW\\_00256\]](#page-91-1)

[\[SWS\\_BSW\\_00014\]](#page-23-2) [\[SWS\\_BSW\\_00063\]](#page-23-3)

[\[SWS\\_BSW\\_00050\]](#page-73-1) [\[SWS\\_BSW\\_00228\]](#page-90-1)

[\[SWS\\_BSW\\_00059\]](#page-91-0) [\[SWS\\_BSW\\_00256\]](#page-91-1)

[\[SWS\\_BSW\\_00052\]](#page-75-0) [\[SWS\\_BSW\\_00059\]](#page-91-0) [\[SWS\\_BSW\\_00064\]](#page-75-1) [\[SWS\\_BSW\\_00164\]](#page-76-3)

[\[SWS\\_BSW\\_00008\]](#page-21-0) [\[SWS\\_BSW\\_00143\]](#page-60-2)

[\[SWS\\_BSW\\_00049\]](#page-71-0) [\[SWS\\_BSW\\_00050\]](#page-73-1)

[\[SWS\\_BSW\\_00001\]](#page-17-4) [\[SWS\\_BSW\\_00040\]](#page-45-3)

[\[SWS\\_BSW\\_00256\]](#page-91-1)

[\[SWS\\_BSW\\_00142\]](#page-51-0)

[\[SWS\\_BSW\\_00183\]](#page-87-2)

[\[SWS\\_BSW\\_00184\]](#page-87-3)

[\[SWS\\_BSW\\_00160\]](#page-88-2)

[\[SWS\\_BSW\\_00228\]](#page-90-1)

[\[SWS\\_BSW\\_00256\]](#page-91-1)

[\[SWS\\_BSW\\_00126\]](#page-41-4)

[\[SWS\\_BSW\\_00123\]](#page-39-3)

[\[SWS\\_BSW\\_00051\]](#page-75-2)

[\[SWS\\_BSW\\_00007\]](#page-21-1)

4

**Requirement Description Satisfied by**

provide a readable module vendor

module identifier in the header file and in the module XML description

stored in memory shall be placed into

pre-compile time are fixed before

achieved on object code basis in the stage after compiling and before

multiple sets of parameters after code has been loaded and started

<span id="page-33-17"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-33-6"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-33-16"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-33-3"></span>**[SRS\_BSW\_00380]** Configuration parameters being

<span id="page-33-11"></span>**[SRS\_BSW\_00397]** The configuration parameters in

<span id="page-33-12"></span>**[SRS\_BSW\_00398]** The link-time configuration is

linking

<span id="page-33-8"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-33-15"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-33-14"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-33-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-33-5"></span>**[SRS\_BSW\_00408]** All AUTOSAR Basic Software

<span id="page-33-2"></span>**[SRS\_BSW\_00409]** All production code error ID symbols

<span id="page-33-4"></span>**[SRS\_BSW\_00410]** Compiler switches shall have defined values

the API

<span id="page-33-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-33-10"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-33-1"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-33-0"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

implementation

specific naming rule

<span id="page-33-13"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

identification

separate c-files

compilation starts

post-build configuration

function to read out the version information of a dedicated module

Modules configuration parameters shall be named according to a

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

Modules shall apply a naming rule for enabling/disabling the existence of

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

interfaces shall be describable with the means of the SW-C Template

5

34 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

[\[SWS\\_BSW\\_00001\]](#page-17-4) [\[SWS\\_BSW\\_00038\]](#page-43-1)

[\[SWS\\_BSW\\_00001\]](#page-17-4) [\[SWS\\_BSW\\_00041\]](#page-45-4)

[\[SWS\\_BSW\\_00050\]](#page-73-1) [\[SWS\\_BSW\\_00057\]](#page-88-3)

[\[SWS\\_BSW\\_00043\]](#page-27-1) [\[SWS\\_BSW\\_00068\]](#page-27-2)

[\[SWS\\_BSW\\_00010\]](#page-22-4) [\[SWS\\_BSW\\_00023\]](#page-25-2) [\[SWS\\_BSW\\_00025\]](#page-28-1) [\[SWS\\_BSW\\_00069\]](#page-28-2)

[\[SWS\\_BSW\\_00037\]](#page-43-4) [\[SWS\\_BSW\\_00071\]](#page-73-2)

[\[SWS\\_BSW\\_00135\]](#page-44-3) [\[SWS\\_BSW\\_00136\]](#page-44-2)

[\[SWS\\_BSW\\_00150\]](#page-72-1) [\[SWS\\_BSW\\_00152\]](#page-74-2)

[\[SWS\\_BSW\\_00156\]](#page-78-1)

[\[SWS\\_BSW\\_00134\]](#page-43-2)

[\[SWS\\_BSW\\_00065\]](#page-46-2)

[\[SWS\\_BSW\\_00054\]](#page-19-2)

[\[SWS\\_BSW\\_00133\]](#page-43-3)

[\[SWS\\_BSW\\_00006\]](#page-21-2)

[\[SWS\\_BSW\\_00158\]](#page-88-4)

[\[SWS\\_BSW\\_00180\]](#page-76-4)

[\[SWS\\_BSW\\_00124\]](#page-39-2)

[\[SWS\\_BSW\\_00147\]](#page-69-0)

[\[SWS\\_BSW\\_00072\]](#page-74-1)

[\[SWS\\_BSW\\_00179\]](#page-49-1)

[\[SWS\\_BSW\\_00254\]](#page-26-1)

[\[SWS\\_BSW\\_00170\]](#page-16-1)

[\[SWS\\_BSW\\_00171\]](#page-16-2)

[\[SWS\\_BSW\\_00234\]](#page-36-5)

[\[SWS\\_BSW\\_00258\]](#page-66-1)

4

**Requirement Description Satisfied by**

between BSW modules

description template

functions shall not be allowed to enter

consistency of data which is shared

documented in the BSW module

processing function(s) has to be executed in a specific order or

allowed to be called from task bodies provided by the BSW Scheduler

possibility to define RAM segments which are not to be initialized during

the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

BSW Modules Implementing Autosar

sensitive regardless of the filesystem

two files so that they only differ by the

AUTOSAR BSW modules shall be

<span id="page-34-15"></span>**[SRS\_BSW\_00488]** Classification of security events [\[SWS\\_BSW\\_00244\]](#page-64-4)

<span id="page-34-16"></span>**[SRS\_BSW\_00489]** Reporting of security events [\[SWS\\_BSW\\_00250\]](#page-64-5) [\[SWS\\_BSW\\_00252\]](#page-65-1)

5

35 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

module shall return immediately

if concurrent access to these

in which they are used

cases of their letters

specified in C99

called by BswM or EcuM

<span id="page-34-13"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_BSW\\_00138\]](#page-46-3) [\[SWS\\_BSW\\_00257\]](#page-47-0)

<span id="page-34-20"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-34-2"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-34-3"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

<span id="page-34-4"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

sequence

<span id="page-34-11"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-34-5"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-34-8"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

<span id="page-34-19"></span>**[SRS\_BSW\_00440]** The callback function invocation by

<span id="page-34-10"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-34-6"></span>**[SRS\_BSW\_00447]** Standardizing Include file structure of

Service

<span id="page-34-14"></span>**[SRS\_BSW\_00451]** Hardware registers shall be protected

prototypes

<span id="page-34-0"></span>**[SRS\_BSW\_00464]** File names shall be considered case

<span id="page-34-1"></span>**[SRS\_BSW\_00465]** It shall not be allowed to name any

<span id="page-34-17"></span>**[SRS\_BSW\_00467]** The init / deinit services shall only be

<span id="page-34-9"></span>**[SRS\_BSW\_00477]** The functional interfaces of

registers occur

<span id="page-34-12"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

<span id="page-34-7"></span>**[SRS\_BSW\_00463]** Naming convention of callout

<span id="page-34-18"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

a wait state

[\[SWS\\_BSW\\_00253\]](#page-65-2)

[\[SWS\\_BSW\\_00251\]](#page-65-3)

4

**Table 6.1: Requirements Tracing**

36 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

**Requirement Description Satisfied by**

<span id="page-35-1"></span>**[SRS\_BSW\_00491]** Specification of trigger conditions and context data

<span id="page-35-0"></span>**[SRS\_BSW\_00493]** Definition of security event ID symbols

<span id="page-36-0"></span>**7 Functional specification**

to implement and follow these rules.

the MISRA C 2012 Standard [\[9\]](#page-11-10).c

comments in the C source code.

followed in this case\*/

readability.

*Upstream requirements:* [SRS\\_BSW\\_00477](#page-34-9)

*Upstream requirements:* [SRS\\_BSW\\_00007](#page-30-3)

<span id="page-36-1"></span>**7.1 General implementation specification**

MISRA C describes programming rules for the C programming language and a process

dIf the *BSW Module* implementation is written in C language, then it shall conform to

Only in technically reasonable and exceptional cases, a MISRA violation is permissible. Such violations against MISRA rules shall be clearly identified and documented within

Example: MISRA violations could be commented next to the instruction causing the violation saying /\* MRYY RULE XX VIOLATION: This is the reason why the MISRA rule could not be followed in this special case\*/ while YY is two digit year representation of the MISRA version and XX is the MISRA number. For MISRA directives violation the following comment could be used: /\* MR12 DIR XX VIOLATION: This is the reason why the MISRA directive was not be

dThe external interface binding of the *BSW Modules* shall be conform to ISO/IEC 9899:1999 (C99) standard. The number of significant characters allowed for external

The *BSW Module* implementation shall conform to all applicable *Basic Software Re-*

Note that some *BSW Module* specifications, in particular included code examples, may

37 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

• Memory abstraction is not used within the BSW specification text because of

<span id="page-36-5"></span>**[SWS\_BSW\_00234] Service Interface Conformance to C standard**

<span id="page-36-3"></span>**7.1.2 Conformance to AUTOSAR Basic Software Requirements**

*quirements*, which are described in document SRS BSW General [\[1\]](#page-11-2).

ignore some General BSW requirement for sake of simplicity. Examples:

identifier can exceed the specified minimum (31 characters).c

<span id="page-36-2"></span>**7.1.1 Conformance to MISRA C and C standard**

<span id="page-36-4"></span>**[SWS\_BSW\_00115] Conformance to MISRA C**

• The use of pre-processor directives (#defines) without "u" or "s" is widely

However, the implementation shall not interpret this as a simplification, redefinition or

The *BSW Module* implementation shall consider the AUTOSAR (see chapter [3.1\)](#page-11-1):, e.g. supporting the capability use cases *Develop Basic Software and Integrate Software for*

dThe *BSW Module* implementation shall support a tool based configuration, as de-

For more information about ECU configuration, see also AUTOSAR Specification of

With the AUTOSAR Methodology it is possible to configure an AUTOSAR ECU out of *BSW Modules* provided as source code and out of *BSW Modules* provided as object code, or even mixed. This must be of course supported by the implementation, i.e. it

dThe *BSW Module* implementation shall support configuration of its link-time and postbuild configuration parameters even if only the object code and the corresponding

According to their dependency on implementation platform, this specification classifies

• *Platform dependent BSW Modules*: *MCAL* modules, *Complex Drivers*, *OS*.

The platform dependency comprises dependencies on used toolchain and hardware,

38 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

• *Platform independent BSW Modules*: All *BSW Modules* except *Complex Drivers*,

present in the specifications, but this violates MISRA.

relaxation of general BSW requirements.

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-31-6)

scribed in AUTOSAR Methodology [\[6\]](#page-11-7).c

*Upstream requirements:* [SRS\\_BSW\\_00342](#page-32-5)

<span id="page-37-1"></span>**7.1.4 Platform independency**

*BSW Modules* in two distinct categories:

*MCAL* modules and the *OS*.

e.g. compiler and processor dependencies

ECU Configuration [\[10\]](#page-11-11).

*ECU*.

<span id="page-37-0"></span>**7.1.3 Conformance to AUTOSAR Methodology**

<span id="page-37-3"></span>**[SWS\_BSW\_00116] Support to tool-based configuration**

shall not require that the source code is always part of the delivery.

<span id="page-37-2"></span>**[SWS\_BSW\_00117] Support object code delivery and configuration**

header files are available, i.e. even if the source code files are not available.c

*Platform dependent BSW Modules* have or may have direct access to microcontroller

*Platform independent BSW Modules* can be developed once and then be compilable for all platforms without any changes. Any necessary processor or compiler specific instructions (e.g. memory locators, pragmas, use of atomic bit manipulations etc.) have to be encapsulated by macros and imported through *include* files. This is necessary to

The *Microcontroller Abstraction Layer (MCAL)* is defined in *AUTOSAR Layered Software Architecture* [\[4\]](#page-11-5). The list of *BSW Modules* from *MCAL* is available in [Appendix](#page-94-0) [A](#page-94-0) ["](#page-94-0) [List of Basic Software Modules"](#page-94-0): Microcontroller Drivers, I/O Drivers, Communication

dIf the *BSW Module* is classified as *Platform independent BSW Module*, then its source

The direct use of not standardized keywords like \_near, \_far, \_pascal in the source code would create compiler and platform dependencies, that must strictly be avoided. If no precautions are made, portability and reusability of affected code is deteriorated

<span id="page-38-2"></span>**[SWS\_BSW\_00121] Usage of platform or compile specific keywords is restricted**

dThe *BSW Module* implementation shall not use compiler and platform specific key-

Plausibility checks on configuration parameters can be made by a configuration tool during configuration or by the pre-processor during runtime. See also

Detailed configuration rules and constraints may also be part of module's own specification and the *BSW Module's documentation*, which is delivered with the module

Optional functionalities of a *BSW Module* shall not consume resources (RAM, ROM and runtime). These functionalities can be enabled or disabled at pre-compile time with suitable configuration parameters, like defined in chapter 10 of the respective *BSW*

39 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

hardware. Thus, their implementation is platform specific.

Drivers and Memory Drivers.

*Upstream requirements:* [SRS\\_BSW\\_00006](#page-30-4)

code shall not be processor dependent.c

*Upstream requirements:* [SRS\\_BSW\\_00306](#page-31-7)

words directly.c

<span id="page-38-0"></span>**7.1.5 Configurability**

[\[SWS\\_BSW\\_00061\]](#page-19-0)

*Module* specification.

implementation.

minimize number of variants and the according development effort.

<span id="page-38-1"></span>**[SWS\_BSW\_00119] Platform independent BSW Modules**

and effective release management is costly and hard to maintain.

<span id="page-39-1"></span>**[SWS\_BSW\_00029] Implement configuration of optional functionality**

dIf the *BSW Module* contains optional functionality, then this functionality shall be enabled (STD\_ON) or disabled (STD\_OFF) by a *Pre-compile time configuration parame-*

Disabled functionality will not become part of compiled code. If the code is automatically generated, e.g. after configuration, the disabled functionality may even not be part of source code. It may also never have been implemented, if the BSW software

These symbols, STD\_ON and STD\_OFF, and their values are defined in Std\_Types.h

The module configuration shall be according to the AUTOSAR Methodology [\[6\]](#page-11-7), see [\[SWS\\_BSW\\_00024\]](#page-26-0). The module configuration parameters are defined in chapter 10

<span id="page-39-3"></span>**[SWS\_BSW\_00123] Check compiler switches by comparison with defined values**

dCompiler switches shall be compared with defined values. Simply checking if a com-

<span id="page-39-2"></span>**[SWS\_BSW\_00124] Naming convention for enumeration literals, status values**

dAll enumeration literals, status values and pre-processor directives (#define) shall

40 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-31-8)

provider does not support this configuration.

of the corresponding *BSW Module* specification.

piler switch is defined shall not be used in implementation.c

#if (EEP\_21\_LDEXT\_DEV\_ERROR\_DETECT == STD\_ON )

*Upstream requirements:* [SRS\\_BSW\\_00441,](#page-34-10) [SRS\\_BSW\\_00335](#page-32-6)

*Upstream requirements:* [SRS\\_BSW\\_00410](#page-33-4)

Example of a wrong implementation:

<span id="page-39-0"></span>**7.1.6 Various naming conventions**

**and pre-processor directives**

be labeled in the following way:

<MIP>\_<SN>

#ifdef EEP\_21\_LDEXT\_DEV\_ERROR\_DETECT

*ter*.c

[\[SWS\\_BSW\\_00024\]](#page-26-0).

Example:

...

...

Where here <MIP> is the *Capitalized module implementation prefix* of this *BSW Module* [\[SWS\\_BSW\\_00102\]](#page-14-4) and <SN> is the specific name. Only capital letters shall be

Where here <MIP> is the *Capitalized module implementation prefix* of this *BSW Module* [\[SWS\\_BSW\\_00102\]](#page-14-4) <EN> is the error name. Only capital letters shall be used. If

The *BSW Module* implementation must use *Configuration parameter names*. For fur-

41 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<EN> consists of several words, they shall be separated by underscore.c

used. If <SN> consists of several words, they shall be separated by underscore.

The pre-processor directives E\_OK and E\_NOT\_OK are exceptions to this rule.c

Example: The Eeprom driver has the following status values:

EEP\_21\_LDEXT\_UNINIT EEP\_21\_LDEXT\_IDLE EEP\_21\_LDEXT\_BUSY

Examples for pre-processor directives:

<sup>2</sup> #define EEP\_21\_LDEXT\_SIZE

Example for enumeration literals:

<sup>4</sup> EEP\_21\_LDEXT\_ARE = 1, <sup>5</sup> EEP\_21\_LDEXT\_EV = 2

EEP\_21\_LDEXT\_E\_BUSY

<span id="page-40-0"></span>**7.1.7 Configuration parameters**

ther information, see also chapter [10.2.2.](#page-86-2)

EEP\_21\_LDEXT\_E\_PARAM\_ADDRESS EEP\_21\_LDEXT\_E\_PARAM\_LENGTH EEP\_21\_LDEXT\_E\_WRITE\_FAILED

<sup>1</sup> typedef enum

<sup>2</sup> {

<MIP\_E\_<EN>

<sup>1</sup> #define EEP\_21\_LDEXT\_PARAM\_CONFIG

<sup>3</sup> EEP\_21\_LDEXT\_PARAM\_CONFIG = 0,

<sup>6</sup> } Eep\_21\_LDExt\_Notification\_Type;

dError values shall be named in the following way:

*Upstream requirements:* [SRS\\_BSW\\_00327](#page-32-7)

<span id="page-40-1"></span>**[SWS\_BSW\_00125] Naming convention for Error values**

Example: The EEPROM driver has the following error values:

<span id="page-41-4"></span>**[SWS\_BSW\_00126] Naming conventions for** *Configuration parameters names*

The term <Pn> (or <PN>) may consist of several words which may or may not be

Duplicated code may result in bugs during code maintenance. This can be avoided by sharing code whenever necessary. Shared code eases functional composition,

Note that if the *BSW Module* implements shared code, then the implementation may need to ensure reentrancy for this code if it is exposed to preemptive environments.

To avoid multiple definition and uncontrolled spreading of global data, the visibility of

dIf the *BSW Module* defines global variables, then their definition shall take place in

42 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

d*Configuration parameters* shall be named in one of the following ways:

*Upstream requirements:* [SRS\\_BSW\\_00408,](#page-33-5) [SRS\\_BSW\\_00347](#page-32-0)

• <Pn> is the specific parameter name in camel case;

• <PN> is the specific parameter name in upper case;

*Camel case*: <Ma><Pn> *Upper case*: <MA><PN>

separated by underscore.c

<span id="page-41-0"></span>**7.1.8 Shared code**

<span id="page-41-1"></span>**7.1.9 Global data**

global variables must be limited.

the *Implementation source* file.c

*Upstream requirements:* [SRS\\_BSW\\_00308](#page-31-9)

• CanIfTxConfirmation

reusability, code size reduction and maintainability.

<span id="page-41-3"></span>**[SWS\_BSW\_00127] Avoid duplication of code**

<span id="page-41-2"></span>**[SWS\_BSW\_00129] Definition of global variables**

dThe *BSW Module* implementation shall avoid duplication of code.c

Reentrancy support is part of the API specification. See also chapter [8.3.1.](#page-70-1)

*Upstream requirements:* [SRS\\_BSW\\_00328](#page-32-8)

Where:

Example:

<span id="page-42-2"></span>**[SWS\_BSW\_00130] Naming convention for global variables**

dAll global variables defined by the BSW Module shall be labeled according to the

Where <Mip> is the *Module implementation prefix* of the *BSW Module* [\[SWS\\_BSW\\_00102\]](#page-14-4) and <Vn> is the *Variable name*, which shall be written in *camel*

In principle, all global data shall be avoided due to extra blocking efforts when used in preemptive runtime environments. Unforeseen effects may occur if no precautions were made. If data is intended to serve as constant data, global exposure is permitted

dIf the *BSW Module* defines global variables with read-only purpose, this shall be for-

The usage of macros and inline functions instead of functions is allowed to improve the runtime behavior. Special attention has to be paid with regard to reentrant functions.

Macros can be used instead of functions where source code is used and runtime is critical. Inline functions can be used for the same purpose. Inline functions have the advantage (compared to macros) that the compiler can do type checking of function

*Main Processing Functions*, also called *Scheduled Functions*, are defined in chapter

43 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-42-1"></span>**7.1.11 Calling Scheduled functions (Main processing functions)**

malized by assigning the const qualifier to their definitions and declarations.c

• Can\_21\_Ext\_MessageBuffer[CAN\_21\_EXT\_BUFFER\_LENGTH]

only if data is explicitly declared read-only using the const qualifier.

<span id="page-42-3"></span>**[SWS\_BSW\_00131] Definition of constant global variables**

*Upstream requirements:* [SRS\\_BSW\\_00307](#page-31-10)

Example of global variable names:

*Upstream requirements:* [SRS\\_BSW\\_00309](#page-31-11)

parameters and return values.

[8.5.](#page-77-0)

<span id="page-42-0"></span>**7.1.10 Usage of macros and inline functions**

• Nm\_RingData[NM\_RINGDATA\_LENGTH]

following:

*case*.c

<Mip>\_<Vn>

To avoid indirect and non-transparent timing dependencies between *BSW Modules*, the calling of *Scheduled functions* is restricted to task bodies provided by the *BSW*

dThe *BSW Module* implementation shall not contain calls to *Scheduled functions (Main*

Calling *Scheduled functions* of an un-initialized *BSW Module* may result in undesired

dIf a *Scheduled functions (Main processing functions)* of un-initialized *BSW Module* is called from the *BSW Scheduler*, then it shall return immediately without performing any

*Exclusive areas* are defined to allow priority determination for preventing simultaneous access to shared resources. Every *Exclusive area* has a unique name. The description of *Exclusive areas* includes the accessing *Scheduled functions (Main processing*

dThe *Exclusive areas* of the *BSW Module shall* be defined and documented as described in the specification of *BSW Module Description Template* [\[5\]](#page-11-6) within the *BSW*

dThe *Exclusive areas* of the *BSW Module* shall only protect module internal data.c

44 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Scheduler* - see the Specification of RTE [\[8\]](#page-11-9).

*Upstream requirements:* [SRS\\_BSW\\_00433](#page-34-11)

*Upstream requirements:* [SRS\\_BSW\\_00450](#page-34-12)

functionality and without raising any errors.c

*Upstream requirements:* [SRS\\_BSW\\_00426](#page-34-2)

*Upstream requirements:* [SRS\\_BSW\\_00426](#page-34-2)

*processing functions)*.c

and non-defined behavior.

<span id="page-43-0"></span>**7.1.12 Exclusive areas**

*Module Description*.c

<span id="page-43-3"></span>**[SWS\_BSW\_00133] Calling** *Scheduled functions* **is restricted**

<span id="page-43-4"></span>**[SWS\_BSW\_00037] Behavior of un-initialized** *Scheduled functions*

*functions)*, API services, *Callback functions* and ISR functions.

<span id="page-43-1"></span>**[SWS\_BSW\_00038] Define and document** *Exclusive areas*

<span id="page-43-2"></span>**[SWS\_BSW\_00134] Restriction to usage of** *Exclusive areas*

<span id="page-44-3"></span>**[SWS\_BSW\_00135] Conventions for** *Callout functions* **prototype declaration**

dThe following convention shall be used for declaration of *Callout functions* prototypes:

Where <MIP> is the Module implementation prefix of the calling module, <CN> is the *Callout name*, which shall have the same spelling of the *Callout name*, including module reference, but written in upper case and <Cn> is the *Callout name*, using the con-

The memory segment used for a *Callout function* is not known to the module developer. The integrator needs the freedom to map these functions independently from the

*AUTOSAR Services* are located in the BSW, but have to interact with AUTOSAR Software Components above the RTE via ports, which realize *AUTOSAR Interfaces*.

45 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-44-2"></span>**[SWS\_BSW\_00136] Memory section and memory class of** *Callout functions*

dEach *Callout function* shall be mapped to its own memory section.c

<sup>1</sup> #define COM\_START\_SEC\_SOMEMODULE\_SOMECALLOUT\_CODE

<sup>6</sup> #define COM\_STOP\_SEC\_SOMEMODULE\_SOMECALLOUT\_CODE

<span id="page-44-0"></span>**7.1.13 Callouts**

2

4

6

8

10

module design.

For example:

3

5

*Upstream requirements:* [SRS\\_BSW\\_00463](#page-34-7)

<sup>7</sup> void <Cn> (void);

<sup>1</sup> /\* --- Start section definition: --- \*/

<sup>3</sup> #define <MIP>\_START\_SEC\_<CN>\_CODE

<sup>11</sup> #define <MIP>\_STOP\_SEC\_<CN>\_CODE

ventional *camel case* notation for API names.c

*Upstream requirements:* [SRS\\_BSW\\_00463](#page-34-7)

<sup>2</sup> #include "Com\_MemMap.h"

<sup>7</sup> #include "Com\_MemMap.h"

<span id="page-44-1"></span>**7.1.14 AUTOSAR Interfaces**

<sup>4</sup> void Somemodule\_Some\_Callout (void);

<sup>5</sup> /\* --- Function declaration: --- \*/

<sup>9</sup> /\* --- Stop section definition: --- \*/

Therefore, the RTE generator shall be able to read the interface description to generate

dIf the *BSW Module* implements *AUTOSAR Services*, then the related *AUTOSAR Interfaces* shall be defined and documented as described in the specification of *Software*

Note that the *BSW Module Description Template* inherits the description classes from

The implementation of *Interrupt Service Routines (ISR)* is highly microcontroller de-

dIf the *BSW Module* is classified as *Platform independent BSW Module*, it shall not

dThe runtime of *Interrupt Service Routines (ISR)* and functions that are running in interrupt context should be kept short. This affects also, for instance, *Callback functions*

Where an *ISR* is likely to take a long time, an *Operating System* task should be used

ISR functions are defined with a name and the category according to the AUTOSAR

dIf the *BSW Module* implements *Interrupt service routines (ISR)*, then these functions shall be defined and documented as described in the specification of *BSW Module*

46 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

For more explanation on *Platform independent BSW Modules*, see section [7.1.4.](#page-37-1)

<span id="page-45-3"></span>**[SWS\_BSW\_00040] Define and document implemented AUTOSAR Interfaces**

*Component Template* [\[11\]](#page-11-12) within the *BSW Module Description*.c

<span id="page-45-1"></span>**[SWS\_BSW\_00137] ISR implementation is platform dependent**

<span id="page-45-2"></span>**[SWS\_BSW\_00167] Keep runtime of ISR as short as possible**

*Upstream requirements:* [SRS\\_BSW\\_00325,](#page-32-9) [SRS\\_BSW\\_00333](#page-32-10)

<span id="page-45-4"></span>**[SWS\_BSW\_00041] Define and document ISR routines**

*Description Template* [\[5\]](#page-11-6) within the *BSW Module Description*.c

*Upstream requirements:* [SRS\\_BSW\\_00427](#page-34-3)

the RTE properly.

*Upstream requirements:* [SRS\\_BSW\\_00423](#page-33-0)

the *Software Component Template*.

<span id="page-45-0"></span>**7.1.15 Interrupt service routines**

pendent. See also chapter [7.1.4.](#page-37-1)

*Upstream requirements:* [SRS\\_BSW\\_00164](#page-31-12)

implement interrupt service routines.c

which are called from ISRs.

instead.c

OS, see [\[12\]](#page-11-13).

<span id="page-46-2"></span>**[SWS\_BSW\_00065] Support for interrupt category CAT2**

tion shall at least support interrupt category CAT2.c

dIf the *BSW Module* implements *Interrupt service routines (ISR)*, then the implementa-

The AUTOSAR architecture does not allow execution in interrupt context on application level. Considering this, special care is needed with nested functions called by interrupt

dIf the *BSW Module* has implementation of *Interrupt Service Routines (ISR)* and a transition from an *ISR* to an *OS task* is needed, then this transition shall take place at

The definition of ISR categories CAT1 and CAT2 is available in AUTOSAR General Requirements on Basic Software Modules [\[1\]](#page-11-2). For more information see also the Specifi-

A *BSW Module* that handles interrupts shall be delivered partially or completely as source code so that it can be compiled to use CAT1 or CAT2 interrupts. See also

Example: A *BSW Module* from MCAL layer is delivered as object code. The interrupt handler could be written as a pair of small stubs (a CAT1 stub and a CAT2 stub) that are delivered as source code. During the module integration the code is compiled as

To avoid too much complexity in the OS integration of *BSW Modules*, some restrictions

dThe *BSW Module* implementation is only allowed to use OS services according to the

47 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-46-1"></span>**[SWS\_BSW\_00182] The transition from ISR to OS task is restricted**

• In the case of *CAT2 ISR* this shall be at the latest in the *RTE*.

cation of RTE [\[8\]](#page-11-9), chapter "Interrupt decoupling and notification".

• In the case of *CAT1 ISR* this shall be at the latest in the *MCAL layer*.

*Upstream requirements:* [SRS\\_BSW\\_00427](#page-34-3)

*Upstream requirements:* [SRS\\_BSW\\_00164](#page-31-12)

the lowest level possible of the Basic Software:

routines.

c

[\[SWS\\_BSW\\_00043\]](#page-27-1).

following table:

necessary - the main handler is called.

<span id="page-46-0"></span>**7.1.16 Restricted OS functionality access**

in the usage of OS services are necessary.

*Upstream requirements:* [SRS\\_BSW\\_00429](#page-34-13)

See Table in [\[SWS\\_BSW\\_00257\]](#page-47-0).c

<span id="page-46-3"></span>**[SWS\_BSW\_00138] Restriction to usage of OS services**

**BSW Scheduler, BswM, CDD**

<span id="page-47-0"></span>**[SWS\_BSW\_00257]**

d

*Upstream requirements:* [SRS\\_BSW\\_00429](#page-34-13)

**OS Services RTE ,**

Activate Task <sup>√</sup> Terminate Task <sup>√</sup> Chain Task <sup>√</sup> Schedule <sup>√</sup> GetTaskID <sup>√</sup> GetTaskState <sup>√</sup>

DisableAllInterrupts <sup>√</sup> <sup>√</sup> EnableAllInterrupts <sup>√</sup> <sup>√</sup>

GetResource <sup>√</sup> <sup>√</sup> ReleaseResource <sup>√</sup> <sup>√</sup>

GetActiveApplicationMode <sup>√</sup> <sup>√</sup> StartOS <sup>√</sup> ShutdownOS <sup>√</sup>

StartScheduleTableRel <sup>√</sup> <sup>√</sup> StartScheduleTableAbs <sup>√</sup> <sup>√</sup> StartScheduleTableSynchron <sup>√</sup> <sup>√</sup> StopScheduleTable <sup>√</sup> <sup>√</sup> NextScheduleTable <sup>√</sup> <sup>√</sup>

SetScheduleTableAsync <sup>√</sup> <sup>√</sup>

IncrementCounter <sup>√</sup>

GetApplicationID <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup>

GetCounterValue <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> 5

48 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

SyncScheduleTable <sup>√</sup> <sup>√</sup> <sup>√</sup> GetScheduleTableStatus <sup>√</sup> <sup>√</sup> <sup>√</sup>

SetEvent <sup>√</sup> ClearEvent <sup>√</sup> GetEvent <sup>√</sup> WaitEvent <sup>√</sup> GetAlarmBase <sup>√</sup> GetAlarm <sup>√</sup> SetRelAlarm <sup>√</sup> SetAbsAlarm <sup>√</sup> CancelAlarm <sup>√</sup>

SuspendAllInterrupts <sup>√</sup> <sup>√</sup> ResumeAllInterrupts <sup>√</sup> <sup>√</sup> SuspendOSInterrupts <sup>√</sup> <sup>√</sup> ResumeOSInterrupts <sup>√</sup> <sup>√</sup>

AUTOSAR CP R24-11

**BSW Modules**

**EcuM MCAL StbM Other**

4 GetElapsedValue <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup>

GetCurrentApplicationID <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup>

GetCoreID <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup>

TerminateApplication <sup>√</sup> AllowAccess <sup>√</sup> GetApplicationState <sup>√</sup>

GetNumberOfActivatedCores <sup>√</sup>

ActivateTaskAsyn <sup>√</sup> SetEventAsyn <sup>√</sup>

c

**Note:**

the *Rte*.

ControlIdle <sup>√</sup> <sup>√</sup>

StartCore <sup>√</sup>

ShutdownAllCores <sup>√</sup>

GetSpinlock <sup>√</sup> <sup>√</sup> <sup>√</sup> ReleaseSpinlock <sup>√</sup> <sup>√</sup> <sup>√</sup> TryToGetSpinlock <sup>√</sup> <sup>√</sup> <sup>√</sup>

ReadPeripheral8 <sup>√</sup> <sup>√</sup> ReadPeripheral16 <sup>√</sup> <sup>√</sup> ReadPeripheral32 <sup>√</sup> <sup>√</sup> WritePeripheral8 <sup>√</sup> <sup>√</sup> WritePeripheral16 <sup>√</sup> <sup>√</sup> WritePeripheral32 <sup>√</sup> <sup>√</sup> ModifyPeripheral8 <sup>√</sup> <sup>√</sup> ModifyPeripheral16 <sup>√</sup> <sup>√</sup> ModifyPeripheral32 <sup>√</sup> <sup>√</sup> DisableInterruptSource <sup>√</sup> <sup>√</sup> EnableInterruptSource <sup>√</sup> <sup>√</sup> ClearPendingInterrupt <sup>√</sup> <sup>√</sup>

GetISRID <sup>√</sup> <sup>√</sup>

The according services are described in AUTOSAR OS.

CallTrustedFunction <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> CheckISRMemoryAccess <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> CheckTaskMemoryAccess <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> CheckObjectAccess <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> CheckObjectOwnership <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup> <sup>√</sup>

The table above does not contain the *IOC* services of the *OS* as they are only used by

49 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-49-0"></span>**7.1.17 Access to hardware registers**

*Upstream requirements:* [SRS\\_BSW\\_00451](#page-34-14)

is required for the following registers:

memory protection bits

ior and the techniques like:

interruption

c

**Note:**

Example:

or group not configured/enabled

the hardware does not allow reconfiguration.

<span id="page-49-1"></span>**[SWS\_BSW\_00179] Concurrent access to registers**

dAll *BSW modules* with direct access to hardware registers shall tolerate concurrent access to these registers from other modules, especially from Complex Drivers. This

• registers which are currently not used due to configuration reasons, e.g. channel

• common registers with fields or bits which are used widely, e.g. interrupt mask,

• Protecting the access to set of registers, which have to be modified together, from

• Memory mapped hardware registers in multi-master systems (multi-core systems, systems with DMA) are assumed to be manipulated by one master only • Memory mapped hardware registers are not assumed to be manipulated by the

non-maskable interrupt routines or non-maskable exception/trap routines

**[SWS\_BSW\_00188] Access to "write-once" registers** dIf a MCAL driver initializes "write-once" registers, then the driver shall offer configuration options to disable the

In MCU, there should be a switch to disable the call to Mcu\_InitClock(), if the clock set-up is performed during the start-up code, before AUTOSAR platform is started and

50 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

functionalities that have access those register, or have dependencies to them.c

*BSW modules* shall tolerate concurrent access to HW registers using defensive behav-

• Using atomic (non-interruptible) instructions for read-modify-write access

• Protecting the read-modify-write access from interruption

All AUTOSAR standard types and constants are placed and organized in the

Changing the microcontroller and or compiler shall only affect a limited number of files. Thus in AUTOSAR all integer type definitions of target and compiler specific scope are placed and organized in a single file, the *Platform Specific type header* (Platform\_

The usage of native C-data types (char, int, short, long) is in general not portable

dThe *BSW Module* shall not use native C data types. AUTOSAR Integer Data Types shall be used instead. These types are defined in the *Platform Specific Types Header*

The *Platform Specific Types Header* (Platform\_Types.h) is included through the

51 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR Standard Types Header (Std\_Types.h). See [\[SWS\\_BSW\\_00024\]](#page-26-0).

• includes the *Platform Specific Types Header* (Platform\_Types.h)

*AUTOSAR Standard Types Header* (Std\_Types.h). This header:

• defines E\_OK and E\_NOT\_OK symbols and their values

• defines STD\_ON and STD\_OFF symbols and their values

<span id="page-50-0"></span>**7.1.18 Data types**

<span id="page-50-1"></span>**7.1.18.1 AUTOSAR Standard Types**

• defines the type Std\_ReturnType

See also [\[SWS\\_BSW\\_00024\]](#page-26-0).

Types.h).

<span id="page-50-2"></span>**7.1.18.2 Platform Specific Types**

See also the *Specification of Platform Types* [\[13\]](#page-11-14).

**7.1.18.2.1 AUTOSAR Integer Data Types**

and reusable throughout different platforms.

(Platform\_Types.h)c

• Fixed size guaranteed:

<span id="page-50-3"></span>**[SWS\_BSW\_00120] Do not use native C data types** *Upstream requirements:* [SRS\\_BSW\\_00304,](#page-31-13) [SRS\\_BSW\\_00353](#page-32-11)

The following AUTOSAR Integer Data Types are available:

**Data type Range** uint8 0..255 uint16 0..65535 uint32 0..4294967295

sint8 -128..127 sint16 -32768..32767

**Data type Range** uint8\_least At least uint8 uint16\_least At least uint16 uint32\_least At least uint32 sint8\_least At least sint8 sint16\_least At least sint16 sint32\_least At least sint32

(e.g. for loop counters).

**7.1.18.2.2 Boolean type**

32 bit platform.

uint64 0..18446744073709551615

sint32 -2147483648..2147483647

defined in Platform\_Types.h should be used.

following values are also defined: TRUE, FALSE.

*Upstream requirements:* [SRS\\_BSW\\_00378](#page-33-6)

<span id="page-51-0"></span>**[SWS\_BSW\_00142] Allowed operations with boolean variables**

turn and test for equality, inequality and logical not with TRUE or FALSE.c

sint64 -9223372036854775808..9223372036854775807

for module internal use, not for API parameters)

• Minimum size guaranteed, best type is chosen for specific platform (only allowed

The data types with suffix \_least can be chosen if optimal performance is required

Example: Both uint8\_least and uint32\_least could be compiled as 32 bit on a

Hint: For integer variables without restricted value ranges the AUTOSAR integer types

For simple logical values, for their checks and for API return values the AUTOSAR type boolean, defined in Platform\_Types.h, can be used. For usage with this type, the

dThe only allowed operations with variables from type boolean are: assignment, re-

52 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

Compiler vendors that provide a boolean data type that cannot be disabled have to

The AUTOSAR architecture supports the execution of *BSW modules* functionality on multiple partitions, possibly running on different cores. If a module provides services

• the *RTE* transports the service call to the partition where the *BSW module* entity

• the *BSW module* entity receives the call on the partition where it has been called and handles its execution autonomously (new in Release 4.1). That means, it can execute the call on the same partition, forward it to another partition or do a combination of both - depending on the implementation strategy of the BSW

**[SWS\_BSW\_00190] Same API on each partition** dIf a *BSW module* entity shall be accessible from multiple partitions (e.g. multiple cores), then it shall provide the same

**[SWS\_BSW\_00191] Multi-core safety** dIf a *BSW module* entity shall be executable on multiple partitions (e.g. multiple cores), then the whole module entity code shall be

53 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

API on each partition where the module entity shall be accessible.c

change their compiler (i.e. make it ANSI C compliant).

<sup>7</sup> boolean Eep\_21\_LDExt\_Busy(void) {...}

<sup>3</sup> if (Eep\_21\_LDExt\_Busy() == FALSE) {...}

that shall execute the call is located, or

<span id="page-52-0"></span>**7.1.19 Distributed execution on multi-partitioned systems**

<sup>3</sup> /\* this automatically includes Platform\_Types.h: \*/

Example: API returns boolean value <sup>1</sup> /\* File Eep\_21\_LDExt.h: \*/

<sup>5</sup> #include "Std\_Types.h"

<sup>1</sup> /\* File: calling module \*/

on multiple partitions, then either

vendor.

*"concurrency safe"*.c

**Note:**

<sup>2</sup> ...

<sup>6</sup> ...

<sup>8</sup> ...

<sup>2</sup> ...

<sup>4</sup> ...

4

*"Concurrency safe"* refers to the overall design of the *BSW module* entity that shall be executable in multiple partitions on different cores in parallel. If, for example, the module code in different partitions accesses the same data, then the shared data shall

**[SWS\_BSW\_00192] Reentrant function code** dIf a *BSW module* entity is provided to *SWCs* and it shall be executable on multiple partitions (e.g. multiple cores), then the module entity's function code shall be implemented according to the level *"concurrency*

This allows the usage of the same entry point in the code for a module function called from different partitions. The partition specific handling of the module function shall

Particular errors are specified in Chapter 7 of the respective *BSW Module* specifica-

The following section forms the foundation for this. Above all, it specifies a classification scheme consisting of five error types that may occur in *BSW modules* during different

<span id="page-53-2"></span>**[SWS\_BSW\_00144] Error classification** dAll errors, which may be detected and/or

54 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

reported by a *BSW Module*, are classified by the following types:

• development errors [\[SRS\\_BSW\\_00337\]](#page-32-12)

• production errors [\[1,](#page-11-2) SRS\_BSW\_00458]

• extended production errors [\[1,](#page-11-2) SRS\_BSW\_00466]

• runtime errors [\[1,](#page-11-2) SRS\_BSW\_00452]

then be implemented by partition dependent branching within the module.

**Note:**

*safe"*.c

tions.

c

life cycles.

be protected by exclusive areas.

<span id="page-53-0"></span>**7.2 Error Handling**

<span id="page-53-1"></span>**7.2.1 Classification**

*Development errors*s are mainly specified as software bugs which occur during the software development process, cf. [\[SRS\\_BSW\\_00337\]](#page-32-12) for the detailed specification.

For instance, the attempt to use uninitialized software is a typical *development error*.

*Development errors* are reported to the *BSW module Det (Default Error Tracer)* through the interface Det\_ReportError, which also reflects the event-oriented character of this type. *Development errors* eventually happen and corresponding error monitors will

Although the specification document of the module *Det* does not specify any particular behavior or implementation, [\[SRS\\_BSW\\_00337\]](#page-32-12) requires that *development errors* behave like assertions. Their appearance will abort the normal control flow of execution

dThere is no defined order of *development error* checks, except that a check for unini-

The SWS shall list the development errors in its chapter 7 in accordance with the

**[SWS\_BSW\_00201]** *Development error* **type** d*Development error* values are of type

**[SWS\_BSW\_00203] API parameter checking** dIf the <Ma>DevErrorDetect switch is enabled API parameter checking is enabled. The detailed description of the detected errors can be found in chapter 7.2 and chapter 8 of the respective module SWS.c

55 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-54-0"></span>**7.2.2 Development errors**

immediately signal their occurrence.

by halting or resetting of the entire ECU.

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-32-12)

<span id="page-54-2"></span>**7.2.2.2 Documentation**

<span id="page-54-3"></span>**7.2.2.3 Configuration**

uint8.c

classification of [\[SRS\\_BSW\\_00337\]](#page-32-12).

<span id="page-54-4"></span>**[SWS\_BSW\_00255] Order of development error checks**

tialized module (<MIP>\_E\_UNINIT) shall be performed first.c

<span id="page-54-1"></span>**7.2.2.1 Synopsis**

<span id="page-55-0"></span>**[SWS\_BSW\_00042] Detection of** *Development errors*

figuration switch shall be that detection and reporting is disabled.c

dThe detection and reporting of *Development errors* shall be performed only if the configuration switch <Ma>DevErrorDetect is enabled. The default value of the con-

The detection of *development errors* is configurable. It enables extended debugging

Example: The EEPROM driver provides internal checking of API parameters which is only activated for the first software integration test (*"development build"*) and disabled

The implementation code is generated automatically by the supporting tool chain considering the configuration parameter for the detection of *Development errors*. If the detection is not configured, the generated code does not contain error detection and

The implementation code contains compiler switches, which implement the configura-

Note that for switching this configuration through compiler switches the standard types

The configuration parameter for detection of *Development errors* is listed in the Chapter

56 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<sup>2</sup> /\* Pre-compile configuration parameters for Network Manager \*/

<sup>5</sup> /\* To activate (STD\_ON) or deactivate (STD\_OFF) detection of \*/

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-32-12)

capabilities for the according *BSW Module*.

afterwards (*"deployment build"*).

reporting implementation.

tion of error detection:

<sup>1</sup> /\* File: Nm\_Cfg.h \*/

<sup>1</sup> /\* File: Nm.c \*/

<sup>4</sup> #include "Nm\_Cfg.h"

<sup>4</sup> /\* NM\_DEV\_ERROR\_DETECT \*/

<sup>6</sup> /\* development errors. \*/ <sup>7</sup> /\* Satisfies BSW\_SWS\_042. \*/

<sup>8</sup> #define NM\_DEV\_ERROR\_DETECT STD\_ON

<sup>2</sup> /\* Network Manager implementation \*/

<sup>6</sup> #if ( NM\_DEV\_ERROR\_DETECT == STD\_ON )

<sup>10</sup> #endif /\* NM\_DEV\_ERROR\_DETECT \*/

10 of the respective *BSW Module* specification.

<sup>8</sup> ... /\* development errors to be detected \*/

STD\_ON and STD\_OFF shall be used [\[SWS\\_BSW\\_00029\]](#page-39-1).

Example:

Example:

<sup>3</sup> ...

<sup>9</sup> ...

<sup>3</sup> ...

<sup>5</sup> ...

<sup>7</sup> ...

<sup>9</sup> ...

If the detection of *Development errors* is active, then API parameter checking is enabled [\[SWS\\_BSW\\_00049\]](#page-71-0). The detailed description of the detected errors can be

If the detection of *Development errors* is configured (see [\[SWS\\_BSW\\_00042\]](#page-55-0)) than

dThe *BSW Module* shall report detected *Development errors* to the *Default error tracer (Det)* using the service Det\_ReportError with its assigned module identifier (see

Note that the reported development error values must be of type uint8, in order to

See chapter [7.2.2](#page-54-0) - *Development errors* for more information about activation and deactivation of *Development error* detection. See the Specification of *Det* [\[14\]](#page-11-15) for

**[SWS\_BSW\_00243]** d*BSW Modules* with enabled *development error* detection shall raise the development error <MIP>\_E\_UNINIT when any function apart from the <Mip>\_GetVersionInfo, the <Mip>\_Init, and the *schedule functions* (see

*Runtime errors* occur during runtime of the ECU, and are caused by faults stemming from software or hardware issues. *Runtime errors* do not necessarily affect the overall

As examples, *runtime errors* can be caused by queue overflow in the memory stack or an API is called at the wrong time. Also, *runtime errors* could occur if thermal noise or particle radiation influences the functionality of hardware and so the functionality of the software connected with it. This could also mean that *runtime errors*s may heal, because the cause for the fault may disappear, again. For instance, a CAN controller HW could go off-line due to a bit-flip in its control registers, induced by particle radiation.

57 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

found in chapter 7 and chapter 8 of the according *BSW Module* specification.

<span id="page-56-3"></span>**[SWS\_BSW\_00045] Report detected** *Development errors* **to** *Det*

Appendix "List of Basic Software Modules") to identify itself.c

comply with the signature of Det\_ReportError.

more information about the service Det\_ReportError.

[\[SWS\\_BSW\\_00037\]](#page-43-4)) are called for an un-initialized *BSW Module*.c

<span id="page-56-0"></span>**7.2.2.4 Reporting**

<span id="page-56-1"></span>**7.2.3 Runtime errors**

<span id="page-56-2"></span>**7.2.3.1 Synopsis**

system behavior.

any detected error shall be reported:

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-32-12)

Like *development errors*, *runtime errors* are reported to the *BSW module Det*, in this particular case through the interface Det\_ReportRuntimeError. Just as *development errors*, *runtime errors* also eventually happen and cause the corresponding error

Unlike *development errors* however, *runtime errors* shall not cause assertions, i.e., the control flow of execution will continue. Instead of that, an occurrence of a *runtime error* triggers the execution of a corresponding error handler. This error handler may be implemented as callout within the *Det* by an integrator of a particular ECU and may only include the storage of the corresponding error event to a memory, a call to the

The *Det* module provides an optional callout interface to handle *runtime errors*. If it is configured, the service Det\_ReportRuntimeError shall call this callout function. Independent from any particular implementation, the service Det\_ReportRuntime

Monitors dedicated to detect *runtime errors* may stay in the deployment build (produc-

The SWS shall list the runtime errors in its chapter 7 in accordance with the classifica-

**[SWS\_BSW\_00219]** *Runtime error* **type** d*Runtime error* values are of type uint8.c

*Runtime errors* can not be switched off (like *development errors*) via a configuration

If the *Det* implements the handling of *runtime errors* by a callout function, then the particular callout function name of the *Det* must be configured by DetReportRuntime

**[SWS\_BSW\_00222] Report detected** *Runtime errors* **to** *Det* dThe *BSW Module* shall report detected *runtime errors* to the *Default error tracer (Det)* using the service

58 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

monitors to signal their occurrence immediately.

Error always returns E\_OK to its caller.

tion code).

<span id="page-57-0"></span>**7.2.3.2 Documentation**

<span id="page-57-1"></span>**7.2.3.3 Configuration**

<span id="page-57-2"></span>**7.2.3.4 Reporting**

ErrorCallout [\[14,](#page-11-15) ECUC\_Det\_00010].

Any detected *runtime error* shall be reported:

Det\_ReportRuntimeErrors.c

parameter.

tion of [\[1,](#page-11-2) SRS\_BSW\_00452].

module *Dem* or the execution of short and reasonable actions.

Note that the reported *runtime error* values must be of type uint8, in order to comply

See chapter [7.2.3](#page-56-1) *Runtime errors* activation and deactivation of *Development error* detection. See the Specification of *Det* [\[14\]](#page-11-15) for more information about the service

According to [\[1,](#page-11-2) SRS\_BSW\_00458] *production errors* are caused by any hardware problems, e.g., aging, deterioration, total hardware failure, bad production quality, incorrect assembly, etc. These hardware problems qualify for being production errors, if

• The error leads to an increase of emissions and must be detected to fulfill appli-

• The error requests limp-home reactions, e.g., to prevent further damage to the

In addition, [\[1,](#page-11-2) SRS\_BSW\_00458] and [\[1,](#page-11-2) SRS\_BSW\_00472] require to avoid duplicate *production errors* which have the same root cause as failure. This means in first place that the specification of particular *production errors* need some wider scope than

A particular *production error* is reported to the module *Dem* and may utilize all available features of it. In general, any 'fail' of a corresponding error monitor will lead to an entry

It is generally possible to combine distinct options of the *Dem* for a single *production error*. Thus, a particular *production error* may lead to an entry in the primary event memory and may trigger a dedicated callout routine that utilizes its states for deduced

*Extended production errors* indicate, like production errors, hardware problems or mis-

Unlike *production errors*, however, *extended production errors* are not *first-class citizens* which means either that they do not meet any criteria of [\[1,](#page-11-2) SRS\_BSW\_00458]

59 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

• The error limits the capability of any other OBD relevant diagnostic monitor.

• The garage shall be pointed to the failed component for repair actions.

only the one of a specific *BSW module* (see DemComponent in Dem [\[15\]](#page-11-16)).

with the signature of Det\_ReportRuntimeError.

<span id="page-58-0"></span>**7.2.4 Extended production errors and production errors**

hardware or customer perceivable properties.

into the primary event memory, a 'pass' may revoke this entry.

<span id="page-58-2"></span>**7.2.4.2 Synopsis Extended production errors**

behavior of the environment (cf. [\[1,](#page-11-2) SRS\_BSW\_00466]).

at least one of the following criteria is met (cf. [\[1,](#page-11-2) SRS\_BSW\_00458]):

Det\_ReportRuntimeError.

cable regulations.

actions, at the same time.

<span id="page-58-1"></span>**7.2.4.1 Synopsis Production errors**

or that the error points to the same root cause as an already defined production error

• to gain more information about the real cause of a corresponding production error

• to come to *deduced entries into the event memories* as a result of the combination

However, the appearance of a 'fail' state of a specific *extended production error* must not lead to an immediate entry into the primary event memory. Thus, *extended production errors* may utilze all features of the *Dem*, except the one to bind an error to an

It may be good practice to attach *extended production errors* to callback routines. It is then the responsibility of an ECU integrator to provide reasonable implementations. In this respect, the integrator still has every freedom, even to trigger an entry into the

**[SWS\_BSW\_00204] Documentation of** *(extended) production errors* dFor each *production error* and *extended production error*, appropriate documentation shall be

**[SWS\_BSW\_00205] Detection of** *(extended) production errors* dThe detection of *production code errors* and *extended production errors* cannot be switched off, unless the Module SWS describes configuration parameters or other conditions, which define

Event IDs of *(extended) production errors* are provided as symbolic name values by

60 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

In this spirit, *extended production errors* may be utilized:

entry of the primary event memory directly.

provided according to the AUTOSAR SWS template.c

the activation of certain *(extended) production errors*.c

of various information representing a certain ECU state

*Extended production errors* are also reported to the module *Dem*.

[\[1,](#page-11-2) SRS\_BSW\_00472].

primary event memory.

<span id="page-59-0"></span>**7.2.4.3 Documentation**

<span id="page-59-1"></span>**7.2.4.4 Configuration**

<span id="page-59-2"></span>**7.2.4.5 Reporting**

*Dem* through Dem.h.

The EventId symbols of *production errors* are the short name of the ServiceNeeds of the *BSW module* (through the *Dem* ECUC) prefixed with DemConf\_DemEventPa-

<span id="page-60-2"></span>**[SWS\_BSW\_00143] Values for Event IDs of** *production errors* **and** *extended pro-*

dValues for *Event IDs* of *(extended) production errors* are assigned externally by the

For reporting *production errors* and *extended production errors*, the *Dem* interface

<span id="page-60-0"></span>**[SWS\_BSW\_00046] Report** *production errors* **and** *extended production errors* **to**

dThe *BSW Module* shall report all detected *production errors* and *extended production errors* to the *Diagnostic Event Manager (Dem)* using the service Dem\_SetEventStatus if this specific *production error* or *extended production error* has been configured

*Note that the configuration of production errors and extended production errors is op-*

dFor reporting an *(extended) production error* state the following BSW specific interface

If an error event occurred EventStatus shall be equal to: 'DEM\_EVENT\_STATUS\_

If an error event is not detected with sufficient precision and requires maturing by predebouncing EventStatus shall be equal to: 'DEM\_EVENT\_STATUS\_PREFAILED'.

If the *BSW modules* has explicitly detected that the error is not present EventStatus

61 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

See **TPS\_ECUC\_02108** from *AUTOSAR Specification of ECU Configuration* [\[10\]](#page-11-11).

rameter\_.

*Dem*

*duction errors* **are imported**

*Upstream requirements:* [SRS\\_BSW\\_00409](#page-33-2)

*Upstream requirements:* [SRS\\_BSW\\_00339](#page-32-13)

*tional in the ECU Configuration of the BSW Modules.*

<span id="page-60-1"></span>**[SWS\_BSW\_00066] Report EventStatus to** *Dem*

Std\_ReturnType Dem\_SetEventStatus ( Dem\_EventIdType EventId,

shall be equal to: 'DEM\_EVENT\_STATUS\_PASSED'.

Dem\_EventStatusType EventStatus

*Upstream requirements:* [SRS\\_BSW\\_00339](#page-32-13)

configuration of the *Dem* module.c

Dem\_SetEventStatus is used:

for this *BSW Module*.c

of *Dem* shall be called:

)

FAILED'.

If a failure free detection is not possible with sufficient precision and requires further maturing by pre-debouncing EventStatus shall be equal to: 'DEM\_EVENT\_STATUS\_

If a check is not possible (e.g., requires specific operating mode), no result shall be

The return value of Dem\_SetEventStatus shall be ignored by the BSW modules.

The error state information could be reported either by a state change or when the state is checked (event or cyclic) depending upon the configuration of the error event.

Pre-de-bouncing is handled inside the *Diagnostic event manager* using AUTOSAR pre-

The callback service <Mip>\_DemInitMonitorFor<EventName> is principally specified by the specification [SWS\_Dem\_00256] within Section 8.4.3.1.1 of the specification document for the module *Diagnostic Event Manager (Dem)* [\[15\]](#page-11-16). This document only specifies extensions which matter for the correct functionality of error monitors.

**[SWS\_BSW\_00206]** dOnly event-based error monitors shall implement the callback

The *BSW module Dem* calls an implemented callback service <Mip>\_DemInitMonitorFor<EventName> to trigger the re-initialization of an event-based error monitor depending on the EnableConditions or ControlDTCSettings. The re-

**[SWS\_BSW\_00207]** dOn each trigger of the callback service <Mip>\_DemInitMonitorFor<EventName>, the particular *BSW module* shall re-initialize the monitor functionality and report a new error status to the *BSW module Dem* immediately, if the error

**[SWS\_BSW\_00208]** dIf a particular *BSW module* implements a callback service <Mip>\_DemInitMonitorFor<EventName>, then the BSWMD shall specify a cor-

62 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

initialization reason is passed by the parameter InitMonitorReason.

status could be evaluated anytime, otherwise at the next opportunity.c

PREPASSED'.

Checks are not required to be cyclic.

defined generic signal de-bouncing algorithms.

service <Mip>\_DemInitMonitorFor<EventName>.c

reported.c

**Note:**

**Note:**

**Note:**

responding ServiceNeeds.c

<span id="page-62-0"></span>**7.2.4.6 Example use case: Error is detected and notified**

the *Diagnostic event manager*.

<span id="page-62-2"></span>**7.2.5.1 Implementation specific errors**

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-32-12)

tended by implementation specific errors.c

<span id="page-62-3"></span>**7.2.5.2 Handling of Symbolic Name Values**

<span id="page-62-4"></span>**[SWS\_BSW\_00073] Implementation specific errors**

<span id="page-62-1"></span>**7.2.5 Specific topics**

ECUC\_02108].

**Figure 7.1**

The timer function shall be provided (in this example) in the pre-de-bouncing library of

dIf the *BSW Module* implementation defines additional errors, then these shall be described in the *BSW module* documentation. The error classification table shall be ex-

**[SWS\_BSW\_00200] Symbolic Name values** dSymbolic Name Values shall be im-

Symbolic Name Values in the implementation are using the short name of the Container in the ECUC prefixed with <ModuleAbbreviation>Conf\_ (of the producing module) and the short name of the EcucParamConfContainerDef container [TPS\_

63 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

ported through the header of the *BSW module* that provides the value.c

Example: For production errors, which are provided by the *Dem*, and are configured as DemEventParameter within the ECUC of the Dem, the #define provided through

The following two code integration examples show the utilization of a production code event ID (14) and its symbol (DemConf\_DemEventParameter\_EEP\_21\_LDEXT\_E\_

#define DemConf\_DemEventParameter\_EEP\_21\_LDEXT\_E\_COM\_FAILURE ((

DemConf\_DemEventParameter\_EEP\_21\_LDEXT\_E\_COM\_FAILURE,

#define DemConf\_DemEventParameter\_EEP\_21\_LDEXT\_E\_COM\_FAILURE ((

DemConf\_DemEventParameter\_EEP\_21\_LDEXT\_E\_COM\_FAILURE;

Dem.h is DemConf\_DemEventParameter\_<short-name>.

/\* DEM specifies the production code error ID: \*/

/\* DEM specifies the production code error ID: \*/

This file needs to be compiled and linked with the

const Dem\_EventIdType Eep\_21\_LDExt\_E\_Com\_Failure =

This file needs to be compiled and linked with the

This file is delivered as object file. \*/

DEM\_EVENT\_STATUS\_PREFAILED);

extern const Dem\_EventIdType Eep\_21\_LDExt\_E\_Com\_Failure;

(void)Dem\_SetEventStatus ( Eep\_21\_LDExt\_E\_Com\_Failure,

64 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

COM\_FAILURE) for the module *Eep*:

/\* File: Dem\_Cfg.h \*/

...

...

...

...

...

...

...

...

...

• Example for **source code integration**:

DEM\_EVENT\_STATUS\_PREFAILED);

• Example for **object code integration**:

Dem\_EventIdType) 14u)

#include "Eep\_21\_LDExt\_Lcfg.h"

/\* File: Eep\_21\_LDExt\_Lcfg.h

object code delivery: \*/

/\* File: Eep\_21\_LDExt.c

#include "Eep\_21\_LDExt\_Lcfg.h"

#include "Dem.h"

 /\* File: Eep\_21\_LDExt\_Lcfg.c Link-time configuration source

object code delivery: \*/

#include "Dem.h"

Dem\_EventIdType) 14u)

/\* File: Eep\_21\_LDExt.c \*/

(void)Dem\_SetEventStatus (

/\* File: Dem\_Cfg.h \*/

#include "Dem.h"

Onboard *security events* are reported by security related *BSW modules* or *SWCs* as defined in *Requirements on Intrusion Detection System* [\[16\]](#page-11-17). They shall be reported to

Events are regarded as *security events*, if at least one of the following criteria are met:

• The event indicates a successful execution of a security related function which shall be captured for later analysis. An example of such an event is the successful

• The event indicates a failed security check which shall be recorded for later analysis. An example for such an event is the failed MAC verification of a secured

dFor each *security event*, appropriate documentation shall be provided according to

dThe *BSW module* shall provide a configuration switch to enable reporting of *security events* from the *BSW module* to the *IdsM*. The switch shall be located in the General

65 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-64-5"></span>**[SWS\_BSW\_00250] Enabling and disabling reporting of** *security events*

Shortname: <ModuleName>EnableSecurityEventReporting

<span id="page-64-0"></span>**7.3 Security events**

the *Intrusion Detection System Manager (IdsM)*.

<span id="page-64-4"></span>**[SWS\_BSW\_00244] Documentation of** *security events*

installation of a certificate.

*Upstream requirements:* [SRS\\_BSW\\_00488](#page-34-15)

*Upstream requirements:* [SRS\\_BSW\\_00489](#page-34-16)

Longname: Enable Security Event Reporting

The default setting of the switch shall be Off.c

the AUTOSAR SWS template.c

<span id="page-64-1"></span>**7.3.1 Synopsis**

PDU.

<span id="page-64-2"></span>**7.3.2 Documentation**

<span id="page-64-3"></span>**7.3.3 Configuration**

container of the module.

*Event IDs* of *security events* are provided as symbolic name values by *IdsM* through

The EventId symbols of *security events* are the short name of the SwcServiceDependency of the *BSW module* (through the *IdsM* ECUC) prefixed with IdsMConf\_

See **TPS\_ECUC\_02108** (*AUTOSAR Specification of ECU Configuration* [\[10\]](#page-11-11) **"2.4.5.2**

dValues for *Event IDs* of *security events* are assigned externally by the configuration of

dThe *BSW Module* shall report the detected security events to the *Intrusion Detection System Manager (IdsM)* using the service IdsM\_SetSecurityEvent if this specific

*Note that the configuration of security events is optional in the ECU Configuration of*

dFor reporting *security events* with additional context data the following BSW specific

66 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-65-3"></span>**[SWS\_BSW\_00251] Values for** *Event IDs* **of** *security events* **are imported**

<span id="page-65-0"></span>**7.3.4 Reporting**

IdsM.h.

IdsMEvent\_.

the *IdsM* module.c

*the BSW Modules.*

c

.c

**Representation of Symbolic Names"**).

*Upstream requirements:* [SRS\\_BSW\\_00493](#page-35-0)

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_BSW\\_00489](#page-34-16)

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_BSW\\_00491](#page-35-1)

interface of *IdsM* shall be called:

<span id="page-65-1"></span>**[SWS\_BSW\_00252] Report** *security events* **to** *IdsM*

*security event* has been configured for this *BSW Module*. Std\_ReturnType IdsM\_SetSecurityEvent (

IdsM\_SecurityEventIdType securityEventId)

<span id="page-65-2"></span>**[SWS\_BSW\_00253] Report** *security event* **context data to** *IdsM*

IdsM\_SecurityEventIdType securityEventId,

IdsM\_SetSecurityEventWithContextData (

const uint8\* contextData, uint16 contextDataSize)

<span id="page-66-1"></span>**[SWS\_BSW\_00258] Report** *security events* **to** *IdsM*

void IdsM\_ReportSecurityEvent (

const uint8\* contextData, uint16 contextDataSize, uint16 contextDataVersion,

DataItem) contained in the *meta data* of a certain *PDU*.

*meta data* items to be densely packed within the *meta data* array.c

specific *security event* has been configured for this *BSW Module*.

IdsM\_SecurityEventIdType securityEventId,

const IdsM\_TimestampDataType\* timestamp

dThe *BSW Module* shall report the detected security events to the *Intrusion Detection System Manager (IdsM)* using the service IdsM\_ReportSecurityEvent if this

*Meta data* of *PDU*s is supported by a large number of modules of the communication stack. It serves to transport information through the layers, that is in general abstracted by the layered architecture. The first supported *meta data* was the CAN ID of *PDU*s

The *meta data* is transported by the PduInfoType structure via a separate pointer to a byte array alongside the length of and a pointer to the payload of the *PDU*. The content of the *meta data* is defined by the *EcuC* description of the global *PDU* (/EcuC/ EcucConfigSet/EcucPduCollection/Pdu), which gives types (MetaDataItem Type), lengths (MetaDataItemLength) and the ordering of meta data items (Meta

**[SWS\_BSW\_00239] Order and Position of** *Meta Data* **Items** dThe sequence and position of *meta data* items within the byte array containing the meta data is given by the configuration of the meta data items and their length (MetaDataItemLength) in the *EcuC*. The ordering by length (MetaDataItemLength) ensures that no padding is required within the *meta data* (i.e., between different *meta data* items) allowing the

A *PDU* has always an originating (producing) module, and a final (consuming) module, and possibly a number of intermediate (forwarding) modules. The layout of the meta data is fixed for a *PDU*. Therefore the originating module allocates the space for the complete *meta data* (i.e., for all *meta data* items), but each module along the chain of modules accessing the same *PDU* will only access the *meta data* items known to

67 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Upstream requirements:* [SRS\\_BSW\\_00489](#page-34-16)

uint16 count,

<span id="page-66-0"></span>**7.4 Meta Data Handling**

related to *CanIf*.

them.

c

**[SWS\_BSW\_00240] Allocation of** *Meta Data* dThe first module that references a global *PDU* (/EcuC/EcucConfigSet/EcucPduCollection/Pdu) in a certain direction (the producing module) assembles the data of the *PDU*. It shall allocate space for the entire *meta data* defined for the *PDU*, even when it supports only a subset of the contained *meta data* items. Only the known subset of *meta data* items shall be

For example, *meta data* might by created by the *CanIf* as a CAN ID attached to an N-PDU. This meta data is then consumed by the *CanTp*, which creates a SOURCE\_ ADDRESS\_16, a TARGET\_ADDRESS\_16, and an ADDRESS\_EXTENSION\_8 from the CAN ID, and attaches them to an N-SDU, which is then forwarded (untouched) by the *PduR* and consumed by the *DCM*. When (due to wrong configuration) an ETHER-NET\_MAC\_64 was attached to the N-PDU, it would have been allocated by the *CanIf*,

**[SWS\_BSW\_00241] Alignment of** *Meta Data* dTo be able to access *meta data* items by casting to the proper base type (according to MetaDataItemType), the whole *meta data* array allocated by the producing module needs to be aligned according to

For example, the *meta data* array for *meta data* consisting of *meta data* items of type SOURCE\_ADDRESS\_16, ADDRESS\_EXTENSION\_8, and ETHERNET\_

**[SWS\_BSW\_00242] Access to** *Meta Data* dEach module that references a global *PDU* including *meta data* shall only access (read and/or write) the *meta data* items

<span id="page-67-0"></span>**7.5 Debugging, Tracing, and Profiling Support of BasicSoftware-**

To fulfill the objective of ARTI (AUTOSAR Run-Time Interface) some additional requirements on debugging and tracing for BSW modules are defined in [\[17\]](#page-12-0), such as: *"[RS\_Arti\_00042] AUTOSAR shall support tracing of entries and exits of BSW*

68 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

that it knows. Unknown *meta data* items shall be left untouched.c

the most stringent alignment requirements of all the contained *meta data* items.c

initialized by the producing module.c

MAC\_64 has to be 64 bit aligned.

**Components**

*modules"*.

but neither initialized by *CanIf*, nor accessed by *CanTp*.

A list with imported types and the according included header files is specified in chapter 8 of the according *BSW Module* specification. Imported type definitions are defined

*Module Available via Imported Type*

... ... ...

<span id="page-68-3"></span>**[SWS\_BSW\_00146] Naming conventions for data types**

Module name Name of the imported type1

Another Module name Header which defines this type. Name of the imported type.

Header which defines these types.

dAll data types defined by the *BSW Module*, except ConfigType, shall be labelled ac-

Where <Ma> is the *Module abbreviation* ([\[SWS\\_BSW\\_00101\]](#page-14-3)) and <Tn> is the *Type*

Note that Basic AUTOSAR types [\[SRS\\_BSW\\_00304\]](#page-31-13) do not need to support the nam-

The *BSW Module* type definitions are specified in chapter 8 of the according *BSW*

69 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Module* specification. Type definitions are defined using the following template:

<span id="page-68-0"></span>**8 API specification**

<span id="page-68-1"></span>**8.1 Imported types**

using the following template:

<span id="page-68-2"></span>**8.2 Type definitions**

<Ma>\_<Tn>Type

Examples:

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-31-14)

*name*, which shall be written in *camel case*.c

ing convention defined in [\[SWS\\_BSW\\_00146\]](#page-68-3).

cording to the following convention:

• Eep\_LengthType

• Dio\_SignalType

• Nm\_StateType

AUTOSAR CP R24-11

Name of the imported type2

...

*Type:* Allowed entries: 'enumeration', 'structure', 'reference to' (pointer) a type, allowed

To avoid double and inconsistent definition of data types in both *BSW Module* and Software Components, common data types are defined in *RTE Types* header files.

The types from the service interface chapter are provided by *Rte*, and other module

<span id="page-69-0"></span>**[SWS\_BSW\_00147] Definition of data types used in** *Standardized Interfaces* **and**

dData types used in *Standardized Interface* and *Standardized AUTOSAR Interface*

70 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Range:* Range of legal values Meanings, units, etc..

*Description:* Informal description of the use of this type.

shall only be defined in *RTE Types* header file (Rte\_Type.h).c

*Constants of this type: (optional)* Predefined names of this type. *Available via:* Header which defines this type.

AUTOSAR integer data types (SRS\_BSW\_00304)

**[SWS\_BSW\_00209]** d

c

*Name:* Name of type

See also [\[SWS\\_BSW\\_00023\]](#page-25-2).

types are provided by the module itself.

*Standardized AUTOSAR Interfaces Upstream requirements:* [SRS\\_BSW\\_00447](#page-34-6)

<span id="page-70-0"></span>**8.3 Function definitions**

<span id="page-70-1"></span>**8.3.1 General specification on API functions**

*Reentrancy:* Reentrant / Non Reentrant

*Description:* Short description of the API call

Reentrancy terms and definitions:

implementer of the callout code.

a multi-partitioned system.

possible on single core systems.

The following reentrancy techniques are suggested:

• Guard static and global variables using blocking mechanisms

• Avoid use of static and global variables

*Service name:* Name of API call

The function definitions for this module are specified in chapter 8 of the according *BSW*

*Service ID [hex]:* This is the ID of service. Numbering starts for each BSW Module at 0x00. This ID

*Sync/Async:* Behavior of this service. One of these values: "Synchronous" or "Asynchronous" or "Depends on configuration"

• **Concurrency safe:** Unlimited concurrent execution of this interface is possible,

• **Reentrant:** Pseudo-concurrent execution (i.e. preemption) of this interface is

• **Conditionally reentrant:** Concurrent execution of this interface may be possible

under certain conditions. These conditions are part of API specification.

From module perspective the reentrancy attribute of APIs and callbacks means *provided reentrancy*, i.e. it is a requirement for the implementer of the module. For callouts however it is understood as *required reentrancy*, which has to be satisfied by the

Please note that the implementation of a module entity shall be *concurrency safe* whenever its implemented entry is reentrant **and** the function is supposed to be executed on

71 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Parameters (in):* Parameter 1 Description of parameter 1

*Parameters (inout):* Parameter 3 Description of parameter 3 *Parameters (out):* Parameter 4 Description of parameter 4 *Return value:* Range of legal values Description and the circumstances

including preemption and parallel execution on multi core systems.

• **Not reentrant:** Concurrent execution of this interface is not possible.

*Available via:* Header which makes the prototype of the API available.

is used as parameter for the error report API of Default Error Tracer

Parameter 2 Description of parameter 2

*Module* specification. These functions are defined using the following template:

*Syntax:* Syntax of call including return type and parameters.

AUTOSAR CP R24-11

under which that value is returned, and the values of configuration attributes in which the value can be returned

The *Available via* field in the given API (or type) table shall either contain the header file which provides the prototype (or type). If the header depends on conditions or configuration parameters then this information should be given. Goal should be that the reader of the table understands how to get the required information (API prototype,

To avoid name clashes, all modules API functions have unique names. The *Module implementation prefix* is part of API functions name, what also eases the code reading,

Note that the *Module implementation prefix* includes additional information from *BSW Module* provider in case of BSW Driver modules. This information is also part of the

<span id="page-71-1"></span>**[SWS\_BSW\_00186] Input Pointer Parameters** dAll input parameters which are

dIf the detection of *Development errors* is active for this *BSW Module* (see [\[SWS\\_BSW\\_00042\]](#page-55-0)), then parameter checking for all API services shall be enabled.c

Details about API parameter checking and which results to a development error (e.g. NULL\_PTR) and which to a runtime error (e.g. PduId range) are available in the ac-

**[SWS\_BSW\_00212] NULL pointer checking** dIf the detection of development errors is active for this *BSW Modul*e (see [\[SWS\\_BSW\\_00042\]](#page-55-0)), then pointer parameters shall be checked against NULL\_PTR unless NULL\_PTR is explicitly allowed as a valid pointer

72 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

• Use dynamic stack variables

as every API shows to which module it belongs.

For instance, the following API names are defined:

• Eep\_21\_LDExt\_Init() /\* BSW Driver API \*/

passed as pointers shall use the type qualifier "const".c

Std\_ReturnType <Mip>\_DoWithInputBuffer (

<span id="page-71-0"></span>**[SWS\_BSW\_00049] Implement API parameter checking** *Upstream requirements:* [SRS\\_BSW\\_00323,](#page-32-14) [SRS\\_BSW\\_00414](#page-33-7)

Std\_ReturnType <Mip>\_DoWithInputBuffer (void\* Buffer)

modules API names [\[SWS\\_BSW\\_00102\]](#page-14-4).

• Can\_21\_Ext\_TransmitFrame()

• Com\_DeInit()

For example:

Shall be changed to

const void\* Buffer)

cording *BSW Module* specifications.

type).

address value in the API parameter specification. The same also applies in case a structure address is passed for the structure's field(s).If such a violation is detected a

Examples for legal NULL\_PTR parameters are the configuration pointers for precompile variants in the <Mip>\_Init functions, PduInfoPtr->SduDataPtr in Copy RxData and CopyTxData with SduLength set to zero, or the RetryInfoPtr in Copy

The *BSW Module* API is further specified in chapter 8 of the according *BSW Module*

When the *BSW Module* needs to initialize variables and hardware resources, this is done in a separate *Initialization function*. This section contains general requirements

The *Initialization function* API name follows [\[1,](#page-11-2) SRS\_BSW\_00310] and has Init as

Not all *BSW Module* have an Initialization function. Refer to chapter 7 and 8 of the

To protect the system against faulty initialization of the ECU or parts of the BSW, the

dOnly the *ECU State Manager* and *Basic Software Mode Manager* are allowed to call

The Initialization function is responsible to set the selection of configuration parameters for the module. This selection is passed as argument to the function by *ECU State Manager (EcuM)* or by the *Basic Software Mode Manager (BswM)*. See also

73 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

valid for all module specific implementations of an *Initialization function* service.

development error shall be raised.c

TxData if retry is not supported.

<span id="page-72-0"></span>**8.3.2 Initialization function**

specification.

*Service name*.

• CanIf\_Init()

Initialization functions.c

[\[SWS\\_BSW\\_00050\]](#page-73-1).

• Eep\_21\_LDExt\_Init()

according *BSW Module* specification for further details.

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-31-15) [SRS\\_BSW\\_00467](#page-34-17)

usage of the *Initialization function* of a *BSW Module* is restricted.

<span id="page-72-1"></span>**[SWS\_BSW\_00150] Call to** *Initialization functions* **is restricted**

Examples:

<span id="page-73-1"></span>**[SWS\_BSW\_00050] Check parameters passed to** *Initialization functions Upstream requirements:* [SRS\\_BSW\\_00414,](#page-33-7) [SRS\\_BSW\\_00400,](#page-33-8) [SRS\\_BSW\\_00438](#page-34-18)

ues.ImplementationConfigVariant is VariantPostBuild)

a valid pointer (different from NULL\_PTR) if either:

Values.postBuildVariantUsed is true).

ditional information about this error - for instance, the Error ID.

<span id="page-73-2"></span>**[SWS\_BSW\_00071] Module state after** *Initialization function*

or

*tion*.c

**Note:**

always possible.c

<span id="page-73-0"></span>**8.3.3 De-Initialization function**

*Default Error Tracer (Det)*.c

*Upstream requirements:* [SRS\\_BSW\\_00450](#page-34-12)

This is used for *Development errors* detection

dIf the parameter checking for the *Initialization function* is enabled [\[SWS\\_BSW\\_00049\]](#page-71-0), the *Configuration pointer* argument shall be checked. The *Initialization function* needs

• The configuration can be loaded (EcucModuleConfigurationVal-

• Different configuration sets can be selected (EcucModuleConfiguration

If these conditions are not satisfied and *development error* checking is enabled, a *Development error* with type "Invalid configuration set selection" shall be reported to

See chapter 7, *Error classification*, of the according *BSW Module* specification for ad-

dThe state of a *BSW Module* shall be set accordingly at the end of *Initialization func-*

**[SWS\_BSW\_00230] Call to** *Initialization functions* dAfter a reset/reboot the module *initialization function* shall be called before any other module function. There are some module specific exceptions, e.g. pre-Init in *Dem* or <Mip>\_GetVerisonInfo() is

**[SWS\_BSW\_00231] Multiple calls to** *Initialization functions* dThe module *initialization function* shall not be called more than one time. The *initialization function* shall be called only after a reset/reboot or after a call of the modules *De-Initialization function*.c

When the *BSW Module* needs to perform functionality during ECU shutdown, change to sleep and similar phases, this is in general done in a separate *De-initialization func-*

74 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*tion*. This section contains general requirements valid for all module specific imple-

The *De-initialization* function API name follows [\[1,](#page-11-2) SRS\_BSW\_00310] and has DeInit

The AUTOSAR *COM* modules function Com\_DeInit() stops all started *I-PDU*

To protect the system against faulty de-initialization of the ECU or parts of the BSW,

dOnly the *ECU State Manager* and *Basic Software Mode Manager* are allowed to call

dThe state of a *BSW Module* shall be set accordingly at the beginning of the *De-*

**[SWS\_BSW\_00232] Call to** *De-Initialization functions* dThe module *De-Initialization function* shall be called only if the module was initialized before (initialization function

**[SWS\_BSW\_00233] Multiple calls to** *De-Initialization functions* dThe module *De-Initialization function* shall not be called more than one time after the module initializa-

Not all *BSW Module* have a *De-Initialization function*. Refer to chapter 7 and 8 of the

This section contains general requirements valid for all module specific implementa-

75 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

the usage of the *De-Initialization function* of a *BSW Module* is restricted.

<span id="page-74-2"></span>**[SWS\_BSW\_00152] Call to** *De-Initialization* **functions is restricted**

<span id="page-74-1"></span>**[SWS\_BSW\_00072] Module state after** *De-Initialization function*

mentations of a *De-initialization function* service.

*Upstream requirements:* [SRS\\_BSW\\_00467](#page-34-17)

*Upstream requirements:* [SRS\\_BSW\\_00450](#page-34-12)

This is used for *Development errors* detection

according *BSW Module* specification for further details.

*De-Initialization functions*.c

*Initialization function*.c

**Note:**

was called).c

tion function was called.c

<span id="page-74-0"></span>**8.3.4 Get Version Information**

tions of the *Get Version Information* service.

as *Service name*.

Example:

groups.

<span id="page-75-1"></span>**[SWS\_BSW\_00064] Execution behavior of** *Get Version Information*

<span id="page-75-0"></span>**[SWS\_BSW\_00052] Return result from** *Get Version Information*

Note that the parameter name is part of each BSW Module specification.

imported from *Standard Types header* (Std\_Types.h).c

d*Get Version Information* function shall be executed synchronously to its call and shall

d*Get Version Information* function shall have only one parameter. This parameter shall return the version information of this *BSW Module* with type Std\_VersionInfoType,

The returned version information has type Std\_VersionInfoType, which includes *Published information* from this module (see also [\[SWS\\_BSW\\_00059\]](#page-91-0) and *AUTOSAR*

<span id="page-75-2"></span>**[SWS\_BSW\_00051] Configuration parameter for enabling** *Get Version Informa-*

dThe availability of the *Get Version Information API* is configurable at *Pre-compile time* for every single *BSW Module*. The configuration parameter name shall be formed in

<sup>3</sup> #define EEP\_21\_LDEXT\_VERSION\_INFO\_API STD\_ON /\* API is enabled \*/

For switching this configuration, the standard types STD\_ON and STD\_OFF shall be

If source code for both caller and callee of *Get Version Information* service are available, the *Implementation source* of the *BSW Module* may realize <Mip>\_GetVersion

76 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-33-9)

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-33-9)

*Specification of Standard Types* [\[13\]](#page-11-14)):

• Vendor specific version number

*Upstream requirements:* [SRS\\_BSW\\_00411](#page-33-10)

<sup>1</sup> /\* File: Eep\_21\_LDExt\_Cfg.h \*/

Info as a macro, defined in its *Implementation header* file.

be reentrant.c

• Vendor Id

• Module Id

*tion* **service**

Example:

2

**Notes:**

the following way:

<Ma>VersionInfoApic

used [\[SWS\\_BSW\\_00029\]](#page-39-1).

If <Mip>\_GetVersionInfo is provided as a macro and a function is required, the

**[SWS\_BSW\_00236] Default configuration value of** *Get Version Information* dThe availability of an *API* to *Get Version Information* from a *BSW Module* shall be configurable and the default value of the configuration shall be that this *API* is not available.c

<span id="page-76-3"></span>**[SWS\_BSW\_00164] No restriction to** *Get Version Information* **calling context**

dIt shall be possible to call *Get Version Information* function at any time (e.g. before

• The configuration of *Published information* [\[SWS\\_BSW\\_00059\]](#page-91-0) of this *BSW Mod-*

Please refer to the according *BSW Module* specification for further implementation

<span id="page-76-4"></span>**[SWS\_BSW\_00180] Signature of** *Callback functions* **of** *AUTOSAR Services*

follow the signature provided by the *RTE* to invoke servers via RTE\_Call *API*.c

then the return type of these functions shall avoid types other than void.c

be possible to forward the content of that data using a parameter.

<span id="page-76-1"></span>**[SWS\_BSW\_00172] Avoid return types other than void in** *Callback functions*

dIf the *BSW Module* provides *Callback functions* which are not *AUTOSAR Services*,

If *Callback functions* do serve as simple triggers, no parameter is necessary to be passed. If additional data is to be passed to the caller within the callback scope, it must

77 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

dIf the *BSW Module* provides *Callback functions* which are *AUTOSAR Services*, i.e. the function invocation is routed via *RTE*, then the signature of these functions shall

provided macro could additionally be wrapped by a function definition.

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-33-9)

*ule* affects the *API* return values.

the *Initialization function* is called).c

<span id="page-76-0"></span>**8.4 Callback notifications**

*Upstream requirements:* [SRS\\_BSW\\_00440](#page-34-19)

*Upstream requirements:* [SRS\\_BSW\\_00359](#page-32-15)

<span id="page-76-2"></span>**[SWS\_BSW\_00173]** *Callback* **parameters** *Upstream requirements:* [SRS\\_BSW\\_00360](#page-32-16)

d*Callback functions* are allowed to have parameters.c

API configuration:

details.

Some *Callback functions* are called in interrupt context. According to [\[SRS\\_BSW\\_00333\]](#page-32-10) the *BSW Module* specification contains the information, for each *Callback function*, if it is called in interrupt context or not. The implementation of *Callback functions* called in interrupt context must be kept as short as possible, as specified

Example: A callback from CAN Interface could be called from an ISR of the CAN driver. In this case, this information is part of the callback specification within the SWS for the

The list of callbacks is specific for every *BSW Module*. Please refer to the respective

**[SWS\_BSW\_00218] Usage of** *Callback functions* **of AUTOSAR Services** dA *BSW Module* shall not call *RTE* interfaces (e.g. Rte\_Call) before the first invocation of the

Many *BSW Modules* have one or more *Scheduled Functions* (also called *Main processing functions*) that have to be called cyclically or upon an event (e.g. within an OS

Scheduled functions are directly called by *Basic Software Scheduler*. They have no return value and no parameter. Calling of *Scheduled functions* is restricted to the *BSW*

The according *BSW Module* specification either defines one *Scheduled function* and handles all the processing internally or defines multiple *Scheduled functions* with appropriate module specific extensions. This depends on specific *BSW Module* require-

*Scheduled functions* are specified in chapter 8 of the corresponding *BSW Module*

*Service ID[hex]:* Number of service ID. This ID is used as parameter for the error report API of *Default Error*

d*Scheduled functions* of a *BSW Module* shall be named according to the following:

78 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

specification. These functions are defined using the following template:

<span id="page-77-1"></span>**[SWS\_BSW\_00153] Naming convention for** *Scheduled functions*

*Syntax:* Syntax of call including return type and parameters.

*Upstream requirements:* [SRS\\_BSW\\_00373,](#page-32-17) [SRS\\_BSW\\_00347](#page-32-0)

*Tracer*. *Description:* Short description of the scheduled function

in [\[SWS\\_BSW\\_00167\]](#page-45-2).

CAN Interface module.

own *MainFunction*.c

<span id="page-77-0"></span>**8.5 Scheduled functions**

*Scheduler*, see chapter [7.1.11.](#page-42-1)

*Service name:* Name of API call

ments.

*BSW Module* specification for further details.

Task) and that do the main work of the module.

Where <Mip> is the *Module implementation prefix* [\[SWS\\_BSW\\_00102\]](#page-14-4). The content between brackets shall be used only if the module defines more than one *Scheduled function*, where <Sd> is a module specific name extension given to every function.c

d*Scheduled functions* shall have no parameters and no return value. Their return type

*Scheduled functions* must be able to be allocated to a basic task. Because of this, they

Typically, basic tasks are more efficient then extended tasks. Extended and basic task

The scheduling strategy that is built inside the *BSW Modules* must be properly docu-

79 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

• Possible main processing function of *EEPROM* driver: void Eep\_21\_LDExt\_MainFunction(void)

> void Com\_MainFunctionRx(void) void Com\_MainFunctionTx(void)

*Upstream requirements:* [SRS\\_BSW\\_00373](#page-32-17)

are not allowed to enter any wait state.

*Upstream requirements:* [SRS\\_BSW\\_00424](#page-34-20)

mented, see also [\[SWS\\_BSW\\_00054\]](#page-19-2).

Scheduled functions are typically not reentrant.

d*Scheduled functions* shall not enter any wait state.c

are classified in the *Specification of Operating System* [\[12\]](#page-11-13).

is always void.c

**Note:**

• Possible main processing functions of *Communication* module:

void Com\_MainFunctionRouteSignals(void)

<span id="page-78-0"></span>**[SWS\_BSW\_00154]** *Scheduled functions* **have no parameters**

<span id="page-78-1"></span>**[SWS\_BSW\_00156]** *Scheduled functions* **do not enter a wait state**

<Mip>\_MainFunction[<Sd>]

Examples (for illustration only):

Description of the API

Description of the API

The list of mandatory interfaces is specific for every *BSW Module*. Please refer to the corresponding *BSW Module* specification. These interfaces are defined using the

the mandatory interface available.

The list of optional interfaces is specific for every *BSW Module*. Please refer to the corresponding *BSW Module* specification. These interfaces are defined using the fol-

the optional interface available.

Please refer to the corresponding *BSW Module* specification. In this chapter, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The name of this kind of interfaces is not fixed because

*Service ID [hex]:* This is the ID of service. Numbering starts for each *BSW Module* at 0x00. This ID

*Sync/Async:* Behavior of this service. One of these values: "Synchronous" or "Asynchronous" or "Depends on configuration"

5

80 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Parameters (in):* Parameter 1 Description of parameter 1

*Parameters (inout):* Parameter 3 Description of parameter 3 *Parameters (out):* Parameter 4 Description of parameter 4

is used as parameter for the error report API of *Default Error Tracer*

Parameter 2 Description of parameter 2

they are configurable. These interfaces are defined using the following template:

*API function Available via Description*

*API function Available via Description*

Mip\_APIname Header which makes the prototype of

... ... ...

*Syntax:* Syntax of call including return type and parameters.

Mip\_APIname Header which makes the prototype of

... ... ...

<span id="page-79-0"></span>**8.6 Expected Interfaces**

<span id="page-79-1"></span>**8.6.1 Mandatory Interfaces**

<span id="page-79-2"></span>**8.6.2 Optional Interfaces**

<span id="page-79-3"></span>**8.6.3 Configurable interfaces**

*Service name:* Name of API call

*Reentrancy:* Reentrant / Non Reentrant

lowing template:

following template:

4 *Return value:* Range of legal values Description and the circumstances

d*AUTOSAR Service*, *ECU Abstraction* and *Complex Driver Components* that define a *ModeDeclarationGroupPrototype* as a *providedModeGroup* in their *BSWMD* shall

• The corresponding *ModeDeclarationGroupPrototype* of the *ModeSwitchInferface*

81 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Description:* Short description of the API call

<span id="page-80-0"></span>**8.7 Service Interfaces**

defined in its *SWCD*

c

*Upstream requirements:* [SRS\\_BSW\\_00334](#page-32-1)

*Available via:* Header which makes the prototype of the API available.

<span id="page-80-1"></span>**[SWS\_BSW\_00238]** *ModeDeclarationGroups* **definition in** *BSWMD*

define a *synchronizedModeGroup* in their *SwcBswMapping* referencing:

• The *ModeDeclarationGroupPrototype* of the *providedModeGroup*

AUTOSAR CP R24-11

under which that value is returned, and the values of configuration attributes in which the value can be returned

<span id="page-81-0"></span>**9 Sequence diagrams**

Please refer to according *BSW Module* specification.

82 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-82-0"></span>**10 Configuration specification**

This chapter complements chapter 10 of according *BSW Module* specification.

In addition to this section, it is highly recommended to read the documents:

• This document describes the AUTOSAR configuration methodology and the

The following is only a short survey of the topic and it will not replace the *ECU Config-*

Configuration parameters define the variability of the generic parts of an implementation of a *BSW Module*. This means that only generic or configurable module implementation can be adapted to the environment (software and hardware) in use during

The configuration of parameters can be achieved at different times during the software process: before compile time, before link time or after build time. In the following, the term "configuration class" of a parameter is used in order to refer to a specific

Different configuration classes will result in different implementations and design pro-

**[SWS\_BSW\_00237]** *Configuration variants* dDifferent use cases require different kinds of configurability. Therefore, the following *configuration variants* are provided:

83 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

• VARIANT-PRE-COMPILE: Allows individual configuration parameters to be real-

cesses, as specified in this document and in the *BSW Module* own specification.

<span id="page-82-1"></span>**10.1 Introduction to configuration specification**

• *AUTOSAR Layered Software Architecture* [\[4\]](#page-11-5)

• *AUTOSAR ECU Configuration Specification* [\[10\]](#page-11-11)

AUTOSAR configuration metamodel in detail.

<span id="page-82-2"></span>**10.1.1 Configuration and configuration parameters**

Variants describe sets of configuration parameters.

ized at *"Pre-compile time"* only.

In one variant, a parameter can only be of one configuration class.

*uration Specification* document.

system and ECU configuration.

configuration point in time.

<span id="page-82-3"></span>**10.1.2 Variants**

• VARIANT-LINK-TIME: Allows individual configuration parameters to be realized

• VARIANT-POST-BUILD: Allows individual configuration parameters to be realized

• (sub-) containers can reference (sub-) containers. It is possible to assign a multiplicity to these references. The multiplicity then defines the possible number of

• The configuration parameters logically belong together (e.g., general parameters

• The configuration parameters need to be instantiated (e.g., parameters of the memory block specification of the *NVRAM manager* - those parameters must be

84 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

at either *"Pre-compile time"*, *"Link time"* or *"Post-build time"*.

Containers hold a set of configuration parameters. This means:

Configuration parameters are clustered into a container whenever:

which are valid for the entire module *NVRAM manager*)

The tables for configuration parameters are divided in three sections:

• All configuration parameters are kept in containers.

instances of the contained parameters.

instantiated for each memory block)

<span id="page-83-1"></span>**10.1.4 Configuration parameter tables**

• Configuration parameter section

• Section of included/referenced containers

• General section

at either *"Pre-compile time"* or *"Link time"*.

c

<span id="page-83-0"></span>**10.1.3 Containers**

• **True:** This container may have different number of instances in different post-build variants

• **False:** This container may NOT have different number of instances in different post-build

Describes the value(s) or ranges.

• **True:** This parameter may have different number of instances in different post-build

• **False:** This parameter may NOT have different value in different post-build variants

**Pre-compile** see[1](#page-84-2) Reference to (a) variant(s). **Link time** see[2](#page-84-3) Reference to (a) variant(s).

**Post Build** see[3](#page-84-4) Reference to (a) variant(s).

• **False:** This parameter may NOT have different number of instances in different post-build

variants (previously known as post-build selectable configuration sets).

variants (previously known as post-build selectable configuration sets).

*Post-Build Variant Value* • **True:** This parameter may have different value in different post-build variants (previously known as post-build selectable configuration sets).

5

85 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

(previously known as post-build selectable configuration sets).

(previously known as post-build selectable configuration sets).

variants (previously known as post-build selectable configuration sets).

<span id="page-84-0"></span>**10.1.4.1 General section:**

*Post-Build Variant Multiplicity*

*Post-Build Variant Multiplicity*

*Multiplicity Configuration*

*Class*

*Configuration Parameters*

*SWS Item* Requirement ID

*Container Name* Identifies the container by a name, e.g.,

<span id="page-84-1"></span>**10.1.4.2 Configuration parameter section:**

*Name* Identifies the parameter by name.

it "–".

*Range* Specifies the range (or

*Description* Explains the intention of the configuration parameter.

possible values) of the parameter (e.g., [1..15], ON,OFF) if possible or mark

<span id="page-84-2"></span><sup>1</sup>see the explanation for configuration class label: Pre-compile time

<span id="page-84-4"></span><span id="page-84-3"></span><sup>2</sup>see the explanation for configuration class label: Link time <sup>3</sup>see the explanation for configuration class label: Post Build time

*Type* Specifies the type of the parameter (e.g., uint8..uint32) if possible or mark it "–".

*Unit* Specifies the unit of the parameter (e.g., ms) if possible or mark it "–"

CanDriverConfiguration *Description* Explains the intention and the content of the container .

4

*Scope* • **LOCAL:** The parameter is applicable only for the module it is defined in

<span id="page-85-0"></span>**10.1.4.3 Section of included/referenced containers:**

*Dependency* Describe the dependencies with respect to the scope if known ot mark it as "- -".

*Container Name Multiplicity Scope / Dependency*

parameters. Possible values: <multiplicity>

x The configuration parameter shall be of configuration class Pre-compile time. – The configuration parameter shall never be of configuration class Pre-compile time.

<span id="page-85-2"></span><sup>4</sup>see the explanation for configuration class label: Pre-compile time

<span id="page-85-4"></span><span id="page-85-3"></span><sup>5</sup>see the explanation for configuration class label: Link time <sup>6</sup>see the explanation for configuration class label: Post Build time

Specifies the possible number of instances of the referenced container and its contained configuration

<min\_multiplicity..max\_multiplicity>

The configuration parameter section is complemented by a label with additional speci-

**Pre-compile time:** Specifies whether the configuration parameter shall be of configu-

**Link time:** Specifies whether the configuration parameter shall be of configuration

86 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Value Configuration Class*

*Included Containers*

Reference to a valid (sub)container by its name, e.g. CanController

<span id="page-85-1"></span>**10.1.5 Configuration class labels**

ration class *Pre-compile time* or not.

*Label Description*

class *Link time* or not.

fication for each type of configuration class:

**Pre-compile** see[4](#page-85-2) Reference to (a) variant(s). **Link time** see[5](#page-85-3) Reference to (a) variant(s).

**Post Build** see[6](#page-85-4) Reference to (a) variant(s).

• **ECU:** The parameter may be shared with other modules (i.e. exported)

AUTOSAR CP R24-11

Describes the scope of the referenced sub-container if known or mark it as "-

The scope describes the impact of the configuration parameter: Does the setting affect only one instance of the module (instance), all instances of this module (module), the ECU or a

-".

network.

as "- -".

Possible values of scope : instance, module, ECU, network> Describes the dependencies with respect to the scope if known or mark it

*Label Description*

class *Post Build* or not.

*Label Description*

required.

<span id="page-86-1"></span>**10.2.1 Configuration files**

*Module* specification.

NormalWriteBlockSize.

tions also apply for the naming of parameters.

Example:

*Upstream requirements:* [SRS\\_BSW\\_00160](#page-31-16)

able and understandable by human beings.c

x The configuration parameter shall be of configuration class Link time. – The configuration parameter shall never be of configuration class Link time.

– The configuration parameter shall never be of configuration class Post Build.

See chapter [5.1](#page-14-1) for more information about the configuration file structure.

dFiles holding configuration data for the *BSW Module* shall have a format that is read-

Configuration parameters' names are specified in chapter 10 of the according *BSW*

*Description* Number of bytes written within one job processing cycle in normal mode. Implementation

*Configuration parameter name specification*: It specifies the *Configuration parameter name* of this configuration parameter object in the *AUTOSAR Model*, for instance: Eep

The same principles used for defining the names of implementation files and API func-

87 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-86-3"></span>**[SWS\_BSW\_00157] Configuration files shall be human-readable**

<span id="page-86-2"></span>**10.2.2 Implementation names for configuration parameters**

*Name* EepNormalWriteBlockSize {EEP\_NORMAL\_WRITE\_BLOCK\_SIZE}

Type: Eep\_LengthType.

<span id="page-86-0"></span>**10.2 General configuration specification**

**Post Build:** Specifies whether the configuration parameter shall be of configuration

x The configuration parameter shall be of configuration class Post Build and no specific implementation is

Note that according to [\[SWS\\_BSW\\_00126\]](#page-41-4) all *Configuration parameter names* shall

dThe *configuration parameters* in *pre-compile time* are set before compilation starts. Thus, the related configuration must be done at source code level. *Pre-compile time*

The separation of configuration dependent data at compile time furthermore enhances flexibility, readability and reduces efforts for version management, as no source code

The usage of link time parameters allows configurable functionality in *BSW Modules*

dThe configuration of *BSW Modules* with link time parameters is achieved on object

88 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

that are delivered as object code. This is common, for instance, for BSW drivers.

*configuration* allows decoupling of the static configuration from implementation.c

start with the *Module abbreviation* or its capitalized form.

<span id="page-87-2"></span>**[SWS\_BSW\_00183]** *Pre-Compile time configuration*

<sup>1</sup> /\* File: CanTp\_Cfg.h \*/ <sup>2</sup> /\* Pre-compile time configuration \*/

<sup>1</sup> /\* File: CanTp.c \*/

<sup>3</sup> #include "CanTp\_Cfg.h"

<span id="page-87-1"></span>**10.2.4 Link time configuration**

<span id="page-87-3"></span>**[SWS\_BSW\_00184]** *Link time configuration*

code basis in the stage after compiling and before linking.c

*Upstream requirements:* [SRS\\_BSW\\_00398](#page-33-12)

See also [\[SWS\\_BSW\\_00117\]](#page-37-2).

<sup>4</sup> #define CANTP\_USE\_NORMAL\_ADDRESSING STD\_OFF

<sup>5</sup> #if (CANTP\_USE\_NORMAL\_ADDRESSING == STD\_OFF)

<sup>5</sup> #define CANTP\_USE\_NORMAL\_FIXED\_ADDRESSING STD\_OFF <sup>6</sup> #define CANTP\_USE\_EXTENDED\_ADDRESSING STD\_ON

<span id="page-87-0"></span>**10.2.3 Pre-compile time configuration**

*Upstream requirements:* [SRS\\_BSW\\_00397](#page-33-11)

Example:

<sup>3</sup> ...

<sup>7</sup> ...

<sup>2</sup> ...

<sup>4</sup> ...

<sup>6</sup> ... <sup>7</sup> #endif

is affected.

<span id="page-88-1"></span>**[SWS\_BSW\_00056] Configuration pointer to** *link-time configurable* **data**

dIf the *BSW Module* depends on *link-time configurable* data at runtime, then it shall use a read only reference (*Configuration pointer*) to an external configuration instance.c

*Post-build time configuration* mechanism allows configurable functionality of *BSW Mod-*

dIf the *BSW Module* has *Post-build time configuration* parameters, the *post-build configuration* data shall be defined in a structure: the *Post-build configuration data struc-*

<span id="page-88-4"></span>**[SWS\_BSW\_00158] Use of** *Configuration pointers* **to** *Post-build configuration*

dThe *Post-build configuration data structure* of each *BSW module* shall be pointed to by *Configuration pointers*. Only *EcuM* contains *Configuration pointers* to the *Postbuild configuration data structure* of post-build configurable modules which need to be initialized before the initialization of *BswM*. The rest of the *BSW modules* are initialized

*Post-build configuration* data is located in a separate segment and can be loaded independently of the actual code [\[3\]](#page-11-4). This is the case, for instance, for loadable *CAN* configuration. To enable this independent loading of the configuration, the memory

dIf the *BSW Module* operates on *post-build configuration data*, then it shall use a reference (pointer) to an external configuration instance. This reference shall be provided via the *BSW module*'s initialization function (i.e., <Mip>\_Init()) via a const-qualified

89 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-88-2"></span>**[SWS\_BSW\_00160] Reference pointer to** *Post-build time configurable data*

<span id="page-88-3"></span>**[SWS\_BSW\_00057] Implement** *Post-build configuration data structure*

*Upstream requirements:* [SRS\\_BSW\\_00344](#page-32-18)

<span id="page-88-0"></span>**10.2.5 Post-build time configuration**

*ules* that are deployed as object code.

*Upstream requirements:* [SRS\\_BSW\\_00438](#page-34-18)

*Upstream requirements:* [SRS\\_BSW\\_00438](#page-34-18)

via configuration pointers by *BswM*.c

layout of these parameters must be known:

*Upstream requirements:* [SRS\\_BSW\\_00404](#page-33-13)

<sup>1</sup> /\* File: ComM\_PBcfg.h \*/

function parameter.c

Example:

<sup>2</sup> ...

*data structure* **is restricted**

*ture*.c

<sup>3</sup> /\* Type declaration of the Configuration Type \*/

<sup>5</sup> typedef struct ComM\_ConfigType\_Tag ComM\_ConfigType;

<sup>6</sup> extern void ComM\_Init(const ComM\_ConfigType \* ComMConfigPtr);

If the *Post-build configuration* is placed at a fixed memory location and if there are no *BSW modules* with a configuration using variations points which shall be resolved at post-build time (see section [10.3\)](#page-90-0) the references can be resolved as constant pointers. In that case a fixed pointer will be passed to the *BSW module*'s initialization function.

Independent from the configuration classes (pre-compile, link, and post-build time), configuration variants enable the reuse of ECUs in different roles within the vehicle,

**[SWS\_BSW\_00226] Handling of different** *configuration variants* dRegardless of the chosen *pre-compile time*, *link time* or *post-build time* configuration of a *BSW module*, multiple *configuration variants* may exist in the same configuration which is indicated by different variation points. These variation points may either be bound at

**[SWS\_BSW\_00227] Generation of multiple** *configuration variants* dIn case of variation points that are bound at *post-build time* the selection of a particular variant is possible without reprogramming the ECU. To this end several *post-build time* configuration sets (i.e., one for each *configuration variant*) are generated and loaded into the

90 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<sup>4</sup> /\* post-build time configurable data \*/ <sup>5</sup> const ComM\_ConfigType ComM\_Config =

Any indirections shall be kept as simple as possible.

depending on the selected configuration variant.

*pre-compile time*, *link time* or *post-build time*.c

<sup>4</sup> struct ComM\_ConfigType\_Tag {

<sup>1</sup> /\* File: ComM\_PBcfg.c \*/

<sup>2</sup> #include <ComM.h>

<sup>1</sup> /\* File: ComM.h \*/ <sup>2</sup> #include <ComM\_PBcfg.h>

<sup>4</sup> /\* Forward declaration: \*/

<span id="page-89-0"></span>**10.2.6 Configuration variants**

<sup>5</sup> ... <sup>6</sup> }; <sup>7</sup> ...

<sup>3</sup> ...

<sup>6</sup> { <sup>7</sup> ... <sup>8</sup> }; <sup>9</sup> ...

<sup>3</sup> ...

<sup>7</sup> ...

ECU.c

<span id="page-90-1"></span>**[SWS\_BSW\_00228] Selection/binding of the** *configuration variant*

dThe *EcuM* will determine (via a call to EcuM\_DeterminePbConfiguration()) which of these *post-build time* configuration variants shall be used. Based on the used *configuration variant*, the *EcuM* will then call the *BSW modules*' initialization functions ([\[SWS\\_BSW\\_00050\]](#page-73-1), [\[SWS\\_BSW\\_00150\]](#page-72-1)) with a pointer to the appropriate *post-build*

/\* post-build time configurable data for predefined variant "VariantA"

/\* post-build time configurable data for predefined variant "VariantB"

*Upstream requirements:* [SRS\\_BSW\\_00400,](#page-33-8) [SRS\\_BSW\\_00405](#page-33-14)

*configuration variant* for the particular *BSW module*.c

typedef struct ComM\_ConfigType\_Tag {

/\* Type declaration of the Configuration Type \*/

const ComM\_ConfigType ComM\_Config\_VariantA =

const ComM\_ConfigType ComM\_Config\_VariantB =

typedef struct ComM\_ConfigType\_Tag ComM\_ConfigType;

extern void ComM\_Init(const ComM\_ConfigType \* ComMConfigPtr);

*Published information* contains data defined by the implementer of the *BSW Module* that does not change when the module is adapted (i.e. configured) to the actual hardware and software environment. It contains version and manufacturer information.

91 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

/\* File: ComM\_PBcfg.h \*/

/\* File: ComM\_PBcfg.c \*/

#include <ComM.h>

\*/

\*/

 /\* File: ComM.h \*/ #include <ComM\_Cfg.h>

/\* Forward declaration: \*/

<span id="page-90-0"></span>**10.3 Published Information**

Example:

...

 ... }; ...

...

 { ... };

 { ... }; ...

...

...

implementation of this module according to the

which the appropriate implementation is based

which the appropriate implementation is based

implementation of the module. The numbering is

implementation of the module. The numbering is

on which the appropriate implementation is

AUTOSAR vendor list.

on.

on.

based on.

vendor specific.

vendor specific.

"List of Basic Software Modules".

This is necessary to provide unambiguous version identification for each *BSW Module* and enable version cross check as well as basic version retrieval facilities. Thus, the

*Upstream requirements:* [SRS\\_BSW\\_00402,](#page-33-15) [SRS\\_BSW\\_00003,](#page-30-5) [SRS\\_BSW\\_00379,](#page-33-16) [SRS\\_BSW\\_-](#page-33-17) [00374,](#page-33-17) [SRS\\_BSW\\_00318,](#page-31-17) [SRS\\_BSW\\_00407](#page-33-9) dThe *Published information* of the *BSW Module* shall be provided within all header files by defining pre-processor directives (#define) and protect them against multiple

Where <PI> is the according *Published information element* name. The module shall provide definitions for the *Published information elements* listed in the table below.

The *Published information* is configured in the *BSW Module* Description [\[5\]](#page-11-6) for this

*Upstream requirements:* [SRS\\_BSW\\_00402,](#page-33-15) [SRS\\_BSW\\_00003,](#page-30-5) [SRS\\_BSW\\_00379,](#page-33-16) [SRS\\_BSW\\_-](#page-33-17) [00374,](#page-33-17) [SRS\\_BSW\\_00318,](#page-31-17) [SRS\\_BSW\\_00407](#page-33-9)

<MIP>\_MODULE\_ID #define/uint16 Module ID of this module, as defined in Appendix

<MIP>\_AR\_RELEASE\_MAJOR\_VERSION #define/uint8 Major version number of AUTOSAR release on

<MIP>\_AR\_RELEASE\_MINOR\_VERSION #define/uint8 Minor version number of AUTOSAR release on

<MIP>\_AR\_RELEASE\_REVISION\_VERSION #define/uint8 Revision version number of AUTOSAR release

<MIP>\_SW\_MAJOR\_VERSION #define/uint8 Major version number of the vendor specific

<MIP>\_SW\_MINOR\_VERSION #define/uint8 Minor version number of the vendor specific

5

92 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

*Information element Type / Range Information element description* <MIP>\_VENDOR\_ID #define/uint16 Vendor ID (vendorId) of the dedicated

<span id="page-91-0"></span>**[SWS\_BSW\_00059] Define** *Published information elements*

definition. The preprocessor identifier is formed in the following way:

These definitions shall have values with range as specified in this table:

module compatibility is always visible.

See Table in [\[SWS\\_BSW\\_00256\]](#page-91-1).

<MIP>\_<PI>

module.c

d

<span id="page-91-1"></span>**[SWS\_BSW\_00256]**

*Published information elements*

vendor specific.

4

<MIP>\_SW\_PATCH\_VERSION #define/uint8 Patch level version number of the vendor specific

dThe vendor identification shall be declared only in the following way, without any cast,

Where <vi> is the corresponding Vendor Id, as required in [\[SWS\\_BSW\\_00059\]](#page-91-0).c

The following example shows the declaration of *Published information* for the CAN module implementation version 1.2.3 of vendor 43 developed according to AUTOSAR Release 4.0.3. The module ID is obtained from [Appendix](#page-94-0) [A](#page-94-0) ["List of Basic Software](#page-94-0)

Note that the *Published information elements* <MIP>\_SW\_MAJOR\_VERSION, <MIP>\_ SW\_MINOR\_VERSION and <MIP>\_SW\_PATCH\_VERSION are defined by software ven-

dThe version numbers of successive *BSW Module* implementations shall be enumer-

• Increasing a more significant digit of a version number resets all less significant

• The <MIP>\_SW\_PATCH\_VERSION is incremented if the module is still upwards

93 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-92-1"></span>**[SWS\_BSW\_00161] Restriction to declaration of vendor identification**

*Published information elements*

*Upstream requirements:* [SRS\\_BSW\\_00374](#page-33-17)

to allow verification in a pre-processor.

#define <MIP>\_VENDOR\_ID <vi>

<sup>1</sup> /\* File: CanIf.h \*/

<sup>3</sup> /\* Published information \*/ <sup>4</sup> #define CANIF\_MODULE\_ID 0x003Cu <sup>5</sup> #define CANIF\_VENDOR\_ID 0x002Bu

<sup>6</sup> #define CANIF\_AR\_RELEASE\_MAJOR\_VERSION 0x04u <sup>7</sup> #define CANIF\_AR\_RELEASE\_MINOR\_VERSION 0x00u <sup>8</sup> #define CANIF\_AR\_RELEASE\_REVISION\_VERSION 0x03u

<span id="page-92-0"></span>**[SWS\_BSW\_00162] Convention for version numbers**

and downwards compatible (e.g. bug fixed)

*Upstream requirements:* [SRS\\_BSW\\_00321](#page-32-19)

ated according to the following rules:

<sup>9</sup> #define CANIF\_SW\_MAJOR\_VERSION 0x01u <sup>10</sup> #define CANIF\_SW\_MINOR\_VERSION 0x02u <sup>11</sup> #define CANIF\_SW\_PATCH\_VERSION 0x03u

c

[Modules"](#page-94-0).

Example:

<sup>2</sup> ...

dor.

digits.

AUTOSAR CP R24-11

implementation of the module. The numbering is

• The <MIP>\_SW\_MINOR\_VERSION is incremented if the module is still downwards

• The <MIP>\_SW\_MAJOR\_VERSION is incremented if the module is not compatible

The digit <MIP>\_SW\_MAJOR\_VERSION is more significant than <MIP>\_SW\_MINOR\_

94 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

VERSION, which is more significant than <MIP>\_SW\_PATCH\_VERSION.c

• Version 1.14.2 may contain bugs which are corrected in 1.14.9

• Version 1.14.2 can be used instead of 1.12.0, but not vice versa

Take an ADC module implementation with version 1.14.2. Then:

• Version 1.14.2 cannot be used instead of 1.15.4 or 2.0.0

• Versions 1.14.2 and 1.14.9 are exchangeable.

compatible (e.g. new functionality added)

any more (e.g. existing API changed)

Example:

*(API service prefix)*

*AUTOSAR SW Layer*

<span id="page-94-0"></span>**A List of Basic Software Modules**

*Libraries name Libraries abbreviation*

BFx Library Bfx 205 BSW Multicore Library Bmc 214 CRC Library Crc 201 E2E Library E2E 207 EFx Library Efx 208 IFl Library Ifl 209 IFx Library Ifx 213 Memory Library Msf 202 MFl Library Mfl 210 MFx Library Mfx 211

> *abbreviation (API service prefix)*

CAN Interface CanIf 060 Communication Hardware Abstraction

CAN Transceiver Driver CanTrcv 070 Communication Hardware Abstraction

CAN XL Transceiver Driver CanXLTrcv 072 Communication Hardware Abstraction Cellular Vehicle-2-X Driver CV2x 189 Wireless Communication Drivers Charging Manager ISO15118Chrg 215 Communication Services

Chinese Vehicle-2-X Management CnV2xM 193 Off-board Communication Services Chinese Vehicle-2-X Message CnV2xMsg 190 Off-board Communication Services Chinese Vehicle-2-X Network CnV2xNet 191 Off-board Communication Services Chinese Vehicle-2-X Security CnV2xSec 192 Off-board Communication Services 5

95 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

CAN Network Management CanNm 031 Communication Services CAN State Management CanSM 140 Communication Services

CAN Transport Layer CanTp 035 Communication Services CAN XL Driver CanXL 085 Communication Drivers

ADC Driver Adc 123 I/O Drivers AUTOSAR Run-Time Interface Arti 005 System Services BSW Mode Manager BswM 042 System Services BSW Scheduler Module SchM 130 System Services Bulk NvData Manager BndM 023 Memory Services Bus Mirroring Mirror 048 Communication Services CAN Driver Can 080 Communication Drivers

**Table A.1: List of libraries**

*Module ID (uint16)*

<span id="page-94-1"></span>**A.1 Libraries**

<span id="page-94-2"></span>**A.2 Modules**

*Module name Module*

AUTOSAR CP R24-11

*Libraries (Module) ID*

*(uint16)*

*AUTOSAR SW Layer*

Complex Drivers

4

*Module ID (uint16)*

2048-4095

*abbreviation (API service prefix)*

COM Com 050 Communication Services COM Based Transformer ComXf 175 Communication Services COM Manager ComM 012 System Services

Core Test CorTst 103 Microcontroller Drivers Crypto Driver Crypto 114 Crypto Drivers

Crypto Service Manager Csm 110 Crypto Services

Diagnostic Event Manager Dem 054 System Services

DIO Driver Dio 120 I/O Drivers

EEPROM Driver Eep 090 Memory Drivers Ethernet Driver Eth 088 Communication Drivers

Flash Driver Fls 092 Memory Drivers

Flash Test FlsTst 104 Memory Drivers

Function Inhibition Manager FiM 011 System Services GPT Driver Gpt 100 Microcontroller Drivers

ICU Driver Icu 122 I/O Drivers

Intrusion Detection System Manager IdsM 108 Crypto Services

I2C Driver I2C 113 Communication Drivers

IEEE1722 Transport Layer IEEE1722Tp 131 Communication Services

IO HW Abstraction IoHwAb 254 I/O Hardware Abstraction

5

96 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

HW Test Manager on start up and

shutdown

Crypto Interface CryIf 112 Crypto Hardware Abstraction

Data Distribution Service Dds 047 Communication Services Default Error Tracer Det 015 System Services

Diagnostic Communication Manager Dcm 053 Communication Services

Diagnostic Log and Trace Dlt 055 Communication Services Diagnostic over IP DoIP 173 Communication Services

E2E Transformer E2EXf 176 Communication Services ECU State Manager EcuM 010 System Services

Ethernet State Manager EthSM 143 Communication Services

Firewall Fw 111 Communication Services

FlexRay AUTOSAR Transport Layer FrArTp 038 Communication Services FlexRay Driver Fr 081 Communication Drivers

FlexRay ISO Transport Layer FrTp 036 Communication Services FlexRay Network Management FrNm 032 Communication Services FlexRay State Manager FrSM 142 Communication Services

Flash EEPROM Emulation Fee 021 Memory Hardware Abstraction

EEPROM Abstraction Ea 040 Memory Hardware Abstraction

Ethernet Interface EthIf 065 Communication Hardware Abstraction

Ethernet Switch Driver EthSwt 089 Communication Hardware Abstraction Ethernet Transceiver Driver EthTrcv 073 Communication Hardware Abstraction

FlexRay Interface FrIf 061 Communication Hardware Abstraction

FlexRay Transceiver Driver FrTrcv 071 Communication Hardware Abstraction

HTMSS 017 System Services

*Module name Module*

Complex Drivers Cdd 255;

*AUTOSAR SW Layer*

4

*Module ID (uint16)*

J1939Dcm 058 Communication Services

J1939Fscp 194 Communication Services

*abbreviation (API service prefix)*

IPDU Multiplexer IpduM 052 Communication Services

Large Data COM LdCom 049 Communication Services LIN Driver Lin 082 Communication Drivers

LIN State Manager LinSM 141 Communication Services

MACsec Key Agreement Mka 151 Communication Services MCU Driver Mcu 101 Microcontroller Drivers Memory Abstraction Interface MemIf 022 Memory Hardware Abstraction Memory Access MemAcc 041 Memory Hardware Abstraction

Network Management Interface Nm 029 Communication Services NVRAM Manager NvM 020 Memory Services OCU Driver Ocu 125 I/O Drivers

OS Os 001 System Services - OS PDU Router PduR 051 Communication Services

SAE J1939 Network Management J1939Nm 034 Communication Services SAE J1939 Request Manager J1939Rm 059 Communication Services SAE J1939 Transport Layer J1939Tp 037 Communication Services Secure Onboard Communication SecOC 150 Communication Services Service Discovery Sd 171 Communication Services Socket Adaptor SoAd 056 Communication Services

Software Cluster Connection SwCluC 016 System Services

SOME/IP Transformer SomeIpXf 174 Communication Services SOME/IP Transport Protocol SomeIpTp 177 Communication Services SPI Handler Driver Spi 083 Communication Drivers Synchronized Time-Base Manager StbM 160 System Services

TCP/IP Stack TcpIp 170 Communication Services Time Service Tm 014 System Services

Time Sync over CAN CanTSyn 161 Communication Services Time Sync over Ethernet EthTSyn 164 Communication Services Time Sync over FlexRay FrTSyn 163 Communication Services TTCAN Driver Ttcan 084 Communication Drivers

UDP Network Management UdpNm 033 Communication Services

TTCAN Interface TtcanIf 066 Communication Hardware Abstraction

5

97 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

Port Driver Port 124 I/O Drivers PWM Driver Pwm 121 I/O Drivers RAM Test RamTst 093 Memory Drivers

RTE Rte 002 RTE

SAE J1939 Diagnostic Communication

SAE J1939 Functional Safety Communication Protocol

Manager

Memory Driver Mem 091 Memory Drivers

LIN Interface LinIf 062 Communication Hardware Abstraction

LIN Transceiver Driver LinTrcv 064 Communication Hardware Abstraction LSDU Router LSduR 132 Communication Hardware Abstraction

Key Manager KeyM 109 Crypto Services

*Module name Module*

*AUTOSAR SW Layer*

Abstraction

*File name Module ID*

4

Vehicle-2-X Basic Transport V2xBtp 183 Off-board Communication Services Vehicle-2-X Data Manager V2xDM 186 Off-board Communication Services Vehicle-2-X Facilities V2xFac 184 Off-board Communication Services Vehicle-2-X GeoNetworking V2xGn 182 Off-board Communication Services Vehicle-2-X Management V2xM 185 Off-board Communication Services

*Module ID (uint16)*

*abbreviation (API service prefix)*

Watchdog Driver Wdg 102 Microcontroller Drivers Watchdog Interface WdgIf 043 Onboard Device Abstraction

XCP Xcp 212 Communication Services

*(API service prefix)*

Communication Stack Types Comtype ComStack\_Types.h 196 Memory Mapping MemMap (Prefix\_)MemMap.h 195 Platform Types Platform Platform\_Types.h 199 Standard Types Std Std\_Types.h 197

**Table A.3: List of special files**

98 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

Wireless Ethernet Driver WEth 087 Wireless Communication Drivers Wireless Ethernet Transceiver Driver WEthTrcv 074 Wireless Communication Hardware

**Table A.2: List of Basic Software Modules**

Watchdog Manager WdgM 013 System Services

*Module name Module*

<span id="page-97-0"></span>**A.3 SpecialFiles**

*AUTOSAR name Short name*

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-98-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

[\[SWS\\_BSW\\_00010\]](#page-22-4) [\[SWS\\_BSW\\_00042\]](#page-55-0) [\[SWS\\_BSW\\_00136\]](#page-44-2) [\[SWS\\_BSW\\_00144\]](#page-53-2)

[SWS\_BSW\_00009] [SWS\_BSW\_00132] [SWS\_BSW\_00178] [SWS\_BSW\_00187]

<span id="page-98-5"></span>**B.2 Change History of this document according to AUTOSAR Re-**

99 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

specification items do not appear as hyperlinks in the document.

<span id="page-98-0"></span>**B Change History**

**lease R22-11**

[\[SWS\\_BSW\\_00255\]](#page-54-4)

[\[SWS\\_BSW\\_00186\]](#page-71-1)

<span id="page-98-2"></span>**B.1.1 Added Specification Items in R22-11**

<span id="page-98-3"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-98-4"></span>**B.1.3 Deleted Specification Items in R22-11**

<span id="page-98-6"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-98-7"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-98-8"></span>**B.2.3 Deleted Specification Items in R23-11**

[\[SWS\\_BSW\\_00256\]](#page-91-1) [\[SWS\\_BSW\\_00257\]](#page-47-0)

[SWS\_BSW\_00202] [SWS\_BSW\_00235]

**lease R23-11**

none

[SWS\_BSW\_00039]

<span id="page-99-0"></span>**B.3 Change History of this document according to AUTOSAR Re-**

[\[SWS\\_BSW\\_00045\]](#page-56-3) [\[SWS\\_BSW\\_00101\]](#page-14-3) [\[SWS\\_BSW\\_00103\]](#page-16-0) [\[SWS\\_BSW\\_00144\]](#page-53-2) [\[SWS\\_BSW\\_00153\]](#page-77-1) [\[SWS\\_BSW\\_00252\]](#page-65-1) [\[SWS\\_BSW\\_00253\]](#page-65-2) [\[SWS\\_BSW\\_00256\]](#page-91-1)

100 of 100 Document ID 578: AUTOSAR\_CP\_SWS\_BSWGeneral

**lease R24-11**

[\[SWS\\_BSW\\_00258\]](#page-66-1)

<span id="page-99-1"></span>**B.3.1 Added Specification Items in R24-11**

<span id="page-99-2"></span>**B.3.2 Changed Specification Items in R24-11**

<span id="page-99-3"></span>**B.3.3 Deleted Specification Items in R24-11**

[SWS\_BSW\_00223] [SWS\_BSW\_00224] [SWS\_BSW\_00225]