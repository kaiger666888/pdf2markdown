**Document Title** Requirements on SW-C and

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

5

1 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

published

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 267

System Modeling

• New format for Requirement Tables adopted to fill the goal of complete traceability among AUTOSAR official

• Official Requirements Identification procedure introduced according to the

• Naming Convention Requirements

extended to cover Long Names domain.

• Renaming of tags, accordingly with one

• The following requirements have been

• The following requirements have been added: MG059, MG060, MG061

• Length limitation of short names in MG014 set to 128 characters

Standardization Template.

removed: MG015, MG050

• Legal disclaimer revised

• Legal disclaimer revised

Methodology group

• Editorial changes

• Editorial changes

documents.

4

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration • Initial Release

2 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

2016-11-30 4.3.0

2014-10-31 4.2.1

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirements Specification](#page-9-0) 10

[4.1 Naming Convention Requirements](#page-9-1) . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1 \[RS\\_SWMG\\_00001\] Distinguish Standardized vs not stan-](#page-9-2)

[4.1.2 \[RS\\_SWMG\\_00002\] Name shall reflect the purpose of the](#page-9-3)

[4.1.4 \[RS\\_SWMG\\_00006\] Model Elements names shall be self-](#page-11-0)

[4.1.5 \[RS\\_SWMG\\_00007\] Distinguish model elements of different](#page-11-1)

[4.1.6 \[RS\\_SWMG\\_00010\] Model Element Names shall follow se-](#page-12-0)

[4.1.7 \[RS\\_SWMG\\_00011\] Model Element Names are composed](#page-12-1)

[4.1.8 \[RS\\_SWMG\\_00012\] Semantic of Model Element Names](#page-13-0)

[4.1.9 \[RS\\_SWMG\\_00014\] Length restriction for short names of](#page-13-1)

[4.1.10 \[RS\\_SWMG\\_00016\] Names shall allow to indicate if the](#page-14-0)

[4.1.11 \[RS\\_SWMG\\_00017\] Names shall follow the ISO 8855 for En-](#page-14-1)

[4.1.12 \[RS\\_SWMG\\_00030\] Use English as Standard Language for](#page-15-0)

[4.1.16 \[RS\\_SWMG\\_00040\] Avoid sequences of underscores char-](#page-16-1)

[4.1.17 \[RS\\_SWMG\\_00041\] Do not rely on uppercase/lowercase dif-](#page-17-0)

[4.1.19 \[RS\\_SWMG\\_00049\] Support Identifiable already present in](#page-17-2)

4 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

[4.1.13 \[RS\\_SWMG\\_00031\] No Architectural Information in Names](#page-15-1) . . 16 [4.1.14 \[RS\\_SWMG\\_00034\] Usage of Unique Keywords](#page-15-2) . . . . . . . . 16 [4.1.15 \[RS\\_SWMG\\_00039\] Avoid usage of Trailing underscores](#page-16-0) . . . 17

[4.1.18 \[RS\\_SWMG\\_00048\] Easy lookup of names in databases](#page-17-1) . . . 18

[4.1.3 \[RS\\_SWMG\\_00005\] Easy creation of names](#page-10-0) . . . . . . . . . . 11

[dardized model elements of type ARElement](#page-9-2) . . . . . . . . . . 10

[model element](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[explanatory](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[model element suppliers](#page-11-1) . . . . . . . . . . . . . . . . . . . . . 12

[mantic rules](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[by arranging standardized keywords](#page-12-1) . . . . . . . . . . . . . . . 13

[shall allow variable number of keywords](#page-13-0) . . . . . . . . . . . . . 14

[Identifiable](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[value is a direct measurement or a conditioned value](#page-14-0) . . . . . 15

[glish naming.](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[Names.](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[acters.](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[ference only.](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[the MasterTable](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[1.1 Terminology](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[2.1 Document Conventions](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[4.1.20 \[RS\\_SWMG\\_00054\] Provide guidelines how to resolve name](#page-18-0)

[4.1.24 \[RS\\_SWMG\\_00062\] Naming Convention shall rule Short](#page-20-0)

[4.2 Modeling Requirements](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.2.1 \[RS\\_SWMG\\_00052\] Definition of Package Structure](#page-21-1) . . . . . . 22 [4.2.2 \[RS\\_SWMG\\_00053\] Model shall be compliant to the Meta Model2](#page-22-0)3

[4.2.3 \[RS\\_SWMG\\_00055\] Continuous Data Type resolution should](#page-22-1)

[4.2.4 \[RS\\_SWMG\\_00056\] Standardized model elements shall not](#page-23-0)

[4.2.5 \[RS\\_SWMG\\_00057\] Modeling Guide shall support the AU-](#page-23-1)

[5 Requirements Tracing](#page-24-0) 25

[6 References](#page-25-0) 26

[A Change history of AUTOSAR traceable items](#page-26-0) 27

[lease R24-11](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [A.1.1 Added Requirements in R24-11](#page-26-2) . . . . . . . . . . . . . . . . . 27 [A.1.2 Changed Requirements in R24-11](#page-26-3) . . . . . . . . . . . . . . . . 27 [A.1.3 Deleted Requirements in R24-11](#page-26-4) . . . . . . . . . . . . . . . . . 27

[lease R23-11](#page-26-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [A.2.1 Added Requirements in R23-11](#page-26-6) . . . . . . . . . . . . . . . . . 27 [A.2.2 Changed Requirements in R23-11](#page-26-7) . . . . . . . . . . . . . . . . 27 [A.2.3 Deleted Requirements in R23-11](#page-26-8) . . . . . . . . . . . . . . . . . 27

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-26-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-26-5)

5 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

[4.1.21 \[RS\\_SWMG\\_00059\] There shall be a single set of keywords](#page-18-1) . 19 [4.1.22 \[RS\\_SWMG\\_00060\] Applicability of Naming Convention](#page-19-0) . . . . 20 [4.1.23 \[RS\\_SWMG\\_00061\] Naming convention shall be unique](#page-19-1) . . . 20

[conflicts](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[Names and Long Names construction.](#page-20-0) . . . . . . . . . . . . . 21

[be a power of two](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23

[contain non standardized elements](#page-23-0) . . . . . . . . . . . . . . . 24

[TOSAR methodology](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . 24

This document defines general rules and formats for requirements specification within

Identifiable: any model element that can have a set of attributes. Please refer to the AUTOSAR Meta Model for further and detailed explanation of this term ("Instances of this class can be referred to by their identifier (while adhering to namespace borders))". Use this term instead of "element" , "data name", etc. unless a requirement is

ARElement: As defined into AUTOSAR Meta Model: "An element that can be defined stand-alone, i.e. without being part of another element (except for packages of course).

Opposed to packages, the elements are closed sets, i.e. that in a file based description, one ARElement needs to be described completely and cannot be extended or

ARPackage: As defined into AUTOSAR Meta Model: "AUTOSAR package, allowing to

ARPackages are open sets, which means that in a file based description system, mul-

6 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

applicable to a specific Meta Model Identifiable such as Port, Data Type, etc..

create top level packages to structure the contained ARElements.

This is an extended version of MSR's SW-SYSTEM".

tiple files can be used to partially describe the contents of a package.

AUTOSAR. It shall be used as a basis for each requirements document.

<span id="page-5-0"></span>**1 Scope of Document**

<span id="page-5-1"></span>**1.1 Terminology**

completed by another file".

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implemen-

7 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

<span id="page-6-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

<span id="page-6-1"></span>**2.1 Document Conventions**

([\[1\]](#page-25-1)).

Traceability ([\[1\]](#page-25-1)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

8 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

provides.)

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:** AR AUTOSAR

ECU Electronic Control Unit HMI Human Machine Interface

RTE Real Time Environment SW-C Software Component WP Work Package

Modeling that are not included in the AUTOSAR TR Glossary.

MISRA Motor Industry Software Reliability Association

The glossary below includes acronyms and abbreviations relevant to SW-C and System

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

9 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

<span id="page-9-0"></span>**4 Requirements Specification**

<span id="page-9-1"></span>**4.1 Naming Convention Requirements**

**elements of type ARElement**

ARElement.

this requirement will be:

• prefix of the model element name • suffix of the model element name

a solution to the requirement.

idea of the purpose of the element.

**ments of type ARElement** d

*Description:*

*Supporting Material:*

*Rationale:*

c

*Rationale:* – *Use Case:* – *Dependencies:* –

This chapter describes all requirements driving the work to define the SWCModeling.

<span id="page-9-2"></span>**4.1.1 [RS\_SWMG\_00001] Distinguish Standardized vs not standardized model**

**[RS\_SWMG\_00001] Distinguish Standardized vs not standardized model ele-**

<span id="page-9-3"></span>**4.1.2 [RS\_SWMG\_00002] Name shall reflect the purpose of the model element**

*Description:* The naming convention should allow to define names that give at a glance an

5

10 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

<span id="page-9-4"></span>**[RS\_SWMG\_00002] Name shall reflect the purpose of the model element** d

The naming convention shall provide an attribute to distinguish between standardized and non standardized AUTOSAR model elements of type

Model elements are specified in the documents AUTOSAR SW-C Template, ECU-Resource Template, and System Template. Possible implementation of

• packages for standardized components (not applicable to Ports) this can be

It is necessary to avoid the creation of identical names for elements having a different purpose. For example data flow property (such as Request and Status) is needed to differentiate names that otherwise would be equal.

4

request, a value, etc..

*Dependencies:* [\[RS\\_SWMG\\_00005\]](#page-10-1) Easy creation of names

ApplicationInterfaces.doc:

<span id="page-10-0"></span>**4.1.3 [RS\_SWMG\_00005] Easy creation of names**

<span id="page-10-1"></span>**[RS\_SWMG\_00005] Easy creation of names** d

specification

PGearEngaged and PGearRequest

• Sta(status) get functional status information

Example:

Identify whether an interface and/or data element is a command, a status, a

Source : Internal document of Body Domain, AUTOSAR\_CentralLocking\_

• Hmi user request (e.g. from driver via switch, touch screen, ...)

• Dis(display) feedback status for driver information display

Semantic of keywords (e.g. "operation") in the interface/ data element names: • Cmd(command) do/activate something (e. g. from Master to Actuator)

• Req(request) demand to do/activate something (e. g. from Sensor to Master)

• Err(failure) operative/defective failure feedback (from actuator to master)

Possible solution: Model Element Names are composed by arranging

predefined keywords but may conflict with the high number of required keywords/catchwords and the need to keep names short for use cases in function development, documentation calibration and to support compiler

11 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

predefined keywords in a predefined order. This will lead to definition of a set of

*Use Case:*

*Supporting Material:*

*Description:* – *Rationale:* – *Use Case:* – *Dependencies:* –

*Supporting Material:*

c

c

<span id="page-11-0"></span>**4.1.4 [RS\_SWMG\_00006] Model Elements names shall be self-explanatory**

<span id="page-11-1"></span>**4.1.5 [RS\_SWMG\_00007] Distinguish model elements of different model ele-**

**[RS\_SWMG\_00007] Distinguish model elements of different model element sup-**

*Rationale:* Avoid merge conflicts if software component descriptions of different suppliers

*Use Case:* Usage of non standardized elements within an AUTOSAR package. If errors

12 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

appear it is request to trace the SW-C supplier responsible for that.

If solved by Naming Convention: Not applicable for ModeDeclarationGroup Prototype, DataElementPrototype, CalprmElementPrototype, Operation Prototype, ArgumentPrototype due to the required uniformity of names as

Could either be done by naming convention or by usage of other model

are joined to a system model. Brand responsibly.

precondition for connectability of ports

elements like AdminData.

The Modeling Guide should define an attribute to distinguish between model elements of different model element suppliers. This is only applicable for non

<span id="page-11-2"></span>**[RS\_SWMG\_00006] Model Elements names shall be self-explanatory** d

*Use Case:* E.g. data-element, ports, interfaces, composition, etc.

standardized model elements

*Description:* – *Rationale:* –

*Dependencies:* –

–

**ment suppliers**

*Supporting Material:*

c

**pliers** d

*Description:*

*Dependencies:*

*Supporting Material:*

c

<span id="page-12-0"></span>**4.1.6 [RS\_SWMG\_00010] Model Element Names shall follow semantic rules**

*Rationale:* By doing so, the compliancy to the naming convention would be verifiable by

[\[RS\\_SWMG\\_00048\]](#page-17-3) Easy lookup of names in databases

<span id="page-12-1"></span>**4.1.7 [RS\_SWMG\_00011] Model Element Names are composed by arranging**

<span id="page-12-3"></span>**[RS\_SWMG\_00011] Model Element Names are composed by arranging standard-**

13 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

[\[RS\\_SWMG\\_00005\]](#page-10-1) Easy creation of names [\[RS\\_SWMG\\_00034\]](#page-15-3) Usage of Unique Keywords

Modeling Guide, AI Specification

By doing so, the compliancy to the naming convention would be verifiable by name checkers or name creator tools. Names length restriction can lead to not

comprehensible names if keyword and acronyms are not standardized.

<span id="page-12-2"></span>**[RS\_SWMG\_00010] Model Element Names shall follow semantic rules** d

name checkers or name creator tools.

Modeling Guide, AI Specification

[\[RS\\_SWMG\\_00005\]](#page-10-1) Easy creation of names

*Description:* –

*Use Case:* –

**standardized keywords**

*Dependencies:*

**ized keywords** d

*Rationale:*

*Description:* –

*Use Case:* –

*Dependencies:*

*Supporting Material:*

c

*Supporting Material:*

c

<span id="page-13-0"></span>**4.1.8 [RS\_SWMG\_00012] Semantic of Model Element Names shall allow vari-**

<span id="page-13-3"></span>**[RS\_SWMG\_00012] Semantic of Model Element Names shall allow variable num-**

[\[RS\\_SWMG\\_00010\]](#page-12-2) Model Element Names shall follow semantic rules

Eng\_tqCluReqDrvSlow -> Engine Torque at Clutch Slow Request

*Description:* The number of composed keyword shall be dependent from the need of

*Rationale:* Created names shall be simple as possible but complex as required.

[\[RS\\_SWMG\\_00034\]](#page-15-3) Usage of Unique Keywords

<span id="page-13-1"></span>**4.1.9 [RS\_SWMG\_00014] Length restriction for short names of Identifiable**

*Description:* Short Names of Identifiable shall be restricted to total length of 128 characters.

14 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

Short Names partly used for the creation of C Language Names. These created names shall have a predictable maximum length to avoid tool problems. (Even if this length will greater than MISRA guideline

A rule restricting the number of characters to 128 is already present in the Meta

<span id="page-13-2"></span>**[RS\_SWMG\_00014] Length restriction for short names of Identifiable** d

recommendation it shall not be infinite.)

Model. [a-zA-Z][a-zA-Z\_0-9]{0-127}

[\[RS\\_SWMG\\_00005\]](#page-10-1) Easy creation of names

**able number of keywords**

explanation.

Modeling Guide

An example of solution:

Veh\_v -> Vehicle Speed

**ber of keywords** d

*Use Case:* –

*Dependencies:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

c

<span id="page-14-0"></span>**4.1.10 [RS\_SWMG\_00016] Names shall allow to indicate if the value is a direct**

<span id="page-14-3"></span>**[RS\_SWMG\_00016] Names shall allow to indicate if the value is a direct measure-**

<span id="page-14-1"></span>**4.1.11 [RS\_SWMG\_00017] Names shall follow the ISO 8855 for English naming.**

<span id="page-14-2"></span>**[RS\_SWMG\_00017] Names shall follow the ISO 8855 for English naming.** d

only definition in English shall be followed.

*Dependencies:* [\[RS\\_SWMG\\_00030\]](#page-15-4) Use English as Standard Language for Names.

15 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

Names should indicate if the value is measured from sensors (maybe of-set compensated and/or filtered) or calculated/estimated from a set of information

Sensor SW-C outputting a measured physical value and feeding it to another SW-C in charge of filtering it. In this case the names of data elements, ports, and interface would differ only for a keyword, and the data type could be the

Possible solution: use a dedicated keyword in the name semantic to indicate

This standard defines the principle terms of vehicle dynamics applicable (not only) to passenger cars. Definitions are provided in more than one language,

**measurement or a conditioned value**

or model based.

such information.

same.

**ment or a conditioned value** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Rationale:* – *Use Case:* –

–

c

*Rationale:* –

*Dependencies:* –

<span id="page-15-0"></span>**4.1.12 [RS\_SWMG\_00030] Use English as Standard Language for Names.**

<span id="page-15-4"></span>**[RS\_SWMG\_00030] Use English as Standard Language for Names.** d

*Rationale:* Internationality and common understanding of names and keywords.

*Use Case:* Designers of different nationality will come up with the same solution while

*Dependencies:* [\[RS\\_SWMG\\_00017\]](#page-14-2) Names shall follow the ISO 8855 for English naming.

Naming Convention 1.0 from Powertrain Domain §1.4

*Description:* No definition of architectural or implementation information shall be present into

*Rationale:* To increase the re-usability and decrease the maintenance of standard

*Use Case:* Creating different composition of components without changing any element

Naming Convention 1.0 from Powertrain Domain §1.4

*Description:* Keywords used to compose Names shall be unique. Double or multiple

*Use Case:* Automated checking of Names with respect to conformance will be possible. 5

16 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

meaning of keywords is possible unless violation of semantic rules is detected.

<span id="page-15-1"></span>**4.1.13 [RS\_SWMG\_00031] No Architectural Information in Names**

<span id="page-15-5"></span>**[RS\_SWMG\_00031] No Architectural Information in Names** d

<span id="page-15-2"></span>**4.1.14 [RS\_SWMG\_00034] Usage of Unique Keywords**

<span id="page-15-3"></span>**[RS\_SWMG\_00034] Usage of Unique Keywords** d

names.

name.

*Dependencies:* –

*Rationale:* –

*Supporting Material:*

c

elements.

*Description:* English language shall be used for names and acronyms.

defining new names.

*Supporting Material:*

c

4

Naming Convention 1.0 from Powertrain Domain §1.4

Naming Convention 1.0 from Powertrain Domain §2

<span id="page-16-1"></span>**4.1.16 [RS\_SWMG\_00040] Avoid sequences of underscores characters.**

*Description:* Avoid sequences of underscore characters directly after each other [\_\_].

Naming Convention 1.0 from Powertrain Domain §2

17 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

**[RS\_SWMG\_00040] Avoid sequences of underscores characters.** d

<span id="page-16-0"></span>**4.1.15 [RS\_SWMG\_00039] Avoid usage of Trailing underscores**

**[RS\_SWMG\_00039] Avoid usage of Trailing underscores** d

characters in the name

*Rationale:* Waste of characters space.

*Description:* Names shall not end with an underscore [\_] character.

standardized keywords

[\[RS\\_SWMG\\_00010\]](#page-12-2) Model Element Names shall follow semantic rules [\[RS\\_SWMG\\_00011\]](#page-12-3) Model Element Names are composed by arranging

AUTOSAR tool such as RTE generates the name with the "\_" to indicate the information flow path across the AR layer. This will facilitate the better understanding for tool generated names and also with limitation to number of

*Dependencies:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

c

<span id="page-17-0"></span>**4.1.17 [RS\_SWMG\_00041] Do not rely on uppercase/lowercase difference only.**

**[RS\_SWMG\_00041] Do not rely on uppercase/lowercase difference only.** d

*Rationale:* Human user can easily mix up names that differ only for capitalization

Naming Convention 1.0 from Powertrain Domain §2

*Description:* Avoid distinguish Names only from uppercase/lowercase format

<span id="page-17-1"></span>**4.1.18 [RS\_SWMG\_00048] Easy lookup of names in databases**

[\[RS\\_SWMG\\_00005\]](#page-10-1) Easy creation of names

<span id="page-17-2"></span>**4.1.19 [RS\_SWMG\_00049] Support Identifiable already present in the MasterTa-**

<span id="page-17-4"></span>**[RS\_SWMG\_00049] Support Identifiable already present in the MasterTable** d

shall be supported by the Modelling Rules.

All model element types that are used in the Master Table such as Sender Receiver interfaces, DataElements, DataTypes, Unit, Component Types, etc.

AI Specification is a place-holder for Identifiable that are listed in that file

18 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

<span id="page-17-3"></span>**[RS\_SWMG\_00048] Easy lookup of names in databases** d

*Use Case:* – *Dependencies:* –

*Description:* – *Rationale:* – *Use Case:* – *Dependencies:* –

**ble**

*Rationale:* – *Use Case:* – *Dependencies:* –

*Description:*

*Supporting Material:*

c

*Supporting Material:*

c

*Supporting Material:*

c

<span id="page-18-0"></span>**4.1.20 [RS\_SWMG\_00054] Provide guidelines how to resolve name conflicts**

*Description:* The modelling guide should provide guidelines how to resolve name conflicts

One possible implementation of this requirement is the use of prefixes. To define a PrimitiveTypeWithSemantics a CompuMethod definition is also

The prefix solution has the disadvantage of increasing the length of the names

necessary. Using the prefix solution, the names could look like:

CompuMethode: Compu\_Veh\_v used for vehicle speed data type

PrimitiveTypeWithSemantic : Veh\_v used for vehicle speed

Interface If\_Veh\_v Interface for vehicle speed

<span id="page-18-1"></span>**4.1.21 [RS\_SWMG\_00059] There shall be a single set of keywords**

*Description:* The modelling guide shall provide a list of standardized keywords

*Rationale:* To ensure uniqueness of the naming convention all keywords shall be collected

19 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

A possible solution is to use a separate document as development

work-product for keywords and include the finalized list of keywords only when a milestone of the Modelling Guide document is needed. This would save the Modelling Guide from frequent iterations resulting from discussions and

<span id="page-18-3"></span>**[RS\_SWMG\_00059] There shall be a single set of keywords** d

evolutions of the keyword list.

in one keyword list

and could lead to a violation of [\[RS\\_SWMG\\_00014\]](#page-13-2). Another possible solution is the use of sub packages.

<span id="page-18-2"></span>**[RS\_SWMG\_00054] Provide guidelines how to resolve name conflicts** d

between related elements.

*Rationale:* – *Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

*Supporting Material:*

c

<span id="page-19-0"></span>**4.1.22 [RS\_SWMG\_00060] Applicability of Naming Convention**

parties shall use the same naming convention.

[\[RS\\_SWMG\\_00005\]](#page-10-1) Easy creation of names,

[\[RS\\_SWMG\\_00034\]](#page-15-3) Usage of Unique Keywords

should not limit the claim of the standard.

<span id="page-19-1"></span>**4.1.23 [RS\_SWMG\_00061] Naming convention shall be unique**

<span id="page-19-3"></span>**[RS\_SWMG\_00061] Naming convention shall be unique** d

1. Support distributed development

3. Avoid misuse of signals.

same mindset.

names by application of the same rules.

characteristics.

Naming convention must be applicable to all vehicle application domains

1. In open environments where arbitrary parties are willing to cooperate all

2. If dedicated naming conventions for specific domains or parties would be supported, the acceptance of the conventions would be very low. Many parties would argue, that they need a specific convention for their area.

[\[RS\\_SWMG\\_00002\]](#page-9-4) Name shall reflect the purpose of the model element,

The global acceptance of the universal naming conventions will take time but

Naming conventions must state clear and deterministic rules for the creation of

2. Avoid definition of redundant signals since different developers will create

5. Enhance readability since all developers / users of the names develop the

names such that names can be uniquely determined from signal

4. Enable consistency checks and tool-based processing of names.

5

20 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

[\[RS\\_SWMG\\_00006\]](#page-11-2) Model Elements names shall be self-explanatory,

<span id="page-19-2"></span>**[RS\_SWMG\_00060] Applicability of Naming Convention** d

of AUTOSAR

*Description:*

*Rationale:*

*Use Case:* –

*Dependencies:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:* –

c

4

[\[RS\\_SWMG\\_00031\]](#page-15-5) No Architectural Information in Names

[\[RS\\_SWMG\\_00059\]](#page-18-3) There shall be a single set of keywords

<span id="page-20-0"></span>**4.1.24 [RS\_SWMG\_00062] Naming Convention shall rule Short Names and**

**[RS\_SWMG\_00062] Naming Convention shall rule Short Names and Long Names**

constructions and encourage elements reusage in AI domain.

[\[RS\\_SWMG\\_00002\]](#page-9-4) Name shall reflect the purpose of the model element,

[\[RS\\_SWMG\\_00006\]](#page-11-2) Model Elements names shall be self-explanatory, [\[RS\\_SWMG\\_00010\]](#page-12-2) Model Element Names shall follow semantic rules, [\[RS\\_SWMG\\_00011\]](#page-12-3) Model Element Names are composed by arranging

[\[RS\\_SWMG\\_00006\]](#page-11-2) Model Elements names shall be self-explanatory creation

[\[RS\\_SWMG\\_00012\]](#page-13-3) Semantic of Model Element Names shall allow variable

5

[\[RS\\_SWMG\\_00016\]](#page-14-3) Names shall allow to indicate if the value is a direct

5

21 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

*Description:* Naming conventions shall rule short names and long names construction through a clear set of rules and recommendations.

*Rationale:* To support clear and understandable short names and long names

[\[RS\\_SWMG\\_00034\]](#page-15-3) Usage of Unique Keywords

standardized keywords

**Long Names construction.**

of names,

standardized keywords

measurement or a conditioned value

number of keywords

measurement or a conditioned value

[\[RS\\_SWMG\\_00002\]](#page-9-4) Name shall reflect the purpose of the model element,

[\[RS\\_SWMG\\_00006\]](#page-11-2) Model Elements names shall be self-explanatory, [\[RS\\_SWMG\\_00010\]](#page-12-2) Model Element Names shall follow semantic rules, [\[RS\\_SWMG\\_00011\]](#page-12-3) Model Element Names are composed by arranging

[\[RS\\_SWMG\\_00016\]](#page-14-3) Names shall allow to indicate if the value is a direct

[\[RS\\_SWMG\\_00054\]](#page-18-2) Provide guidelines how to resolve name conflicts

Idea behind the requirement is that the name for a signal can be uniquely determined from the characteristics of a signal like provider, physical unit, ... .

*Dependencies:*

*Supporting Material:*

**construction.** d

*Use Case:* –

*Dependencies:*

c

4

[\[RS\\_SWMG\\_00059\]](#page-18-3) There shall be a single set of keywords

[\[RS\\_SWMG\\_00060\]](#page-19-2) Applicability of Naming Convention [\[RS\\_SWMG\\_00061\]](#page-19-3) Naming Conventionshall be unique

*Description:* The Modelling Guide shall specify the Package structure used for standardized

22 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

The modelling guide should specify the packages for DataTypes, Sender ReceiverInterfaces, etc. that are used in the specification of the Functional

*Rationale:* Model Exchange without path conflicts if standardized M1 AUTOSAR model

[\[RS\\_SWMG\\_00034\]](#page-15-3) Usage of Unique Keywords

Modeling Guide, Meta Model, AI Specification

<span id="page-21-1"></span>**4.2.1 [RS\_SWMG\_00052] Definition of Package Structure**

**[RS\_SWMG\_00052] Definition of Package Structure** d

AUTOSAR Elements

elements are used.

Interfaces

–

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-21-0"></span>**4.2 Modeling Requirements**

c

4

[\[RS\\_SWMG\\_00049\]](#page-17-4) Support Identifiable already present in the Master Table

[\[RS\\_SWMG\\_00054\]](#page-18-2) Provide guidelines how to resolve name conflicts

<span id="page-22-0"></span>**4.2.2 [RS\_SWMG\_00053] Model shall be compliant to the Meta Model**

The AUTOSAR Meta Model defines the structure of AUTOSAR models. Since the MasterTable contains the data to describe the specification of every Domain in the Application Interfaces, it has to be kept consistent with the Meta Model. All model elements attributes shall be used like the Meta Model defines it.

<span id="page-22-1"></span>**4.2.3 [RS\_SWMG\_00055] Continuous Data Type resolution should be a power**

**[RS\_SWMG\_00055] Continuous Data Type resolution should be a power of two** d

For cost reasons, in a majority of the commercially available processors on the market today there is no hardware support for floating-point arithmetic. To avoid

In a SWC algorithm, apply a gain having a resolution of 0.001/lsb to a variable of type UInt16 having a resolution of 0,004/lsb, to obtain a result having the

In this case, besides the multiplication and range saturation needed to apply the gain, a divide by 1000 is needed to rescale the result to requested resolution. By converting the operands to power of two resolutions i.e. 2-8/lsb for the variable and 2-10/lsb for the gain, rescaling will be performed by a logical shift right of 10 bits (one instruction cycle in some microprocessors), with no

or limit software emulation of such feature, that would lead to software execution overhead, fixed-point (integer) mathematics is commonly used. A large portion of processors do not even have hardware support for integer multiplication. By assigning to fixed point (integer) numbers a resolution expressed by a power of two, software emulation of multiplication and divide is

reduced only to those operation functionally needed by the algorithm.

*Description:* Continuous Data Type resolution should be a power of two, either as a

accuracy loss with respect to the first solution.

23 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

**[RS\_SWMG\_00053] Model shall be compliant to the Meta Model** d

*Description:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

c

*Rationale:* – *Use Case:* – *Dependencies:* –

**of two**

Meta Model

magnitude or inverse.

same resolution.

<span id="page-23-0"></span>**4.2.4 [RS\_SWMG\_00056] Standardized model elements shall not contain non**

**[RS\_SWMG\_00056] Standardized model elements shall not contain non stan-**

*Description:* Standardized model elements shall not contain non standardized elements. *Rationale:* To avoid confusion it is necessary that an element is completely standardized,

A proposed solution to the conflict is the following:

• Define a new non standardized composition type that contains the

• Interfaces of such composition can be all ports of the standardized component type plus the additional non standardized ports.

<span id="page-23-1"></span>**4.2.5 [RS\_SWMG\_00057] Modeling Guide shall support the AUTOSAR method-**

**[RS\_SWMG\_00057] Modeling Guide shall support the AUTOSAR methodology** d

*Description:* Modelling Guide shall give guidelines that re-usability of model elements shall

removed, maintenance of the data will be improved.

*Use Case:* Defining Data Elements of different Interface with the same Data Type, if the

24 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

By exploiting the full possibilities of the AUTOSAR methodology, conflicts due to inconsistencies will be less probable, unnecessary redundancies will be

be exploited as much as possible.

same range and resolution is used.

AUTOSAR Meta Model.

standardized component type and additional non standardized components.

**standardized elements**

even not partially.

**dardized elements** d

*Use Case:* – *Dependencies:* –

**ology**

*Dependencies:* –

*Rationale:*

*Supporting Material:*

c

*Supporting Material:*

c

25 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

<span id="page-24-0"></span>**5 Requirements Tracing**

N/A

<span id="page-25-0"></span>**6 References**

<span id="page-25-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

26 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling

<span id="page-26-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**TOSAR Release R24-11**

<span id="page-26-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-26-4"></span>**A.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

<span id="page-26-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-26-8"></span>**A.2.3 Deleted Requirements in R23-11**

<span id="page-26-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-26-2"></span>**A.1.1 Added Requirements in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-26-1"></span>**A.1 Traceable item history of this document according to AU-**

<span id="page-26-5"></span>**A.2 Traceable item history of this document according to AU-**

27 of 27 Document ID 267: AUTOSAR\_CP\_RS\_SWCModeling