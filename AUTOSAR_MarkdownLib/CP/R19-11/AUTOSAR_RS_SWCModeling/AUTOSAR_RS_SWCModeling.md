No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

official documents.

domain.

Changed Document Status from

 New format for Requirement Tables adopted to fill the goal of complete traceability among AUTOSAR

 Official Requirements Identification procedure introduced according to

the Standardization Template. Naming Convention Requirements extended to cover Long Names

Renaming of tags, accordingly with

one Methodology group

1 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on SW-C and

System Modeling

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 267

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

 The following requirements have been removed: MG015, MG050 The following requirements have been added: MG059, MG060,

 Length limitation of short names in MG014 set to 128 characters

Legal disclaimer revised

Legal disclaimer revised

MG061

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

3 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

1 [Scope of Document............................................................................................](#page-5-0) 6

2 Conventions to be used [.....................................................................................](#page-6-0) 7

3 [Acronyms and Abbreviations..............................................................................](#page-7-0) 8

4 Naming Convention Requirements [....................................................................](#page-8-0) 9 4.1 [\[RS\\_SWMG\\_00001\] Distinguish Standardized vs not standardized](#page-8-1) 

4.2 [\[RS\\_SWMG\\_00002\] Name shall reflect the purpose of the model](#page-8-2) 

4.5 [\[RS\\_SWMG\\_00007\] Distinguish model elements of different model](#page-9-2) 

4.6 [\[RS\\_SWMG\\_00010\] Model Element](#page-10-0) Names shall follow semantic

4.8 [\[RS\\_SWMG\\_00012\] Semantic of Model Element](#page-10-2) Names shall allow

4.10 [\[RS\\_SWMG\\_00016\] Names shall allow to indicate if the value is a](#page-11-1) 

4.11 [\[RS\\_SWMG\\_00017\] Names shall follow the ISO 8855 for English](#page-11-2) 

4.9 [\[RS\\_SWMG\\_00014\] Length restriction for short names](#page-11-0) of Identifiable.. 12

4.12 [\[RS\\_SWMG\\_00030\] Use English as Standard Language for Names.](#page-12-0) .. 13 4.13 [\[RS\\_SWMG\\_00031\] No Architectural Information in Names.................](#page-12-1) 13 4.14 [\[RS\\_SWMG\\_00034\] Usage of Unique Keywords..................................](#page-12-2) 13 4.15 [\[RS\\_SWMG\\_00039\] Avoid usage of Trailing underscores](#page-13-0) .................... 14 4.16 [\[RS\\_SWMG\\_00040\] Avoid sequences of underscores characters........](#page-13-1) 14 4.17 [\[RS\\_SWMG\\_00041\] Do not rely on uppercase/lowercase difference](#page-13-2) 

4.18 [\[RS\\_SWMG\\_00048\] Easy lookup of names in databases.....................](#page-13-3) 14

4.20 [\[RS\\_SWMG\\_00054\] Provide guidelines how to resolve name conflicts](#page-14-1) 15 4.21 [\[RS\\_SWMG\\_00059\] There shall be a](#page-14-2) single set of keywords ............... 15 4.22 [\[RS\\_SWMG\\_00060\] Applicability of Naming Convention......................](#page-15-0) 16 4.23 [\[RS\\_SWMG\\_00061\] Naming convention shall be unique](#page-15-1) ..................... 16 4.24 [\[RS\\_SWMG\\_00062\] Naming Convention shall rule Short Names and](#page-16-0) 

4.19 [\[RS\\_SWMG\\_00049\] Support Identifiable already present in the](#page-14-0) 

4.7 [\[RS\\_SWMG\\_00011\] Model Element](#page-10-1) Names are composed by

model elements of type ARElement [........................................................](#page-8-1) 9

[element....................................................................................................](#page-8-2) 9

element suppliers [..................................................................................](#page-9-2) 10

[rules.......................................................................................................](#page-10-0) 11

[arranging standardized keywords..........................................................](#page-10-1) 11

[variable number of keywords.................................................................](#page-10-2) 11

[direct measurement or a conditioned value...........................................](#page-11-1) 12

[naming...................................................................................................](#page-11-2) 12

[only........................................................................................................](#page-13-2) 14

[MasterTable...........................................................................................](#page-14-0) 15

[Long Names construction......................................................................](#page-16-0) 17

power of two [..........................................................................................](#page-18-3) 19

4.3 [\[RS\\_SWMG\\_00005\] Easy creation of names........................................](#page-9-0) 10 4.4 [\[RS\\_SWMG\\_00006\] Model Elements names shall be self-explanatory](#page-9-1) 10

1.1 [Terminology.............................................................................................](#page-5-1) 6

**Table of Contents**

4 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

5.3 [\[RS\\_SWMG\\_00055\] Continuous Data Type resolution should be a](#page-18-3) 

5 Modeling Requirements [...................................................................................](#page-18-0) 19

5.1 [\[RS\\_SWMG\\_00052\] Definition of Package Structure............................](#page-18-1) 19 5.2 [\[RS\\_SWMG\\_00053\] Model shall be compliant to the Meta Model](#page-18-2) ........ 19

5.4 [\[RS\\_SWMG\\_00056\] Standardized model elements shall not contain](#page-19-0) 

5.5 [\[RS\\_SWMG\\_00057\] Modeling Guide shall support the AUTOSAR](#page-19-1) 

6 [References.......................................................................................................](#page-20-0) 21

6.1 [Deliverables of AUTOSAR.....................................................................](#page-20-1) 21

[non standardized elements....................................................................](#page-19-0) 20

methodology [..........................................................................................](#page-19-1) 20

5 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

This document defines general rules and formats for requirements specification

**Identifiable**: any model element that can have a set of attributes. Please refer to the AUTOSAR Meta Model for further and detailed explanation of this term ("Instances of this class can be referred to by their identifier (while adhering to namespace borders))". Use this term instead of "element" , "data name", etc. unless a requirement is applicable to a specific Meta Model Identifiable such as Port, Data

**ARElement**: As defined into AUTOSAR Meta Model: "An element that can be defined stand-alone, i.e. without being part of another element (except for packages

Opposed to packages, the elements are closed sets, i.e. that in a file based description, one ARElement needs to be described completely and cannot be

**ARPackage**: As defined into AUTOSAR Meta Model: "AUTOSAR package, allowing

ARPackages are open sets, which means that in a file based description system,

to create top level packages to structure the contained ARElements.

This is an extended version of MSR's SW-SYSTEM".

multiple files can be used to partially describe the contents of a package.

<span id="page-5-1"></span>within AUTOSAR. It shall be used as a basis for each requirements document.

<span id="page-5-0"></span>**1 Scope of Document**

extended or completed by another file".

**1.1 Terminology**

Type, etc..

of course).

6 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and

SHALL NOT: This phrase means that the definition is an absolute

MUST NOT: This phrase means that the definition is an absolute

prohibition of the specification due to legal constraints.

SHALL: This word means that the definition is an absolute requirement of

MUST: This word means that the definition is an absolute requirement of

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation,

interoperate with another implementation, which does include the option,

implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the

which does not include a particular option, MUST be prepared to

though perhaps with reduced functionality. In the same vein an

option (except, of course, for the feature the option provides.)

<span id="page-6-0"></span>**2 Conventions to be used**

the specification.

Internet Engineering Task Force IETF).

prohibition of the specification.

the specification due to legal issues.

before choosing a different course.

any behavior described with this label.

"OPTIONAL" in this document are to be interpreted as:

specified in [1].

7 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Acronyms and Abbreviations**

AR: AUTOSAR

 SW-C: Software Component WP: Work Package

 ECU: Electronic Control Unit HMI: Human Machine Interface

RTE: Real Time Environment

MISRA: Motor Industry Software Reliability Association

8 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Naming Convention Requirements**

ARElement.

⌈

<span id="page-8-2"></span>⌋()

⌈

<span id="page-8-3"></span>⌋()

*Type:* valid

*Rationale:* -- *Use Case:* -- *Dependencies:* --

**model element**

*Type:* valid

*Dependencies:* ⌋[\(\)](#page-8-3)

<span id="page-8-1"></span>**4.1 [RS\_SWMG\_00001] Distinguish Standardized vs not standardized model elements of type ARElement**

*Description:* The naming convention shall provide an attribute to distinguish between

*Supporting Material:* Model elements are specified in the documents AUTOSAR SW-C Template, ECU-Resource Template, and System Template. Possible implementation of this requirement will be:

**4.2 [RS\_SWMG\_00002] Name shall reflect the purpose of the** 

an idea of the purpose of the element.

PGearEngaged and PGearRequest

request, a value, etc..

*Supporting Material:* Source : Internal document of Body Domain,

Example:

names:

Master)

*Description:* The naming convention should allow to define names that give at a glance

*Rationale:* It is necessary to avoid the creation of identical names for elements having a

*Use Case:* Identify whether an interface and/or data element is a command, a status, a

[\[RS\\_SWMG\\_00005\] Easy creation](#page-8-3) of names

AUTOSAR\_CentralLocking\_ApplicationInterfaces.doc:

different purpose. For example data flow property (such as Request and Status) is needed to differentiate names that otherwise would be equal.

Semantic of keywords (e.g. "operation") in the interface/ data element

• Cmd(command) do/activate something (e. g. from Master to Actuator) • Req(request) demand to do/activate something (e. g. from Sensor to

• Err(failure) operative/defective failure feedback (from actuator to master)

• Hmi user request (e.g. from driver via switch, touch screen,…) • Dis(display) feedback status for driver information display

requirement.

standardized and non standardized AUTOSAR model elements of type

- prefix of the model element name - suffix of the model element name

- packages for standardized components (not

applicable to Ports) this can be a solution to the

9 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

• Sta(status) get functional status information

predefined keywords in a predefined order. This will lead to definition of a set of predefined keywords but may conflict with the high number of required keywords/catchwords and the need to keep names short for use cases in function development, documentation calibration and to support compiler

<span id="page-9-0"></span>**4.3 [RS\_SWMG\_00005] Easy creation of names**

specification

*Supporting Material:* Possible solution: Model Element Names are composed by arranging

**4.4 [RS\_SWMG\_00006] Model Elements names shall be self-**

**4.5 [RS\_SWMG\_00007] Distinguish model elements of different** 

*Description:* The Modeling Guide should define an attribute to distinguish between model elements of different model element suppliers.

*Use Case:* Usage of non standardized elements within an AUTOSAR package. If errors

*Rationale:* Avoid merge conflicts if software component descriptions of different suppliers are joined to a system model.

Brand responsibly.

*Dependencies:* If solved by Naming Convention: Not applicable for

elements like AdminData.

This is only applicable for non standardized model elements

ModeDeclarationGroupPrototype, DataElementPrototype,

appear it is request to trace the SW-C supplier responsible for that.

CalprmElementPrototype, OperationPrototype, ArgumentPrototype due to the required uniformity of names as precondition for connectability of ports

*Use Case:* E.g. data-element, ports, interfaces, composition, etc.

⌈

<span id="page-9-4"></span><span id="page-9-1"></span>⌋()

⌈

<span id="page-9-2"></span>⌋()

⌈

<span id="page-9-3"></span>⌋()

*Type:* valid *Description:* -- *Rationale:* -- *Use Case:* -- *Dependencies:* --

**explanatory**

*Type:* valid *Description:* -- *Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

**model element suppliers**

10 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

*Supporting Material:* Could either be done by naming convention or by usage of other model

<span id="page-10-0"></span>**4.6 [RS\_SWMG\_00010] Model Element Names shall follow**

*Rationale:* By doing so, the compliancy to the naming convention would be verifiable by

[\[RS\\_SWMG\\_00005\] Easy creation](#page-8-3) of names

**4.7 [RS\_SWMG\_00011] Model Element Names are composed by** 

*Rationale:* By doing so, the compliancy to the naming convention would be verifiable by

[\[RS\\_SWMG\\_00005\] Easy creation](#page-8-3) of names

**4.8 [RS\_SWMG\_00012] Semantic of Model Element Names shall** 

*Description:* The number of composed keyword shall be dependent from the need of

[\[RS\\_SWMG\\_00005\] Easy creation](#page-8-3) of names

*Rationale:* Created names shall be simple as possible but complex as required.

[\[RS\\_SWMG\\_00034\] Usage of Unique Keywords](#page-12-3)

Names length restriction can lead to not comprehensible names if keyword

name checkers or name creator tools.

and acronyms are not standardized.

[\[RS\\_SWMG\\_00048\] Easy lookup](#page-13-4) of names in databases

name checkers or name creator tools.

**semantic rules** 

*Type:* valid *Description:* --

*Use Case:* -- *Dependencies:* ⌋[\(\)](#page-8-3)

*Type:* valid *Description:* --

*Use Case:* -- *Dependencies:* ⌋[\(\)](#page-8-3)

*Type:* valid

*Use Case:* -- *Dependencies:* ⌋[\(\)](#page-8-3)

⌋[\(\)](#page-13-4)

*Supporting Material:* Modeling Guide, AI Specification

**arranging standardized keywords**

⌋[\(\)](#page-12-3)

*Supporting Material:* Modeling Guide, AI Specification

**allow variable number of keywords** 

explanation.

⌋[\(\)](#page-9-3)

⌋[\(\)](#page-12-3)

⌈

<span id="page-10-3"></span><span id="page-10-1"></span>⌋()

⌈

<span id="page-10-2"></span>⌋()

⌈

11 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

[\[RS\\_SWMG\\_00010\] Model Element](#page-9-3) Names shall follow semantic rules

[\[RS\\_SWMG\\_00034\] Usage of Unique Keywords](#page-12-3)

Eng\_tqCluReqDrvSlow -> Engine Torque at Clutch Slow Request

created names shall have a predictable maximum length to avoid tool problems. (Even if this length will greater than MISRA guideline

An example of solution:

Veh\_v -> Vehicle Speed

characters.

**4.9 [RS\_SWMG\_00014] Length restriction for short names of** 

*Description:* Short Names of Identifiable shall be restricted to total length of 128

recommendation it shall not be infinite.)

*Rationale:* Short Names partly used for the creation of C Language Names. These

*Supporting Material:* A rule restricting the number of characters to 128 is already present in the MetaModel. [a-zA-Z][a-zA-Z\_0-9]{0-127}

**4.10[RS\_SWMG\_00016] Names shall allow to indicate if the value is** 

*Description:* Names should indicate if the value is measured from sensors (maybe of-set

*Use Case:* Sensor SW-C outputting a measured physical value and feeding it to another

*Supporting Material:* Possible solution: use a dedicated keyword in the name semantic to indicate

**4.11[RS\_SWMG\_00017] Names shall follow the ISO 8855 for English** 

compensated and/or filtered) or calculated/estimated from a set of

SW-C in charge of filtering it. In this case the names of data elements, ports, and interface would differ only for a keyword, and the data type could be the

only) to passenger cars. Definitions are provided in more than one language,

**a direct measurement or a conditioned value**

information or model based.

same.

such information.

*Supporting Material:* Modeling Guide

**Identifiable**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* --

**naming.**

*Type:* Valid

<span id="page-11-0"></span>⌋()

⌈

<span id="page-11-4"></span><span id="page-11-1"></span>⌋()

⌈

<span id="page-11-3"></span><span id="page-11-2"></span>⌋()

⌈

12 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

*Description:* This standard defines the principle terms of vehicle dynamics applicable (not

only definition in English shall be followed.

**4.12[RS\_SWMG\_00030] Use English as Standard Language for** 

*Rationale:* Internationality and common understanding of names and keywords. *Use Case:* Designers of different nationality will come up with the same solution while

**4.13[RS\_SWMG\_00031] No Architectural Information in Names**

*Description:* No definition of architectural or implementation information shall be present

*Use Case:* Creating different composition of components without changing any element

*Rationale:* To increase the re-usability and decrease the maintenance of standard

*Description:* English language shall be used for names and acronyms.

defining new names.

into names.

elements.

detected.

⌋[\(\)](#page-10-3)

name.

*Supporting Material:* Naming Convention 1.0 from Powertrain Domain §1.4

*Supporting Material:* Naming Convention 1.0 from Powertrain Domain §1.4

**4.14[RS\_SWMG\_00034] Usage of Unique Keywords**

[\[RS\\_SWMG\\_00030\] Use English as Standard Language for Names.](#page-12-4) 

[RS\_SWMG\_00017] Names shall [follow the ISO 8855 for English naming.](#page-11-3)

*Rationale:* -- *Use Case:* -- *Dependencies:* ⌋[\(\)](#page-12-4)

*Supporting Material:* --

**Names.** 

*Type:* Valid

*Dependencies:* ⌋[\(\)](#page-11-3)

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* ⌋[\(\)](#page-9-3)

<span id="page-12-4"></span><span id="page-12-0"></span>⌋()

⌈

<span id="page-12-5"></span><span id="page-12-1"></span>⌋()

⌈

<span id="page-12-3"></span><span id="page-12-2"></span>⌋()

⌈

13 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

*Use Case:* Automated checking of Names with respect to conformance will be possible.

*Description:* Keywords used to compose Names shall be unique. Double or multiple

meaning of keywords is possible unless violation of semantic rules is

[\[RS\\_SWMG\\_00010\] Model Element](#page-9-3) Names shall follow semantic rules

[\[RS\\_SWMG\\_00011\] Model Element](#page-10-3) Names are composed by arranging

information flow path across the AR layer . This will facilitate the better understanding for tool generated names and also with limitation to number of

[standardized](#page-10-3) keywords *Supporting Material:* Naming Convention 1.0 from Powertrain Domain §1.4

**4.15[RS\_SWMG\_00039] Avoid usage of Trailing underscores**

*Rationale:* AUTOSAR tool such as RTE generates the name with the "\_" to indicate the

*Description:* Names shall not end with an underscore [\_] character.

characters in the name

*Supporting Material:* Naming Convention 1.0 from Powertrain Domain §2

*Supporting Material:* Naming Convention 1.0 from Powertrain Domain §2

**4.17[RS\_SWMG\_00041] Do not rely on uppercase/lowercase** 

*Description:* Avoid distinguish Names only from uppercase/lowercase format *Rationale:* Human user can easily mix up names that differ only for capitalization

**4.18[RS\_SWMG\_00048] Easy lookup of names in databases**

*Supporting Material:* Naming Convention 1.0 from Powertrain Domain §2

**4.16[RS\_SWMG\_00040] Avoid sequences of underscores**

*Description:* Avoid sequences of underscore characters directly after each other [\_\_].

<span id="page-13-0"></span>⌋()

⌈

<span id="page-13-1"></span>⌋()

⌈

<span id="page-13-2"></span>⌋()

⌈

<span id="page-13-4"></span><span id="page-13-3"></span>⌋()

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**characters.** 

*Type:* Valid

**difference only.** 

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Use Case:* -- *Dependencies:* --

*Rationale:* Waste of characters space.

14 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

*Type:* Valid *Description:* -- *Rationale:* -- *Use Case:* -- *Dependencies:* -- *Supporting Material:* ⌋[\(\)](#page-8-3)

**MasterTable** 

*Type:* valid

*Rationale:* -- *Use Case:* -- *Dependencies:* --

**conflicts** 

*Type:* valid

*Rationale:* -- *Use Case:* -- *Dependencies:* --

<span id="page-14-0"></span>⌋()

⌈

<span id="page-14-1"></span>⌋()

⌈

<span id="page-14-2"></span>⌋()

⌈

15 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

**4.21[RS\_SWMG\_00059] There shall be a single set of keywords**

[\[RS\\_SWMG\\_00005\] Easy creation](#page-8-3) of names

**4.19[RS\_SWMG\_00049] Support Identifiable already present in the** 

*Description:* All model element types that are used in the Master Table such as

*Supporting Material:* AI Specification is a place-holder for Identifiable that are listed in that file

**4.20[RS\_SWMG\_00054] Provide guidelines how to resolve name** 

between related elements.

*Description:* The modelling guide should provide guidelines how to resolve name conflicts

*Supporting Material:* One possible implementation of this requirement is the use of prefixes. To

Interface If\_Veh\_v Interface for vehicle speed

Types, etc. shall be supported by the Modelling Rules.

SenderReceiver interfaces, DataElements, DataTypes, Unit, Component

define a PrimitiveTypeWithSemantics a CompuMethod definition is also

The prefix solution has the disadvantage of increasing the length of the

necessary. Using the prefix solution, the names could look like: PrimitiveTypeWithSemantic : Veh\_v used for vehicle speed CompuMethode: Compu\_Veh\_v used for vehicle speed data type

names and could lead to a violation of RS\_SWMG\_00014. Another possible solution is the use of sub packages.

product for keywords and include the finalized list of keywords only when a milestone of the Modelling Guide document is needed. This would save the Modelling Guide from frequent iterations resulting from discussions and

*Description:* The modelling guide shall provide a list of standardized keywords *Rationale:* To ensure uniqueness of the naming convention all keywords shall be

*Supporting Material:* A possible solution is to use a separate document as development work-

*Description:* Naming convention must be applicable to all vehicle application domains

*Dependencies:* [\[RS\\_SWMG\\_00002\] Name shall](#page-8-2) reflect the purpose of the

cooperate all parties shall use the same naming convention.

[\[RS\\_SWMG\\_00005\] Easy creation](#page-8-3) of names,

[\[RS\\_SWMG\\_00034\] Usage of Unique Keywords](#page-12-3)

will take time but should not limit the claim of the standard.

2) If dedicated naming conventions for specific domains or parties would be supported, the acceptance of the conventions would be very low. Many parties would argue, that they need a specific convention for their area.

[\[RS\\_SWMG\\_00006\] Model Elements names shall be self-](#page-9-4)

collected in one keyword list

evolutions of the keyword list.

of AUTOSAR

[model element](#page-8-2),

[explanatory](#page-9-4),

characteristics.

same mindset.

*Rationale:* 1) Support distributed development

⌋[\(\)](#page-8-3)

⌋[\(\)](#page-9-4)

⌋[\(\)](#page-12-3)

**4.22[RS\_SWMG\_00060] Applicability of Naming Convention** 

*Rationale:* 1) In open environments where arbitrary parties are willing to

*Supporting Material:* The global acceptance of the universal naming conventions

**4.23[RS\_SWMG\_00061] Naming convention shall be unique**

*Type:* valid

*Use Case:* -- *Dependencies:* --

*Type:* valid

*Use Case:* --

*Type:* valid

<span id="page-15-0"></span>⌋()

⌈

<span id="page-15-1"></span>⌋()

⌈

16 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

names by application of the same rules.

3) Avoid misuse of signals.

*Description:* Naming conventions must state clear and deterministic rules for the creation

of names such that names can be uniquely determined from signal

4) Enable consistency checks and tool-based processing of names.

2) Avoid definition of redundant signals since different developers will create

5) Enhance readability since all developers / users of the names develop the

*Dependencies:* [\[RS\\_SWMG\\_00002\] Name shall](#page-8-2) reflect the purpose of the

[arranging standardized](#page-10-3) keywords

*Supporting Material:* **Idea behind the requirement is that the name for a signal** 

**4.24[RS\_SWMG\_00062] Naming Convention shall rule Short Names** 

*Description:* Naming conventions shall rule short names and long names construction through a clear set of rules and recommendations.

constructions and encourage elements reusage in AI domain.

[\[RS\\_SWMG\\_00006\] Model Elements names shall be self-](#page-9-4)

[\[RS\\_SWMG\\_00006\] Model Elements names shall be self-](#page-9-4)

[\[RS\\_SWMG\\_00010\] Model Element](#page-9-3) Names shall follow

*Rationale:* To support clear and understandable short names and long names

*Dependencies:* [\[RS\\_SWMG\\_00002\] Name shall](#page-8-2) reflect the purpose of the

[explanatory](#page-9-4) creation of names,

[a direct measurement or a conditioned value](#page-11-4)

[\[RS\\_SWMG\\_00034\] Usage of Unique Keywords](#page-12-3)

[\[RS\\_SWMG\\_00006\] Model Elements names shall be self-](#page-9-4)

[\[RS\\_SWMG\\_00010\] Model Element](#page-9-3) Names shall follow

[\[RS\\_SWMG\\_00011\] Model Element](#page-10-3) Names are composed by

[\[RS\\_SWMG\\_00016\] Names shall allow to](#page-11-4) indicate if the value is

[\[RS\\_SWMG\\_00031\] No Architectural](#page-12-5) Information in Names

[RS\_SWMG\_00054] Provide guidelines how to resolve name

[RS\_SWMG\_00059] There shall be a single set of keywords

**can be uniquely determined from the characteristics of a signal like** 

[model element,](#page-8-2)

[explanatory,](#page-9-4)

[semantic rules,](#page-9-3)

⌋[\(\)](#page-9-4)

⌋[\(\)](#page-9-3)

⌋[\(\)](#page-10-3)

⌋[\(\)](#page-11-4)

⌋[\(\)](#page-12-5)

⌋[\(\)](#page-12-3)

conflicts

**provider,** 

**and Long Names construction.** 

⌋[\(\)](#page-9-4)

⌋[\(\)](#page-9-4)

⌋[\(\)](#page-9-3)

*Type:* valid

*Use Case:* --

**physical unit, ... .**

[model element,](#page-8-2)

[explanatory,](#page-9-4)

[semantic rules,](#page-9-3)

*Use Case:* --

<span id="page-16-0"></span>⌋()

⌈

17 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

[\[RS\\_SWMG\\_00011\] Model Element](#page-10-3) Names are composed by

[RS\_SWMG\_00012] Semantic of Model Element Names shall

[\[RS\\_SWMG\\_00016\] Names shall allow to](#page-11-4) indicate if the value is

[RS\_SWMG\_00049] Support Identifiable already present in the

[RS\_SWMG\_00054] Provide guidelines how to resolve name

[RS\_SWMG\_00059] There shall be a single set of keywords [RS\_SWMG\_00060] Applicability of Naming Convention [RS\_SWMG\_00061] Naming Conventionshall be unique

[arranging standardized](#page-10-3) keywords

allow variable number of keywords

[a direct measurement or a conditioned value](#page-11-4)

[\[RS\\_SWMG\\_00034\] Usage of Unique Keywords](#page-12-3)

⌋[\(\)](#page-10-3)

⌋[\(\)](#page-11-4)

⌋[\(\)](#page-12-3)

⌋()

Master Table

*Supporting Material:* Modeling Guide, Meta Model, AI Specification

conflicts

18 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

<span id="page-18-0"></span>**5 Modeling Requirements**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* --

*Supporting Material:* Meta Model

**a power of two**

*Type:* Valid

⌈

<span id="page-18-2"></span>⌋()

⌈

<span id="page-18-3"></span>⌋()

⌈

<span id="page-18-1"></span>**5.1** [**RS\_SWMG\_00052] Definition of Package Structure**

elements are used.

Functional Interfaces

the Meta Model.

*Description:* The Modelling Guide shall specify the Package structure used for standardized AUTOSAR Elements

*Use Case:* The modelling guide should specify the packages for DataTypes,

*Rationale:* Model Exchange without path conflicts if standardized M1 AUTOSAR model

**5.2 [RS\_SWMG\_00053] Model shall be compliant to the Meta Model**

*Description:* The AUTOSAR Meta Model defines the structure of AUTOSAR models.

**5.3 [RS\_SWMG\_00055] Continuous Data Type resolution should be** 

*Description:* Continuous Data Type resolution should be a power of two, either as a

*Rationale:* For cost reasons, in a majority of the commercially available processors on

magnitude or inverse.

used.

SenderReceiverInterfaces, etc. that are used in the specification of the

Since the MasterTable contains the data to describe the specification of every Domain in the Application Interfaces, it has to be kept consistent with

All model elements attributes shall be used like the Meta Model defines it.

the market today there is no hardware support for floating-point arithmetic. To avoid or limit software emulation of such feature, that would lead to software execution overhead, fixed-point (integer) mathematics is commonly

A large portion of processors do not even have hardware support for integer multiplication. By assigning to fixed point (integer) numbers a resolution expressed by a power of two, software emulation of multiplication and divide is reduced only to those operation functionally needed by the algorithm.

19 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

variable of type UInt16 having a resolution of 0,004/lsb, to obtain a result

By converting the operands to power of two resolutions i.e. 2-8

In this case, besides the multiplication and range saturation needed to apply the gain, a divide by 1000 is needed to rescale the result to requested

variable and 2-10/lsb for the gain, rescaling will be performed by a logical shift right of 10 bits (one instruction cycle in some microprocessors), with no

*Use Case:* In a SWC algorithm, apply a gain having a resolution of 0.001/lsb to a

accuracy loss with respect to the first solution.

**5.4 [RS\_SWMG\_00056] Standardized model elements shall not** 

*Description:* Standardized model elements shall not contain non standardized elements.

- Define a new non standardized composition type that contains the

- Interfaces of such composition can be all ports of the standardized

component type plus the additional non standardized ports.

standardized component type and additional non standardized components.

due to inconsistencies will be less probable, unnecessary redundancies will

*Rationale:* To avoid confusion it is necessary that an element is completely standardized, even not partially.

**5.5 [RS\_SWMG\_00057] Modeling Guide shall support the** 

*Supporting Material:* A proposed solution to the conflict is the following:

having the same resolution.

resolution.

**contain non standardized elements**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Dependencies:* --

**AUTOSAR methodology** 

*Supporting Material:* AUTOSAR Meta Model.

<span id="page-19-0"></span>⌋()

⌈

<span id="page-19-1"></span>⌋()

⌈

⌋()

20 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -

*Description:* Modelling Guide shall give guidelines that re-usability of model elements shall be exploited as much as possible. *Rationale:* By exploiting the full possibilities of the AUTOSAR methodology, conflicts

same range and resolution is used.

be removed, maintenance of the data will be improved. *Use Case:* Defining Data Elements of different Interface with the same Data Type, if the

AUTOSAR CP R19-11

/lsb for the

<span id="page-20-0"></span>**6 References**

<span id="page-20-1"></span>**6.1 Deliverables of AUTOSAR**

**[1]** Software Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate.pdf

21 of 21 Document ID 267: AUTOSAR\_RS\_SWCModeling - AUTOSAR confidential -