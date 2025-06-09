Documentation, Measurement

and Calibration: Modeling and

Naming Aspects including

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

5

1 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

published

• Changed Document Status from Final to

Automatic Generation

**Document Change History**

Unique Names for

**Document Title**

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2016-11-30 4.3.1

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 537

including Automatic Generation

> • P/L-List now also available as .arxml as part of MOD\_AISpecification [\[1\]](#page-10-0)

• Documentation issues included

• Refined name space concept in

of symbolic names)

• Additional data prototypes considered besides data in port and parameter

• Example for flat map with arrays added

accordance to meta model (e.g. usage

• Editorial changes

• Minor changes

• Minor changes

interfaces

Administration • Initial Release

2 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2015-07-31 4.3.0

2014-10-31 4.2.2

2013-10-31 4.2.1

2013-03-15 4.1.3 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

including Automatic Generation

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

including Automatic Generation

[1 Scope](#page-5-0) 6

[2 How to read this document](#page-6-0) 7

[3 Related Documentation](#page-10-1) 11

[4 Requirements](#page-11-0) 12

[5 Traceability](#page-13-0) 14

[6 Methodological Background](#page-15-0) 16

[7 Overall Modeling and Generation Rules](#page-31-0) 32

[8 Data Prototypes](#page-33-0) 34

[9 Data Prototypes in DataInterfaces](#page-35-0) 36

[10 Data Prototypes in ClientServerInterfaces](#page-41-0) 42

[11 Name Space](#page-43-0) 44

[12 SwSystemconsts](#page-46-0) 47

[13 PortPrototypeBlueprints](#page-47-0) 48

[14 ComponentHierarchy](#page-50-0) 51

[15 SwComponentPrototypes](#page-53-0) 54

[16 Unique SW-Signal Display Names](#page-54-0) 55

4 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

[10.1 Data Prototypes within InternalBehavior](#page-41-1) . . . . . . . . . . . . . . . . . . 42

[9.1 Increase Readability of Display Names](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [9.2 VariableDataPrototypes in SenderReceiverInterfaces](#page-39-0) . . . . . . . . . . . 40 [9.3 ParameterDataPrototypes in ParameterInterface](#page-39-1) . . . . . . . . . . . . . 40

[7.1 Name Part Length](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[6.1 SwCalibrationAccess](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [6.2 FlatMap for Measurement and Calibration Data](#page-16-0) . . . . . . . . . . . . . . 17 [6.3 AliasNameSet for Display Names](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . 22 [6.4 Unique Symbolic Names for SW Component Types et. al.](#page-22-0) . . . . . . . . 23 [6.5 FlatMap for Unique Names of SW Component Prototypes](#page-23-0) . . . . . . . . 24 [6.6 Virtual Name Spaces](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [6.7 References in Documentation](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [6.8 Instance cp- and pb-paths](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[2.1 Conventions used](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Numbering of Rules](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.3 Acronyms and abbreviations](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

including Automatic Generation

[A Appendix: Keywords Phys/Log \(P/L-List\) for Powertrain Domain](#page-58-0) 59

5 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

including Automatic Generation

This document is specific for the powertrain domain. For the powertrain domain effi-

This document gives some methodological background on calibration relevant issues

Examples are provided. Although they might resemble standardized application inter-

The main focus of this document, however, is to give a proposal how to automatically

some assumptions and specific modeling rules are fulfilled then automatic generation leads to adequate display names. Of course, manual definition of display names is still

This document does not describe a complete mapping to MCD-2 MC (A2L, [\[2\]](#page-10-2)). Its current focus is on variable and parameter prototypes of sender receiver and parameter interfaces as well as system constants. Local measurables and calibration parameters

This document does not contain rules for modeling and naming of AUTOSAR elements

The XML code which is shown in the document is compliant to the AUTOSAR xsd of

The algorithms described in this document where applied to the display names part of

<span id="page-5-1"></span><sup>1</sup>E.g. the paths are not correct: normally it is /AUTOSAR/AISpecification/Units ([\[1\]](#page-10-0)) etc. but in this

<span id="page-5-2"></span><sup>2</sup>Please note when using A2L [\[2\]](#page-10-2): the display name as used in this document is not identical to the

6 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

document for better readability the paths were shortened to /AUTOSAR/Units a.s.o..

DISPLAY\_IDENTIFIER for A2L but identical to the attribute Name itself.

possible and in cases the generated name is not suitable even necessary.

.

for measurement, calibration and diagnostic tools (MCD). If

cient handling of calibration and measurement is of great importance.

of AUTOSAR independent of any application domain.

as well as other interface types are not (yet) considered.

in general. This is already covered by [\[3\]](#page-10-3).

faces they are simply to be seen as examples[1](#page-5-1)

<span id="page-5-0"></span>**1 Scope**

generate display names[2](#page-5-2)

Release 4.0.

[\[4\]](#page-10-4).

including Automatic Generation

<span id="page-6-0"></span>**2 How to read this document**

document are to be interpreted as follows.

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

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

7 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

<span id="page-6-1"></span>**2.1 Conventions used**

force of these words.

the specification.

different course.

this label.

provides.)

including Automatic Generation

All rules or recommendations are identified by an ID. See [\[5\]](#page-10-5) for name pattern of such identifiers and [\[6\]](#page-10-6) for the predefined names including the ones used in this document.

The ID starts with "TR\_MCM" for the Modeling Rules for Measurement and Calibration

The ID starts with "TR\_MCG" for the Generation Rules for Measurement and Calibra-

The ID starts with "TR\_MCA" for the Assumptions made for being able to use specific generation rules ([TR\_MCA\_xxxx]). They are introduced for easier stating which assumptions are true for your project (line) and then to decide which rules (TR\_MCR) are

The ID starts with "TR\_MCR" for the Requirements for Measurement and Calibration

Terms taken from the Meta model like e.g. AutosarDataPrototype are written in italic.

[RS\_MCR\_9{0}0..n<number>] [MCR<number>] For avoiding same numbers for requirements and

[TR\_MCM\_7{0}0..n<number>] [MCM<number>] For avoiding same numbers for modeling rules

[TR\_MCA\_8{0}0..n<number>] [MCA<number>] For avoiding same numbers for assumptions and

[\[TR\\_MCA\\_80789\]](#page-56-0) [MCA030b] Renumbered according [TPS\_STDT\_00042] in [\[5\]](#page-10-5) [\[TR\\_MCG\\_00788\]](#page-47-1) [MCG005b] Renumbered according [TPS\_STDT\_00042] in [\[5\]](#page-10-5) [\[RS\\_MCR\\_90781\]](#page-11-1) [MCR010a] Renumbered according [TPS\_STDT\_00042] in [\[5\]](#page-10-5) [\[RS\\_MCR\\_90782\]](#page-11-2) [MCR010b] Renumbered according [TPS\_STDT\_00042] in [\[5\]](#page-10-5) [\[RS\\_MCR\\_90783\]](#page-11-3) [MCR013a] Renumbered according [TPS\_STDT\_00042] in [\[5\]](#page-10-5) [\[RS\\_MCR\\_90784\]](#page-12-0) [MCR013b] Renumbered according [TPS\_STDT\_00042] in [\[5\]](#page-10-5) [\[TR\\_MCG\\_00787\]](#page-54-1) [MCG710] Because same number as in [\[TR\\_MCA\\_80710\]](#page-44-0)

– TR\_MCG\_00712 Implicitly contained in other rules – TR\_MCG\_00715 Implicitly contained in other rules

tional placeholders were "invented" to be able to express the intended rules.

The additionally used placeholders are listed in the following:

– TR\_MCG\_00400 Implicitly contained in rule [\[TR\\_MCG\\_00021\]](#page-33-1)

For formulating the rules the used syntax follows the one in [\[5\]](#page-10-5). However, some addi-

8 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

rules etc. [\[5\]](#page-10-5)

rules etc. [\[5\]](#page-10-5)

from generation rules etc. [\[5\]](#page-10-5)

The following table gives an overview of renumbered or deleted rules:

**New Old Comment**

<span id="page-7-0"></span>**2.2 Numbering of Rules**

applicable.

followed by five digits ([TR\_MCM\_xxxxx]).

followed by five digits ([RS\_MCR\_xxxxx]).

changed [\[TR\\_MCM\\_70030\]](#page-43-1) changed [\[TR\\_MCG\\_00035\]](#page-43-2) changed [\[TR\\_MCM\\_70022\]](#page-32-1) changed [\[TR\\_MCG\\_00770\]](#page-45-0)

• componentDescriptor

tion followed by five digits ([TR\_MCG\_xxxxx]).

including Automatic Generation

• componentHierarchy

• data

• port

• dataInfo

• element

• swSignal

Prototype.name.

• operationInfo

• portBlueprint

• systemDescriptor

• portBlueprintDescriptor

The name of a concrete identifiable is presented as (identifiable).name, e.g. Port-

9 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

including Automatic Generation

<span id="page-9-0"></span>**2.3 Acronyms and abbreviations**

AI Application interfaces

component components are the SwComponentPrototypes of a

dataElement or data element Element of a port interface of type AutosarDataPrototype,

<span id="page-9-1"></span>cp-path SwComponentPrototype-Path, see chapter [6.3](#page-21-0)

etc.

MCD Measurement, Calibration and Diagnostic

<span id="page-9-2"></span>pb-path PortPrototypeBlueprint-Path, see chapter [6.3](#page-21-0) P/L-list List with abbreviations for physical and logical types. See chapter [A.](#page-58-0) port port prototype or port prototype blueprint - depending on context

CompositionSwComponentType

data prototype An AutosarDataPrototype like VariableDataPrototype or ParameterDataPrototype

Descriptor <X>Descriptor: Short form for "ShortName FlatInstanceDesriptor in a FlatMap of target element x of element type X"

parameter Element of a ParameterInterface of type ParameterDataPrototype, parameters

AutosarDataPrototype etc. or an ARElement

are the ParameterDataPrototypes of a PortInterface

within the corresponding ARPackage, recursively.

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

10 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

{prototype}" to denote that the names of the corresponding elements are unique

Element Element might be a prototype element like SwComponentPrototype,

virtual name space In this document we use the term "virtual name space for {element} or

See chapte[r6.6.](#page-23-1)

name Used as short form for ShortName if not mentioned otherwise

dataElements are VariableDataPrototypes of a PortInterface

**Abbreviation / Acronym Description**

SW Software

SW-C Software Component

including Automatic Generation

<span id="page-10-1"></span>**3 Related Documentation**

<span id="page-10-2"></span>[2] ASAM MCD-2 MC (ASAP2 / A2L)

<span id="page-10-3"></span>[3] SW-C and System Modeling Guide

AUTOSAR\_CP\_EXP\_AIPowertrain

AUTOSAR\_FO\_TR\_PredefinedNames

AUTOSAR\_CP\_TPS\_SystemTemplate

<http://www.asam.net>

<span id="page-10-5"></span>[5] Standardization Template

<span id="page-10-6"></span>[6] Predefined Names in AUTOSAR

<span id="page-10-7"></span>[7] Software Component Template

<span id="page-10-8"></span>[8] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-10-10"></span>[10] Generic Structure Template

<span id="page-10-9"></span>[9] System Template

<span id="page-10-0"></span>[1] XML Specification of Application Interfaces AUTOSAR\_CP\_MOD\_AISpecification

ASAM\_AE\_MCD-2\_MC\_BS\_V1-7-1.pdf

AUTOSAR\_CP\_TR\_SWCModelingGuide

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

<span id="page-10-4"></span>[4] Explanation of Application Interfaces of the Powertrain Engine Domain

11 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

including Automatic Generation

<span id="page-11-0"></span>**4 Requirements**

Here you find a listing of the requirements together with a short description.

Formats like for example A2L. Therefore this shall be supported.c*()*

<span id="page-11-7"></span>**[RS\_MCR\_90002]** dThere shall be a default derivable display name.c*()*

The current restrictions of MCD tools shall be considered.c*()*

groups according to their physical or logical meaning.c*()*

<span id="page-11-8"></span>**[RS\_MCR\_90003]** dAutomatic generation of display names shall be possible.c*()*

<span id="page-11-9"></span>**[RS\_MCR\_90004]** dAutomatic generation/derivation of model element names from dis-

<span id="page-11-5"></span>**[RS\_MCR\_90005]** dIt should be possible but the exception in practice to manually define a display name for a data prototype. See also requirements for automatic genera-

<span id="page-11-10"></span>**[RS\_MCR\_90006]** dA display name should be kept as short as possible. It should not exceed 31 characters. In the best case a display name would not exceed 16 characters.

In case of multiple instances the name length can be extended to ensure uniqueness.

<span id="page-11-6"></span>**[RS\_MCR\_90008]** dIn case of multiple instantiation it shall be ensured that instances with the same semantic meaning have the same display names in projects with different

<span id="page-11-11"></span>**[RS\_MCR\_90009]** dIn case the MCD tools do not provide an easy-to-use mechanism for identification of maps, curves etc. the corresponding information should be part of

<span id="page-11-1"></span>**[RS\_MCR\_90781]** dIf elements belong together it should be possible to sort them al-

<span id="page-11-2"></span>**[RS\_MCR\_90782]** dFor elements belonging together it should be possible to sort sub-

<span id="page-11-12"></span>**[RS\_MCR\_90011]** dThe naming convention shall consider a number of about 20000 calibration relevant names per project. Thus readability is an important requirement.c

<span id="page-11-3"></span>**[RS\_MCR\_90783]** dModeling Rules or Recommendations for Measurement and Calibration shall not violate the general "shall"-rules for naming as defined in the Meta

12 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

product or product line software architecture.c*()*

play names should be possible.c*()*

tion and default display names.c*()*

numbers of instances.c*()*

the display name itself.c*()*

phabetically.c*()*

*()*

Model.c*()*

<span id="page-11-4"></span>**[RS\_MCR\_90000]** dFor display names a global name space within one ECU is sometimes required by Measurement and Calibration Tools or Calibration Data Exchange

<span id="page-11-13"></span>**[RS\_MCR\_90001]** dFor one calibration team at OEM or Supplier site: The display name of a software signal shall be stable and identical in all systems to be calibrated by the team independent of the project, the project configuration or the underlying

including Automatic Generation

<span id="page-12-0"></span>**[RS\_MCR\_90784]** dModeling Rules or Recommendations for Measurement and Calibration shall not violate the general "shall"-rules for naming as defined in AU-

<span id="page-12-1"></span>**[RS\_MCR\_90014]** dThe display names should be useable also for legacy systems to

A2L e.g. does not explicitly forbid having the same display identifier for different data. However, to use this mechanism can lead to confusion and seems not to have any

<span id="page-12-3"></span>**[RS\_MCR\_90016]** dOne and the same software signal should only have exactly one

13 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

<span id="page-12-2"></span>**[RS\_MCR\_90015]** dDifferent data should have different display names.

TOSAR\_TR\_SWCModelingGuide.c*()*

display name in one calibration project.c*()*

implement global variables.c*()*

advantages.c*()*

including Automatic Generation

The following table references the requirements specified in chapter [4](#page-11-0) and links to the

[\[TR\\_MCM\\_70002\]](#page-17-0)

[\[TR\\_MCG\\_00015\]](#page-36-1) [\[TR\\_MCG\\_00020\]](#page-36-2) [\[TR\\_MCG\\_00021\]](#page-33-1) [\[TR\\_MCG\\_00030\]](#page-36-3) [\[TR\\_MCG\\_00033\]](#page-42-0) [\[TR\\_MCG\\_00035\]](#page-43-2) [\[TR\\_MCG\\_00040\]](#page-48-0) [\[TR\\_MCG\\_00045\]](#page-48-1) [\[TR\\_MCG\\_00070\]](#page-38-0) [\[TR\\_MCG\\_00080\]](#page-38-1) [\[TR\\_MCG\\_00090\]](#page-39-2) [\[TR\\_MCG\\_00120\]](#page-44-1) [\[TR\\_MCG\\_00310\]](#page-39-3) [\[TR\\_MCG\\_00320\]](#page-40-0) [\[TR\\_MCG\\_00330\]](#page-40-1) [\[TR\\_MCG\\_00340\]](#page-40-2) [\[TR\\_MCG\\_00350\]](#page-40-3) [\[TR\\_MCG\\_00360\]](#page-41-2) [\[TR\\_MCG\\_00510\]](#page-46-1) [\[TR\\_MCG\\_00512\]](#page-46-2) [\[TR\\_MCG\\_00520\]](#page-46-3) [\[TR\\_MCG\\_00610\]](#page-53-1) [\[TR\\_MCG\\_00705\]](#page-50-1) [\[TR\\_MCG\\_00706\]](#page-50-2) [\[TR\\_MCG\\_00713\]](#page-44-2) [\[TR\\_MCG\\_00716\]](#page-54-2) [\[TR\\_MCG\\_00740\]](#page-50-3) [\[TR\\_MCG\\_00750\]](#page-51-0) [\[TR\\_MCG\\_00752\]](#page-56-1) [\[TR\\_MCG\\_00760\]](#page-55-0) [\[TR\\_MCG\\_00770\]](#page-45-0) [\[TR\\_MCG\\_00780\]](#page-56-2) [\[TR\\_MCG\\_00785\]](#page-31-2) [\[TR\\_MCG\\_00786\]](#page-31-3) [\[TR\\_MCG\\_00787\]](#page-54-1) [\[TR\\_MCG\\_00788\]](#page-47-1) [\[TR\\_MCG\\_00790\]](#page-31-1) [\[TR\\_MCG\\_00791\]](#page-32-2)

[\[TR\\_MCG\\_00015\]](#page-36-1) [\[TR\\_MCG\\_00020\]](#page-36-2) [\[TR\\_MCG\\_00021\]](#page-33-1) [\[TR\\_MCG\\_00030\]](#page-36-3) [\[TR\\_MCG\\_00033\]](#page-42-0) [\[TR\\_MCG\\_00035\]](#page-43-2) [\[TR\\_MCG\\_00040\]](#page-48-0) [\[TR\\_MCG\\_00045\]](#page-48-1) [\[TR\\_MCG\\_00070\]](#page-38-0) [\[TR\\_MCG\\_00080\]](#page-38-1) [\[TR\\_MCG\\_00090\]](#page-39-2) [\[TR\\_MCG\\_00120\]](#page-44-1) [\[TR\\_MCG\\_00310\]](#page-39-3) [\[TR\\_MCG\\_00320\]](#page-40-0) [\[TR\\_MCG\\_00330\]](#page-40-1) [\[TR\\_MCG\\_00340\]](#page-40-2) [\[TR\\_MCG\\_00350\]](#page-40-3) [\[TR\\_MCG\\_00360\]](#page-41-2) [\[TR\\_MCG\\_00510\]](#page-46-1) [\[TR\\_MCG\\_00512\]](#page-46-2) [\[TR\\_MCG\\_00520\]](#page-46-3) [\[TR\\_MCG\\_00610\]](#page-53-1) [\[TR\\_MCG\\_00705\]](#page-50-1) [\[TR\\_MCG\\_00706\]](#page-50-2) [\[TR\\_MCG\\_00713\]](#page-44-2) [\[TR\\_MCG\\_00716\]](#page-54-2) [\[TR\\_MCG\\_00740\]](#page-50-3) [\[TR\\_MCG\\_00750\]](#page-51-0) [\[TR\\_MCG\\_00752\]](#page-56-1) [\[TR\\_MCG\\_00760\]](#page-55-0) [\[TR\\_MCG\\_00770\]](#page-45-0) [\[TR\\_MCG\\_00780\]](#page-56-2) [\[TR\\_MCG\\_00785\]](#page-31-2) [\[TR\\_MCG\\_00786\]](#page-31-3) [\[TR\\_MCG\\_00787\]](#page-54-1) [\[TR\\_MCG\\_00788\]](#page-47-1) [\[TR\\_MCG\\_00790\]](#page-31-1) [\[TR\\_MCG\\_00791\]](#page-32-2)

**[RS\_MCR\_90000]** [\[TR\\_MCG\\_00790\]](#page-31-1) [\[TR\\_MCG\\_00791\]](#page-32-2)

**[RS\_MCR\_90002]** [\[TR\\_MCG\\_00005\]](#page-35-1) [\[TR\\_MCG\\_00010\]](#page-36-0)

**[RS\_MCR\_90003]** [\[TR\\_MCG\\_00005\]](#page-35-1) [\[TR\\_MCG\\_00010\]](#page-36-0)

**[RS\_MCR\_90004]** [\[TR\\_MCG\\_00785\]](#page-31-2) [\[TR\\_MCG\\_00786\]](#page-31-3)

5

14 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

**[RS\_MCR\_90005]** [\[TR\\_MCG\\_00004\]](#page-31-4)

**Requirement Description Satisfied by**

**[RS\_MCR\_90001]** [\[TR\\_MCM\\_70040\]](#page-43-3)

<span id="page-13-0"></span>**5 Traceability**

fulfillments of these.

including Automatic Generation

> [\[TR\\_MCA\\_80530\]](#page-46-4) [\[TR\\_MCA\\_80710\]](#page-44-0) [\[TR\\_MCA\\_80715\]](#page-50-4) [\[TR\\_MCA\\_80720\]](#page-50-5) [\[TR\\_MCA\\_80730\]](#page-51-1) [\[TR\\_MCA\\_80789\]](#page-56-0) [\[TR\\_MCG\\_00010\]](#page-36-0) [\[TR\\_MCG\\_00015\]](#page-36-1) [\[TR\\_MCG\\_00020\]](#page-36-2) [\[TR\\_MCG\\_00030\]](#page-36-3) [\[TR\\_MCG\\_00045\]](#page-48-1) [\[TR\\_MCG\\_00120\]](#page-44-1) [\[TR\\_MCG\\_00713\]](#page-44-2) [\[TR\\_MCG\\_00740\]](#page-50-3) [\[TR\\_MCG\\_00750\]](#page-51-0) [\[TR\\_MCG\\_00752\]](#page-56-1) [\[TR\\_MCG\\_00790\]](#page-31-1) [\[TR\\_MCG\\_00791\]](#page-32-2) [\[TR\\_MCM\\_70020\]](#page-32-3) [\[TR\\_MCM\\_70022\]](#page-32-1) [\[TR\\_MCM\\_70030\]](#page-43-1) [\[TR\\_MCM\\_70040\]](#page-43-3)

> [\[TR\\_MCG\\_00320\]](#page-40-0) [\[TR\\_MCG\\_00330\]](#page-40-1) [\[TR\\_MCG\\_00340\]](#page-40-2) [\[TR\\_MCG\\_00350\]](#page-40-3) [\[TR\\_MCG\\_00510\]](#page-46-1) [\[TR\\_MCG\\_00520\]](#page-46-3) [\[TR\\_MCG\\_00790\]](#page-31-1) [\[TR\\_MCG\\_00791\]](#page-32-2)

> [\[TR\\_MCG\\_00020\]](#page-36-2) [\[TR\\_MCG\\_00030\]](#page-36-3) [\[TR\\_MCG\\_00045\]](#page-48-1) [\[TR\\_MCG\\_00070\]](#page-38-0) [\[TR\\_MCG\\_00090\]](#page-39-2) [\[TR\\_MCG\\_00120\]](#page-44-1) [\[TR\\_MCG\\_00310\]](#page-39-3) [\[TR\\_MCG\\_00320\]](#page-40-0) [\[TR\\_MCG\\_00330\]](#page-40-1) [\[TR\\_MCG\\_00340\]](#page-40-2) [\[TR\\_MCG\\_00350\]](#page-40-3) [\[TR\\_MCG\\_00713\]](#page-44-2) [\[TR\\_MCG\\_00740\]](#page-50-3) [\[TR\\_MCG\\_00750\]](#page-51-0) [\[TR\\_MCG\\_00752\]](#page-56-1) [\[TR\\_MCM\\_70060\]](#page-38-2)

> [\[TR\\_MCG\\_00785\]](#page-31-2) [\[TR\\_MCG\\_00786\]](#page-31-3) [\[TR\\_MCG\\_00787\]](#page-54-1) [\[TR\\_MCG\\_00788\]](#page-47-1) [\[TR\\_MCG\\_00790\]](#page-31-1) [\[TR\\_MCG\\_00791\]](#page-32-2)

> [\[TR\\_MCG\\_00787\]](#page-54-1) [\[TR\\_MCG\\_00790\]](#page-31-1)

[\[TR\\_MCM\\_70390\]](#page-32-4)

[\[TR\\_MCG\\_00004\]](#page-31-4)

[\[TR\\_MCG\\_00791\]](#page-32-2)

[\[TR\\_MCG\\_00791\]](#page-32-2)

4

**[RS\_MCR\_90006]** [\[TR\\_MCA\\_80020\]](#page-48-2) [\[TR\\_MCA\\_80030\]](#page-48-3)

**[RS\_MCR\_90008]** [\[TR\\_MCA\\_80720\]](#page-50-5) [\[TR\\_MCA\\_80730\]](#page-51-1)

**[RS\_MCR\_90009]** [\[TR\\_MCG\\_00090\]](#page-39-2) [\[TR\\_MCG\\_00310\]](#page-39-3)

**[RS\_MCR\_90011]** [\[TR\\_MCG\\_00010\]](#page-36-0) [\[TR\\_MCG\\_00015\]](#page-36-1)

**[RS\_MCR\_90014]** [\[TR\\_MCG\\_00001\]](#page-31-5) [\[TR\\_MCG\\_00790\]](#page-31-1)

**[RS\_MCR\_90015]** [\[TR\\_MCA\\_80034\]](#page-42-1) [\[TR\\_MCG\\_00005\]](#page-35-1)

**[RS\_MCR\_90016]** [\[TR\\_MCG\\_00785\]](#page-31-2) [\[TR\\_MCG\\_00786\]](#page-31-3)

**[RS\_MCR\_90782]** [\[TR\\_MCM\\_70050\]](#page-38-4) [\[TR\\_MCM\\_70065\]](#page-38-5)

**[RS\_MCR\_90784]** [\[TR\\_MCM\\_70010\]](#page-31-7) [\[TR\\_MCM\\_70060\]](#page-38-2)

**Table 5.1: RequirementsTracing**

15 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

**[RS\_MCR\_90781]** [\[TR\\_MCM\\_70070\]](#page-38-3)

**[RS\_MCR\_90783]** [\[TR\\_MCM\\_70005\]](#page-31-6)

**Requirement Description Satisfied by**

including Automatic Generation

<span id="page-15-0"></span>**6 Methodological Background**

of the document.

or "readWrite".

Example:

**-TREF>**

...

...

overwrites

...

...

...

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

...

...

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**N1**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

...

<span id="page-15-1"></span>**6.1 SwCalibrationAccess**

in [\[7\]](#page-10-7), [SWS\_Rte\_07196] in [\[8\]](#page-10-8)).

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**EngN**</SHORT-NAME>**

tionAccess of ApplicationDataTypes is set to ReadOnly.

The following chapters give background information on aspects of the AUTOSAR metal model and methodology. They can be skipped except for chapter [6.6](#page-23-1) and [6.7](#page-24-0) that introduce some new aspects that are important for understanding the following topics

Display Names have to be provided for all instances of AutosarDataPrototypes for which the attribute SwCalibrationAccess is set via its SwDataDefProps to "readOnly"

The information SwCalibrationAccess is mandatory for ApplicationDataTypes but can be overwritten. For example the SwCalibrationAccess can be overwritten in Autosar-DataPrototypes or FlatInstanceDescriptor.swDataDefProps a.s.o. (see [constr\_1015]

In the current standardization of application interfaces ([\[1\]](#page-10-0)) the information SwCalibra-

**<TYPE-TREF DEST=**"APPLICATION-DATA-TYPE"**>**/OEM1/ApplicationDataTypes/N1**</TYPE**

**<SW-CALIBRATION-ACCESS>**NOT-ACCESSIBLE**</SW-CALIBRATION-ACCESS>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

16 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

including Automatic Generation

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

ARElement AtpBlueprint AtpBlueprintable FlatMap

Identifiable

+ displayFormat: DisplayFormatString [0..1] + displayPresentation: DisplayPresentationEnum [0..1]

«atpSplitable» +swDataDefProps 0..1

+ swValueBlockSize: Numerical [0..1] + swValueBlockSizeMult: Numerical [0..\*] {ordered}

+ swCalibrationAccess: SwCalibrationAccessEnum [0..1] + swImplPolicy: SwImplPolicyEnum [0..1] + swIntendedResolution: Numerical [0..1] + swInterpolationMethod: Identifier [0..1] + swIsVirtual: Boolean [0..1] «atpVariation»

+ stepSize: Float [0..1] + swAlignment: AlignmentType [0..1]

--- 

-

+flatMap 0..1

-

«atpVariation» SwDataDefProps + additionalNativeTypeQualifier: NativeDeclarationString [0..1]

«atpSplitable» +rtePluginProps 0..1

«instanceRef» +ecuExtractReference

«instanceRef» +upstreamReference

FlatInstanceDescriptor + role: Identifier [0..1]

+instance 0..\*

«atpVariation,atpSplitable»

<span id="page-16-0"></span>**6.2 FlatMap for Measurement and Calibration Data**

to the display names that are discussed in this document.

«atpSplitable»

 -

 -

0..1

0..1

Whereas SystemSignals serve for inter-ECU-communication, software signals are implicitly used within ECU-internal communication. There is no model element called software signal because they are represented by instance references (InstanceRef) to an AutosarDataPrototype. However, for calibration engineers there is the need to have unique names for software signals similar as there is the need to have unique names for inter-ECU-communication. These unique names for software signals are identical

> AtpPrototype Identifiable

RtePluginProps EcucIndexableValue

+associatedRtePlugin

0..1

0..1

+associatedCrossSwClusterComRtePlugin

Identifiable AtpFeature

<span id="page-16-1"></span>**Figure 6.1: FlatMap**

The AUTOSAR methodology provides means to specify unique names e.g. to be used to generate A2L-files out of it [\[2\]](#page-10-2). This is done via so-called FlatMaps (see Figure [6.1\)](#page-16-1). The FlatMap consists of several FlatInstanceDescriptors. In our context a FlatInstanceDescriptor represents exactly one VariableDataPrototype or a Parameter-

17 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

RootSwCompositionPrototype

including Automatic Generation

AUTOSAR CP R23-11

Identifiable EcucContainerValue

«atpVariation,atpSplitable»

+subContainer 0..\*

DataPrototype and attaches a unique name (shortName) to it. This shortName can later be used as the display name of the software signal. In [\[9\]](#page-10-9) the following mapping

In [\[8\]](#page-10-8), chapter 4.2.8, it is described how the RTE deals with Measurement and Calibra-

<span id="page-17-0"></span>**[TR\_MCM\_70002]** dFor display names a global name space within one ECU is mod-

An instance of a *FlatMap* containing the definition of display names for a set of software signals is an XML-artifact which can be represented by a single file. Depending on its scope, it is attached (via reference) to the top- level-composition of a system description or to the top-level-composition (*RootSwCompositionPrototype*) of an ECU-extract.

The mapping table (FlatMap) can be maintained manually or the display names may be automatically generated. Of course, also a mix of both approaches is possible. This

<span id="page-17-1"></span>**Figure 6.2: Example AUTOSAR System EngN**

Figure [6.2](#page-17-1) shows an example of an AUTOSAR system. In the following a FlatMap for

18 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

the software signal with the display name "Eng\_n" is described in arxml:

is recommended to A2L:

tion.

Example:

**<AR-PACKAGE>**

**<AR-PACKAGES>**

**<SHORT-NAME>**OEM1**</SHORT-NAME>**

FlatInstanceDescriptor.shortName ->

eled as a FlatMap.c*[\(RS\\_MCR\\_90000\)](#page-11-4)*

mix is supported by *<<atpSplitable>>*.

MEASUREMENT Name for VariableDataPrototypes

CHARACTERISTIC Name for ParameterDataPrototypes

including Automatic Generation

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/ OEM1/Systems/System/TopLvl**</CONTEXT-ELEMENT-REF> <CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/OEM1/ SwComponentTypes/TopLvl/Eng**</CONTEXT-ELEMENT-REF>**

**<CONTEXT-ELEMENT-REF DEST=**"PORT-PROTOTYPE"**>**/OEM1/ SwComponentTypes/Eng/EngN**</CONTEXT-ELEMENT-REF> <TARGET-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/OEM1/ PortInterfaces/EngN1/EngN**</TARGET-REF>**

For array types an index has to be added if only a single element out of the array is intended to be referenced. Example (no figure) for the first array element (INDEX: "0")

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/OEM1/Systems

**<CONTEXT-ELEMENT-REF DEST=**"PORT-PROTOTYPE"**>**/OEM1/SwComponentTypes/Pt/

When only standardizing PortPrototypeBlueprints and not the software components themselves the display names can only be standardized by using the reference to the PortPrototypeBlueprint. In this case the display names are themselves blueprints and are used as basis for deriving display names of port prototypes that were derived from

19 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

PortInterfaces/WhlSpdCircuml1/WhlSpdCircuml**</CONTEXT-ELEMENT-REF>**

**<AR-PACKAGE>**

**<ELEMENTS> <FLAT-MAP>**

**<INSTANCES>**

**</INSTANCES> </FLAT-MAP> </ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

**<FLAT-INSTANCE-DESCRIPTOR>**

**<UPSTREAM-REFERENCE-IREF>**

**</UPSTREAM-REFERENCE-IREF> </FLAT-INSTANCE-DESCRIPTOR>**

the port prototype blueprint.

**<SHORT-NAME>**Esc\_vWhlInd\_0**</SHORT-NAME>**

/System/TopLvl**</CONTEXT-ELEMENT-REF>**

EscVWhlInd**</CONTEXT-ELEMENT-REF>**

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/OEM1/ SwComponentTypes/TopLvl/Pt**</CONTEXT-ELEMENT-REF>**

**<CONTEXT-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/OEM1/

**<TARGET-REF DEST=**"APPLICATION-ARRAY-ELEMENT" **INDEX=**"0"**>**/OEM1/ ApplicationDataTypes/WhlSpdCircumlPerWhl1**</TARGET-REF>**

...

of an array:

**<SHORT-NAME>**FlatMaps**</SHORT-NAME>**

**<SHORT-NAME>**OEMMap**</SHORT-NAME>**

**<FLAT-INSTANCE-DESCRIPTOR>**

**<SHORT-NAME>**Eng\_n**</SHORT-NAME> <UPSTREAM-REFERENCE-IREF>**

**</UPSTREAM-REFERENCE-IREF> </FLAT-INSTANCE-DESCRIPTOR>**

including Automatic Generation

For multiple instantiated components the display names cannot be completely standardized because in general neither the number of instances nor the instance names

Due to [constr\_2528] in [\[5\]](#page-10-5) an element referencing blueprints has to be a blueprint itself or a BlueprintMap a FlatMap defining display names for blueprints is also a blueprint

<span id="page-19-0"></span>**Figure 6.3: Example AUTOSAR Blueprints EngN**

Assume the port prototype blueprint "EngN" refers to port interface "EngN1". "EngN1" might be a blueprint itself. For a blueprint the NamePattern has to be added. This is done for the complete FlatMap but also for its single FlatInstanceDescriptors. In this

blueprint. Therefore the NamePattern is equal to the ShortName of the descriptor

Additionally a BlueprintCondition is introduced to denote that e.g. not all standardized application interfaces are present in every system. Thus, it is allowed to derive a FlatMap that contains fewer elements than the blueprint FlatMap plus additional ones.

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**ARMap**</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{blueprintName}"**>**AR\_Eng\_n**</SHORT-**

**<LONG-NAME><L-4 L=**"EN"**>**Actual Engine Speed**</L-4></LONG-NAME>**

AUTOSAR/PortPrototypeBlueprints\_Blueprint/EngN**</CONTEXT-**

**<CONTEXT-ELEMENT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT"**>**/

**<TARGET-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/ PortInterfaces\_Blueprint/EngN1/EngN**</TARGET-REF>**

20 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

are known in advance but only on ECU level.

Example, see Figure [6.3:](#page-19-0)

({blueprintName}).

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS> <FLAT-MAP>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<INSTANCES>**

**<CATEGORY>**BLUEPRINT>**</CATEGORY>**

**NAME>**

(i.e. it must be element of an ARPackage of Category Blueprint).

example we know that there is no multiple instantiation for this

**<SHORT-NAME>**FlatMaps\_Blueprint**</SHORT-NAME>**

**<FLAT-INSTANCE-DESCRIPTOR>**

**<UPSTREAM-REFERENCE-IREF>**

**ELEMENT-REF>**

including Automatic Generation

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**VP1**</SHORT-**

**<P><L-1 L=**"EN"**>**The condition swSyscond has to be

from this blueprint**</L-1></P>**

The FlatMap presented earlier might so have been derived from this blueprint

**<BLUEPRINT-REF DEST=**"FLATMAP"**>**/AUTOSAR/Flatmaps\_Blueprint/ARMap**</**

**<BLUEPRINT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT"**>**/AUTOSAR/ PortPrototypeBlueprints\_Blueprint/EngN**</BLUEPRINT-REF>**

**<BLUEPRINT-REF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/ PortInterfaces\_Blueprint/EngN1**</BLUEPRINT-REF>**

PortInterfaces/EngN1**</DERIVED-OBJECT-REF>**

**<DERIVED-OBJECT-REF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/OEM1/

21 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

**<DERIVED-OBJECT-REF DEST=**"FLAT-MAP"**>**/OEM1/Flatmaps/OEMMap**</DERIVED-**

**<DERIVED-OBJECT-REF DEST=**"P-PORT-PROTOTYPE"**>**/OEM1/SwComponentTypes/

**<SW-SYSCOND>**undefined**</SW-SYSCOND>**

**<P><L-1 L=**"EN"**>**used only if port prototypes are derived

implemented in the derived element (Upcoming)**</L-1></P**

**</UPSTREAM-REFERENCE-IREF>**

**<BLUEPRINT-CONDITION>**

**</BLUEPRINT-CONDITION>**

**<VARIATION-POINT>**

**LABEL>**

**>**

**</VARIATION-POINT> </FLAT-INSTANCE-DESCRIPTOR>**

**<SHORT-NAME>**BlueprintMappingSets**</SHORT-NAME>**

**<SHORT-NAME>**OEM1BlueprintMapSet**</SHORT-NAME>**

Eng/EngN**</DERIVED-OBJECT-REF>**

**</INSTANCES> </FLAT-MAP> </ELEMENTS> </AR-PACKAGE>**

FlatMap, formally described as:

**<BLUEPRINT-MAPPING-SET>**

**<BLUEPRINT-MAPPING>**

**BLUEPRINT-REF>**

**OBJECT-REF> </BLUEPRINT-MAPPING> <BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPPING> <BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPPING> </BLUEPRINT-MAPPING-SET>**

**</ELEMENTS> </AR-PACKAGE>**

**<BLUEPRINT-MAPS>**

...

**<AR-PACKAGE>**

**<ELEMENTS>**

including Automatic Generation

> MultilanguageReferrable Identifiable + category: CategoryString [0..1] + uuid: String [0..1]

FlatInstanceDescriptor + role: Identifier [0..1]

+instance 0..\*

«atpVariation,atpSplitable»

--- 

ARElement AtpBlueprint AtpBlueprintable FlatMap

-

 -

 -

 -

<span id="page-21-0"></span>**6.3 AliasNameSet for Display Names**

AliasNameAssignment.shortLabel ->

but

name to a flat instance descriptor or an Identifiable [\[9\]](#page-10-9).

In [\[9\]](#page-10-9) the following mapping is recommended to A2L [\[2\]](#page-10-2):

SYSTEM\_CONSTANT -> Name for SwSystemconsts

ARElement AtpBlueprint AtpBlueprintable AliasNameSet

> ---

-

MultilanguageLongName

**<SHORT-LABEL>**ENGNRCYL\_SC**</SHORT-LABEL>**

to specify unique display names for SwSystemconsts.

+label 0..1

Example for system constants:

**IDENTIFIABLE-REF> </ALIAS-NAME-ASSIGNMENT>**

AUTOSAR nor in ASAM MCD-2MC [\[2\]](#page-10-2).

**<ALIAS-NAME-ASSIGNMENT>**

AliasNameAssignment «atpIdentityContributor» + shortLabel: String [0..1]

«atpVariation,atpSplitable» +aliasName 0..\*

MEASUREMENT -> DISPLAY\_IDENTIFIER for VariableDataPrototypes

CHARACTERISTIC -> DISPLAY\_IDENTIFIER for ParameterDataPrototypes

 -

> +flatInstance 0..1

+identifiable 0..1

<span id="page-21-1"></span>**Figure 6.4: AliasNameAssignment**

**<IDENTIFIABLE-REF DEST=**"SW-SYSTEMCONST"**>**/OEM1/SwSystemconsts/EngNrCyl**</**

Since FlatMaps do not allow referencing SwSystemconsts the alias mechanism is used

Aliases or DISPLAY\_IDENTIFIER are not supported for SwSystemconsts, neither in

AliasNameAssignments are also needed if r- and p-ports both have an entry in the FlatMap but shalll have the same name in the generated A2L-file. Within the FlatMap

22 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

An AliasNameAssignment (see Figure [6.4\)](#page-21-1) can be used to associate an alternative

including Automatic Generation

the names of the r- and p-ports have to be different because of the name space the FlatMap defines. In general the ShortName of the FlatInstanceDescriptor of the p-port

Additionally this mechanism is used if no unique display names can be generated but only a part of a display name that is to be extended for uniqueness. This might be the

Example for blueprinted alias of an already existing flat instance descriptor that was

**<SHORT-LABEL NAME-PATTERN=**"{blueprintName}"**>**Esc\_vWhlIndFrntLe**</SHORT-**

**<FLAT-INSTANCE-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/AUTOSAR/Flatmaps/

This document does not contain rules for display names of Units. Nevertheless here some hints w.r.t. units. The units are standardized in [\[1\]](#page-10-0), resp. For Units the meta

Note that the usage of the AliasNameSet is not defined within AUTOSAR. It is intended to be used by the A2L - generator which is not standardized by AUTOSAR. Neverthe-

In some cases the RTE requires unique names although elements are contained in different name spaces to avoid name clashes in c code. For these cases the concept of symbol properties (SymbolProps) as special case of ImplementationProps was

Symbol properties are only available for atomic software component types because

23 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

<span id="page-22-0"></span>**6.4 Unique Symbolic Names for SW Component Types et. al.**

less [\[9\]](#page-10-9) gives some recommendations how to make the mapping.

compositions are flattened and not visible in c code.

**<SHORT-NAME>**AR\_TMdl**</SHORT-NAME>**

**<APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**TMdl**</SHORT-NAME>**

**<SYMBOL>**AR\_TMdl**</SYMBOL>**

is used as alias name for the r-ports the p-port is connected with.

generated automatically e.g. and now is intended to be "overwritten":

ARMap/Esc\_vWhlInd\_0**</FLAT-INSTANCE-REF>**

model provides an explicit DisplayName Tag [\[7\]](#page-10-7).

AliasNameAssignment.shortLabel ->

case for PortPrototypeBlueprints.

**<ALIAS-NAME-ASSIGNMENT>**

**</ALIAS-NAME-ASSIGNMENT>**

**LABEL>**

We have ([\[9\]](#page-10-9) and [\[7\]](#page-10-7))

UNIT -> Name for Units

UNIT -> Display for Units

Unit.DisplayName

introduced [\[7\]](#page-10-7).

**<SYMBOL-PROPS>**

**</SYMBOL-PROPS>**

...

including Automatic Generation

Symbol properties are also available for other elements like for example RunnableEn-

Within the ECU extract of a system the FlatMap entries are needed to specify unique

The example specifies a unique name for the component prototype "Eng". Please note that the example from Figure 2 was extended by an additional component hierarchy

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/OEM1/

**<TARGET-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/OEM1/SwComponentTypes/Pt

Systems/System/TopLvl**</CONTEXT-ELEMENT-REF>**

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/OEM1/ SwComponentTypes/TopLvl/Pt**</CONTEXT-ELEMENT-REF>**

In this document we use the term "virtual name space for {element}" to denote that the name of all elements of kind {element} are unique within a specific ARPackage. This means that for all ARPackages being subpackages of this package as well as other elements of the meta model like SwComponentTypes that define their own name spaces according to the meta model this property of being able to define its own name

It also should be taken into account that there are restrictions to the AUTOSAR meta model specified for the RTE [\[8\]](#page-10-8), i.e. the meta model allows defining more name spaces than the actual implementations of the RTE would support. E.g. [SWS\_Rte\_07190] requires unique names for SwComponentTypes regardless of the ARPackage hierarchy. However, there is the possibility to add a symbolic name in a later stage of development

24 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

<span id="page-23-0"></span>**6.5 FlatMap for Unique Names of SW Component Prototypes**

**</APPLICATION-SW-COMPONENT-TYPE>**

tity and ImplementationDataType.

names for component prototypes [\[9\]](#page-10-9).

"Pt" to make example more real.

**<SHORT-NAME>**ARMap**</SHORT-NAME>**

**<FLAT-INSTANCE-DESCRIPTOR>**

**<SHORT-NAME>**Eng**</SHORT-NAME> <UPSTREAM-REFERENCE-IREF>**

/Eng**</TARGET-REF> </UPSTREAM-REFERENCE-IREF> </FLAT-INSTANCE-DESCRIPTOR>**

<span id="page-23-1"></span>**6.6 Virtual Name Spaces**

via SymbolProps (see chapter [6.4\)](#page-22-0).

Example:

**<FLAT-MAP>**

**<INSTANCES>**

**</INSTANCES> </FLAT-MAP>**

space is ignored.

including Automatic Generation

AUTOSAR allows defining so called global elements [\[10\]](#page-10-10). Global elements can be referenced by using this reference base. It means that the ShortNames of these elements are unique within the current package (if the base is the current package) or assumed to be unique in the referenced ARPackage. However, their usage is restricted

Thus, AUTOSAR does not provide the possibility to explicitly specify virtual name

As we will later see however we will need abbreviations for paths to packages. This

**<IDENTIFIABLE-REF DEST=**"AR-PACKAGE"**>**/AUTOSAR/SwComponentTypes**</**

There are several possibilities for references within textual documentation. In this con-

**<REFERRABLE-REF DEST=**"SW-SYSTEMCONST"**>**/OEM1/SwSystemconsts/DIESEL**</**

Since instance references are not supported within paragraphs one possibility would

25 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

**<L-1 L=**"EN"**>**This is a direct reference to a system constant

be to first define a FlatInstanceDescriptor and to reference this element.

**<XREF SHOW-RESOURCE-SHORT-NAME=**"SHOW-SHORT-NAME"**>**

"This is a direct reference to a system constant 'DIESEL'."

([constr\_2538]) and shall not be misused for defining virtual name spaces.

can be realized via AliasNameAssignments.

**<SHORT-NAME>**NameSpaceAbbr**</SHORT-NAME>**

**<SHORT-LABEL>**AR\_Types**</SHORT-LABEL>**

**<ALIAS-NAME-ASSIGNMENT>**

**IDENTIFIABLE-REF> </ALIAS-NAME-ASSIGNMENT>**

<span id="page-24-0"></span>**6.7 References in Documentation**

text the two most important ones are:

Both are used within paragraphs (<P>).

**REFERRABLE-REF>**

This would e.g. be printed like this:

spaces.

Example:

**<ALIAS-NAME-SET>**

**<ALIAS-NAMES>**

**</ALIAS-NAMES> </ALIAS-NAME-SET>**

• Usage of Xref

• Usage of Tt

**</XREF>**.

**</L-1>**

Example:

**<P>**

**</P>**

including Automatic Generation

Example:

**</XREF>**.

This would e.g. be printed like this:

**<DOCUMENTATION-CONTEXT>**

**<FEATURE-IREF>**

**REF>**

**</FEATURE-IREF> </DOCUMENTATION-CONTEXT>**

**>**

**</XREF>**.

This would e.g. be printed like this:

"This is a reference to a sw signal 'AR\_Eng\_n'."

**<TT TYPE=**"SwSystemconsts"**>**DIESEL**</TT>**

**</L-1>**

Example:

**<P>**

**<P>**

**</P>**

"This is a reference to a sw signal 'Eng\_n'."

**<SHORT-NAME>**AR\_Eng\_n**</SHORT-NAME>**

/System/TopLvl**</CONTEXT-ELEMENT-REF>**

**<L-1 L=**"EN"**>**This is a reference to a sw signal

Eng\_Docu/AR\_Eng\_n**</REFERRABLE-REF>**

**<XREF SHOW-RESOURCE-SHORT-NAME=**"SHOW-SHORT-NAME"**>**

**</L-1>**

Example:

**<L-1 L=**"EN"**>**This is a reference to a sw signal

**<XREF SHOW-RESOURCE-SHORT-NAME=**"SHOW-SHORT-NAME"**>**

**<REFERRABLE-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/AUTOSAR/

If there is no flat map then also DocumentContext information can be used for unique

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/OEM1/Systems

AUTOSAR\_AISpecification/SwComponentTypes/TopLvl/Pt**</CONTEXT-ELEMENT-**

AUTOSAR\_AISpecification/SwComponentTypes/Pt/Eng**</CONTEXT-ELEMENT-REF**

**<CONTEXT-ELEMENT-REF DEST=**"PORT-PROTOTYPE"**>**/AUTOSAR\_AISpecification/

**<REFERRABLE-REF DEST=**"DOCUMENTATION-CONTEXT"**>**/OEM1/Documentations/

In some cases also the usage of technical terms, i.e. Tt, is interesting. This even can

26 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

be an alternative to XREF in general if some prerequisites are fulfilled.

**<L-1 L=**"EN"**>**This is a reference to system constant

names. A DocumentContext is very similar to a FlatInstanceDescriptor.

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/

SwComponentTypes/Eng/EngN**</CONTEXT-ELEMENT-REF>**

AISpecification/Flatmaps/PowertrainFlatmap/Eng\_n**</REFERRABLE-REF>**

**<P>**

**</P>**

including Automatic Generation

via a technical term.

This would e.g. be printed like this:

"This is a reference to system constant DIESEL via a technical term."

ing xml-specifications the table could have been automatically derived:

"Technical Terms - SwSystemconsts DIESEL 23, 50, 90"

In the technical terms overview chapter there would be a heading "SwSystemconsts"

Concrete example from Powertrain Explanation Document [\[4\]](#page-10-4): Given the correspond-

<span id="page-26-0"></span>**Figure 6.5**

**<TT TYPE=**"ARGlossary"**>**DisplayName**</TT>** w/o Name Space.

27 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

With Name Space add AR\_ before name, e.g. AR\_Abs\_flgActv

**<COLSPEC COLNUM=**"1" **COLNAME=**"col1" **COLWIDTH=**"1.00\*" **/> <COLSPEC COLNUM=**"2" **COLNAME=**"col2" **COLWIDTH=**"1.00\*" **/> <COLSPEC COLNUM=**"3" **COLNAME=**"col3" **COLWIDTH=**"1.00\*" **/>**

and one entry "DIESEL" with reference to the pages this technical term is used:

**</L-1>**

In arxml:

**<TABLE>**

**<DOCUMENTATION-CONTENT>**

**<THEAD> <ROW>**

**<TGROUP COLS=**"3"**>**

**<ENTRY COLNAME=**"col1"**> <P><L-1 L=**"EN"**>**

**<ENTRY COLNAME=**"col2"**> <P><L-1 L=**"EN"**>**

**</L-1></P>**

**</ENTRY>**

**</P>**

including Automatic Generation

**<TT TYPE=**"ARMetaModelElement"**>**ShortName**</TT>** of Port

extended in case of multiple data prototypes or arrays)

**<TT TYPE=**"ARMetaModelElement"**>**LongName**</TT>** of **<TT TYPE=**"ARGlossary"**>**DisplayName**</TT>** (= name

**<XREF SHOW-RESOURCE-SHORT-NAME=**"SHOW-SHORT-NAME"**>**

**<XREF SHOW-RESOURCE-SHORT-NAME=**"SHOW-SHORT-NAME"**>**

**<XREF SHOW-RESOURCE-LONG-NAME=**"SHOW-LONG-NAME"**>**

**<XREF SHOW-RESOURCE-SHORT-NAME=**"SHOW-SHORT-NAME"**>**

**<XREF SHOW-RESOURCE-SHORT-NAME=**"SHOW-SHORT-NAME"**>**

28 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

**<REFERRABLE-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/AUTOSAR/ AISpecification/Flatmaps/PowertrainFlatmap/Pt\_nClu**</**

**<REFERRABLE-REF DEST=**"PORT-PROTOTYPE-BLUERPRINT"**>**/AUTOSAR/ AISpecification/PortPrototypeBlueprints/PtNClu**</**

**<REFERRABLE-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/AUTOSAR/ AISpecification/Flatmaps/PowertrainFlatmap/Pt\_nClu**</**

**<REFERRABLE-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/AUTOSAR/ AISpecification/Flatmaps/PowertrainFlatmap/Pt\_nEngSp**</**

/ additional information if needed

**</L-1></P>**

**</L-1></P>**

**</XREF> </L-1></P>**

**</XREF> </L-1></P>**

**</XREF> </L-1></P>**

**</XREF> </L-1></P>**

**</ENTRY>**

**</ENTRY>**

**</ENTRY>**

**</ENTRY>**

**</ROW> <ROW>**

**<ENTRY COLNAME=**"col3"**> <P><L-1 L=**"EN"**>**

**<ENTRY COLNAME=**"col1"**> <P><L-1 L=**"EN"**>**

**<ENTRY COLNAME=**"col2"**> <P><L-1 L=**"EN"**>**

**<ENTRY COLNAME=**"col3"**> <P><L-1 L=**"EN"**>**

**<ENTRY COLNAME=**"col1"**> <P><L-1 L=**"EN"**>**

**<ENTRY COLNAME=**"col2"**> <P><L-1 L=**"EN"**>**

**REFERRABLE-REF>**

**REFERRABLE-REF>**

**REFERRABLE-REF>**

**REFERRABLE-REF>**

**</ENTRY>**

**</ENTRY>**

**</ROW> </THEAD> <TBODY> <ROW>**

including Automatic Generation

**<REFERRABLE-REF DEST=**"PORT-PROTOTYPE-BLUERPRINT"**>**/AUTOSAR/ AISpecification/PortPrototypeBlueprints/PtNEngSp**</**

**<REFERRABLE-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/AUTOSAR/ AISpecification/Flatmaps/PowertrainFlatmap/Pt\_nEngSp**</**

**<REFERRABLE-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/AUTOSAR/

**<REFERRABLE-REF DEST=**"PORT-PROTOTYPE-BLUERPRINT"**>**/AUTOSAR/

**<REFERRABLE-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/AUTOSAR/

**<REFERRABLE-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/AUTOSAR/

AISpecification/Flatmaps/PowertrainFlatmap/ Pt\_ratTqDistbnReqFrntLe**</REFERRABLE-REF>**

**<XREF SHOW-RESOURCE-LONG-NAME=**"SHOW-LONG-NAME"**>**

**<XREF SHOW-RESOURCE-SHORT-NAME=**"SHOW-SHORT-NAME"**>**

**<XREF SHOW-RESOURCE-SHORT-NAME=**"SHOW-SHORT-NAME"**>**

**<XREF SHOW-RESOURCE-LONG-NAME=**"SHOW-LONG-NAME"**>**

**<XREF SHOW-RESOURCE-SHORT-NAME=**"SHOW-SHORT-NAME"**>**

29 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

AISpecification/Flatmaps/PowertrainFlatmap/ Pt\_ratTqDistbnReqFrntRi**</REFERRABLE-REF>**

AISpecification/PortPrototypeBlueprints/ PtRatTqDistbnReqFrnt**</REFERRABLE-REF>**

AISpecification/Flatmaps/PowertrainFlatmap/ Pt\_ratTqDistbnReqFrntLe**</REFERRABLE-REF>**

**REFERRABLE-REF>**

**REFERRABLE-REF>**

**</XREF> </L-1></P>**

**</XREF> </L-1></P>**

**</XREF> </L-1></P>**

**</XREF> </L-1></P>**

**</XREF> </L-1></P>**

**</XREF> </L-1></P>**

**</ENTRY>**

**</ENTRY>**

**</ENTRY>**

**</ENTRY>**

**</ROW> <ROW>**

**<ENTRY COLNAME=**"col3"**> <P><L-1 L=**"EN"**>**

**<ENTRY COLNAME=**"col1"**> <P><L-1 L=**"EN"**>**

**<ENTRY COLNAME=**"col2"**> <P><L-1 L=**"EN"**>**

**<ENTRY COLNAME=**"col3"**> <P><L-1 L=**"EN"**>**

**<ENTRY COLNAME=**"col1"**> <P><L-1 L=**"EN"**>**

**<ENTRY COLNAME=**"col2"**>**

**</ENTRY>**

**</ENTRY>**

**</ROW> <ROW>**

including Automatic Generation

**<XREF SHOW-RESOURCE-SHORT-NAME=**"SHOW-SHORT-NAME"**>**

**<XREF SHOW-RESOURCE-LONG-NAME=**"SHOW-LONG-NAME"**>**

In this chapter new terms are introduced that allow a shortened description of the flat instance descriptors. In the context of calibration and measurement the data prototypes

**Definition**. The instance [cp-path](#page-9-1) (SwComponentPrototype-Path) is the instance path to the software component prototype + one of its ports prototypes + one of the

data prototypes (recursively) of the port interface of the port prototype:

- part of referenced SwComponentType of

{PortPrototype of referenced SwComponentType}

RootSwCompositionPrototype or

30 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

(/{AutosarDataPrototype of referenced PortInterface or

parent SwComponentPrototype resp.}/)0..n

/OEM1/Systems/System/TopLvl/Pt/Eng/EngN/EngN

{instance path to sw component prototype}/{port prototype}/{data prototype})1..n

AISpecification/PortPrototypeBlueprints/ PtRatTqDistbnReqFrnt**</REFERRABLE-REF>**

**<REFERRABLE-REF DEST=**"PORT-PROTOTYPE-BLUERPRINT"**>**/AUTOSAR/

**<REFERRABLE-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/AUTOSAR/

AISpecification/Flatmaps/PowertrainFlatmap/ Pt\_ratTqDistbnReqFrntRi**</REFERRABLE-REF>**

**<P><L-1 L=**"EN"**>**

**<ENTRY COLNAME=**"col3"**> <P><L-1 L=**"EN"**>**

**</XREF> </L-1></P>**

**</XREF> </L-1></P>**

<span id="page-29-0"></span>**6.8 Instance cp- and pb-paths**

**</ENTRY>**

**</ENTRY>**

**</ROW> </TBODY> </TGROUP> </TABLE>**

**</DOCUMENTATION-CONTENT>**

are of relevance.

i.e. in Backus Naur Form:

{System.name}/

/({ARPackage of System}/)1..n

({SwComponentPrototype

{RootSwCompositionPrototype.name}/

e.g.

including Automatic Generation

within parent data prototype})1..n

port prototype blueprint:

i.e. in Backus Naur Form:

{PortPrototypeBlueprint}

e.g.

/OEM1/Systems/System/TopLvl/Pt/Eng/EngN/EngN

{instance path to port prototype blueprint)/({data prototype})1..n

/({ARPackage of PortPrototypeBlueprint}/)1..n

within parent data prototype})1..n

/AUTOSAR/PortPrototypeBlueprints\_Blueprint/EngN/EngN

(/{AutosarDataPrototype of referenced PortInterface or

31 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

Parent sw component prototype means the SwComponentPrototype referring to the

"Pt" is the parent sw component prototype of "Eng" (see example later in document).

**Definition**. The instance [pb-path](#page-9-2) (PortPrototypeBlueprint- Path) is the instance path to the port prototype blueprint + one of the data prototypes of the port interface of the

SwComponentType the SwComponentPrototype is part of. E.g. in the [cp-path](#page-9-1)

including Automatic Generation

<span id="page-31-0"></span>**7 Overall Modeling and Generation Rules**

to the Meta Model.c*[\(RS\\_MCR\\_90783\)](#page-11-3)*

ever, may be violated.c*[\(RS\\_MCR\\_90784\)](#page-12-0)*

gramming language.c*[\(RS\\_MCR\\_90014\)](#page-12-1)*

element : {nameSpace}\_{data}

data : {ARElement.name}(\_{typeId})

[\[10\]](#page-10-10).

ments.

with

*[MCR\\_90016\)](#page-12-3)*

parameters.

*Units* and *Systems*.

have the following name parts:

*[90014,](#page-12-1) [RS\\_MCR\\_90015,](#page-12-2) [RS\\_MCR\\_90016\)](#page-12-3)*

Now the display name schema for prototypes is presented:

<span id="page-31-3"></span>**[TR\_MCG\_00786]** dFor prototypes we have the following name parts:

prototype : {nameSpace}\_{componentHierarchy}\_{data}

<span id="page-31-6"></span>**[TR\_MCM\_70005]** dThe model and the generated model elements shall be compliant

The meta model parts relevant for this document are documented in [\[9\]](#page-10-9), [\[7\]](#page-10-7), [\[5\]](#page-10-5), and

<span id="page-31-7"></span>**[TR\_MCM\_70010]** dThe model shall be compliant to the Shall-Rules defined in [\[3,](#page-10-3) AU-TOSAR\_CP\_TR\_SWCModelingGuide]. Recommendations and optional rules, how-

<span id="page-31-5"></span>**[TR\_MCG\_00001]** dThe generated display names shall be conformant to the C pro-

<span id="page-31-4"></span>**[TR\_MCG\_00004]** dIf a manually defined display name is available then it shall not be

There are two separate display name schemas, one for prototypes and one for AREle-

c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90004,](#page-11-9) [RS\\_MCR\\_90015,](#page-12-2) [RS\\_-](#page-12-3)*

The {nameSpace} corresponds to the package hierarchy since *ARPackages* define name spaces. The {typeId} corresponds to additional information, e.g. for calibration

Elements discussed in the following are *PortPrototypeBlueprints*, *SwSystemconsts*,

<span id="page-31-1"></span>**[TR\_MCG\_00790]** dFor ARElements that have a symbolic name (SymbolProps) we

element : {ARElement.symbol}(\_{typeId})c*[\(RS\\_MCR\\_90000,](#page-11-4) [RS\\_-](#page-11-7) [MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90006,](#page-11-10) [RS\\_MCR\\_90009,](#page-11-11) [RS\\_MCR\\_-](#page-12-1)*

32 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

For explanation of "shall" and "recommendation/should" please see chapter [2.1.](#page-6-1)

overwritten by a generated one.c*[\(RS\\_MCR\\_90005,](#page-11-5) [RS\\_MCR\\_90008\)](#page-11-6)*

<span id="page-31-2"></span>**[TR\_MCG\_00785]** dFor ARElements we have the following name parts:

nameSpace : {ARPackage.name}(\_{ARPackage.name})0..n

including Automatic Generation

with

or

nameSpace : ({ARPackage.name}\_)1..n{System.name}

componentHierarchy : ({SwComponentPrototype.name}\_)0..n

componentHierarchy : {RootSwCompositionPrototype.name}

*[MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90004,](#page-11-9) [RS\\_MCR\\_90015,](#page-12-2) [RS\\_MCR\\_90016\)](#page-12-3)*

the root component then its name is relevant.

the following name parts:

*[90015,](#page-12-2) [RS\\_MCR\\_90016\)](#page-12-3)*

measurement and calibration.

<span id="page-32-0"></span>**7.1 Name Part Length**

*[\(RS\\_MCR\\_90006\)](#page-11-10)*

optional suffix. The details on {data} see next chapters.

The {data} differs depending on the kind of the prototype.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_-](#page-11-8)*

The {nameSpace} corresponds to path to the relevant system. The {componentHierarchy} considers the *SwComponentPrototypes* hierarchy including multiple instantiation. The *RootSwCompositionPrototype* can typically be ignored in the {componentHierarchy} because there is exactly one within a system. Only if the port directly belongs to

The {data} refers to the port and one of the data prototypes of its port interface plus an

<span id="page-32-2"></span>**[TR\_MCG\_00791]** dFor prototypes that have a symbolic name (SymbolProps) we have

prototype : {Prototype.symbol}c*[\(RS\\_MCR\\_90000,](#page-11-4) [RS\\_MCR\\_90002,](#page-11-7) [RS\\_-](#page-11-8) [MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90006,](#page-11-10) [RS\\_MCR\\_90009,](#page-11-11) [RS\\_MCR\\_90014,](#page-12-1) [RS\\_MCR\\_-](#page-12-2)*

Prototypes discussed in the following are *SwComponentPrototypes* and *AutosarDataPrototypes* of a *PortInterface* of a complex data type like e.g. an array. Note: *Port-PrototypeBlueprints* are elements, no prototypes. *PortPrototype* names themselves are only relevant as part of display names but not for themselves in the context of

In the following we will have a closer look at every name part and will discuss how to

A display name of a sw signal should not exceed 31 characters. Therefore we recommend fulfilling the following rules. We are aware that this will not always be possible.

<span id="page-32-1"></span>**[TR\_MCM\_70022]** dThe {nameSpace} of a sw signal should not exceed 3 characters.c

<span id="page-32-3"></span>**[TR\_MCM\_70020]** dIt is recommended to further restrict the length of model element names relevant for generating the display names. *AutosarDataPrototype* names and

<span id="page-32-4"></span>**[TR\_MCM\_70390]** dThe suffixes added to distinguish different type identifiers ({typeId})

33 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

*PortPrototype* names should not exceed 23 characters.c*[\(RS\\_MCR\\_90006\)](#page-11-10)*

of *AutosarDataPrototypes* should not exceed 3 characters.c*[\(RS\\_MCR\\_90006\)](#page-11-10)*

shorten it or discuss in which cases the name part can be omitted completely.

including Automatic Generation

In this chapter we deal with the {dataInfo} name part that will be needed for {data}.

<span id="page-33-1"></span>**[TR\_MCG\_00021]** d{dataInfo} refers to one *AutosarDataPrototype*.

(\_{parentData})0..n\_{AutosarDataPrototype.name}

depending which of the two sw signals you are interested in.

Display name of the single elements of the 4-element array

{parentData} above may be an *ArrayElement*.

could be generated by using [\[TR\\_MCG\\_00021\]](#page-33-1)

parentData : ({AutosarDataPrototype.name}|{index})

{index} is needed in case of *ArrayElements*.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003\)](#page-11-8)*

Assume we have the port prototype LockgCenSts referencing *PortInterface* LockgCen-Sts with data element LockgCenSts with the following *ApplicationRecordDataType*:

Since *ArrayElements* do not have names only the index number can be used for automatic generation. So in general it is better to define display names manually in this

Arrays are handled in section [6.2;](#page-16-0) they will need the {index} name part. Note that the

34 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

dataInfo : {AutosarDataPrototype.name}

<span id="page-33-0"></span>**8 Data Prototypes**

In case of primitive types we have:

In case of complex types we have:

{AutosarDataPrototype.name}

dataInfo :

Example for Records:

Then we would have

Example for Arrays:

EscVWhlInd

ShortName: LockgCenSts1 recordElement 1: LockgSt recordElement 2: TrigSrc

dataInfo : LockgCenSts\_LockgSt

dataInfo : LockgCenSts\_TrigSrc

with

or

case.

including Automatic Generation

Esc\_vWhlInd\_0, Esc\_vWhlInd\_1, Esc\_vWhlInd\_2 and Esc\_vWhlInd\_3

or - manually extending the generated display name of the array itself -

35 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

Esc\_vWhlIndFrntLe, Esc\_vWhlIndFrntRi, Esc\_vWhlIndReLe and Esc\_vWhlIndReRi

for front left wheel etc.

including Automatic Generation

<span id="page-35-0"></span>**9 Data Prototypes in DataInterfaces**

schema is (see [\[TR\\_MCG\\_00786\]](#page-31-3)):

port : (PortPrototype.name)

following name parts:

*[90003,](#page-11-8) [RS\\_MCR\\_90015\)](#page-12-2)*

ShortName: LockgCenSts1 recordElement 1: LockgSt recordElement 2: TrigSrc

Then we would have

or

Example:

or

data : {port}\_{dataInfo}\_{typeId}

data : {port}\_{dataInfo}(\_{typeId})0..1

port : {PortPrototypeBlueprint.name}

*nvData* within the data interface of the port.

data : LockgCenSts\_LockgCenSts\_LockgSt

data : LockgCenSts\_LockgCenSts\_TrigSrc

tions this name can be shortened.

depending which of the two sw signals you are interested in.

These rules and assumptions are documented in the following.

[\[TR\\_MCG\\_00020\]](#page-36-2) and [\[TR\\_MCG\\_00030\]](#page-36-3) can be applied.

{port} may refer to *PortPrototype* or *PortPrototypeBlueprint*, i.e.

In this chapter we deal with the {data} name part of data interfaces. The general

<span id="page-35-1"></span>**[TR\_MCG\_00005]** dFor {data} of data prototypes within data interfaces we have the

{dataInfo} refers to one data prototype in the role of a *dataElement*, a parameter or an

{typeId} depends on the type of the final data prototype.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_-](#page-11-8)*

Assume we have the port prototype LockgCenSts referencing *PortInterface* LockgCen-Sts with data element LockgCenSts with the following *ApplicationRecordDataType*:

The {data} name part is often quite long, contains a lot of redundancy and does not always fulfill all the requirements. Depending on specific additional rules and assump-

Only one of the following four rules [\[TR\\_MCG\\_00010\]](#page-36-0), [\[TR\\_MCG\\_00015\]](#page-36-1),

36 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

including Automatic Generation

<span id="page-36-0"></span>**[TR\_MCG\_00010]** dIf the data element name is identical to the port name then the port prototype or port prototype blueprint name can be ignored within the display name of

data : {dataInfo}(\_{typeId})0..1c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8)*

<span id="page-36-1"></span>**[TR\_MCG\_00015]** dIf the data element name is identical to "Val" (for "Value") then the

dataInfo : ({parentData}\_)0..n{AutosarDataPrototype.name}c*[\(RS\\_-](#page-11-7)*

<span id="page-36-2"></span>**[TR\_MCG\_00020]** dIf the *PortInterface* contains exactly one data element then the

dataInfo : ({parentData}\_)0..n{AutosarDataPrototype.name}c*[\(RS\\_-](#page-11-7)*

2. the PortPrototype or PortPrototypeBlueprint name is a substring of the data ele-

data : {dataInfo}(\_{typeId})0..1c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8)*

Take the following examples for {port}\_{data} from Figure [6.5](#page-26-0) (with primitive data type):

37 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

*[MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90006,](#page-11-10) [RS\\_MCR\\_90011\)](#page-11-12)*

*[MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90006,](#page-11-10) [RS\\_MCR\\_90011\)](#page-11-12)*

1. the PortInterface contains more than one data element and

then the port name can be ignored in the display name. We have

data element name can be ignored within the display name.

data : {port}\_{dataInfo}(\_{typeId})0..1

data prototype name can be ignored within the display name.

data : {port}\_{dataInfo}(\_{typeId})0..1

the element. We have

with

with

*[RS\\_MCR\\_90006,](#page-11-10) [RS\\_MCR\\_90011\)](#page-11-12)*

In case of primitive types we have:

In case of complex types we have:

In case of primitive types we have:

In case of complex types we have:

<span id="page-36-3"></span>**[TR\_MCG\_00030]** dIf

ment name

Example 1:

*[RS\\_MCR\\_90006,](#page-11-10) [RS\\_MCR\\_90011\)](#page-11-12)*

data : {port}(\_{typeId})0..1

data : {port}(\_{typeId})0..1

including Automatic Generation

And finally the following example assuming the port interface has two data prototypes

Rules [\[TR\\_MCG\\_00010\]](#page-36-0), [\[TR\\_MCG\\_00015\]](#page-36-1), [\[TR\\_MCG\\_00020\]](#page-36-2) and

See above, our record example LockgCenSts would then lead to ([\[TR\\_MCG\\_00010\]](#page-36-0)):

To further increase the readability of display names the following modeling rules are

In this case it would improve readability to point out the mean/source as well as the physical or logical meaning of the AutosarDataPrototype and add an underscore before

38 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

EngN\_EngN EngNMax\_EngN

EngN\_Val

and the following example:

EngNMax and EngNMin:

[\[TR\\_MCG\\_00030\]](#page-36-3) then would lead to

data : LockgCenSts\_LockgSt

data : LockgCenSts\_TrigSrc

depending which of the two sw signals you are interested in.

<span id="page-37-0"></span>**9.1 Increase Readability of Display Names**

However, the generated name could also look like this:

Our examples from the previous chapter were very short, e.g.:

Similar rules can be added for data prototypes within complex data types.

EngN\_EngNMax

EngN or EngN EngNMax EngN EngNMax

Example 2:

recommended.

TrsmCluStTar

TrsmClu\_StTar

and may even be much longer.

EngN

it:

or

including Automatic Generation

To even improve readability more the physical or logical types should be written in small

<span id="page-38-4"></span>**[TR\_MCM\_70050]** dThere shall be a small and manageable list of physical and logical types for generating display names. This list is called the P/L-list.c*[\(RS\\_MCR\\_90782\)](#page-11-2)*

In chapter [REF] a proposal for such a P/L-List for the powertrain domain is presented.

<span id="page-38-2"></span>**[TR\_MCM\_70060]** dThe P/L-List is a subset of the keyword abbreviations from [\[1,](#page-10-0) AU-

However, not all physical types or actions of [\[1,](#page-10-0) AUTOSAR\_CP\_MOD\_AISpecification] are elements of the P/L-list; it would be too large. Also other keywords not belonging to the semantic field "Physical Type/Action" might be part of the P/L-list. For example no logical types are contained in the field "Physical type/Action" in the modeling guideline but these are very useful for distinguishing control flow and functional software signals.

<span id="page-38-5"></span>**[TR\_MCM\_70065]** dAssuming the P/L-list is not empty every *AutosarDataPrototype*

The P/L-list can be empty. Then there is no effect on display name generation and

<span id="page-38-0"></span>**[TR\_MCG\_00070]** dFor generating the display name only the first occurrence of a keyword out of the P/L-list within the port or data element name is relevant: an underscore is added before and the keyword is written in small letters. If there are both, port prototype name and data prototype name then the underscore between them is deleted.c

Assume we have {port}\_{*AutosarDataPrototype*.name} : EngN\_Max. Then rule

<span id="page-38-1"></span>**[TR\_MCG\_00080]** dIf a name starts with a keyword out of the P/L-list then no "\_" is added before the keyword from the P/L-list.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003\)](#page-11-8)*

Reason: Within the *FlatMap Identifiables* are used for the display name. For *Identifi-*

<span id="page-38-3"></span>**[TR\_MCM\_70070]** dA *PortPrototype* or *PortPrototypeBlueprint* name should not start with a keyword out of the P/L-list. I.e. it is recommended to first add a keyword of *Classification* "Mean-Environment-Device" or other semantic information to it.c*[\(RS\\_-](#page-11-1)*

The rules above lead to the following schema in syntax of name pattern language of

39 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

*ables* it is not allowed to start the name with "\_" or to contain "\_" [REF].

name should contain at least one keyword from the P/L-list.c*[\(RS\\_MCR\\_90782\)](#page-11-2)*

*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90011\)](#page-11-12)*

To be able to do so additional generating and modeling rules are necessary:

TOSAR\_CP\_MOD\_AISpecification].c*[\(RS\\_MCR\\_90011,](#page-11-12) [RS\\_MCR\\_90784\)](#page-12-0)*

letters:

TrsmClu\_stTar

modeling.

Example:

Eng\_nMax.

*[MCR\\_90781\)](#page-11-1)*

[REF]:

[\[TR\\_MCG\\_00070\]](#page-38-0) leads to

including Automatic Generation

display Name : ({part1)\_}0..1 ({physLog})0..1 {part2}(\_{typeId})0..1

physLog : {keyword from P/L-List, written in small letters}

typeId : { 'MP' | 'SC' | 'C' | 'T' | 'M' | 'CA' | 'Ax' }

<span id="page-39-0"></span>**9.2 VariableDataPrototypes in SenderReceiverInterfaces**

To distinguish between variables that are needed for inter-runnable exchange and variables that are only defined for measurement purposes, the following rule is defined:

<span id="page-39-2"></span>**[TR\_MCG\_00090]** dAdd a suffix "\_MP" for the display name of VariableDataPrototypes

data : {port}\_{dataInfo }\_MPc*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_-](#page-11-11)*

Whether a data prototype is a measurement point or not is specified within *SwImplPol-*

Assume the following software signal to be defined only for measurement purposes:

The type of a parameter is characterized by the category of its data type, e.g. MAP, CURVE [\[7\]](#page-10-7). An *AutosarDataPrototype* is in the role of a parameter if it is an *ApplicationCompositeElementDataPrototype* being part of a *ParameterDataPrototype* or it is

It increases readability if it can be seen at one glance whether it is a variable or a parameter. Thus the following rules are added to distinguish parameters from variables:

<span id="page-39-3"></span>**[TR\_MCG\_00310]** dAdd a suffix "\_C" for "constant" for the display name of a *Autosar-DataPrototype* in the role of a parameter being a single data point (Category of *Appli-*

40 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

<span id="page-39-1"></span>**9.3 ParameterDataPrototypes in ParameterInterface**

*cationDataType* equal to VALUE, STRING or BOOLEAN). We have

part1 : (({keyword}) 1..n ({index}) 0..n)1..n

The kinds of suffix allowed are described in the following.

part2 : ({keyword} | {index} | '\_')0..n

that are measurement points. We have

With rule [\[TR\\_MCG\\_00090\]](#page-39-2) we then have

a *ParameterDataPrototype* itself.

*[MCR\\_90009,](#page-11-11) [RS\\_MCR\\_90011\)](#page-11-12)*

*icy* of *SwDataDefProps*.

Example:

TrsmClu\_stTar

TrsmClu\_stTar\_MP

with

including Automatic Generation

data : {port}\_{dataInfo}\_Cc*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_-](#page-11-11)*

<span id="page-40-0"></span>**[TR\_MCG\_00320]** dAdd a suffix "\_T" for "table" or "curve" for the display name of a *AutosarDataPrototype* in the role of a parameter being a set of data points with one axis (dependency) (Category of *ApplicationDataType* equal to CURVE). We have

data : {port}\_{dataInfo}\_Tc*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_-](#page-11-11)*

<span id="page-40-1"></span>**[TR\_MCG\_00330]** dAdd a suffix "\_M" for "map", i.e. a *AutosarDataPrototype* in the role of a parameter with a two dimensional set of data points with two axes (dependencies)

data : {port}\_{dataInfo}\_Mc*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_-](#page-11-11)*

<span id="page-40-2"></span>**[TR\_MCG\_00340]** dAdd a suffix "\_CA" for "array of calibration parameters" for the display name of a *AutosarDataPrototype* in the role of a parameter of type ApplicationArrayDataType with type of *ApplicationArrayElements* of Category CURVE or VAL\_BLK.

data : {port}\_{dataInfo}\_CAc*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_-](#page-11-11)*

<span id="page-40-3"></span>**[TR\_MCG\_00350]** dAdd a suffix "\_Ax" for "axis" for the display name of a *AutosarDataPrototype* in the role of a parameter with axis elements (Category COM\_AXIS and

data : {port}\_{dataInfo}\_Axc*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_-](#page-11-11)*

For the other categories of *ParameterDataPrototypes* additional suffixes should be

would lead to (assuming CtryNrCod is a parameter of Category VALUE, "Nr" is part of

41 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

(Category of *ApplicationDataType* equal to MAP). We have

*[MCR\\_90009,](#page-11-11) [RS\\_MCR\\_90011\)](#page-11-12)*

*[MCR\\_90009,](#page-11-11) [RS\\_MCR\\_90011\)](#page-11-12)*

*[MCR\\_90009,](#page-11-11) [RS\\_MCR\\_90011\)](#page-11-12)*

*[MCR\\_90009,](#page-11-11) [RS\\_MCR\\_90011\)](#page-11-12)*

*[MCR\\_90009,](#page-11-11) [RS\\_MCR\\_90011\)](#page-11-12)*

the P/L-list and applying rule [\[TR\\_MCG\\_00310\]](#page-39-3)):

RES\_AXIS). We have

We have

added.

Example:

CtryNrCod

Ctry\_nrCod\_C

including Automatic Generation

<span id="page-41-0"></span>**10 Data Prototypes in ClientServerInterfaces**

data : {port}\_{operationInfo}\_{typeId}

port : {PortPrototypeBlueprint.name}

data : {port}\_{operationInfo}(\_{typeId})0..1

<span id="page-41-1"></span>**10.1 Data Prototypes within InternalBehavior**

{port} may refer to *PortPrototype* or *PortPrototypeBlueprint*, i.e.

operationInfo: {ClientServerOperation.name}\_{dataInfo}

with {dataInfo} being the data prototype information of one of the arguments of the

{typeId} depends on the type of the final data prototype.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_-](#page-11-8)*

In this chapter we deal with the {data} name part of *AutosarDataPrototypes* within

42 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

schema is:

or

*[90003\)](#page-11-8)*

*InternalBehavior*.

For *InterhalBehavior* we have:

For *SwcInternalBehavior* we have:

• *arTypedPerInstanceMemory*

• *explicitInterRunnableVariable*

• *implicitInterRunnableVariable*

• *perInstanceParameter*

For *BswInternalBehavior* we have:

• *sharedParameter*

• *constantMemory*

• *staticMemory*

the following name parts:

For {operationInfo} we have

port : (PortPrototype.name)

operation (*ArgumentDataPrototype*).

In this chapter we deal with the {data} name part of client server interfaces. The general

<span id="page-41-2"></span>**[TR\_MCG\_00360]** dFor {data} of data prototypes within client server interfaces we have

including Automatic Generation

• *perInstanceParameter*

data : {swcInternalBehavior}\_{dataInfo}\_{typeId}

be considered. Only atomic components do have an internal behavior.

data : {swcInternalBehavior}\_{dataInfo}(\_{typeId})0..1

swcInternalBehavior : {{SwcInternalBehavior.name} | Int}

*stanceParameter*, a *sharedParameter*, a *constantMemory* or a *staticMemory*.

It is assumed that the internal behavior is not reused within different *SwComponent-Types* or *BswModuleDescriptions*, i.e. it is assumed that there is at most one *SwComponentType* per *SwcInternalBehavior* and one *BswModuleDescription* per *BswBehav-*

*SwcInternalBehavior* defines the name space for internal data prototypes similar to the port prototype for the requested or provided data prototypes. Therefore it also has to

<span id="page-42-0"></span>**[TR\_MCG\_00033]** dFor {data} of data prototypes within *InternalBehavior* we have the

"Int" is the abbreviation for "Internal". No *PortPrototype* of the component shall have a name identical to "Int". Otherwise the name of the *SwcInternalBehavior* shall be used

{dataInfo} refers to one *AutosarDataPrototype* in the role of an *arTypedPerInstance-Memory*, an *explicitInterRunnableVariable*, an *implicitInterRunnableVariable*, a *perIn-*

{typeId} depends on the type of the final data prototype.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_-](#page-11-8)*

<span id="page-42-1"></span>**[TR\_MCA\_80034]** dNo *PortPrototype* of a component shall have a name identical to "Int". "Int" is reserved as abbreviation of the internal behavior.c*[\(RS\\_MCR\\_90015\)](#page-12-2)*

43 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

The general schema is:

following name parts:

to make name unique.

*ior*.

with

*[90003\)](#page-11-8)*

including Automatic Generation

In this chapter we deal with the name space identifier {nameSpace}. The general schema for the name space for *ARElements* ({element}) is (see [\[TR\\_MCG\\_00785\]](#page-31-2))

The general schema of the name space for prototypes ({prototype}) is (see

Details on the name space concept of AUTOSAR can be found in [\[10\]](#page-10-10). Virtual name

Some prototype elements like *SwComponentPrototypes* are element of a different name space, for *SwComponentPrototypes* it is the *SwComponentType*. For those the {componentHierarchy} is more important than the *ARPackage* the component type is part of. But for *ARElements* like *PortPrototypeBlueprints*, *Units*, *System* etc. the

<span id="page-43-1"></span>**[TR\_MCM\_70030]** dAn arbitrary abbreviation for the {nameSpace} may be defined for

<span id="page-43-3"></span>**[TR\_MCM\_70040]** dFor elements within the predefined *ARPackage* "AUTOSAR" the abbreviation "AR" should be used as part of the {nameSpace}.c*[\(RS\\_MCR\\_90001,](#page-11-13)*

<span id="page-43-2"></span>**[TR\_MCG\_00035]** dPackage paths within generated display names should be short-

As explained in chapter [6.6](#page-23-1) *AliasNameAssignments* can be used to formally specify

Please note too that the short label was chosen as "AR\_Types" and not "Types" or "hugo": This is because [\[TR\\_MCM\\_70040\]](#page-43-3) to have a name space for AUTOSAR dis-

44 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

nameSpace : ({ARPackage.name}/)1..n\_{System.name}

In the following some rules are given how to deal with the {nameSpace}.

ened by using defined abbreviations.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003\)](#page-11-8)*

the elements within an *ARPackage*.c*[\(RS\\_MCR\\_90006\)](#page-11-10)*

Assume we define the following abbreviations for the paths

AUTOSAR/SwComponentTypes -> AR\_Types

Then rule [\[TR\\_MCG\\_00035\]](#page-43-2) would lead to

instead of AUTOSAR\_SwComponentTypes

<span id="page-43-0"></span>**11 Name Space**

[\[TR\\_MCG\\_00786\]](#page-31-3)):

spaces are defined in chapter [6.6.](#page-23-1)

{nameSpace} is very important.

*[RS\\_MCR\\_90006\)](#page-11-10)*

Example:

such abbreviations for paths.

nameSpace : AR\_Types

play names still should be fulfilled.

Every element is part of an *ARPackage*.

nameSpace : ({ARPackage.name}/)1..n

including Automatic Generation

<span id="page-44-1"></span>**[TR\_MCG\_00120]** dIf an *ARPackage* belongs to a virtual name space for the element class then the package name can be ignored in the display name of this element. Only the name of the *ARPackage* defining the virtual name space and the {nameSpace} of this *ARPackage* itself are to be considered.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8)*

/AUTOSAR/AISpecification/PortPrototypesBlueprints\_Blueprint/

element : {portBlueprint} : AUTOSAR\_{data}

portBlueprint : AUTOSAR\_AISpecification\_{data}

AUTOSAR is the {nameSpace} of *ARPackage AISpecification*.

prototype : {componentHierarchy}\_{data}

*[MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90006,](#page-11-10) [RS\\_MCR\\_90011\)](#page-11-12)*

/AUTOSAR/ currently defines a virtual name space for all port prototypes blueprints. Therefore with [\[TR\\_MCG\\_00120\]](#page-44-1) the display name of a blueprint can be shortened to

With [\[TR\\_MCG\\_00035\]](#page-43-2) and [\[TR\\_MCM\\_70040\]](#page-43-3) the name can further be shortened to

If we could not ensure uniqueness for /AUTOSAR/ then we could only say that /AU-TOSAR/AISpecification defines a virtual name space for all port prototypes blueprints. Therefore with [\[TR\\_MCG\\_00120\]](#page-44-1) the display name of a blueprint can only be short-

<span id="page-44-0"></span>**[TR\_MCA\_80710]** dAssumption: There is only one *System* relevant for display name

This assumption is typically fulfilled because there is no need to have display names consistent over different systems: a *FlatMap* always covers only one system or one

<span id="page-44-2"></span>**[TR\_MCG\_00713]** dIf there is only one system the {nameSpace}, i.e. the names of the *ARPackages* as well as the system name, can be ignored in the display name of a

Reason: the starting point is the *RootSwCompositionPrototype* for the System.c*[\(RS\\_-](#page-11-7)*

In rule [\[TR\\_MCG\\_00713\]](#page-44-2) assumption [\[TR\\_MCA\\_80710\]](#page-44-0) is assumed to be fulfilled:

If there is a *FlatMap* defining a unique name for a *System* also this name can be used

45 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

*[RS\\_MCR\\_90006,](#page-11-10) [RS\\_MCR\\_90011\)](#page-11-12)*

generation.c*[\(RS\\_MCR\\_90006\)](#page-11-10)*

ECU but in different variations.

prototype element. We have

there is only one system.

for {nameSpace}.

Example:

AR\_{data}

ened to

In

including Automatic Generation

<span id="page-45-0"></span>**[TR\_MCG\_00770]** dThe display names specified in a *FlatMap* for *System* can be used for specifying the {nameSpace} name part of the display name of a sw signal. General

46 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

nameSpace : {systemDescriptor}c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003\)](#page-11-8)*

rule:

including Automatic Generation

Even constants values already evaluated at compile time can be visible ("*readOnly*") within a MCD system. For system constants (element : {systemconst}) the general

<span id="page-46-1"></span>**[TR\_MCG\_00510]** dAdd a suffix "\_SC" for "software configuration" for the display name

data : {SwSystemconst.name}\_SCc*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_-](#page-11-11)*

<span id="page-46-3"></span>**[TR\_MCG\_00520]** dFor a display name of a *SwSystemconst* use only capital letters.c

Please note: [\[TR\\_MCG\\_00070\]](#page-38-0) does not hold for system constants. This is because system constants typically do not contain physical or logical information but represent

<span id="page-46-4"></span>**[TR\_MCA\_80530]** dAssumption: There is exactly one virtual name space sw for sys-

<span id="page-46-2"></span>**[TR\_MCG\_00512]** dIf there is only one system and exactly one virtual name space for

systemconst : {SwSystemconst.name}\_SCc*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_-](#page-11-8)*

In rule [\[TR\\_MCG\\_00512\]](#page-46-2) assumption [\[TR\\_MCA\\_80530\]](#page-46-4) and [\[TR\\_MCA\\_80710\]](#page-44-0) are

would lead to (applying [\[TR\\_MCG\\_00510\]](#page-46-1), [\[TR\\_MCG\\_00520\]](#page-46-3); assuming uniqueness

47 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

of names ([\[TR\\_MCA\\_80530\]](#page-46-4)); even assuming "Nr" is part of the P/L-list):

systemconst : {nameSpace}\_{SwSystemconst.name}\_{typeId}

<span id="page-46-0"></span>**12 SwSystemconsts**

of a *SwSystemconst*. We have

with

*[90003\)](#page-11-8)*

Example:

ENGNRCYL\_SC

*[MCR\\_90009\)](#page-11-11)*

a feature or functionality.

*SwSystemconsts* we have

assumed to be fulfilled.

tem constants.c*[\(RS\\_MCR\\_90006\)](#page-11-10)*

/OEM1/SwSystemconsts/EngNrCyl

schema is defined as follows (see [\[TR\\_MCG\\_00785\]](#page-31-2)):

*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90009\)](#page-11-11)*

systemconst : {nameSpace}\_{data}

including Automatic Generation

<span id="page-47-0"></span>**13 PortPrototypeBlueprints**

portBlueprint : {nameSpace}\_{data}

nameSpace : ({ARPackage.name}\_)1..n

portBlueprint : {nameSpace}\_ {data}

The corresponding path of a port prototype blueprint is

({ARPackage.name}/)1..n{PortPrototypeBlueprint.name}

AUTOSAR/PortPrototypeBlueprints\_Blueprint/EngN/EngN

AUTOSAR\_PortPrototypeBlueprints\_Blueprint\_EngN\_EngN

(see [\[TR\\_MCG\\_00785\]](#page-31-2)):

data : {port}\_{dataInfo}

*[RS\\_MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90015\)](#page-12-2)*

The port interface names are ignored.

instance pb-path would be

rules can be found in chapter [7.](#page-31-0)

Virtual name spaces are defined in chapter [6.6.](#page-23-1)

Example (continue Figure [6.2](#page-17-1) and Figure [6.3](#page-19-0) in chapter [6.2\)](#page-16-0):

ing would be

with

schema

In this chapter we deal with unique names for port prototype blueprints. Since *PortPrototypeBlueprints* are *ARElements* ({element} : {portBlueprint}) the general schema is

{typeId} is not relevant for port prototype blueprints because they cannot be measured or calibrated themselves but may serve only as part of display names of sw signals.

<span id="page-47-1"></span>**[TR\_MCG\_00788]** dFor port prototype blueprints the following basic display name

is used for generating the display name of a single data element.c*[\(RS\\_MCR\\_90002,](#page-11-7)*

For the data prototype EngN in example in Figure 3 in chapter [REF] the complete

and the generated display name according to [\[TR\\_MCG\\_00788\]](#page-47-1) without any shorten-

This name is quite long, contains a lot of redundancy and does not fulfill all the requirements. Depending on specific additional rules and assumptions this name can be shortened. The rules for the port and data prototypes can be found in chapter [8.](#page-33-0) The rules for shortening the name space identifier can be found in chapter [11.](#page-43-0) The overall

In the following we will make some assumptions about virtual name spaces. If these assumptions are fulfilled in a system then the display names can be further shortened.

48 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

including Automatic Generation

Assume the *ARPackages* "AUTOSAR" and "OEM1" define a virtual name space for port prototype blueprints. Within this virtual name space the port prototype blueprint names are unique. Given this additional information the generated display name for

If there is only one virtual name space ([\[TR\\_MCA\\_80030\]](#page-48-3)) covering the packages "AU-

Port prototype blueprint names are unique within a given package, no additional assumption w.r.t. uniqueness of port prototype blueprint names within a given *ARPack-*

For being able to apply [\[TR\\_MCG\\_00120\]](#page-44-1) (see chapter [11\)](#page-43-0) the following assumption

<span id="page-48-2"></span>**[TR\_MCA\_80020]** dAssumption: Each Top-Level *ARPackages* defines a virtual name

The following rule is subsumed in rule [\[TR\\_MCG\\_00120\]](#page-44-1) and thus does not define

<span id="page-48-0"></span>**[TR\_MCG\_00040]** dOnly packages explicitly defining virtual name spaces for port prototype blueprints within a product or product family shall be considered in the display

With rule [\[TR\\_MCG\\_00040\]](#page-48-0) and [\[TR\\_MCM\\_70040\]](#page-43-3) and assumption [\[TR\\_MCA\\_80020\]](#page-48-2)

<span id="page-48-3"></span>**[TR\_MCA\_80030]** dAssumption: There is exactly one virtual name space for port pro-

<span id="page-48-1"></span>**[TR\_MCG\_00045]** dIf there is only one virtual name space for port prototype blueprints the {nameSpace}, i.e. all *ARPackage* names, can be completely ignored in the display

portBlueprint : {data}c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_MCR\\_-](#page-11-10)*

49 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

In [\[TR\\_MCG\\_00045\]](#page-48-1) assumption [\[TR\\_MCA\\_80030\]](#page-48-3) is assumed to be fulfilled.

data prototype "EngN" will be ([\[TR\\_MCM\\_70040\]](#page-43-3), [\[TR\\_MCG\\_00120\]](#page-44-1)):

In the following we will express these assumptions and rules formally:

TOSAR" and "OEM1" the name can even be reduced to

should be fulfilled for port prototype blueprints:

name.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003\)](#page-11-8)*

totype blueprints.c*[\(RS\\_MCR\\_90006\)](#page-11-10)*

space for port prototype blueprints.c*[\(RS\\_MCR\\_90006\)](#page-11-10)*

anything new. For better understandability it is stated explicitly.

AR\_PortPrototypeBlueprints\_Blueprint\_EngNMax

AR\_EngN

EngN

*age* is needed.

Example:

could be shortened to

AR\_EngNMax

name. We have

Example:

*[90006,](#page-11-10) [RS\\_MCR\\_90011\)](#page-11-12)*

including Automatic Generation

With rule [\[TR\\_MCG\\_00045\]](#page-48-1) and assumption [\[TR\\_MCA\\_80030\]](#page-48-3)

50 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

AR\_EngNMax

EngNMax

could be further shortened to

including Automatic Generation

In this chapter we deal with the component hierarchy {componentHierarchy}. The {com-

Component hierarchies are relevant for sw signals because they are always instantiated in the context of a *SwComponentPrototype*. They are not relevant for port proto-

In rule [\[TR\\_MCG\\_00706\]](#page-50-2) assumption [\[TR\\_MCA\\_80710\]](#page-44-0) (see chapter [11\)](#page-43-0) is assumed

<span id="page-50-2"></span>**[TR\_MCG\_00706]** dIf there is only one System relevant then the {componentHierarchy}

componentHierarchy : {RootSwCompositionPrototype.name}c*[\(RS\\_-](#page-11-7)*

For being able to apply [\[TR\\_MCG\\_00120\]](#page-44-1) (see chapter [11\)](#page-43-0) one of the following as-

<span id="page-50-4"></span>**[TR\_MCA\_80715]** dAssumption: Sw component prototype names are unique within a given *ARPackage*, i.e. this *ARPackage* defines a virtual name space for *SwCompo-*

<span id="page-50-5"></span>**[TR\_MCA\_80720]** dAssumption: Each Top-Level *ARPackage* defines a separate virtual name space for sw component prototypes.c*[\(RS\\_MCR\\_90006,](#page-11-10) [RS\\_MCR\\_90008\)](#page-11-6)*

<span id="page-50-3"></span>**[TR\_MCG\_00740]** dIf an *ARPackage* defines a virtual name space for *SwComponent-Prototypes* then the parent sw component prototype names of the sw component prototypes defined within this package can be ignored in the display name of the sw signal or the sw component prototype, resp. - except for the first one and the ones that have the same *SwComponentType*, i.e. that are multiple instances of the same *SwComponentType*.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90006,](#page-11-10) [RS\\_MCR\\_90011\)](#page-11-12)*

In rule [\[TR\\_MCG\\_00740\]](#page-50-3) assumption [\[TR\\_MCA\\_80715\]](#page-50-4) is assumed to be fulfilled.

51 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

ponentHierarchy} is relevant for prototypes ({prototype}). The general schema is:

componentHierarchy : {RootSwCompositionPrototype.name}

type blueprints and other first class elements of an *ARPackage*.

componentHierarchy : {SwComponentPrototype.name}

sumptions should be fulfilled for sw component prototypes:

<span id="page-50-1"></span>**[TR\_MCG\_00705]** dThe {componentHierarchy} is defined as follows:

componentHierarchy : {RootSwCompositionPrototype.name}

<span id="page-50-0"></span>**14 ComponentHierarchy**

(\_{SwComponentPrototype.name})0..n

(\_{SwComponentPrototype.name})0..n

(\_{SwComponentPrototype.name})0..n

*[MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003\)](#page-11-8)*

Similar to [\[TR\\_MCA\\_80020\]](#page-48-2) we have:

*nentPrototypes*.c*[\(RS\\_MCR\\_90006\)](#page-11-10)*

c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003\)](#page-11-8)*

to be fulfilled: there is only one system.

is defined as follows:

or

including Automatic Generation

The first sw component prototype name is necessary because it cannot be excluded that there are sw component prototypes with the same name in different packages.

<span id="page-51-1"></span>**[TR\_MCA\_80730]** dAssumption: There is exactly one virtual name space for sw com-

<span id="page-51-0"></span>**[TR\_MCG\_00750]** dIf there is only one virtual name space for all sw component prototypes then the parent component names can be ignored in the display name except the ones that have the same *SwComponentType*, i.e. that are multiple instances of the same *SwComponentType*.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90006,](#page-11-10)*

Generation rule [\[TR\\_MCG\\_00750\]](#page-51-0) shortens the display name. However, strange names might be the result. So they should be checked and if necessary changed

<span id="page-51-2"></span>**Figure 14.1: Example with Multiple Instantiation - Coordinator Wheels**

For *SwComponentType* Wheel we have two instances: WheelLeft and WheelRight.

52 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

In [\[TR\\_MCG\\_00750\]](#page-51-0) assumption [\[TR\\_MCA\\_80730\]](#page-51-1) is assumed to be fulfilled.

ponent prototypes.c*[\(RS\\_MCR\\_90006,](#page-11-10) [RS\\_MCR\\_90008\)](#page-11-6)*

*[RS\\_MCR\\_90011\)](#page-11-12)*

Example (see Figure [14.1\)](#page-51-2):

manually.

including Automatic Generation

For Coordinator we have the following paths:

and

"Coordinator".

and

and

Pt\_Coordinator Veh\_Coordinator

Pt\_Coordinator Veh\_Coordinator

/OEM1/Systems/System/TopLvl/Pt/Coordinator

/OEM1/Systems/System/TopLvl/Veh/Coordinator

nent prototype hierarchies ({componentHierarchy}):

Veh\_Body\_WheelLeft\_Coordinator

Veh\_Body\_WheelRight\_Coordinator

With rule [\[TR\\_MCG\\_00740\]](#page-50-3) we have:

Veh\_WheelLeft\_Coordinator

Veh\_WheelRight\_Coordinator

/OEM1/Systems/System/TopLvl/Veh/Body/WheelLeft/Coordinator /OEM1/Systems/System/TopLvl/Veh/Body/WheelRight/Coordinator

space for sw component prototypes, i.e. [\[TR\\_MCA\\_80730\]](#page-51-1) is not fulfilled .

We have only one system, so [\[TR\\_MCA\\_80710\]](#page-44-0) is fulfilled and [\[TR\\_MCG\\_00713\]](#page-44-2) can be applied. Every top-level package defines a virtual name space for *SwComponent-Prototypes*, i.e. [\[TR\\_MCA\\_80720\]](#page-50-5) is fulfilled. However, there is no global virtual name

Assume we want to create display names for all sw component prototypes with name

With rule [\[TR\\_MCG\\_00706\]](#page-50-2) we would have the following display names for sw compo-

53 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

including Automatic Generation

<span id="page-53-0"></span>**15 SwComponentPrototypes**

{nameSpace}\_{componentHierarchy}\_{data}

{nameSpace}\_{RootSwCompositionPrototype.name}

type blueprints and other first class elements of an *ARPackage* ({element}).

component :

component :

component :

schema

we have

component :

is used for generating the display names.

*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003\)](#page-11-8)*

The corresponding path of a component is

({ARPackage.name}/)1..n{System.name}/ {RootSwCompositionPrototype.name}/ ({SwComponentPrototype.name}/)0..n ({SwComponentPrototype.name})0..1

or

In this chapter we deal with the display name of a single *SwComponentPrototype*. The

{data} corresponds to the name of the sw component prototype or root composition. I.e. the last component prototype is not part of the {componentHierarchy}. We have

{nameSpace}\_{componentHierarchy}\_{SwComponentPrototype.name}

Component hierarchies are relevant for sw signals because they are always instantiated in the context of a *SwComponentPrototype*. They are not relevant for port proto-

<span id="page-53-1"></span>**[TR\_MCG\_00610]** dFor sw component prototypes the following basic display name

{nameSpace}\_{componentHierarchy}\_{SwComponentPrototype.name}

In case the *SwComponentPrototype* corresponds to the *RootSwCompositionPrototype*

54 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

component : {nameSpace}\_{RootSwCompositionPrototype.name}c

general schema for sw component prototypes (prototype : {component}) is

including Automatic Generation

<span id="page-54-0"></span>**16 Unique SW-Signal Display Names**

data : {port}\_{dataInfo}\_{typeId}

*[90003,](#page-11-8) [RS\\_MCR\\_90015,](#page-12-2) [RS\\_MCR\\_90016\)](#page-12-3)*

({ARPackage.name}/)1..n{System.name}/ {RootSwCompositionPrototype.name}/

({AutosarDataPrototype.name})1..n

The instance cp-path of a sw signal is

Example: (see Figure [16.1](#page-55-1) ExtrLi)

Several systems to be considered.

SwComponentType: ExtrLiAdpr

Given the instance [cp-path](#page-9-1)

display name schema

AdprFrntRi

[\[TR\\_MCG\\_00787\]](#page-54-1) is derived from [\[TR\\_MCG\\_00001\]](#page-31-5):

considered the following display name schema for a sw signal

swSignal : {nameSpace}\_{componentHierarchy}\_{data}

with

The general schema for sw signals looks like this ((prototype) : {swSignal}):

<span id="page-54-1"></span>**[TR\_MCG\_00787]** dFor multiple instantiation and in case several systems have to be

is used for generating the display names of sw signals.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_-](#page-11-8)*

*SwComponentPrototypes* referencing Type ExtrLiAdpr: ExtrLiAdprFrntLe and ExtrLi-

OEM1/Systems/System/TopLvl/ExtrLiAdprFrntRi/ActvnOfIndcFrntRi/Cmd

this would lead to the following display name with rule [\[TR\\_MCG\\_00787\]](#page-54-1):

[\[TR\\_MCA\\_80710\]](#page-44-0) is assumed to be fulfilled: there is only one system..

swSignal : {componentHierarchy}\_{data}

is used for generating the display name of a sw signal

face names are ignored.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003\)](#page-11-8)*

OEM1\_Systems\_System\_ ExtrLiAdprFrntRi\_ActvnOfIndcFrntRi\_Cmd

The following rule is derived from [\[TR\\_MCG\\_00713\]](#page-44-2). Additionally assumption

<span id="page-54-2"></span>**[TR\_MCG\_00716]** dFor multiple instantiation for a single system the following basic

The {nameSpace}, the sw component type names, the package names and port inter-

55 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

({SwComponentPrototype.name}/)0..n{PortPrototype.name}/

swSignal : {nameSpace}\_{componentHierarchy}\_{data}

including Automatic Generation

In rule [\[TR\\_MCG\\_00716\]](#page-54-2) assumption [: there is only one system.] is assumed to be

*SwComponentPrototypes* referencing Type ExtrLiAdpr: ExtrLiAdprFrntLe and ExtrLi-

OEM1/Systems/System/TopLvl/ExtrLiAdprFrntRi/ActvnOfIndcFrntRi/Cmd

Since there has to be a FlatMap for the ECU-Extract specifying unique names for component prototypes the rules in chapter [16](#page-54-0) can be applied to generate these unique component prototype names. Rule [\[TR\\_MCG\\_00760\]](#page-55-0) can substitute rule

<span id="page-55-0"></span>**[TR\_MCG\_00760]** dThe unique component prototype names specified in a *FlatMap* can be used for specifying part of the display name of a sw signal. General Rule:

swSignal : {componentDescriptor}\_{data}c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_-](#page-11-8)*

<span id="page-55-1"></span>**Figure 16.1: Example ExtrLi with Multiple Instantiation**

56 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

this would lead to the following display name applying [\[TR\\_MCG\\_00716\]](#page-54-2):

And after applying [\[TR\\_MCG\\_00020\]](#page-36-2), chapter [11,](#page-43-0) we would have

ExtrLiAdprFrntRi\_ActvnOfIndcFrntRi\_Cmd

ExtrLiAdprFrntRi\_ActvnOfIndcFrntRi

fulfilled.

AdprFrntRi

[\[TR\\_MCG\\_00787\]](#page-54-1).

*[MCR\\_90003\)](#page-11-8)*

**Example**: (see Figure [16.1](#page-55-1) ExtrLi)

Assumption: only one System

SwComponentType: ExtrLiAdpr

Given the instance [cp-path](#page-9-1)

including Automatic Generation

Assume we have the following FlatMap defining names for sw component prototypes:

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/OEM1/

**<TARGET-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/OEM1/SwComponentTypes/

with rule [\[TR\\_MCG\\_00760\]](#page-55-0) and [\[TR\\_MCG\\_00020\]](#page-36-2) and I1 being the unique short name

<span id="page-56-0"></span>**[TR\_MCA\_80789]** dAssumption: There is exactly one virtual name space for port pro-

<span id="page-56-1"></span>**[TR\_MCG\_00752]** dIf there is only one virtual name space for port prototypes and the sw component types are only instantiated once then the component prototype names (the {componentHierarchy}) and the {nameSpace} can be ignored in the display name

swSignal : {data}c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003,](#page-11-8) [RS\\_MCR\\_90006,](#page-11-10)*

If the port prototypes are based on port prototype blueprints the following rule holds:

<span id="page-56-2"></span>**[TR\_MCG\_00780]** dThe display names specified in a *FlatMap* for the data elements within port prototype blueprints can be used for specifying the display name of a sw

It has to be ensured that the display names of signals not derived from blueprints or for signals no flatmap with display names is available are different from those already normalized in the flatmaps for the blueprints.c*[\(RS\\_MCR\\_90002,](#page-11-7) [RS\\_MCR\\_90003\)](#page-11-8)*

57 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

Systems/System/TopLvl**</CONTEXT-ELEMENT-REF>**

TopLvl/ExtrLiAdprFrntRi**</TARGET-REF>**

TopLvl\_ExtrLiAdprFrntRi\_ActvnOfIndcFrntRi\_Cmd

defined in the FlatMap for TopLvl\_ExtrLiAdprFrntRi we have:

Similar to [\[TR\\_MCG\\_00045\]](#page-48-1) we have the following rule:

Example (Figure [16.1](#page-55-1) ExtrLi):

**<SHORT-NAME>**ARMap**</SHORT-NAME>**

**<FLAT-INSTANCE-DESCRIPTOR> <SHORT-NAME>**I1**</SHORT-NAME> <UPSTREAM-REFERENCE-IREF>**

**</UPSTREAM-REFERENCE-IREF> </FLAT-INSTANCE-DESCRIPTOR>**

**<FLAT-MAP>**

**<INSTANCES>**

**</INSTANCES> </FLAT-MAP>**

I1\_ActvnOfIndcFrntRi

totypes.c*[\(RS\\_MCR\\_90006\)](#page-11-10)*

of a sw signal. We simply have:

signal derived from this blueprint:

swSignal : {portBlueprintDescriptor}

*[RS\\_MCR\\_90011\)](#page-11-12)*

Instead of

including Automatic Generation

The {componentHierarchy} can be ignored because there is no multiple instantiation. The {nameSpace} can be ignored because it is already contained in the blueprint de-

58 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

scriptor name.

including Automatic Generation

<span id="page-58-0"></span>**A Appendix: Keywords Phys/Log (P/L-List) for**

The following table defines a P/L-list for the Powertrain Domain and can be used as

The keyword abbreviations are defined as a view of the standardized keyword set of

The corresponding .arxml file containing the P/L-List is found as part of [\[1\]](#page-10-0) and is called

**Table A.1: Keywords Phys/Log (P/L-List) for Powertrain Domain**

59 of 59 Document ID 537: AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

"AUTOSAR\_MOD\_AISpecification\_Collection\_AIMC\_Keyword\_Blueprint.arxml".

**Powertrain Domain**

input for the rules described in chapter [9.1.](#page-37-0)

**Keyword Abbreviation Description** A acceleration Adr address Ag angle Ar area Cntr counter Fac factor

Frq frequency I electric current

N (rotational) speed

Idx index

Nr number P pressure Posn position Pwr power R resistance Rat ratio, duty cycle St / Sts state, status T temperature Ti time, duration Tq torque U voltage V velocity Vol volume W work

Flg flag, bit, boolean, binary signal

AUTOSAR called "PL\_List".

including Automatic Generation