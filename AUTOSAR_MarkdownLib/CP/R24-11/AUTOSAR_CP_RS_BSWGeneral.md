• Removed Transient Faults

module description ([SRS\_BSW\_00334])

([SRS\_BSW\_00359])

([SRS\_BSW\_00495])

([\[SRS\\_BSW\\_00385\]](#page-36-0), [\[SRS\\_BSW\\_00386\]](#page-36-1), [\[SRS\\_BSW\\_00490\]](#page-40-0))

([SRS\_BSW\_00495])

([SRS\_BSW\_00371])

([\[SRS\\_BSW\\_00304\]](#page-72-0))

draft before)

and development error table

• Clarified meaning of machine readable

• Allowed callbacks with void return

• Removed (ARTI related) requirement

• Clarifications related to security events

• Older requirements set to valid (were

• Exclusive use of AUTOSAR data types

• New (ARTI related) requirement

• Allowance of function pointers

• Introduction of C99 standard in AUTOSAR ([\[SRS\\_BSW\\_00477\]](#page-80-0))

**Document Title** General Requirements on Basic

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

**Document Identification No** 43

Software Modules

• New naming convention ([\[SRS\\_BSW\\_00494\]](#page-55-0))

• Introduced IDSM concept ([\[SRS\\_BSW\\_00488\]](#page-39-0) - [\[SRS\\_BSW\\_00493\]](#page-42-0))

([\[SRS\\_BSW\\_00441\]](#page-53-0), [\[SRS\\_BSW\\_00377\]](#page-72-1))

• No content changes

• Header File Cleanup

• Editorial Changes

• Editorial changes

• Editorial Changes

5

2 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

updated

• Obsolete references removed

• Life cycle change for header files

• Related standards and norms are

• Interfaces for C90 has been added

• Support for MISRA 2012 updated

• Obsolete references removed

published

• Clarification about no return after

• Updated enum examples with values

development error ([\[SRS\\_BSW\\_00369\]](#page-32-0))

• Changed Document Status from Final to

• Added requirement for classification of security events ([\[SRS\\_BSW\\_00488\]](#page-39-0))

• Added requirement for errors for module initialization ([\[SRS\\_BSW\\_00487\]](#page-63-0))

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

• Introduce new requirement [\[SRS\\_BSW\\_00403\]](#page-19-0)

• Introduce new requirement [\[SRS\\_BSW\\_00351\]](#page-88-0)

• Debugging support marked as obsolete

• Alignment of post-build configuration to

• Rephrasing of definition of runtime errors

• Incorporation of concept SupportForPB-

• Erased/modified requirements about standard header files providing a more

• Improved definition of run-time errors

• Revised the management of interfaces and the corresponding types into a dedicated header file for one module

• Interface for BSW Modules to DEM and

requirements for the interrupt routines in

• Function prototype and improvement callback functions of AUTOSAR Services

• Improvement of safety and integrity

release of this document.

• Change descriptions to older releases can be found in AUTOSAR R21-11

• Deleted a redundant requirement

• Declaration and implementation

LAndPBSECUConfiguration

• Modified requirement [\[SRS\\_BSW\\_00406\]](#page-24-0) and [\[SRS\\_BSW\\_00450\]](#page-30-0)

SWS\_BSWGeneral

• Editorial changes

abstract view

• Editorial changes

• Editorial changes

Debouncing for DEM

the BSW modules

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

AUTOSAR Administration

3 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2011-12-22

2005-05-31

to

2013-03-15 4.1.1 AUTOSAR

4.0.3 to 1.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-6-0) 7

[2 Conventions to be used](#page-7-0) 8

[3 Acronyms and abbreviations](#page-10-0) 11

[4 Requirements Specification](#page-11-0) 12

[5 Requirements Tracing](#page-89-0) 90

[6 References](#page-92-0) 93

[A Change history of AUTOSAR traceable items](#page-93-0) 94

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-93-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-93-5)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-94-2)

5 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

[6.1 Related standards and norms](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . 93 [6.1.1 ISO 17356](#page-92-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93

[lease R24-11](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [A.1.1 Added Requirements in R24-11](#page-93-2) . . . . . . . . . . . . . . . . 94 [A.1.2 Changed Requirements in R24-11](#page-93-3) . . . . . . . . . . . . . . . 94 [A.1.3 Deleted Requirements in R24-11](#page-93-4) . . . . . . . . . . . . . . . . 94

[lease R23-11](#page-93-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [A.2.1 Added Requirements in R23-11](#page-93-6) . . . . . . . . . . . . . . . . 94 [A.2.2 Changed Requirements in R23-11](#page-94-0) . . . . . . . . . . . . . . . 95 [A.2.3 Deleted Requirements in R23-11](#page-94-1) . . . . . . . . . . . . . . . . 95

[lease R22-11](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95

[4.1 Functional Overview](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Functional Requirements](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 Configuration](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.2 Wake-Up](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.2.3 Initialization](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.2.4 Normal Operation](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.2.5 Shutdown Operation](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [4.2.6 Fault Operation and Error Detection](#page-32-1) . . . . . . . . . . . . . . 33 [4.3 Non-Functional Requirements \(Qualities\)](#page-44-0) . . . . . . . . . . . . . . . . . 45 [4.3.1 Software Architecture Requirements](#page-44-1) . . . . . . . . . . . . . . 45 [4.3.2 Software Integration Requirements](#page-46-0) . . . . . . . . . . . . . . . 47 [4.3.3 Software Module Design Requirements](#page-51-0) . . . . . . . . . . . . 52 [4.3.4 Software Documentation Requirements](#page-81-0) . . . . . . . . . . . . 82

[1.1 Constraints](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[2.1 Document Conventions](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Requirements Guidelines](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.1 Requirements structure](#page-8-2) . . . . . . . . . . . . . . . . . . . . . 9 [2.2.2 Mapping to AUTOSAR releases](#page-8-3) . . . . . . . . . . . . . . . . 9

**Contents**

[A.3.1 Added Requirements in R22-11](#page-94-3) . . . . . . . . . . . . . . . . 95 [A.3.2 Changed Requirements in R22-11](#page-100-0) . . . . . . . . . . . . . . . 101 [A.3.3 Deleted Requirements in R22-11](#page-100-1) . . . . . . . . . . . . . . . . 101

6 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

The goal of this document is to define a common set of basic requirements that apply

These requirements shall be adopted and refined for the specification of Basic SW

The functional requirements defined in this document shall be referenced in each Soft-

First scope for specification of requirements on Basic Software Modules are systems which are not safety relevant. For this reason safety requirements are assigned to

7 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

ware Specification (SWS) document of the AUTOSAR Basic Software.

<span id="page-6-0"></span>**1 Scope of Document**

modules .

<span id="page-6-1"></span>**1.1 Constraints**

medium priority.

to all SW modules of the AUTOSAR Basic Software.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

• The representation of requirements in AUTOSAR documents follows the table

• In requirements, the following specific semantics shall be used (based on the

• SHALL: This word means that the definition is an absolute requirement of the

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• MUST: This word means that the definition is an absolute requirement of the

• MUST NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not

include the option (except, of course, for the feature the option provides.)

8 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

All requirements tables comply with the template TPS\_STDT\_00077.

The key words "MUST", "MUST NOT", "SHALL", "SHALL NOT", "SHOULD", "SHOULD

NOT", "MAY", and "OPTIONAL" in this document are to be interpreted as:

<span id="page-7-0"></span>**2 Conventions to be used**

unique ID rather than chapter or page numbers!

specified in TPS\_STDT\_00078, see [\[1\]](#page-92-3).

Internet Engineering Task Force IETF).

specification due to legal issues.

the specification due to legal constraints.

specification.

the specification.

different course.

this label.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WGs (e.g. Description Templates, Tooling,...)

For each requirement defined in the document "General Requirements on Basic Software Modules", there shall be a reference to the AUTOSAR release(s) for which the requirement is valid. This is achieved by the row "AUTOSAR release" in the require-

9 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-8-0"></span>**2.1 Document Conventions**

<span id="page-8-1"></span>**2.2 Requirements Guidelines**

the following headlines (where applicable):

<span id="page-8-2"></span>**2.2.1 Requirements structure**

Functional Requirements:

• Normal Operation

• Fault Operation

• . . .

• Shutdown Operation

Non-Functional Requirements:

• Timing Requirements

<span id="page-8-3"></span>**2.2.2 Mapping to AUTOSAR releases**

• Resource Usage

ment description table.

• Usability

• . . .

• Initialization

([\[1\]](#page-92-3)).

Traceability ([\[1\]](#page-92-3)).

This Requirements Specification contains general requirements that are valid for all

The obligatory part of the requirements is stated in the description of each requirement.

10 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

SW modules that are part of the AUTOSAR Basic Software.

<span id="page-10-0"></span>**3 Acronyms and abbreviations**

TOSAR Glossary [\[2\]](#page-92-4).

All acronyms and abbreviations relevant to this specification are included in the AU-

11 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-11-0"></span>**4 Requirements Specification**

*ments on Basic Software Modules*.

<span id="page-11-1"></span>**4.1 Functional Overview**

similar to the domains above)

• Sunroof and power window ECU

• Diesel engine ECU

• Infotainment control ECU

<span id="page-11-2"></span>**4.2 Functional Requirements**

optional.

• ESP ECU

above

<span id="page-11-3"></span>**4.2.1 Configuration**

*Use Case:* –

• Body

• Powertrain

• Chassis

This chapter describes all requirements driving the work to define the *General Require-*

• Safety (assumption: covered, because hardware and system infrastructure are

• BMW, DC and VW standard software packages ('Standard Core', 'Standard Software Platform', 'Standard Software Core') including ISO 17356-3 OS [\[3\]](#page-92-5), communication modules, bootloader, basic diagnostic functions for the domains listed

The ECU application experience is taken from the following concrete applications:

<span id="page-11-4"></span>**[SRS\_BSW\_00344] BSW Modules shall support link-time configuration** d

Usually those modules are drivers.

*Dependencies:* [\[SRS\\_BSW\\_00342\]](#page-47-0) Usage of source code and object code

*Description:* Link-time configuration phase shall be supported. Link-time parameters are

*Rationale:* Allow configurable functionality of modules that are deployed as object code.

5

12 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

The requirements on Basic Software cover the following domains:

4

<span id="page-12-1"></span>**[SRS\_BSW\_00404] BSW Modules shall support post-build configuration** d

*Description:* Post-build configuration phase shall be supported. Post-build parameters are

typedef struct ComM\_ConfigType\_Tag ComM\_ConfigType; extern void ComM(ComM\_ConfigType \* ComMConfigPtr);

*Rationale:* Change ECU configuration after ECU production without an update of the

typedef struct ComM\_ConfigType\_Tag {

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Use Case:* –

*Supporting Material:*

*Rationale:*

c

c

c

–

optional

...

(in ComM.h)

(in ComM.h)

–

–

whole application.

} ComM\_ConfigType;

as a forward declaration use:

*Rationale:* Application of the same software to different cars.

*Dependencies:* [\[SRS\\_BSW\\_00342\]](#page-47-0) Usage of source code and object code

*Dependencies:* [\[SRS\\_BSW\\_00342\]](#page-47-0) Usage of source code and object code

<span id="page-12-2"></span>**[SRS\_BSW\_00405] BSW Modules shall support multiple configuration sets** d

*Description:* Modules of the AUTOSAR Basic Software shall be able to operate with more than one configuration set, selectable at start-up time.

<span id="page-12-0"></span>**[SRS\_BSW\_00345] BSW Modules shall support pre-compile configuration** d

5

13 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

Static configuration is decoupled from implementation. Separation of

configuration dependent data at compile time furthermore enhances flexibility, readability and reduces version management as no source code is affected.

Type declaration of the config type

4

<span id="page-13-0"></span>**[SRS\_BSW\_00159] All modules of the AUTOSAR Basic Software shall support a**

*Description:* All modules of the AUTOSAR Basic Software shall support a tool based

*Use Case:* The NvM can be automatically configured depending on the NV parameters and their corresponding attributes of the software components.

<span id="page-13-1"></span>**[SRS\_BSW\_00167] All AUTOSAR Basic Software Modules shall provide configu-**

Detect wrong or missing configurations as early as possible

14 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

All AUTOSAR Basic Software Modules shall provide configuration rules and

Checks can be made by a configuration tool or the preprocessor instead during

constraints to enable plausibility checks of configuration during ECU

*Supporting Material:*

c

–

–

configuration.

*Rationale:* Integration into AUTOSAR methodology

**ration rules and constraints to enable plausibility checks** d

configuration time where possible.

Runtime efficiency:

*Dependencies:* [\[SRS\\_BSW\\_00334\]](#page-88-1) Provision of XML file

runtime. Safety:

–

**tool based configuration** d

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* –

c

<span id="page-14-1"></span>**[SRS\_BSW\_00171] Optional functionality of a Basic-SW component that is not**

*Description:* Optional functionality of a Basic-SW component that is not required in the ECU

configuration shall not consume resources (RAM, ROM, runtime).

Optional functionalities of Basic SW components which are disabled by static

Implementation example: in C language, preprocessing directives can be used. Ensure optimal resource consumption. There are many requirements marked with high importance but not all are used in each ECU thus resource overhead

1. The development error detection is a statically configurable optional function

2. The EEPROM write cycle reduction is a statically configurable optional

shall be configurable at pre-compile-time (on/off).

**required in the ECU shall be configurable at pre-compile-time** d

that can be enabled and disabled.

function that can be enabled and disabled.

**about their dependency from faults, signal qualities, driver demands**

for correct shut down/activation behavior at runtime. *Rationale:* Resolve the interdependencies between AUTOSAR SW-Components.

AUTOSAR SW-Components.

• driver demands (disable ESP)

<span id="page-14-0"></span>**[SRS\_BSW\_00170] The AUTOSAR SW Components shall provide information**

AUTOSAR SW-Components may depend on the system fault state or

configuration demand of OEM or driver. These reconfiguration dependencies must be provided during ECU configuration time. This information must be used for cross checks and functional evaluation at ECU configuration time and

A fault of the steering angle sensor will lead to reduced function of the related

• faults (CAN bus off, sensor defective, calibration data checksum error) • signal quality (lambda sensor not yet in operating temperature range)

15 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

must be avoided.

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

c

d

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01480](#page-90-0)

Example:

• ...

–

<span id="page-15-2"></span>**[SRS\_BSW\_00380] Configuration parameters being stored in memory shall be**

<span id="page-15-1"></span>**[SRS\_BSW\_00419] If a pre-compile time configuration parameter is implemented**

<span id="page-15-0"></span>**[SRS\_BSW\_00383] The Basic Software Module specifications shall specify which other configuration files from other modules they use at least in the de-**

16 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

configuration files from other modules they use at least in the description.

*Description:* If a pre-compile time configuration parameter is implemented as const it

Separation of configuration from implementation.

*Description:* The Basic Software Module specifications shall specify which other

*Dependencies:* [\[SRS\\_BSW\\_00384\]](#page-16-0) List dependencies to other modules

should be placed into a separate c-file.

Enabling of object code integration.

[\[4,](#page-92-6) Layered Software Architecture]

those from post-build time configuration).

*Rationale:* Enable the use of different object files.

*Dependencies:* [\[SRS\\_BSW\\_00346\]](#page-64-0) Basic set of module files

**as const it should be placed into a separate c-file** d

*Rationale:* Resolve compatibility issues

–

[\[4,](#page-92-6) Layered Software Architecture]

Configuration parameters being stored in memory shall be placed into separate c-files (effected parameters are those from link-time configuration as well as

**placed into separate c-files** d

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**scription** d

*Supporting Material:*

c

*Use Case:* –

c

*Use Case:* – *Dependencies:* –

c

*Use Case:* –

<span id="page-16-0"></span>**[SRS\_BSW\_00384] The Basic Software Module specifications shall specify at**

description which other modules (in which versions) they require.

<span id="page-16-2"></span>**[SRS\_BSW\_00388] Containers shall be used to group configuration parameters**

1. Several configuration parameters logically belong together.

and will be instantiated once for each memory block)

*Rationale:* Cluster the configuration parameters in order to ease the readability of code.

*Description:* Containers shall have names - these names will map to section headers in the

5

17 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

configuration header-files or configuration c-files containing the parameters

will not map to the software implementation!

*Use Case:* Header configuration file with sections for each container

*Dependencies:* [\[SRS\\_BSW\\_00389\]](#page-16-1) Containers shall have names

<span id="page-16-1"></span>**[SRS\_BSW\_00389] Containers shall have names**

*Rationale:* Enable referencing to the .XML document.

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

same object. Containers are to be defined whenever

Containers are used to group configuration parameters that are defined for the

2. Configuration must be repeated with different parameter values for several entities of same type (e.g. the NvM has some parameters that are defined once for the whole module, which are collected in one container, and a set of parameters that are defined once per memory block, which are collected in another container. This second container is included in the first container

3. Containers may contain parameters of different configuration classes. This

*Description:* The Basic Software Module specifications shall specify at least in the

*Dependencies:* [\[SRS\\_BSW\\_00383\]](#page-15-0) List dependencies of configuration files

**least in the description which other modules they require**

*Upstream requirements:* [RS\\_BRF\\_01064](#page-89-1)

*Rationale:* Resolve compatibility issues

–

**that are defined for the same object** d

*Use Case:* –

*Supporting Material:*

*Description:*

d

c

c

d

*Use Case:* –

4

<span id="page-17-0"></span>**[SRS\_BSW\_00390] Parameter content shall be unique within the module**

logical contents or semantic )

<span id="page-17-1"></span>**[SRS\_BSW\_00392] Parameters shall have a type**

*Rationale:* Avoid multitude identical definitions. Ease the maintenance

combined to structures, arrays etc.

MISRA-C Rule 7.2 (see [\[5\]](#page-92-7))

The same intention, logical contents or semantic shall be placed in one

Each Parameter shall have a type. Types shall be based on primitive or, complex types defined within AUTOSAR specifications. I.e. they may be

if of integer long type and "F" if of single precision floating type).

18 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

Parameters based on a "define" are not required to have an explicit cast to their type, they shall have an appropriate C suffix ("U" if of unsigned integer type, "L"

parameter only (There must not be several parameters with the same intention,

*Dependencies:* –

[\[2,](#page-92-4) Glossary]

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Rationale:* – *Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

c

d

c

d

<span id="page-18-1"></span>**[SRS\_BSW\_00393] Parameters shall have a range**

*Description:* Each parameter shall have a list of valid values or the minimum as well as

<span id="page-18-2"></span>**[SRS\_BSW\_00394] The Basic Software Module specifications shall specify the**

*Rationale:* Increase the uniformity of the use of this attribute and let as single entity (BSW

<span id="page-18-0"></span>**[SRS\_BSW\_00395] The Basic Software Module specifications shall list all con-**

*Use Case:* Specified parameter "Bit timing register" requires other parameters e.g., "input clock frequency" which is defined in another module. 5

19 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

The Basic Software Module specifications must specify, via configuration constraint items, all dependencies to this or other modules configuration parameters. A dependency is for example: the value of another parameter influences or invalidates the setting of this parameter. A dependency shall be documented only once, i.e. if a dependency between two Basic Software Modules exists, then the configuration constraint item shall be described only in the Basic Software Module specification containing the influenced configuration

may be shared with other modules (i.e. exported).

UML model) be the source for import information. *Use Case:* Importing and exporting could be achieved in different ways: external reference, redefinition in the other module.

A parameter may only be applicable for the module it is defined in.

In this case, the parameter is marked as "local". Alternatively, the parameter

maximum values shall be specified.

*Use Case:* E.g. the range is used to enable the consistency check by a tool.

*Upstream requirements:* [RS\\_BRF\\_01384](#page-90-1)

–

**scope of the configuration parameters** d

**figuration parameter dependencies** *Upstream requirements:* [RS\\_BRF\\_01136](#page-90-2)

parameter.

d

c

c

d

*Description:*

*Rationale:* –

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Dependencies:* –

4

<span id="page-19-1"></span>**[SRS\_BSW\_00396] The Basic Software Module specifications shall specify the supported configuration classes for changing values and multiplicities for each**

There are three main configuration classes for changing values (applicable only

containers). The Basic Software Module specifications shall specify the classes

to parameters) and multiplicities (applicable both to parameters and

to be supported per parameter/container. The classes are:

<span id="page-19-0"></span>**[SRS\_BSW\_00403] The Basic Software Module specifications shall specify for each parameter/container whether it supports different values or multiplicity in**

20 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

For each container, the module shall be able to specify whether the multiplicity may be different in different configuration sets. For each parameter, the module

shall be able to specify whether the multiplicity and/or the value may be

- pre- compile time configuration

- post build time configuration

*Rationale:* Enable optimizing towards different goals of configuration.

different in different configuration sets.

implementation.

–

*Rationale:* Enable to specify restrictions that are necessary to optimize the

- link time configuration

*Dependencies:* –

**parameter/container**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

c

*Use Case:* – *Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_02200](#page-91-0)

–

**different configuration sets** d

*Supporting Material:*

c

d

<span id="page-20-0"></span>**[SRS\_BSW\_00397] The configuration parameters in pre-compile time are fixed**

*Description:* The configuration parameters in pre-compile time are fixed before compilation

[\[SRS\\_BSW\\_00345\]](#page-12-0) Pre-compile-time configuration

<span id="page-20-1"></span>**[SRS\_BSW\_00398] The link-time configuration is achieved on object code basis**

*Description:* The link-time configuration is achieved on object code basis in the stage after

[\[SRS\\_BSW\\_00344\]](#page-11-4) Reference to link-time configuration

<span id="page-20-2"></span>**[SRS\_BSW\_00399] Parameter-sets shall be located in a separate segment and**

21 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

Parameter-sets are located in a separate segment and can be loaded after the code. (see definition of post-build time configuration in the AUTOSAR glossary). This means as well the memory layout of ext. conf. parameters must be known.

This set of parameters may be optimized in a way (configuration is always located at the same address) that the pointer indirection is avoided.

*Rationale:* Concept of configuration to support modules delivered as object code.

compiling and before linking (locating).

*Use Case:* Loadable CAN configuration or communication matrix.

starts. The configuration of the SW element is done at source code level.

**before compilation starts** d

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

**shall be loaded after the code** d

–

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

c

c

*Rationale:* Ease generation of efficient code.

**in the stage after compiling and before linking** d

<span id="page-21-2"></span>**[SRS\_BSW\_00400] Parameter shall be selected from multiple sets of parameters**

contains the relevant parameter values.

<span id="page-21-1"></span>**[SRS\_BSW\_00438] Configuration data shall be defined in a structure** d

<span id="page-21-0"></span>**[SRS\_BSW\_00402] Each module shall provide version information**

version and software module version.

*Dependencies:* [\[SRS\\_BSW\\_00407\]](#page-25-1), [\[SRS\\_BSW\\_00318\]](#page-86-0)

Parameter will be selected from multiple sets of parameters after code has been loaded and started. During module startup (initialization) one of several configurations is selected. This configuration is typically a data structure that

In case of post-build configuration, or when one of multiple configuration sets shall be selectable at initialization time, the configuration parameters of a BSW module shall be reachable from a single base structure. The pointer to this

2. Allow moving of configuration in reprogrammable memory in case post-build

The provided information shall be included in each module. This information shall include: Vendor and module identification numbers, AUTOSAR release

The published information contains data defined by the implementer of the SW module that doesn't change when the module is adapted (i.e. configured) to the

actual HW/SW environment it is used in. It thus contains version and manufacturer information to ease the integration of different BSW modules.

5

22 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

structure shall be passed to the Init function of the BSW module.

1. Allow selection of one configuration set in case more than one set is

**after code has been loaded and started** d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:* –

c

d

*Dependencies:* –

c

*Rationale:* –

*Dependencies:* –

*Use Case:* Reuse of ECUs.

–

available.

–

*Upstream requirements:* [RS\\_BRF\\_01032](#page-89-3)

configuration is applied. *Use Case:* Initialization concept for ComM or CanIf.

4

<span id="page-22-1"></span>**[SRS\_BSW\_00375] Basic Software Modules shall report wake-up reasons**

*Rationale:* Allow ECU State Manager to decide which start-up sequence is chosen based

23 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

wake-up reason to the ECU State Manager.

• blinks the door lock indication LEDs

All Basic Software Modules that implement wake-up interrupts shall report the

Within this notification the ECU State Manager shall store the passed wake-up

A body ECU can wake-up from 3 different wake-up sources. Depending on the

• evaluates the received key ID and decides to start-up and unlock or goto

*Upstream requirements:* [RS\\_BRF\\_01104,](#page-89-4) [RS\\_BRF\\_01440](#page-90-3)

ID for later evaluation.

on the wake-up reason.

wake-up reason, the ECU

• performs a full start-up

sleep again

–

*Supporting Material:*

<span id="page-22-0"></span>**4.2.2 Wake-Up**

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

c

d

–

<span id="page-23-1"></span>**[SRS\_BSW\_00101] The Basic Software Module shall be able to initialize variables**

<span id="page-23-2"></span>**[SRS\_BSW\_00416] The sequence of modules to be initialized shall be config-**

*Use Case:* Start-up sequence is a proprietary functionality. Det dependency shall allow

24 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

If a Basic Software Module needs to initialize variables and hardware

resources, this should be done in a separate initialization function. This function shall be named <Module name>\_Init(). This function shall only be called

To enable the handling of dependencies of Basic SW-modules with the respect to environment, implementation and proprietary functionality the start-up

**and hardware in a separate initialization function**

by the BswM or EcuM.

*Dependencies:* [\[SRS\\_BSW\\_00358\]](#page-76-0) , [\[SRS\\_BSW\\_00414\]](#page-76-1) , [\[SRS\\_BSW\\_00406\]](#page-24-0)

*Description:* The sequence of modules to be initialized shall be configurable.

sequence needs to be adaptable.

error detection during development.

*Upstream requirements:* [RS\\_BRF\\_01136](#page-90-2)

*Rationale:* Interface to EcuM

–

*Upstream requirements:* [RS\\_BRF\\_01208](#page-90-4)

*Dependencies:* [\[SRS\\_BSW\\_00406\]](#page-24-0)

–

<span id="page-23-0"></span>**4.2.3 Initialization**

d

c

d

c

**urable**

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

If a BSW Module requires initialization and the module is not initialized, then the module shall provide means to prevent undefined behavior of API calls. Additional information: 'Preventing undefined behavior' could mean e.g. reporting an error or deferring the error mitigation to the caller of the API or

<span id="page-24-0"></span>**[SRS\_BSW\_00406] API handling in uninitialized state**

even resetting the SW to get to a defined state.

configured and needs correction.

*Dependencies:* [\[SRS\\_BSW\\_00407\]](#page-25-1), [\[SRS\\_BSW\\_00369\]](#page-32-0), [\[SRS\\_BSW\\_00450\]](#page-30-0)

*Description:* The init / deinit services shall only be called by BswM or EcuM *Rationale:* The module does not need to protect itself against untimely calls.

**segments which are not to be initialized during startup**

*Use Case:* During optimization of init phase for fast startup, wrong init order has been

<span id="page-24-2"></span>**[SRS\_BSW\_00467] The init / deinit services shall only be called by BswM or Ecu**

<span id="page-24-1"></span>**[SRS\_BSW\_00437] Memory mapping shall provide the possibility to define RAM**

are not to be initialized during startup (NoInit-Area).

*Use Case:* Reset information is stored in RAM and has to be evaluated after reset.

5

25 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

Memory mapping shall provide the possibility to define RAM segments which

This shall be achieved by using/modifying linker and C startup routines.

There should be an area in the RAM, which will not be affected by a reset (clearing all memory). This area is used as storage for persistent data which are needed during normal operation (and that will not be stored in EEPROM).

*Upstream requirements:* [RS\\_BRF\\_01136](#page-90-2)

–

*Dependencies:* [\[SRS\\_BSW\\_00101\]](#page-23-1)

–

*Upstream requirements:* [RS\\_BRF\\_00057](#page-89-5)

d

*Description:*

*Supporting Material:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

c

**M** d

c

d

*Rationale:* –

4

<span id="page-25-2"></span>**[SRS\_BSW\_00168] SW components shall be tested by a function defined in a**

<span id="page-25-1"></span>**[SRS\_BSW\_00407] Each BSW module shall provide a function to read out the**

5

26 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

Each BSW module shall provide a function to read out the version information

This API shall be pre-compile time configurable (see [\[SRS\\_BSW\\_00411\]](#page-60-0)). It shall be possible to call this function at any time (e.g. before the init function

If a SW component above or below RTE has the requirement to be tested by external devices e.g. in the garage, the required function shall be accessed via a common API from diagnostics services in Basic-SW (function, data interface).

Tester in the garage requires calibration of a certain SW-component e.g. steering angle sensor monitoring in the ESP. The interface must remain to be

*Supporting Material:*

c

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

–

<span id="page-25-0"></span>**4.2.4 Normal Operation**

**common API in the Basis-SW**

*Upstream requirements:* [RS\\_BRF\\_02144](#page-91-1)

–

*Upstream requirements:* [RS\\_BRF\\_01352](#page-90-5)

is called).

*Rationale:* Ensure less difference in handling and kind of API

ready for moving this SW-component. This interface can also be used by XCP.

**version information of a dedicated module implementation**

of a dedicated module implementation.

4

(see [\[SRS\\_BSW\\_00004\]](#page-35-0)) and therefore not required in this API.

<span id="page-26-0"></span>**[SRS\_BSW\_00423] BSW modules with AUTOSAR interfaces shall be describable**

concepts of the SW-C Template for those BSW modules.

<span id="page-26-1"></span>**[SRS\_BSW\_00424] BSW module main processing functions shall not be allowed**

because the function must be able to be allocated to a basic task.

Typically, basic tasks are more efficient then extended tasks.

27 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

Enables schedule ability analysis and predictability.

*Use Case:* Enabling schedule ability analysis of the ECU.

to check the version of the modules.

update might be sufficient, or not.

[\[SRS\\_BSW\\_00406\]](#page-24-0)

–

**with the means of the SW-C Template** d

–

–

*Dependencies:* [\[SRS\\_BSW\\_00318\]](#page-86-0) ,[\[SRS\\_BSW\\_00374\]](#page-84-0) ,[\[SRS\\_BSW\\_00411\]](#page-60-0),

If problems are detected within an ECU during lifetime this enables the garage

The AUTOSAR specification version number is checked during compile time

With this API the garage can read out version information which is implemented in a dedicated (erroneous) ECU to enable the decision whether a software

BSW modules with AUTOSAR interfaces shall be describable with the means of the SW-C Template. The BSW description template shall therefore inherit the

AUTOSAR Services are located in the BSW, but have to interact with AUTOSAR SW-Cs (above the RTE) via ports. Therefore the RTE generator shall be able to read the input and shall be able to generate proper RTE.

(1) SW-Cs use the service(s) related to the NvM\_Read C-API of the NvM

(2) SW-Cs use services of the EcuM in order to request or release the run mode

BSW module main processing functions are not allowed to enter a wait state

(see extended and basic task according to AUTOSAR OS classification).

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

c

*Dependencies:* –

**to enter a wait state** d

*Dependencies:* –

c

<span id="page-27-1"></span>**[SRS\_BSW\_00425] The BSW module description template shall provide means**

(2) integration → supports the design of the schedule module.

<span id="page-27-0"></span>**[SRS\_BSW\_00426] BSW Modules shall ensure data consistency of data which is**

functions, API services, callback functions and ISR functions.

*Rationale:* To allow priority determination for preventing simultaneous access to shared

*Use Case:* Stop interrupt handler from corrupting a data buffer in Com due to simultaneous

28 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

following trigger conditions of schedulable objects: • Cyclic timings (fixed and selectable during runtime)

The BSW module description template shall provide means to model the

The model of the timing behavior of a BSW module can serve for the purpose of

BSW Modules shall ensure data consistency of data which is shared between

Scenario 1: the data is defined and managed within one BSW Module. In this case, Exclusive Areas shall be defined and documented in the BSW module description template of the managing module and used in the implementation. The exclusive areas shall be defined with a name and the accessing main

Scenario 2: the data is not managed by a BSW Module. This is only possible in case of special hardware resources like registers. In this case, the accessing modules need to disable and enable interrupts to ensure data consistency

**to model the defined trigger conditions of schedulable objects**

*Upstream requirements:* [RS\\_BRF\\_01464](#page-90-6)

–

**shared between BSW modules** d

BSW modules.

resources.

–

access via the RTE.

There are two possible scenarios.

• Sporadic events

(1) documentation

d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

c

c

*Use Case:* – *Dependencies:* –

<span id="page-28-0"></span>**[SRS\_BSW\_00427] ISR functions shall be defined and documented in the BSW**

implementation shall at least support interrupt category 2.

*Use Case:* Stop interrupt handler from corrupting a data buffer in Com due to simultaneous

<span id="page-28-1"></span>**[SRS\_BSW\_00428] A BSW module shall state if its main processing function(s)**

*Use Case:* Improved efficiency in the COM stack by ensuring receive and transmit call

*Description:* BSW modules shall only be allowed to use certain OS services. The services and their access shall be defined in SWS\_BSW\_General.

29 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Rationale:* Determination of locking scheme for a particular exclusive area.

ISR functions shall be defined and documented in the BSW module description

The ISR functions shall be defined with a name and the category according to

A BSW module shall state if its main processing function(s) has to be executed in a specific order or sequence with respect to other BSW main processing

In case of the intention to support memory protection a BSW module

**module description template** d

template.

the AUTOSAR OS.

access via the RTE.

**has to be executed in a specific order or sequence** d

function(s).

sequence.

*Rationale:* Improved integration of BSW modules.

<span id="page-28-2"></span>**[SRS\_BSW\_00429] Access to OS is restricted** d

*Rationale:* Simplification of the OS integration of BSW modules. *Use Case:* Integration of different BSW modules in one ECU.

*Description:*

*Dependencies:* –

*Description:*

*Dependencies:* –

*Dependencies:* –

–

*Supporting Material:*

c

c

c

<span id="page-29-0"></span>**[SRS\_BSW\_00432] Modules should have separate main processing functions for**

functions for the read/receive and write/transmit data path. *Rationale:* Enables efficient scheduling of the main processing functions in a more specific

CanIf\_MainFunction\_Receive();

Com\_MainFunction\_Receive();

Com\_MainFunction\_Transmit();

<span id="page-29-1"></span>**[SRS\_BSW\_00433] Main processing functions are only allowed to be called from**

*Description:* Main processing functions are only allowed to be called from task bodies

*Rationale:* Indirect and in-transparent timing dependencies between BSW modules shall

30 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

provided by the BSW Scheduler.

CanIf\_MainFunction\_Transmit();

order to reduce execution time and latency.

*Dependencies:* [\[SRS\\_BSW\\_00373\]](#page-56-0) Main processing function naming convention

...

...

}

–

**task bodies provided by the BSW Scheduler** d

be prohibited.

–

TASK(BSW\_Scheduler\_Communications) {

Modules which propagate data up (read, receive) or down (write, transmit) through the different layers of the BSW should have separate main processing

**read/receive and write/transmit data path**

*Upstream requirements:* [RS\\_BRF\\_01352](#page-90-5)

d

*Description:*

*Use Case:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

c

<span id="page-30-0"></span>**[SRS\_BSW\_00450] A Main function of a un-initialized module shall return imme-**

immediately without performing any functionality and without raising any errors.

*Description:* If a Main function of an un-initialized module is called, then it shall return

and non defined behaviour.

*Rationale:* Main Function processing of an un-initialized Module may result in undesired

<span id="page-30-1"></span>**[SRS\_BSW\_00461] Modules called by generic modules shall satisfy all interfaces**

parameter exists which suppresses calling the interface.

interface, the module shall supply an 'empty function'.

*Use Case:* Generic NM interface, ComM etc. need no adaptation to specific modules and

<span id="page-30-2"></span>**[SRS\_BSW\_00451] Hardware registers shall be protected if concurrent access to**

BSW modules with direct access to hardware registers

5

31 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

In all cases where concurrent access to hardware registers may occur, the caller has to protect manipulation of such registers by disabling interrupts and using read-modify-write functions, unless there is specific hardware support (e.g. atomic instructions) which makes such precautions unnecessary.

The respective implementation restriction in the SWS General guarantees system consistency with no influence on system functionality. It only applies to

If a generic module (e.g. PduR) requests an interface from an surrounding module, the surrounding module shall offer the interface, unless a configuration

In case the respective module does not support the functionality of the

Keep generic modules independent of specification of surrounding

**diately** d

*Use Case:* – *Dependencies:* –

–

**requested by the generic module** *Upstream requirements:* [RS\\_BRF\\_01016](#page-89-6)

Modules.

CDDs

*Use Case:* CompletionOfCDD concept

–

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

c

*Dependencies:* –

**these registers occur** d

c

d

4

*Description:* Basic Software Modules which require a periodic main function shall allow to configure the period time between ]0..∞[ seconds.

*Use Case:* Avoid fragmentation of different main functions caused by different upper limits.

*Description:* If a Basic SW module needs to shutdown functionality (e.g. release hardware resources), this shall be done in a separate API function.

32 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-31-2"></span>**[SRS\_BSW\_00336] Basic SW module shall be able to shutdown**

It should be avoided to standardize different upper limits for main functions. Therefore the upper limit should be open (∞). Also the lower number should exclude 0, since this value does not make sense. An implementation may restrict the upper limit to a reasonable time, but the specifications should not be limited. The lower limit is typically given by the used implementation and

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01056](#page-89-7)

hardware.

–

*Upstream requirements:* [RS\\_BRF\\_01096](#page-89-8)

*Rationale:* Interface to EcuM

–

*Use Case:* – *Dependencies:* –

*Supporting Material:*

<span id="page-31-0"></span>**4.2.5 Shutdown Operation**

<span id="page-31-1"></span>**[SRS\_BSW\_00478] Timing limits of main functions**

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

d

c

*Dependencies:* –

c

d

All AUTOSAR Basic Software Modules shall report development relevant errors

Development errors are handled like assertions: After calling the configured Det\_ReportError hooks, the normal control flow of execution shall not be

This can be done for example with an endless loop or a halt statement or by creating something like an exception stack trace. If there is only one hook function configured, this might also do the exception handling and stop

The EEPROM driver provides internal checking of API parameters which is only activated for the first software integration test ('development build') and

All AUTOSAR Basic Software Modules shall not return specific development error codes via the API. In case of a detected development error, the error shall

<span id="page-32-1"></span>**4.2.6 Fault Operation and Error Detection**

execution.

**cific development error codes via the API**

values.

–

only be reported to the Det.

*Upstream requirements:* [RS\\_BRF\\_02168](#page-91-2)

*Upstream requirements:* [RS\\_BRF\\_02168](#page-91-2)

d

*Description:*

*Use Case:*

c

d

c

*Description:*

*Supporting Material:*

*Use Case:* –

<span id="page-32-2"></span>**[SRS\_BSW\_00337] Classification of development errors**

if development error detection is enabled:

• Errors caused by invalid configuration

• Errors caused by incorrect integration by the user

continued. Det shall stop execution of the entire process.

<span id="page-32-0"></span>**[SRS\_BSW\_00369] All AUTOSAR Basic Software Modules shall not return spe-**

*Rationale:* The production version of a module shall have a limited number of return

33 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Dependencies:* [\[SRS\\_BSW\\_00337\]](#page-32-2) ,[\[SRS\\_BSW\\_00327\]](#page-57-0) ,[\[SRS\\_BSW\\_00357\]](#page-71-0)

• Errors caused by bugs in the integration tools

*Rationale:* Extended error detection for debugging and especially integration.

disabled afterwards ('deployment build'). *Dependencies:* [\[SRS\\_BSW\\_00350\]](#page-58-0) Development error detection keyword

• Errors caused by software bugs

<span id="page-33-0"></span>**[SRS\_BSW\_00339] Reporting of production relevant error status**

• Common reporting to the lamps • Common reporting to the garage

AUTOSAR Basic Software Modules shall report all production errors and

[RS\_BSWMD\_00069] Configuration for production errors and extended

Pre-de-bouncing is handled inside the Diagnostic Event Manager using

The Diagnostic Event Manager shall define the interface to the libraries. By defining the interface it is possible for the user to implement further extensions

[SRS\_Diag\_04063] Single Event ID for each monitoring path

<span id="page-33-1"></span>**[SRS\_BSW\_00422] Pre-de-bouncing of error status information is done within**

Pre-de-bouncing of error status information reported via Dem\_SetEventStatus is done within the Dem.

AUTOSAR predefined generic signal de-bouncing libraries.

for more complex pre-de-bouncing algorithms.

*Dependencies:* [\[SRS\\_BSW\\_00339\]](#page-33-0) Reporting of production relevant error status

example) in the pre-de-bouncing library of the Diagnostic Event Manager.

handling all over the Basic Software.

*Rationale:* Central configuration and handling of error events instead of spreading the

Note related to [\[SRS\\_BSW\\_00422\]](#page-33-1): Figure [4.1](#page-34-0) shows only one of several possible use cases (error detected and notified). The timer function shall be provided (in this

34 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

extended production errors to the Dem (Diagnostic Event Manager).

• Central configuration and handling of error events instead of

• spreading the handling all over the Basic Software.

• Centralized fail-safe reactions through FiM *Use Case:* Error events like (e.g CANSM\_E\_BUS\_OFF) are reported to the Dem.

*Upstream requirements:* [RS\\_BRF\\_02184,](#page-91-3) [RS\\_BRF\\_02168](#page-91-2)

production errors

–

d

*Description:*

*Rationale:*

*Dependencies:*

*Supporting Material:*

**the Dem** d

*Description:*

*Supporting Material:*

c

*Use Case:* –

–

c

<span id="page-34-0"></span>**Figure 4.1**

<span id="page-34-2"></span>**[SRS\_BSW\_00417] Software which is not part of the SW-C shall report error**

*Description:* Software which is not part of the SW-C shall report error events only after the

<span id="page-34-1"></span>**[SRS\_BSW\_00323] All AUTOSAR Basic Software Modules shall check passed**

All AUTOSAR Basic Software Modules shall check passed API parameters for validity. The (minimum) conditions if a parameter needs to be treated as invalid

This checking shall be statically configurable (ON/OFF) per module with one

shall be described for each parameter (e.g. check of reserved values).

It is only possible to store errors in error memory after the Dem is fully operational. To simplify error handling within Dem (and to gain efficiency) this

**events only after the Dem is fully operational.**

d

c

d

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01384](#page-90-1)

**API parameters for validity**

*Upstream requirements:* [RS\\_BRF\\_02184,](#page-91-3) [RS\\_BRF\\_02168](#page-91-2)

Dem is fully operational.

requirement is needed. *Use Case:* Reporting of non plausible sensor values.

single preprocessor switch.

*Rationale:* Ease of debugging for development, efficient code for deployment.

5

35 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

4

<span id="page-35-0"></span>**[SRS\_BSW\_00004] All Basic SW Modules shall perform a pre-processor check**

*Description:* All Basic SW Modules shall perform a pre-processor check of the versions of all

The integration of incompatible imported files shall be avoided.

The version numbers of all modules shall be listed in the Basic Software Description Template. During configuration a tool shall check whether the version numbers of all integrated modules belong to the same AUTOSAR major

For the update of Basic Software Modules, version conflicts shall be detected.

• For included files from other modules, the AUTOSAR- MAJOR and MINOR Release Version shall be verified. I.e. Can.c includes Dem.h: Only MAJOR

The term AUTOSAR baseline is defined in release management process.

and minor release (same baseline). If not an error shall be reported.

imported include files (Inter Module Checks). *Rationale:* Compatibility enforcement, error avoidance, ease of integration

and MINOR Release versions shall be verified.

<span id="page-35-1"></span>**[SRS\_BSW\_00409] All production code error ID symbols are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration**

*Description:* All production code error ID symbols are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration.

36 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Rationale:* The error codes shall be defined in a central file, to simplify the include

structure of the Dem.

*Dependencies:* [\[SRS\\_BSW\\_00003\]](#page-85-0) ,[\[SRS\\_BSW\\_00318\]](#page-86-0) ,[\[SRS\\_BSW\\_00402\]](#page-21-0)

disabled afterwards ('deployment build').

*Dependencies:* [\[SRS\\_BSW\\_00350\]](#page-58-0),[\[SRS\\_BSW\\_00327\]](#page-57-0)

**of the versions of all imported include files** d

Example:

–

The EEPROM driver provides internal checking of API parameters which is only activated for the first software integration test ('development build') and

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

–

*Supporting Material:*

c

d

c

c

The BSW shall document all production errors, extended production errors, development errors and runtime errors which are supported by the BSW

<span id="page-36-1"></span>**[SRS\_BSW\_00386] The BSW shall specify the configuration and conditions for**

The BSW shall specify the configuration for detecting an error. This

configuration shall describe criteria and limits how the error is detected and possibly reset. This is applicable for production errors and extended production

a) configuration of debounce counters (counting up/down), configuration of

c) specify whether the Diagnostic modules may request to delete errors. If so,

b) specify the library function which is to be used to debounce.

37 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

The BSW shall specify the conditions when the error is detected, this applies to

*Upstream requirements:* [RS\\_BRF\\_02184,](#page-91-3) [RS\\_BRF\\_02168,](#page-91-2) [RS\\_BRF\\_02176](#page-91-4)

errors as well as for development errors.

limits of these debounce counters etc.,

specify how and when errors may be reset

all error types.

<span id="page-36-0"></span>**[SRS\_BSW\_00385] List possible error notifications** *Upstream requirements:* [RS\\_BRF\\_02184,](#page-91-3) [RS\\_BRF\\_02168](#page-91-2)

module. *Rationale:* Documentation, overview of errors

–

d

c

d

*Description:*

*Supporting Material:*

*Use Case:* –

**detecting an error**

*Description:*

*Use Case:*

*Supporting Material:*

c

*Rationale:* –

*Dependencies:* –

–

<span id="page-37-0"></span>**[SRS\_BSW\_00452] Classification of runtime errors**

(as Det will do).

any reasonable action.

<span id="page-37-1"></span>**[SRS\_BSW\_00458] Classification of production errors**

applicable regulations.

monitors.

*Upstream requirements:* [RS\\_BRF\\_02184,](#page-91-3) [RS\\_BRF\\_02168,](#page-91-2) [RS\\_BRF\\_02176](#page-91-4)

d

c

d

*Description:*

*Description:*

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_02184,](#page-91-3) [RS\\_BRF\\_02168,](#page-91-2) [RS\\_BRF\\_02176](#page-91-4)

conditions reported to an error handler.

*Rationale:* Catch sporadic error events caused by seldom occurring systematic faults. *Use Case:* • CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep Mode

AUTOSAR Basic Software Modules may report runtime errors.

Runtime errors are systematic faults that do not necessarily affect the overall system behavior (e.g. wrong PDU-Ids, wrong post-build configurations).

Runtime errors are not implementation errors; they will not cause assertions and therefore not cause the abortion of the 'normal' control flow of execution

Runtime errors shall only be reported as an event in case of the occurrence (have set conditions only). In contrast to production errors, there is no reset

An error handler of runtime errors is executed synchronously and may only store the corresponding events to a memory, may call Dem and may execute

All AUTOSAR Basic Software Modules shall report a production error if this error is caused by any hardware problem, e.g., aging, deterioration, total

• and the same root cause is not detected as a production error by any other

**–** The error leads to an increase of emissions and must be detected to fulfill

**–** The error requires limp-home reactions, e.g. to prevent further damage to

**–** The garage shall be pointed to the failed component for repair actions.

Production errors shall be defined in a granularity of standardized diagnostics

5

hardware failure, bad production quality, incorrect assembly, etc.

• and if at least one of the following criteria is met:

the hardware; or customer perceivable properties.

5

38 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

trouble codes (e.g., SAE J2012), if possible.

BSW module (usually, but not necessarily closer to the hardware)

**–** The error limits the capability of any other OBD relevant diagnostic

4

*Use Case:* Flash is no longer writable due to aging, emission relevant adaptation maps can no longer be stored. The control unit must be replaced.

misbehavior are no production errors.

different reactions within the Dem.

<span id="page-38-0"></span>**[SRS\_BSW\_00466] Classification of extended production errors** *Upstream requirements:* [RS\\_BRF\\_02184,](#page-91-3) [RS\\_BRF\\_02168,](#page-91-2) [RS\\_BRF\\_02176](#page-91-4)

the module Dem) if this error is caused

due to any problem of the communication channel

*Rationale:* Report errors that are useful in the field.

–

failed,

notably

**–** OBD relevance

**–** direct limp-home reactions

memory of the module Dem.

**–** direct repair actions in the garage

AND

*Dependencies:*

*Supporting Material:*

*Description:*

c

d

4 Note: Production errors are regular operation of the software, but not of the system. It is not any kind of exception handling. Software bugs or software

If not specified by AUTOSAR, the real classification of a particular error beeing a production error or an extended production error may be selectable by configuration. Dependent of this classification the particular error may cause

AUTOSAR Basic Software Modules may report extended production errors (to

• by a misbehavior of the embedding environment, e.g., the loss of messages

• this error does not comply to any criteria of the production error definition,

Note: Extended production errors are regular operation of the software, but not of the system. It is not any kind of exception handling. Software bugs or

Note: Extended production errors may not be entered in the primary event

• the error cause is already covered by any other production error

Extended production errors shall define set and reset conditions.

software misbehavior are no 'Extended production errors'.

5

39 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

• by any hardware problem of the ECU itself, e.g., a memory transactions

4

• to deduce 'real' production errors by tying several values influencing the state

If not specified by AUTOSAR, the real classification of a particular error being a

AUTOSAR Basic Software Modules and SWCs shall report security events to the module IdsM. A security event is the identified occurrence of an onboard system, service or network state indicating a possible breach of information security policy or failure of controls, or a previously unknown situation that can

• Security event: The identified occurrence of an onboard system, service or network state indicating a possible breach of information security policy or failure of controls, or a previously unknown situation that can be security relevant. Note: security events are not any kind of exception handling.

Software bugs or software misbehavior are no security events.

*Rationale:* Security events may be used to support off-board analysis of security incidents

40 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

as part of an incident reponse process.

• to gain more detailed information of the real cause of a production error

production error or an extended production error may be selectable by configuration. Dependent of this classification the particular error may cause

Extended production errors may be used

different reactions within the Dem.

of the ECU together

<span id="page-39-0"></span>**[SRS\_BSW\_00488] Classification of security events**

be security relevant. Additional information:

*Rationale:*

*Use Case:* –

–

*Upstream requirements:* [RS\\_BRF\\_02038](#page-91-5)

*Dependencies:*

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

–

*Supporting Material:*

c

c

d

<span id="page-40-1"></span>**[SRS\_BSW\_00489] Reporting of security events**

<span id="page-40-0"></span>**[SRS\_BSW\_00490] List possible security events**

*Rationale:* Documentation, overview of security events

*Description:* AUTOSAR Basic Software Modules shall report the configured security events to the IdsM (Intrusion Detection System Manager).

*Rationale:* Central configuration and handling of security events instead of spreading the

The BSW shall document security events which are supported by the BSW

Each security event shall be documented by a "Security Event Short Name", e.g. "KEYM\_SEV\_INSTALL\_ROOT\_CERT \_FAILED", and a "Security Event Description", e.g. "Attempt to install or update a root certificate has failed".

41 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

handling all over the Basic Software.

module in a section "Security events".

*Upstream requirements:* [RS\\_BRF\\_02038](#page-91-5)

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_02038](#page-91-5)

–

d

c

d

c

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

The BSW module shall specify the trigger conditions and context data for each

• Trigger conditions: specify which situations lead to the reporting of a security

• Context data: specifies which data is reported by the BSW module if the

<span id="page-41-0"></span>**[SRS\_BSW\_00491] Specification of trigger conditions and context data**

*Upstream requirements:* [RS\\_BRF\\_02038](#page-91-5)

reported security event. Additional information:

security event is triggered.

<span id="page-41-1"></span>**[SRS\_BSW\_00492] Reporting of security events during startup**

IdsM is fully operational.

*Use Case:* Reporting of security events during ECU startup

*Description:* Software which is not part of a SW-C shall report security events only after the

42 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

It is only possible to process security events after the IdsM is fully operational. To simplify error handling within IdsM (and to gain efficiency) this requirement is

event.

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_02038](#page-91-5)

needed.

–

d

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Rationale:* – *Use Case:* – *Dependencies:* –

<span id="page-42-0"></span>**[SRS\_BSW\_00493] Definition of security event ID symbols**

structure of the IdsM.

to clear the error.

information.

–

*Description:* All security event ID symbols are defined by the IdsM module and shall be retrieved by the other BSW modules from IdsM configuration. *Rationale:* The security ID symbols shall be defined in a central file, to simplify the include

<span id="page-42-1"></span>**[SRS\_BSW\_00469] Fault detection and healing of production errors and ex-**

The detection of production errors and extended production errors shall

pending/confirmed state unless the vehicle is failure free.

*Use Case:* The driver re-connects a disconnected sensor, and the system is again working

43 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

properly, and the production error is healed.

distinguish between fault detection, failure free detection, and undecided state. Only detected faults and explicitly failure free detected states shall be reported.

• Avoid incorrect healing in case a failure still persists: Do not heal the OBD

• Allow the system to heal if the repair is executed without using a garage tool

• Heal only if the system is known to work, not in the absense of detected failures, i.e., ensure the correct computation of the OBD readiness

*Upstream requirements:* [RS\\_BRF\\_02184,](#page-91-3) [RS\\_BRF\\_02168,](#page-91-2) [RS\\_BRF\\_02176](#page-91-4)

*Status:* DRAFT

*Use Case:* – *Dependencies:* –

**tended production errors**

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

d

c

d

*Upstream requirements:* [RS\\_BRF\\_02038](#page-91-5)

–

<span id="page-43-0"></span>**[SRS\_BSW\_00470] Execution frequency of production error detection**

State information are detected either by the change of the state or when

Checks shall be executed as often as possible, at least once per related monitoring cycle (e.g. OBD driving cycle for emission relevant systems), or as

• Ensure correct behavior of event handling during the enableconditions are

(CCR1968-2) the execution cycle shall be at least 2 times per second.

Detected production errors may cause fail-safe / limp-home modes, usually through the FiM. During such operation, the detection algorithm may be disabled, preventing the error from healing. Therefore, care must be taken to avoid this situation or provide a means of healing, e.g., by starting without

A component is detected as faulty and the error is reported to the Dem. As a consequence, the component is disabled and no further fault or fault free detection is possible. At the next operation cycle, the component is re-tested,

often as required by applicable regulations, to the extend feasible.

• Readiness / self-healing in case failures are absent

*Use Case:* If a monitor is required to be continuous according to the regulations

**the ability to heal from previously detected production errors** d

not fulfilled (if enable-conditions are handled in Dem).

<span id="page-43-1"></span>**[SRS\_BSW\_00471] Do not cause dead-locks on detection of production errors -**

*Description:* Production errors shall be able to heal, if a problem no longer persists.

fail-safe / limp-home modes in the next operating cycle.

and passes the tests, PASS is reported to the Dem.

44 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Upstream requirements:* [RS\\_BRF\\_02096,](#page-91-6) [RS\\_BRF\\_02224](#page-91-7)

checked (event-based or cyclic).

• Timely detection of failures

[\[6,](#page-92-8) CCR 1968-2]

d

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

c

*Dependencies:* –

<span id="page-44-2"></span>**[SRS\_BSW\_00472] Avoid detection of two production errors with the same root**

*Rationale:* The garage will analyze all DTCs (resulting from production errors), possibly

<span id="page-44-3"></span>**[SRS\_BSW\_00161] The AUTOSAR Basic Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software lay-**

*Description:* The AUTOSAR Basic Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers.

*Use Case:* Exchange microcontroller ST10 with STAR12 without affecting higher software layers interfacing with the microcontroller abstraction layer.

5

45 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

Encapsulate implementation details of a specific microcontroller from higher

This situation shall be avoided:

<span id="page-44-0"></span>**4.3 Non-Functional Requirements (Qualities)**

repair cost.

<span id="page-44-1"></span>**4.3.1 Software Architecture Requirements**

*Upstream requirements:* [RS\\_BRF\\_01008,](#page-89-10) [RS\\_BRF\\_01016](#page-89-6)

Portability and reusability.

software layers.

–

Some production errors detect the same root cause as failure. To avoid

causing unnecessary repair operations if there was only one root cause.

The garage reads out two production error trouble codes, one pointing to a disconnected wiring harness, and the other to a broken control unit. The control unit is detected as broken due to the disconnected wiring harness. The garage replaces both the control unit and the wiring harness, causing unnecessary

duplicate error reports to the garage, detection of one error shall be disabled in case of the the other error, by a appropriate configuration of the FiM. Hence, the production error shall only be enabled when a permission is granted.

**cause.**

*Description:*

*Use Case:*

*Supporting Material:*

c

**ers**

d

*Rationale:*

*Dependencies:* –

*Dependencies:* –

d

*Upstream requirements:* [RS\\_BRF\\_00129](#page-89-9)

4

<span id="page-45-1"></span>**[SRS\_BSW\_00162] The AUTOSAR Basic Software shall provide a hardware ab-**

*Upstream requirements:* [RS\\_BRF\\_01016,](#page-89-6) [RS\\_BRF\\_01856,](#page-90-7) [RS\\_BRF\\_01864,](#page-90-8) [RS\\_BRF\\_01872,](#page-90-9)

• Use the NvM with an internal and/or external EEPROM.

<span id="page-45-0"></span>**[SRS\_BSW\_00005] Modules of the** µ**C Abstraction Layer (MCAL) may not have**

46 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Rationale:* Avoidance of strong coupling, ease of integration, better structure

Modules of the µC Abstraction Layer (MCAL) may not have hard coded

Necessary interactions (e.g. GPT triggered ADC conversion) shall be implemented by using statically configurable notifications (callbacks).

independent from the ECU hardware layout.

changes in the ECU hardware layout.

external ADC ASIC.

horizontal interfaces.

[RS\\_BRF\\_01880,](#page-90-10) [RS\\_BRF\\_01888,](#page-90-11) [RS\\_BRF\\_01896,](#page-90-12) [RS\\_BRF\\_01904,](#page-90-13) [RS\\_BRF\\_01912,](#page-91-8) [RS\\_BRF\\_01920,](#page-91-9) [RS\\_BRF\\_01928,](#page-91-10) [RS\\_BRF\\_01936](#page-91-11)

The AUTOSAR Basic Software shall provide a hardware abstraction layer which provides a stable interface to higher software layers which is

Keep the impact of changes in the ECU hardware layout as small as possible. Portability and reusability of modules of higher software layers. Flexibility for

• Change the hardware layout of the ECU (e.g. PortA.5 → PortD.7) without affecting software layers interfacing with the hardware abstraction layer.

• Provide uniform access to analog signals using the on-chip ADC or an

*Supporting Material:*

**straction layer**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

c

*Dependencies:* –

[\[4\]](#page-92-6)

**hard coded horizontal interfaces** d

–

c

d

[\[4\]](#page-92-6)

<span id="page-46-2"></span>**[SRS\_BSW\_00415] Interfaces which are provided exclusively for one module**

The format of the file name shall be: <ModuleName>\_<User>.h

<span id="page-46-1"></span>**[SRS\_BSW\_00164] The Implementation of interrupt service routines shall be**

the inclusion of the <ModuleName>.h file.

common header file (e.g. <Module Name>.h).

*Rationale:* Encapsulate an interface between modules in an include file

Interfaces and the corresponding types which are provided exclusively for one module should be separated into a dedicated header file. This should prevent

Common definitions for different interfaces (e.g. types) shall be defined in a

< Module name > shall be derived from "List of Basic Software Modules", [\[7\]](#page-92-9) (2. . . 8 characters). <User> shall be the user module from the same list.

Only the Operating System, complex drivers and modules of the microcontroller

If a transition from an interrupt service routine to an operating system task is needed, it shall take place at the lowest level possible of the Basic Software.

In the case of CAT1 ISRs this shall be at the latest in the Interface layer.

The implementation of interrupt service routines is highly microcontroller

abstraction layer are allowed to implement interrupt service routines.

In the case of CAT2 ISRs this shall be at the latest in the RTE.

*Use Case:* Exchange microcontroller ST10 with STAR12 without affecting higher software

47 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

This means: no interrupts on application level.

Portability and reusability.

dependent.

layers.

–

**shall be separated into a dedicated header file** d

Comment:

<span id="page-46-0"></span>**4.3.2 Software Integration Requirements**

*Upstream requirements:* [RS\\_BRF\\_02056](#page-91-12)

*Use Case:* Example: CanIf\_Pdur.h, CanIf\_Nm.h

*Dependencies:* [\[SRS\\_BSW\\_00346\]](#page-64-0) Basic set of module files.

**done by the Operating System, complex drivers or modules**

*Description:*

*Supporting Material:*

c

d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-47-1"></span>**[SRS\_BSW\_00325] The runtime of interrupt service routines and functions that**

<span id="page-47-0"></span>**[SRS\_BSW\_00342] It shall be possible to create an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed**

*Description:* It shall be possible to create an AUTOSAR ECU out of modules provided as

source code and modules provided as object code, even mixed.

• High efficiency and configurability at ECU configuration time (by integrator) :

Some simple drivers could be provided as object code. More complex and configurable modules could be provided as source code or even generated

The unit of time for specification and configuration of Basic SW modules shall

• IP protection and guaranteed test coverage : object code

<span id="page-47-2"></span>**[SRS\_BSW\_00343] The unit of time for specification and configuration of Basic**

Nevertheless for some module "tick" parameters are accepted

The software specification defines the unit (e.g. µs, s) and software

The runtime of interrupt service routines and functions that are running in

Where an interrupt service routine is likely to take a long time, an operating

**are running in interrupt context shall be kept short** d

interrupt context should be kept short.

system task should be used instead. *Rationale:* Real time behavior, avoid blocking of the whole system. *Use Case:* An ISR calls a callback which is calling other callbacks.

*Dependencies:* [\[SRS\\_BSW\\_00333\]](#page-84-1) Documentation of callback function context

*Description:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

c

c

d

–

Allow both:

code.

–

source code

*Dependencies:* [\[SRS\\_BSW\\_00344\]](#page-11-4) Configuration at Runtime

**SW modules shall be preferably in physical time unit** d

*Rationale:* The duration of a "tick" varies from system to system.

configuration uses these units.

be preferably in physical time unit, not ticks.

OS Modules require time parameter values in ticks.

5

48 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

4

<span id="page-48-1"></span>**[SRS\_BSW\_00160] Configuration files of AUTOSAR Basic SW module shall be**

*Description:* Files holding configuration data for AUTOSAR Basic SW modules shall have a format that is readable and understandable by human beings.

If an SWS of a BSW module is allowed to be linked to more than one

time and that no ambiguity exists at link time.

In CAN Driver there are 2 type definitions

Can\_IdType can be uint16 or uint32 type.

lead to compilation / linking failure in the system.

Hence it should be made sure that there are no ambiguities.

5

49 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Rationale:* If the rule is not followed, systems with multiple implementations of one BSW Module will mostly get an error at compile time or link time.

implementation of another BSW module into an AUTOSAR binary image, then all involved SWS's shall ensure that all externally visible C identifiers (i.e. types, variables, macros, functions, etc) are defined such that no conflicts can arise for surrounding BSW modules using these multiple implementations at compile

If there are 2 CAN drivers implemented in one Autosar system by two different vendors and both implementations defines Can\_IdType differently, then it will

*Rationale:* Plausibility checking, comparison of different versions of configuration data.

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Use Case:*

–

**readable for human beings** d

*Use Case:* XML is readable.

–

*Upstream requirements:* [RS\\_BRF\\_01016](#page-89-6)

i) Can\_IdType ii) Can\_PduType

*Dependencies:* [\[SRS\\_BSW\\_00456\]](#page-49-0)

which are used in CanIf.

<span id="page-48-0"></span>**[SRS\_BSW\_00453] BSW Modules shall be harmonized**

*Supporting Material:*

c

c

d

4

<span id="page-49-0"></span>**[SRS\_BSW\_00456] A Header file shall be defined in order to harmonize BSW**

If more than one implementation of a BSW Module is linked into an Autosar system which results in conflict of externally visible C Identifiers (i.e. types, variables, macros etc ), a common header file may define all the conflicting

Module Abbreviation is defined in Basic Software Module List. It refers to BSW

An AUTOSAR Basic Software module shall only invoke the callback functions of Application Software Components and/or Sensor/Actuator SW-Components

RTE shall not be bypassed if AUTOSAR Basic Software Modules are calling callbacks provided by Application SW-Cs and/or Sensor/Actuator SW-Cs, because only these components are restricted to having only AUTOSAR

*Supporting Material:*

**Modules**

*Description:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:* – *Dependencies:* –

c

d

c

d

–

*Upstream requirements:* [RS\\_BRF\\_01016](#page-89-6)

identifiers.

–

*Upstream requirements:* [RS\\_BRF\\_01064](#page-89-1)

**be invoked by the Basis SW**

The header file shall be named as

<Module Abbreviation>\_GeneralTypes.h

Module which has more than one implementation.

*Rationale:* BSW systems with multiple implementations of one BSW Module will mostly

<span id="page-49-1"></span>**[SRS\_BSW\_00457] Callback functions of Application software components shall**

through the Client Server communication of the RTE.

interfaces. This is to support memory partitioning.

5

50 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

CDDs are not affected by this requirement.

get an error at compile time or link time, if they are not harmonized.

4

<span id="page-50-0"></span>**[SRS\_BSW\_00479] Interfaces for handling request from external devices**

*Description:* Drivers for external devices shall use and offer the same interfaces as internal drivers when calling or being called by the interface module.

*Use Case:* System which uses an internal and an independent external HW Wdg module.

<span id="page-50-1"></span>**[SRS\_BSW\_00483] BSW Modules shall handle buffer alignments internally**

requirements throughout the software stack.

In general, the driver for external devices shall follow the same SWS

specification. For external drivers, when calling Det, use the same module ID

BSW modules which require certain alignment of buffers shall not impose any additional requirements on the users. I.e. Buffers passed as arguments shall be treated as specified by their base types; alignment results from base type

Avoid conflicting alignment requirements within software stack. It shall be possible to allocate RAM buffers without the need to consider alignment

Interoperability of components; avoid "hidden" restrictions in API usage (imposing stricter alignments limits the value range for pointer parameters). Especially drivers shall hide HW/peripheral's alignment requirements from upper layers; they shall not map a HW's/peripheral's alignment requirements to

data buffers, which would result in propagating them to upper layers.

51 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

*Dependencies:* –

c

d

c

d

–

*Upstream requirements:* [RS\\_BRF\\_01056](#page-89-7)

*Upstream requirements:* [RS\\_BRF\\_01056](#page-89-7)

as the internal drivers.

[\[SRS\\_BSW\\_00005\]](#page-45-0)

and platform specifics.

<span id="page-51-0"></span>**4.3.3 Software Module Design Requirements**

MISRA rule is violated).

*Rationale:* Portability, maintainability, error avoidance, safety

<span id="page-51-2"></span>**[SRS\_BSW\_00300] Unique Name of Basic Software Modules**

Convention for module related files:

• Module name: 2..8 letters, derived from [\[7\]](#page-92-9)

Additional Information:

• <Module name>\*.\*

to group module related files.

*Use Case:* Software for safety relevant systems

[\[5\]](#page-92-7)

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

*Use Case:* Example: Can.c, Can.h

[\[7\]](#page-92-9)

**the MISRA C 2012 Standard.**

d

*Description:*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

c

c

d

*Upstream requirements:* [RS\\_BRF\\_01056](#page-89-7)

<span id="page-51-1"></span>**[SRS\_BSW\_00007] All Basic SW Modules written in C language shall conform to**

language and a process to implement and follow these rules.

Examples of MISRA rules violations shall look like:

/\* MR12 RULE XX VIOLATION: Reason \*/ /\* MR12 DIR XX VIOLATION: Reason \*/

MISRA C (see [\[5\]](#page-92-7)) describes programming rules for the C programming

Only in technically reasonable, exceptional cases MISRA violations are

permissible. Such violations against MISRA rules shall be clearly identified and documented within comments in the C source code (including rationale why

AUTOSAR shall identify all AUTOSAR Basic Software Modules by a unique

name. Related file names shall contain the module name.

*Rationale:* The module name serves as an identifier and classification mechanism in order

52 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-52-1"></span>**[SRS\_BSW\_00413] An index-based accessing of the instances of BSW modules**

<span id="page-52-0"></span>**[SRS\_BSW\_00347] A Naming seperation of different instances of BSW drivers**

implementation, not for the software specification):

• All parts shall be separated by underscores "\_".

Driver modules shall be named according to the following rules (only for

• After that the vendor Id defined in the AUTOSAR vendor list has to be given

• At last a vendor specific name (the vendor API infix) follows <Vendor API

• This naming extension applies to the following externally visible elements of

• For API names, <Vendor specific name> should be followed by "\_" and then

• First the module name has to be listed: <Module Abbreviation>

• Only for API names, last name shall be <API Service name>

5

53 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

If instances of BSW modules are characterized by:

• same vendor **and**

• same functionality **and** • same hardware device

*Dependencies:* [\[SRS\\_BSW\\_00347\]](#page-52-0) Naming separation of drivers

they shall be accessed index based.

**shall be done** d

*Description:*

*Supporting Material:*

**shall be in place**

*Description:*

c

d

*Rationale:* – *Use Case:* –

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

<Vendor Id>

the module: **–** File names **–** API names

**–** Published parameters **–** Memory allocation keyword

<API Service Name>.

infix>

*Rationale:* Avoidance of name clashes

4

• Published parameters: CAN\_21\_EXT\_SW\_MAJOR\_VERSION

All AUTOSAR Basic Software Modules shall label enumeration literals and

• <Module Abbreviation> and <Specific name> shall be separated by

• If <Specific name> consists of several words, they shall be separated by

5

5

54 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

[\[7\]](#page-92-9) List of Basic Software Modules (Module Abbreviations)

• Composition: <Module Abbreviation>\_<Specific name> • <Module Abbreviation> shall be written in UPPERCASE

The #define E\_OK and E\_NOT\_OK are exceptions to this.

*Rationale:* Enhance readability and unique classification of enumeration literals and

• <Specific name> shall be written in UPPERCASE

• CAN driver: Can\_21\_Ext\_CanDriver.c

<span id="page-53-0"></span>**[SRS\_BSW\_00441] Naming convention for type, macro and function**

#defines according to the following scheme:

• API: Can\_21\_Ext\_Init

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

c

d

*Dependencies:* –

Examples:

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

underscore

underscore

#defines identifiers.

#define EEP\_SIZE

#define EEP\_PARAM\_CONFIG

Example enumeration literals:

EEP\_DRA\_CONFIG = 0,

Example #define:

typedef enum

EEP\_ARE = 1,

EEP\_EV = 2

{

4

} Eep\_NotificationType;

<span id="page-54-0"></span>**[SRS\_BSW\_00305] Data types naming convention**

following scheme:

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* –

c

d

*Dependencies:* –

c

d

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

Note:

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

defined here.

<span id="page-54-1"></span>**[SRS\_BSW\_00307] Global variables naming convention**

to the following scheme:

lower case

*Dependencies:* [\[SRS\\_BSW\\_00331\]](#page-78-0) [\[SRS\\_BSW\\_00327\]](#page-57-0) [\[SRS\\_BSW\\_00335\]](#page-58-1)

4

All AUTOSAR Basic Software Modules shall label data types according to the

Basic AUTOSAR types ([\[SRS\\_BSW\\_00304\]](#page-72-0)) need not support the scheme

• All AUTOSAR Basic Software Modules shall label global variables according

• Spelling of name: First letter of each word upper case, consecutive letters

• Composition of name: <Module name>\_<Variable name>

5

55 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Rationale:* Enhance readability and unique classification of global variables.

• Only one underscore between module name and variable name

• Composition of type: <Module name>\_<Type name>Type • Only one underscore between module name and type name

• < Type name > shall be written in UpperCamelCase.

*Rationale:* Enhance readability and unique classification of data type identifiers.

4

• Composition of API: <Module name>\_ServiceName()

• Module name: 2..8 letters, derived from [\[7\]](#page-92-9)

The API shows to which module it belongs

• Nm\_RequestBusCommunication()

<span id="page-55-0"></span>**[SRS\_BSW\_00494] ServiceInterface argument with a pointer datatype** d

shall use this postfix in its argument type or -name.

The argument direction of a pointer datatype is always IN. 5

56 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

• Can\_TransmitFrame()

Avoidance of name clashes, uniform AUTOSAR API;

All AUTOSAR Basic Software Modules shall implement an API based on the

• Where <Mip> is the Module implementation prefix and <Sn> is the API

• Spelling of API: First letter of each word upper case, consecutive letters

A ServiceInterface argument with a pointer datatype (DATA\_REFERENCE) shall have a Ptr postfix in its argument type and -name. No other argument type

• Only one underscore between module name and service name

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

<span id="page-55-1"></span>**[SRS\_BSW\_00310] API naming convention**

following naming rules:

<Mip>\_<Sn>

Service name

lower case

• Adc\_Init() • Eep\_Write()

[\[7\]](#page-92-9)

• Nvm\_GetState()

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

c

*Dependencies:* –

c

d

4

rejecting such configurations (according to SWS\_Rte\_07662).

<span id="page-56-0"></span>**[SRS\_BSW\_00373] The main processing function of each AUTOSAR Basic Soft-**

<Module name>\_MainFunction\_<module specific extension> ()

functions with appropriate module specific extensions.

Main processing functions shall not be re-entrant.

5

57 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

easily identifiable.

Note: [\[SRS\\_BSW\\_00494\]](#page-55-0) does not apply on regular C-API.

**ware Module shall be named according the defined convention**

be named according to the following rule:

This depends on Module requirements.

A pointer datatype in ServiceInterface has limitations in use, so it should be

The argument direction IN is because the RTE just transfers the pointer and not the content behind the pointer. An argument direction other than IN would theoretically allocate a buffer for this pointer in the RTE, wherefore the RTE is

The main processing function of each AUTOSAR Basic Software Module shall

Module specific extension shall be used to distinguish between multiple main processing functions of one module (e.g. Cluster index, Rx /Tx . . . ). If only one main processing function exists in one module no module specific extension is

It is responsibility of the modules to either define one main processing function and handle all the processing internally or define multiple main processing

Many modules have one or more functions that have to be called cyclically (e.g. within an OS Task) and that do the main work of the module. These shall have

Main processing functions shall have no parameters and no return value.

*Rationale:*

*Supporting Material:*

c

d

*Description:*

*Rationale:*

*Use Case:* – *Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

required.

unique names.

4

Possible main processing function of EEPROM driver:

Possible main processing functions of FlexRay driver:

void Fr\_MainFunction\_TxClst1(void)

void Fr\_MainFunction\_TxClst2(void)

void Fr\_MainFunction\_RxClst1(void)

void Fr\_MainFunction\_RxClst2(void)

(2. . . 8 characters)

<span id="page-57-0"></span>**[SRS\_BSW\_00327] Error values naming convention**

for all error values:

underscores

• EEP\_E\_BUSY

*Dependencies:* [\[SRS\\_BSW\\_00331\]](#page-78-0) [\[SRS\\_BSW\\_00369\]](#page-32-0)

(2. . . 8 characters)

• EEP\_E\_PARAM\_ADDRESS • EEP\_E\_PARAM\_LENGTH • EEP\_E\_WRITE\_FAILED

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

just illustrates Main processing function possibilities.

• Error values shall have only CAPITAL LETTERS

The error shows to which module it belongs.

The EEPROM driver has the following error values:

• Naming convention: <MODULENAME>\_E\_<ERRORNAME>

Avoidance of name clashes, uniform AUTOSAR error values;

58 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

Please Note: The Use case is no recommendation for the particular Module, it

<Module name> shall be derived from "List of Basic Software Modules", [\[7\]](#page-92-9)

All AUTOSAR Basic Software Modules shall apply the following naming rules

• If <ERRORNAME> consists of several words, they shall be separated by

< MODULENAME > shall be derived from "List of Basic Software Modules", [\[7\]](#page-92-9)

void Eep\_MainFunction(void)

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

c

d

All AUTOSAR Basic Software Modules shall apply the following naming rules

• If <STATUSNAME> consists of several words, they shall be separated by

< MODULENAME > shall be derived from "List of Basic Software Modules", [\[7\]](#page-92-9)

All AUTOSAR Basic Software Modules shall allow the enabling/disabling of detection and reporting of development errors. It shall be configurable and the default value of the configuration shall be that those error type is disabled.

#define EEP\_DEV\_ERROR\_DETECT STD\_ON /\* detection module

5

for status values that are visible outside of the module: • Status values shall have only CAPITAL LETTERS

The status value shows to which module it belongs.

The Eeprom driver has the following status values:

*Dependencies:* [\[SRS\\_BSW\\_00331\]](#page-78-0) Separation of error and status values

**abling/disabling of detection and reporting of development errors.**

has to be properly documented.

Avoidance of name clashes, uniform AUTOSAR status values;

<span id="page-58-0"></span>**[SRS\_BSW\_00350] All AUTOSAR Basic Software Modules shall allow the en-**

*Rationale:* Provide module wide debug instrumentation facilities. Each defined keyword

#if ( EEP\_DEV\_ERROR\_DETECT == STD\_ON )

5

59 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-58-1"></span>**[SRS\_BSW\_00335] Status values naming convention**

underscores

• EEP\_UNINIT • EEP\_IDLE • EEP\_BUSY

(2. . . 8 characters)

*Upstream requirements:* [RS\\_BRF\\_01028](#page-89-11)

Example: In Eep.h:

. . .

..

wide enabled \*/ In source Eep.c:

#include "Eep.h"

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

c

d

4

<span id="page-59-1"></span>**[SRS\_BSW\_00408] All AUTOSAR Basic Software Modules configuration param-**

.. development errors to be detected

#endif /\* EEP\_DEV\_ERROR\_DETECT \*/

named according to the following naming rules:

< Module Abbreviation > is the prefix derived from [\[7\]](#page-92-9).

*Rationale:* Avoidance of name clashes, uniform AUTOSAR configuration naming.

..

*Dependencies:* [\[SRS\\_BSW\\_00337\]](#page-32-2),

*Upstream requirements:* [RS\\_BRF\\_01028](#page-89-11)

(2. . . 8 characters)

**eters shall be named according to a specific naming rule**

separated by underscore.

Modules", [\[7\]](#page-92-9) (2. . . 8 characters)

<span id="page-59-0"></span>**[SRS\_BSW\_00410] Compiler switches shall have defined values**

compiler switch is defined shall not be used.

5

60 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

Uppercase

*Use Case:* Example: CanIfTxConfirmation

*Upstream requirements:* [RS\\_BRF\\_01616,](#page-90-14) [RS\\_BRF\\_01024](#page-89-2)

Types.h

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

*Description:*

c

d

c

d

4

< MODULENAME > shall be derived from "List of Basic Software Modules", [\[7\]](#page-92-9)

All AUTOSAR Basic Software Modules configuration parameters shall be

< ParameterName > may consist of several words which may or may not be

The configuration parameter name can either be in UpperCamelCase or

< Module Abbreviation > shall be derived from "List of Basic Software

Compiler switches shall be compared with defined values. Simple checks if a

In general the symbols which switch functionality on or off are defined in Std\_

• Naming convention: <Module Abbreviation><ParameterName>

4

<span id="page-60-0"></span>**[SRS\_BSW\_00411] All AUTOSAR Basic Software Modules shall apply a naming**

All AUTOSAR Basic Software Modules shall apply the following naming rule for enabling/disabling the existence of the API. It shall be configurable and the default value of the configuration shall be that this API is not available.

#define EEP\_VERSION\_INFO\_API STD\_ON /\*API enabled \*/

61 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

< MODULENAME > shall be derived from "List of Basic Software Modules", [\[7\]](#page-92-9)

*Rationale:* C-Language allows asking for defined symbols. This shall be avoided.

#if ( EEP\_DEV\_ERROR\_DETECT == STD\_ON )

#ifdef EEP\_DEV\_ERROR\_DETECT

**rule for enabling/disabling the existence of the API**

*Rationale:* Enable/Disable the reading out of version information

Example:

Do :

.. Don't:

..

–

*Upstream requirements:* [RS\\_BRF\\_01028](#page-89-11)

Example: In Eep.h:

(2. . . 8 characters)

. . . *Dependencies:* [\[SRS\\_BSW\\_00407\]](#page-25-1)

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

c

d

*Dependencies:* –

Each callout function shall be mapped to its own memory section and memory class. These memory classes will then be mapped to the actually implemented

MSN: Module Short Name as officially defined in AUTOSAR (see supporting

CBN: Call Back Name, which shall have the same spelling of the Callback

Cbn: Callback name using the conventional Camel Case notation for API

The memory segment used for a callout is not known to the module developer. The integrator needs the freedom to map callouts independently from the

In order to ensure uniqueness, it is recommended to use the function's name to derive the name of the memory section and the name of the memory class.

name including module reference but using only capital letters.

#define COM\_START\_SEC\_COM\_SOMECALLOUT\_CODE

#define COM\_STOP\_SEC\_COM\_SOMECALLOUT\_CODE

62 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-61-0"></span>**[SRS\_BSW\_00463] Naming convention of callout prototypes**

memory classes at integration time.

— Start section definition: —

— Stop section definition: —

void MSN\_Cbn (void);

Where:

material).

names.

module's design.

For example:

#include "Com\_MemMap.h"

#include "Com\_MemMap.h"

void Com\_SomeCallout(void);

The following naming convention shall be used:

#define MSN\_START\_SEC\_CBN\_CODE

#define MSN\_STOP\_SEC\_CBN\_CODE

— Function prototype definition: —

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

[\[7\]](#page-92-9)

<span id="page-62-0"></span>**[SRS\_BSW\_00464] File names shall be considered case sensitive regardless of**

*Description:* File names shall be considered case sensitive regardless of the filesystem in

The file name "ModuleAbc.h" is defined in a SWS;

If the file "moduleabc.h" is included with the directive

on a case sensitive file system, the file won't be found.

<span id="page-62-1"></span>**[SRS\_BSW\_00465] It shall not be allowed to name any two files so that they only**

*Description:* It shall not be allowed to name any two files so that they only differ by the cases

5

63 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Rationale:* Problems deriving potentially ambiguous name definitons must be avoided

already in the specification phase

Some file systems do not distinguish between file names spelled with the same letters but with different cases. Allowing such variability in the definitions can

If different implementers implement modules using same names with different cases, the compile and link process shall have unpredictable results depending on the file system on which they are executed, leading eventually to errors

"moduleabc.h" and "ModuleAbc.h" are implemented by two different implementers and then included in modules developed by different

**the filesystem in which they are used** *Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

which they are used.

cause ambiguities.

implementers.

–

**differ by the cases of their letters** *Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

of their letters.

(source or object file not found). Example of wrong implementation:

#include <ModuleAbc.h>

d

*Rationale:*

*Use Case:*

*Dependencies:* –

*Supporting Material:*

c

d

4

are defined and they are specified to contain different information.

At compile time a compiler running in a file system which does not distinguish between cases shall include one or the other in a non predictable order.

In a SWS the include files:

<span id="page-63-1"></span>**[SRS\_BSW\_00480] Null pointer errors shall follow a naming rule**

*Description:* NULL pointer error naming convention. The name for the development errors for NULL pointer violations is <MIP>\_E\_PARAM\_POINTER.

<span id="page-63-0"></span>**[SRS\_BSW\_00487] Errors for module initialization shall follow a naming rule**

*Description:* The name for the development errors for uninitialized modules is <MIP>\_E\_

64 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

RTE.h rte.h

*Dependencies:* [\[SRS\\_BSW\\_00464\]](#page-62-0)

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

*Rationale:* Harmonization of standard

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

–

UNINIT. *Rationale:* Harmonization of standard

*Use Case:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

c

d

c

d

c

<span id="page-64-1"></span>**[SRS\_BSW\_00481] Invalid configuration set selection errors shall follow a nam-**

Invalid configuration set selection error naming convention

<span id="page-64-2"></span>**[SRS\_BSW\_00482] Get version information function shall follow a naming rule**

<span id="page-64-0"></span>**[SRS\_BSW\_00346] All AUTOSAR Basic Software Modules shall provide at least**

5

65 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

All AUTOSAR Basic Software Modules shall provide a standardized set of unique header files which separates source code from configuration. The exact structure shall be defined in [\[7,](#page-92-9) SWS BSW General] including the naming

The name for the invalid configuration set selection errors <MIP>\_E\_INIT\_

The get version information API name follows [\[SRS\\_BSW\\_00310\]](#page-55-1) and has Get

**ing rule**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

d

c

d

c

d

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

FAILED. *Rationale:* Harmonization of standard

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

Example:

*Rationale:* Harmonization of standard

*Upstream requirements:* [RS\\_BRF\\_02080,](#page-91-13) [RS\\_BRF\\_01024](#page-89-2)

convention using the module name.

–

**a basic set of module files**

VersionInfo as Service name.

void Eep\_21\_LDExt\_GetVersionInfo ( Std\_VersionInfoType \*versioninfo)

4

*Use Case:* Separate post built configuration data from precompile configuration data, source code from configuration data in general etc..

<span id="page-65-0"></span>**[SRS\_BSW\_00314] All internal driver modules shall separate the interrupt frame**

• <Module name>\_Irq.c: implementation of interrupt frame

*Dependencies:* [\[SRS\\_BSW\\_00345\]](#page-12-0), [\[SRS\\_BSW\\_00347\]](#page-52-0), [\[SRS\\_BSW\\_00314\]](#page-65-0),

service routine in the following way:

*Rationale:* Flexibility using different compilers and/or different OS integrations

implemented directly without changing the driver code.

66 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

source code change.

[\[SRS\\_BSW\\_00419\]](#page-15-1)

(2. . . 8 characters)

**definition from the service routine** *Upstream requirements:* [RS\\_BRF\\_01144](#page-90-15)

frame

of causing an interrupt.

(2. . . 8 characters)

Source code and configuration are strictly separated. User defined

configurations will not imply a change of the original source code. Other BSW Modules which need to access configuration data can do this without need for

< Module name > shall be derived from "List of Basic Software Modules", [\[7\]](#page-92-9)

All internal driver modules shall separate the interrupt frame definition from the

• <Module name>.c: implementation of service routine called from interrupt

The service routine can be called directly during module test without the need

< Module name > shall be derived from "List of Basic Software Modules", [\[7\]](#page-92-9)

The interrupt could be realized as ISR frame of the operating system or

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

c

d

<span id="page-66-0"></span>**[SRS\_BSW\_00447] Standardizing Include file structure of BSW Modules Imple-**

Application Types Header file in the Module Header File.

shall only be defined in RTE Types Header file only.

providing the interface for interaction with the RTE.

The proper types shall be generated in Rte\_Type.h.

• A Basic Software Module implementing an Autosar Service shall include its

• Data Types used in Standard Interface and Standard AUTOSAR Interface

• A Basic Software Module implementing an Autosar Service shall include Rte\_<ModuleShortName>.h as AUTOSAR Service Application Header File,

• A Basic Software Module implementing an Autosar Service shall include its AUTOSAR Service Application Header File in module files, which are using RTE interfaces. The Application Header file shall not be included in module

files, which are in included directly or indirectly by other modules.

Status and in the AUTOSAR Interface "NvMService" operation

Data Type NvM\_RequestResultType used in BSW C-API NvM\_GetError

GetErrorStatus (OUT NvM\_RequestResultType RequestResult

Rte\_Type.h shall be included in BSW module header file via Rte\_"Service"\_

Rte\_Type.h shall be included in SW-C module header file via Rte\_"Swc"\_Type.h

Standardizing Include Header file structure will allow common data types to be defined in RTE Types header files. This will avoid double and inconsistent definition of data types in both BSW and Software Component. This will also

All BSW Services which are called by Application SW-C and share data types. E.g. Asynchronous NvRAM Block request result returned by the operation Get

Please see the Figure "Relationships between RTE Header Files" and related

avoid type casts if SW-Cs are communicating with Autosar Services.

ErrorStatus and API service NvM\_GetErrorStatus.

information in Chapter "RTE Modules" of [\[8,](#page-92-10) SWS Rte].

67 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

**menting Autosar Service** d

Ptr); is same.

Type.h

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-67-0"></span>**[SRS\_BSW\_00348] All AUTOSAR standard types and constants shall be placed**

Standard type header file naming convention: Std\_Types.h

*Rationale:* Provide uniform framework wide access to standard types to be used by all

*Use Case:* Each module that uses AUTOSAR integer data types and/or the standard return type shall include the file Std\_Types.h.

Important note for implementation of this header file:

• include the Platform specific type header (Platform\_Types.h)

All AUTOSAR standard types and constants shall be placed and organized in a

• define values for STD\_ON, STD\_OFF, STD\_HIGH, STD\_LOW, STD\_ACTIVE,

Because E\_OK is already defined within [\[3,](#page-92-5) OSEK OS], E\_OK has to be

/\* for ISO 17356-3 compliance this typedef has been added

**and organized in a standard type header file**

STD\_IDLE

*Dependencies:* [\[SRS\\_BSW\\_00357\]](#page-71-0), [\[SRS\\_BSW\\_00353\]](#page-68-0)

modules.

\*/

standard type header file.

This standard type header file shall

• define the type Std\_ReturnType

checked for being already defined:

#ifndef STATUSTYPEDEFINED

#define STATUSTYPEDEFINED

#define E\_OK 0

#endif

typedef unsigned char StatusType;

68 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

• define values for E\_OK and E\_NOT\_OK

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

d

*Description:*

*Supporting Material:*

c

<span id="page-68-0"></span>**[SRS\_BSW\_00353] All integer type definitions of target and compiler specific**

Name of platform types header file: Platform\_Types.h *Rationale:* Separate compiler and µC-specific integer types from standard types.

*Use Case:* Changing the microcontroller and/or compiler shall only affect a limited number

<span id="page-68-2"></span>**[SRS\_BSW\_00301] All AUTOSAR Basic Software Modules shall only import the**

<span id="page-68-1"></span>**[SRS\_BSW\_00302] All AUTOSAR Basic Software Modules shall only export in-**

*Description:* All AUTOSAR Basic Software Modules shall export only that kind of information

5

69 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Rationale:* Prevent other modules accessing functionality and data that is 'none of their

in their correspondent header-files explicitly needed by other modules.

All AUTOSAR Basic Software Modules shall only import the necessary information (i.e. header files) that is required to fulfill the modules functional

Promote defensive module layout. Modules shall not import functionality that

All integer type definitions of target and compiler specific scope shall be placed

**scope shall be placed and organized in a single type header**

and organized in a single type header.

*Upstream requirements:* [RS\\_BRF\\_02080](#page-91-13)

of files.

–

–

**formation needed by other modules** *Upstream requirements:* [RS\\_BRF\\_02024](#page-91-14)

business'.

**necessary information** d

*Dependencies:* [\[SRS\\_BSW\\_00308\]](#page-73-0), [\[SRS\\_BSW\\_00348\]](#page-67-0)

requirements.

could be misused.

Shorten compile times.

d

c

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

d

*Use Case:* – *Dependencies:* –

4 *Use Case:* The NvM shall not know all processor registers because someone has included the processor register file in another header file used by the NvM.

<span id="page-69-0"></span>**[SRS\_BSW\_00328] All AUTOSAR Basic Software Modules shall avoid the dupli-**

*Description:* All AUTOSAR Basic Software Modules should avoid the duplication of code.

*Use Case:* A module contains 4 code segments which are equal. During maintenance of

the module 3 of them have been updated, 1 has been forgotten → bug.

All AUTOSAR Basic Software Modules implementing shared code shall ensure reentrancy if code is exposed to preemptive or parallel environments. For multi-core systems, reentrancy shall be ensured for unrestricted concurrent

Shared code eases functional composition, reusability, code size reduction and maintainability. As a drawback, shared code shall be implemented reentrant if it is used in preemptive environments or on multiple partitions in parallel. Please note that an implementation that is reentrant on single core systems might not

A subroutine or function is reentrant if a single copy of the routine can be called from several task contexts simultaneously without conflict. Use the following

execution of that service on several cores (concurrency safety).

be concurrency safe when used in a Multi-Core environment.

• Guard static and/or global variables using blocking mechanisms

70 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

• Avoid use of static and/or global variables

*Upstream requirements:* [RS\\_BRF\\_02072,](#page-91-15) [RS\\_BRF\\_02112,](#page-91-16) [RS\\_BRF\\_02032](#page-91-17)

*Dependencies:* –

–

*Rationale:* Avoid bugs during maintenance

<span id="page-69-1"></span>**[SRS\_BSW\_00312] Shared code shall be reentrant** d

reentrancy techniques:

• Use dynamic stack variables

–

*Supporting Material:*

**cation of code**

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

c

d

c

<span id="page-70-0"></span>**[SRS\_BSW\_00006] The source code of software modules above the** µ**C Abstrac-**

Those software modules have to be developed once and shall be compilable for all processor platforms without any changes. Any necessary processor or compiler specific instructions (e.g. memory locators, pragmas, use of atomic bit

In the case where the entire driver is delivered as source this isn't a problem. In the case where the MCAL BSW module is delivered as object code, the interrupt handler could be written as a pair of small stubs (a cat1 stub and a cat2 stub) that are delivered as source, compiled as necessary, and simply call

manipulations etc.) have to be exported to macros and include files.

**tion Layer (MCAL) shall not be processor and compiler dependent.**

*Rationale:* Minimize number of variants and development effort

<span id="page-70-1"></span>**[SRS\_BSW\_00439] Enable BSW modules to handle interrupts** d

requirement within the module.

requirement resides.

*Description:* Autosar shall allow BSW modules to define and handle Interrupts.

<span id="page-70-2"></span>**[SRS\_BSW\_00448] Module SWS shall not contain requirements from other mod-**

*Rationale:* Increase consistency between SWS documents, ease change management of

5

71 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

It shall not be allowed for a module SWS to add requirements from other

• If a requirement is missing, then raise an Rfc, possibly resulting in a valid

• For this valid requirement give reference of the document where original

*Upstream requirements:* [RS\\_BRF\\_01000](#page-89-12)

*Use Case:* NvM, Network Management, . . .

the main handler.

–

modules:

documents.

–

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c

**ules** d

*Description:*

4

<span id="page-71-1"></span>**[SRS\_BSW\_00449] BSW Service APIs used by Autosar Application Software**

*Rationale:* RTE call of BSW service always expect a return value of Std\_ReturnType

<span id="page-71-0"></span>**[SRS\_BSW\_00357] For success/failure of an API call a standard return type shall**

*Description:* For success/failure of an API call, a return type is defined in Std\_Types.h which

72 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

Enforces usage of already defined types instead of attempting to override

If different success states can occur and they are of interest for the caller then

indicates the success or failure of the call.

different return values need to be defined. *Dependencies:* [\[SRS\\_BSW\\_00348\]](#page-67-0), [\[SRS\\_BSW\\_00377\]](#page-72-1),[\[SRS\\_BSW\\_00359\]](#page-77-0)

requirement in MCU Driver SRS

Std\_ReturnType, return value.

APIs are accessed by the RTE.

CAN Driver SWS using requirements from MCU Driver SRS. In this case there

Every BSW Service API called by application software via RTE shall return a

Refer to the Port Interface Section of the respective module, to confirm if the

RTE always expects return type of Std\_ReturnType for the BSW Service API Call, any other return type or void shall cause incompatibility between the RTE

shall be a valid CAN requirement in SRS which refers to the particular

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

**be defined**

*Rationale:*

*Supporting Material:*

c

d

c

*Dependencies:* –

c

*Dependencies:* –

–

**shall return a Std\_ReturnType** d

and BSW.

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-89-2)

–

existing ones.

<span id="page-72-1"></span>**[SRS\_BSW\_00377] A Basic Software Module can return a module specific types**

return values: E\_OK (0), CAN\_BUSY (1), E\_OK is taken from Std\_Types.h, CAN\_

Note: no strong type checking possible because return type is uint8 and values

Return values: CAN\_OK, CAN\_BUSY, Can\_ReturnType is an enumeration type

Note: strong type checking possible because only the values of the enumeration may be assigned to variables of type Can\_ReturnType. E\_OK

<span id="page-72-0"></span>**[SRS\_BSW\_00304] All AUTOSAR Basic Software Modules shall use only AU-**

*Description:* All AUTOSAR Basic Software Modules shall not use the native C data types.

73 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

MISRA-C compliance, portability, reusability. The usage of native C-data types (e.g. char, int, short, long, float, double, ...) is forbidden as size and/or sign and/ or accuracy are not unambiguously defined and therefore are platform specific.

*Description:* A Basic Software Module can return a module specifictypes.

are only #defines. E\_OK can be used.

Can\_ReturnType Can\_Write(. . . )

Example for possibility 1: uint8 Can\_Write(. . . )

BUSY is #defines in can.h.

Example for possibility 2:

in can.h:

{

*Dependencies:* [\[SRS\\_BSW\\_00357\]](#page-71-0)

*Dependencies:* [\[SRS\\_BSW\\_00353\]](#page-68-0)

–

typedef enum

CAN\_OK = 0,

CAN\_BUSY = 2,

} Can\_ReturnType;

cannot be used here!

**TOSAR data types instead of native C data types** d

*Use Case:* Portability between different architectures.

[\[SRS\\_BSW\\_00007\]](#page-51-1) MISRA C, [\[5\]](#page-92-7)

d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

c

For simple logical values and for API return values (if applicable) AUTOSAR

The only allowed operations shall be: assignment, return, test for quality.

#include "Std\_Types.h" /\* this automatically includes

Compiler vendors that provide a boolean data type that cannot be disabled

Direct use of not standardized keywords like "\_near", "\_far", "\_pascal" in the frameworks source code will create compiler and platform dependencies that

reusability of influenced code is deteriorated and effective release management

AUTOSAR Basic Software Modules shall not define global data in their header

If global variables have to be used, the definition shall take place in the C file.

must strictly be avoided. If no precautions were made, portability and

have to change their compiler (i.e. make it ANSI C compliant).

<span id="page-73-1"></span>**[SRS\_BSW\_00306] AUTOSAR Basic Software Modules shall be compiler and**

<span id="page-73-0"></span>**[SRS\_BSW\_00308] AUTOSAR Basic Software Modules shall not define global**

5

74 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Description:* All AUTOSAR Basic Software Modules shall not use compiler or platform

<span id="page-73-2"></span>**[SRS\_BSW\_00378] AUTOSAR shall provide a boolean type** d

*Rationale:* Repeating requests of several WGs to define a boolean data type.

shall provide a boolean type.

API return value. Example:

Platform\_Types.h \*/

specific keywords directly.

is costly and hard to maintain.

boolean Eep\_Busy(void) {. . . }

if (Eep\_Busy() == FALSE) {. . . }

In file Eep.h:

In calling module:

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

–

**data in their header files, but in the C file**

*Upstream requirements:* [RS\\_BRF\\_01056](#page-89-7)

files.

c

*Dependencies:* –

**platform independent** d

4 *Rationale:* Avoid multiple definition and uncontrolled spreading of global data, limit visibility

<span id="page-74-1"></span>**[SRS\_BSW\_00309] All AUTOSAR Basic Software Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword**

read-only purposes by explicitly assigning the const keyword.

<span id="page-74-0"></span>**[SRS\_BSW\_00484] Input parameters of scalar and enum types shall be passed**

Std\_ReturnType <Mip>\_SomeFunction(uint8 SomeParameter);

75 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Description:* All input parameters of scalar or enum type shall be passed as a value..

defined with the following signature:

In principle, all global data shall be avoided due to extra blocking efforts when used in preemptive runtime environments. Unforeseen effects are to occur if no precautions were made. If data is intended to serve as constant data, global exposure is permitted only if data is explicitly declared read-only using the

For example a function named <Mip>\_SomeFunction with a return type of Std\_ ReturnType and a single parameter named SomeParameter of type uint8 is

*Description:* All AUTOSAR Basic Software Modules shall indicate all global data with

of global variables.

const qualifier.

–

*Upstream requirements:* [RS\\_BRF\\_01056](#page-89-7)

–

*Use Case:* const uint8 MaxPayload = 0x18;

–

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**as a value.**

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c

d

c

d

c

<span id="page-75-0"></span>**[SRS\_BSW\_00485] Input parameters of structure type shall be passed as a ref-**

*Description:* All input parameters of structure type shall be passed as a reference constant

*Rationale:* Passing input parameters of structure type by value would result in additional run-time overhead due to efforts for copying the whole structure.

> For example a function named <Mip>\_SomeFunction with a return type of Std\_ ReturnType and a single parameter named SomeParameter of type Some Structure (where SomeStructure is a struct) is defined with the following

This effectively matches the behavior specified in the ISO-C:99 namely that a "declaration of a parameter as 'array of type' shall be adjusted to 'qualified

For example a function named <Mip>\_SomeFunction with a return type of Std\_ ReturnType and a single parameter named SomeParameter of type array of

Std\_ReturnType <Mip>\_SomeFunction(const uint8 \* SomeParameter);

76 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

Std\_ReturnType <Mip>\_SomeFunction(const SomeStructure \* Some

<span id="page-75-1"></span>**[SRS\_BSW\_00486] Input parameters of array type shall be passed as a reference**

*Description:* All input parameters of array type shall be passed as a reference to the

uint8 is defined with the following signature:

constant array base type

pointer to type'".

**erence to a constant structure**

d

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

c

d

*Upstream requirements:* [RS\\_BRF\\_01056](#page-89-7)

structure

signature:

Parameter);

–

**to the constant array base type**

*Upstream requirements:* [RS\\_BRF\\_01056](#page-89-7)

–

<span id="page-76-0"></span>**[SRS\_BSW\_00358] The return type of init() functions implemented by AUTOSAR**

*Description:* The return type of init() functions implemented by AUTOSAR Basic Software

*Rationale:* Errors in initialization data shall be detected during configuration time (e.g. by

<span id="page-76-1"></span>**[SRS\_BSW\_00414] Init functions shall have a pointer to a configuration structure**

available, the pointer to the base configuration structure (see

available, a NULL\_PTR shall be passed for this parameter.

void Eep\_Init (const Eep\_ConfigType \*ConfigPtr)

77 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

It shall be used for init function argument

*Dependencies:* [\[SRS\\_BSW\\_00101\]](#page-23-1), [\[SRS\\_BSW\\_00358\]](#page-76-0), [\[SRS\\_BSW\\_00400\]](#page-21-2)

For post-build time configuration, or when multiple configuration sets are

[\[SRS\\_BSW\\_00438\]](#page-21-1)) shall be passed to the init function of the BSW module. For pre-compile and link time configuration, when only one configuration set is

**Basic Software Modules shall be void** *Upstream requirements:* [RS\\_BRF\\_01056](#page-89-7)

–

*Upstream requirements:* [RS\\_BRF\\_01056](#page-89-7)

Modules shall be void.

configuration tool).

<Mip>\_ConfigType

Example:

–

d

c

d

*Use Case:* – *Dependencies:* –

**as single parameter**

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Rationale:* –

All AUTOSAR Basic Software Modules callback functions shall use void return

The caller of the callback function shall consider the case that the environment (RTE) can return infrastructure errors (refer [SWS\_Rte\_02593]) e.g. in case the partition is currently not available. In case the callback is used as notification only, the caller can assume that always E\_OK is returned. Older releases of the RTE required C/S operations to return a Std\_ReturnType, but this has changed, so void is also possible. For backward compatibility reason existing interface

<span id="page-77-0"></span>**[SRS\_BSW\_00359] Callback Function Return Types for AUTOSAR BSW**

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-89-7) [RS\\_BRF\\_01064](#page-89-1)

Additional Information:

*Rationale:* Callbacks could be used for notifications.

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-89-7) [RS\\_BRF\\_01064](#page-89-1)

*Rationale:* Enhance flexibility and scope of callback functionality.

parameters.

be passed.

–

type unless an error is returned.

may deviate from the requirement.

<span id="page-77-1"></span>**[SRS\_BSW\_00360] AUTOSAR Basic Software Modules callback functions are**

*Description:* AUTOSAR Basic Software Modules callback functions are allowed to have

If callback functions do serve as simple triggers, no parameter is necessary to

If additional data is to be passed to the caller within the callback scope, it shall

be possible to forward the contents of that data using a parameter.

78 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

d

*Description:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Use Case:* – *Dependencies:* –

–

**allowed to have parameters**

<span id="page-78-1"></span>**[SRS\_BSW\_00440] The callback function invocation by the BSW module shall**

*Description:* The callback function invocation by the BSW module, which is routed via RTE

<span id="page-78-2"></span>**[SRS\_BSW\_00330] It shall be allowed to use macros instead of functions where**

checking of function parameters and return values.

*Dependencies:* Macros as well as inline functions are only possible when source code is

<span id="page-78-0"></span>**[SRS\_BSW\_00331] All Basic Software Modules shall strictly separate error and**

*Description:* All Basic Software Modules shall strictly separate error and status information.

79 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

*Rationale:* Common API specification of AUTOSAR Basic Software Modules.

[\[SRS\\_BSW\\_00327\]](#page-57-0) Error values naming convention [\[SRS\\_BSW\\_00335\]](#page-58-1) Status values naming convention

Attention has to be paid within reentrant systems.

It shall be allowed to use macros instead of functions where source code is

It shall be allowed to use inline functions for the same purpose. Inline functions have the advantage (compared to macros) that the compiler can do type

shall follow the signature provided by RTE to invoke servers via Rte\_Call API.

The callback function has to be to be compatible to Rte\_Call API of the RTE to enable a type safe configuration and implementation of AUTOSAR Services and IO Hardware Abstraction. Instance pointers are in Basic Software not

**follow the signature provided by RTE to invoke servers via Rte\_Call API**

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-89-7) [RS\\_BRF\\_01064](#page-89-1)

allowed.

**source code is used and runtime is critical** d

*Rationale:* Improve runtime behavior.

delivered.

MISRA-C (see [\[5\]](#page-92-7))

used and runtime is critical.

*Dependencies:* [\[SRS\\_BSW\\_00359\]](#page-77-0)

–

d

c

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

c

*Use Case:* –

**status information** d

*Dependencies:* –

*Supporting Material:*

*Use Case:* –

<span id="page-79-0"></span>**[SRS\_BSW\_00462] All Standardized Autosar Interfaces shall have unique re-**

the definition in the related SWS document.

*Rationale:* The standardized Autosar Interfaces definitions are not binding without a

<span id="page-79-1"></span>**[SRS\_BSW\_00454] An alternative interface without a parameter of category**

In case an AUTOSAR interface supports a parameter of category DATA\_ REFERENCE, an alternative interface without such a parameter shall be

of the data is not known. Therefore, if safety is an issue, the alternative

passes a DATA\_REFERENCE to the BSW with higher privileges.

80 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

In general, to avoid such problems, AUTOSAR Interfaces should not use a

interface needs to be available and to be used.

*Use Case:* ECUs with safety requirements where an application with lower privileges

A DATA\_REFERENCE will show up as a pointer to data at the interface level. AUTOSAR BSW can not do a full safety check on the pointer because the size

All Standardized Autosar Interfaces shall have unique requirement Id / number. The purpose of the standardized AUTOSAR Interface definition is to provide a standard which has to be considered by Software Components defining

Therefore the Port of the Software Component has to be at least compatible to

A SWC deviating from the Operation names will hinder the integration process. This is because the Ports of the Service and the Ports of the Service User

**quirement Id / number**

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

c

d

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-89-7) [RS\\_BRF\\_01024](#page-89-2)

Service ports.

requirement Id.

–

**DATA\_REFERENCE shall be available.** *Upstream requirements:* [RS\\_BRF\\_01056](#page-89-7)

available.

–

DATA\_REFERENCE.

(SWC) are NOT compatible.

<span id="page-80-0"></span>**[SRS\_BSW\_00477] The functional interfaces of AUTOSAR BSW modules shall**

specified in C99 according to ISO/IEC 9899:1999.

application programming.

*Use Case:* AUTOSAR implementation in C, C++.

[\[9,](#page-92-11) ISO C99]

**by a BSW module in different partitions**

code. *Rationale:* Performance, error avoidance. *Use Case:* BSW running on multi core systems

*Dependencies:* [\[SRS\\_BSW\\_00426\]](#page-27-0)

–

*Upstream requirements:* [RS\\_BRF\\_01160,](#page-90-16) [RS\\_BRF\\_02040](#page-91-18)

the specified minimum (31 characters).

The specification of functional interfaces of AUTOSAR BSW modules shall be

The number of significant characters allowed for external identifier can exceed

This implies that languages, which can interface to C99 can be used for

A useful reduction of programming languages to current programming languages reduces the impacts on AUTOSAR definitions and specifications due to logical and/or technical differences of different programming languages.

<span id="page-80-1"></span>**[SRS\_BSW\_00459] It shall be possible to concurrently execute a service offered**

If a service supports concurrent execution in different partitions , the

to the same service at the same time do not interfere with each other.

81 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

implementation of the service shall ensure that concurrent handling of calls is performed in a multi-core safe manner, i.e. several calls from different partitions

This can be implemented, for example, by using exclusive areas and re-entrant

**be specified in C99**

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

c

d

*Dependencies:* –

d

*Upstream requirements:* [RS\\_BRF\\_01056](#page-89-7)

If BSW is executed in multiple partitions, all functions in a BSW module entity shall conform to the reentrancy level enforced by the API description of the

If a module can be invoked locally in multiple partitions, reentrancy also implies

If the description of a module entity contains the optional reentrancy level attribute, this level must be compliant to the reentrancy requirements of the implemented entry, and the implementation must conform to the reentrancy

implemented Bsw module entry, or to a stricter level.

level enforced by the description of the module entity.

<span id="page-81-2"></span>**[SRS\_BSW\_00009] All Basic SW Modules shall be documented according to a**

The module documentation shall contain at least the following items: • Cover sheet with title, version number, date, author, document status,

• Change history with version number, date, author, change description,

safe execution in parallel on multiple cores.

<span id="page-81-1"></span>**[SRS\_BSW\_00460] Reentrancy Levels**

*Rationale:* Performance, error avoidance. *Use Case:* BSW running on multi core systems

<span id="page-81-0"></span>**4.3.4 Software Documentation Requirements**

document name

document status

• Functional overview

• Module requirements

• Table of contents (navigable)

• Source file list and description

• Used resources (interrupts, µC peripherals etc.)

• Integration description (OS, interface to other modules etc.)

5

82 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

5

*Dependencies:* [\[SRS\\_BSW\\_00426\]](#page-27-0)

–

*Upstream requirements:* [RS\\_BRF\\_01192](#page-90-17)

d

*Description:*

*Supporting Material:*

**common standard.**

*Description:*

c

d

*Upstream requirements:* [RS\\_BRF\\_01160,](#page-90-16) [RS\\_BRF\\_02040](#page-91-18)

4

The module documentation shall also contain examples for

<span id="page-82-0"></span>**[SRS\_BSW\_00401] Documentation of multiple instances of configuration param-**

*Rationale:* Overall (throughout the complete Basic Software) harmonization of

*Use Case:* Id of a PDU is multiple time present dependent on the number of PDUs to be

83 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

"Multiplicity" defines how many times an entity (in this case configuration

The multiplicity of each configuration parameter has to be documented.

It shall be documented what determines the number of entries (e.g. "one per

default value, relation to other parameters

• the correct usage of the API • the configuration of the module

*Rationale:* User acceptance, maintainability, usability

*Dependencies:* [\[SRS\\_BSW\\_00010\]](#page-83-0), [\[SRS\\_BSW\\_00333\]](#page-84-1)

parameter) is instanciated.

configuration parameter naming.

*Use Case:* Standard Core

**eters shall be available** d

–

frame").

–

sent/received.

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

c

c

4 • Configuration description with parameter, description, unit, validrange,

<span id="page-83-1"></span>**[SRS\_BSW\_00172] The scheduling strategy that is built inside the Basic Soft-**

The scheduling strategy that is built inside the Basic Software Modules shall be

• for each cyclic function: invocation rate (either fixed value or allowed range)

Today scheduling mechanisms differ between ECUs. A Basic Software Module provides several entry points to be accessed by the other Basic Software Modules/surrounding system. E.g. a function can react directly on event or by a

On the one hand it is possible to avoid any direct function call between BSW modules by using only scheduling and data interface - more deterministic. On the other hand it is possible that beside the scheduling additional functional

The integrating SW-system and its SW-architecture might restrict direct function calls between SW-components. Thus not any SW-component will fit in this

For software integration the following data shall be available for each supported

Due to stability of documentation, this information is provided in a separate document for each supported platform. If a further platform is added, the

scheduled polling. The differences may result in difference in real-time

interfaces exists to control BSW modules - less deterministic.

<span id="page-83-0"></span>**[SRS\_BSW\_00010] The memory consumption of all Basic SW Modules shall be**

**documented for a defined configuration for all supported platforms.** d

module documentation remains unvalid

*Use Case:* Microcontroller selection, software integration, configuration of operating

5

84 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

To achieve this, the following items shall be traced by BSW specific SWS:

**ware Modules shall be compatible with the strategy used in the system**

compatible with the strategy used in the system.

• execution order (dependencies to other modules)

• minimum and maximum function runtime (WCET)

• synchronous / asynchronous processing

requirements, system load, latency etc.!

• polling / event driven

• cooperative / pre-emptive

• maximum interrupt rate

SW-system.

platform:

system

- RAM/ROM consumption

–

*Upstream requirements:* [RS\\_BRF\\_01320](#page-90-18)

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

c

*Dependencies:* –

4

<span id="page-84-1"></span>**[SRS\_BSW\_00333] For each callback function it shall be specified if it is called**

*Description:* For each callback function it shall be specified if it is called from interrupt

*Rationale:* User awareness. The code inside a callback function called from an ISR has to

<span id="page-84-0"></span>**[SRS\_BSW\_00374] All Basic Software Modules shall provide a readable module**

identification in their published parameters.

The vendor ID shall be represented in uint16 (16 bit). The format of the vendor identification shall be only: #define <MODULENAME>\_VENDOR\_ID 0x0000u

without any cast to allow a verification in pre-processor.

5

85 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

All Basic Software Modules shall provide a readable module vendor

Some notification function is called from an ISR of the CAN driver. The user filling this callback function has to know that the function is running in interrupt

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01064](#page-89-1)

context or not.

be kept short.

context!

–

*Upstream requirements:* [RS\\_BRF\\_01032](#page-89-3)

Naming convention:

*Rationale:* Allow identification of module vendor

*Use Case:* EEP\_VENDOR\_ID

*Dependencies:* –

<MODULENAME>\_VENDOR\_ID

**from interrupt context or not**

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

**vendor identification**

c

d

c

d

4

<span id="page-85-1"></span>**[SRS\_BSW\_00379] All software modules shall provide a module identifier in the**

The value shall be taken from the Basic Software Module List.

The module ID shall be represented in uint16 (16 bit).

• [\[7\]](#page-92-9), column 'Module ID', defines the module IDs.

<span id="page-85-0"></span>**[SRS\_BSW\_00003] All software modules shall provide version and identification**

5

86 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

[\[7\]](#page-92-9) (2. . . 8 characters)

**header file and in the module XML description file.** *Upstream requirements:* [RS\\_BRF\\_01056,](#page-89-7) [RS\\_BRF\\_01032](#page-89-3)

Naming convention:

*Dependencies:* [\[SRS\\_BSW\\_00334\]](#page-88-1) Provision of XML file

import header files.

[\[7\]](#page-92-9) (2. . . 8 characters)

In file Eep.h:

*Upstream requirements:* [RS\\_BRF\\_01032](#page-89-3)

runtime.

automatically.

*Rationale:* Compatibility checking, configuration supervision

the module XML description file.

<MODULENAME>\_MODULE\_ID

*Rationale:* Required for error reporting to Default Error Tracer (Det).

#define EEP\_MODULE\_ID 90

• For AUTOSAR vendor ID list see [\[10\]](#page-92-12).

• < MODULENAME > shall be derived from "List of Basic Software Modules",

All software modules shall provide a module ID both in the header file and in

• < MODULENAME > shall be derived from "List of Basic Software Modules",

All software modules shall provide a readable software version number in all

Version number macros can be used for checking (Inter Module Checks) and reading out the software version of a software module during compile time and

It is preferred to derive this information from the version management system

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

**information**

*Description:*

c

d

c

d

4

<span id="page-86-0"></span>**[SRS\_BSW\_00318] Each AUTOSAR Basic Software Module file shall provide ver-**

Each AUTOSAR Basic Software Module file shall provide version numbers in

AR: Major/Minor/Revision Release Version number of AUTOSAR specification

SW: Major/minor/patch version number of the vendor specific implementation

Example: Adc vendor module version 1.14.9; implemented according to the

*Use Case:* –

*Supporting Material:*

*Description:*

*Use Case:*

c

d

*Dependencies:* [\[SRS\\_BSW\\_00004\]](#page-35-0), [\[SRS\\_BSW\\_00318\]](#page-86-0)

the header file as defined below:

• <MODULENAME>\_SW\_MAJOR\_VERSION • <MODULENAME>\_SW\_MINOR\_VERSION • <MODULENAME>\_SW\_PATCH\_VERSION

which the appropriate implementation is based on.

AUTOSAR Release 4.0, Revision 1

#define ADC\_SW\_MAJOR\_VERSION 1

#define ADC\_SW\_MINOR\_VERSION 14

#define ADC\_SW\_PATCH\_VERSION 9

*Dependencies:* [\[SRS\\_BSW\\_00321\]](#page-87-0), [\[SRS\\_BSW\\_00374\]](#page-84-0), [\[SRS\\_BSW\\_00402\]](#page-21-0)

#define ADC\_AR\_RELEASE\_MAJOR\_VERSION 4

#define ADC\_AR\_RELEASE\_MINOR\_VERSION 0

#define ADC\_AR\_RELEASE\_REVISION\_VERSION 1

5

87 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

of the module. The numbering shall be vendor specific Each number shall be represent able as uint8 (8 bit).

*Rationale:* Allow version identification and version checking in between software modules.

• <MODULENAME>\_AR\_RELEASE\_MAJOR\_VERSION • <MODULENAME>\_AR\_RELEASE\_MINOR\_VERSION • <MODULENAME>\_AR\_RELEASE\_REVISION\_VERSION

Naming convention:

–

**sion numbers in the header file**

*Upstream requirements:* [RS\\_BRF\\_01032](#page-89-3)

4

<span id="page-87-0"></span>**[SRS\_BSW\_00321] The version numbers of AUTOSAR Basic Software Modules**

enumerated according to the following rules:

downwards compatible (e.g. bug fixed)

compatible (e.g. validfunctionality added)

Example: ADC module with version 1.14.2:

cross check as well as basic version retrieval facilities.

more (e.g. existing API valid)

Compatibility is always visible!

The version numbers of AUTOSAR Basic Software Modules shall be

• Increasing a more significant digit of a version number resets all less

• The PATCH\_VERSION is incremented if the module is still upwards and

• The MINOR\_VERSION is incremented if the module is still downwards

• The MAJOR\_VERSION is incremented if the module is not compatible any

Provide unambiguous version identification for each module, provide version

• Versions 1.14.2 and 1.14.9 are exchangeable. 1.14.2 may contain bugs

• Version 1.14.2 can be used instead of 1.12.0, but not vice versa

• Version 1.14.2 cannot be used instead of 1.15.4 or 2.0.0

<span id="page-87-1"></span>**[SRS\_BSW\_00341] Module documentation shall contains all needed informa-**

*Rationale:* Opportunity to identify uniquely the specific microprocessor, including known

5

88 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

bugs in the silicon so that its compatibility with the software can be established.

*Description:* All needed informations by user of a module shall be stated in the

documentation of the module.

(2. . . 8 characters)

**shall be enumerated according specific rules**

significant digits

*Upstream requirements:* [RS\\_BRF\\_01032](#page-89-3)

*Dependencies:* [\[SRS\\_BSW\\_00318\]](#page-86-0)

–

*Upstream requirements:* [RS\\_BRF\\_01032](#page-89-3)

< MODULENAME > shall be derived from "List of Basic Software Modules", [\[7\]](#page-92-9)

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

**tions**

c

d

4

*Description:* All Basic Software Modules shall provide an machine readable description of the meta data which is required for the SW integration process.

*Rationale:* Ensure system consistency and correctness, support automatic processing

<span id="page-88-0"></span>**[SRS\_BSW\_00351] Encapsulation of compiler specific methods to map objects**

be implemented of compiler and platform.

*Use Case:* Storage of different objects in memory with fast access times.

[RS\_BRF\_00057]

*Rationale:* AUTOSAR focuses on embedded systems with only restricted memory

89 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR shall define header files which encapsulate compiler and platform specific differences in memory mapping such that BSW modules and SWC can

resources. Therefore a precise mapping of objects (data,code) is needed.

*Use Case:* Different mask revisions of e.g. TriCore

<span id="page-88-1"></span>**[SRS\_BSW\_00334] Machine readable module description**

(e.g. interface checks)

–

*Upstream requirements:* [RS\\_BRF\\_01032](#page-89-3)

–

*Upstream requirements:* [RS\\_BRF\\_01032](#page-89-3)

*Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

c

d

c

d

c

[\[SRS\\_BSW\\_00437\]](#page-24-1)

[\[SRS\\_BSW\\_00472\]](#page-44-2)

[\[SRS\\_BSW\\_00006\]](#page-70-0)

[\[SRS\\_BSW\\_00161\]](#page-44-3)

[\[SRS\\_BSW\\_00461\]](#page-30-1)

[\[SRS\\_BSW\\_00411\]](#page-60-0)

[\[SRS\\_BSW\\_00402\]](#page-21-0)

[\[SRS\\_BSW\\_00486\]](#page-75-1)

[\[SRS\\_BSW\\_00336\]](#page-31-2)

[\[SRS\\_BSW\\_00375\]](#page-22-1)

[\[SRS\\_BSW\\_00161\]](#page-44-3) [\[SRS\\_BSW\\_00162\]](#page-45-1) [\[SRS\\_BSW\\_00453\]](#page-48-0) [\[SRS\\_BSW\\_00456\]](#page-49-0)

[\[SRS\\_BSW\\_00300\]](#page-51-2) [\[SRS\\_BSW\\_00305\]](#page-54-0) [\[SRS\\_BSW\\_00307\]](#page-54-1) [\[SRS\\_BSW\\_00310\]](#page-55-1) [\[SRS\\_BSW\\_00327\]](#page-57-0) [\[SRS\\_BSW\\_00335\]](#page-58-1) [\[SRS\\_BSW\\_00346\]](#page-64-0) [\[SRS\\_BSW\\_00347\]](#page-52-0) [\[SRS\\_BSW\\_00348\]](#page-67-0) [\[SRS\\_BSW\\_00357\]](#page-71-0) [\[SRS\\_BSW\\_00373\]](#page-56-0) [\[SRS\\_BSW\\_00389\]](#page-16-1) [\[SRS\\_BSW\\_00390\]](#page-17-0) [\[SRS\\_BSW\\_00392\]](#page-17-1) [\[SRS\\_BSW\\_00410\]](#page-59-0) [\[SRS\\_BSW\\_00441\]](#page-53-0) [\[SRS\\_BSW\\_00462\]](#page-79-0) [\[SRS\\_BSW\\_00463\]](#page-61-0) [\[SRS\\_BSW\\_00464\]](#page-62-0) [\[SRS\\_BSW\\_00465\]](#page-62-1) [\[SRS\\_BSW\\_00480\]](#page-63-1) [\[SRS\\_BSW\\_00481\]](#page-64-1) [\[SRS\\_BSW\\_00482\]](#page-64-2) [\[SRS\\_BSW\\_00487\]](#page-63-0)

[\[SRS\\_BSW\\_00350\]](#page-58-0) [\[SRS\\_BSW\\_00408\]](#page-59-1)

[\[SRS\\_BSW\\_00003\]](#page-85-0) [\[SRS\\_BSW\\_00318\]](#page-86-0) [\[SRS\\_BSW\\_00321\]](#page-87-0) [\[SRS\\_BSW\\_00334\]](#page-88-1) [\[SRS\\_BSW\\_00341\]](#page-87-1) [\[SRS\\_BSW\\_00351\]](#page-88-0) [\[SRS\\_BSW\\_00374\]](#page-84-0) [\[SRS\\_BSW\\_00379\]](#page-85-1)

[\[SRS\\_BSW\\_00007\]](#page-51-1) [\[SRS\\_BSW\\_00308\]](#page-73-0) [\[SRS\\_BSW\\_00358\]](#page-76-0) [\[SRS\\_BSW\\_00359\]](#page-77-0) [\[SRS\\_BSW\\_00360\]](#page-77-1) [\[SRS\\_BSW\\_00379\]](#page-85-1) [\[SRS\\_BSW\\_00414\]](#page-76-1) [\[SRS\\_BSW\\_00440\]](#page-78-1) [\[SRS\\_BSW\\_00454\]](#page-79-1) [\[SRS\\_BSW\\_00462\]](#page-79-0) [\[SRS\\_BSW\\_00477\]](#page-80-0) [\[SRS\\_BSW\\_00478\]](#page-31-1) [\[SRS\\_BSW\\_00479\]](#page-50-0) [\[SRS\\_BSW\\_00483\]](#page-50-1) [\[SRS\\_BSW\\_00484\]](#page-74-0) [\[SRS\\_BSW\\_00485\]](#page-75-0)

[\[SRS\\_BSW\\_00333\]](#page-84-1) [\[SRS\\_BSW\\_00359\]](#page-77-0) [\[SRS\\_BSW\\_00360\]](#page-77-1) [\[SRS\\_BSW\\_00384\]](#page-16-0) [\[SRS\\_BSW\\_00440\]](#page-78-1) [\[SRS\\_BSW\\_00457\]](#page-49-1)

The following table references the features specified in [\[11\]](#page-92-13) and links to the fulfillments

<span id="page-89-0"></span>**5 Requirements Tracing**

<span id="page-89-5"></span>**[RS\_BRF\_00057]** AUTOSAR shall define a memory

<span id="page-89-12"></span>**[RS\_BRF\_01000]** AUTOSAR architecture shall organize

<span id="page-89-9"></span>**[RS\_BRF\_00129]** AUTOSAR shall support data

<span id="page-89-10"></span>**[RS\_BRF\_01008]** AUTOSAR shall organize the

<span id="page-89-6"></span>**[RS\_BRF\_01016]** AUTOSAR shall provide a modular

<span id="page-89-2"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public symbols

<span id="page-89-11"></span>**[RS\_BRF\_01028]** AUTOSAR shall provide naming

<span id="page-89-3"></span>**[RS\_BRF\_01032]** AUTOSAR modules shall provide

<span id="page-89-7"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-89-1"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-89-8"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-89-4"></span>**[RS\_BRF\_01104]** AUTOSAR shall support sleep and

documentation

meta data information

**Requirement Description Satisfied by**

corruption detection and protection

the BSW in a hardware independent and a hardware dependent layer

hardware dependent layer in a microcontroller independent and a microcontroller dependent layer

design inside software layers

conventions for symbols in its

provide standardized interfaces

callback functions in order to access

5

90 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

upper layer modules

shutdown of ECUs

wake-up of ECUs and buses

mapping mechanism

of these.

[\[SRS\\_BSW\\_00101\]](#page-23-1) [\[SRS\\_BSW\\_00395\]](#page-18-0)

[\[SRS\\_BSW\\_00459\]](#page-80-1) [\[SRS\\_BSW\\_00460\]](#page-81-1)

[\[SRS\\_BSW\\_00407\]](#page-25-1) [\[SRS\\_BSW\\_00432\]](#page-29-0)

[\[SRS\\_BSW\\_00323\]](#page-34-1) [\[SRS\\_BSW\\_00393\]](#page-18-1)

[\[SRS\\_BSW\\_00406\]](#page-24-0)

[\[SRS\\_BSW\\_00314\]](#page-65-0)

[\[SRS\\_BSW\\_00009\]](#page-81-2)

[\[SRS\\_BSW\\_00416\]](#page-23-2)

[\[SRS\\_BSW\\_00172\]](#page-83-1)

[\[SRS\\_BSW\\_00375\]](#page-22-1)

[\[SRS\\_BSW\\_00425\]](#page-27-1)

[\[SRS\\_BSW\\_00170\]](#page-14-0)

[\[SRS\\_BSW\\_00410\]](#page-59-0)

[\[SRS\\_BSW\\_00162\]](#page-45-1)

[\[SRS\\_BSW\\_00162\]](#page-45-1)

[\[SRS\\_BSW\\_00162\]](#page-45-1)

[\[SRS\\_BSW\\_00162\]](#page-45-1)

[\[SRS\\_BSW\\_00162\]](#page-45-1)

[\[SRS\\_BSW\\_00162\]](#page-45-1)

[\[SRS\\_BSW\\_00162\]](#page-45-1)

4

**Requirement Description Satisfied by**

configured BSW data resolved after

parameters which allow to trade interrupt response time against

distribution on multi-core MCUs

architectural constraints which exist to use the RTE and the BSW

<span id="page-90-2"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-90-15"></span>**[RS\_BRF\_01144]** AUTOSAR shall support configuration

runtime

<span id="page-90-4"></span>**[RS\_BRF\_01208]** AUTOSAR OS shall support to start

<span id="page-90-18"></span>**[RS\_BRF\_01320]** AUTOSAR RTE shall schedule SWC

<span id="page-90-5"></span>**[RS\_BRF\_01352]** AUTOSAR RTE shall offer direct

<span id="page-90-1"></span>**[RS\_BRF\_01384]** AUTOSAR RTE shall support

<span id="page-90-3"></span>**[RS\_BRF\_01440]** AUTOSAR services shall support

<span id="page-90-6"></span>**[RS\_BRF\_01464]** AUTOSAR services shall support

<span id="page-90-0"></span>**[RS\_BRF\_01480]** AUTOSAR shall support software

<span id="page-90-14"></span>**[RS\_BRF\_01616]** AUTOSAR communication shall

<span id="page-90-7"></span>**[RS\_BRF\_01856]** AUTOSAR microcontroller

<span id="page-90-8"></span>**[RS\_BRF\_01864]** AUTOSAR microcontroller

<span id="page-90-10"></span>**[RS\_BRF\_01880]** AUTOSAR microcontroller

<span id="page-90-11"></span>**[RS\_BRF\_01888]** AUTOSAR microcontroller

<span id="page-90-12"></span>**[RS\_BRF\_01896]** AUTOSAR microcontroller

<span id="page-90-13"></span>**[RS\_BRF\_01904]** AUTOSAR microcontroller

<span id="page-90-9"></span>**[RS\_BRF\_01872]** AUTOSAR microcontroller abstraction

controlled ports

hardware timers

lists of tasks regularly

read/write data access, and alternatively pre-read data before a runnable is called and post-write data

after the runnable returns

automatic range checks of data

system diagnostic functionality

standardized handling of watchdogs

component local modes, ECU global modes, and system wide modes

support initial values for signals

abstraction shall provide access to internal MCU configuration

abstraction shall provide mapping of I/O signals to digital I/O ports

shall provide mapping of I/O signals to analog/digital converter ports

abstraction shall provide mapping of I/O signals to pulse-width modulation

abstraction shall provide mapping of I/O signals to an output compare unit

abstraction shall provide mapping of I/O signals to input capture units

abstraction shall provide access to

5

91 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

and BSW modules

<span id="page-90-16"></span>**[RS\_BRF\_01160]** AUTOSAR shall support BSW

<span id="page-90-17"></span>**[RS\_BRF\_01192]** AUTOSAR shall document all

system start-up

[\[SRS\\_BSW\\_00162\]](#page-45-1)

[\[SRS\\_BSW\\_00162\]](#page-45-1)

[\[SRS\\_BSW\\_00162\]](#page-45-1)

[\[SRS\\_BSW\\_00162\]](#page-45-1)

[\[SRS\\_BSW\\_00302\]](#page-68-1)

[\[SRS\\_BSW\\_00328\]](#page-69-0)

[\[SRS\\_BSW\\_00164\]](#page-46-1)

[\[SRS\\_BSW\\_00328\]](#page-69-0)

[\[SRS\\_BSW\\_00470\]](#page-43-0)

[\[SRS\\_BSW\\_00328\]](#page-69-0)

[\[SRS\\_BSW\\_00168\]](#page-25-2)

[\[SRS\\_BSW\\_00469\]](#page-42-1)

[\[SRS\\_BSW\\_00396\]](#page-19-1)

[\[SRS\\_BSW\\_00470\]](#page-43-0)

**Table 5.1: Requirements Tracing**

92 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

[\[SRS\\_BSW\\_00488\]](#page-39-0) [\[SRS\\_BSW\\_00489\]](#page-40-1) [\[SRS\\_BSW\\_00490\]](#page-40-0) [\[SRS\\_BSW\\_00491\]](#page-41-0) [\[SRS\\_BSW\\_00492\]](#page-41-1) [\[SRS\\_BSW\\_00493\]](#page-42-0)

[\[SRS\\_BSW\\_00459\]](#page-80-1) [\[SRS\\_BSW\\_00460\]](#page-81-1)

[\[SRS\\_BSW\\_00346\]](#page-64-0) [\[SRS\\_BSW\\_00353\]](#page-68-0)

[\[SRS\\_BSW\\_00337\]](#page-32-2) [\[SRS\\_BSW\\_00339\]](#page-33-0) [\[SRS\\_BSW\\_00369\]](#page-32-0) [\[SRS\\_BSW\\_00385\]](#page-36-0) [\[SRS\\_BSW\\_00386\]](#page-36-1) [\[SRS\\_BSW\\_00417\]](#page-34-2) [\[SRS\\_BSW\\_00452\]](#page-37-0) [\[SRS\\_BSW\\_00458\]](#page-37-1) [\[SRS\\_BSW\\_00466\]](#page-38-0) [\[SRS\\_BSW\\_00469\]](#page-42-1)

[\[SRS\\_BSW\\_00386\]](#page-36-1) [\[SRS\\_BSW\\_00452\]](#page-37-0) [\[SRS\\_BSW\\_00458\]](#page-37-1) [\[SRS\\_BSW\\_00466\]](#page-38-0)

[\[SRS\\_BSW\\_00339\]](#page-33-0) [\[SRS\\_BSW\\_00385\]](#page-36-0) [\[SRS\\_BSW\\_00386\]](#page-36-1) [\[SRS\\_BSW\\_00417\]](#page-34-2) [\[SRS\\_BSW\\_00452\]](#page-37-0) [\[SRS\\_BSW\\_00458\]](#page-37-1) [\[SRS\\_BSW\\_00466\]](#page-38-0) [\[SRS\\_BSW\\_00469\]](#page-42-1)

4

**Requirement Description Satisfied by**

shall provide access to SPI

abstraction shall provide access to communication bus controllers

abstraction shall provide access to non-volatile memory hardware

shall provide access to MCU internal and external hardware watchdogs

integration of cryptographic primitives into the cryptographic service

Detection System (IDS) security

functionality which is in wide use in the automotive domain as libraries

computation of cyclic redundancy check sums as a library

arithmetic functions as a library

standardized diagnostic services for

central classification and handling of abnormal operative conditions

distinguish between defined abnormal operative conditions and unexpected exceptions from intended

central storage to document occurrences of fault conditions

external access to internal configuration and calibration data

ensure data consistency

to protect the system from unauthorized use

<span id="page-91-8"></span>**[RS\_BRF\_01912]** AUTOSAR microcontroller abstraction

<span id="page-91-11"></span>**[RS\_BRF\_01936]** AUTOSAR microcontroller abstraction

<span id="page-91-14"></span>**[RS\_BRF\_02024]** AUTOSAR shall provide mechanisms

manager

controls

<span id="page-91-12"></span>**[RS\_BRF\_02056]** AUTOSAR OS shall support timing protection

<span id="page-91-15"></span>**[RS\_BRF\_02072]** AUTOSAR shall provide generic

<span id="page-91-13"></span>**[RS\_BRF\_02080]** AUTOSAR libraries shall use C interfaces

<span id="page-91-6"></span>**[RS\_BRF\_02096]** AUTOSAR shall provide checksum

<span id="page-91-16"></span>**[RS\_BRF\_02112]** AUTOSAR shall support floating point

<span id="page-91-2"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a

<span id="page-91-4"></span>**[RS\_BRF\_02176]** AUTOSAR error handling shall

behavior

<span id="page-91-3"></span>**[RS\_BRF\_02184]** AUTOSAR diagnostics shall provide

<span id="page-91-0"></span>**[RS\_BRF\_02200]** AUTOSAR diagnostic shall provide

<span id="page-91-7"></span>**[RS\_BRF\_02224]** AUTOSAR shall support run-time

hardware tests

external testers

<span id="page-91-1"></span>**[RS\_BRF\_02144]** AUTOSAR diagnostic shall provide

<span id="page-91-5"></span>**[RS\_BRF\_02038]** AUTOSAR shall support Intrusion

<span id="page-91-18"></span>**[RS\_BRF\_02040]** AUTOSAR BSW and RTE shall

<span id="page-91-17"></span>**[RS\_BRF\_02032]** AUTOSAR security shall allow

<span id="page-91-9"></span>**[RS\_BRF\_01920]** AUTOSAR microcontroller

<span id="page-91-10"></span>**[RS\_BRF\_01928]** AUTOSAR microcontroller

<span id="page-92-0"></span>**6 References**

<span id="page-92-4"></span>[2] Glossary

10-1

<span id="page-92-3"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-92-6"></span>[4] Layered Software Architecture

<span id="page-92-8"></span>[6] Motor Vehicle Pollution Control Devices

AUTOSAR\_CP\_SWS\_BSWGeneral

<https://www.autosar.org/vendor-id>

<span id="page-92-13"></span>[11] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-92-1"></span>**6.1 Related standards and norms**

<span id="page-92-10"></span>[8] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-92-9"></span>[7] General Specification of Basic Software Modules

MISRA\_C\_2012.pdf

<https://www.iso.org>

<span id="page-92-11"></span>[9] ISO/IEC 9899:1999 <https://www.iso.org>

<span id="page-92-2"></span>**6.1.1 ISO 17356**

[\[3,](#page-92-5) OSEK OS]

<span id="page-92-12"></span>[10] AUTOSAR Vendor ID List

AUTOSAR\_FO\_TPS\_StandardizationTemplate

tions – Part 3: OSEK/VDX Operating System (OS)

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-92-5"></span>[3] ISO 17356-3: Road vehicles – Open interface for embedded automotive applica-

<span id="page-92-7"></span>[5] Guidelines for the use of the C language in critical systems, ISBN 978-1-906400-

93 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-93-0"></span>**A Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

<span id="page-93-3"></span>**A.1.2 Changed Requirements in R24-11**

[\[SRS\\_BSW\\_00385\]](#page-36-0) List possible error notifications [\[SRS\\_BSW\\_00406\]](#page-24-0) API handling in uninitialized state [\[SRS\\_BSW\\_00488\]](#page-39-0) Classification of security events

<span id="page-93-4"></span>**A.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

<span id="page-93-6"></span>**A.2.1 Added Requirements in R23-11**

[SRS\_BSW\_00473] Classification of transient faults

**Number Heading**

[\[SRS\\_BSW\\_00300\]](#page-51-2) Unique Name of Basic Software Modules [\[SRS\\_BSW\\_00334\]](#page-88-1) Machine readable module description

[\[SRS\\_BSW\\_00359\]](#page-77-0) Callback Function Return Types for AUTOSAR BSW

**Number Heading**

<span id="page-93-2"></span>**A.1.1 Added Requirements in R24-11**

none

none

<span id="page-93-1"></span>**A.1 Traceable item history of this document according to AU-**

[\[SRS\\_BSW\\_00347\]](#page-52-0) A Naming seperation of different instances of BSW drivers shall be in place

**Table A.1: Changed Requirements in R24-11**

**Table A.2: Deleted Requirements in R24-11**

<span id="page-93-5"></span>**A.2 Traceable item history of this document according to AU-**

94 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-94-0"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-94-1"></span>**A.2.3 Deleted Requirements in R23-11**

**TOSAR Release R22-11**

<span id="page-94-3"></span>**A.3.1 Added Requirements in R22-11**

**Number Heading**

[\[SRS\\_BSW\\_00004\]](#page-35-0)

[\[SRS\\_BSW\\_00005\]](#page-45-0)

[\[SRS\\_BSW\\_00006\]](#page-70-0)

[\[SRS\\_BSW\\_00007\]](#page-51-1)

[\[SRS\\_BSW\\_00009\]](#page-81-2)

[\[SRS\\_BSW\\_00010\]](#page-83-0)

[\[SRS\\_BSW\\_00101\]](#page-23-1)

[\[SRS\\_BSW\\_00159\]](#page-13-0)

[\[SRS\\_BSW\\_00160\]](#page-48-1)

[\[SRS\\_BSW\\_00161\]](#page-44-3)

[SRS\_BSW\_00495] If tracing is enabled, all AUTOSAR Basic Software Modules should allow

**Table A.3: Deleted Requirements in R23-11**

<span id="page-94-2"></span>**A.3 Traceable item history of this document according to AU-**

[\[SRS\\_BSW\\_00003\]](#page-85-0) All software modules shall provide version and identification information

all imported include files

horizontal interfaces

2012 Standard.

standard.

configuration

human beings

All Basic SW Modules shall perform a pre-processor check of the versions of

Modules of the µC Abstraction Layer (MCAL) may not have hard coded

The source code of software modules above the µC Abstraction Layer

All Basic SW Modules shall be documented according to a common

All Basic SW Modules written in C language shall conform to the MISRA C

The memory consumption of all Basic SW Modules shall be documented for

The Basic Software Module shall be able to initialize variables and hardware

All modules of the AUTOSAR Basic Software shall support a tool based

Configuration files of AUTOSAR Basic SW module shall be readable for

The AUTOSAR Basic Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

(MCAL) shall not be processor and compiler dependent.

a defined configuration for all supported platforms.

[\[SRS\\_BSW\\_00162\]](#page-45-1) The AUTOSAR Basic Software shall provide a hardware abstraction layer 5

95 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

in a separate initialization function

tracing its entry and exit points.

**Number Heading**

none

4

Operating System, complex drivers or modules

ECU shall be configurable at pre-compile-time

be compatible with the strategy used in the system

constraints to enable plausibility checks

the Basis-SW

unambiguous name

by other modules

instead of native C data types

header files, but in the C file

enumerated according specific rules

interrupt context shall be kept short

used and runtime is critical

[\[SRS\\_BSW\\_00328\]](#page-69-0) All AUTOSAR Basic Software Modules shall avoid the duplication of code

5

96 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

information

[\[SRS\\_BSW\\_00305\]](#page-54-0) Data types naming convention

[\[SRS\\_BSW\\_00310\]](#page-55-1) API naming convention

[\[SRS\\_BSW\\_00312\]](#page-69-1) Shared code shall be reentrant

the service routine

the header file

for validity

[\[SRS\\_BSW\\_00327\]](#page-57-0) Error values naming convention

independent [\[SRS\\_BSW\\_00307\]](#page-54-1) Global variables naming convention

The Implementation of interrupt service routines shall be done by the

All AUTOSAR Basic Software Modules shall provide configuration rules and

SW components shall be tested by a function defined in a common API in

Optional functionality of a Basic-SW component that is not required in the

The scheduling strategy that is built inside the Basic Software Modules shall

All AUTOSAR Basic Software Modules shall only export information needed

All AUTOSAR Basic Software Modules shall use only AUTOSAR data types

The AUTOSAR SW Components shall provide information about their

dependency from faults, signal qualities, driver demands

All AUTOSAR Basic Software Modules shall be identified by an

All AUTOSAR Basic Software Modules shall only import the necessary

AUTOSAR Basic Software Modules shall be compiler and platform

AUTOSAR Basic Software Modules shall not define global data in their

All AUTOSAR Basic Software Modules shall indicate all global data with

All internal driver modules shall separate the interrupt frame definition from

Each AUTOSAR Basic Software Module file shall provide version numbers in

All AUTOSAR Basic Software Modules shall check passed API parameters

The runtime of interrupt service routines and functions that are running in

It shall be allowed to use macros instead of functions where source code is

The version numbers of AUTOSAR Basic Software Modules shall be

read-only purposes by explicitly assigning the const keyword

**Number Heading**

[\[SRS\\_BSW\\_00164\]](#page-46-1)

[\[SRS\\_BSW\\_00167\]](#page-13-1)

[\[SRS\\_BSW\\_00168\]](#page-25-2)

[\[SRS\\_BSW\\_00170\]](#page-14-0)

[\[SRS\\_BSW\\_00171\]](#page-14-1)

[\[SRS\\_BSW\\_00172\]](#page-83-1)

[\[SRS\\_BSW\\_00300\]](#page-51-2)

[\[SRS\\_BSW\\_00301\]](#page-68-2)

[\[SRS\\_BSW\\_00302\]](#page-68-1)

[\[SRS\\_BSW\\_00304\]](#page-72-0)

[\[SRS\\_BSW\\_00306\]](#page-73-1)

[\[SRS\\_BSW\\_00308\]](#page-73-0)

[\[SRS\\_BSW\\_00309\]](#page-74-1)

[\[SRS\\_BSW\\_00314\]](#page-65-0)

[\[SRS\\_BSW\\_00318\]](#page-86-0)

[\[SRS\\_BSW\\_00321\]](#page-87-0)

[\[SRS\\_BSW\\_00323\]](#page-34-1)

[\[SRS\\_BSW\\_00325\]](#page-47-1)

[\[SRS\\_BSW\\_00330\]](#page-78-2)

4

All Basic Software Modules shall strictly separate error and status

For each callback function it shall be specified if it is called from interrupt

All Basic Software Modules shall provide an XML file that contains the meta

It shall be possible to create an AUTOSAR ECU out of modules provided as

The unit of time for specification and configuration of Basic SW modules

All AUTOSAR Basic Software Modules shall provide at least a basic set of

All AUTOSAR standard types and constants shall be placed and organized

All AUTOSAR Basic Software Modules shall allow the enabling/disabling of

All integer type definitions of target and compiler specific scope shall be

The return type of init() functions implemented by AUTOSAR Basic Software

All AUTOSAR Basic Software Modules callback functions shall avoid return

AUTOSAR Basic Software Modules callback functions are allowed to have

All AUTOSAR Basic Software Modules shall not return specific development

The main processing function of each AUTOSAR Basic Software Module

All Basic Software Modules shall provide a readable module vendor

source code and modules provided as object code, even mixed

**Number Heading**

information

data [\[SRS\\_BSW\\_00335\]](#page-58-1) Status values naming convention

context or not

[\[SRS\\_BSW\\_00336\]](#page-31-2) Basic SW module shall be able to shutdown

[\[SRS\\_BSW\\_00339\]](#page-33-0) Reporting of production relevant error status

[\[SRS\\_BSW\\_00344\]](#page-11-4) BSW Modules shall support link-time configuration [\[SRS\\_BSW\\_00345\]](#page-12-0) BSW Modules shall support pre-compile configuration

in a standard type header file

Modules shall be void

error codes via the API

[\[SRS\\_BSW\\_00375\]](#page-22-1) Basic Software Modules shall report wake-up reasons

[\[SRS\\_BSW\\_00377\]](#page-72-1) A Basic Software Module can return a module specific types

parameters

identification

[\[SRS\\_BSW\\_00378\]](#page-73-2) AUTOSAR shall provide a boolean type

[\[SRS\\_BSW\\_00351\]](#page-88-0) Encapsulation of compiler specific methods to map objects

types other than void if possible

[\[SRS\\_BSW\\_00341\]](#page-87-1) Module documentation shall contains all needed informations

shall be preferably in physical time unit

[\[SRS\\_BSW\\_00347\]](#page-52-0) A Naming seperation of different instances of BSW drivers shall be in place

detection and reporting of development errors.

placed and organized in a single type header [\[SRS\\_BSW\\_00357\]](#page-71-0) For success/failure of an API call a standard return type shall be defined

shall be named according the defined convention

5

97 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

[\[SRS\\_BSW\\_00337\]](#page-32-2) Classification of development errors

module files

[\[SRS\\_BSW\\_00331\]](#page-78-0)

[\[SRS\\_BSW\\_00333\]](#page-84-1)

[\[SRS\\_BSW\\_00334\]](#page-88-1)

[\[SRS\\_BSW\\_00342\]](#page-47-0)

[\[SRS\\_BSW\\_00343\]](#page-47-2)

[\[SRS\\_BSW\\_00346\]](#page-64-0)

[\[SRS\\_BSW\\_00348\]](#page-67-0)

[\[SRS\\_BSW\\_00350\]](#page-58-0)

[\[SRS\\_BSW\\_00353\]](#page-68-0)

[\[SRS\\_BSW\\_00358\]](#page-76-0)

[\[SRS\\_BSW\\_00359\]](#page-77-0)

[\[SRS\\_BSW\\_00360\]](#page-77-1)

[\[SRS\\_BSW\\_00369\]](#page-32-0)

[\[SRS\\_BSW\\_00373\]](#page-56-0)

[\[SRS\\_BSW\\_00374\]](#page-84-0)

All software modules shall provide a module identifier in the header file and

Configuration parameters being stored in memory shall be placed into

The Basic Software Module specifications shall specify which other configuration files from other modules they use at least in the description

The Basic Software Module specifications shall specify at least in the

Containers shall be used to group configuration parameters that are defined

The Basic Software Module specifications shall specify the scope of the

The Basic Software Module specifications shall list all configuration

The Basic Software Module specifications shall specify the supported configuration classes for changing values and multiplicities for each

The link-time configuration is achieved on object code basis in the stage

Parameter-sets shall be located in a separate segment and shall be loaded

Parameter shall be selected from multiple sets of parameters after code has

Documentation of multiple instances of configuration parameters shall be

The Basic Software Module specifications shall specify for each parameter/ container whether it supports different values or multiplicity in different

A static status variable denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

Each BSW module shall provide a function to read out the version

information of a dedicated module implementation 5

98 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

The configuration parameters in pre-compile time are fixed before

4

in the module XML description file.

description which other modules they require

[\[SRS\\_BSW\\_00386\]](#page-36-1) The BSW shall specify the configuration and conditions for detecting an error

separate c-files

for the same object

[\[SRS\\_BSW\\_00390\]](#page-17-0) Parameter content shall be unique within the module

configuration parameters

parameter dependencies

after compiling and before linking

parameter/container

compilation starts

after the code

available

been loaded and started

[\[SRS\\_BSW\\_00402\]](#page-21-0) Each module shall provide version information

configuration sets

[\[SRS\\_BSW\\_00404\]](#page-12-1) BSW Modules shall support post-build configuration [\[SRS\\_BSW\\_00405\]](#page-12-2) BSW Modules shall support multiple configuration sets

[\[SRS\\_BSW\\_00385\]](#page-36-0) List possible error notifications

[\[SRS\\_BSW\\_00389\]](#page-16-1) Containers shall have names

[\[SRS\\_BSW\\_00392\]](#page-17-1) Parameters shall have a type [\[SRS\\_BSW\\_00393\]](#page-18-1) Parameters shall have a range

**Number Heading**

[\[SRS\\_BSW\\_00379\]](#page-85-1)

[\[SRS\\_BSW\\_00380\]](#page-15-2)

[\[SRS\\_BSW\\_00383\]](#page-15-0)

[\[SRS\\_BSW\\_00384\]](#page-16-0)

[\[SRS\\_BSW\\_00388\]](#page-16-2)

[\[SRS\\_BSW\\_00394\]](#page-18-2)

[\[SRS\\_BSW\\_00395\]](#page-18-0)

[\[SRS\\_BSW\\_00396\]](#page-19-1)

[\[SRS\\_BSW\\_00397\]](#page-20-0)

[\[SRS\\_BSW\\_00398\]](#page-20-1)

[\[SRS\\_BSW\\_00399\]](#page-20-2)

[\[SRS\\_BSW\\_00400\]](#page-21-2)

[\[SRS\\_BSW\\_00401\]](#page-82-0)

[\[SRS\\_BSW\\_00403\]](#page-19-0)

[\[SRS\\_BSW\\_00406\]](#page-24-0)

[\[SRS\\_BSW\\_00407\]](#page-25-1)

4

named according to a specific naming rule

enabling/disabling the existence of the API

[\[SRS\\_BSW\\_00413\]](#page-52-1) An index-based accessing of the instances of BSW modules shall be done

[\[SRS\\_BSW\\_00410\]](#page-59-0) Compiler switches shall have defined values

into a dedicated header file

the Dem is fully operational.

means of the SW-C Template

between BSW modules

and write/transmit data path

[\[SRS\\_BSW\\_00438\]](#page-21-1) Configuration data shall be defined in a structure

[\[SRS\\_BSW\\_00441\]](#page-53-0) Naming convention for type, macro and function

[\[SRS\\_BSW\\_00439\]](#page-70-1) Enable BSW modules to handle interrupts

provided by the BSW Scheduler

description template

[\[SRS\\_BSW\\_00416\]](#page-23-2) The sequence of modules to be initialized shall be configurable

should be placed into a separate c-file [\[SRS\\_BSW\\_00422\]](#page-33-1) Pre-de-bouncing of error status information is done within the Dem

defined trigger conditions of schedulable objects

executed in a specific order or sequence

which are not to be initialized during startup

5

99 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

parameter

state

[\[SRS\\_BSW\\_00429\]](#page-28-2) Access to OS is restricted

All AUTOSAR Basic Software Modules configuration parameters shall be

All production code error ID symbols are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

All AUTOSAR Basic Software Modules shall apply a naming rule for

Init functions shall have a pointer to a configuration structure as single

Interfaces which are provided exclusively for one module shall be separated

Software which is not part of the SW-C shall report error events only after

If a pre-compile time configuration parameter is implemented as const it

BSW modules with AUTOSAR interfaces shall be describable with the

BSW module main processing functions shall not be allowed to enter a wait

The BSW module description template shall provide means to model the

BSW Modules shall ensure data consistency of data which is shared

ISR functions shall be defined and documented in the BSW module

A BSW module shall state if its main processing function(s) has to be

Modules should have separate main processing functions for read/receive

Main processing functions are only allowed to be called from task bodies

Memory mapping shall provide the possibility to define RAM segments

The callback function invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

**Number Heading**

[\[SRS\\_BSW\\_00408\]](#page-59-1)

[\[SRS\\_BSW\\_00409\]](#page-35-1)

[\[SRS\\_BSW\\_00411\]](#page-60-0)

[\[SRS\\_BSW\\_00414\]](#page-76-1)

[\[SRS\\_BSW\\_00415\]](#page-46-2)

[\[SRS\\_BSW\\_00417\]](#page-34-2)

[\[SRS\\_BSW\\_00419\]](#page-15-1)

[\[SRS\\_BSW\\_00423\]](#page-26-0)

[\[SRS\\_BSW\\_00424\]](#page-26-1)

[\[SRS\\_BSW\\_00425\]](#page-27-1)

[\[SRS\\_BSW\\_00426\]](#page-27-0)

[\[SRS\\_BSW\\_00427\]](#page-28-0)

[\[SRS\\_BSW\\_00428\]](#page-28-1)

[\[SRS\\_BSW\\_00432\]](#page-29-0)

[\[SRS\\_BSW\\_00433\]](#page-29-1)

[\[SRS\\_BSW\\_00437\]](#page-24-1)

[\[SRS\\_BSW\\_00440\]](#page-78-1)

Standardizing Include file structure of BSW Modules Implementing Autosar

BSW Service APIs used by Autosar Application Software shall return a Std\_

Hardware registers shall be protected if concurrent access to these registers

Callback functions of Application software components shall be invoked by

It shall be possible to concurrently execute a service offered by a BSW

All Standardized Autosar Interfaces shall have unique requirement Id /

Modules called by generic modules shall satisfy all interfaces requested by

File names shall be considered case sensitive regardless of the filesystem in

It shall not be allowed to name any two files so that they only differ by the

Fault detection and healing of production errors and extended production

Do not cause dead-locks on detection of production errors - the ability to

The functional interfaces of AUTOSAR BSW modules shall be specified in

An alternative interface without a parameter of category DATA\_

4

[\[SRS\\_BSW\\_00448\]](#page-70-2) Module SWS shall not contain requirements from other modules

[\[SRS\\_BSW\\_00450\]](#page-30-0) A Main function of a un-initialized module shall return immediately

[\[SRS\\_BSW\\_00456\]](#page-49-0) A Header file shall be defined in order to harmonize BSW Modules

REFERENCE shall be available.

module in different partitions

the generic module

which they are used

cases of their letters [\[SRS\\_BSW\\_00466\]](#page-38-0) Classification of extended production errors

[\[SRS\\_BSW\\_00470\]](#page-43-0) Execution frequency of production error detection

[\[SRS\\_BSW\\_00479\]](#page-50-0) Interfaces for handling request from external devices

[\[SRS\\_BSW\\_00480\]](#page-63-1) Null pointer errors shall follow a naming rule

[\[SRS\\_BSW\\_00467\]](#page-24-2) The init / deinit services shall only be called by BswM or EcuM

heal from previously detected production errors

5

100 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

[\[SRS\\_BSW\\_00472\]](#page-44-2) Avoid detection of two production errors with the same root cause.

[\[SRS\\_BSW\\_00463\]](#page-61-0) Naming convention of callout prototypes

number

errors

[SRS\_BSW\_00473] Classification of transient faults

C99 [\[SRS\\_BSW\\_00478\]](#page-31-1) Timing limits of main functions

**Number Heading**

Service

occur [\[SRS\\_BSW\\_00452\]](#page-37-0) Classification of runtime errors [\[SRS\\_BSW\\_00453\]](#page-48-0) BSW Modules shall be harmonized

ReturnType

the Basis SW [\[SRS\\_BSW\\_00458\]](#page-37-1) Classification of production errors

[\[SRS\\_BSW\\_00460\]](#page-81-1) Reentrancy Levels

[\[SRS\\_BSW\\_00447\]](#page-66-0)

[\[SRS\\_BSW\\_00449\]](#page-71-1)

[\[SRS\\_BSW\\_00451\]](#page-30-2)

[\[SRS\\_BSW\\_00454\]](#page-79-1)

[\[SRS\\_BSW\\_00457\]](#page-49-1)

[\[SRS\\_BSW\\_00459\]](#page-80-1)

[\[SRS\\_BSW\\_00461\]](#page-30-1)

[\[SRS\\_BSW\\_00462\]](#page-79-0)

[\[SRS\\_BSW\\_00464\]](#page-62-0)

[\[SRS\\_BSW\\_00465\]](#page-62-1)

[\[SRS\\_BSW\\_00469\]](#page-42-1)

[\[SRS\\_BSW\\_00471\]](#page-43-1)

[\[SRS\\_BSW\\_00477\]](#page-80-0)

4

[\[SRS\\_BSW\\_00481\]](#page-64-1) Invalid configuration set selection errors shall follow a naming rule

[\[SRS\\_BSW\\_00484\]](#page-74-0) Input parameters of scalar and enum types shall be passed as a value.

[SRS\_BSW\_00495] If tracing is enabled, all AUTOSAR Basic Software Modules should allow

**Table A.4: Added Requirements in R22-11**

101 of 101 Document ID 43: AUTOSAR\_CP\_RS\_BSWGeneral

Input parameters of structure type shall be passed as a reference to a

Input parameters of array type shall be passed as a reference to the

[\[SRS\\_BSW\\_00482\]](#page-64-2) Get version information function shall follow a naming rule [\[SRS\\_BSW\\_00483\]](#page-50-1) BSW Modules shall handle buffer alignments internally

constant structure

[\[SRS\\_BSW\\_00488\]](#page-39-0) Classification of security events [\[SRS\\_BSW\\_00489\]](#page-40-1) Reporting of security events [\[SRS\\_BSW\\_00490\]](#page-40-0) List possible security events

<span id="page-100-0"></span>**A.3.2 Changed Requirements in R22-11**

<span id="page-100-1"></span>**A.3.3 Deleted Requirements in R22-11**

constant array base type

[\[SRS\\_BSW\\_00491\]](#page-41-0) Specification of trigger conditions and context data

[\[SRS\\_BSW\\_00494\]](#page-55-0) ServiceInterface argument with a pointer datatype

tracing its entry and exit points.

[\[SRS\\_BSW\\_00492\]](#page-41-1) Reporting of security events during startup [\[SRS\\_BSW\\_00493\]](#page-42-0) Definition of security event ID symbols

[\[SRS\\_BSW\\_00487\]](#page-63-0) Errors for module initialization shall follow a naming rule

**Number Heading**

[\[SRS\\_BSW\\_00485\]](#page-75-0)

[\[SRS\\_BSW\\_00486\]](#page-75-1)

none

none