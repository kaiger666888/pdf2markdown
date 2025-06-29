**Document Title** Standardization Template

**Document Change History**

• editorial changes

items

items

— AUTOSAR CONFIDENTIAL —

• extend Blueprintables • update specification levels

document structure

Exchange Points

• editorial changes

specification items

specification items

AUTOSAR classes

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

• convert constraints in specification

• introduction of platform based

• introduction of Profiles for Data

• introduction of LifeCycleState for constraint and specification items

• introduction of Blueprint Policy • include safety extension relevant

• extension of acceptance test items

• editorial changes including tagged

• editorial changes including tagged

• extension of blueprinting to further

• update content of specification levels

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 535

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

1 of 250

• editorial changes including tagged

• extension of blueprinting to further AUTOSAR classes (e.g. build action

• introduction of life cycle support

• refinement of traceability support

• improvement of document

specification items

manifest)

traceability

Administration Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 250

Administration

3 of 250

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

4 of 250

writing from the publisher.

**Table of Contents**

5 of 250

[1 Introduction](#page-10-0) 11

[2 Support for Traceability](#page-19-0) 20

[3 Life Cycle of AUTOSAR Definitions](#page-32-0) 33

[4 The Principles of Blueprints](#page-36-0) 37

[4.4 Applicable patterns to define names when deriving objects from](#page-55-0)

[4.5 Applicable patterns to define blueprints expressions when deriving ob-](#page-59-0)

[4.1 Abstract pattern for Blueprints](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [4.2 Mapping of Blueprints to blueprinted Elements](#page-46-0) . . . . . . . . . . . . . . 47 [4.3 General Rules for Compliance of blueprint and blueprinted element](#page-47-0) . . 48

[blueprints](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56

[jects from blueprints](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60

[4.6 Ecu Configuration Parameters and Blueprints](#page-61-0) . . . . . . . . . . . . . . 62

[5.1 Blueprinting AccessControl](#page-61-2) . . . . . . . . . . . . . . . . . . . . . . . . 62 [5.2 Blueprinting AliasNameSet](#page-61-3) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [5.3 Blueprinting ApplicationDataType](#page-61-4) . . . . . . . . . . . . . . . . . . . . . 62 [5.4 Blueprinting ARPackage](#page-61-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [5.5 Blueprinting BswModuleDescription](#page-62-0) . . . . . . . . . . . . . . . . . . . . 63 [5.6 Blueprinting BswModuleEntry](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . 63 [5.7 Blueprinting BswEntryRelationshipSet](#page-63-0) . . . . . . . . . . . . . . . . . . 64 [5.8 Blueprinting BuildActionManifest](#page-64-0) . . . . . . . . . . . . . . . . . . . . . 65 [5.9 Blueprinting CompuMethod](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . 65 [5.10 Blueprinting ConsistencyNeeds](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . 66 [5.11 Blueprinting DataConstr](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [5.12 Blueprinting DataTypeMappingSet](#page-68-1) . . . . . . . . . . . . . . . . . . . . 69 [5.13 Blueprinting EcucDefinitionCollection](#page-68-2) . . . . . . . . . . . . . . . . . . . 69 [5.14 Blueprinting EcucModuleDef](#page-68-3) . . . . . . . . . . . . . . . . . . . . . . . . 69 [5.15 Blueprinting FlatMap](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [5.16 Blueprinting ImplementationDataType](#page-69-1) . . . . . . . . . . . . . . . . . . 70 [5.17 Blueprinting KeywordSet](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [5.18 Blueprinting LifeCycleStateDefinitionGroups and LifeCycleStates](#page-69-3) . . . 70 [5.19 Blueprinting ModeDeclarationGroup](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [5.20 Blueprinting PortPrototype](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . 71 [5.21 Blueprinting PortInterface](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . 76 [5.22 Blueprinting PortInterfaceMapping and PortInterfaceMappingSet](#page-75-1) . . . 76 [5.23 Blueprinting SwBaseType](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . 83 [5.24 Blueprinting SwComponentType](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . 83 [5.25 Blueprinting SwAddrMethods](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . . 83

[5 Blueprintables defined in AUTOSAR Meta Model](#page-61-1) 62

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[1.1 Document Conventions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.2 Requirements Tracing](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.26 Blueprinting VfbTiming](#page-82-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [5.26.1 Example](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [5.27 Blueprinting ClientServerInterfaceToBswModuleEntryBlueprintMapping](#page-86-0) 87

[6 Keywords](#page-89-0) 90

[7 Deriving from AUTOSAR-provided Blueprints](#page-92-0) 93

[8 Description of Data Exchange Points](#page-93-0) 94

[8.1 Overview](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.2 General Patterns](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.2.1 Top Level Data Structure](#page-96-1) . . . . . . . . . . . . . . . . . . . . 97 [8.2.2 Referencing Standardized Specification Elements](#page-101-0) . . . . . . 102 [8.2.3 Referencing Custom Specification Elements](#page-103-0) . . . . . . . . . 104 [8.2.4 Scoping of Specification Elements](#page-104-0) . . . . . . . . . . . . . . . 105 [8.2.5 Tailoring of Data Format Elements](#page-105-0) . . . . . . . . . . . . . . . 106 [8.2.6 Effective vs. Serialized Profile](#page-110-0) . . . . . . . . . . . . . . . . . 111 [8.2.7 Documentation of Rationales](#page-111-0) . . . . . . . . . . . . . . . . . . 112 [8.2.8 Validation Semantics](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . 113 [8.3 Scoping of Specifications](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . 116 [8.3.1 Addition Constraints](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . 118 [8.4 Tailoring of Data Format Elements](#page-118-0) . . . . . . . . . . . . . . . . . . . . 119 [8.4.1 Tailoring of Classes](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . 120 [8.4.1.1 Description](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . 120 [8.4.1.2 Additional Constraints](#page-125-0) . . . . . . . . . . . . . . . . . 126

[8.4.1.3 Additional Validation Semantics for Reachable Ele-](#page-126-0)

[8.4.2 Tailoring of Attributes](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . 129 [8.4.2.1 Description](#page-128-1) . . . . . . . . . . . . . . . . . . . . . . . 129 [8.4.2.2 Additional Constraints](#page-129-0) . . . . . . . . . . . . . . . . . 130

[8.4.2.3 Additional Validation Semantics for Reachable Ele-](#page-130-0)

[8.4.3 Tailoring of Primitive Attributes](#page-130-1) . . . . . . . . . . . . . . . . . 131 [8.4.3.1 Description](#page-130-2) . . . . . . . . . . . . . . . . . . . . . . . 131 [8.4.3.2 Additional Constraints](#page-132-0) . . . . . . . . . . . . . . . . . 133

[8.4.3.3 Additional Validation Semantics for Reachable Ele-](#page-132-1)

[8.4.4 Tailoring of Aggregations](#page-132-2) . . . . . . . . . . . . . . . . . . . . 133 [8.4.4.1 Description](#page-132-3) . . . . . . . . . . . . . . . . . . . . . . . 133 [8.4.4.2 Additional Constraints](#page-133-0) . . . . . . . . . . . . . . . . . 134

[8.4.4.3 Additional Validation Semantics for Reachable Ele-](#page-134-0)

[8.4.5 Tailoring of References](#page-134-1) . . . . . . . . . . . . . . . . . . . . . 135 [8.4.5.1 Description](#page-134-2) . . . . . . . . . . . . . . . . . . . . . . . 135 [8.4.5.2 Additional Constraints](#page-135-0) . . . . . . . . . . . . . . . . . 136

[8.4.5.3 Additional Validation Semantics for Reachable Ele-](#page-136-0)

— AUTOSAR CONFIDENTIAL —

6 of 250

[ments](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 127

[ments](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 131

[ments](#page-132-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 133

[ments](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 135

[ments](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 137

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[8.4.6 Tailoring of Constraints](#page-136-1) . . . . . . . . . . . . . . . . . . . . . 137 [8.4.6.1 Description](#page-136-2) . . . . . . . . . . . . . . . . . . . . . . . 137 [8.4.6.2 Additional Constraints](#page-137-0) . . . . . . . . . . . . . . . . . 138

[8.4.6.3 Additional Validation Semantics for Reachable Ele-](#page-137-1)

[8.4.7 Tailoring of Special Data Groups](#page-138-0) . . . . . . . . . . . . . . . . 139 [8.4.7.1 Description](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . 139 [8.4.7.2 Additional Constraints](#page-139-0) . . . . . . . . . . . . . . . . . 140

[8.4.7.3 Additional Validation Semantics for Reachable Ele-](#page-139-1)

[8.4.8 Description of Special Data Group Definitions](#page-139-2) . . . . . . . . . 140 [8.4.9 Description of Custom Constraints](#page-140-0) . . . . . . . . . . . . . . . 141 [8.4.9.1 Description](#page-140-1) . . . . . . . . . . . . . . . . . . . . . . . 141 [8.4.9.2 Additional Constraints](#page-140-2) . . . . . . . . . . . . . . . . . 141

[8.4.9.3 Additional Validation Semantics for Reachable Ele-](#page-140-3)

[8.5 Default Values in Profiles of Data Exchange Point](#page-141-0) . . . . . . . . . . . . 142 [8.5.1 Default Values in](#page-141-1) SpecificationScope . . . . . . . . . . 142 [8.5.2 Default Values in](#page-142-0) DataFormatTailoring . . . . . . . . . . 143

[8.6 Compatibility](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [8.6.1 Compatibility of](#page-149-0) Baseline . . . . . . . . . . . . . . . . . . . 150 [8.6.2 Compatibility of](#page-149-1) SpecificationScope . . . . . . . . . . . 150 [8.6.3 Compatibility of](#page-150-0) DataFormatTailoring . . . . . . . . . . . 151

[A Example Profiles of Data Exchange Points](#page-155-0) 156

[B Glossary](#page-172-0) 173

[C Change History](#page-176-0) 177

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

7 of 250

[C.1 Change History R4.0.3](#page-176-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 177 [C.1.1 Added Constraints](#page-176-2) . . . . . . . . . . . . . . . . . . . . . . . . 177 [C.1.2 Added Specification Items](#page-176-3) . . . . . . . . . . . . . . . . . . . 177 [C.2 Change History R4.1.1](#page-177-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [C.2.1 Added Constraints](#page-177-1) . . . . . . . . . . . . . . . . . . . . . . . . 178 [C.2.2 Added Specification Items](#page-177-2) . . . . . . . . . . . . . . . . . . . 178 [C.3 Change History R4.1.2](#page-177-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [C.3.1 Added Constraints](#page-177-4) . . . . . . . . . . . . . . . . . . . . . . . . 178 [C.3.2 Added Specification Items](#page-178-0) . . . . . . . . . . . . . . . . . . . 179 [C.4 Change History R4.1.3](#page-178-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 179 [C.4.1 Added Constraints in 4.1.3](#page-178-2) . . . . . . . . . . . . . . . . . . . 179 [C.4.2 Changed Constraints in 4.1.3](#page-178-3) . . . . . . . . . . . . . . . . . . 179

[A.1 Referencing Specification Elements](#page-155-1) . . . . . . . . . . . . . . . . . . . . 156 [A.2 Class Tailoring With MultiplicityRestrictions and ValueRestrictions](#page-159-0) . . . 160 [A.3 Class Tailoring With Global and Local MultiplicityRestrictions](#page-161-0) . . . . . . 162 [A.4 Class Tailoring That Depends On the Using Role](#page-163-0) . . . . . . . . . . . . 164 [A.5 Class Tailoring That Depends On the Value of an Attribute](#page-165-0) . . . . . . . 166 [A.6 Class Tailoring That Depends on Existence of Attribute](#page-169-0) . . . . . . . . . 170

[ments](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 138

[ments](#page-139-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 140

[ments](#page-140-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 141

[C.4.3 Deleted Constraints in 4.1.3](#page-178-4) . . . . . . . . . . . . . . . . . . 179 [C.4.4 Added Traceables in 4.1.3](#page-178-5) . . . . . . . . . . . . . . . . . . . . 179 [C.4.5 Changed Traceables in 4.1.3](#page-178-6) . . . . . . . . . . . . . . . . . . 179 [C.4.6 Deleted Traceables in 4.1.3](#page-179-0) . . . . . . . . . . . . . . . . . . . 180 [C.5 Change History R4.2.1](#page-179-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 180 [C.5.1 Added Constraints in 4.2.1](#page-179-2) . . . . . . . . . . . . . . . . . . . 180 [C.5.2 Changed Constraints in 4.2.1](#page-179-3) . . . . . . . . . . . . . . . . . . 180 [C.5.3 Deleted Constraints in 4.2.1](#page-179-4) . . . . . . . . . . . . . . . . . . 180 [C.5.4 Added Traceables in 4.2.1](#page-179-5) . . . . . . . . . . . . . . . . . . . . 180 [C.5.5 Changed Traceables in 4.2.1](#page-180-0) . . . . . . . . . . . . . . . . . . 181 [C.5.6 Deleted Traceables in 4.2.1](#page-180-1) . . . . . . . . . . . . . . . . . . . 181 [C.6 Change History R4.2.2](#page-180-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 181 [C.6.1 Added Constraints in 4.2.2](#page-180-3) . . . . . . . . . . . . . . . . . . . 181 [C.6.2 Changed Constraints in 4.2.2](#page-180-4) . . . . . . . . . . . . . . . . . . 181 [C.6.3 Deleted Constraints in 4.2.2](#page-180-5) . . . . . . . . . . . . . . . . . . 181 [C.6.4 Added Traceables in 4.2.2](#page-180-6) . . . . . . . . . . . . . . . . . . . . 181 [C.6.5 Changed Traceables in 4.2.2](#page-180-7) . . . . . . . . . . . . . . . . . . 181 [C.6.6 Deleted Traceables in 4.2.2](#page-181-0) . . . . . . . . . . . . . . . . . . . 182 [C.7 Change History R4.3.0](#page-181-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 182 [C.7.1 Added Constraints in 4.3.0](#page-181-2) . . . . . . . . . . . . . . . . . . . 182 [C.7.2 Changed Constraints in 4.3.0](#page-182-0) . . . . . . . . . . . . . . . . . . 183 [C.7.3 Deleted Constraints in 4.3.0](#page-182-1) . . . . . . . . . . . . . . . . . . 183 [C.7.4 Added Traceables in 4.3.0](#page-182-2) . . . . . . . . . . . . . . . . . . . . 183 [C.7.5 Changed Traceables in 4.3.0](#page-184-0) . . . . . . . . . . . . . . . . . . 185 [C.7.6 Deleted Traceables in 4.3.0](#page-185-0) . . . . . . . . . . . . . . . . . . . 186 [C.8 Change History R4.3.1](#page-185-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 186 [C.8.1 Added Constraints in 4.3.1](#page-185-2) . . . . . . . . . . . . . . . . . . . 186 [C.8.2 Changed Constraints in 4.3.1](#page-185-3) . . . . . . . . . . . . . . . . . . 186 [C.8.3 Deleted Constraints in 4.3.1](#page-185-4) . . . . . . . . . . . . . . . . . . 186 [C.8.4 Added Traceables in 4.3.1](#page-185-5) . . . . . . . . . . . . . . . . . . . . 186 [C.8.5 Changed Traceables in 4.3.1](#page-185-6) . . . . . . . . . . . . . . . . . . 186 [C.8.6 Deleted Traceables in 4.3.1](#page-185-7) . . . . . . . . . . . . . . . . . . . 186

[D Mentioned Class Tables](#page-186-0) 187

[E Variation Points in this Template](#page-248-0) 249

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

8 of 250

**Bibliography**

<span id="page-8-0"></span>[1] Software Component Template

<span id="page-8-2"></span>[3] Predefined Names in AUTOSAR

AUTOSAR\_TR\_PredefinedNames

<span id="page-8-3"></span>[4] Specifications of Safety Extensions AUTOSAR\_TPS\_SafetyExtensions

http://www.ietf.org/rfc/rfc2119.txt

AUTOSAR\_TPS\_GenericStructureTemplate

Naming Aspects including Automatic Generation

AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics

<span id="page-8-13"></span>[14] Explanation of Application Interfaces of the Powertrain Engine Domain

<span id="page-8-4"></span>[5] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-8-6"></span>[7] Generic Structure Template

<span id="page-8-7"></span>[8] XML Path language (XPath) <http://www.w3.org/TR/xpath/>

<span id="page-8-8"></span>[9] ANTLR parser generator V3

<span id="page-8-9"></span>[10] Specification of ECU Configuration

<span id="page-8-12"></span>[13] Specification of Timing Extensions

AUTOSAR\_EXP\_AIPowertrain

<span id="page-8-14"></span>[15] SW-C and System Modeling Guide

AUTOSAR\_SWS\_PlatformTypes

<span id="page-8-16"></span>[17] Interoperability of AUTOSAR Tools

<span id="page-8-15"></span>[16] Specification of Platform Types

9 of 250

AUTOSAR\_TPS\_ECUConfiguration

<span id="page-8-11"></span>[12] XML Specification of Application Interfaces AUTOSAR\_MOD\_AISpecification

AUTOSAR\_TPS\_TimingExtensions

AUTOSAR\_TR\_SWCModelingGuide

AUTOSAR\_TR\_InteroperabilityOfAutosarTools

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-8-5"></span>[6] Key words for use in RFCs to Indicate Requirement Levels

<span id="page-8-10"></span>[11] Unique Names for Documentation, Measurement and Calibration: Modeling and

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-8-1"></span>[2] Requirements on Standardization Template AUTOSAR\_RS\_StandardizationTemplate

<span id="page-9-0"></span>[18] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

AUTOSAR\_TR\_Methodology

AUTOSAR\_MMOD\_MetaModel

<span id="page-9-5"></span>[23] Meta Model-generated XML Schema AUTOSAR\_MMOD\_XMLSchema

<http://www.omg.org/spec/SPEM/2.0/>

<span id="page-9-6"></span>[24] XML Schema Production Rules

<span id="page-9-3"></span>[21] Collection of constraints on AUTOSAR M1 models AUTOSAR\_TR\_AutosarModelConstraints

AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-9-7"></span>[25] Software Process Engineering Meta-Model Specification

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

AUTOSAR\_TR\_InteroperabilityOfAutosarToolsSupplement

<span id="page-9-4"></span>[22] Interoperability Of Autosar Tools Supplement

<span id="page-9-1"></span>[19] Methodology

<span id="page-9-2"></span>[20] Meta Model

10 of 250

<span id="page-10-0"></span>**1 Introduction**

AUTOSAR models are in many cases not created from scratch but existing content is taken as the basis. The existing content could be contributed by the AUTOSAR

This document specifies the Standardization Template. This template is intended to

AUTOSAR 4.0 already specifies the blueprint approach for standardization. This approach is continued and refined by the Standardization Template. It thereby replaces

As an particular example, let us consider the standardization of application interfaces. That is, in terms of the AUTOSAR meta-model the standardization mainly applies to

Due to the structure of the AUTOSAR meta-model it is not possible to merely express a standardized PortPrototype because for good reasons the latter does not exist

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-230-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-230-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

The Standardization Template specifies the approach to overcome this situation.

support the delivery of standardized model elements by AUTOSAR and others.

initiative itself in form of standardized model elements.

Appendix A in Software Component Template ([\[1\]](#page-8-0)).

the definition of PortPrototypes for specific purposes.

on its own but is always owned by a SwComponentType.

For more details such as use cases please refer to [\[2\]](#page-8-1).

<span id="page-10-1"></span>**1.1 Document Conventions**

AUTOSAR XML Schema.

tool.

11 of 250

*Class* **AUTOSAR**

*Base* ARObject

fileInfoCo mment

introductio

n

12 of 250

XML documents.

FileInfoComme

[Documentation](#page-210-0)

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

The first rows in the table have the following meaning:

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

nt

[Block](#page-210-0)

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:** xml.globalElement=true

*Attribute Type Mul. Kind Note*

*Note* Root element of an AUTOSAR description, also the root element in corresponding

adminData AdminData 0..1 aggr This represents the administrative data of an

arPackage [ARPackage](#page-186-1) \* aggr This is the top level package in an AUTOSAR

Autosar file.

Point.shortLabel

and legal notes.

**Table 1.1: AUTOSAR**

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=30

0..1 aggr This represents a possibility to provide a

model.

**Tags:** xml.sequenceOffset=10

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

structured comment in an AUTOSAR file.

Offset=-10; xml.typeElement=false

0..1 aggr This represents an introduction on the Autosar file.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Tags:** xml.sequenceOffset=20

**Tags:** xml.roleElement=true; xml.sequence

It is intended for example to rpresent disclaimers

vh.latestBindingTime=blueprintDerivationTime

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

and UML tags of the class are also denoted here.

field.

13 of 250

ventions of the standard.

> [\[TPS\\_STDT\\_00027\]](#page-62-2) [\[TPS\\_STDT\\_00042\]](#page-25-0) [\[TPS\\_STDT\\_00065\]](#page-50-0) [\[TPS\\_STDT\\_00067\]](#page-92-1)

> [\[TPS\\_STDT\\_00040\]](#page-58-0) [\[TPS\\_STDT\\_00041\]](#page-38-0) [\[TPS\\_STDT\\_00049\]](#page-65-1) [\[TPS\\_STDT\\_00067\]](#page-92-1) [\[TPS\\_STDT\\_00090\]](#page-63-1) [\[TPS\\_STDT\\_00091\]](#page-63-2)

> [\[TPS\\_STDT\\_00047\]](#page-50-1) [\[TPS\\_STDT\\_00061\]](#page-72-0) [\[TPS\\_STDT\\_00082\]](#page-72-1)

> [\[TPS\\_STDT\\_00047\]](#page-50-1) [\[TPS\\_STDT\\_00055\]](#page-56-0)

> [\[TPS\\_STDT\\_00012\]](#page-89-1) [\[TPS\\_STDT\\_00068\]](#page-91-0) [\[TPS\\_STDT\\_00069\]](#page-89-2) [\[TPS\\_STDT\\_00070\]](#page-90-0)

> [\[TPS\\_STDT\\_00033\]](#page-39-0) [\[TPS\\_STDT\\_00041\]](#page-38-0) [\[TPS\\_STDT\\_00047\]](#page-50-1)

> [\[TPS\\_STDT\\_00041\]](#page-38-0) [\[TPS\\_STDT\\_00047\]](#page-50-1)

> [\[TPS\\_STDT\\_00001\]](#page-20-0) [\[TPS\\_STDT\\_00003\]](#page-55-1) [\[TPS\\_STDT\\_00012\]](#page-89-1) [\[TPS\\_STDT\\_00042\]](#page-25-0) [\[TPS\\_STDT\\_00048\]](#page-50-2) [\[TPS\\_STDT\\_00052\]](#page-27-0) [\[TPS\\_STDT\\_00054\]](#page-29-0) [\[TPS\\_STDT\\_00059\]](#page-24-0) [\[TPS\\_STDT\\_00060\]](#page-25-1)

> [\[TPS\\_STDT\\_00001\]](#page-20-0) [\[TPS\\_STDT\\_00042\]](#page-25-0) [\[TPS\\_STDT\\_00050\]](#page-29-1) [\[TPS\\_STDT\\_00052\]](#page-27-0) [\[TPS\\_STDT\\_00060\]](#page-25-1)

> [\[TPS\\_STDT\\_00040\]](#page-58-0)

<span id="page-13-0"></span>**1.2 Requirements Tracing**

ments of these.

The following table references the requirements specified in [\[2\]](#page-8-1) and links to the fulfill-

<span id="page-13-3"></span>**[RS\_STDT\_00001]** Shall support and explain Blueprints in general [\[TPS\\_STDT\\_00002\]](#page-36-2)

<span id="page-13-4"></span>**[RS\_STDT\_00002]** Formalized description of BSW SWS [\[TPS\\_STDT\\_00014\]](#page-62-3)

<span id="page-13-7"></span>**[RS\_STDT\_00003]** Shall allow to represent port blueprints [\[TPS\\_STDT\\_00007\]](#page-70-2)

<span id="page-13-8"></span>**[RS\_STDT\_00004]** Shall allow to represent shortName patterns [\[TPS\\_STDT\\_00003\]](#page-55-1)

<span id="page-13-10"></span>**[RS\_STDT\_00005]** Shall support keywords and keyword abbreviations [\[TPS\\_STDT\\_00004\]](#page-58-1)

<span id="page-13-6"></span>**[RS\_STDT\_00007]** Shall be based on the AUTOSAR XML schema [\[TPS\\_STDT\\_00033\]](#page-39-0)

conformity of implementations with the AUTOSAR

<span id="page-13-9"></span>**[RS\_STDT\_00010]** Shall refer to ECUC parameter definition [\[TPS\\_STDT\\_00025\]](#page-61-6)

<span id="page-13-12"></span><span id="page-13-11"></span>**[RS\_STDT\_00011]** Shall be able to standardize components [\[TPS\\_STDT\\_00024\]](#page-82-4) **[RS\_STDT\_00012]** Shall be able to standardize architecture [\[TPS\\_STDT\\_00024\]](#page-82-4)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-13-5"></span>**[RS\_STDT\_00006]** Shall be implemented without compatibility

<span id="page-13-1"></span>**[RS\_STDT\_00008]** Shall provide means to support analyzing the

<span id="page-13-2"></span>**[RS\_STDT\_00009]** Shall be able to represent requirements stated in

standards

SWS

14 of 250

problems to existing template

**Requirement Description Satisfied by**

> [\[TPS\\_STDT\\_00013\]](#page-61-7) [\[TPS\\_STDT\\_00051\]](#page-49-0)

> [\[TPS\\_STDT\\_00053\]](#page-28-0) [\[TPS\\_STDT\\_00067\]](#page-92-1)

> [\[TPS\\_STDT\\_00028\]](#page-50-3)

[\[TPS\\_STDT\\_00038\]](#page-32-1)

[\[TPS\\_STDT\\_00005\]](#page-47-1) [\[TPS\\_STDT\\_00008\]](#page-74-0) [\[TPS\\_STDT\\_00051\]](#page-49-0) [\[TPS\\_STDT\\_00072\]](#page-38-1) [\[TPS\\_STDT\\_00085\]](#page-48-0) [\[TPS\\_STDT\\_00086\]](#page-48-1) [\[TPS\\_STDT\\_00087\]](#page-48-2)

[\[TPS\\_STDT\\_00014\]](#page-62-3) [\[TPS\\_STDT\\_00048\]](#page-50-2) [\[TPS\\_STDT\\_00090\]](#page-63-1) [\[TPS\\_STDT\\_00091\]](#page-63-2)

[\[TPS\\_STDT\\_00003\]](#page-55-1) [\[TPS\\_STDT\\_00006\]](#page-59-1) [\[TPS\\_STDT\\_00010\]](#page-59-2) [\[TPS\\_STDT\\_00021\]](#page-59-3) [\[TPS\\_STDT\\_00028\]](#page-50-3) [\[TPS\\_STDT\\_00048\]](#page-50-2)

[\[TPS\\_STDT\\_00030\]](#page-53-0) [\[TPS\\_STDT\\_00044\]](#page-53-1) [\[TPS\\_STDT\\_00045\]](#page-53-2) [\[TPS\\_STDT\\_00046\]](#page-53-3)

[\[TPS\\_STDT\\_00003\]](#page-55-1) [\[TPS\\_STDT\\_00036\]](#page-58-2) [\[TPS\\_STDT\\_00037\]](#page-59-4)

[\[TPS\\_STDT\\_00025\]](#page-61-6)

[\[TPS\\_STDT\\_00031\]](#page-70-3)

[\[TPS\\_STDT\\_00064\]](#page-33-0)

[\[TPS\\_STDT\\_00066\]](#page-75-3)

[\[TPS\\_STDT\\_00023\]](#page-61-9) [\[TPS\\_STDT\\_00067\]](#page-92-1)

**Requirement Description Satisfied by**

<span id="page-14-0"></span>**[RS\_STDT\_00014]** Shall be able to express levels of obligation [\[TPS\\_STDT\\_00028\]](#page-50-3)

<span id="page-14-4"></span>**[RS\_STDT\_00013]** Shall be able to express parts of reference paths resp. package hierarchies

<span id="page-14-8"></span>**[RS\_STDT\_00015]** Shall support different Approaches to derive from

<span id="page-14-1"></span>**[RS\_STDT\_00016]** Shall be able to express information about the state of model elements

<span id="page-14-3"></span>**[RS\_STDT\_00017]** Shall cover the compatibility of blueprints and

<span id="page-14-6"></span>**[RS\_STDT\_00018]** Shall allow to describe the dependencies of APIs

<span id="page-14-10"></span>**[RS\_STDT\_00021]** Shall support multiple instantiation for an example SWC with PortBlueprint

<span id="page-14-11"></span>**[RS\_STDT\_00022]** Means of exchange format between stakeholders

<span id="page-14-14"></span>**[RS\_STDT\_00024]** Shall be able to standardize Unique Names and

<span id="page-14-13"></span>**[RS\_STDT\_00028]** Shall allow to generate BSW "Standard AUTOSAR Interface" description from model

for blueprints

Display Names

15 of 250

<span id="page-14-7"></span>**[RS\_STDT\_00019]** Shall define the mandatory semantics for a

Blueprint

(e.g. invocation and callback/polling interfaces)

<span id="page-14-9"></span>**[RS\_STDT\_00020]** Shall support variants of a VariableDataprototype [\[TPS\\_STDT\\_00028\]](#page-50-3)

<span id="page-14-12"></span>**[RS\_STDT\_00023]** Shall be able to standardize Alias Names [\[TPS\\_STDT\\_00011\]](#page-61-8)

<span id="page-14-2"></span>**[RS\_STDT\_00025]** Shall be able to standardize life cycle states [\[TPS\\_STDT\\_00043\]](#page-69-4)

<span id="page-14-15"></span>**[RS\_STDT\_00026]** Shall allow to represent port interface blueprints [\[TPS\\_STDT\\_00009\]](#page-75-2)

<span id="page-14-5"></span>**[RS\_STDT\_00027]** Shall allow to evaluate the integrity of Blueprints [\[TPS\\_STDT\\_00034\]](#page-49-1)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

derived objects

Blueprints

> [\[TPS\\_STDT\\_00015\]](#page-64-2) [\[TPS\\_STDT\\_00016\]](#page-68-4) [\[TPS\\_STDT\\_00017\]](#page-68-5) [\[TPS\\_STDT\\_00018\]](#page-68-6) [\[TPS\\_STDT\\_00019\]](#page-68-7) [\[TPS\\_STDT\\_00020\]](#page-69-5) [\[TPS\\_STDT\\_00022\]](#page-82-5) [\[TPS\\_STDT\\_00023\]](#page-61-9) [\[TPS\\_STDT\\_00026\]](#page-82-6) [\[TPS\\_STDT\\_00035\]](#page-69-6) [\[TPS\\_STDT\\_00049\]](#page-65-1) [\[TPS\\_STDT\\_00079\]](#page-82-7) [\[TPS\\_STDT\\_00083\]](#page-86-1) [\[TPS\\_STDT\\_00084\]](#page-86-2) [\[TPS\\_STDT\\_00090\]](#page-63-1)

> [\[TPS\\_STDT\\_00067\]](#page-92-1)

[\[TPS\\_STDT\\_00056\]](#page-25-2) [\[TPS\\_STDT\\_00057\]](#page-26-0) [\[TPS\\_STDT\\_00058\]](#page-26-1) [\[TPS\\_STDT\\_00089\]](#page-27-1)

[\[TPS\\_STDT\\_00062\]](#page-61-10)

[\[TPS\\_STDT\\_00063\]](#page-64-3) [\[TPS\\_STDT\\_00065\]](#page-50-0)

[\[TPS\\_STDT\\_00073\]](#page-66-0) [\[TPS\\_STDT\\_00074\]](#page-67-0) [\[TPS\\_STDT\\_00075\]](#page-67-1) [\[TPS\\_STDT\\_00076\]](#page-67-2)

[\[TPS\\_STDT\\_00078\]](#page-21-0)

[\[TPS\\_STDT\\_00080\]](#page-20-1)

[\[TPS\\_STDT\\_00081\]](#page-21-1) [\[TPS\\_STDT\\_00088\]](#page-21-2)

[\[TPS\\_STDT\\_00029\]](#page-23-0)

[\[TPS\\_STDT\\_00039\]](#page-40-0)

[\[TPS\\_STDT\\_00004\]](#page-58-1) [\[TPS\\_STDT\\_00012\]](#page-89-1) [\[TPS\\_STDT\\_00068\]](#page-91-0) [\[TPS\\_STDT\\_00069\]](#page-89-2) [\[TPS\\_STDT\\_00070\]](#page-90-0)

[\[TPS\\_STDT\\_00120\]](#page-96-2) [\[TPS\\_STDT\\_00121\]](#page-97-0)

**Requirement Description Satisfied by**

<span id="page-15-9"></span>**[RS\_STDT\_00029]** Shall be able to represent further Blueprints [\[TPS\\_STDT\\_00014\]](#page-62-3)

<span id="page-15-10"></span>**[RS\_STDT\_00030]** Shall allow to standardize package structures [\[TPS\\_STDT\\_00013\]](#page-61-7)

<span id="page-15-4"></span>**[RS\_STDT\_00031]** Shall support general specification items [\[TPS\\_STDT\\_00042\]](#page-25-0)

<span id="page-15-11"></span>**[RS\_STDT\_00034]** Blueprinting of Implicit Communication Behavior [\[TPS\\_STDT\\_00071\]](#page-65-2)

<span id="page-15-12"></span>**[RS\_STDT\_00035]** Shall support blueprinting of keywords [\[TPS\\_STDT\\_00077\]](#page-69-7)

representation of specification items in AUTOSAR

representation of constraint items in AUTOSAR

<span id="page-15-5"></span>**[RS\_STDT\_00040]** Multiplicity of elements in derived objects [\[TPS\\_STDT\\_00032\]](#page-39-1)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

representation of test items in AUTOSAR

a Human Readable High-Level Overview

representation of requirements in AUTOSAR

<span id="page-15-8"></span>**[RS\_STDT\_00032]** Shall be able to provide Blueprints for Roles and

<span id="page-15-6"></span>**[RS\_STDT\_00033]** Shall be able to provide Blueprints for Build Action

<span id="page-15-2"></span>**[RS\_STDT\_00036]** StandardizationTemplate shall specify the

<span id="page-15-0"></span>**[RS\_STDT\_00037]** StandardizationTemplate shall specify the

<span id="page-15-1"></span>**[RS\_STDT\_00038]** StandardizationTemplate shall specify the

<span id="page-15-3"></span>**[RS\_STDT\_00039]** StandardizationTemplate shall specify the

<span id="page-15-7"></span>**[RS\_STDT\_00042]** Shall provide the ability to define naming

conventions for public symbols

<span id="page-15-13"></span>**[RS\_STDT\_00101]** Description of Data Exchange Point Shall Provide

documents

documents

documents

documents

16 of 250

Rights

Manifest

> [\[TPS\\_STDT\\_00100\]](#page-93-2) [\[TPS\\_STDT\\_00102\]](#page-101-1) [\[TPS\\_STDT\\_00103\]](#page-102-0) [\[TPS\\_STDT\\_00104\]](#page-103-1) [\[TPS\\_STDT\\_00123\]](#page-116-0) [\[TPS\\_STDT\\_00156\]](#page-115-1) [\[TPS\\_STDT\\_00187\]](#page-115-2) [\[TPS\\_STDT\\_00188\]](#page-115-3) [\[TPS\\_STDT\\_00192\]](#page-141-2) [\[TPS\\_STDT\\_00193\]](#page-141-3)

> [\[TPS\\_STDT\\_00100\]](#page-93-2) [\[TPS\\_STDT\\_00102\]](#page-101-1) [\[TPS\\_STDT\\_00103\]](#page-102-0) [\[TPS\\_STDT\\_00104\]](#page-103-1) [\[TPS\\_STDT\\_00123\]](#page-116-0) [\[TPS\\_STDT\\_00124\]](#page-104-1) [\[TPS\\_STDT\\_00156\]](#page-115-1) [\[TPS\\_STDT\\_00187\]](#page-115-2) [\[TPS\\_STDT\\_00188\]](#page-115-3) [\[TPS\\_STDT\\_00192\]](#page-141-2) [\[TPS\\_STDT\\_00193\]](#page-141-3)

> [\[TPS\\_STDT\\_00121\]](#page-97-0)

[\[TPS\\_STDT\\_00122\]](#page-97-1) [\[TPS\\_STDT\\_00191\]](#page-141-4)

[\[TPS\\_STDT\\_00102\]](#page-101-1) [\[TPS\\_STDT\\_00103\]](#page-102-0) [\[TPS\\_STDT\\_00104\]](#page-103-1) [\[TPS\\_STDT\\_00107\]](#page-126-1) [\[TPS\\_STDT\\_00108\]](#page-127-0) [\[TPS\\_STDT\\_00109\]](#page-119-2) [\[TPS\\_STDT\\_00112\]](#page-134-3) [\[TPS\\_STDT\\_00113\]](#page-128-2) [\[TPS\\_STDT\\_00114\]](#page-130-3) [\[TPS\\_STDT\\_00119\]](#page-136-3) [\[TPS\\_STDT\\_00124\]](#page-104-1) [\[TPS\\_STDT\\_00126\]](#page-105-1) [\[TPS\\_STDT\\_00129\]](#page-112-1) [\[TPS\\_STDT\\_00138\]](#page-134-4) [\[TPS\\_STDT\\_00139\]](#page-134-5) [\[TPS\\_STDT\\_00140\]](#page-132-4) [\[TPS\\_STDT\\_00141\]](#page-132-5) [\[TPS\\_STDT\\_00142\]](#page-130-4) [\[TPS\\_STDT\\_00143\]](#page-130-5) [\[TPS\\_STDT\\_00144\]](#page-128-3) [\[TPS\\_STDT\\_00145\]](#page-119-3) [\[TPS\\_STDT\\_00146\]](#page-119-4) [\[TPS\\_STDT\\_00157\]](#page-118-1) [\[TPS\\_STDT\\_00159\]](#page-130-6)

**Requirement Description Satisfied by**

<span id="page-16-0"></span>**[RS\_STDT\_00102]** Description of Data Exchange Point Shall Describe Work Product in Methodology

<span id="page-16-1"></span>**[RS\_STDT\_00103]** Description of Data Exchange Point Shall Describe

<span id="page-16-2"></span>**[RS\_STDT\_00104]** Description of Data Exchange Point Shall Describe Tool and Organization

<span id="page-16-3"></span>**[RS\_STDT\_00105]** Description of Data Exchange Point Shall Describe

<span id="page-16-4"></span>**[RS\_STDT\_00106]** Description of Data Exchange Point Shall Describe

Relevant or Excluded Subset of the AUTOSAR

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

AUTOSAR Revision

Meta-Model

17 of 250

Intended Use

> [\[TPS\\_STDT\\_00163\]](#page-126-2) [\[TPS\\_STDT\\_00174\]](#page-106-0) [\[TPS\\_STDT\\_00177\]](#page-119-5) [\[TPS\\_STDT\\_00178\]](#page-119-6) [\[TPS\\_STDT\\_00179\]](#page-119-7) [\[TPS\\_STDT\\_00180\]](#page-119-8) [\[TPS\\_STDT\\_00181\]](#page-119-9) [\[TPS\\_STDT\\_00182\]](#page-126-3) [\[TPS\\_STDT\\_00186\]](#page-106-1) [\[TPS\\_STDT\\_00190\]](#page-142-1) [\[TPS\\_STDT\\_00191\]](#page-141-4) [\[TPS\\_STDT\\_00195\]](#page-143-0) [\[TPS\\_STDT\\_00196\]](#page-142-2) [\[TPS\\_STDT\\_00197\]](#page-142-3) [\[TPS\\_STDT\\_00198\]](#page-143-1) [\[TPS\\_STDT\\_00199\]](#page-144-0) [\[TPS\\_STDT\\_00200\]](#page-142-4)

> [\[TPS\\_STDT\\_00130\]](#page-113-0) [\[TPS\\_STDT\\_00157\]](#page-118-1)

> [\[TPS\\_STDT\\_00102\]](#page-101-1) [\[TPS\\_STDT\\_00103\]](#page-102-0) [\[TPS\\_STDT\\_00104\]](#page-103-1) [\[TPS\\_STDT\\_00111\]](#page-136-4) [\[TPS\\_STDT\\_00124\]](#page-104-1) [\[TPS\\_STDT\\_00125\]](#page-137-2) [\[TPS\\_STDT\\_00147\]](#page-136-5) [\[TPS\\_STDT\\_00157\]](#page-118-1) [\[TPS\\_STDT\\_00164\]](#page-137-3) [\[TPS\\_STDT\\_00165\]](#page-137-4)

> [\[TPS\\_STDT\\_00102\]](#page-101-1) [\[TPS\\_STDT\\_00103\]](#page-102-0) [\[TPS\\_STDT\\_00104\]](#page-103-1) [\[TPS\\_STDT\\_00124\]](#page-104-1) [\[TPS\\_STDT\\_00157\]](#page-118-1)

> [\[TPS\\_STDT\\_00157\]](#page-118-1) [\[TPS\\_STDT\\_00174\]](#page-106-0)

> [\[TPS\\_STDT\\_00127\]](#page-112-2) [\[TPS\\_STDT\\_00157\]](#page-118-1) [\[TPS\\_STDT\\_00204\]](#page-146-0) [\[TPS\\_STDT\\_00207\]](#page-146-1)

> [\[TPS\\_STDT\\_00157\]](#page-118-1) [\[TPS\\_STDT\\_00173\]](#page-106-2) [\[TPS\\_STDT\\_00203\]](#page-145-0)

> [\[TPS\\_STDT\\_00126\]](#page-105-1) [\[TPS\\_STDT\\_00157\]](#page-118-1) [\[TPS\\_STDT\\_00172\]](#page-106-3) [\[TPS\\_STDT\\_00186\]](#page-106-1)

> [\[TPS\\_STDT\\_00168\]](#page-111-1) [\[TPS\\_STDT\\_00170\]](#page-111-2)

> [\[TPS\\_STDT\\_00132\]](#page-138-2) [\[TPS\\_STDT\\_00157\]](#page-118-1)

> [\[TPS\\_STDT\\_00115\]](#page-94-0) [\[TPS\\_STDT\\_00116\]](#page-94-1)

**Requirement Description Satisfied by**

<span id="page-17-8"></span>**[RS\_STDT\_00107]** Description of Data Exchange Point Shall Describe

<span id="page-17-1"></span>**[RS\_STDT\_00108]** Description of Data Exchange Point Shall Describe

<span id="page-17-2"></span>**[RS\_STDT\_00109]** Description of Data Exchange Point Shall Describe

<span id="page-17-5"></span>**[RS\_STDT\_00110]** Description of Data Exchange Point Shall Describe

<span id="page-17-7"></span>**[RS\_STDT\_00111]** Description of Data Exchange Point Shall Describe Applicability of Default Values

<span id="page-17-4"></span>**[RS\_STDT\_00113]** Description of Data Exchange Point Shall Describe

<span id="page-17-3"></span>**[RS\_STDT\_00114]** Description of Data Exchange Point Shall Support

<span id="page-17-6"></span>**[RS\_STDT\_00115]** Description of Data Exchange Point Shall Describe Rationales of Decisions

<span id="page-17-9"></span>**[RS\_STDT\_00116]** Description of Data Exchange Point Shall Describe

Rules of the Profile

<span id="page-17-0"></span>**[RS\_STDT\_00117]** AUTOSAR Shall Provide Guidelines for

18 of 250

Limitation of Values of Primitive Attributes

Severity Levels for Compliance with Individual

Usage of AUTOSAR Extension Mechanisms

Comparison of Profiles for Data Exchange Points

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

Relevant Spec Items

Model Completeness

Relevant Constraints

Relevant or Excluded Subset of Model

> [\[TPS\\_STDT\\_00101\]](#page-150-1) [\[TPS\\_STDT\\_00110\]](#page-147-1) [\[TPS\\_STDT\\_00115\]](#page-94-0) [\[TPS\\_STDT\\_00116\]](#page-94-1) [\[TPS\\_STDT\\_00128\]](#page-149-2) [\[TPS\\_STDT\\_00131\]](#page-151-0) [\[TPS\\_STDT\\_00133\]](#page-151-1) [\[TPS\\_STDT\\_00134\]](#page-151-2) [\[TPS\\_STDT\\_00135\]](#page-150-2) [\[TPS\\_STDT\\_00136\]](#page-150-3) [\[TPS\\_STDT\\_00160\]](#page-149-3) [\[TPS\\_STDT\\_00183\]](#page-149-4) [\[TPS\\_STDT\\_00201\]](#page-152-0) [\[TPS\\_STDT\\_00202\]](#page-152-1) [\[TPS\\_STDT\\_00205\]](#page-153-0) [\[TPS\\_STDT\\_00206\]](#page-153-1) [\[TPS\\_STDT\\_00208\]](#page-151-3) [\[TPS\\_STDT\\_00209\]](#page-151-4) [\[TPS\\_STDT\\_00210\]](#page-152-2)

> [\[TPS\\_STDT\\_00105\]](#page-110-1) [\[TPS\\_STDT\\_00106\]](#page-110-2)

> [\[TPS\\_STDT\\_00117\]](#page-95-0) [\[TPS\\_STDT\\_00118\]](#page-96-3) [\[TPS\\_STDT\\_00125\]](#page-137-2) [\[TPS\\_STDT\\_00129\]](#page-112-1) [\[TPS\\_STDT\\_00159\]](#page-130-6) [\[TPS\\_STDT\\_00163\]](#page-126-2) [\[TPS\\_STDT\\_00164\]](#page-137-3) [\[TPS\\_STDT\\_00165\]](#page-137-4) [\[TPS\\_STDT\\_00167\]](#page-139-3) [\[TPS\\_STDT\\_00169\]](#page-136-6)

> [\[TPS\\_STDT\\_00111\]](#page-136-4)

[\[TPS\\_STDT\\_00176\]](#page-106-5)

**Requirement Description Satisfied by**

Compatibility of Profiles for Data Exchange Points

<span id="page-18-0"></span>**[RS\_STDT\_00118]** AUTOSAR Shall Provide Guidelines for

<span id="page-18-3"></span>**[RS\_STDT\_00120]** AUTOSAR Shall Provide Support for Handling of

<span id="page-18-1"></span>**[RS\_STDT\_00121]** AUTOSAR Shall Provide Guidance for Checking

for Data Exchange Points

<span id="page-18-4"></span>**[RS\_STDT\_00122]** AUTOSAR Shall Provide Guidance for

19 of 250

Incomplete Profiles for Data Exchange Points

Compliance of AUTOSAR Model Against Profiles

Identification of Not Yet Described Aspects within

<span id="page-18-2"></span>**[RS\_STDT\_00125]** Support of AUTOSAR Specific Modeling Patterns [\[TPS\\_STDT\\_00175\]](#page-106-4)

**Table 1.2: Requirements Tracing**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

Profiles for Data Exchange Points

> AUTOSAR Application Interfaces Features

AUTOSAR RSs Application Interfaces

> AUTOSAR MOD, EXP, TR

<span id="page-19-0"></span>**2 Support for Traceability**

1. AUTOSAR Project Objectives

2. AUTOSAR Main Requirements

The used abbreviations are defined in [\[3\]](#page-8-2).

AUTOSAR BSW & RTE Features

> AUTOSAR SRSs BSW

AUTOSAR SWS, EXP

AUTOSAR SRS General

AUTOSAR SRS SPAL General

**Level 1**

**Level 2**

**Level 3**

**Level 4**

**Level 5**

20 of 250

as illustrated in figure [2.2.](#page-20-2)

AUTOSAR has defined four levels of requirements for its standardization work:

4. AUTOSAR Specifications (SWS, TPS, AI, TR, MOD, ATS, EXP etc.)

AUTOSAR Project Objectives

AUTOSAR Main Requirements

> AUTOSAR RSs M&T

AUTOSAR TPS, TR, MMOD, MOD

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

"implements" "implements" "implements"

<span id="page-19-1"></span>**Figure 2.1: Specification levels**

The assignment of platform based documents is realized by the "applies to" relation

— AUTOSAR CONFIDENTIAL —

"details" "details" "details"

AUTOSAR Methodology and Template Features

3. AUTOSAR Requirements Specifications (RS, SRS, ATR)

<span id="page-20-2"></span>**Figure 2.2: Platform based document structure**

<span id="page-20-0"></span>**[TPS\_STDT\_00001] Support bottom up tracing** d Standardization Template supports bottom up tracing between these levels by the meta-class Traceable. This allows to represent traceable entities and to establish traces between those. These entities reside within a [DocumentationBlock](#page-210-0). One prominent place is [Docu](#page-210-0)[mentationBlock](#page-210-0).[trace](#page-211-0) in particular within [Identifiable](#page-221-0).[introduction](#page-222-0). c

**[TPS\_STDT\_00080] Representation of specification items in AUTOSAR documents** d AUTOSAR specification items are represented using the structure with the

• The headline consists of an Id (short name) which shall be written inside squared

• After the Id the [LifeCycleState](#page-225-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051]. If there

• After the [LifeCycleState](#page-225-0) an optional specification item title (long name)

• The next line starts with an opening half bracket and the content of the specification item follows. The end of it shall be marked by the closing half bracket.

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

is no [LifeCycleState](#page-225-0) information stated then the state is VALID.

<span id="page-20-1"></span>*[\(RS\\_STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00009\)](#page-13-2)*

brackets and shall follow [\[TPS\\_STDT\\_00042\]](#page-25-0).

should be stated to improve human readability.

following attributes:

21 of 250

• After the closing half bracket an opening round bracket indicates the comma separated list of requirements which are fulfilled by this specification item. The end of it shall be marked by the closing round bracket. If no up traces are available

• The specification items shall describe the semantics and syntax of models.

<span id="page-21-1"></span>**[TPS\_STDT\_00081] Representation of constraint items in AUTOSAR template documents** d AUTOSAR constraint items in template documents are represented us-

• The Id (short name) of the constraint is composed by "constr\_" and a four digit number as identifier. Both shall be written in squared brackets. The four digit

• After the Id the [LifeCycleState](#page-225-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051]. If there

• The constraint content shall be written inside the opening and closing half bracket.

<span id="page-21-2"></span>**[TPS\_STDT\_00088] Representation of constraint items in AUTOSAR non template documents** d AUTOSAR constraint items in AUTOSAR non template documents

• The headline consists of an Id (short name) which shall be written inside squared

• After the Id the [LifeCycleState](#page-225-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051]. If there

• The constraint content shall be written inside the opening and closing half bracket.

<span id="page-21-0"></span>**[TPS\_STDT\_00078] Representation of requirements in AUTOSAR documents** d AUTOSAR requirements are represented using the structure of [\[TPS\\_STDT\\_00060\]](#page-25-1)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

• Id (short name) and requirement (long name) are shown in the headline.

is no [LifeCycleState](#page-225-0) information stated then the state is VALID.

• After the [LifeCycleState](#page-225-0) the constraint title (long name) follows.

number (identifier) shall be harmonized globally and committed.

is no [LifeCycleState](#page-225-0) information stated then the state is VALID.

• After the [LifeCycleState](#page-225-0) the constraint title (long name) follows.

• The constraint items shall further restrict the validity of models.

are represented using the structure with the following attributes:

brackets and shall follow [\[TPS\\_STDT\\_00042\]](#page-25-0).

where the following attributes are presented as a table:

the round brackets shall be written with empty content.

c*[\(RS\\_STDT\\_00037\)](#page-15-0)*

c*[\(RS\\_STDT\\_00038\)](#page-15-1)*

c*[\(RS\\_STDT\\_00038\)](#page-15-1)*

22 of 250

ing the structure with the following attributes:

• The requirement (long name) shall be a complete English sentence using one of the keywords from [\[TPS\\_STDT\\_00053\]](#page-28-0). That means a mandatory requirement

• "applies to" shall contain a comma separated tag list with one or more of the

• Type, Description, Rationale, Applies To, Use Case, Dependencies and Support-

• The value of Type shall be one of "valid", "draft" or "obsolete", see

<span id="page-22-0"></span>**Figure 2.3: Requirements Table**

<span id="page-22-1"></span>**[constr\_2603] Use of "applies to" in context of the specification level** d On specification level 1 and 2 only the requirements table including the appliesTo attribute shall be used. On the specification levels 3 and 4 only the requirements table without the appliesTo attribute shall be used. Exception: Documents of the foundation which are

Rational: This avoids unintentional cross references which disturb the structure of trac-

<span id="page-22-2"></span>**[constr\_2604] Allowed uptraces in context of "applies to" values** d Traces to documents of upper specification levels shall be conform to the values assigned to ap-

Note: Patterns of not allowed uptraces are marked with "NOT ALLOWED" in figure [2.4.](#page-23-1)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

follows the written form: "<who> shall do <what>".

following values "CP", "AP", "FO", "TC", "TA"

ing Material are shown as table rows.

[\[TPS\\_STDT\\_00064\]](#page-33-0).

The rendition is illustrated in figure [2.3.](#page-22-0)

handled on specification level 3. c*()*

ing.

pliesTo. c*()*

23 of 250

c*[\(RS\\_STDT\\_00036\)](#page-15-2)*

• "implements" represents the uptrace at the end of the table

<span id="page-23-1"></span>**Figure 2.4: Use of appliesTo**

Note: Optional requirements on level 1 to 4 of the AUTOSAR requirements hierarchy are not allowed. An optional part of an implementation is only optional for the end-user of AUTOSAR. In order to provide this option, the corresponding choice must be mandatory in the according specification. That means, a feature described as "AUTOSAR should support foobar" can never be correct, because the underlying requirements layer is always static and would have no chance to decide whether "foobar" should be part of it or not. A correct writing would be e. g. "AUTOSAR shall support optional

**[TPS\_STDT\_00029] Representation of test items in AUTOSAR documents** d AUTOSAR test items are represented using the structure of [\[TPS\\_STDT\\_00060\]](#page-25-1) where

• Type, Description, Rationale, Use Case, Dependencies, Supporting Material and

• The value of Type shall be one of "valid", "draft" or "obsolete", see

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

• Id (short name) and test item (long name) are shown in the headline.

• The test item (long name) shall be a complete English sentence.

• "implements" represents the uptrace at the end of the table

the following attributes are presented as a table:

Tested Items are shown as table rows.

[\[TPS\\_STDT\\_00064\]](#page-33-0).

c*[\(RS\\_STDT\\_00039\)](#page-15-3)*

24 of 250

<span id="page-23-0"></span>foobar".

The representation of test items [\[TPS\\_STDT\\_00029\]](#page-23-0) can also be used in level 4 as in

<span id="page-24-1"></span>**Figure 2.5: Test Item Table**

Note: The unicodes of the half brackets are for opening half bracket: 0x2308 and for

• **[TPS\_STDT\_00059] [TraceableText](#page-31-0)** d This represents a paragraph level text which can be referenced in order to establish requirements tracing. It is an abstract class from which particular specializations support specific kinds of tracing

<span id="page-24-2"></span>**[constr\_2540] Tagged text category** d The [category](#page-221-1) of [TraceableText](#page-31-0) shall

**SPECIFICATION\_ITEM** The text represents a particular item in the specification. Such an item is a requirement for the implementation of the software

**REQUIREMENT\_ITEM** The text represents a particular requirement. Such an

**CONSTRAINT\_ITEM** The text represents a particular constraint. Such an item is applicable primarily in template specifications. It is similar to a specification item but represents issues that may be validated automatically e.g. by a tool.

**IMPLEMENTATION\_ITEM** The text represents a short description of an implementation. It is applicable primarily within the [introduction](#page-222-0) of a model

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

— AUTOSAR CONFIDENTIAL —

item is applicable primarily in requirement specifications.

such as requirements / constraints. c*[\(RS\\_STDT\\_00008\)](#page-13-1)*

level 3, see figure [2.1.](#page-19-1)

closing half bracket: 0x230B.

<span id="page-24-0"></span>[Traceable](#page-30-0) is specialized in

specification.

element.

25 of 250

be one of

The rendition is illustrated in figure [2.5.](#page-24-1)

**TEST\_ITEM** The text represents a short description of a test. Such an item is

**SAFETY\_\*** The text represents the type of safety requirements. The allowed

<span id="page-25-1"></span>• **[TPS\_STDT\_00060] [StructuredReq](#page-31-1)** d This represents a structured requirement as it is used within AUTOSAR RS documents. c*[\(RS\\_STDT\\_00008,](#page-13-1)*

Note that as [TraceableText](#page-31-0) is aggregated in [DocumentationBlock](#page-210-0) it also requires a proper rendition in printed documents. For an example of a proper rendition

**[constr\_2565] Trace shall not be nested** d Due to the intended atomicity of require-

<span id="page-25-0"></span>**[TPS\_STDT\_00042] namePattern for [shortName](#page-232-0)s of [TraceableText](#page-31-0) in Standardization Documents** d The intended name pattern applicable to short names [TraceableText](#page-31-0) (in fact representing e.g. requirement tags) in AUTOSAR standard-

• keyword(TraceCategory) is defined in [\[3\]](#page-8-2) in keyword set Information-

• module is either module abbreviation in [\[5\]](#page-8-4) or an entry of the keyword set DocumentAbbreviations with classification DocumentAbbreviation in [\[3\]](#page-8-2). Inside one document only the same module abbreviation or keyword shall be used.

• special is one of (SPEC, NA, GEN, CONSTR). Note that special may also have an optional index. This allows to provide different special items with more detailed

Note that some existing specifications historically contain multiple abbreviations inside the document and do therefore not follow this pattern. These are exceptions and shall

**[TPS\_STDT\_00056] Identifying not applicable requirements** d For those requirements which are not applicable to a particular specification, [\[TPS\\_STDT\\_00042\]](#page-25-0) allows

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

c*[\(RS\\_STDT\\_00009,](#page-13-2) [RS\\_STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00001,](#page-13-3) [RS\\_STDT\\_00031\)](#page-15-4)*

ments respectively specification items, [Traceable](#page-30-0) shall not be nested. c*()*

{keyword(TraceCategory)}\_{module}\_({special}[\_{index}])|{index}

Categories, entries with classification TraceCategory.

applicable primarily in test specifications.

c*()*

*[RS\\_STDT\\_00009\)](#page-13-2)*

<span id="page-25-3"></span>see [\[TPS\\_STDT\\_00001\]](#page-20-0) above.

ization documents is defined as

• index is a numerical index

<span id="page-25-2"></span>not be applied to new documents.

information.

the special to be NA.

26 of 250

In this pattern, the placeholders are defined as:

values (\*) are defined in [TPS\_SAFEX\_00102] in [\[4\]](#page-8-3).

In order to apply this, specification item with the [shortName](#page-232-0) e.g ([RS\_STDT\_NA] or even [RS\_STDT\_NA\_00099]) may be created which traces back to the not applicable

By this, not applicable requirements are easily identified in requirements tracing tables. Requirements tracing is complete since it also explicitly expresses the not applicable

<span id="page-26-0"></span>**[TPS\_STDT\_00057] Identifying generally fulfilled requirements** d For those requirements which are fulfilled by a generic concept, [\[TPS\\_STDT\\_00042\]](#page-25-0) allows the

In order to apply this, specification item with an appropriate [shortName](#page-232-0) (e.g. [RS\_STDT\_GEN] or even [RS\_STDT\_GEN\_00098]) may be created which traces back

By this, requirements considered to be fulfilled in general are easily identified in requirements tracing tables. Requirements tracing is complete since it also explicitly

<span id="page-26-1"></span>**[TPS\_STDT\_00058] Identifying requirements which need more specialization** d For those requirements which are fulfilled by items in a general specification together with items in individual specifications, [\[TPS\\_STDT\\_00042\]](#page-25-0) allows the special to be

In order to apply this, an item with an appropriate [shortName](#page-232-0) (e.g. [RS\_STDT\_SPEC] or even [RS\_STDT\_SPEC\_00092]) may be crated which traces back to the require-

By this,it is possible to identify the requirement items in the general specification, which need complementary items in an individual specification. This finally allows to perform

Figure [2.6](#page-27-2) illustrates a requirements tracing table which utilizes the features provided

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

ment items which need additional items in the individual specification.

a complete requirements tracing. c*[\(RS\\_STDT\\_00031\)](#page-15-4)*

by [\[TPS\\_STDT\\_00056\]](#page-25-2) and [\[TPS\\_STDT\\_00058\]](#page-26-1):

expresses the generally (or implicitly fulfilled) requirements. c*[\(RS\\_STDT\\_00031\)](#page-15-4)*

requirement items.

special to be GEN.

SPEC.

27 of 250

requirements. c*[\(RS\\_STDT\\_00031\)](#page-15-4)*

to the generally fulfilled requirement items.

[SWS\_CANIF\_2000]

[SWS\_BSW\_SPEC]

[SWS\_BSW\_0105]

[SWS\_BSW\_0101]

[SWS\_BSW\_0102]

[SWS\_BSW\_SPEC]

[SWS\_BSW\_0104]

[SWS\_BSW\_SPEC]

**SWS CanIf**

**…**

**…**

should[1](#page-27-3) be:

28 of 250

**Requirements traceability to SRS BSW General**

**Requirement Description Satisfied by**

[RS\_BSW\_001] Requirement title … [SWS\_BSW\_0100]

[RS\_BSW\_002] Requirement title … [SWS\_CANIF\_0815]

[RS\_BSW\_003] Requirement title … [SWS\_BSW\_0100]

[RS\_BSW\_004] Requirement title … [SWS\_CANIF\_0158]

[RS\_BSW\_005] Requirement title … [SWS\_CANIF\_NA]

[RS\_BSW\_006] Requirement title … [SWS\_CANIF\_NA]

[RS\_BSW\_008] Requirement title … [SWS\_CANIF\_NA]

[RS\_CANIF\_001] Requirement title … [SWS\_CANIF\_0434] [RS\_CANIF\_002] Requirement title … [SWS\_CANIF\_0435] [RS\_CANIF\_003] Requirement title … [SWS\_CANIF\_0436]

<span id="page-27-2"></span>**Figure 2.6: Example for trace table using NA and SPEC**

<span id="page-27-1"></span>**[TPS\_STDT\_00089] Identifying specification items which are constraints in AUTOSAR non template documents** d For those specification items which are constraints, [\[TPS\\_STDT\\_00042\]](#page-25-0) allows the special to be CONSTR. In order to apply this, an item with an appropriate shortName (e.g. [SWS\_Dem\_CONSTR\_06101]) may be

<span id="page-27-0"></span>**[TPS\_STDT\_00052] Characteristics of [TraceableText](#page-31-0)** d [TraceableText](#page-31-0)

<span id="page-27-3"></span><sup>1</sup>This usage of the word "should" indicates that this is not always easy to decide. For example

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

— AUTOSAR CONFIDENTIAL —

created. For this case, the numerical index is mandatory. c*[\(RS\\_STDT\\_00031\)](#page-15-4)*

[\[TPS\\_STDT\\_00052\]](#page-27-0) could also have been divided in one [TraceableText](#page-31-0) per item.

**Requirements traceability to SRS CAN**

[RS\_BSW\_007] Requirement title … [SWS\_CANIF\_0784]

• **identifiable**: [TraceableText](#page-31-0) shall be identified by a unique short name (see [\[TPS\\_STDT\\_00042\]](#page-25-0)). This is automatically fulfilled by applying the AUTOSAR

• **specific**: [TraceableText](#page-31-0) should be written such that the content is unambiguous and comprehensive - even if this would not result in an elegant writing style.

• **verifiable**: The content of [TraceableText](#page-31-0) should be written concrete such that it can be verified - not necessarily automatically but at least by human experts.

In particular the requirement levels specified in [\[TPS\\_STDT\\_00053\]](#page-28-0) shall be ap-

<span id="page-28-0"></span>**[TPS\_STDT\_00053] Expression of obligation** dThe following verbal forms for the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular market-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

• **atomic**: One [TraceableText](#page-31-0) should cover one particular issue.

expression of obligation shall be used to indicate requirements.

document are to be interpreted as follows, based on [\[6\]](#page-8-5).

an absolute requirement of the specification.

meta model and schema.

c*[\(RS\\_STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00009\)](#page-13-2)*

plied.

force of these words.

the specification.

different course.

this label.

29 of 250

place requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

<span id="page-29-0"></span>**[TPS\_STDT\_00054] Organisation of [TraceableText](#page-31-0)** d A set of [TraceableText](#page-31-0)

• **hierarchical structure:** Multiple [TraceableText](#page-31-0)s shall be structured in several successive levels - this is mostly ensured by the templates for the different kind

• **completeness:** [TraceableText](#page-31-0) at one level shall fully implement all [Trace-](#page-31-0)

• **external consistency:** Multiple [TraceableText](#page-31-0)s shall not contradict each

• **no duplication of information within any level of the hierarchical structure**: The content of one [TraceableText](#page-31-0) shall not be repeated in any other [Trace-](#page-31-0)

• **maintainability:** A set of [TraceableText](#page-31-0) can be modified or extended, e.g. by introduction of new versions of TraceableText or by adding/removing [TraceableText](#page-31-0). The [shortName](#page-232-0) of [TraceableText](#page-31-0) shall not be reused or

<span id="page-29-1"></span>**[TPS\_STDT\_00050] namePattern for AUTOSAR delivered Files** d The intended

• keyword(DocumentCategory) is defined in [\[3\]](#page-8-2) in keyword set Informa-

• DocumentName is the [shortName](#page-232-0) of the [Keyword](#page-90-1) according to [\[3\]](#page-8-2), keyword set DocumentAbbreviation entries with classification DocumentAbbreviation

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[ableText](#page-31-0) within the same level of the hierarchical structure.

The levels mentioned in [\[TPS\\_STDT\\_00054\]](#page-29-0) are illustrated in figure [2.1.](#page-19-1)

AUTOSAR\_{keyword(DocumentCategory)}\_{DocumentName}

In this pattern, the placeholders are defined as:

or the shortName of the module in [\[5\]](#page-8-4)

name pattern applied for filenames of AUTOSAR delivered files is defined as

tionCategories, entries with classification DocumentCategory.

another vendor may omit the same item.

within a specification shall have the following properties:

of AUTOSAR specifications.

[ableText](#page-31-0) of the previous level.

provides.)

c*[\(RS\\_STDT\\_00014\)](#page-14-0)*

other.

changed.

c*[\(RS\\_STDT\\_00008\)](#page-13-1)*

c*[\(RS\\_STDT\\_00009\)](#page-13-2)*

30 of 250

> «Invariant» {These elements shall not be nested recursively}

xml.roleElement=false xml.roleWrapperElement=false xml.typeElement=false xml.typeWrapperElement=false

> «atpMixed» DocumentationBlock

Identifiable Paginateable

xml.roleElement=false

+trace 0..1

+structuredReq 0..1

«atpVariation»

«atpVariation»

+description 0..1

+text 1

+rationale 0..1 +dependencies 0..1

> +remark 0..1

0..1

+useCase 0..1

+conflicts 0..1

+supportingMaterial

upstream requirements / constraints. This supports for example the bottom up tracing

ProjectObjectives <- MainRequirements <- Features <- RequirementSpecs <- BSW/AI

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Tags:** xml.sequenceOffset=20

Identifiable Paginateable

TraceableText

Referrable

StructuredReq + appliesTo :standardNameEnum [0..\*]

<span id="page-30-0"></span>**Figure 2.7: Requirements and Tracing**

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR

trace [Traceable](#page-30-0) \* ref This assocation represents the ability to trace to

**Table 2.1: Traceable**

— AUTOSAR CONFIDENTIAL —

order to provide a common reference target for all Traceables.

Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in

+ date :DateTime + importance :String + issuedBy :String + type :String

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

«enumeration» standardNameEnum AP CP FO TA TC

Traceable

*Class* **Traceable (abstract)**

model.

31 of 250

+trace 0..\*

MultilanguageReferrable

+testedItem 0..\*

*Base* ARObject, [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

*Class* **TraceableText**

text [Documentation](#page-210-0) [Block](#page-210-0)

*Class* **StructuredReq**

appliesTo standardNameE num

conflicts [Documentation](#page-210-0) [Block](#page-210-0)

[Documentation](#page-210-0)

[Block](#page-210-0)

dependenc

ies

32 of 250

<span id="page-31-0"></span>requirements etc.

The following approach appliles:

Paginateable, [Referrable,](#page-232-1) [Traceable](#page-30-0)

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

• **shortName** represents the tag for tracing

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

Note that this can be rendered as a labeled list.

requirements for features are collected.

Paginateable, [Referrable,](#page-232-1) [Traceable](#page-30-0)

*Attribute Type Mul. Kind Note*

• **category** represents the kind of the tagged text

*Base* ARObject, DocumentViewSelectable, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

<span id="page-31-1"></span>**Table 2.2: TraceableText**

*Note* This represents a structured requirement. This is intended for a case where specific

*Base* ARObject, DocumentViewSelectable, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

1 aggr This represents the text to which the tag applies.

\* attr This attribute represents the platform the requirement is assigned to.

CIES; xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=5

**Tags:** xml.sequenceOffset=30

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

0..1 aggr This represents an informal specifiaction of

superclass Traceable.

0..1 aggr This represents an informal specification of

conflicts.

was initiated.

date DateTime 1 attr This represents the date when the requirement

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=30; xml.type Element=false; xml.typeWrapperElement=false

**Tags:** xml.namePlural=APPLIES-TO-DEPENDEN

dependencies. Note that upstream tracing should be formalized in the property trace provided by the

• **longName** represents the head line

*Note* This meta-class represents the ability to denote a traceable text item such as

0..1 aggr Ths represents the general description of the

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=8

**Tags:** xml.sequenceOffset=6

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=60

0..1 aggr This represents an informal specifiaction of the

**Tags:** xml.sequenceOffset=50

example the of acceptance tests.

"enhancement", "new feature" etc.

0..1 aggr This describes the relevant use cases. Note that

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=7

**Tags:** xml.sequenceOffset=35

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

the trace relation.

supporting material.

0..1 aggr This represents the rationale of the requirement.

0..1 aggr This represents an informal remark. Note that this

is still essential part of the requirement.

is not modeled as annotation, since these remark

the same specification level. This supports for

requirement to denote for example is it an

formal references to use cases should be done in

authority which issued the requirement.

requirement.

requirement.

importance String 1 attr This allows to represent the importance of the

issuedBy String 1 attr This represents the person, organization or

testedItem [Traceable](#page-30-0) \* ref This assocation represents the ability to trace on

**Table 2.3: StructuredReq**

In order to support evolution and backward compatibility of the standardized model elements like port prototype blueprints, port interfaces, keyword abbreviations, SW-Cs (in ASW) or of the API of a BSW module etc. AUTOSAR supports life cycles. The meta model and the details of the application of this meta model is specified in chapter "Life

— AUTOSAR CONFIDENTIAL —

<span id="page-32-0"></span>**3 Life Cycle of AUTOSAR Definitions**

<span id="page-32-1"></span>Cycle Support" of Generic Structure Template [\[7\]](#page-8-6).

type String 1 attr This attribute allows to denote the type of

*Attribute Type Mul. Kind Note*

description [Documentation](#page-210-0) [Block](#page-210-0)

rationale [Documentation](#page-210-0) [Block](#page-210-0)

remark [Documentation](#page-210-0) [Block](#page-210-0)

[Documentation](#page-210-0)

[Block](#page-210-0)

useCase [Documentation](#page-210-0) [Block](#page-210-0)

supporting Material

33 of 250

**[TPS\_STDT\_00038] Life Cycle Support** d STDT is able to express information about the state of the blueprints by references from within a [LifeCycleInfoSet](#page-224-0). c

**[TPS\_STDT\_00064] Applied Life Cycle Information Sets on AUTOSAR provided**

The following life cycle states are applied for AUTOSAR provided model elements.

**valid** This indicates that the related entity is a valid part of the document. This is the

**draft** This indicates that the related entity is introduced newly in the model but still

**obsolete** This indicates that the related entity is obsolete and kept in the model for

**preliminary** This indicates that the related entity is preliminary in the model. It is sub-

**removed** This indicates that the related entity is removed from the model. It shall not

**shallBecomeMandatory** This indicates that the related entity should be mandatory

If an object is not referenced in a [LifeCycleInfoSet](#page-224-0), the related entity is a valid part

Note that according to [\[TPS\\_STDT\\_00064\]](#page-33-0) if there is no life cycle information for an element then it is defined that the element is valid. In other words, in general there is no need to define a [LifeCycleInfoSet](#page-224-0) with [defaultLcState](#page-224-2) "valid". Nevertheless there might be use cases when it could be useful to explicitly define such a [LifeCycleInfoSet](#page-224-0). For example if element "x" gets life cycle state "obsolete" and subsequently this is identified as an error and the life cycle returns back to "valid". This

Listing [3.1](#page-34-0) provides the ARXML representation of the life cycle according to

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

type [Referrable](#page-232-1): [lcObject](#page-223-0), respectively [useInstead](#page-224-1).

experimental. This information is published but is subject to be changed without

compatibility reasons. If this tag is set, the note shall express the recommended

ject to be changed without backwards compatibility management. An AUTOSAR release does not contain such elements. It is intended for AUTOSAR internal

be used and should not even appear in documents. An AUTOSAR release does not contain such elements. It is intended for AUTOSAR internal development.

Even if such removed elements are not included in an .arxml they can still be referenced in a [LifeCycleInfoSet](#page-224-0) by using the atpUriDef attribute of

from the semantical perspective and will become mandatory in future. It is yet left optional to avoid backwards compatibility issues. Such elements should be

<span id="page-33-0"></span>*[\(RS\\_STDT\\_00016\)](#page-14-1)*

default.

They correspond to [TPS\_GST\_00051]:

alternative solution.

provided whenever possible.

of the current model. c*[\(RS\\_STDT\\_00025\)](#page-14-2)*

could be documented in such a [LifeCycleInfoSet](#page-224-0).

[TPS\_GST\_00051] respectively [\[TPS\\_STDT\\_00064\]](#page-33-0).

development.

34 of 250

backward compatibility management.

**Models (M1)** d

<span id="page-34-0"></span>**Listing 3.1: AUTOSAR Standard [LifeCycleStateDefinitionGroup](#page-225-1)**

**<SHORT-NAME>**valid**</SHORT-NAME>**

**<SHORT-NAME>**draft**</SHORT-NAME>**

**<SHORT-NAME>**obsolete**</SHORT-NAME>**

**<TT TYPE=**"ARMetaClassRole"**>**LifeCycleInfo.remark**</TT>** shall express the

compatibility reasons. **</L-2>**

**<SHORT-NAME>**preliminary**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

default.**</L-2>**

**<LIFE-CYCLE-STATE-DEFINITION-GROUP>**

Standards**</L-4>**

**<LONG-NAME>**

**</LONG-NAME>**

**L-2>**

**<DESC>**

**</DESC>**

**<!-- LifeCycleState: draft -->**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<P>**

**</P>**

**<DESC>**

35 of 250

recommended alternative solution.**</L-1>**

**<INTRODUCTION>**

**</INTRODUCTION> </LIFE-CYCLE-STATE> <!-- LifeCycleState: preliminary --> <LIFE-CYCLE-STATE>**

**<!-- LifeCycleState: obsolete --> <LIFE-CYCLE-STATE>**

**</LIFE-CYCLE-STATE>**

**<LIFE-CYCLE-STATE>**

**</LIFE-CYCLE-STATE>**

**<!-- LifeCycleState: valid --> <LIFE-CYCLE-STATE>**

**<DESC>**

**</DESC> <LC-STATES>**

**<!-- LifeCycleStateDefinitionGroup: AutosarLifeCycleStates -->**

**<SHORT-NAME>**AutosarLifeCycleStates**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Life Cycle Definitions used in AUTOSAR

definitions used by AUTOSAR on M1 and M2 level. See also [TPS\_GST\_00051] respectively [TPS\_GST\_00064].**</**

**<L-2 L=**"EN"**>**This indicates that the related entity is a valid part of the document. This is the

**<L-2 L=**"EN"**>**This indicates that the related entity is introduced newly in the (meta) model but still experimental. This information is

**<L-2 L=**"EN"**>**This indicates that the related entity is obsolete and kept in the (meta) model for

**<L-1 L=**"EN"**>**If this life cycle state is set, the

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

backward compatibility management.**</L-2>**

published but is subject to be changed without

**<L-2 L=**"EN"**>**This set represents the life cycle

**<L-2 L=**"EN"**>**This indicates that the related entity is preliminary in the (meta) model. It is subject to be changed without backwards compatibility management. An AUTOSAR release does not contain such elements. It is intended

**<L-2 L=**"EN"**>**This indicates that the related entity is still in the (meta) model for whatever reason

. It shall not be used and should not even

**<L-1 L=**"EN"**>**An AUTOSAR release does not contain such elements. It is intended for AUTOSAR internal development. **<BR />** Removed elements are not included in an .arxml delivery but can be referenced in a LifeCycleInformationSet by

**<SHORT-NAME>**shallBecomeMandatory**</SHORT-NAME>**

provided whenever possible.**</L-2>**

**<L-2 L=**"EN"**>**This indicates that the related entity should be mandatory from the semantical

perspective and will become mandatory in future. It is yet left optional to avoid backwards compatibility issues. Such elements should be

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

for AUTOSAR internal development.**</L-2>**

**</DESC>**

**<!-- LifeCycleState: removed -->**

**<DESC>**

**</DESC>**

**<P>**

**<TT TYPE=**"ARMetaClass"**>**Referrable**</TT>**:

**</LIFE-CYCLE-STATE>**

**<LIFE-CYCLE-STATE>**

**<INTRODUCTION>**

**<TT TYPE=**"ARStereotype"**>**atpUriDef**</TT>** attributes of type

**</INTRODUCTION> </LIFE-CYCLE-STATE>**

**<LIFE-CYCLE-STATE>**

**</P>**

**<DESC>**

**</DESC>**

**</LC-STATES>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

36 of 250

**</LIFE-CYCLE-STATE>**

**</LIFE-CYCLE-STATE-DEFINITION-GROUP>**

— AUTOSAR CONFIDENTIAL —

using the

**<TT TYPE=**"ARMetaClassRole"**>**LifeCycleInfo.lcObject**</TT>**, respectively **<TT TYPE=**"ARMetaClassRole"**>**LifeCycleInfo.useInstead**</TT>**.**</L-1>**

**<!-- LifeCycleState: shallBecomeMandatory -->**

**<SHORT-NAME>**removed**</SHORT-NAME>**

appear in documents. **</L-2>**

Blueprinted Element Side (derived elements)

0..\*

«input»

VFB Interfaces

<span id="page-36-0"></span>**4 The Principles of Blueprints**

Blueprint Side

1

VFB AUTOSAR Standard Package

1 «SPEM\_Aggregation»

> AUTOSAR Specification of Application Interfaces

interfaces (namely [PortInterface](#page-229-0)s).

figure [4.2.](#page-37-0) It is based on three entities:

37 of 250

<span id="page-36-1"></span>**4.1 Abstract pattern for Blueprints**

*[RS\\_STDT\\_00001\)](#page-13-3)*

<span id="page-36-2"></span>**[TPS\_STDT\_00002] The Principles of Blueprints** d This chapter describes the support of the AUTOSAR meta-model for the pre-definition of model elements taken as the basis for further modeling. These pre-definitions are called blueprints. c*[\(](#page-13-3)*

For example, an authoring tool provides the such predefined [PortInterface](#page-229-0) as a

Derive From Blueprint

«output»

Blueprint Blueprinted Element

BluePrint Validation Report

Define VFB Interfaces

<span id="page-36-3"></span>**Figure 4.1: Blueprint methodology approach**

Figure [4.1](#page-36-3) illustrates the usecase. The blueprint is on one hand used as an input to derive objects (DeriveFromBlueprint) and later also used to validate the derived objects. As an example the figure shows that the application interfaces are used to derive VFB

The blueprint approach is represented by the abstract blueprint structure as shown in

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

«output» 0..1 «input» 1..\*

Validate Blueprinted Element

«output»

kind of toolbox from which the definitions can be copied to a project.

«input»

«input»

• **Blueprint**, represented by [AtpBlueprint](#page-44-0), acts as the predefinition of the ele-

But there might be additional elements to support the fact that it is a blueprint. An example for this is that [PortPrototypeBlueprint](#page-73-0) also specifies [initValue](#page-73-1)s which is not the case for [PortPrototype](#page-230-0) which get their initial values from

• **Blueprinted Element**, represented by [AtpBlueprintable](#page-44-1), acts as the element which was derived from the Blueprint. These elements are derived from blueprints mainly by copy and refine. This "refine" may add further attribute values, update [shortName](#page-232-0) etc. The details of possible refinements are specified

Note that the subsequent processing of blueprinted elements (e.g. RTE genera-

• **Blueprint Mapping**, represented by [AtpBlueprintMapping](#page-44-2), acts as a reference between blueprints and their derived elements. The main purpose of this

**–** provide the ability to validate for each derived element that they conform to

Identifiable

BlueprintPolicySingle «atpMixed»

+blueprintPolicy 0..\*

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

BlueprintPolicy + attributeName :String

BlueprintPolicyNotModifiable

BlueprintPolicyModifiable

DocumentationBlock

+blueprintDerivationGuide 0..1

Identifiable

AtpBlueprint

BlueprintPolicyList

+ maxNumberOfElements :PositiveInteger + minNumberOfElements :PositiveInteger

«atpVariation»

<span id="page-37-0"></span>1

«atpAbstract» +/atpBlueprintedElement

of [AtpBlueprint](#page-44-0). An example is given in figure [4.3.](#page-38-2)

«atpAbstract,atpUriDef»

+/atpBlueprint 1

AtpBlueprintable

**Figure 4.2: Abstract Blueprint Structure**

Meta-classes for elements eligible for blueprinting are defined as specializations of [AtpBlueprintable](#page-44-1) while meta-classes for blueprints are defined as specializations

— AUTOSAR CONFIDENTIAL —

**–** reflect the fact that the derived elements are part of a common concept.

ment. Basically it follows the same structure as the derived elements.

appropriate ComSpecs.

blueprint mapping is to

the blueprint.

BlueprintMappingSet

ARElement

AtpBlueprintMapping

+blueprintMap 0..\*

38 of 250

for each blueprint individually.

tion) do not refer to the blueprints anymore.

ARElement AtpStructureElement PortPrototypeBlueprint

BlueprintMapping

<span id="page-38-2"></span>**Figure 4.3: Port Blueprints as an example for separate meta-classes for Blueprint and**

<span id="page-38-1"></span>**[TPS\_STDT\_00072] Same Meta Class For Blueprints and Derived Objects** d For most of the elements eligible for blueprinting, no extra meta-class is required because the same meta-class applies for blueprints and blueprinted elements. The meta-class of such an element inherits from both [AtpBlueprint](#page-44-0) and [AtpBlueprintable](#page-44-1). c

**[TPS\_STDT\_00041] Constraints may be violated in Blueprints** d For blueprints using the same meta-class as the derived objects, the constraints defined for these ob-

• Referenced objects may not exist. Strictly speaking, references in blueprints can

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

AtpBlueprintMapping

AtpPrototype

AtpBlueprintable

+derivedObject 1

«atpAbstract»

Identifiable

{redefines atpBlueprintedElement}

PortPrototype

+/atpBlueprintedElement 1

Identifiable

<span id="page-38-0"></span>*[\(RS\\_STDT\\_00017\)](#page-14-3)* An example is given in figure [4.4.](#page-39-2)

jects may be violated by the blueprints such as:

all be considered as atpUriDef

c*[\(RS\\_STDT\\_00002,](#page-13-4) [RS\\_STDT\\_00006,](#page-13-5) [RS\\_STDT\\_00007\)](#page-13-6)*

• Required attributes may be missing.

AtpBlueprint

{redefines atpBlueprint}

«atpAbstract,atpUriDef»

+/atpBlueprint 1

+blueprint 1

**blueprinted Element**

39 of 250

Identifiable

{redefines atpBlueprintedElement}

AtpBlueprintable

«atpAbstract»

+derivedObject 1

ARElement AtpType

+/atpBlueprintedElement 1

Identifiable

«atpAbstract,atpUriDef»

+ isService :Boolean

<span id="page-39-1"></span>[tifier](#page-55-2).[namePattern](#page-56-1) resp. [CIdentifier](#page-56-2).[namePattern](#page-56-3).

modifiable during the blueprinting (see listing [4.1\)](#page-40-1).

AtpBlueprintMapping

PortInterface

<span id="page-39-2"></span>**Figure 4.4: PortInterface Blueprints as an example for using the same meta-class for**

<span id="page-39-0"></span>**[TPS\_STDT\_00033] Recognize Blueprints** d According to [\[7\]](#page-8-6) the blueprints reside in a package of [category](#page-221-1) "BLUEPRINT". Downstream AUTOSAR Tools such as RTEgenerator shall ignore Elements living in a package of [category](#page-221-1) "BLUEPRINT". c

Blueprints are specializations of [AtpBlueprint](#page-44-0). Introduction of standardization therefore does not introduce compatibility problems to existing templates. Note that since AUTOSAR 4.0.3 AtpBlueprint.shortNamePattern is replaced by [Iden-](#page-55-2)

**[TPS\_STDT\_00032] BlueprintPolicy** d Blueprintable elements shall be characterized

• [BlueprintPolicyNotModifiable](#page-45-0) means, that the related attribute is not

• [BlueprintPolicyList](#page-45-1) means, that the related attribute is modifiable during the blueprinting. It applies only to an attribute with upper multiplicity greater than

• [BlueprintPolicySingle](#page-46-1) means, that the related attribute is modifiable during the blueprinting. It applies only to an attribute with upper multiplicity equal 1 (see

**[constr\_2590] One BlueprintPolicy is allowed** d For each attribute of a blueprint, at

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

by BlueprintPolicy to indicate whether they will be modifiable or not modifiable.

+ serviceKind :ServiceProviderEnum [0..1]

BlueprintMapping

AtpBlueprint

+/atpBlueprint 1

{redefines atpBlueprint}

+blueprint 1

**Blueprint and blueprinted Element**

*[\(RS\\_STDT\\_00006,](#page-13-5) [RS\\_STDT\\_00007\)](#page-13-6)*

1 (see listing [4.2\)](#page-41-0).

<span id="page-39-4"></span>most one [BlueprintPolicy](#page-44-3) is allowed. c*()*

listing [4.3\)](#page-41-1).

<span id="page-39-3"></span>c*[\(RS\\_STDT\\_00040\)](#page-15-5)*

40 of 250

**[constr\_2591] BlueprintPolicyNotModifiable** d If [BlueprintPolicyNotModifi](#page-45-0)[able](#page-45-0) is assigned to an attribute, then during blueprinting it is not allowed to modify the

<span id="page-40-3"></span>**[constr\_2592] No BlueprintPolicy** d If no [BlueprintPolicy](#page-44-3) is assigned to an attribute, then arbitrary modifications are allowed while deriving from the blueprint. c

**[constr\_2593] Expression for identifying the attribute a BlueprintPolicy relates to** d The expression language for identifying the related attribute of a [BlueprintPolicy](#page-44-3) is a subset version of xpath, see [\[8\]](#page-8-7). For navigation over the model we use the names

<span id="page-40-0"></span>**[TPS\_STDT\_00039] Xpath Expressions for [BlueprintPolicy](#page-44-3)** d The [Blueprint-](#page-44-3)[Policy](#page-44-3) uses a subset of xpath expressions described in Table [4.1.](#page-40-2) Other xpath expressions shall not be use to avoid complexity. The root node is the blueprint owning

@<attribute>='<value>' Selects an element node, which has the <attribute> set to

**Table 4.1: Allowed xpath expressions in [BlueprintPolicy](#page-44-3)**

The xpath expression [n] in Table [4.1](#page-40-2) starts with [1] due to the XML Path Language Specification [\[8\]](#page-8-7). The use of [n] is only allowed for ordered elements. One

In listing [4.1](#page-40-1) the root node is selected by the nodename (COMPU-INTERNAL-TO-PHYS). In listing [4.2](#page-41-0) the root node is selected by nodename/nodename/\* (COMPU-

**Listing 4.1: Example for BlueprintPolicyNotModifiable**

**<ATTRIBUTE-NAME>**COMPU-INTERNAL-TO-PHYS**</ATTRIBUTE-NAME>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x00**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x00**</UPPER-LIMIT>**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<SHORT-NAME>**Dem\_DebounceResetStatusType**</SHORT-NAME>**

text()='<value>' Selects an element node, which contains the text <value>

nodename Selects all nodes with the name "nodename"

<value>

value of the attribute and all it contained content. c*()*

the [BlueprintPolicy](#page-44-3). c*[\(RS\\_STDT\\_00040\)](#page-15-5)*

@ Selects attributes

/ Selects from the root node

\* Matches any element node [n] Selects the n-th element node

[BlueprintPolicy](#page-44-3) can refine more than one attribute.

<span id="page-40-1"></span>INTERNAL-TO-PHYS/COMPU-SCALES/\*).

**<CATEGORY>**TEXTTABLE**</CATEGORY>**

**<BLUEPRINT-POLICY-NOT-MODIFIABLE>**

**</BLUEPRINT-POLICY-NOT-MODIFIABLE>**

**<COMPU-METHOD>**

41 of 250

**<BLUEPRINT-POLICYS>**

**</BLUEPRINT-POLICYS> <COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES> <COMPU-SCALE>**

<span id="page-40-2"></span>**Path Expressions Description**

<span id="page-40-4"></span>*()*

as they are used in XML. c*()*

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-INTERNAL-TO-PHYS>**

**<CATEGORY>**TEXTTABLE**</CATEGORY>**

**<BLUEPRINT-POLICY-LIST>**

<span id="page-41-0"></span>**</COMPU-METHOD>**

**<COMPU-METHOD>**

**<BLUEPRINT-POLICYS>**

**NAME>**

**<P>**

**</P> <P>**

**</P> <P>**

**</P>**

**</BLUEPRINT-POLICYS> <COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES> <COMPU-SCALE>**

**<VT>**DEM\_DEBOUNCE\_STATUS\_FREEZE**</VT>**

**<VT>**DEM\_DEBOUNCE\_STATUS\_RESET**</VT>**

**<SHORT-NAME>**Dcm\_SecLevelType**</SHORT-NAME>**

**<L-1 L=**"EN"**>**0x00 is locked**</L-1>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE>**

**<VT>**DCM\_SEC\_LEV\_LOCKED**</VT>**

<span id="page-41-1"></span>The listing [4.3](#page-41-1) illustrates the use of [BlueprintPolicySingle](#page-46-1).

**</BLUEPRINT-POLICY-LIST>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-INTERNAL-TO-PHYS>**

**<PORT-PROTOTYPE-BLUEPRINT>**

**</COMPU-METHOD>**

42 of 250

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x01**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x01**</UPPER-LIMIT>**

**Listing 4.2: Example for BlueprintPolicyList**

**<ATTRIBUTE-NAME>**COMPU-INTERNAL-TO-PHYS/COMPU-SCALES/\***</ATTRIBUTE-**

**<L-1 L=**"EN"**>**0x01...0x3F is configuration dependent**</L-1>**

**<L-1 L=**"EN"**>**0x40...0xFF is Reserved by Document**</L-1>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x00**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x00**</UPPER-LIMIT>**

**Listing 4.3: Example for BlueprintPolicySingle**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**AFbForCmft**</SHORT-NAME>**

**<MAX-NUMBER-OF-ELEMENTS>**3**</MAX-NUMBER-OF-ELEMENTS>**

**<LONG-NAME>**

**</LONG-NAME>**

**<BLUEPRINT-POLICYS>**

**<P>**

**</P>**

**</BLUEPRINT-POLICYS>**

**</PORT-PROTOTYPE-BLUEPRINT>**

**<BLUEPRINT-POLICY-SINGLE>**

**</BLUEPRINT-POLICY-SINGLE>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE>**

<span id="page-42-0"></span>NAME[@NAME-PATTERN='{Name}\_AsymDecrypt']).

**<BLUEPRINT-POLICY-SINGLE>**

**</BLUEPRINT-POLICY-SINGLE>**

**<P>**

**</P>**

**<P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

43 of 250

**SHORT-NAME>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE>**

<span id="page-42-1"></span>This results in the selection of the element node illustrated in listing [4.5.](#page-42-1)

**<DESC>**

**</DESC>**

**>**

**<L-4 L=**"EN"**>**Acceleration Feedback for Comfort**</L-4>**

**<ATTRIBUTE-NAME>**INTERFACE-REF**</ATTRIBUTE-NAME>**

with the same shortname.**</L-1>**

**<INTERFACE-REF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/

is used for comfort reasons.**</L-2>**

**<L-2 L=**"EN"**>**Cluster of information regarding acceleration and acceleration saturation feedbacks from Vehicle Longitudinal Control (VLC) to Adaptive Cruise Control (ACC). This information

**<L-1 L=**"EN"**>**Shall only refer to an interface of vendor xyz

AISpecification/PortInterfaces\_Blueprint/AFbForCmft1**</INTERFACE-REF**

**<ATTRIBUTE-NAME>**PORTS/P-PORT-PROTOTYPE/SHORT-NAME[@NAME-PATTERN='{Name}\_AsymDecrypt']**</ATTRIBUTE-NAME>**

> **<L-1 L=**"EN"**>**Name = {ecuc(Csm/CsmAsymDecrypt/ CsmAsymDecryptConfig.SHORT-NAME)}**</L-1>**

**<SHORT-NAME NAME-PATTERN=**"{Name}\_AsymDecrypt"**>**AsymDecrypt**</**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<PROVIDED-INTERFACE-TREF DEST=**"CLIENT-SERVER-INTERFACE"**>**/ AUTOSAR/Csm/ClientServerInterfaces\_Blueprint/ CsmAsymDecrypt**</PROVIDED-INTERFACE-TREF>**

In listing [4.4](#page-42-0) the [BlueprintPolicySingle](#page-46-1) selects an element node with attribute which equals a defined string (PORTS/P-PORT-PROTOTYPE/SHORT-

**Listing 4.4: Example for BlueprintPolicySingle with attribute name pattern**

**Listing 4.5: Selected element node <SHORT-NAME>**

In listing [4.6](#page-43-0) the [BlueprintPolicySingle](#page-46-1) selects an element node which contains a defined text pattern (OPERATIONS/CLIENT-SERVER-OPERATION[SHORT-

— AUTOSAR CONFIDENTIAL —

NAME/text()="ReadData"]/ARGUMENTS/ARGUMENT-DATA-PROTOTYPE[SHORT-

**Listing 4.6: Example for BlueprintPolicySingle with text pattern**

SHORT-NAME/text()="Data"]**</ATTRIBUTE-NAME>**

This results in the selection of the element node (ARGUMENTS/ARGUMENT-DATA-PROTOTYPE/SHORT-NAME) with SHORT-NAME equal to 'Data' in case (CLIENT-

**Listing 4.7: Example for BlueprintPolicySingle with text pattern**

**<L-1 L=**"EN"**>**The server is not allowed to return

E\_NOT\_OK, but shall always provide a valid data value (e.g. a default/replacement value in an errorcase) to Dcm/Dem nevertheless the signature of the operation includes E\_NOT\_OK to ensure compatibility between server runnable and RTE Call API, since the RTE may return negative Std\_Return values in certain cases (e.g. partition of server stopped)**</L-1>**

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/Dem /ImplementationDataTypes\_Blueprint/DataArrayType**</**

**<POSSIBLE-ERROR-REF DEST=**"APPLICATION-ERROR"**>**/AUTOSAR/Dem/ ClientServerInterfaces\_Blueprint/DataServices/E\_OK**</**

**<POSSIBLE-ERROR-REF DEST=**"APPLICATION-ERROR"**>**/AUTOSAR/Dem/ ClientServerInterfaces\_Blueprint/DataServices/E\_NOT\_OK**<**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-43-1"></span>SERVER-OPERATION/SHORT-NAME) is equal to 'ReadData', see listing [4.7.](#page-43-1)

**<SHORT-NAME>**ReadData**</SHORT-NAME>**

**<ARGUMENT-DATA-PROTOTYPE>**

**TYPE-TREF>**

**</ARGUMENT-DATA-PROTOTYPE>**

**POSSIBLE-ERROR-REF>**

**/POSSIBLE-ERROR-REF>**

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>**Data**</SHORT-NAME>**

**<DIRECTION>**OUT**</DIRECTION>**

**<L-1 L=**"EN"**>**Data = {ecuc(Dem/DemGeneral/ DemDataElementClass.SHORT-NAME)}**</L-1>**

**<ATTRIBUTE-NAME>**OPERATIONS/CLIENT-SERVER-OPERATION[SHORT-NAME /text()="ReadData"]/ARGUMENTS/ARGUMENT-DATA-PROTOTYPE[

**<BLUEPRINT-POLICY-SINGLE>**

**</BLUEPRINT-POLICY-SINGLE>**

**<CLIENT-SERVER-OPERATION>**

**<INTRODUCTION> <P>**

**</P> </INTRODUCTION> <ARGUMENTS>**

**</ARGUMENTS>**

**</OPERATIONS>**

44 of 250

**<POSSIBLE-ERROR-REFS>**

**</POSSIBLE-ERROR-REFS> </CLIENT-SERVER-OPERATION>**

**<P>**

**</P>**

**<OPERATIONS>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE>**

<span id="page-43-0"></span>NAME/text()="Data"]).

*Class* **AtpBlueprint (abstract)**

*Class* **AtpBlueprintable (abstract)**

blueprintP olicy

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to act as a Blueprint. As this class is an abstract one, particular blueprint meta-classes inherit from this one.

<span id="page-44-0"></span>[BlueprintPolicy](#page-44-3) \* aggr This role indicates whether the blueprintable

<span id="page-44-1"></span>**Table 4.2: AtpBlueprint**

<span id="page-44-2"></span>**Table 4.3: AtpBlueprintable**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to express a particular mapping between a

Particular mappings are defined by specializations of this meta-class.

<span id="page-44-3"></span>**Table 4.4: AtpBlueprintMapping**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to indicate whether blueprintable elements will

[AtpBlueprint](#page-44-0) 1 ref This represents the blueprint.

blueprint and an element derived from this blueprint.

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to be derived from a Blueprint. As this class is an abstract one, particular blueprintable meta-classes inherit from this one.

element will be modifiable or not motifiable.

**Stereotypes:** atpAbstract; atpUriDef **Tags:** xml.sequenceOffset=50

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

1 ref This represents the bluprinted elements which shall be mapped to the blueprint.

> **Stereotypes:** atpAbstract **Tags:** xml.sequenceOffset=60

*Base* ARObject, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Base* ARObject, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note* – – – – –

*Class* **AtpBlueprintMapping (abstract)**

*Attribute Type Mul. Kind Note*

[AtpBlueprintabl](#page-44-1)

*Class* **BlueprintPolicy (abstract)**

be modifiable or not modifiable.

*Attribute Type Mul. Kind Note*

*Base* ARObject

[e](#page-44-1)

*Base* ARObject

atpBluepri

atpBluepri ntedEleme

nt

nt

45 of 250

BlueprintPolicy. For navigation over the model a

maximum number is not constraint it shall be set

**Tags:** vh.latestBindingTime=blueprintDerivation

minimum number is not constraint it shall be set to

**Tags:** vh.latestBindingTime=blueprintDerivation

subset of xpath expressions is used.

*Attribute Type Mul. Kind Note*

*Class* **BlueprintPolicyList**

String 1 attr This identifies the related attribute of a

<span id="page-45-1"></span>**Table 4.5: BlueprintPolicy**

PositiveInteger 1 attr Maximum number of elements in list. If the

Time

Time

<span id="page-45-2"></span>**Table 4.6: BlueprintPolicyList**

<span id="page-45-0"></span>**Table 4.7: BlueprintPolicyModifiable**

**Table 4.8: BlueprintPolicyNotModifiable**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure *Note* The class represents that the related attribute is not modifiable during the blueprinting.

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure *Note* The class represents that the related attribute is modifiable during the blueprinting.

PositiveInteger 1 attr Minimum number of elements in the list. If the

"undefined".

to "undefined".

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

0..1 aggr This role offers the possibility to give addtional information to the policy.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure *Note* The class represents that the related attribute is modifiable during the blueprinting. It

applies only to attribute with upper multiplicity greater than 1.

*Base* ARObject, [BlueprintPolicy,](#page-44-3) [BlueprintPolicyModifiable](#page-45-2)

*Attribute Type Mul. Kind Note*

*Class* **BlueprintPolicyModifiable (abstract)**

*Attribute Type Mul. Kind Note*

*Base* ARObject, [BlueprintPolicy](#page-44-3)

[Block](#page-210-0)

[Documentation](#page-210-0)

*Class* **BlueprintPolicyNotModifiable**

*Attribute Type Mul. Kind Note* – – – – –

*Base* ARObject, [BlueprintPolicy](#page-44-3)

attributeNa

<span id="page-45-3"></span>maxNumb erOfEleme

<span id="page-45-4"></span>minNumbe rOfElemen

blueprintD erivationG uide

46 of 250

nts

ts

me

*Class* **BlueprintPolicySingle**

[BlueprintMappingSet](#page-47-2).

47 of 250

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure *Note* The class represents that the related attribute is modifiable during the blueprinting. It

**Table 4.9: BlueprintPolicySingle**

In many cases it will be necessary to identify the relationship of a blueprinted element (e.g. [PortPrototype](#page-230-0)) to the corresponding blueprint (e.g. [PortPrototype-](#page-73-0)[Blueprint](#page-73-0)) after the blueprinted element has been created according to the blueprint.

For this purpose it would theoretically be possible to establish a reference from [Atp-](#page-44-1)[Blueprintable](#page-44-1) to [AtpBlueprint](#page-44-0) that identifies the pair of related model artifacts. However, this kind of information is relevant only in a narrow scope and does - as

Therefore, a [AtpBlueprintMapping](#page-44-2) is introduced which refers to both [Atp-](#page-44-1)[Blueprintable](#page-44-1) and [AtpBlueprint](#page-44-0) (see figure [4.2\)](#page-37-0). The [AtpBlueprintMap](#page-44-2)[ping](#page-44-2) is in turn aggregated at a container for the creation of blueprint mappings, the

In previous AUTOSAR Releases a specialization of [AtpBlueprintMapping](#page-44-2) was created for each particular meta class eligible for blueprinting. This has been replaced by

<span id="page-46-2"></span><sup>1</sup>For compatibility reasons, the abstract patten was not changed. The previous specializations Port-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

InterfaceBlueprintMapping and PortPrototypeBlueprintMapping are removed.

[1](#page-46-2) .

<span id="page-46-1"></span>applies only to attribute with upper multiplicity equal 1.

<span id="page-46-0"></span>**4.2 Mapping of Blueprints to blueprinted Elements**

mentioned before - not impact the downstream model handling.

one particular specialization ([BlueprintMapping](#page-192-0))

*Base* ARObject, [BlueprintPolicy,](#page-44-3) [BlueprintPolicyModifiable](#page-45-2)

*Attribute Type Mul. Kind Note* – – – – –

Identifiable

{redefines atpBlueprint}

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintMapping

**Tags:** atp.recommendedPackage=BlueprintMappingSets

<span id="page-47-2"></span>"blueprint" that has been taken for their creation.

BlueprintMapping

**Figure 4.5: Mapping of Derived Objects and their Blueprints**

<span id="page-47-4"></span>**[constr\_2566] Blueprintmapping shall map appropriate elements** d [BlueprintMapping](#page-192-0) shall map elements which represent a valid pair of blueprint / derived object. In most of the cases this means that [blueprint](#page-192-1) and [derivedObject](#page-192-2)

*Note* This represents a container of mappings between "actual" model elements and the

*Base* [ARElement,](#page-186-2) ARObject, CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

set.

**Table 4.10: BlueprintMappingSet**

<span id="page-47-0"></span>**4.3 General Rules for Compliance of blueprint and blueprinted el-**

<span id="page-47-1"></span>**[TPS\_STDT\_00005] Compliance with Blueprints** d Constraints [\[constr\\_2554\]](#page-47-3) and [\[TPS\\_STDT\\_00087\]](#page-48-2) apply in general for the compliance of blueprints with the derived

— AUTOSAR CONFIDENTIAL —

AtpBlueprintMapping

+blueprintMap 0..\*

BlueprintMappingSet

ARElement

Identifiable

{redefines atpBlueprintedElement}

\* aggr This represents a particular blueprint map in the

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

AtpBlueprintable

«atpAbstract»

+/atpBlueprintedElement 1

+derivedObject 1

AtpBlueprint

«atpAbstract,atpUriDef» +/atpBlueprint 1

+blueprint 1

shall refer to objects of the same meta-class. c*()*

[PackageableElement,](#page-229-1) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

[AtpBlueprintMa](#page-44-2)

[pping](#page-44-2)

**ement**

<span id="page-47-3"></span>objects. c*[\(RS\\_STDT\\_00017\)](#page-14-3)*

*Class* **BlueprintMappingSet**

blueprintM

ap

48 of 250

**[constr\_2554] Derived objects shall match the blueprints** d Unless specified explic-

<span id="page-48-2"></span>**[TPS\_STDT\_00087] Derived objects may have more attributes than the blueprints** d Unless specified explicitly otherwise, derived objects may have more attributes than

• additional values if the upper multiplicity of the attribute in the meta-model is

• those specified by the related templates but not specified in the blueprint

<span id="page-48-0"></span>**[TPS\_STDT\_00085] Compatibility of [longName](#page-226-1), [desc](#page-221-2) and [introduction](#page-222-0) of blueprint and blueprinted element** d Elements derived from blueprints are allowed

Note that [\[TPS\\_STDT\\_00085\]](#page-48-0) includes the ability to add text in a further language.

Note that [introduction](#page-222-0) should not be used to describe the derivation of objects from the blueprint. This is done in [blueprintCondition](#page-52-0) resp. [blueprintValue](#page-55-3). See

**[TPS\_STDT\_00086] Specify a name pattern in blueprints** d For each blueprint, a [namePattern](#page-56-1) shall be specified if the [shortName](#page-232-0) respectively a symbol is not fixed but intended to be defined when objects are derived from a blueprint. This is used to verify the appropriate naming of the derived objects ([\[constr\\_2553\]](#page-48-3)). c

**[constr\_2553] [shortName](#page-232-0) shall follow the pattern defined in the Blueprint** d The [shortName](#page-232-0) respectively symbol of the derived objects shall follow the pattern defined

<span id="page-48-5"></span>**[constr\_2570] No Blueprints in system descriptions** d There shall be no blueprints in system descriptions. In consequence of this blueprint elements shall be referenced only from blueprints and [AtpBlueprintMapping](#page-44-2)s. Due to atpUriDef, the references from [AtpBlueprintMapping](#page-44-2) do not need to be resolved in system descrip-

<span id="page-48-4"></span>**[constr\_2571] Outgoing references from Blueprints** d Note that outgoing references from Blueprints are basically not limited. Practically, references to objects living in a

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

in [namePattern](#page-56-1) of the blueprint according to [\[TPS\\_STDT\\_00086\]](#page-48-1) c*()*

package of category EXAMPLE should not occur. c*()*

itly otherwise, the attributes of the blueprint shall appear in the derived objects.

As an exception [namePattern](#page-56-1) may **not** be copied. c*()*

the blueprints. Such attributes can be

greater than 1

• change [longName](#page-226-1)

• change [introduction](#page-222-0)

<span id="page-48-1"></span>[\[TPS\\_STDT\\_00048\]](#page-50-2) for details.

• change [desc](#page-221-2)

c*[\(RS\\_STDT\\_00017\)](#page-14-3)*

<span id="page-48-3"></span>*[\(RS\\_STDT\\_00017\)](#page-14-3)*

tions. c*()*

49 of 250

c*[\(RS\\_STDT\\_00017\)](#page-14-3)*

to

> <<Standard>> y

> > (2)

(2)

<<derived>> obj2

<<Blueprint>> bp2

Reason for [\[constr\\_2571\]](#page-48-4) is the fact that these examples then also shall exist in the target system description but not as example. In such a case the example would take

Figure [4.6](#page-49-2) illustrates a scenario with standardized objects, blueprints and project re-

(3)

(3)

**Figure 4.6: Relations between Blueprints, "Derived Objects" and "Standardized Objects"**

**[TPS\_STDT\_00051] Handling references when deriving objects from blueprints** d

• Blueprints may reference standardized objects. These references also exist in

• Blueprints may reference other blueprints (3). These references need to be replaced in order to meet [\[constr\\_2546\]](#page-49-3). Therefore a reference from a derived

• Blueprints may contain references to arbitrary objects (4). According to [\[TPS\\_STDT\\_00041\]](#page-38-0) it is allowed that these objects even do not exist. Nevertheless to meet [\[constr\\_2554\]](#page-47-3) such references shall be copied to the derived objects

and the referenced objects shall exist in the target system description.

**[TPS\_STDT\_00034] Integrity of Blueprints** d The integrity of blueprints can be established by applying references to blueprints of related objects. For example, a blueprint of a [BswModuleDescription](#page-196-0) may refer to a blueprint of [BswModuleEn-](#page-200-0)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-49-0"></span>This diagram in particular illustrates how references in blueprints shall be handled:

<<derived from> <<derived from>

 )

forbidden

(

(4) obj\_x

the role of a blueprint.

<<Standard>> x

(1)

<<derived>> obj1

<<Blueprint>> bp1

<span id="page-49-2"></span>obj\_x

(4)

the derived objects (1), (2).

<span id="page-49-1"></span>c*[\(RS\\_STDT\\_00013,](#page-14-4) [RS\\_STDT\\_00017\)](#page-14-3)*

<span id="page-49-3"></span>[try](#page-200-0). c*[\(RS\\_STDT\\_00027\)](#page-14-5)*

50 of 250

object to a blueprint is not allowed.

lated objects.

(1)

**[constr\_2546] References in derived model elements** d Model elements derived

Note: A blueprint may refer to another blueprint. When deriving objects such a reference shall be replaced such that the new reference target is an object derived from the

**[TPS\_STDT\_00065] Nested Blueprint Can be Used as Blueprint of its own** d If specialization of [AtpBlueprint](#page-44-0) aggregates specialization of [AtpBlueprint](#page-44-0), then the such aggregated specialization of [AtpBlueprint](#page-44-0) acts as a blueprint on its own and can be derived beyond the context of objects derived from the aggregating specialization of [AtpBlueprint](#page-44-0). This definition allows to create blueprints which are not

In other words, If a blueprint contains blueprints, the "inner" blueprints can be derived independent from derived objects of the "outer" blueprint. c*[\(RS\\_STDT\\_00001,](#page-13-3)*

**[TPS\_STDT\_00047] Ignore Blueprint Attributes in Non Blueprints** d AUTOSAR Tools which do not process blueprints such as RTE-generator shall ignore [Identi-](#page-55-2)

The attributes [Identifier](#page-55-2).[namePattern](#page-56-1) resp. [CIdentifier](#page-56-2).[namePattern](#page-56-3) should be removed when deriving objects from blueprints. c*[\(RS\\_STDT\\_00003,](#page-13-7)*

**[TPS\_STDT\_00048] Express Decisions when Deriving Objects** d Applying [VariationPoint](#page-52-1) is a suitable way to express intended decisions to be made when deriving objects from blueprints. In this case the value of the UML tag vh.latestBindingTime is blueprintDerivationTime and [Vari](#page-52-1)[ationPoint](#page-52-1).[blueprintCondition](#page-52-0) respectively [AttributeValueVariation-](#page-54-0)[Point](#page-54-0).[blueprintValue](#page-55-3) shall be used to express the intended derivation. c

**[TPS\_STDT\_00028] Resolving [VariationPoint](#page-52-1) in Blueprints** d If a [Varia](#page-52-1)[tionPoint](#page-52-1) has only [blueprintValue](#page-55-3) respectively [blueprintCondition](#page-52-0) but not [swSyscond](#page-52-2) nor [postBuildVariantCondition](#page-52-3) it shall be resolved when deriving elements. c*[\(RS\\_STDT\\_00014,](#page-14-0) [RS\\_STDT\\_00015,](#page-14-8) [RS\\_STDT\\_00019,](#page-14-7)*

• Even if [BindingTimeEnum](#page-191-0) does not contain the value blueprintDerivationTime, there are still [VariationPoint](#page-52-1)s which shall be bound on blueprint derivation. This is specified as blueprintDerivationTime in the UML tag

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

Please refer to Generic Structure Template [\[7\]](#page-8-6) for the following aspects:

vh.latestBindingTime at the variation point in the meta model.

from blueprints shall never refer to model elements that are blueprints. c*()*

<span id="page-50-0"></span>corresponding reference target in the blueprint.

<span id="page-50-1"></span>See chapter [5.8](#page-64-0) for an use case of [\[TPS\\_STDT\\_00065\]](#page-50-0).

[fier](#page-55-2).[namePattern](#page-56-1) resp. [CIdentifier](#page-56-2).[namePattern](#page-56-3).

<span id="page-50-2"></span>*[RS\\_STDT\\_00004,](#page-13-8) [RS\\_STDT\\_00006,](#page-13-5) [RS\\_STDT\\_00007\)](#page-13-6)*

<span id="page-50-3"></span>*[\(RS\\_STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00018,](#page-14-6) [RS\\_STDT\\_00019\)](#page-14-7)*

specializations of [ARElement](#page-186-2).

*[RS\\_STDT\\_00033\)](#page-15-6)*

*[RS\\_STDT\\_00020\)](#page-14-9)*

51 of 250

> «enumeration» BindingTimeEnum systemDesignTime codeGenerationTime preCompileTime linkTime

«enumeration» AdditionalBindingTimeEnum blueprintDerivationTime postBuild

MultiLanguageOverviewParagraph

Sdg

+ gid :NameToken

• In [constr\_2537] [VariationPoint](#page-52-1) is limited to [SwComponentType](#page-240-0), [BswMod](#page-196-0)[uleDescription](#page-196-0), [Documentation](#page-210-1), even if the meta model supports variation

**[constr\_2564] [VariationPoint](#page-52-1) in Blueprints of [PackageableElement](#page-229-1)** d To support standardization, constraint [constr\_2537] in [\[7\]](#page-8-6) is relaxed for blueprints. This means in particular, that all [PackageableElement](#page-229-1)s which inherit from [AtpBlueprint](#page-44-0) and live in a package of category BLUEPRINT may have a

In this case vh.latestBindingTime is considered as blueprintDerivationTime even if the meta model still states systemDesignTime for [Pack-](#page-229-1)

• See [constr\_2557]: System configurations shall not contain [VariationPoint](#page-52-1)s

• [constr\_2558]: If vh.latestBindingTime is blueprintDerivationTime

• See [constr\_2559]: [VariationPoint](#page-52-1)s shall not be nested. In particular this means that there shall not exist a [VariationPoint](#page-52-1) within the [Documenta-](#page-210-0)

> ARElement AtpDefinition

vh.latestBindingtime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

+desc 0..1

> +sdg 0..1

PostBuildVariantCriterion

**Figure 4.7: Variation Point**

— AUTOSAR CONFIDENTIAL —

PostBuildVariantCondition

«atpVariation» + value :Integer

with vh.latestBindingTime set to blueprintDerivationTime.

then there shall only be [blueprintCondition](#page-52-0)/[blueprintValue](#page-55-3).

[tionBlock](#page-210-0) in the role [blueprintCondition](#page-52-0) in a [VariationPoint](#page-52-1).

• See [constr\_2567]: Attribute Value Blueprints should contain undefined.

VariationPoint

+swSyscond 0..1 +postBuildVariantCondition 0..\*

SwSystemconstDependentFormula «atpMixedString» BlueprintFormula

+blueprintCondition 0..1 +matchingCriterion 1

+formalBlueprintCondition 0..1

<span id="page-51-0"></span>point on any [PackageableElement](#page-229-1).

[VariationPoint](#page-52-1).

[ageableElement](#page-229-1). c*()*

+ shortLabel :Identifier [0..1]

SwSystemconstDependentFormula ConditionByFormula + bindingTime :BindingTimeEnum

> «atpMixed» DocumentationBlock

52 of 250

See chapter [5](#page-61-1) for such elements.

*Class* **VariationPoint**

*Base* ARObject

<span id="page-52-0"></span>blueprintC ondition

formalBlue printCondit

<span id="page-52-3"></span>postBuildV ariantCond ition

<span id="page-52-2"></span>swSyscon

d

53 of 250

ion

desc MultiLanguage

aph

[Block](#page-210-0)

[a](#page-192-3)

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mul. Kind Note*

OverviewParagr

[Documentation](#page-210-0)

[BlueprintFormul](#page-192-3)

PostBuildVarian tCondition

ConditionByFor

mula

to true and each postBuildVariantCriterion is fulfilled.

*Note* This meta-class represents the ability to express a "structural variation point". The

<span id="page-52-1"></span>container of the variation point is part of the selected variant if swSyscond evaluates

variation point.

0..1 aggr This allows to describe shortly the purpose of the

0..1 aggr This represents a description that documents how

the variation point shall be resolved when deriving

Note that variationPoints are not allowed within a

blueprintCondition. It is recommanded only to use

which all shall be fulfilled in order to (postbuild)

variation point. These data can be used by external software systems to attach application specific data. For example, a variant management system might add an identifier, an URL or a

point to support the RTE generator. It is necessary for supporting splitable aggregations and if binding time is later than codeGenerationTime, as well as some RTE conditions. It needs to be unique with in the enclosing Identifiables with the same

VariationPoint. Note that the mulitplicity is 0..1 in

order to support pure postBuild variants.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=28

0..1 aggr This denotes a formal blueprintCondition. This shall be not in contradiction with

**Tags:** xml.sequenceOffset=29

\* aggr This is the set of post build variant conditions

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=10

0..1 aggr This condition acts as Binding Function for the

**Tags:** xml.sequenceOffset=30

bind the variation point.

specific classifier.

ShortName.

objects from the blueprint.

blueprintCondition.

one of the two.

sdg Sdg 0..1 aggr An optional special data group is attached to every

<span id="page-52-4"></span>shortLabel [Identifier](#page-55-2) 0..1 attr This provides a name to the particular variation

**Table 4.11: VariationPoint**

— AUTOSAR CONFIDENTIAL —

<span id="page-53-0"></span>**[TPS\_STDT\_00030] Blueprint of [VariationPoint](#page-52-1)** d A blueprint may contain [Vari](#page-52-1)[ationPoint](#page-52-1) with vh.latestBindingTime set to blueprintDerivationTime. These are considered as kind of blueprint of variation points which shall be handled when deriving objects. The following options apply for the container of the [Varia](#page-52-1)[tionPoint](#page-52-1) according to the information provided in [VariationPoint](#page-52-1).[blueprint-](#page-52-0)

• is resolved by a module generator. The resolver approach is not formalized but hard coded in the module generator. Note that in this case it is also likely that multiple objects are created by the module generator. This shall also be noted in

<span id="page-53-1"></span>**[TPS\_STDT\_00044] Transferring [VariationPoint](#page-52-1)** d Unless specified explicitly otherwise, [VariationPoint](#page-52-1)s with vh.latestBindingTime **not** set to BlueprintDerivationTime should be transferred to the derived objects (see also [\[TPS\\_STDT\\_00087\]](#page-48-2)). Thereby the [shortLabel](#page-52-4) of the [VariationPoint](#page-52-1) may be adapted according to the description in the [blueprintCondition](#page-52-0). c

**[constr\_2556] No Blueprint Motivated [VariationPoint](#page-52-1)s in AUTOSAR Descriptions** d AUTOSAR descriptions which are not blueprints shall not have [blueprint-](#page-52-0)

<span id="page-53-5"></span>**[constr\_2569] Purely Bluprint Motivated [VariationPoint](#page-52-1)s** d [VariationPoint](#page-52-1)s with vh.latestBindingTime set to blueprintDerivationTime shall have only

<span id="page-53-2"></span>**[TPS\_STDT\_00045] Transferring Objects in General** d Objects resp. references without [VariationPoint](#page-52-1) shall be transferred to the derived objects. Thereby the [namePattern](#page-56-1)s of the referenced Blueprints also apply for rewriting the shortName

For more details about [VariationPoint](#page-52-1) refer to [\[7\]](#page-8-6), as all constraints are summa-

**[TPS\_STDT\_00046] Configuration dependent properties** d Some data types specify

This is supported by an additional attribute [blueprintValue](#page-55-3) in the [AttributeVal](#page-54-0)[ueVariationPoint](#page-54-0). This attribute correlates to [blueprintCondition](#page-52-0) in [Varia-](#page-52-1)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

• is resolved manually when deriving objects.

• is converted to a subsequent VariationPoint

the [blueprintCondition](#page-52-0).

[Condition](#page-52-0) nor [blueprintValue](#page-55-3). c*()*

path in the reference. c*[\(RS\\_STDT\\_00020\)](#page-14-9)*

[tionPoint](#page-52-1). c*[\(RS\\_STDT\\_00020\)](#page-14-9)*

An example for [\[TPS\\_STDT\\_00046\]](#page-53-3) is:

Dem\_RatioIdType Type: uint8, uint16

[blueprintCondition](#page-52-0) respectively [blueprintValue](#page-55-3). c*()*

configuration-dependent properties like limits, base types etc.

NvM\_BlockIdType Range: 0..2\^(16- NvMDatasetSelectionBits)-1

[Condition](#page-52-0):

c*[\(RS\\_STDT\\_00020\)](#page-14-9)*

<span id="page-53-4"></span>*[\(RS\\_STDT\\_00020\)](#page-14-9)*

<span id="page-53-3"></span>rized there.

54 of 250

> ARElement AtpDefinition

SwSystemconst

ConditionByFormula + bindingTime :BindingTimeEnum

FloatValueVariationPoint

+syscString

+sysc

+ base :Identifier [0..1] + enumTable :Ref [0..1]

AttributeValueVariationPoint AbstractEnumerationValueVariationPoint

BooleanValueVariationPoint

AbstractNumericalVariationPoint

<span id="page-54-0"></span>LimitValueVariationPoint + intervalType :IntervalTypeEnum [0..1]

0..1 attr This is the binding time in which the attribute value

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

If this attribute is missing, the attribute is not a variation point. In particular this means that It needs to be a single value according to the type specified in the pure model. It is an error if it is still

FormulaExpression

1 {subsets atpStringReference}

1 {subsets atpReference}

NumericalValueVariationPoint

*Class* **atpMixedString AttributeValueVariationPoint (abstract)**

*Base* ARObject, FormulaExpression, SwSystemconstDependentFormula

**Figure 4.8: Attribute Value Variation Point**

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling::AttributeValueVariation

constant (by SwSystemconstDependentFormula). It also provides a bindingTime.

a formula.

— AUTOSAR CONFIDENTIAL —

needs to be bound.

**Tags:** xml.attribute=true

*Note* This class represents the ability to derive the value of the Attribute from a system

SwSystemconstDependentFormula

AttributeValueVariationPoint + bindingTime :BindingTimeEnum [0..1] + blueprintValue :String [0..1] + sd :String [0..1]

+ shortLabel :PrimitiveIdentifier [0..1]

IntegerValueVariationPoint

PositiveIntegerValueVariationPoint

UnlimitedIntegerValueVariationPoint

Points

[um](#page-191-0)

bindingTim

e

55 of 250

*Attribute Type Mul. Kind Note*

[BindingTimeEn](#page-191-0)

the value shall be defined when deriving objects

synchronization of Attribute value variation points with variant management systems. The usage is subject of agreement between the involved

intended to allow RTE support for CompileTime

*Attribute Type Mul. Kind Note*

String 0..1 attr This represents a description that documents how

parties.

**Table 4.12: AttributeValueVariationPoint**

<span id="page-55-0"></span>**4.4 Applicable patterns to define names when deriving objects**

<span id="page-55-1"></span>**[TPS\_STDT\_00003] Applying [namePattern](#page-56-1)** d When deriving an element from a blueprint it is often the case that a particular pattern shall be used to determine the [shortName](#page-232-0) respectively the symbol of the object. This use case is supported by the attribute [namePattern](#page-56-1) in [Identifier](#page-55-2) resp. [CIdentifier](#page-56-2). c*[\(RS\\_STDT\\_00004,](#page-13-8)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

*Note* An Identifier is a string with a number of constraints on its appearance, satisfying the requirements typical programming languages define for their Identifiers.

This datatype represents a string, that can be used as a c-Identifier.

**Tags:** xml.xsd.customType=IDENTIFIER; xml.xsd.maxLength=128;

xml.xsd.pattern=[a-zA-Z][a-zA-Z0-9\_]\*; xml.xsd.type=string

It shall start with a letter, may consist of letters, digits and underscores.

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

sd String 0..1 attr This special data is provided to allow

from the blueprint.

**Tags:** xml.attribute=true

**Tags:** xml.attribute=true

**Tags:** xml.attribute=true

Variation points.

0..1 attr This allows to identify the variation point. It is also

<span id="page-55-3"></span>blueprintV alue

shortLabel PrimitiveIdentifi er

**from blueprints**

*Primitive* **Identifier**

56 of 250

<span id="page-55-2"></span>Types

*[RS\\_STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00019,](#page-14-7) [RS\\_STDT\\_00021\)](#page-14-10)*

*Attribute Datatype Mul. Kind Note*

*Attribute Datatype Mul. Kind Note*

String 0..1 attr This attribute represents a pattern which shall be

**Tags:** xml.xsd.customType=C-IDENTIFIER; xml.xsd.pattern=[a-zA-Z\_][a-zA-Z0-9\_]\*;

String 0..1 attr This attribute represents a pattern which shall be

**Table 4.14: CIdentifier**

<span id="page-56-0"></span>**[TPS\_STDT\_00055] General Syntax for Name Patterns** d The name pattern uses the syntax described in Listing [4.8](#page-56-4) defined according to ANTLR [\[9\]](#page-8-8). c*[\(RS\\_STDT\\_00004\)](#page-13-8)*

**Listing 4.8: Grammar for name pattern**

: '(' (**fixedName** | **placeholder** | **separator** )+ ')' ('?' | '\*' | '+')? ;

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

: (**fixedName** | **placeholder** | **separator**)+ ;

'capitalizedCallbackName' |

'capitalizedMip' | 'codePeriode' |

('anyName' | 'anyNamePart' | 'blueprintName' | For more details refer to TPS\_StandardizationTemplate.

**Tags:** xml.attribute=true

**Table 4.13: Identifier**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

*Note* This datatype represents a string, that follows the rules of C-identifiers.

For more details refer to TPS\_StandardizationTemplate.

**Tags:** xml.attribute=true

used to define the value of the identifier if the identifier in question is part of a blueprint.

used to define the value of the identifier if the CIdentifier in question is part of a blueprint.

<span id="page-56-1"></span>namePatte

<span id="page-56-3"></span>namePatte

rn

*Primitive* **CIdentifier**

<span id="page-56-4"></span>**grammar NamePattern**;

**namePattern**

**subPattern**

57 of 250

**placeholder** : '{'

**options** { **language** = **Ruby**;

**output** = **AST**;}

<span id="page-56-2"></span>Types

xml.xsd.type=string

*Attribute Datatype Mul. Kind Note*

rn

'componentName' | 'componentTypeName' | 'componentPrototypeName' | 'ecucValue' '(' **ecucName** ')' |

'keyword' '(' **kwClass** ')' |

'index' | 'initPolicy' |

'Mip' | 'modeName' | 'nameSpace' | 'portDir' | 'typeId' | **subPattern**

) '}' ;

: **PathSeparator** ;

**ecucName**: ( **anyNamePart** | **pathSeparator**)+;

**anyNamePart** : **MyName** (**separator MyName**)\*;

--> example for a match: R\_EngN\_Max\_Dem\_3

The semantics of the placeholder is defined as follows:

**MyName** : ( 'a'..'z' | ('A'..'Z') | ('0'..'9') | '-' )\*;

Example [4.1](#page-57-0) illustrates valid name patterns. Note that {blueprintName} etc. de-

{portDir}\_{blueprintName}\_{keyword(Qualifier)}\_{componentName}\_{index}

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

h\_b\_{(a\_{index}\_b\_{componentName}\_{(x\_{ecucValue(hugo)})\*})\*}

**fixedName** : **MyName**;

**kwClass** : **MyName**;

: **Separator** ;

**Separator** : '\_' ;

<span id="page-57-0"></span>notes a placeholder.

**Example 4.1**

58 of 250

**PathSeparator** : '/' ;

{blueprintName}\_{anyName}

{componentName}\_{ecucValue(item1)}

**separator**

**pathSeparator**

**anyName** This represents a string which is valid [shortName](#page-232-0) according to [Identi-](#page-55-2)

**anyNamePart** This represents a string [a-zA-Z0-9\_]\* which is valid part of a [short-](#page-232-0)

**blueprintName** This represents the [shortName](#page-232-0) / shortLabel / symbol of the ap-

**capitalizedCallbackName** This represents the name of the callback function including

**capitalizedMip** This represents the capitalized module implementation prefix according to [SWS\_BSW\_00102]. All characters are converted to uppercase.

**codePeriode** This represents the period time value and unit. Units are: US micro seconds, MS milli seconds, S second. For example: 100US, 10MS, 1S.

**componentName** This represents the [shortName](#page-232-0) of the BSW module resp.

**componentTypeName** This represents the [shortName](#page-232-0) of the dedicated [SwCompo-](#page-240-0)

**componentPrototypeName** This represents the [shortName](#page-232-0) of the dedicated

<span id="page-58-0"></span>**ecucValue [TPS\_STDT\_00040] Influence of ECUC** d This indicates an influence of

**initPolicy** This represents the initialization policy of variables according to [Section-](#page-238-0)

<span id="page-58-1"></span>**keyword [TPS\_STDT\_00004] Abbreviated Name** d This represents the [abbrName](#page-90-2)

— AUTOSAR CONFIDENTIAL —

[InitializationPolicyType](#page-238-0) where the dashes are replaced by underscores, e.g. NO\_INIT, CLEARED, POWER\_ON\_CLEARED, INIT, POWER\_ON\_INIT.

of a keyword acting as a name part of the short name. The eligible keywords can be classified (using the argument kwClass). This classification shall match

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

the ECU configuration. This placeholder takes an argument which is intended as a keyword reflecting the kind of influence. More details shall be specified in the [blueprintCondition](#page-52-0) where the argument mentioned before can be taken for

<span id="page-58-2"></span>ject. "Related" mainly could be both, aggregating or referencing.

ASW SwComponentType / ASW component prototype related to the derived ob-

**[TPS\_STDT\_00036] Placeholder for Module / Component** d The placeholder componentName in particular supports multiple derivation of a [PortProto](#page-73-0)[typeBlueprint](#page-73-0) in the context of different software component types resp. mod-

[shortName](#page-232-0) pattern to avoid invalid [shortName](#page-232-0)s.

module prefix, but written in upper case.

ules. c*[\(RS\\_STDT\\_00021\)](#page-14-10)*

[SwComponentPrototype](#page-240-1).

reference. c*[\(RS\\_STDT\\_00002,](#page-13-4) [RS\\_STDT\\_00010\)](#page-13-9)*

**index** This represents a numerical index applicable for example to arrays.

[nentType](#page-240-0).

59 of 250

Hint: The place holder "anyNamePart" shall not be used at the beginning of a

[fier](#page-55-2)

[Name](#page-232-0).

plied blueprint

with one of the [classification](#page-90-3) of the applied keyword. c*[\(RS\\_STDT\\_00005,](#page-13-10)*

**Mip** This represents the module implementation prefix according to

**modeName** This represents the shortName of the mode e.g.

<span id="page-59-0"></span>**4.5 Applicable patterns to define blueprints expressions when de-**

<span id="page-59-1"></span>**[TPS\_STDT\_00006] Applying Expression Pattern** d When deriving an element from a blueprint it is often the case that a particular pattern shall be used to determine the value and or the condition of the object. This use case is supported by the attribute

<span id="page-59-2"></span>**[TPS\_STDT\_00010] General Syntax for Expression Patterns** d The expression pattern uses the syntax of the Formula Language as defined in [TPS\_GST\_00012]. c

<span id="page-59-3"></span>**[TPS\_STDT\_00021] Specialization of [BlueprintFormula](#page-192-3)** d These specialization(s) express the extension of the Formula Language to provide formalized

• ecuc: queries to the values described for ECUC-DEFINITION-ELEMENT. Depending on the ECUC-DEFINITION-ELEMENT a value or a string or an object is

• syscString: indicates that the referenced system constant shall be evaluated as

• ->: Reference Operator; a -> b the value of object 'b' as specified in

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**[TPS\_STDT\_00037] Port Direction** d The placeholder portDir in particular supports the case that the same blueprint is used for P-Port as well as for an R-Port. The values represented by this placeholder is P for P-Port respectively R

*[RS\\_STDT\\_00042\)](#page-15-7)*

[SWS\_BSW\_00102].

*[\(RS\\_STDT\\_00019\)](#page-14-7)*

c*[\(RS\\_STDT\\_00019\)](#page-14-7)*

60 of 250

Dcm\_{modeName}ModeEntry

for R-Port. c*[\(RS\\_STDT\\_00021\)](#page-14-10)*

**riving objects from blueprints**

[blueprintValue](#page-55-3) resp. [blueprintCondition](#page-52-0):

a string according to [TPS\_SWCT\_01431]

[TPS\_GST\_00094] which is pointed to by 'a'

the result, see [TPS\_GST\_00094]

**typeId** This represents an indicator based on the type of the object.

[blueprintValue](#page-55-3) resp. [blueprintCondition](#page-52-0). c*[\(RS\\_STDT\\_00019\)](#page-14-7)*

• sysc: queries to the values assigned to SW-SYSTEMCONST

• <VERBATIM>: defines the ability to specify non formula parts

<span id="page-59-4"></span>**portDir** This represents the direction of a port.

SwSystemconstDependentFormula

EcucDefinitionElement + scope :EcucScopeEnum [0..1]

+ lowerMultiplicity :PositiveInteger + upperMultiplicity :PositiveInteger [0..1] + upperMultiplicityInfinite :Boolean [0..1]

«atpVariation»

**Figure 4.9: Blueprint Formula**

Listing [4.9](#page-60-0) illustrates valid expression patterns. Note that [blueprintValue](#page-55-3),

NvM/NvMCommon/NvMApiConfigClass

(**<ECUC-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/**AUTOSAR**/**EcucDefs**/**NvM**/

(**<ECUC-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/**AUTOSAR**/**EcucDefs**/**NvM**/

**NvMCommon**/**NvMApiConfigClass</ECUC-REF>**== "NVM\_API\_CONFIG\_CLASS\_2")

**NvMCommon**/**NvMApiConfigClass</ECUC-REF>**== "NVM\_API\_CONFIG\_CLASS\_3")

**<L-5 L=**"EN" **xml:space=**"preserve"**>only permanent RAM block or explicit**

In listing [4.10](#page-60-1) the use of the Reference Operator is illustrated. The Reference Operator

**Listing 4.10: Use of Reference Operator**

(**<ECUC-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/**AUTOSAR**/**EcucDefs**/**Dcm**/ **DcmConfigSet**/**DcmDsp**/**DcmDspData**/**DcmDspDataUsePort</ECUC-REF>** ==

**DcmDspDataInfo**/**DcmDspDataFixedLength</ECUC-REF>** == **false**)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

(**<ECUC-REF DEST=**"ECUC-REFERENCE-DEF"**>**/**AUTOSAR**/**EcucDefs**/**Dcm**/**DcmConfigSet** /**DcmDsp**/**DcmDspData**/**DcmDspDataInfoRef</ECUC-REF>**-&**gt**;**<ECUC-REF DEST=** "ECUC-BOOLEAN-PARAM-DEF"**>**/**AUTOSAR**/**EcucDefs**/**Dcm**/**DcmConfigSet**/**DcmDsp**/

**USE\_DATA\_SYNCH\_CLIENT\_SERVER**) &**amp**;&**amp**;

<span id="page-60-0"></span>**Listing 4.9: Blueprint Formula taken from AUTOSAR\_MOD\_BSWServiceInterfaces\_Blueprint.arxml**

AtpDefinition Identifiable

«atpMixedString» BlueprintFormula

Paginateable

blueprintCondition = <ECUC-REF DEST="ECUC-ENUMERATION-PARAM-DEF">

+verbatim 1 +ecuc 1

MultiLanguageVerbatim + allowBreak :NameToken [0..1] + float :FloatEnum [0..1] + helpEntry :String [0..1] + pgwide :PgwideEnum [0..1]

[blueprintCondition](#page-52-0) etc. denotes a placeholder.

**synchronization is used</L-5>**

</ECUC-REF>

{blueprintCondition}:

||

&**amp**;&**amp**; **<VERBATIM>**

**</VERBATIM>**

**<FORMAL-BLUEPRINT-CONDITION>**

**</FORMAL-BLUEPRINT-CONDITION>**

**<FORMAL-BLUEPRINT-CONDITION>**

**</FORMAL-BLUEPRINT-CONDITION>**

<span id="page-60-1"></span>is inserted as a XML entity.

**<VARIATION-POINT>**

**</VARIATION-POINT>**

61 of 250

<span id="page-61-0"></span>**4.6 Ecu Configuration Parameters and Blueprints**

this relationship is still maintained using [refinedModuleDef](#page-217-0).

See chapter [5.13](#page-68-2) resp. chapter [5.14](#page-68-3) for more details.

<span id="page-61-2"></span>**5.1 Blueprinting AccessControl**

<span id="page-61-3"></span>**5.2 Blueprinting AliasNameSet**

<span id="page-61-4"></span>**5.3 Blueprinting ApplicationDataType**

blueprinted. c*[\(RS\\_STDT\\_00023\)](#page-14-12)*

<span id="page-61-5"></span>**5.4 Blueprinting ARPackage**

[\[7\]](#page-8-6). c*[\(RS\\_STDT\\_00013,](#page-14-4) [RS\\_STDT\\_00030\)](#page-15-10)*

are supported.

*[\(RS\\_STDT\\_00032\)](#page-15-8)*

62 of 250

<span id="page-61-6"></span>**[TPS\_STDT\_00025] Deriving VSMD from STMD Uses its own Mechanism** d Basically the Standard Module Definitions (STMD) specified by AUTOSAR according to [\[10\]](#page-8-9) could also be considered as blueprints. On the other hand, the relationship between vendor specific module definitions (VSMD) is a very strict one and was there before the general concept of Blueprints was introduced. Therefore for sake of compatibility

Nevertheless for company specific applications there is some support for ECU config-

The following sub chapters specify the particular model elements for which blueprints

<span id="page-61-10"></span>**[TPS\_STDT\_00062] Blueprinting Elements of AccessControl** d [AclObject-](#page-187-0)[Set](#page-187-0), [AclOperation](#page-188-0), [AclPermission](#page-188-1), [AclRole](#page-189-0) can be blueprinted. c

<span id="page-61-8"></span>**[TPS\_STDT\_00011] Blueprinting [AliasNameSet](#page-189-1)** d [AliasNameSet](#page-189-1) can be

<span id="page-61-9"></span>**[TPS\_STDT\_00023] Blueprinting [ApplicationDataType](#page-190-0)** d [Application-](#page-190-0)

<span id="page-61-7"></span>**[TPS\_STDT\_00013] Blueprinting [ARPackage](#page-186-1)** d [ARPackage](#page-186-1) can be blueprinted. Main use case is to support predefined package structures, e.g. those specified in

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[DataType](#page-190-0) can be blueprinted. c*[\(RS\\_STDT\\_00028,](#page-14-13) [RS\\_STDT\\_00029\)](#page-15-9)*

uration in Standardization Template.c*[\(RS\\_STDT\\_00022,](#page-14-11) [RS\\_STDT\\_00010\)](#page-13-9)*

<span id="page-61-1"></span>**5 Blueprintables defined in AUTOSAR Meta Model**

<span id="page-62-0"></span>**5.5 Blueprinting BswModuleDescription**

or blueprint- API elements, in particular

of these references.

[uleDescription](#page-196-0) can be blueprinted. c*[\(RS\\_STDT\\_00001\)](#page-13-3)*

• [BswModuleDescription](#page-196-0).[implementedEntry](#page-197-0)

• [BswModuleDescription](#page-196-0).[expectedEntry](#page-197-1)

<span id="page-62-2"></span>**[TPS\_STDT\_00027] Blueprinting [BswModuleDescription](#page-196-0)** d [BswMod-](#page-196-0)

Blueprints for [BswModuleDescription](#page-196-0) are used in particular to describe dependencies to other modules. Note that in this case all references to other modules and module entries are targeting blueprints of the intended module. These references need to be replaced when deriving objects from the blueprint of [BswModuleDescription](#page-196-0).

A blueprint of [BswModuleDescription](#page-196-0) shall specify the references to the standard-

Nevertheless, it is allowed that derived [BswModuleDescription](#page-196-0) adds further ones

Furthermore, optional elements like callbacks often come in 0..\* multiplicity. In this case, the blueprint should specify one callback reference (to one blueprint BswModuleEntry) and express the open multiplicity in its [namePattern](#page-56-1) respectively in the

<span id="page-62-4"></span>**Figure 5.1: Multiply derived Objects**

<span id="page-62-5"></span>**[constr\_2563] [BswModuleDescription](#page-196-0) blueprints should not have a [BswInter](#page-193-0)[nalBehavior](#page-193-0)** d A [BswModuleDescription](#page-196-0) blueprint should not have a [BswInter](#page-193-0)[nalBehavior](#page-193-0) since this is a matter of implementation and not subject to standardiza-

<span id="page-62-3"></span>**[TPS\_STDT\_00014] Blueprinting [BswModuleEntry](#page-200-0)** d [BswModuleEntry](#page-200-0) can be

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

blueprinted. c*[\(RS\\_STDT\\_00002,](#page-13-4) [RS\\_STDT\\_00018,](#page-14-6) [RS\\_STDT\\_00029\)](#page-15-9)*

tion. Exceptions might exist in vendor internal applications. c*()*

<span id="page-62-1"></span>**5.6 Blueprinting BswModuleEntry**

63 of 250

[VariationPoint](#page-52-1).[blueprintCondition](#page-52-0) as illustrated in Figure [5.1.](#page-62-4)

> ARElement AtpBlueprint AtpBlueprintable

BswModuleEntry

+from 1 +to 1

BswEntryRelationship + bswEntryRelationshipType :BswEntryRelationshipEnum

+ bswEntryKind :BswEntryKindEnum [0..1]

+ executionContext :BswExecutionContext + functionPrototypeEmitter :NameToken [0..1]

+ swServiceImplPolicy :SwServiceImplPolicyEnum

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

+ callType :BswCallType

+ isReentrant :Boolean + isSynchronous :Boolean + role :Identifier [0..1] + serviceId :PositiveInteger [0..1]

The meta-class [BswModuleEntry](#page-200-0) and its composites ([SwServiceArg](#page-241-0)) contain optional as well as mandatory elements which are never or only sometimes standardized, e.g. executionContext, swServiceImplPolicy, parts of SwServiceArg.swDataDefProps. Nevertheless Standardization Template does not explicitly specify constraint which attributes shall, may or shall not be defined in the blueprint

<span id="page-63-1"></span>**[TPS\_STDT\_00090] Blueprinting [BswEntryRelationshipSet](#page-63-3)** d [BswEntryRe](#page-63-3)[lationshipSet](#page-63-3) can be blueprinted. c*[\(RS\\_STDT\\_00002,](#page-13-4) [RS\\_STDT\\_00018,](#page-14-6)*

<span id="page-63-2"></span>**[TPS\_STDT\_00091] Blueprinting [BswEntryRelationshipSet](#page-63-3)** d The [BswEn](#page-63-3)[tryRelationshipSet](#page-63-3) describes a collection of [BswEntryRelationship](#page-64-4)s. A [BswEntryRelationship](#page-64-4) describes a relationship between two [BswModuleEn](#page-200-0)[try](#page-200-0)s and the type of relationship. This is typically used to express that a concrete [BswModuleEntry](#page-200-0) is derived from an abstract [BswModuleEntry](#page-200-0). In this case the [bswEntryRelationshipType](#page-64-5) is set to [derivedFrom](#page-64-6), the [BswEntryRela](#page-64-4)[tionship](#page-64-4).[from](#page-64-7) references the abstract [BswModuleEntry](#page-200-0) and the [BswEntryRe](#page-64-4)[lationship](#page-64-4).[to](#page-64-8) references the concrete [BswModuleEntry](#page-200-0). c*[\(RS\\_STDT\\_00002,](#page-13-4)*

(see also [\[TPS\\_STDT\\_00049\]](#page-65-1)).

*[RS\\_STDT\\_00029\)](#page-15-9)*

*[RS\\_STDT\\_00018\)](#page-14-6)*

64 of 250

<span id="page-63-0"></span>**5.7 Blueprinting BswEntryRelationshipSet**

ARElement AtpBlueprint AtpBlueprintable BswEntryRelationshipSet

*Class* **BswEntryRelationshipSet**

*Attribute Type Mul. Kind Note*

«enumeration» BswEntryKindEnum

«enumeration» BswEntryRelationshipEnum derivedFrom

+bswEntryRelationship

1..\*

<span id="page-63-3"></span>**Figure 5.2: BswEntryRelationshipSet**

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

— AUTOSAR CONFIDENTIAL —

 abstract concrete

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces *Note* Describes a set of relationships between two BswModuleEntrys.

**Tags:** atp.recommendedPackage=BswEntryRelationshipSets *Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

1..\* aggr Relationship between two BswModuleEntrys.

1 attr Denotes the type of the relationship.

drivedFrom.

**Table 5.2: BswEntryRelationship**

<span id="page-64-6"></span>derivedFrom Describes that the BswModuleEntry referenced as "to" needs to have the same signature as the "abstract" BswModuleEntry referenced as "from".

**Table 5.3: BswEntryRelationshipEnum**

<span id="page-64-3"></span>**[TPS\_STDT\_00063] Blueprinting [BuildActionManifest](#page-202-0)** d [BuildActionMani](#page-202-0)[fest](#page-202-0) can be blueprinted. [\[TPS\\_STDT\\_00065\]](#page-50-0) applies such that blueprints of [Buil](#page-201-0)[dAction](#page-201-0) and [BuildActionEnvironment](#page-202-1)s are aggregated in a blueprint of [Buil-](#page-202-0)

<span id="page-64-2"></span>**[TPS\_STDT\_00015] Blueprinting [CompuMethod](#page-205-0)** d [CompuMethod](#page-205-0) can be

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-64-9"></span>BswModuleEntry

**Tags:** xml.sequenceOffset=5

1 ref Type of relationship that refers to the abstract

1 ref Type of relationship that refers to the concrete

BswModuleEntry. Please notice that in this case the bswEntryRelationshipType shall be set to

<span id="page-64-4"></span>**Table 5.1: BswEntryRelationshipSet**

*Note* Describes a relationship between two BswModuleEntrys and the type of relationship.

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.EnumerationValue=0

<span id="page-64-0"></span>**5.8 Blueprinting BuildActionManifest**

[dActionManifest](#page-202-0). c*[\(RS\\_STDT\\_00033\)](#page-15-6)*

<span id="page-64-1"></span>**5.9 Blueprinting CompuMethod**

blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[BswEntryRelati](#page-64-4)

[onship](#page-64-4)

*Class* **BswEntryRelationship**

[BswEntryRelati](#page-64-9) [onshipEnum](#page-64-9)

*Enumeration* **BswEntryRelationshipEnum**

*Base* ARObject

<span id="page-64-7"></span>from [BswModuleEntr](#page-200-0) [y](#page-200-0)

<span id="page-64-8"></span>to [BswModuleEntr](#page-200-0) [y](#page-200-0)

*Literal Description*

bswEntryR elationship

<span id="page-64-5"></span>bswEntryR elationship Type

*Note*

65 of 250

CompuScale + mask :PositiveInteger [0..1] + shortLabel :Identifier [0..1] + symbol :CIdentifier [0..1] «atpVariation» + lowerLimit :Limit [0..1] + upperLimit :Limit [0..1]

+compuScale

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

«atpVariation»

0..\* {ordered}

Compu

CompuContent

+compuContent 1

CompuScales

Sometimes it is required to extend a standardized enumeration with vendor specific

For example [SWS\_RamTst\_00192] states: If vendor specific algorithms were defined the enumeration fields of RamTst\_AlgorithmType should be extended accordingly.

<span id="page-65-1"></span>**[TPS\_STDT\_00049] Blueprinting Enumerators** d Extensions of enumerator values shall be expressed in the blueprint of the related [CompuMethod](#page-205-0) by the [Variation-](#page-52-1)

+compuInternalToPhys

+compuPhysToInternal

0..1

0..1

[Point](#page-52-1) at [CompuScale](#page-206-0). c*[\(RS\\_STDT\\_00002,](#page-13-4) [RS\\_STDT\\_00029\)](#page-15-9)*

CompuMethod + displayFormat :DisplayFormatString [0..1]

Unit

+unit 0..1

PhysicalDimension + currentExp :Numerical [0..1] + lengthExp :Numerical [0..1] + luminousIntensityExp :Numerical [0..1] + massExp :Numerical [0..1] + molarAmountExp :Numerical [0..1] + temperatureExp :Numerical [0..1] + timeExp :Numerical [0..1]

+ factorSiToUnit :Float [0..1] + offsetSiToUnit :Float [0..1]

+physicalDimension 0..1

<span id="page-65-0"></span>**5.10 Blueprinting ConsistencyNeeds**

[\[TPS\\_STDT\\_00072\]](#page-38-1). c*[\(RS\\_STDT\\_00034\)](#page-15-11)*

66 of 250

ARElement AtpBlueprint AtpBlueprintable

ARElement

ARElement

**Figure 5.3: A [CompuMethod](#page-205-0) and its attributes define data semantics**

<span id="page-65-2"></span>**[TPS\_STDT\_00071] Blueprinting [ConsistencyNeeds](#page-207-0)** d [ConsistencyNeeds](#page-207-0) can be blueprinted. But as it is not derived from [ARElement](#page-186-2), all such blueprints are aggregated by [ConsistencyNeedsBlueprintSet](#page-208-0). This allows to apply

— AUTOSAR CONFIDENTIAL —

elements.

> AtpBlueprint AtpBlueprintable Identifiable

«atpVariation,atpSplitable»

AtpStructureElement Identifiable

+dpgDoesNotRequireCoherency 0..\*

AutosarDataPrototype

DataInterface NvDataInterface

DataPrototypeGroup

VariableDataPrototype

«instanceRef»

+dataElement 1..\* +nvData 1..\*

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

+implicitDataAccess 0..\*

«atpVariation,atpSplitable»

DataInterface SenderReceiverInterface

ARElement

AtpBlueprint AtpBlueprintable Identifiable

> ARElement AtpBlueprint AtpBlueprintable AtpType

ConsistencyNeedsBlueprintSet

«atpVariation»

+consistencyNeeds 0..\*

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

> AtpStructureElement Identifiable

+regDoesNotRequireStability 0..\*

«atpVariation,atpSplitable»

AtpStructureElement ExecutableEntity

RunnableEntityGroup

«instanceRef»

RunnableEntity + canBeInvokedConcurrently :Boolean

+ symbol :CIdentifier

+runnableEntity 0..\*

«atpVariation,atpSplitable»

+regRequiresStability 0..\*

«instanceRef»

67 of 250

+runnableEntityGroup 0..\*

ConsistencyNeeds

**Figure 5.4: Blueprinting [ConsistencyNeeds](#page-207-0)**

SwComponentType

ConsistencyNeeds

«atpVariation,atpSplitable»

+consistencyNeeds 0..\*

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

+dpgRequiresCoherency 0..\*

«instanceRef»

**Figure 5.5: [ConsistencyNeeds](#page-207-0)**

<span id="page-66-0"></span>**[TPS\_STDT\_00073] Early definition of ConsistencyNeeds** d Grouping of Data shall be possible before the [RunnableEntity](#page-232-2)s with all the details (data access points) are known. In a top down approach the grouping of DataPrototypes can already be used

— AUTOSAR CONFIDENTIAL —

+dataPrototypeGroup 0..\*

to design the system in a way that consistency properties are guaranteed and that

Therefore the [DataPrototypeGroup](#page-209-0) in a [ConsistencyNeeds](#page-207-0) (Blueprint) can reference [VariableDataPrototype](#page-248-1)s of [PortInterface](#page-229-0)s without any further context

<span id="page-67-0"></span>**[TPS\_STDT\_00074] Categorization of Blueprints of [ConsistencyNeeds](#page-207-0)** d Since a [ConsistencyNeeds](#page-207-0)(Blueprint) can be designed before the software component is known in all details it is required to denote the purpose of the [DataPrototypeGroup](#page-209-0) and the [RunnableEntityGroup](#page-237-0) of a [ConsistencyNeeds](#page-207-0)(Blueprint). Therefore a set of [category](#page-221-1) values is predefined which supports the "abstract" blueprinting of

<span id="page-67-1"></span>**[TPS\_STDT\_00075] Categories for [DataPrototypeGroup](#page-209-0) in a Blueprint of [Con-](#page-207-0)**

**ALL\_PROVIDE\_DATA\_OF\_COMPONENT** [DataPrototypeGroup](#page-209-0) of the [Consisten-](#page-207-0)

**ALL\_REQUIRE\_DATA\_OF\_COMPONENT** [DataPrototypeGroup](#page-209-0) of the [Consisten-](#page-207-0)

**ALL\_PROVIDE\_DATA\_OF\_RUNNABLE\_GROUP** [DataPrototypeGroup](#page-209-0) of the [Con-](#page-207-0)

**ALL\_REQUIRE\_DATA\_OF\_RUNNABLE\_GROUP** [DataPrototypeGroup](#page-209-0) of the [Con-](#page-207-0)

**ALL\_PROVIDE\_AND\_REQUIRE\_PORTS\_OF\_RUNNABLE\_GROUP** [DataPrototype-](#page-209-0)

**EXPLICIT\_DATA\_PROTOTYPE\_GROUP** [DataPrototypeGroup](#page-209-0) of the [Consisten-](#page-207-0)

<span id="page-67-2"></span>**[TPS\_STDT\_00076] Categories for [RunnableEntityGroup](#page-237-0) in a Blueprint of [Con-](#page-207-0)**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**ALL\_PROVIDE\_AND\_REQUIRE\_DATA\_OF\_COMPONENT** [DataPrototypeGroup](#page-209-0)

instantiated in provide and require ports of the software component.

[cyNeeds](#page-207-0) shall contain all [VariableDataPrototype](#page-248-1)s instantiated in provide

[cyNeeds](#page-207-0) shall contain all [VariableDataPrototype](#page-248-1)s instantiated in require

of the [ConsistencyNeeds](#page-207-0) shall contain all [VariableDataPrototype](#page-248-1)s

[sistencyNeeds](#page-207-0) shall contain all [VariableDataPrototype](#page-248-1)s where any [RunnableEntity](#page-232-2) in the attached RunnableEntityGroup has a implicit write ac-

[sistencyNeeds](#page-207-0) shall contain all [VariableDataPrototype](#page-248-1)s where any [RunnableEntity](#page-232-2) in the attached RunnableEntityGroup has a implicit read ac-

[Group](#page-209-0) of the [ConsistencyNeeds](#page-207-0) shall contain all [VariableDataProto](#page-248-1)[type](#page-248-1)s where any [RunnableEntity](#page-232-2) in the attached RunnableEntityGroup has

[cyNeeds](#page-207-0) shall contain [VariableDataPrototype](#page-248-1)s according functional re-

consistency is not required for unrelated DataPrototypes.

information. c*[\(RS\\_STDT\\_00034\)](#page-15-11)*

**[sistencyNeeds](#page-207-0)** d

cess to it.

cess to it.

quirements

c*[\(RS\\_STDT\\_00034\)](#page-15-11)*

**[sistencyNeeds](#page-207-0)** d

68 of 250

[ConsistencyNeeds](#page-207-0). c*[\(RS\\_STDT\\_00034\)](#page-15-11)*

ports of the software component.

ports of the software component.

a implicit write or read access to it.

**ALL\_RUNNABLES\_OF\_COMPONENT** [RunnableEntityGroup](#page-237-0) of the [Consisten](#page-207-0)[cyNeeds](#page-207-0) shall contain all [RunnableEntity](#page-232-2)s of the software component.

**ALL\_RUNNABLES\_READING\_FROM\_DATA\_PROTOTYPE\_GROUP** [RunnableEntity-](#page-237-0)

**ALL\_RUNNABLES\_WRITING\_TO\_OR\_READING\_FROM\_DATA\_PROTOTYPE\_GROUP**

**EXPLICIT\_RUNNABLE\_ENTITY\_GROUP** [RunnableEntityGroup](#page-237-0) of the [Consis-](#page-207-0)

<span id="page-68-4"></span>**[TPS\_STDT\_00016] Blueprinting [DataConstr](#page-208-1)** d [DataConstr](#page-208-1) can be blueprinted. c

<span id="page-68-5"></span>**[TPS\_STDT\_00017] Blueprinting [DataTypeMappingSet](#page-209-1)** d [DataTypeMappingSet](#page-209-1)

<span id="page-68-6"></span>**[TPS\_STDT\_00018] Blueprinting [EcucDefinitionCollection](#page-214-0)** d [EcucDefini-](#page-214-0)

<span id="page-68-7"></span>**[TPS\_STDT\_00019] Blueprinting [EcucModuleDef](#page-216-0)** d [EcucModuleDef](#page-216-0) can be

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[type](#page-248-1)s in the attached [DataPrototypeGroup](#page-209-0).

[Group](#page-237-0) of the [ConsistencyNeeds](#page-207-0) shall contain all [RunnableEntity](#page-232-2)s with a implicit write access to any of the [VariableDataPrototype](#page-248-1)s in the attached

[Group](#page-237-0) of the [ConsistencyNeeds](#page-207-0) shall contain all [RunnableEntity](#page-232-2)s with a implicit read access to any of the [VariableDataPrototype](#page-248-1)s in the attached

RunnableEntityGroup of the ConsistencyNeed shall contain all [RunnableEn](#page-232-2)[tity](#page-232-2)s with a implicit write or read access to any of the [VariableDataProto-](#page-248-1)

[tencyNeeds](#page-207-0) shall contain [RunnableEntity](#page-232-2)s according functional require-

**ALL\_RUNNABLES\_WRITING\_TO\_DATA\_PROTOTYP\_GROUP** [RunnableEntity-](#page-237-0)

[DataPrototypeGroup](#page-209-0).

[DataPrototypeGroup](#page-209-0).

<span id="page-68-0"></span>**5.11 Blueprinting DataConstr**

can be blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

<span id="page-68-3"></span>**5.14 Blueprinting EcucModuleDef**

blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

69 of 250

<span id="page-68-1"></span>**5.12 Blueprinting DataTypeMappingSet**

<span id="page-68-2"></span>**5.13 Blueprinting EcucDefinitionCollection**

[tionCollection](#page-214-0) can be blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

ments

c*[\(RS\\_STDT\\_00034\)](#page-15-11)*

*[\(RS\\_STDT\\_00029\)](#page-15-9)*

Note that this is intended for company internal use. Please refer to chapter [4.6.](#page-61-0)

<span id="page-69-6"></span>**[TPS\_STDT\_00035] Blueprinting [FlatMap](#page-220-0)** d [FlatMap](#page-220-0) can be blueprinted. c

<span id="page-69-5"></span>**[TPS\_STDT\_00020] Blueprinting [ImplementationDataType](#page-222-1)** d [Implementa-](#page-222-1)

<span id="page-69-7"></span>**[TPS\_STDT\_00077] Blueprinting [KeywordSet](#page-89-3)** d [KeywordSet](#page-89-3) can be blueprinted.

• [\[TPS\\_STDT\\_00085\]](#page-48-0) applies except that [longName](#page-226-1) of [Keyword](#page-90-1) shall not be

• The [classification](#page-90-3) of a [Keyword](#page-90-1) shall not be changed but it is allowed to

<span id="page-69-3"></span>**5.18 Blueprinting LifeCycleStateDefinitionGroups and LifeCy-**

<span id="page-69-4"></span>**[TPS\_STDT\_00043] Blueprinting [LifeCycleStateDefinitionGroup](#page-225-1)** d [Life-](#page-225-1)[CycleStateDefinitionGroup](#page-225-1) and [LifeCycleState](#page-225-0) can be blueprinted. [\[TPS\\_STDT\\_00065\]](#page-50-0) applies such that blueprints of [LifeCycleState](#page-225-0) are aggregated

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

in a blueprint of [LifeCycleStateDefinitionGroup](#page-225-1). c*[\(RS\\_STDT\\_00025\)](#page-14-2)*

changed, but it is allowed to add representations in further languages.

• No keywords may be removed from or added to the [KeywordSet](#page-89-3)

• The [shortName](#page-232-0) of [Keyword](#page-90-1) shall not be changed or extended

• The [abbrName](#page-90-2) shall not be changed or extended(AbbrName)

<span id="page-69-0"></span>**5.15 Blueprinting FlatMap**

Usecase for blueprints of [FlatMap](#page-220-0) is given in [\[11\]](#page-8-10).

<span id="page-69-1"></span>**5.16 Blueprinting ImplementationDataType**

[tionDataType](#page-222-1) can be blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

<span id="page-69-2"></span>**5.17 Blueprinting KeywordSet**

provide additional [classification](#page-90-3).

The following derivation rules apply:

c*[\(RS\\_STDT\\_00035\)](#page-15-12)*

70 of 250

**cleStates**

*[\(RS\\_STDT\\_00029\)](#page-15-9)*

<span id="page-70-0"></span>**5.19 Blueprinting ModeDeclarationGroup**

[tionGroup](#page-226-2) can be blueprinted. c*[\(RS\\_STDT\\_00024\)](#page-14-14)*

on its own but is always owned by a [SwComponentType](#page-240-0).

overcome by the usage of a [PortPrototypeBlueprint](#page-73-0).

Identifiable

AtpBlueprint

{redefines atpBlueprint}

«atpAbstract,atpUriDef»

+/atpBlueprint 1

+blueprint 1

<span id="page-70-1"></span>**5.20 Blueprinting PortPrototype**

*[\(RS\\_STDT\\_00003\)](#page-13-7)*

71 of 250

<span id="page-70-3"></span>**[TPS\_STDT\_00031] Blueprinting [ModeDeclarationGroup](#page-226-2)** d [ModeDeclara-](#page-226-2)

One of the major activities of the AUTOSAR initiative is the standardization of application interfaces. That is, in terms of the AUTOSAR meta-model the standardization

Due to the structure of the AUTOSAR meta-model it is not possible to merely express a standardized [PortPrototype](#page-230-0) because for good reasons the latter does not exist

Therefore, in the past the standardization of "application interfaces" involuntarily also involved the creation of [SwComponentType](#page-240-0)s. This unnecessary complexity can be

<span id="page-70-2"></span>**[TPS\_STDT\_00007] Blueprinting [PortPrototype](#page-230-0)** d [PortPrototype](#page-230-0) can be blueprinted by the specific meta class [PortPrototypeBlueprint](#page-73-0). c

AtpBlueprintMapping

AtpPrototype

AtpBlueprintable

+derivedObject 1

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

«atpAbstract»

Identifiable

{redefines atpBlueprintedElement}

PortPrototype

+/atpBlueprintedElement 1

mainly applies to the definition of [PortPrototype](#page-230-0)s for specific purposes.

ARElement AtpStructureElement PortPrototypeBlueprint

BlueprintMapping

**Figure 5.6: Mapping of Port Prototype Blueprints**

— AUTOSAR CONFIDENTIAL —

is

ARElement AtpBlueprint AtpBlueprintable AtpType

ValueSpecification + shortLabel :Identifier [0..1]

PortInterface

PortPrototypeBlueprintInitValue

+ isService :Boolean

+ serviceKind :ServiceProviderEnum [0..1]

DataPrototype

+dataPrototype 1 +value 1

AutosarDataPrototype

PPortComSpec

RPortComSpec

**Figure 5.7: Blueprinting Port Prototype**

• It is an [ARElement](#page-186-2) and does therefore not require any element other than an [ARPackage](#page-186-1) as context. It is therefore not necessary to involve "auxiliary" model elements into the definition of a standardized "application interface" for the mere

• It acts as a "blueprint" for the creation of [PortPrototype](#page-230-0)s. That is, probably supported by the used authoring tool, the user picks a specific [PortProto](#page-73-0)[typeBlueprint](#page-73-0) and creates a [PortPrototype](#page-230-0) out of it. The structure of the created [PortPrototype](#page-230-0) is indistinguishable from a [PortPrototype](#page-230-0) created without taking a [PortPrototypeBlueprint](#page-73-0) as a blueprint. An [PortProto](#page-73-0)[typeBlueprint](#page-73-0) can be taken as the blueprint for as many [PortPrototype](#page-230-0)s

• It is possible to define additional attributes that are taken over to the created [PortPrototype](#page-230-0). For example, in some cases the definition of an initial value[1](#page-71-0)

• It has a reference to the corresponding [PortInterface](#page-229-0). If the referenced [PortInterface](#page-229-0) is not a blueprint, it can directly be taken over by the [Port-](#page-230-0)[Prototype](#page-230-0) created out of the [PortPrototypeBlueprint](#page-73-0) such that the new [PortPrototype](#page-230-0) references the [PortInterface](#page-229-0). If the referenced [PortIn-](#page-229-0)

<span id="page-71-0"></span><sup>1</sup>AUTOSAR does not standardize init values for application interfaces, but it is supported for vendor

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

part of the definition of a standardized "application interface". Therefore, [Port-](#page-73-0)[PrototypeBlueprint](#page-73-0) also supports the definition of an [initValue](#page-73-1), which

+requiredComSpec

A [PortPrototypeBlueprint](#page-73-0) has the following characteristics:

purpose of conforming to the AUTOSAR meta-model.

needs to be moved to the appropriate ComSpecs.

as required.

internal use.

72 of 250

+providedComSpec

0..\*

0..\*

+initValue 0..\*

+interface 1

ARElement AtpBlueprint AtpStructureElement PortPrototypeBlueprint

[terface](#page-229-0) is a blueprint, it is necessary to derive a [PortInterface](#page-229-0) and refer-

• It does not make any assumptions whether the [PortPrototype](#page-230-0) created out of

• It can basically be used for all kinds of [PortInterface](#page-229-0)s, i.e. it is not constrained to e.g. [SenderReceiverInterface](#page-239-0)s although this kind of [PortIn](#page-229-0)[terface](#page-229-0) will most likely get a significant share of the usage of [PortProto-](#page-73-0)

• It can only be used for the standardization of "application interfaces". A [Port-](#page-73-0)[PrototypeBlueprint](#page-73-0) does not play any role in the formal description of any [SwComponentType](#page-240-0) or related model artifacts (see also [\[TPS\\_STDT\\_00044\]](#page-53-1)).

<span id="page-72-0"></span>**[TPS\_STDT\_00061] [PortPrototypeBlueprint](#page-73-0) can own both [RPortComSpec](#page-231-1)s and [PPortComSpec](#page-228-1)s** d [PortPrototypeBlueprint](#page-73-0) can own both [RPortComSpec](#page-231-1)s and [PPortComSpec](#page-228-1)s at the same time. The different ComSpecs are applicable for the derived [PPortPrototype](#page-228-0)s, [RPortPrototype](#page-231-0)s and [PRPortPrototype](#page-228-2)s according the given communication direction. The [constr\_1043] (PortInterface vs. Com-Spec) in Software Component Template ([\[1\]](#page-8-0)) is also applicable in this context. c

**[TPS\_STDT\_00082] Multiple existence of initValue in the context of a [Port-](#page-73-0)[PrototypeBlueprint](#page-73-0)** d If an initValue exists on the [NonqueuedReceiverCom-](#page-227-0)[Spec](#page-227-0) or at the [NonqueuedSenderComSpec](#page-228-3) the [initValue](#page-228-4)s at [PortPrototype-](#page-73-0)

In this context [TPS\_SWCT\_01219] needs also be respected for a valid blueprint.

**Listing 5.1: PortPrototypeBlueprint with ProvidedComSpecs**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>ALgtOnDoorAtFrntLe</SHORT-NAME>**

**<L-4 L=**"EN"**>Acceleration Longitudinal on Door at Front Left</L-4>**

**<L-2 L=**"EN"**>Longitudinal high**-**g acceleration measured in front left**

**<INTERFACE-REF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/**AUTOSAR**/**AISpecification** /**PortInterfaces\_Blueprint**/**AExtForOccptPedSfty1</INTERFACE-REF>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/**AUTOSAR**/**Platform**/

— AUTOSAR CONFIDENTIAL —

**BaseTypes\_Blueprint**/**nineBitMsbFirst1c</BASE-TYPE-REF> <COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>AccelerationOnBus</COMPU**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**door of vehicle** (**locking in driving direction**)**</L-2>**

it will be a [PPortPrototype](#page-228-0) or an [RPortPrototype](#page-231-0).

ence this in the [PortPrototype](#page-230-0).

[Blueprint](#page-73-0) shall be ignored. c*[\(RS\\_STDT\\_00003\)](#page-13-7)*

**<PORT-PROTOTYPE-BLUEPRINT>**

**<PROVIDED-COM-SPECS>**

**<NONQUEUED-SENDER-COM-SPEC> <NETWORK-REPRESENTATION>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**-METHOD-REF>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

[typeBlueprint](#page-73-0)

<span id="page-72-1"></span>*[\(RS\\_STDT\\_00003\)](#page-13-7)*

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

73 of 250

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<APPLICATION-VALUE-SPECIFICATION> <CATEGORY>VALUE</CATEGORY>**

**</APPLICATION-VALUE-SPECIFICATION>**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintDedicated::Port

**Tags:** atp.recommendedPackage=PortPrototypeBlueprints

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) AtpClassifier, AtpFeature, AtpStructureElement,

interface [PortInterface](#page-229-0) 1 ref This is the interface for which the blueprint is

**Table 5.4: PortPrototypeBlueprint**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintDedicated::Port

*Note* This meta-class represents the ability to express init values in

example proper ComSpecs can be derived.

CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1)

[PPortComSpec](#page-228-1) \* aggr Provided communication attributes per interface

[RPortComSpec](#page-231-1) \* aggr Required communication attributes, one for each interface element.

PortPrototypeBlueprints. These init values act as a kind of blueprint from which for

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

defined. It may be a blueprint itself or a

<span id="page-73-2"></span>element (data element or operation).

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

standardized PortInterface

referring to a particular PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized

**</NETWORK-REPRESENTATION>**

**<SW-VALUE-CONT> <SW-VALUES-PHYS> <V>**42**</V> </SW-VALUES-PHYS> </SW-VALUE-CONT>**

**</NONQUEUED-SENDER-COM-SPEC>**

**<INIT-VALUE>**

**</INIT-VALUE>**

**</PROVIDED-COM-SPECS> </PORT-PROTOTYPE-BLUEPRINT>**

*Class* **PortPrototypeBlueprint**

<span id="page-73-0"></span>ProtoypeBlueprint

PortInterfaces.

[Referrable](#page-232-1)

[ueprintInitValue](#page-73-2)

*Class* **PortPrototypeBlueprintInitValue**

ProtoypeBlueprint

*Attribute Type Mul. Kind Note*

<span id="page-73-1"></span>initValue [PortPrototypeBl](#page-73-2)

providedC omSpec

requiredCo mSpec

*Base* ARObject

74 of 250

*Attribute Type Mul. Kind Note*

1 ref This is the data prototype for which the init value

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

1 aggr This is the init value for the particular data

applies

prototype.

**Table 5.5: PortPrototypeBlueprintInitValue**

As an AUTOSAR model taken for downstream model handling (e.g. generation of an RTE) requires the usage of complete [PortInterface](#page-229-0)s it is necessary to derive an "actual" [PortInterface](#page-229-0) out of a blueprinted [PortInterface](#page-229-0) defined in the stan-

**[TPS\_STDT\_00008] Compatibility of [PortPrototype](#page-230-0) with Blueprint** d [\[con](#page-74-1)[str\\_2526\]](#page-74-1), [\[constr\\_2527\]](#page-74-2), [\[constr\\_2528\]](#page-74-3) and [\[constr\\_2529\]](#page-74-4) apply for the compatibility

<span id="page-74-1"></span>**[constr\_2526] [PortInterface](#page-229-0) need to be compatible to the blueprints** d [Port-](#page-229-0)[Interface](#page-229-0) shall be compatible to their respective blueprints according to the compat-

**[constr\_2527] Blueprints shall live in package of a proper category** d As explained in detail in the [\[7\]](#page-8-6), model artifacts (in this case [PortPrototypeBlueprint](#page-73-0) and incompletely specified [PortInterface](#page-229-0)s) created for the purpose of becoming

<span id="page-74-3"></span>**[constr\_2528] [PortPrototype](#page-230-0)s shall not refer to blueprints of a [PortInter](#page-229-0)[face](#page-229-0)** d A port [PortPrototype](#page-230-0) shall not reference a [PortInterface](#page-229-0) which lives in

<span id="page-74-4"></span>**[constr\_2529] [PortPrototypeBlueprint](#page-73-0)s and derived [PortPrototype](#page-230-0)s shall reference proper [PortInterface](#page-229-0)s** d A [PortPrototypeBlueprint](#page-73-0) may reference a blueprint of [PortInterface](#page-229-0). According to [\[constr\\_2570\]](#page-48-5), a system description shall not contain blueprints. Therefore the reference to the [PortInterface](#page-229-0) may

In this case the [PortInterface](#page-229-0) referenced by the derived [PortPrototype](#page-230-0) shall be compatible to the [PortInterface](#page-229-0) (which is a blueprint) referenced by the [PortPro-](#page-73-0)

According to [\[constr\\_2526\]](#page-74-1) this can be ensured if the [PortInterface](#page-229-0) referenced by the [PortPrototypeBlueprint](#page-73-0) is the blueprint of the [PortInterface](#page-229-0) referenced

Note that [\[constr\\_2529\]](#page-74-4) is obviously also fulfilled if the [PortPrototypeBlueprint](#page-73-0) and the derived [PortPrototype](#page-230-0) reference a STANDARD [PortInterface](#page-229-0) (which

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

need to be rewritten when a [PortPrototype](#page-230-0) is derived from the blueprint.

of [PortPrototype](#page-230-0)s and [PortPrototypeBlueprint](#page-73-0)s c*[\(RS\\_STDT\\_00017\)](#page-14-3)*

blueprints shall reside in an [ARPackage](#page-186-1) of category BLUEPRINT. c*()*

*Attribute Type Mul. Kind Note*

AutosarDataPro

a package of category BLUEPRINT. c*()*

by the respective [PortPrototype](#page-230-0). c*()*

lives in a [ARPackage](#page-186-1) of [category](#page-221-1) "STANDARD").

totype

value ValueSpecificati on

<span id="page-74-0"></span>dardization process.

<span id="page-74-2"></span>ibility rules. c*()*

[totypeBlueprint](#page-73-0).

75 of 250

dataProtot ype

<span id="page-75-0"></span>**5.21 Blueprinting PortInterface**

Note that [\[constr\\_2500\]](#page-75-4) is a special case of [\[constr\\_2566\]](#page-47-4).

derived from two blueprints (*SMMap* and *RMMap*)

blueprinted. c*[\(RS\\_STDT\\_00026\)](#page-14-15)*

meta class. c*()*

76 of 250

**pingSet**

*RMMap*). From this, it is possible to

<span id="page-75-3"></span>**[TPS\_STDT\_00066] Blueprinting [PortInterface](#page-229-0)** d [PortInterface](#page-229-0) can be

<span id="page-75-4"></span>**[constr\_2500] [PortInterface](#page-229-0)s shall be of same kind** d Both objects ([Port-](#page-229-0)[Interface](#page-229-0)s) referenced by a blueprint mapping for port interfaces (represented by [BlueprintMapping](#page-192-0)) shall be of the same kind (e.g. both shall be [Sender-](#page-239-0)[ReceiverInterface](#page-239-0)s). In other words both interfaces shall be instances of the same

<span id="page-75-1"></span>**5.22 Blueprinting PortInterfaceMapping and PortInterfaceMap-**

<span id="page-75-2"></span>**[TPS\_STDT\_00009] Blueprinting [PortInterfaceMapping](#page-230-1) and [Port-](#page-230-2)[InterfaceMappingSet](#page-230-2)** d [PortInterfaceMapping](#page-230-1) can be blueprinted. [\[TPS\\_STDT\\_00065\]](#page-50-0) applies such that the blueprints of [PortInterfaceMapping](#page-230-1) are aggregated in a blueprint of [PortInterfaceMappingSet](#page-230-2). c*[\(RS\\_STDT\\_00026\)](#page-14-15)*

The intended use cases for blueprinting [PortInterfaceMapping](#page-230-1) are illustrated by figure [5.8.](#page-76-0) This diagram shows an [PortInterface](#page-229-0)(Blueprint) (*M*), and two ports typed by [PortInterface](#page-229-0) (*S*) respectively by [PortInterface](#page-229-0)(*R*). (*S*) and (*R*) are mapped to the blueprint (*M*) by a [PortInterfaceMapping](#page-230-1)(Blueprint) (*SMMap* and

1. derive [PortInterfaceMapping](#page-230-1) (*SRMap*) between (*S* and *R*) which is then

2. propose connectors between two components using the interfaces (*S* and *R*)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

derivedFrom

**Receiver**

blueprint

x y

<<PortInterfaceMapping>> RMMap

M/a -> R/x M/b -> R/y

a b

M PortInterface blueprint

blueprintMapping

<<PortInterfaceMapping>> SRMap

<span id="page-76-1"></span>The intended derived objects can be determined according to the following steps:

[Interface](#page-229-0)s containing *S* or *R* (in our example it would be *M*)

our example it would be *SMMap* and *RMMap*)

other [PortInterfaceMapping](#page-230-1)(Blueprint)

ing in the final mapping (*S/a* → *R/y*, *S/b* → *R/x*).

mapping (*S/a* → *R/y*, *S/b* → *R/x*).

77 of 250

a "blueprint reference" and a "non blueprint reference".

blueprintMapping blueprintMapping

**Figure 5.8: Deriving PortInterfaceMapping (1)**

1. find all [PortInterface](#page-229-0)(blueprint)s within the [BlueprintMapping](#page-192-0)s of [Port-](#page-229-0)

<span id="page-76-2"></span>2. find all [PortInterfaceMapping](#page-230-1)(Blueprint)s containing one of the [PortIn](#page-229-0)[terface](#page-229-0)(Blueprint)s from step [1](#page-76-1) and one of the [PortInterface](#page-229-0)s *S* and *R* (in

<span id="page-76-3"></span>3. derive a non blueprint [PortInterfaceMapping](#page-230-1) between *S* and R from the ones found in step [2.](#page-76-2) Note that all [PortInterfaceMapping](#page-230-1)s found so far have

Take one of the [PortInterfaceMapping](#page-230-1)(Blueprint)s from step [2](#page-76-2) and replace the "blueprint reference" by the corresponding "non blueprint reference" of the

M/b (blueprint in SMMap) -> S/a <-> M/b (blueprint in RMmap) -> R/y M/a (blueprint in SMMap) -> S/b <-> M/a (blueprint in RMmap) -> R/x

For example *M/b* would be substituted by *R/y* and *M/a* by *R/x* resulting in the final

Same result is achieved if *M/b* would be substituted by *S/a* and *M/a* by *S/b* result-

Implicit mappings (i.e. if data element names between [PortInterface](#page-229-0) and [PortInterface](#page-229-0)(blueprint) are identical then no [PortInterfaceMap-](#page-230-1)

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

— AUTOSAR CONFIDENTIAL —

S R

<span id="page-76-0"></span>S/a -> R/y S/b -> R/x

**Sender**

M/b -> S/a M/a -> S/b

<<PortInterfaceMapping>> SMMap

b a

[ping](#page-230-1)(blueprint) is needed) have to be considered too (for example by creating

4. Create [BlueprintMapping](#page-192-0)s for the created [PortInterfaceMapping](#page-230-1) (*SRMap*) in step [3](#page-76-3) to the involved [PortInterfaceMapping](#page-230-1)(blueprints)

**Listing 5.2: Scenario for Blueprints of PortInterfaceMapping (1)**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>M</SHORT-NAME>**

Listing [5.3](#page-77-1) shows that "LeftCompany" has created the [PortInterface](#page-229-0) named *S* derived from the [PortInterface](#page-229-0)(Blueprint) *M*. Thereby the description **how** this takes place is given in the blueprint of an appropriate [PortInterfaceMapping](#page-230-1) named

**Listing 5.3: Scenario for Blueprints of PortInterfaceMapping (2)**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>a</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>b</SHORT-NAME>**

**<SHORT-NAME>PortInterfaces\_Blueprint</SHORT-NAME>**

"temporary" mappings).

(*SMMap* and *RMMap*).

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-77-1"></span>*SMMap*.

78 of 250

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

The scenario is shown in the now following listings:

• Listing [5.3](#page-77-1) shows the part of LeftCompany

• Listing [5.4](#page-79-0) shows the part of RightCompany

**<SHORT-NAME>AUTOSAR</SHORT-NAME>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**<SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>LeftCompany</SHORT-NAME>**

**<SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>PortInterfaces</SHORT-NAME>**

• Listing [5.2](#page-77-0) shows the definitions e.g. given by AUTOSAR.

<span id="page-77-0"></span>• Listing [5.5](#page-80-0) shows the part of the integration in a Project

**<SHORT-NAME>S</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>b</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>a</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<BLUEPRINT-MAPPING-SET>**

**-2>**

**<BLUEPRINT-MAPS>**

**</BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

**<BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPPING>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**<L-2 L=**"EN"**></L-2>**

**<PORT-INTERFACE-MAPPINGS>**

**<DATA-MAPPINGS>**

**<DATA-PROTOTYPE-MAPPING>**

**<PORT-INTERFACE-MAPPING-SET>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

79 of 250

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**</SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>BlueprintMappingSets</SHORT-NAME>**

**<SHORT-NAME>S\_isDerivedFrom\_M</SHORT-NAME>**

**<L-2 L=**"EN"**>This states <E>that</E> S is derived from M</L**

**<DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE"**>**/**LeftCompany**/

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>SMMap</SHORT-NAME>**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

PROTOTYPE"**>**/**AUTOSAR**/**PortInterfaces\_Blueprint**/**M**/**a</**

PROTOTYPE"**>**/**LeftCompany**/**PortInterfaces**/**S**/**b</SECOND**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<L-2 L=**"EN"**>This defines <E>how</E> S is derived** (**and**

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE"**>**/**AUTOSAR**/ **PortInterfaces\_Blueprint**/**M</BLUEPRINT-REF>**

**PortInterfaces**/**S</DERIVED-OBJECT-REF>**

**<SHORT-NAME>PortInterfaceMappingSets\_Blueprint</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>BP</SHORT-NAME>**

**therefore mapped to**) **from M</L-2>**

**FIRST-DATA-PROTOTYPE-REF>**

— AUTOSAR CONFIDENTIAL —

**-DATA-PROTOTYPE-REF>**

**<VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**</DATA-PROTOTYPE-MAPPING> <DATA-PROTOTYPE-MAPPING>**

**</DATA-PROTOTYPE-MAPPING>**

**</DATA-MAPPINGS>**

**<SHORT-NAME>RightCompany</SHORT-NAME>**

**<SENDER-RECEIVER-INTERFACE> <SHORT-NAME>R</SHORT-NAME>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<BLUEPRINT-MAPPING-SET>**

**-2>**

**<BLUEPRINT-MAPS>**

**<BLUEPRINT-MAPPING>**

**</SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>BlueprintMappingSets</SHORT-NAME>**

**<SHORT-NAME>R\_isDerivedFrom\_M</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<L-2 L=**"EN"**>This states <E>that</E> S is derived from M</L**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<SHORT-NAME>PortInterfaces</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>x</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>y</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-79-0"></span>*RMMap*.

80 of 250

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**</PORT-INTERFACE-MAPPINGS> </PORT-INTERFACE-MAPPING-SET>**

**FIRST-DATA-PROTOTYPE-REF>**

**</VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

Listing [5.4](#page-79-0) shows that "RightCompany" has crated the [PortInterface](#page-229-0) named *R* derived from the [PortInterface](#page-229-0)(Blueprint) *M*. Thereby the description **how** this takes place is given in the blueprint of an appropriate [PortInterfaceMapping](#page-230-1) named

**Listing 5.4: Scenario for Blueprints of PortInterfaceMapping (3)**

**-DATA-PROTOTYPE-REF>**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

PROTOTYPE"**>**/**AUTOSAR**/**PortInterfaces\_Blueprint**/**M**/**b</**

PROTOTYPE"**>**/**LeftCompany**/**PortInterfaces**/**S**/**a</SECOND**

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE"**>**/**AUTOSAR**/ **PortInterfaces\_Blueprint**/**M</BLUEPRINT-REF>**

**PortInterfaces**/**R</DERIVED-OBJECT-REF>**

**<SHORT-NAME>PortInterfaceMappingSets\_Blueprint</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>BP</SHORT-NAME>**

**therefore mapped to**) **from M</L-2>**

**FIRST-DATA-PROTOTYPE-REF>**

**SECOND-DATA-PROTOTYPE-REF>**

**FIRST-DATA-PROTOTYPE-REF>**

**SECOND-DATA-PROTOTYPE-REF>**

**</VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

Listing [5.5](#page-80-0) shows that "Project" used contributions from "RightCompany" and "Left-Company". Thereby it maps *S* to *R* in [PortInterfaceMapping](#page-230-1) *SRMap*. This is

**Listing 5.5: Scenario for Blueprints of PortInterfaceMapping (4)**

— AUTOSAR CONFIDENTIAL —

**<VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**</BLUEPRINT-MAPPING>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**<PORT-INTERFACE-MAPPING-SET>**

**<PORT-INTERFACE-MAPPINGS>**

**<DATA-MAPPINGS>**

**<DATA-PROTOTYPE-MAPPING>**

**</DATA-PROTOTYPE-MAPPING> <DATA-PROTOTYPE-MAPPING>**

**</DATA-PROTOTYPE-MAPPING>**

**</DATA-MAPPINGS>**

<span id="page-80-0"></span>derived from two blueprints (*SMMap* and *SRMap*).

**<SHORT-NAME>Project</SHORT-NAME>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

**<AR-PACKAGE>**

81 of 250

**</PORT-INTERFACE-MAPPINGS> </PORT-INTERFACE-MAPPING-SET>**

**<DESC>**

**</DESC>**

**</BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE"**>**/**RightCompany**/

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>RMMap</SHORT-NAME>**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**RightCompany**/**PortInterfaces**/**R**/**x</**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**RightCompany**/**PortInterfaces**/**R**/**y</**

PROTOTYPE"**>**/**AUTOSAR**/**PortInterfaces\_Blueprint**/**M**/**a</**

PROTOTYPE"**>**/**AUTOSAR**/**PortInterfaces\_Blueprint**/**M**/**b</**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<L-2 L=**"EN"**>This defines <E>how</E> R is derived** (**and**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>PortInterfaceMappingSets</SHORT-NAME>**

**<SHORT-NAME>SRMap</SHORT-NAME>**

**<DATA-PROTOTYPE-MAPPING>**

**</DATA-PROTOTYPE-MAPPING> <DATA-PROTOTYPE-MAPPING>**

**</DATA-PROTOTYPE-MAPPING>**

**<SHORT-NAME>BlueprintMappingSets</SHORT-NAME>**

**<SHORT-NAME>ProjectMap1</SHORT-NAME>**

**</DATA-MAPPINGS>**

**<BLUEPRINT-MAPPING-SET>**

**<BLUEPRINT-MAPS>**

**<BLUEPRINT-MAPPING>**

**BLUEPRINT-REF>**

**OBJECT-REF> </BLUEPRINT-MAPPING> <BLUEPRINT-MAPPING>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

82 of 250

**<DESC>**

**</DESC>**

**</PORT-INTERFACE-MAPPINGS> </PORT-INTERFACE-MAPPING-SET>**

**DATA-PROTOTYPE-REF>**

**DATA-PROTOTYPE-REF>**

**SECOND-DATA-PROTOTYPE-REF>**

**SECOND-DATA-PROTOTYPE-REF>**

**</VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**SMMap and RMMap simultaneously</L-2>**

— AUTOSAR CONFIDENTIAL —

**<VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**<L-2 L=**"EN"**>This defines <E>how</E> S is mapped R</L-2>**

PROTOTYPE"**>**/**LeftCompany**/**PortInterfaces**/**S**/**b</FIRST-**

PROTOTYPE"**>**/**LeftCompany**/**PortInterfaces**/**S**/**a</FIRST-**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**RightCompany**/**PortInterfaces**/**R**/**x</**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**RightCompany**/**PortInterfaces**/**R**/**y</**

**<L-2 L=**"EN"**>This states <E>that</E> SRMap is derived from**

**<DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/**LeftCompany** /**PortInterfaceMappingSets\_Blueprint**/**BP**/**SMMap</**

**Project**/**PortInterfaceMappingSets**/**Set1**/**SRMap</DERIVED-**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<PORT-INTERFACE-MAPPING-SET> <SHORT-NAME>Set1</SHORT-NAME> <PORT-INTERFACE-MAPPINGS>**

**<DATA-MAPPINGS>**

**<DESC>**

**</DESC>**

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/

<span id="page-82-5"></span>**[TPS\_STDT\_00022] Blueprinting [SwBaseType](#page-240-2)** d [SwBaseType](#page-240-2) can be blueprinted. c

<span id="page-82-4"></span>**[TPS\_STDT\_00024] Blueprinting [SwComponentType](#page-240-0)** d [SwComponentType](#page-240-0) can be

<span id="page-82-8"></span>**[constr\_2568] [SwComponentType](#page-240-0)s shall be of same kind** d Both objects ([SwCom](#page-240-0)[ponentType](#page-240-0)s) referenced by a blueprint mapping for port interfaces (represented by [BlueprintMapping](#page-192-0)) shall be of the same kind (e.g. both shall be [AtomicSwCom](#page-190-1)[ponentType](#page-190-1)s). In other words both components shall be instances of the same meta

<span id="page-82-6"></span>**[TPS\_STDT\_00026] Blueprinting [SwAddrMethod](#page-239-1)** d [SwAddrMethod](#page-239-1) can be

<span id="page-82-7"></span>**[TPS\_STDT\_00079] Blueprinting [VfbTiming](#page-248-2)** d [VfbTiming](#page-248-2) can be blueprinted. c

One of the essential purposes of blueprinting VFB Timing is enabling one to specify temporal characteristics of interfaces specified in the AUTOSAR Application Interface

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/

**RMMap</BLUEPRINT-REF>**

**OBJECT-REF> </BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-82-0"></span>**5.23 Blueprinting SwBaseType**

<span id="page-82-1"></span>**5.24 Blueprinting SwComponentType**

blueprinted. c*[\(RS\\_STDT\\_00011,](#page-13-11) [RS\\_STDT\\_00012\)](#page-13-12)*

Note that [\[constr\\_2568\]](#page-82-8) is a special case of [\[constr\\_2566\]](#page-47-4).

<span id="page-82-2"></span>**5.25 Blueprinting SwAddrMethods**

blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

*[\(RS\\_STDT\\_00029\)](#page-15-9)*

83 of 250

<span id="page-82-3"></span>**5.26 Blueprinting VfbTiming**

*[\(RS\\_STDT\\_00029\)](#page-15-9)*

class. c*()*

**RightCompany**/**PortInterfaceMappingSets\_Blueprint**/**BP**/

**Project**/**PortInterfaceMappingSets**/**Set1**/**SRMap</DERIVED-**

Table [\[12\]](#page-8-11). In particular, one likes to specify timing constraints imposed on sampling

Figure [5.9](#page-83-0) shows the basic structure of a VFB Timing Blueprint and how the specified timing elements reference other blueprint elements, specifically the elements [Port-](#page-73-0)[PrototypeBlueprint](#page-73-0) and port interface elements which are referenced by the element [PortInterface](#page-229-0); like variable data prototypes (data elements), client-server

<span id="page-83-0"></span>**Figure 5.9: VFB Timing Blueprint**

A VFB Timing Blueprint consists of timing descriptions events related to the AUTOSAR VFB view, timing description event chains, and timing constraints as defined in the

A VFB Timing references the software component it is associated with. In case of a VFB Timing Blueprint this reference need not to be set, but in the derived VFB Timing the [VfbTiming](#page-248-2).[component](#page-248-3) shall be set properly. In addition, any reference to [PortPrototypeBlueprint](#page-73-0) shall be replaced by the corresponding reference to the

The following constraints apply to VFB Timing Blueprints and shall be considered when

**[constr\_2589] In VFB Timing Blueprint [TDEventVfbPort](#page-247-0) shall reference [Port-](#page-73-0)[PrototypeBlueprint](#page-73-0)** d In a VFB Timing Blueprint [TDEventVfbPort](#page-247-0) shall reference [PortPrototypeBlueprint](#page-73-0). In other words, a VFB Timing Description Event specified in a VFB Timing Blueprint shall always reference a Port Prototype Blueprint.

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

rate, recurrence, age, latency, etc. for such interfaces.

"AUTOSAR Specification of Timing Extensions" [\[13\]](#page-8-12).

[PortPrototype](#page-230-0).

c*()*

84 of 250

<span id="page-83-1"></span>creating such blueprints.

operations, mode declarations, and triggers.

In this subsection an example for a VFB Timing Blueprint is given. It is based on contents of the AUTOSAR document "Explanation of Application Interfaces of the Power-

<span id="page-84-1"></span>**Figure 5.10: VFB Timing Blueprint Simple Example**

As sketched in Figure [5.10](#page-84-1) a VFB Timing Blueprint is specified. This blueprint consists of a timing description event called "tde\_Vdpr\_AccrPedlRat" that references the port prototype blueprint called "AccrPedlRat"; and also references the variable data prototype called "AccrPedlRat" of the port interface called "AccrPedlRat1". The latter is referenced by the mentioned port prototype blueprint, too. In addition, a timing constraint, specifically a periodic event triggering constraint, is imposed on the timing description event. In essence, this timing model specifies that the variable data prototype called "AccrPedlRat" shall be received at a rate given by the periodic event

The listing [5.6](#page-84-2) provides the corresponding contents of the ARXML file related to the example shown in Figure [5.10,](#page-84-1) but contains further timing description events and an additional age timing constraint imposed on the receiption of the specific variable data

**Listing 5.6: Example for VFB Timing Blueprint**

**<SHORT-NAME>vfbTiming\_AccrPedlRat</SHORT-NAME>**

**<SHORT-NAME>tde\_Vdps\_AccrPedlRat</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**>**/**AUTOSAR**/**AISpecification**/

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>VfbTimingBlueprint</SHORT-NAME>**

**<PORT-PROTOTYPE-BLUEPRINT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT"

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-84-0"></span>**5.26.1 Example**

train Domain" [\[14\]](#page-8-13).

triggering constraint.

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<VFB-TIMING>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**<TIMING-DESCRIPTIONS>**

<span id="page-84-2"></span>prototype.

85 of 250

**PortPrototypeBlueprints\_Blueprint**/**AccrPedlRat</PORT-**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**AUTOSAR**/ **AISpecification**/**PortInterfaces\_Blueprint**/**AccrPedlRat1**/

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<PORT-PROTOTYPE-BLUEPRINT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT"

**PortPrototypeBlueprints\_Blueprint**/**AccrPedlRat</PORT-**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**AUTOSAR**/ **AISpecification**/**PortInterfaces\_Blueprint**/**AccrPedlRat1**/

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<PORT-PROTOTYPE-BLUEPRINT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT"

**PortPrototypeBlueprints\_Blueprint**/**AccrPedlRat</PORT-**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**AUTOSAR**/ **AISpecification**/**PortInterfaces\_Blueprint**/**AccrPedlRat1**/

**<EVENT-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **VfbTimingBlueprint**/**vfbTiming\_AccrPedlRat**/

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>tde\_Vdpr\_AccrPedlRat</SHORT-NAME>**

**PROTOTYPE-BLUEPRINT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**>**/**AUTOSAR**/**AISpecification**/

**AccrPedlRat</DATA-ELEMENT-REF>**

**<SHORT-NAME>tde\_Vdp\_AccrPedlRat</SHORT-NAME>**

**PROTOTYPE-BLUEPRINT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**>**/**AUTOSAR**/**AISpecification**/

**AccrPedlRat</DATA-ELEMENT-REF>**

**<SHORT-NAME>pet\_AccrPedlRat</SHORT-NAME>**

**tde\_Vdp\_AccrPedlRat</EVENT-REF>**

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-NAME>ac\_AccrPedlRat</SHORT-NAME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**PROTOTYPE-BLUEPRINT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<PERIODIC-EVENT-TRIGGERING>**

**<CSE-CODE>**0**</CSE-CODE>**

**<CSE-CODE>**0**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING>**

**<CSE-CODE>**0**</CSE-CODE>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<MAXIMUM>**

**</MAXIMUM>**

86 of 250

**<AGE-CONSTRAINT>**

**AccrPedlRat</DATA-ELEMENT-REF>**

**<SCOPE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **VfbTimingBlueprint**/**vfbTiming\_AccrPedlRat**/

Figure [5.11](#page-86-3) shows the VFB Timing Blueprint and the derived VFB Timing for a specific

<span id="page-86-3"></span>**Figure 5.11: Deriving a VFB Timing Blueprint**

<span id="page-86-0"></span>**5.27 Blueprinting ClientServerInterfaceToBswModuleEntry-**

<span id="page-86-1"></span>**[TPS\_STDT\_00083] Blueprinting [ClientServerInterfaceToBswModuleEn](#page-203-0)[tryBlueprintMapping](#page-203-0)** d [ClientServerInterfaceToBswModuleEntry-](#page-203-0)

<span id="page-86-2"></span>**[TPS\_STDT\_00084] [ClientServerOperationBlueprintMapping](#page-88-0) predetermines the implementation of an [ClientServerOperation](#page-204-0)** d A [ClientServer-](#page-88-0)[OperationBlueprintMapping](#page-88-0) expresses the intended implementation of a

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[BlueprintMapping](#page-203-0) can be blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

**tde\_Vdpr\_AccrPedlRat</SCOPE-REF>**

**</AGE-CONSTRAINT> </TIMING-REQUIREMENTS>**

**</VFB-TIMING>**

software component called "SW-C\_A".

**BlueprintMapping**

87 of 250

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

> Identifiable PortInterface:: ApplicationError + errorCode :Integer

ARElement AtpBlueprint AtpBlueprintable

Identifiable

«atpVariation» +argument 0..\* {ordered}

AutosarDataPrototype

[ClientServerOperation](#page-204-0) by a specific [BswModuleEntry](#page-200-0) under consideration of

PortInterface PortInterface:: ClientServerInterface

> +operation 1..\* «atpVariation»

> > 1

+clientServerInterface 0..\*

1

+clientServerOperation

AtpStructureElement Identifiable PortInterface:: ClientServerOperation

+possibleError

+possibleError 0..\*

BswInterfaces::BswModuleEntry + bswEntryKind :BswEntryKindEnum [0..1]

PortInterface::ArgumentDataPrototype

+argument \* {ordered} «atpVariation»

+ serverArgumentImplPolicy :ServerArgumentImplPolicyEnum [0..1]

+ swServiceImplPolicy :SwServiceImplPolicyEnum

ServiceProcessTask::SwServiceArg + direction :ArgumentDirectionEnum [0..1]

+ executionContext :BswExecutionContext + functionPrototypeEmitter :NameToken [0..1]

+ callType :BswCallType

+ direction :ArgumentDirectionEnum

+bswModuleEntry 1

+ isReentrant :Boolean + isSynchronous :Boolean + role :Identifier [0..1] + serviceId :PositiveInteger [0..1]

+returnType 0..1

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

the expected usage of [PortDefinedArgumentValue](#page-229-2)s. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

ARElement AtpBlueprint

ClientServerOperationBlueprintMapping

+operationMapping 1..\*

«atpVariation»

«atpMixed» BlockElements::DocumentationBlock

+blueprintMappingGuide

**Figure 5.12: Client Server Operation Blueprint Mapping**

— AUTOSAR CONFIDENTIAL —

+blueprintMappingGuide 0..1

0..1

AtpBlueprint AtpBlueprintable AutosarDataType

ImplementationDataTypes:: ImplementationDataType + dynamicArraySizeProfile :String [0..1] + typeEmitter :NameToken [0..1]

+valueType 1

PortDefinedArgumentBlueprint

0..\* {ordered}

+portDefinedArgumentBlueprint

88 of 250

«atpVariation»

ClientServerInterfaceToBswModuleEntryBlueprintMapping

*Class* **ClientServerOperationBlueprintMapping**

ModuleEntryMapping

*Attribute Type Mul. Kind Note*

[Documentation](#page-210-0)

[BswModuleEntr](#page-200-0)

[ClientServerOp](#page-204-0)

software module descriptions respectively.

[Value](#page-229-2)s matches the signature of the [BswModuleEntry](#page-200-0).

the role argument of the [clientServerOperation](#page-88-2) c*()*

[Block](#page-210-0)

[eration](#page-204-0)

[y](#page-200-0)

*Base* ARObject

blueprintM appingGui

<span id="page-88-1"></span>bswModul eEntry

<span id="page-88-2"></span>clientServe rOperation

definitions. c*()*

89 of 250

de

*Package* M2::AUTOSARTemplates::StandardizationTemplate::ClientServerInterfaceToBsw

0..1 aggr This attribute offers the possibility to provide

dedicated to.

**Table 5.6: ClientServerOperationBlueprintMapping**

The [ClientServerOperationBlueprintMapping](#page-88-0) can be used to ensure and/or track the compatibility of [BswModuleEntry](#page-200-0)s which are supposed to implement [ClientServerOperation](#page-204-0)s. It can already be defined in an early phase of the methodology when interfaces are defined. Thereby the [ClientServerOpera](#page-88-0)[tionBlueprintMapping](#page-88-0) can already be defined without all implementation details of the later required [SwComponentType](#page-240-0), [SwcInternalBehavior](#page-243-0), [BswMod-](#page-196-0)

Please note that the [ClientServerInterfaceToBswModuleEntry-](#page-203-0)[BlueprintMapping](#page-203-0) has no direct impact to the later generated RTE. The setup of the RTE is solely determined by the derived objects of [ClientServerOperation](#page-204-0), [BswModuleEntry](#page-200-0) and the completed software component descriptions and basic

Such a mapping enables the formal check whether the number of arguments and the data types of arguments of the operation + additional [PortDefinedArgument-](#page-229-2)

<span id="page-88-3"></span>**[constr\_2597] [ClientServerOperationBlueprintMapping](#page-88-0) constraints number of arguments** d The number of arguments of the [BswModuleEntry](#page-200-0) referenced by a [bswModuleEntry](#page-88-1) shall be identical to the number of portDefinedArgumentBlueprints of the owning [ClientServerInterfaceToBswModuleEntry-](#page-203-0)[BlueprintMapping](#page-203-0) plus the number of [ArgumentDataPrototype](#page-190-2)s aggregated in

<span id="page-88-4"></span>**[constr\_2598] [ClientServerOperationBlueprintMapping](#page-88-0) constraints the types of arguments** d The arguments in the ordered lists [bswModuleEntry](#page-88-1) and the matching arguments in the set union of the ordered lists [portDefinedArgument-](#page-203-1)[Blueprint](#page-203-1) plus [clientServerOperation](#page-88-2) shall result in the identical C data type

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[uleDescription](#page-196-0), [BswInternalBehavior](#page-193-0) and [SwcBswMapping](#page-242-0).

1 ref The referenced BswModuleEntry represents the

1 ref The referenced ClientServerOperation represents the client server operation the mapping is

<span id="page-88-0"></span>additional information with respect to the mapping.

BswModuleEntry the mapping is dedicated to.

*Note* This class describes a specific mapping between a ClientServerOperation in a ClientServerInterface blueprint and a BswModuleEntry blueprint.

<span id="page-89-1"></span>**[TPS\_STDT\_00012] Defining Keywords** d The meta-class [KeywordSet](#page-89-3) can be used to define sets of [Keyword](#page-90-1)s. The purpose of a [Keyword](#page-90-1) is to contribute parts of names for AUTOSAR model elements. c*[\(RS\\_STDT\\_00005,](#page-13-10) [RS\\_STDT\\_00008,](#page-13-1)*

As an example, the [shortName](#page-232-0) "CmftMngt" is composed out of two [Keyword](#page-90-1)s with

+keyword 0..\*

**Figure 6.1: Keyword and KeywordSet**

<span id="page-89-2"></span>**[TPS\_STDT\_00069] Attributes of Keyword** d The meta-class [Keyword](#page-90-1) is derived from [Identifiable](#page-221-0). The attributes of [Identifiable](#page-221-0) shall be applied for [Keyword](#page-90-1)

**[shortName](#page-232-0)** represents the unique name of the keyword. In the example above it

**[longName](#page-226-1)** represents the long form of the keyword, typically its an unabbreviated

**[desc](#page-221-2)** represents the definition of the keyword in terms of a verbal description allow-

**[introduction](#page-222-0)** represents a verbal description of a use case. This can be used for

*Note* This meta--class represents the ability to collect a set of predefined keywords.

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

keyword [Keyword](#page-90-1) \* aggr This is one particular keyword in the keyword set.

**Table 6.1: KeywordSet**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

ing to identify whether the keyword applies for a specific case. In the example above the description would be "This keyword is used to express something as

would be "Cmft". Note that this is used only for identifying the keyword. The

Identifiable

Keyword + abbrName :NameToken + classification :NameToken [0..\*]

Keywords are referenced to be part of name pattern as specified in Chapter [4.4.](#page-55-0)

ARElement AtpBlueprint AtpBlueprintable KeywordSet

contributed name part is taken from [abbrName](#page-90-2).

technical term. In the example above it would be "Comfort".

*Package* M2::AUTOSARTemplates::StandardizationTemplate::Keyword

<span id="page-89-3"></span>**Tags:** atp.recommendedPackage=KeywordSets

<span id="page-89-0"></span>**6 Keywords**

*[RS\\_STDT\\_00042\)](#page-15-7)*

as follows.

the [abbrName](#page-90-2) "Cmft" and "Mngt".

comfortable or convenient".

c*[\(RS\\_STDT\\_00005,](#page-13-10) [RS\\_STDT\\_00042\)](#page-15-7)*

*Class* **KeywordSet**

90 of 250

additional explanations or examples.

*Attribute Type Mul. Kind Note*

*Class* **Keyword**

<span id="page-90-3"></span>classificati

Preposition .

**<AR-PACKAGES> <AR-PACKAGE>**

<span id="page-90-4"></span>seen in [\[3\]](#page-8-2).

91 of 250

on

naming conventions.

*Attribute Type Mul. Kind Note*

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

**<SHORT-NAME>AUTOSAR</SHORT-NAME>**

**<KEYWORD-SET>**

**<KEYWORDS> <KEYWORD>**

**<SHORT-NAME>AISpecification</SHORT-NAME>**

**<SHORT-NAME>KeywordSets</SHORT-NAME>**

**<SHORT-NAME>KeywordList</SHORT-NAME>**

**<SHORT-NAME>Cmft</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

/r4.0 AUTOSAR\_4-1-3.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<AR-PACKAGES> <AR-PACKAGE>**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::Keyword

*Base* ARObject, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

Application of keywords is not limited to particular names.

*Note* This meta-class represents the ability to predefine keywords which may subsequently

<span id="page-90-2"></span>abbrName NameToken 1 attr This attribute specifies an abbreviated name of a

**Table 6.2: Keyword**

<span id="page-90-0"></span>**[TPS\_STDT\_00070] Classification of Keywords** d The attribute [classification](#page-90-3) depends on the applied naming convention. c*[\(RS\\_STDT\\_00005,](#page-13-10) [RS\\_STDT\\_00042\)](#page-15-7)*

For example, the values could be according to table 2 of [\[15\]](#page-8-14) such as Action-PhysicalType, Condition-Qualifier, Index, Mean-Environment-Device,

Listing [6.1](#page-90-4) illustrates an example how to use [Keyword](#page-90-1). More elaborate usage can be

**Listing 6.1: example for keywords**

**<AUTOSAR xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance" **xmlns=**"http: //autosar.org/schema/r4.0" **xsi:schemaLocation=**"http://autosar.org/schema

<span id="page-90-1"></span>be used to construct names following a given naming convention, e.g. the AUTOSAR

Note that such names is not only shortName. It could be symbol, or even longName.

NameToken \* attr This attribute allows to attach classification to the

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token.

Keyword such as MEAN, ACTION, CONDITION,

AUTOSAR naming conventions.

E.g. it may consist of digits only.

INDEX, PREPOSITION

.

**<LONG-NAME>**

**</LONG-NAME>**

**L-2>**

**<CLASSIFICATIONS>**

**</CLASSIFICATIONS>**

**>**

**<DESC>**

**</DESC>**

**</KEYWORD> </KEYWORDS> </KEYWORD-SET>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

*[\(RS\\_STDT\\_00005,](#page-13-10) [RS\\_STDT\\_00042\)](#page-15-7)*

**<CATEGORY>RELATION</CATEGORY>**

<span id="page-91-2"></span>This is delivered according to the example in Listing [6.2](#page-91-2)

**<SHORT-NAME>Drv\_declinations</SHORT-NAME>**

**<ELEMENT-ROLE>DECLINATION\_OF</ELEMENT-ROLE>**

**</AUTOSAR>**

**<COLLECTION>**

**<ELEMENT-REFS>**

**</ELEMENT-REFS>**

**</COLLECTION>**

92 of 250

**<SOURCE-ELEMENT-REFS>**

**ELEMENT-REF> </SOURCE-ELEMENT-REFS>**

**<L-4 L=**"EN"**>Comfort</L-4>**

**<ABBR-NAME>Cmft</ABBR-NAME>**

<span id="page-91-0"></span>**[TPS\_STDT\_00068] Expressing "stem"-Relation of Keywords** d There are keywords which basically stem from the same root. This relationship is expressed by an [Collection](#page-204-1) where the [elementRole](#page-205-1) is named DECLINATION\_OF. The root is denoted [sourceElement](#page-205-2). The declinations are denoted in [element](#page-204-2). The root is not a declination of itself, and therefore is not mentioned as an [element](#page-204-2) again. c

As an example for [\[TPS\\_STDT\\_00068\]](#page-91-0) the keywords Drvr, Drvg stem from Drv[1](#page-91-1)

**Listing 6.2: Example for Stem Relation of Keywords**

**<ELEMENT-REF BASE=**"KW" **DEST=**"KEYWORD"**>KeywordList**/**Drvr</ELEMENT-REF> <ELEMENT-REF BASE=**"KW" **DEST=**"KEYWORD"**>KeywordList**/**Drvg</ELEMENT-REF>**

**<SOURCE-ELEMENT-REF BASE=**"KW" **DEST=**"KEYWORD"**>KeywordList**/**Drv</SOURCE-**

<span id="page-91-1"></span><sup>1</sup>Note that Drv is not an [element](#page-204-2) of this [Collection](#page-204-1) since it is not a declination of itself.

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<L-2 L=**"EN"**>comfort**. **this keyword is used to**

**express something as comfortable or convenient</**

**<CLASSIFICATION>Condition**-**Qualifier</CLASSIFICATION**

BSW Types

<span id="page-92-0"></span>**7 Deriving from AUTOSAR-provided Blueprints**

structure specified in [TPS\_GST\_00080].

BSW Standard Package

For example the Platformtypes [\[16\]](#page-8-15) blueprinted in

/AUTOSAR\_Platform/ImplementationDatatypes/uint8

/AUTOSAR/Platform/ImplementationDatatypes\_Blueprint/uint8

shall be implemented in (and therefore safely be accessible through)

*[RS\\_STDT\\_00030\)](#page-15-10)*

93 of 250

Model elements provided by AUTOSAR are mainly provided as blueprints. This holds true in particular for the Application Interfaces [\[12\]](#page-8-11) but also for the Software Specifications of the BSW layer. These AUTOSAR delivered model elements follow the package

Figure [7.1](#page-92-2) illustrates the methodology to define data types for BSW module. The BSW Standard Package contains blueprints. In the above scenario, [\[TPS\\_STDT\\_00067\]](#page-92-1) shall be followed but of course also holds true for the data types of other modules.

Basic Software Designer Basic Software Module Developer

«performs»

<span id="page-92-2"></span>Define BSW Types

**Figure 7.1: Define Bsw Types**

<span id="page-92-1"></span>**[TPS\_STDT\_00067] Standardized Path for Standardized Elements** d Objects derived from standardized blueprints, shall follow a package path as specified in [TPS\_GST\_00083]. That is, providers of Software components can rely that all AUTOSAR defined model elements can be accessed through a predicable path. c*[\(RS\\_STDT\\_00001,](#page-13-3) [RS\\_STDT\\_00002,](#page-13-4) [RS\\_STDT\\_00014,](#page-14-0) [RS\\_STDT\\_00028,](#page-14-13)*

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

«performs»

1

«inoutput» 0..1 «input»

0..1

Develop an Abstract System Description

Develop System

0..1 «input»

0..1 «input»

«input» 0..1

«output» 0..\*

System Constraint Description

Transformer Design Bundle

«input»

Develop Basic Software

«output» 1..\*

0..\* «input»

BSW Standard Package

1

BSW Module Delivered Bundle

*SwComponentType* **CompositionSw ComponentType**

> {redefines atpType}

**RootSw CompositionPrototype**

\* «isOfType» +softwareComposition 1

+rootSoftwareComposition 0..1 «atpVariation,atpSplitable»

<span id="page-93-3"></span>**Figure 8.1: Overview of Description of Data Exchange Point**

Profiles of Data Exchange Points intend to improve the interoperability between tools by describing which data is expected for a given activity or task in the

— AUTOSAR CONFIDENTIAL —

<span id="page-93-2"></span>**[TPS\_STDT\_00100] Motivation of Description of Data Exchange Points** d

methodology (see figure [8.1\)](#page-93-3). c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)*

*AtpPrototype Identifiable*

+ containerIPduHeaderByteOrder :ByteOrderEnum [0..1] + ecuExtractVersion :RevisionLabelString [0..1] + pncVectorLength :PositiveInteger [0..1] + pncVectorOffset :PositiveInteger [0..1] + systemVersion :RevisionLabelString

*FibexElement*

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

«atpVariation» +fibexElement \*

*PackageableElement*

«atpVariation» Tags: vh.latestBindingTime = postBuild

«atpVariation» Tags: vh.latestBindingTime = systemDesignTime

«atpSplitable» +flatMap 0..1

1..\*

**Basic Software System Virtual Functional Bus**

Integrate Software for ECU

«input»

ECU Extract

Develop Sub-System

1 «input»

Abstract System Description

«input»

0..\* «input»

1..\* «input»

System Extract

«output»

1..\* «output» 1..\*

1 «input»

«output» 0..\*

0..\* «input»

«output» 1..\*

ECU Software Delivered

*ARElement AtpBlueprint AtpBlueprintable* **FlatMap**

> «atpVariation» Tags: vh.latestBindingTime = postBuild

*ARElement* **ClientIdDefinitionSet**

*Identifiable* **ClientIdDefinition** + clientId :Numerical

«atpVariation,atpSplitable» +clientIdDefinition 0..\*

> «instanceRef» +clientServerOperation

**System**

+clientIdDefinitionSet 0..\*

«output» 1

**Software Component**

VFB AUTOSAR Standard Package

1..\* «input»

> «output» 1

> > «input»

1

Overall VFB System

Develop a VFB System Description

Develop Application Software

**ECU**

*ARElement AtpStructureElement*

*AtpStructureElement Identifiable* **ClientServ erOperation**

*Identifiable*

**SystemMapping**

+mapping 0..\* «atpVariation,atpSplitable»

Delivered Atomic Software Components

1..\*

«output» 1..\*

<span id="page-93-0"></span>**8 Description of Data Exchange Points**

<span id="page-93-1"></span>**8.1 Overview**

94 of 250

Profile of Data Exchange Point

> Profile of Data Exchange Point (Consuming Tool)

Producing Tool Consuming Tool

<span id="page-94-2"></span>**Figure 8.2: Documentation and Analysis of Data Interface of Tools**

<span id="page-94-0"></span>**[TPS\_STDT\_00115] Analysis of Tool Compatibility** d Profile of Data Exchange Points enable structured documentation of the subset of the AUTOSAR

In other words: the profile describes the data interface of the tool. The availability of profiles enables initial checks of compatibility of tools before actual AUTOSAR models are available (e.g. due to IP issues, new features that are not yet implemented, ...). Commonalities usually show low risk of interoperability issues. Differences or unde-

The formalized description of Data Exchange Points additionally enables tool support for finding locations with high risk of interoperability issues. However, the interpretation of the results requires engineering know how and interaction between tool vendors and

<span id="page-94-1"></span>**[TPS\_STDT\_00116] Limitation of Analysis of Profile of Data Exchange**

The analysis of the compatibility of two or more Profile of Data Exchange Points has the goal to identify potential interoperability issues. The analysis of profiles can help identifying some issues. However, the analysis cannot guarantee the absence of interoperability issues. This analysis does not replace other interoperability check mechanisms such as the creation and processing of example AUTOSAR models that make use of the intended features (reference models). c*[\(RS\\_STDT\\_00117,](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

standard that is supported or explicitly not supported by a tool (see figure [8.2\)](#page-94-2).

fined information show potential high risk of interoperability issues.

users. c*[\(RS\\_STDT\\_00117,](#page-17-0) [RS\\_STDT\\_00118\)](#page-18-0)*

**Points** d

95 of 250

*[RS\\_STDT\\_00118\)](#page-18-0)*

**Analyze Compatibility**

Profile of Data Exchange Point (Producing Tool)

Profile of Data Exchange Point (Consuming Tool)

**Create Agreed Profile of Data Exchange Point**

<span id="page-95-1"></span>Agreed Profile of Data Exchange Point

**Figure 8.3: Creation of an agreed Profile of Data Exchange Point**

The result of the analysis and negotiation of Profile of Data Exchange Points can be documented as an Agreed Profile of Data Exchange Point (see figure [8.3\)](#page-95-1). Usage scenarios for the Agreed Profile for Data Exchange include:

• Validation of the AUTOSAR models that are created by the producing tool with respect to compliance with the agreed contract. This validation can, for instance, be used as a quality gate before the actual AUTOSAR model is passed to the

• A Profile of Data Exchange Point can be used as a specification for intended future functionality. Tool vendors can analyze the Agreed Profile for

Data Exchange in order to identify features that are not yet implemented.

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-95-0"></span>**[TPS\_STDT\_00117] Agreed Profile of Data Exchange Point** d

consuming tool.

c*[\(RS\\_STDT\\_00121\)](#page-18-1)*

96 of 250

Profile of Data Exchange Point (Producing Tool)

Validate Compliance of AUTOSAR Model against Profile for Data Exchange Point

Producing Tool Consuming Tool

.ARXML

Agreed Profile of Data Exchange Point

<span id="page-96-3"></span>**[TPS\_STDT\_00118] Compliance with Profile of Data Exchange Point** d

**Point**

figure [8.4\)](#page-96-4) c*[\(RS\\_STDT\\_00121\)](#page-18-1)*

<span id="page-96-0"></span>**8.2 General Patterns**

97 of 250

<span id="page-96-1"></span>**8.2.1 Top Level Data Structure**

<span id="page-96-4"></span>**Figure 8.4: Validation of Compliance of AUTOSAR Models with Profile of Data Exchange**

A Profile of Data Exchange Point can tailor the AUTOSAR Data Format for a specific Data Exchange Point. This tailoring of Data Format Elements (Meta-Classes, Attributes, Constraints, Sdg usage) specifies a subset of the meta model that is relevant for this specific Data Exchange Point and defines which AUTOSAR and custom validation rules have to be evaluated. An AUTOSAR Model complies with a Profile of Data Exchange Point if all validation rules evaluate to true. (see

Note: The following patterns, meta classes and attributes focus on the description of self-contained Profile of Data Exchange Points. Support for authoring of profiles such as the composition of a profile out of profile assets is not yet covered.

<span id="page-96-2"></span>**[TPS\_STDT\_00120] Purpose of [DataExchangePoint](#page-98-0)** d For a given Data Ex-

• The [Baseline](#page-99-0) of the AUTOSAR standard that is referenced by the profile

• Short description of the data exchange point using [longName](#page-226-1), [desc](#page-221-2) and [in-](#page-222-0)

• High-Level specification of the data exchange point by selection of the relevant

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

change Point the [DataExchangePoint](#page-98-0) specifies the following aspects:

parts of the AUTOSAR Specifications. See section [8.3.](#page-115-0)

[troduction](#page-222-0) (inherited from [Identifiable](#page-221-0)).

> ARElement Documentation

> > ARElement SdgDef

«enumeration» DataExchangePointKind

«primitive» StandardRevisionLabelString

 producer consumer agreed

+customSdgDef 0..\*

0..\*

+customSpecification

• Detailed tailoring of the AUTOSAR Data Format (Meta-Classes, Attributes,

The aspects that are described by the [DataExchangePoint](#page-98-0) are located on the Meta Level (M2 as described in [\[7\]](#page-8-6) and [\[17\]](#page-8-16)). On this level we can find the AUTOSAR Meta Model and the AUTOSAR XML Schema. Although a Profile of Data Exchange Point specifies information on M2 level we reuse the approach for the specification of the Profile of Data Exchange Point language that is already used by the AUTOSAR Template specifications. Using this approach, we can store a Profile of Data Exchange Point in a .arxml file and we can reuse existing meta classes such

SpecificationScope

Baseline + standardRevision :StandardRevisionLabelString [0..\*]

DataFormatTailoring

**Figure 8.5: Overview of Data Exchange Point**

<span id="page-97-0"></span>**[TPS\_STDT\_00121] High-level Overview Description of [DataExchangePoint](#page-98-0)** d The high-level overview description is provided by means of its attributes [longName](#page-226-1),

<span id="page-97-1"></span>**[TPS\_STDT\_00122] Purpose of [Baseline](#page-99-0)** d [Baseline](#page-99-0) specifies a baseline of the AUTOSAR standard that is used as a reference for all references to AUTOSAR Specification Elements in this [DataExchangePoint](#page-98-0). The baseline is specified by listing the AUTOSAR standards and their revisions. Custom defined functionality and deviations are described using the [Documentation](#page-210-1) M1 Documentation capabilities. c

The [standardRevision](#page-99-1) may only contain a single revision per AUTOSAR standard. E.g. it is allowed to combine the AUTOSAR standards "Foundation" in revision 1.0.0 with the "Classic Platform" in revision 4.3.0. However, it is not allowed to reference the

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

revisions 4.2.2 and 4.3.0 of the "Classic Platform" in the same [Baseline](#page-99-0). c*()*

Constraints, Special Data Group Definitions). See section [8.4.](#page-118-0)

as [ARPackage](#page-186-1), [Documentation](#page-210-1), [Identifiable](#page-221-0), etc.

+referencedBaseline

1

+specificationScope

+dataFormatTailoring

0..1

0..1

[desc](#page-221-2) and [introduction](#page-222-0). c*[\(RS\\_STDT\\_00101,](#page-15-13) [RS\\_STDT\\_00104\)](#page-16-2)*

**[constr\_2609] Single revision per AUTOSAR standard** d

ARElement

DataExchangePoint + kind :DataExchangePointKind

c*[\(RS\\_STDT\\_00101\)](#page-15-13)*

<span id="page-97-2"></span>*[\(RS\\_STDT\\_00105\)](#page-16-3)*

98 of 250

*Class* **DataExchangePoint**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint

**Tags:** atp.recommendedPackage=DataExchangePoints

described by this data exchange point. E.g. • producible data of tool A, version x • consumable data of tool B, version y

[PackageableElement,](#page-229-1) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

[DataFormatTail](#page-209-2)

[SpecificationSc](#page-116-1)

[ope](#page-116-1)

[oring](#page-209-2)

kind [DataExchangeP](#page-99-2) [ointKind](#page-99-2)

dataForma tTailoring

referenced Baseline

specificatio nScope

99 of 250

*Note* The Data Exchange Point describes the relationship between a work product and its intended use in the methodology with a tailoring of the AUTOSAR templates.

• agreed profile between partner A and partner B in project xyz

*Base* [ARElement,](#page-186-2) ARObject, CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

<span id="page-98-0"></span>An informal description is provided by the 'desc' and 'introduction' attributes of the DataExchangePoint. The informal description SHOULD include the subject that is

0..1 aggr tailoring to the Autosar Exchange Data Format

**Tags:** xml.sequenceOffset=40

• an agreed profile

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=30

0..1 aggr The speficication of the relevant subset of Autosar standardized and custom specifications.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

1 attr Specifies the kind of this DataExchangePoint. It

Constraints, SpecItems)

represents

[Baseline](#page-99-0) 1 aggr The baseline of the AUTOSAR standard that is

Point.

**Table 8.1: DataExchangePoint**

— AUTOSAR CONFIDENTIAL —

The subset and tailoring of the templates specifications (Meta-Classes, Attributes, Sdgs,

provides information if this DataExchangePoint

• the output of a tool that produce data, • the input of a tool that consumes data or

used as a reference within this Data Exchange

*Class* **Baseline**

*Base* ARObject

<span id="page-99-5"></span>customSdg

<span id="page-99-4"></span>customSpe cification

<span id="page-99-1"></span>standardR evision

Def

*Attribute Type Mul. Kind Note*

[StandardRevisi](#page-99-3) [onLabelString](#page-99-3)

*Primitive* **StandardRevisionLabelString**

*Enumeration* **DataExchangePointKind**

100 of 250

<standard\_abbr> is one of: • FO - Foundation

> • CP - Classic Platform • AP - Adaptive Platform

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint

*Note* Specification of the baseline of the AUTOSAR standard this Data Exchange Point

<span id="page-99-0"></span>relates to. The baseline is specified by listing the AUTOSAR products and their revisions. Custom defined functionality and deviations to the standard can be

refer to specification elements that are part of this specification baseline.

<span id="page-99-3"></span>**Table 8.2: Baseline**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint

"<standard\_abbr> R<major>.<minor>.<revision>"

• TC - Acceptance Tests for Classic Platform

**Tags:** xml.xsd.customType=STANDARD-REVISION-LABEL-STRING;

**Table 8.3: StandardRevisionLabelString**

— AUTOSAR CONFIDENTIAL —

xml.xsd.pattern=(FO|CP|TC|AP) R[0-9]+\.[0-9]+\.[0-9]+([\.\_;].\*)?; xml.xsd.type=string

<span id="page-99-2"></span>Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

*Note* Specifies a revision of an AUTOSAR standard. The label is composed out of an abbreviation of the standard and an identification of the revision:

provided as well. All references to specification elements in this Data Exchange Point

[SdgDef](#page-238-1) \* ref Reference to custom SdgDefs that extend the

[Documentation](#page-210-1) \* ref Reference tof custom specifications that extend this baseline,

data format of this baseline,

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

AUTOSAR standards.

\* attr Specifies a combination of revisions of AUTOSAR

standards that are used as the specification baseline of this Data Exchange Point. All standard specification elements that are referenced by this Profile of Data Exchange Point have to be part of

specifications that belong to the defined

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint

that should be used during data exchange

agreed the data exchange point description represents the agreed data exchange point

consumer the data exchange point description represents the input of a consuming tool.

producer the data exchange point description represents the output of a producing tool.

**Table 8.4: DataExchangePointKind**

**Listing 8.1: Example of Top Level Structure**

**FancyCanStackConfigurator version** 1.2.2**</L-2>**

1.2.2, **invoked using** "fancy -buildCar"**</L-1>**

**<STANDARD-REVISION>CP R4**.3.0**</STANDARD-REVISION> <STANDARD-REVISION>FO R1**.0.0**</STANDARD-REVISION>**

— AUTOSAR CONFIDENTIAL —

**<L-4 L=**"EN"**>ECU System Description for Configuration of ComStack for Unsegmented Unmultiplexed Signal**-**Based Communication on**

**<L-2 L=**"EN"**>This profile describes the data that is exchanged in the deliverable** "ECU System Description" **and focuses on data that is required for configuring the behavior of the ECU on the CAN network with respect to unsegmented signal**-**based communication**. **The profile shows the supported input of**

**<L-1 L=**"EN"**>Consumer**, **Tool: FancyCanStackConfigurator version**

**<CUSTOM-SPECIFICATION-REF DEST=**"DOCUMENTATION"**>**/**VendorName**/

**DataExchangePoints**/**CustomExtensions</CUSTOM-SPECIFICATION-**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

*Note* Specifies the kind of a DataExchangePoint.

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

**<SHORT-NAME>DataExchangePoints</SHORT-NAME>**

**<SHORT-NAME>ECU\_System\_Description</SHORT-NAME>**

*Literal Description*

**<AR-PACKAGE>**

**<ELEMENTS>**

**<DATA-EXCHANGE-POINT>**

**CAN</L-4>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

**<P>**

**</P>**

101 of 250

**<INTRODUCTION>**

**</INTRODUCTION>**

**<KIND>CONSUMER</KIND> <REFERENCED-BASELINE> <STANDARD-REVISIONS>**

**REF>**

**</REFERENCED-BASELINE>**

**</STANDARD-REVISIONS>**

**<CUSTOM-SPECIFICATION-REFS>**

**</CUSTOM-SPECIFICATION-REFS>**

**<SPECIFICATION-SCOPE>**

**</SPECIFICATION-SCOPE> <DATA-FORMAT-TAILORING>**

**</DATA-FORMAT-TAILORING>**

**<DOCUMENTATION-CONTENT>**

**<STRUCTURED-REQ>**

**<DESCRIPTION>**

**</DESCRIPTION> </STRUCTURED-REQ>**

**</DOCUMENTATION-CONTENT>**

**<P>**

**</P>**

**</CHAPTER>**

**</DOCUMENTATION>**

**</ELEMENTS> </AR-PACKAGE>**

102 of 250

**<SHORT-NAME>CustomExtensions</SHORT-NAME>**

**<SHORT-NAME>Example\_RFC12345</SHORT-NAME>**

**<L-1 L=**"EN"**>Description of the change request</L-1>**

shortName shall match the id or name of a specification element if that id or name is valid with respect to the shortName

alternativeName shall match the id or name of the referenced specification if the id or name is not valid with respect to the shortName rules (e.g. contains spaces, invalid characters, name too long),

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

rules.

**Figure 8.6: Referencing Specification Elements**

<span id="page-101-1"></span>**[TPS\_STDT\_00102] Referencing AUTOSAR Specification Elements via short-Name** d If the name of the AUTOSAR Specification Element follows the [r](#page-232-0)ules of [shortName](#page-232-0)s (see [Identifier](#page-55-2)), then [SpecElementReference](#page-102-1).[short-](#page-232-0)

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>RFCs</SHORT-NAME>**

<span id="page-101-0"></span>**8.2.2 Referencing Standardized Specification Elements**

Referrable + shortName :Identifier

SpecElementReference + alternativeName :String [0..1]

Identifiable + category :CategoryString [0..1] + uuid :String [0..1]

MultilanguageReferrable

**</DATA-EXCHANGE-POINT>**

**<!-- -->**

**<!-- -->**

**<DOCUMENTATION>**

**<CHAPTER>**

[Name](#page-232-0) shall describe the name of the referenced AUTOSAR Specification Element. c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103,](#page-16-1) [RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00108,](#page-17-1)*

**[TPS\_STDT\_00103] Referencing AUTOSAR Specification Elements via alternativeName** d If the name of the AUTOSAR Specification Element does not follow the rules of [shortName](#page-232-0)s (see [Identifier](#page-55-2)), then [alternativeName](#page-102-2) shall describe the name of the referenced AUTOSAR Specification Element. The [shortName](#page-232-0)

• replace all characters, that are not allowed by the shortName rules (see [Iden-](#page-55-2)

• If the shortName is longer than 128 characters, then the following algorithm ap-

1. get the first 121 characters. This leaves room for a separator and a CRC

3. append a CRC16 checksum in hex format (uppercase) of the original name.

For more information about the CRC16 algorithm see [\[18\]](#page-9-0).

c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103,](#page-16-1) [RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00108,](#page-17-1)*

**[constr\_2610] No alternativeName if matching via shortName** d The [alterna](#page-102-2)[tiveName](#page-102-2) shall not be set if the referenced AUTOSAR Specification Element matches

<span id="page-102-4"></span>**[constr\_2611] Referenced AUTOSAR Specification Elements shall be part of the AUTOSAR Specification Baseline** d If the [SpecElementReference](#page-102-1) references an AUTOSAR specification element then the [shortName](#page-232-0) or [alternativeName](#page-102-2) shall match the name of the AUTOSAR specification element in a specification that is part

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Common

**Table 8.5: SpecElementReference**

— AUTOSAR CONFIDENTIAL —

String 0..1 attr Alternative name of a specification element if its

the name contains spaces.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-102-1"></span>name doesn't fit into the shortName. E.g. because

*Note* This is a reference to a specification element in the Autosar standard.

of the revision of the standard that is specified in [Baseline](#page-99-0). c*()*

*Base* ARObject, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Class* **SpecElementReference (abstract)**

*Attribute Type Mul. Kind Note*

Patterns

shall contain a simplified name that is created using the following rules:

<span id="page-102-0"></span>*[RS\\_STDT\\_00109\)](#page-17-2)*

plies:

<span id="page-102-3"></span>*[RS\\_STDT\\_00109\)](#page-17-2)*

[tifier](#page-55-2)) by '\_' (underline)

number.

2. append "\_0x"

the rules of [Identifier](#page-55-2). c*()*

See also example [A.1.](#page-155-2)

<span id="page-102-2"></span>alternative Name

103 of 250

> Identifiable SdgElementWithGid

> > Identifiable Paginateable Traceable

> > > Identifiable Paginateable

StructuredReq + appliesTo :standardNameEnum [0..\*]

+ date :DateTime + importance :String + issuedBy :String + type :String

Identifiable Paginateable TraceableText

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

SdgClass

+ extendsMetaClass :MetaClassName [0..1]

TraceableText

SpecElementScope DocumentElementScope

MultilanguageReferrable Traceable

0..1

+sdgConstraint 0..\*

+ caption :Boolean [0..1]

<span id="page-103-0"></span>**8.2.3 Referencing Custom Specification Elements**

<span id="page-103-2"></span>*[RS\\_STDT\\_00109\)](#page-17-2)*

104 of 250

<span id="page-103-1"></span>**[TPS\_STDT\_00104] Referencing Custom Specification Elements** d If it is required to define custom specification elements that go beyond the AUTOSAR standardized specification elements, then the Description of Data Exchange Points allows the referencing of those descriptions via AUTOSAR [shortName](#page-232-0) path based references. If a reference to a custom Specification Element is defined, then this reference is used for identification of the Specification element. No matching of AUTOSAR defined Specification Elements via [alternativeName](#page-102-2) or [shortName](#page-232-0) applies. c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103,](#page-16-1) [RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00108,](#page-17-1)*

**[constr\_2608] Custom extensions shall be part of the [Documentation](#page-210-1) that is referenced by the [Baseline](#page-99-0)** d If a [SpecElementReference](#page-102-1) references a custom defined specification element, then this specification element shall be part of a [Docu-](#page-210-1)

> +sdgClass 0..1

+constraint 0..1

**Figure 8.7: Referencing Custom Defined Constraints and Special Data Groups**

+documentElementScope

0..\*

+customDocumentElement

SpecificationDocumentScope

ARElement Documentation

**Figure 8.8: Referencing elements in custom specifications**

— AUTOSAR CONFIDENTIAL —

[mentation](#page-210-1) that is referenced by the [Baseline](#page-99-0) of this Profile. c*()*

DataFormatElementScope RestrictionWithSeverity

DataFormatElementScope RestrictionWithSeverity

SdgTailoring

ConstraintTailoring

SpecificationScope SpecElementScope

0..\*

+customDocumentation 0..1

+specificationDocumentScope

MultiLanguageOverviewParagraph

«atpMixed» DocumentationBlock

See also example [A.1.](#page-155-2)

<span id="page-104-0"></span>**8.2.4 Scoping of Specification Elements**

SpecElementScope

SpecElementReference + alternativeName :String [0..1]

MultilanguageReferrable Identifiable + category :CategoryString [0..1] + uuid :String [0..1]

> +introduction 0..1

**Figure 8.9: Scoping of Specification Elements**

<span id="page-104-1"></span>**[TPS\_STDT\_00124] Purpose of [SpecElementScope](#page-104-2)** d For all AUTOSAR specification elements and custom functionality a Data Exchange Point describes if a referenced specification element is relevant for the Data Exchange Point. If [inScope](#page-104-3)==true, then the specification element is relevant. (e.g. a requirement needs to be fullfilled, a constraint is enabled, an attribute shall exist, ...). If [inScope](#page-104-3)==false, then the specification element is not relevant. (e.g. a requirement does not apply, a constraint is disabled, it is not relevant if an attribute exists, ...) c*[\(RS\\_STDT\\_00103,](#page-16-1) [RS\\_STDT\\_00106,](#page-16-4)*

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Common

*Note* This class defines if a specification element is relevant within the context of this data

*Base* ARObject, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) [SpecElementReference](#page-102-1)

<span id="page-104-3"></span>inScope Boolean 0..1 attr indicates, if a specification element is relevant for

**Table 8.6: SpecElementScope**

— AUTOSAR CONFIDENTIAL —

inScope=false.

this data exchange point. It is relevant if inScope==true. It is not relevant or don't care if

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

+desc 0..1

+ inScope :Boolean [0..1]

*[RS\\_STDT\\_00108,](#page-17-1) [RS\\_STDT\\_00109\)](#page-17-2)*

<span id="page-104-2"></span>Patterns

105 of 250

*Class* **SpecElementScope (abstract)**

exchange point.

*Attribute Type Mul. Kind Note*

«enumeration» SeverityEnum

RestrictionWithSeverity + severity :SeverityEnum

> «enumeration» FullBindingTimeEnum blueprintDerivationTime systemDesignTime codeGenerationTime preCompileTime linkTime postBuild

«primitive» Limit + intervalType :IntervalTypeEnum [0..1]

«enumeratio... IntervalTypeEnum Attributes + closed + open

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

 info warning error

0..\*

**Figure 8.10: Tailoring of Data Format Elements**

VariationRestrictionWithSeverity

AbstractVariationRestriction + validBindingTime :FullBindingTimeEnum [0..\*]

AbstractMultiplicityRestriction + lowerMultiplicity :PositiveInteger [0..1] + upperMultiplicity :PositiveInteger [0..1] + upperMultiplicityInfinite :Boolean [0..1]

MultiplicityRestrictionWithSeverity

AbstractValueRestriction

+ maxLength :PositiveInteger [0..1]

+ minLength :PositiveInteger [0..1] + pattern :RegularExpression [0..1]

+ max :Limit [0..1]

+ min :Limit [0..1]

ValueRestrictionWithSeverity

UnresolvedReferenceRestrictionWithSeverity

DataFormatElementScope SdgTailoring

DataFormatElementScope ConstraintTailoring

**Figure 8.11: Restrictions with Severity**

<span id="page-105-1"></span>**[TPS\_STDT\_00126] Definition: Data Format Elements** d Data Format Elements are Meta-Classes, Meta-Attributes, Constraints and Special Data

— AUTOSAR CONFIDENTIAL —

<span id="page-105-0"></span>**8.2.5 Tailoring of Data Format Elements**

SpecElementScope

DataFormatElementReference

SpecElementReference + alternativeName :String [0..1]

Identifiable

DataFormatElementScope +restriction

+ variation :Boolean [0..1]

+ inScope :Boolean [0..1]

RestrictionWithSeverity + severity :SeverityEnum

> «enumeratio... SeverityEnum info warning error

106 of 250

Group Definitions that have direct impact on the AUTOSAR data exchange for-

<span id="page-106-1"></span>**[TPS\_STDT\_00186] Scope and Restrictions of Data Format Elements** d A [DataFormatElementScope](#page-112-3) defines if a Data Format Element is relevant for the Data Exchange Point. If [inScope](#page-104-3) == true then restrictions with severity specify

<span id="page-106-3"></span>**[TPS\_STDT\_00172] Purpose of [RestrictionWithSeverity](#page-106-6)** d A [Restriction-](#page-106-6)[WithSeverity](#page-106-6) defines constraints on the model. The severity describes the severity

<span id="page-106-2"></span>**[TPS\_STDT\_00173] Purpose of [ValueRestrictionWithSeverity](#page-107-0)** d A [ValueR](#page-107-0)[estrictionWithSeverity](#page-107-0) defines constraints on the value of a simple attribute

<span id="page-106-0"></span>**[TPS\_STDT\_00174] Purpose of [MultiplicityRestrictionWithSeverity](#page-108-0)** d A [MultiplicityRestrictionWithSeverity](#page-108-0) specifies the valid number of occurrences of an element in the current context. c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00110\)](#page-17-5)*

<span id="page-106-4"></span>**[TPS\_STDT\_00175] Purpose of [VariationRestrictionWithSeverity](#page-108-1)** d A [VariationRestrictionWithSeverity](#page-108-1) specifies constraints on the usage of vari-

<span id="page-106-5"></span>**[TPS\_STDT\_00176] Context specific Tailoring** d The tailoring of a Meta Class can

• conditions that depend for instance on attribute values (e.g. the value of

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Common

<span id="page-106-7"></span>**Table 8.7: RestrictionWithSeverity**

— AUTOSAR CONFIDENTIAL —

restriction is violated.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

*Note* A restriction that has a severity. The severity describes the severity level that is

<span id="page-106-8"></span>severity [SeverityEnum](#page-106-7) 1 attr Severity level that is reported in case the

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint

additional constraints and their severity. c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00114\)](#page-17-3)*

level that is reported in case the restriction is violated. c*[\(RS\\_STDT\\_00114\)](#page-17-3)*

mat. c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00114\)](#page-17-3)*

(string, integer, float). c*[\(RS\\_STDT\\_00113\)](#page-17-4)*

*Class* **RestrictionWithSeverity (abstract)**

*Attribute Type Mul. Kind Note*

<span id="page-106-6"></span>Patterns

optionally depend on

"category")

*Base* ARObject

*Enumeration* **SeverityEnum**

*Literal Description*

107 of 250

*Note* Definition of severity levels.

c*[\(RS\\_STDT\\_00125\)](#page-18-2)*

ation and on the valid binding times. c*[\(RS\\_STDT\\_00125\)](#page-18-2)*

reported in case the restriction is violated.

• the role by which an object is aggregated or referenced and

error Something is not right. High risk of interoperability issues.

info Something was found that is worth mentioning. Low risk of interoperability issues.

<span id="page-107-0"></span>**Table 8.8: SeverityEnum**

*Note* Specifies valid values of primitive data types. A value is valid if all rules defined by this

<span id="page-107-1"></span>**Table 8.9: ValueRestrictionWithSeverity**

*Note* Restricts primitive values. A value is valid if all rules that are defined by this restriction

<span id="page-107-5"></span><span id="page-107-3"></span>max [Limit](#page-225-2) 0..1 attr Specifies the upper bounds for numeric values. maxLength PositiveInteger 0..1 attr Specifies the maximum number of characters of

<span id="page-107-6"></span><span id="page-107-4"></span>min [Limit](#page-225-2) 0..1 attr Specifies the lower bounds for numeric values. minLength PositiveInteger 0..1 attr Specifies the minimal number of characters of

**Table 8.10: AbstractValueRestriction**

— AUTOSAR CONFIDENTIAL —

textual values.

textual values.

acceptable.

0..1 attr Defines the exact sequence of characters that are

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Model

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

warning Something might be wrong depending on the context. Medium risk of

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

ValueRestriction evaluate to true.

*Attribute Type Mul. Kind Note* – – – – –

*Class* **AbstractValueRestriction (abstract)**

*Attribute Type Mul. Kind Note*

RestrictionTypes

evaluate to true.

*Base* ARObject

<span id="page-107-2"></span>pattern RegularExpress ion

108 of 250

*Base* ARObject, [AbstractValueRestriction,](#page-107-1) [RestrictionWithSeverity](#page-106-6)

interoperability issues.

*Class* **ValueRestrictionWithSeverity**

FormatTailoring

*Class* **MultiplicityRestrictionWithSeverity**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **AbstractMultiplicityRestriction (abstract)**

*Attribute Type Mul. Kind Note*

*Class* **VariationRestrictionWithSeverity**

*Attribute Type Mul. Kind Note* – – – – –

FormatTailoring

<span id="page-108-0"></span>FormatTailoring

RestrictionTypes

context.

*Base* ARObject

<span id="page-108-4"></span>lowerMulti plicity

<span id="page-108-3"></span>upperMulti plicity

<span id="page-108-5"></span>upperMulti plicityInfinit

109 of 250

e

context.

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Base* ARObject, [AbstractMultiplicityRestriction,](#page-108-2) [RestrictionWithSeverity](#page-106-6)

*Note* Restriction that specifies the valid number of occurrences of an element in the current

<span id="page-108-2"></span>**Table 8.11: MultiplicityRestrictionWithSeverity**

*Note* Restriction that specifies the valid number of occurrences of an element in the current

PositiveInteger 0..1 attr Specifies the minimal number of times an object

PositiveInteger 0..1 attr Specifies the maximum number of times an object

occurrence.

**Table 8.12: AbstractMultiplicityRestriction**

**Table 8.13: VariationRestrictionWithSeverity**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Note* Defines constraints on the usage of variation and on the valid binding times.

*Base* ARObject, [AbstractVariationRestriction,](#page-109-0) [RestrictionWithSeverity](#page-106-6)

Boolean 0..1 attr This explicitly specifies, that the upper multiplicity

<span id="page-108-1"></span>mutual exclusive.

the object is optional.

shall occur. If this primitive attribute is not set, then

may occur. If this primitive attribute is not set, then there is no limit with respect to the maximum

'upperMultiplicityInfinite' and 'upperMultiplicity' is

is NOT restricted. Note: The use of

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Model

*Class* **AbstractVariationRestriction (abstract)**

*Attribute Type Mul. Kind Note*

RestrictionTypes

[FullBindingTime](#page-109-1)

*Enumeration* **FullBindingTimeEnum**

models.

*Literal Description*

blueprint Derivation Time

110 of 250

codeGenerationTime

RestrictionTypes

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=4

**Tags:** atp.EnumerationValue=5

the ECU.

[Enum](#page-109-1)

*Base* ARObject

<span id="page-109-3"></span>validBindin gTime

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Model

*Note* Defines constraints on the usage of variation and on the valid binding times.

<span id="page-109-2"></span>variation Boolean 0..1 attr Defines if the AUTOSAR model may define a

**Table 8.14: AbstractVariationRestriction**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Model

*Note* This enumeration specifies the BindingTimes that can be used in AUTOSAR

The point in time when an object is created from a blueprint.

• Coding by hand, based on requirements document.

linkTime Configure what is included in object code, and what is omitted Based on which

postBuild PostBuild is the binding time which is bound latest at startup of the ECU. In other

— AUTOSAR CONFIDENTIAL —

opposed to those that are delivered as source code)

• Only code for the selected variant(s) is actually generated.

variant(s) are selected E.g. for modules that are delivered as object code (as

words this is everything between creation of the executable program and startup of

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

• Tool based code generation, e.g. from a model.

• The model may contain variants.

<span id="page-109-0"></span>\* attr List of valid binding times.

**Tags:** xml.sequenceOffset=20

VariationPoint at this location.

<span id="page-109-1"></span>**Tags:** xml.sequenceOffset=10

This is typically the C-Preprocessor. Exclude parts of the code from the

will not be available at later stages.

**Tags:** atp.EnumerationValue=3

• Designing the VFB.

• Designing the Topology

**Tags:** atp.EnumerationValue=1

<span id="page-110-0"></span>**8.2.6 Effective vs. Serialized Profile**

<span id="page-110-1"></span>**[TPS\_STDT\_00105] Serialized Profile** d

default values. c*[\(RS\\_STDT\\_00120\)](#page-18-3)*

of a Profile that provides

Constraint, etc.

value. c*[\(RS\\_STDT\\_00120\)](#page-18-3)*

111 of 250

<span id="page-110-2"></span>**[TPS\_STDT\_00106] Effective Profile** d

• Software Component types (PortInterfaces).

• ECUs and interconnecting Networks

compilation process, e.g., because they are not required for the selected variant, because they are incompatible with the selected variant, because they require resources that are not present in the selected variant. Object code is only

generated for the selected variant(s). The code that is excluded at this stage code

• SWC Prototypes and the Connections between SWCprototypes.

• Designing the Communication Matrix and Data Mapping

**Table 8.15: FullBindingTimeEnum**

The Serialized Profile of Data Exchange Point is the ARXML Description of a Profile of Data Exchange Points. This ARXML representation shall explicitly specify the parts of a Profile that deviate from the default values as described in section [8.5.](#page-141-0) It may explicitly specify values that do not deviate from the

The Effective Profile of Data Exchange Point is a logical representation

• a tailoring and restrictions for each Meta Class and Attribute,

of a dedicated AUTOSAR revision. It is calculated by applying the default values that are described in section [8.5](#page-141-0) whenever the given profile does not explicitly specify a

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

• a scope for all AUTOSAR Specifications and their elements and

preCompile Time

systemDesignTime

> RestrictionWithSeverity ConstraintTailoring

<span id="page-111-0"></span>**8.2.7 Documentation of Rationales**

*[\(RS\\_STDT\\_00115\)](#page-17-6)*

<span id="page-111-2"></span>**[TPS\_STDT\_00170] Local documentation of Rationale** d

<span id="page-111-1"></span>**[TPS\_STDT\_00168] Share documentation of Rationale** d

[desc](#page-221-2) and [introduction](#page-222-0) of the [SpecElementScope](#page-104-2) objects can be used to document why something is in scope or tailored in a specific way. c*[\(RS\\_STDT\\_00115\)](#page-17-6)*

A [DocumentElementScope](#page-117-1) can reference multiple [DataFormatElementRefer](#page-111-3)[ence](#page-111-3)s in order to document that it is the rationale for the referenced tailorings. c

> SpecElementScope DocumentElementScope

> > SpecElementScope

AttributeTailoring RestrictionWithSeverity

SdgTailoring

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

DataFormatElementScope

<span id="page-111-3"></span>**Figure 8.12: Shared Rationale**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Common

*Note* Superclass of all references to specification elements that have direct impact on the data exchange format (Meta-Classes, Meta-Attributes, constraints, SdgDefs) *Base* ARObject, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) [SpecElementReference](#page-102-1)

**Table 8.16: DataFormatElementReference**

— AUTOSAR CONFIDENTIAL —

SpecElementReference DataFormatElementReference

+tailoring 0..\*

ClassTailoring

ConcreteClassTailoring + validationRoot :Boolean [0..1]

ClassTailoring AbstractClassTailoring

Patterns

112 of 250

*Class* **DataFormatElementReference (abstract)**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **DataFormatElementScope (abstract)**

for the Data Exchange Point.

*Attribute Type Mul. Kind Note* – – – – –

an AUTOSAR Model with a profile assumes that:

• Variation is bound (temporarily).

<span id="page-112-3"></span>FormatTailoring

<span id="page-112-0"></span>**8.2.8 Validation Semantics**

in [\[7\]](#page-8-6).

[Handling](#page-131-1).

c*[\(RS\\_STDT\\_00111\)](#page-17-7)*

113 of 250

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Note* This class specifies if a Meta Class, Meta Attribute, Constraint or SdgDef is relevant

**Table 8.17: DataFormatElementScope**

<span id="page-112-2"></span>**[TPS\_STDT\_00127] Validation Environment** d The evaluation of the compliance of

• The model is loaded and merged according to the splitable rules as defined

• Default values that are standardized by AUTOSAR are applied according to the strategy defined in [PrimitiveAttributeTailoring](#page-131-0).[defaultValue-](#page-131-1)

<span id="page-112-1"></span>**[TPS\_STDT\_00129] Semantics of [DataFormatElementScope](#page-112-3) with [in-](#page-104-3)[Scope](#page-104-3)==true** d If [inScope](#page-104-3) of [DataFormatElementScope](#page-112-3) is true then all attached restrictions are enabled otherwise they are disabled. E.g. If a meta class is out of scope, then the AUTOSAR model may contain an instance of that meta class. However

this instance is not subject of validation. c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00121\)](#page-18-1)*

Figure [8.13](#page-113-1) visualizes the semantics of the scope of [DataFormatElementScope](#page-112-3).

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

*Base* ARObject, [DataFormatElementReference,](#page-111-3) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

[Referrable,](#page-232-1) [SpecElementReference,](#page-102-1) [SpecElementScope](#page-104-2)

AUTOSAR Model

x

in Scope

x

in Scope out of Scope

<span id="page-113-1"></span>**Figure 8.13: Example of AUTOSAR Model with Scoping.**

<span id="page-113-0"></span>**[TPS\_STDT\_00130] Navigation strategy for validation** d The evaluation of the restrictions that are enabled or implied by the profile focuses on the subset of the AUTOSAR Model that is reachable from one or more validationRoot objects using the following navigation strategy. In contrast to the scoping based on meta classes and attributes as described in [\[TPS\\_STDT\\_00129\]](#page-112-1) this navigation strategy allows to collect all objects in the current model that are actually used directly or indirectly by the instances of [ConcreteClassTailoring](#page-123-0)s with [inScope](#page-104-3)==true. E.g. It can be used to differentiate interfaces that are used from interfaces that are not used. Interfaces that

are not used may contain errors while interfaces that are used should be valid.

the selection of one or more elements that are subject of validation.

• Start with an instance of a Meta-Class that is specified as a root element for the validation ([ConcreteClassTailoring](#page-123-0).[validationRoot](#page-124-0)==true). If there are more than one validationRoot elements, then the validating tool should support

— AUTOSAR CONFIDENTIAL —

x

x

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

x

instance of Class

reference

114 of 250

aggregation or attribute

• Follow the aggregations if the following preconditions evaluate to true:

1. The aggregation is in scope and the aggregation is not explicitly excluded ([AggregationTailoring](#page-133-1).[inScope](#page-104-3)==true AND [AggregationTailor-](#page-133-1)

[ing](#page-133-1).[multiplicityRestriction](#page-129-1).[upperMultiplicity](#page-108-3)!=0) AND

([ConcreteClassTailoring](#page-123-0).[inScope](#page-104-3)==true AND [Concrete-](#page-123-0)[ClassTailoring](#page-123-0).[multiplicityRestriction](#page-129-1).[upperMultiplic-](#page-108-3)

([ReferenceTailoring](#page-135-1).[inScope](#page-104-3)==true AND [ReferenceTailor-](#page-135-1)

([ConcreteClassTailoring](#page-123-0).[inScope](#page-104-3)==true AND [Concrete-](#page-123-0)[ClassTailoring](#page-123-0).[multiplicityRestriction](#page-129-1).[upperMultiplic-](#page-108-3)

[ing](#page-135-1).[multiplicityRestriction](#page-129-1).[upperMultiplicity](#page-108-3)!=0) AND

2. The referneced object is in scope and and not explicitly excluded

Figure [8.14](#page-115-4) shows an example of the application of the aforementioned navigation

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

2. The aggregated object is in scope and it is not explicitly excluded

• Follow the references if the following preconditions evaluate to true:

1. The reference is in scope and it is not explicitly excluded

[ity](#page-108-3)!=0)

[ity](#page-108-3)!=0)

c*[\(RS\\_STDT\\_00107\)](#page-17-8)*

strategy.

115 of 250

AUTOSAR Model

validationRoot

0..0 0..0

x

in scope but not reachable

0..0

0..0

**Figure 8.14: Example of AUTOSAR Model with Scoping (Elements that are reachable**

<span id="page-115-1"></span>**[TPS\_STDT\_00156] Purpose of [SpecificationScope](#page-116-1)** d The [Specification-](#page-116-1)[Scope](#page-116-1) specifies the subset of AUTOSAR Specifications and AUTOSAR specification elements that is relevant for this [DataExchangePoint](#page-98-0). (See [8.15\)](#page-116-2) c

**[TPS\_STDT\_00188] Purpose of [SpecificationDocumentScope](#page-117-2)** d The [Speci](#page-117-2)[ficationDocumentScope](#page-117-2) if an AUTOSAR or custom specification is in scope of this [DataExchangePoint](#page-98-0). Autosar specifications are identified by their title. Custom specifications are referenced by [SpecificationDocumentScope](#page-117-2).[customDoc-](#page-117-3)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

in Scope

x

in scope and reachable

x

out of scope

x

x

instance of Class

<span id="page-115-4"></span>reference

**during validation are marked green)**

<span id="page-115-0"></span>**8.3 Scoping of Specifications**

<span id="page-115-3"></span>*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)*

116 of 250

<span id="page-115-2"></span>[umentation](#page-117-3). c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)*

aggregation or attribute

**[TPS\_STDT\_00187] Purpose of [DocumentElementScope](#page-117-1)** d The [DocumentEle](#page-117-1)[mentScope](#page-117-1) specifies if an element in an AUTOSAR or custom specification is relevant for this [DataExchangePoint](#page-98-0). Elements of Autosar Specifications are identified by their Id (e.g. TPS\_STDT\_00187) that is composed according to [\[TPS\\_STDT\\_00042\]](#page-25-0) or its name if the specification element is a SPEM Work Definition or SPEM Work Product in the Methodology specification [\[19\]](#page-9-1). Custom elements are referenced by [DocumentElementScope](#page-117-1).[customDocumentElement](#page-117-4). c

**[TPS\_STDT\_00123] Guidance on how to specify [SpecificationDocu](#page-117-2)[mentScope](#page-117-2) and [DocumentElementScope](#page-117-1)** d When specifying the [Specifi](#page-117-2)[cationDocumentScope](#page-117-2)s and [DocumentElementScope](#page-117-1)s of a Data Exchange Point then the author should focus on Autosar Specifcations and Specification Elements that describe the current status of the data and on the description of how the data will be used after data exchange. c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)*

For example, a Profile of Data Exchange Point should refer to the Autosar Specification "Methodology" [\[19\]](#page-9-1) and should refer to a deliverable. Additionally, it should describe which follow-up activities are intended to be performed based

However, the author does not need to describe how the deliverable was produced.

SpecificationDocumentScope

<span id="page-116-1"></span>**Figure 8.15: Overview SpecificationScope**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::

<span id="page-116-2"></span>0..\*

*Note* Specification of the relevant subset of Autosar specifications.

CommonPatterns::SpecElementScope

+documentElementScope

\* aggr The Autosar or custom specifications that contain

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

that are considered in this Data Exchange Point.

0..\*

CommonPatterns:: SpecElementReference + alternativeName :String [0..1]

Identifiable

+ inScope :Boolean [0..1]

DocumentElementScope +specificationDocumentScope

<span id="page-116-0"></span>*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)*

on that deliverable.

SpecificationScope

*Class* **SpecificationScope**

*Base* ARObject

specificatio nDocumen tScope

117 of 250

SpecificationScope

[SpecificationDo](#page-117-2) [cumentScope](#page-117-2)

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Class* **SpecificationDocumentScope**

SpecificationScope

[SpecElementScope](#page-104-2) *Attribute Type Mul. Kind Note*

> [DocumentElem](#page-117-1) [entScope](#page-117-1)

*Class* **DocumentElementScope**

SpecificationScope

[SpecElementScope](#page-104-2) *Attribute Type Mul. Kind Note*

[mentReference](#page-111-3)

<span id="page-117-3"></span>customDoc umentation

document ElementSc ope

<span id="page-117-4"></span>customDo cumentEle ment

None

118 of 250

tailoring [DataFormatEle](#page-111-3)

<span id="page-117-0"></span>**8.3.1 Addition Constraints**

<span id="page-117-2"></span>**Table 8.18: SpecificationScope**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::

Autosar specifications are referenced via their title.

*Note* Represents a standardized or custom specification document such as Software

*Base* ARObject, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) [SpecElementReference,](#page-102-1)

<span id="page-117-1"></span>**Table 8.19: SpecificationDocumentScope**

*Note* Specifies if a specification element such as a requirement, specification, deliverable, artifact, task definition or activity is in scope of this data exchange point. The

> DocumentElementScope may reference all specification elements that have a name or ID. The only exception are Meta Classes, Meta Attribute and constraints which are handled in the Data Format Tailoring section of the Profile of Data Exchange Point.

> Elements of Autosar specification documents are referenced via their ID (requirement,

\* ref Data Format Element that is implied by this

rationale for more tailorings.

element in the specification. Used to share one

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

specification items) or name (deliverable, artifact, task definition or activity) *Base* ARObject, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) [SpecElementReference,](#page-102-1)

> [Traceable](#page-30-0) 0..1 ref Reference to a custom defined specification element.

> > **Table 8.20: DocumentElementScope**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::

Component Template, Main Requirements, Specification of Communication, etc.

[Documentation](#page-210-1) 0..1 ref reference to a custom defined specification.

\* aggr An element with a name or ID that is specified in

the Spcification Document.

> DataFormatElementScope AttributeTailoring

+multiplicityRestriction

+constraintTailoring

0..\*

+variationRestriction

0..1

+attributeTailoring

+sdgTailoring 0..\*

+constraintTailoring

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

0..\*

0..1

DataFormatElementScope RestrictionWithSeverity SdgTailoring

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

0..\*

<span id="page-118-0"></span>**8.4 Tailoring of Data Format Elements**

Scope) of the data exchange point.

• Declaration of completeness

point. This includes:

*[RS\\_STDT\\_00116\)](#page-17-9)*

119 of 250

DataFormatTailoring

<span id="page-118-1"></span>**[TPS\_STDT\_00157] Purpose of [DataFormatTailoring](#page-209-2)** d The [DataFormatTai](#page-209-2)[loring](#page-209-2) tailors the AUTOSAR Data Exchange Format for a specific data exchange

• Identification if meta-classes, attributes, constraints, or SDGs are relevant (in-

• Restriction of multiplicities, attribute values and use of variation

• Declaration on how to handle AUTOSAR defined default values

• Definition of the start element and navigation strategy during validation

c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00107,](#page-17-8) [RS\\_STDT\\_00108,](#page-17-1) [RS\\_STDT\\_00109,](#page-17-2) [RS\\_STDT\\_00110,](#page-17-5) [RS\\_STDT\\_00111,](#page-17-7) [RS\\_STDT\\_00113,](#page-17-4) [RS\\_STDT\\_00114,](#page-17-3)*

> DataFormatElementScope ConcreteClassTailoring + validationRoot :Boolean [0..1]

**Figure 8.16: Overview of DataFormatTailoring**

— AUTOSAR CONFIDENTIAL —

+classContent 0..\*

0..1

0..1

+multiplicityRestriction

+variationRestriction

Identifiable ClassContentConditional

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

• Specification of severities in case a rule is violated

• Specification of the structure of Special Data Group

ClassTailoring

DataFormatElementReference AbstractClassTailoring

+classTailoring 0..\*

<span id="page-119-0"></span>**8.4.1 Tailoring of Classes**

<span id="page-119-3"></span>**[TPS\_STDT\_00145] Purpose of [ClassTailoring](#page-122-0)** d The [ClassTailoring](#page-122-0) tailors a Meta-Class with respect to the relevant attributes, applicable constraints, number of occurances, use of variation and the extensibility via Sdgs. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-119-2"></span>**[TPS\_STDT\_00109] AUTOSAR Standardized Concrete Meta-Classes** d AUTOSAR standardized concrete meta-classes are specified by concrete UML classes (abstract=false) that are not representing primitive types (no stereotype «primitive», «enumeration») in the AUTOSAR MetaModel [\[20\]](#page-9-2), sub-packages "M2::AUTOSAR DataFor-

The reference is established via the name of the UML classes. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

The reference is established via the name of the UML classes. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

all reachable instances of the class. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-119-5"></span>**[TPS\_STDT\_00177] Global [ClassTailoring](#page-122-0)** d [ClassTailoring](#page-122-0)s that are directly contained by [DataFormatTailoring](#page-209-2) are global [ClassTailoring](#page-122-0)s. If a global [ConcreteClassTailoring](#page-123-0) is [inScope](#page-104-3) then its tailorings and restrictions apply for

<span id="page-119-6"></span>**[TPS\_STDT\_00178] Role Specific [ClassTailoring](#page-122-0)** d [ClassTailoring](#page-122-0)s that are contained by [AggregationTailoring](#page-133-1).[typeTailoring](#page-133-2) or [ReferenceTailor](#page-135-1)[ing](#page-135-1).[typeTailoring](#page-135-2) are context specific [ClassTailoring](#page-122-0)s. Their tailorings and

• the object in the AUTOSAR model is aggregated or referenced by the specified

<span id="page-119-7"></span>**[TPS\_STDT\_00179] Conditional [ClassTailoring](#page-122-0)** d The content model of a metaclass is tailored via one or more [ClassContentConditional](#page-123-1)s. Multiple [Class-](#page-123-1)

<span id="page-119-8"></span>**[TPS\_STDT\_00180] Invariant Content Model** d If [condition](#page-123-2) does not exist, then the tailorings and restrictions defined by this [ClassContentConditional](#page-123-1) shall be

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[ContentConditional](#page-123-1)s may apply for a single object. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-119-9"></span>applied for all instances within the current context. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-119-4"></span>**[TPS\_STDT\_00146] AUTOSAR Standardized Abstract Meta-Classes** d AUTOSAR standardized abstract meta-classes are specified by abstract UML classes (abstract=true) that are not representing primitive types (no stereotype «primitive», «enumeration») in the AUTOSAR Meta Model [\[20\]](#page-9-2), sub-packages "M2::AUTOSAR DataFor-

<span id="page-119-1"></span>**8.4.1.1 Description**

mat" or "M2::MSR".

mat" or "M2::MSR".

restrictions are applicable if

role.

120 of 250

c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

• [inScope](#page-104-3) == true AND

See also examples [A.2,](#page-159-1) [A.3](#page-161-1) and [A.4.](#page-163-1)

> Identifiable SdgElementWithGid

> > Identifiable Paginateable Traceable RequirementsTracing:: TraceableText

+constraint 0..1

SpecialDataDef::SdgClass

+sdgClass 0..1

DataFormatElementScope AttributeTailoring

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

DataFormatElementScope RestrictionWithSeverity SdgTailoring

+ extendsMetaClass :MetaClassName [0..1]

+sdgConstraint 0..\*

+ caption :Boolean [0..1]

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**[TPS\_STDT\_00181] Conditional Content Model** d If [condition](#page-123-2) is defined, then the restrictions defined by this [ClassContentConditional](#page-123-1) shall apply if that condition

> Identifiable ClassContentConditional

> > +constraintTailoring

+attributeTailoring

0..1

0..1

+sdgTailoring 0..\*

0..\*

0..\*

+variationRestriction

+multiplicityRestriction

AbstractCondition

+condition 0..1

AttributeCondition TextualCondition

+ text :String

**Figure 8.17: Overview of ClassTailoring**

— AUTOSAR CONFIDENTIAL —

AbstractMultiplicityRestriction

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

evaluates to true. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

+variationRestriction

+multiplicityRestriction

0..1

0..1

+classContent 0..\*

See also example [A.5.](#page-165-1)

DataFormatElementReference AbstractClassTailoring

121 of 250

DataFormatElementScope ConcreteClassTailoring + validationRoot :Boolean [0..1]

ClassTailoring

> AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

ReferenceTailoring AggregationTailoring

+aggregation 1

ReferenceCondition AggregationCondition

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

DataFormatElementScope RestrictionWithSeverity SdgTailoring

+sdgTailoring 0..\*

+attributeTailoring

0..\*

0..\*

+constraintTailoring

DataFormatElementScope AttributeTailoring

PrimitiveAttributeTailoring + defaultValueHandling :DefaultValueApplicationStrategyEnum [0..1]

+subAttributeTailoring 0..\*

+variationRestriction

+multiplicityRestriction

0..1

+reference 1

0..1

PrimitiveAttributeCondition

**Figure 8.18: Overview of ClassContentConditional**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Base* ARObject, [ClassTailoring,](#page-122-0) [DataFormatElementReference,](#page-111-3) [Identifiable,](#page-221-0) [Multilanguage](#page-226-0)

**Table 8.21: AbstractClassTailoring**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

+attribute 1

<span id="page-121-0"></span>AbstractMultiplicityRestriction AttributeCondition

*Note* Tailoring of abststract classes in the AUTOSAR meta-model

[Referrable,](#page-226-0) [Referrable,](#page-232-1) [SpecElementReference](#page-102-1)

AbstractCondition

+condition 0..1

+condition 1

122 of 250

TextualCondition + text :String

*Class* **AbstractClassTailoring**

FormatTailoring

*Attribute Type Mul. Kind Note* – – – – –

InvertCondition AbstractValueRestriction

Identifiable

ClassContentConditional

*Class* **AbstractCondition (abstract)**

<span id="page-122-1"></span>FormatTailoring

*Class* **AggregationCondition**

FormatTailoring

[AggregationTail](#page-133-1)

*Class* **AttributeCondition (abstract)**

FormatTailoring

*Class* **ClassTailoring (abstract)**

*Base* ARObject

<span id="page-122-5"></span>classConte

123 of 250

nt

FormatTailoring

[ClassContentCo](#page-123-1)

[nditional](#page-123-1)

rules of this condition.

*Attribute Type Mul. Kind Note* – – – – –

applicable constraints and Sdgs.

*Attribute Type Mul. Kind Note*

[oring](#page-133-1)

*Attribute Type Mul. Kind Note* – – – – –

by all rules of this condition.

*Attribute Type Mul. Kind Note*

*Base* ARObject

<span id="page-122-4"></span>aggregatio

n

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

<span id="page-122-3"></span>**Table 8.22: AbstractCondition**

*Note* The AggregationCondition evaluates to true, if the referenced aggregation is accepted

<span id="page-122-2"></span>**Table 8.23: AggregationCondition**

1 ref The aggregation that has to be accepted by the restrictions of this AggregationCondition

\* aggr Specifies the accepted / not accepted content of

the ClassContentConditional

**Tags:** xml.sequenceOffset=30

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

the class. All rules apply that fullfill the condition of

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Base* ARObject, [AbstractCondition,](#page-122-1) [AbstractMultiplicityRestriction,](#page-108-2) [AttributeCondition](#page-122-2)

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Base* ARObject, [AbstractCondition,](#page-122-1) [AbstractMultiplicityRestriction](#page-108-2)

*Note* The AttributeCondition evaluates to true, if the referenced attribute is accepted by all

<span id="page-122-0"></span>**Table 8.24: AttributeCondition**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Note* The ClassTailoring is an abstract class that allows the tailoring of its attributes,

*Note* A premise upon which the fulfillment of an agreement depends

0..1 aggr Specifies the multiplicity of the class in the current

**Tags:** xml.sequenceOffset=10

0..1 aggr Specifies restrictions on the usage of variant

**Tags:** xml.sequenceOffset=20

\* aggr Tailorings of the owned and inherited attributes of

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

owned by this Meta Classes

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

0..1 aggr The rules on the content of this class are enabled if the condition validates to true.

\* aggr Specification of tailorings of Constraints of that are

this Meta Classes

[SdgTailoring](#page-138-3) \* aggr Specification of the applicable Special Data Group

<span id="page-123-0"></span>**Table 8.26: ClassContentConditional**

*Base* ARObject, [ClassTailoring,](#page-122-0) [DataFormatElementReference,](#page-111-3) [DataFormatElementScope,](#page-112-3)

— AUTOSAR CONFIDENTIAL —

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) [SpecElementReference,](#page-102-1) [Spec](#page-104-2)

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

context.

handling.

<span id="page-123-1"></span>**Table 8.25: ClassTailoring**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Note* Specifies the valid content of the class. The content can optionally depend on a

condition. (E.g. value of attribute 'category') *Base* ARObject, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

[MultiplicityRestri](#page-108-0) [ctionWithSeverit](#page-108-0)

[VariationRestric](#page-108-1) [tionWithSeverity](#page-108-1)

*Class* **ClassContentConditional**

FormatTailoring

[AttributeTailorin](#page-129-2)

[ConstraintTailori](#page-137-5)

*Class* **ConcreteClassTailoring**

FormatTailoring *Note* Tailoring of concrete meta classes.

[ElementScope](#page-104-2)

*Attribute Type Mul. Kind Note*

[g](#page-129-2)

<span id="page-123-2"></span>condition [AbstractConditi](#page-122-1) [on](#page-122-1)

[ng](#page-137-5)

*Attribute Type Mul. Kind Note*

[y](#page-108-0)

<span id="page-123-4"></span>multiplicity Restriction

<span id="page-123-3"></span>variationR estriction

<span id="page-123-6"></span>attributeTai loring

<span id="page-123-5"></span>constraintT ailoring

<span id="page-123-7"></span>sdgTailorin

124 of 250

g

element for validation. I.e.: The validation starts at

an object of this concrete Meta-Class and continues by following all aggregations and references that are in scope of this Data

*Attribute Type Mul. Kind Note*

Boolean 0..1 attr Specification if this concrete Meta-Class is a root

Exchange Point.

**Table 8.27: ConcreteClassTailoring**

1 aggr The inverted condition

<span id="page-124-1"></span>**Table 8.28: InvertCondition**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Base* ARObject, [AbstractCondition,](#page-122-1) [AbstractMultiplicityRestriction,](#page-108-2) [AbstractValue](#page-107-1)

*Note* The PrimitiveAttributeCondition evaluates to true, if the referenced primitive attribute

<span id="page-124-3"></span>**Table 8.29: PrimitiveAttributeCondition**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Base* ARObject, [AbstractCondition,](#page-122-1) [AbstractMultiplicityRestriction,](#page-108-2) [AttributeCondition](#page-122-2)

*Note* The ReferenceCondition evaluates to true, if the referenced reference is accepted by

**Table 8.30: ReferenceCondition**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

**Tags:** xml.sequenceOffset=10

1 ref The primitive attribute that has to be accepted by

1 ref The reference that has to be accepted by the restrictions of this ReferenceCondition

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

the restrictions of this PrimitiveAttributeCondition

<span id="page-124-0"></span>validationR

*Class* **InvertCondition**

condition [AbstractConditi](#page-122-1) [on](#page-122-1)

<span id="page-124-2"></span>attribute [PrimitiveAttribut](#page-131-0)

[eTailoring](#page-131-0)

*Class* **ReferenceCondition**

<span id="page-124-4"></span>reference [ReferenceTailor](#page-135-1) [ing](#page-135-1)

125 of 250

FormatTailoring

all rules of this condition.

*Attribute Type Mul. Kind Note*

FormatTailoring *Note* inverts the nested condition *Base* ARObject, [AbstractCondition](#page-122-1)

*Class* **PrimitiveAttributeCondition**

FormatTailoring

*Attribute Type Mul. Kind Note*

is accepted by all rules of this condition.

[Restriction,](#page-107-1) [AttributeCondition](#page-122-2) *Attribute Type Mul. Kind Note*

oot

*Class* **TextualCondition**

FormatTailoring

*Base* ARObject, [AbstractCondition](#page-122-1)

<span id="page-125-0"></span>**8.4.1.2 Additional Constraints**

class). c*()*

class). c*()*

c*()*

<span id="page-125-5"></span>c*()*

126 of 250

described using human language.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Note* Specifies additional conditions for one or more model elements. The condition is

text String 1 attr Human language description of the condition.

**Table 8.31: TextualCondition**

<span id="page-125-1"></span>**[constr\_2612] [shortName](#page-232-0) of [ConcreteClassTailoring](#page-123-0) shall match the name of an AUTOSAR specified concrete meta-class** d [shortName](#page-232-0) of [Concrete-](#page-123-0)[ClassTailoring](#page-123-0) shall match the name of an AUTOSAR specified concrete meta-

<span id="page-125-2"></span>**[constr\_2613] [shortName](#page-232-0) of [AbstractClassTailoring](#page-121-0) shall match the name of an AUTOSAR specified abstract meta-class** d [shortName](#page-232-0) of [Abstract-](#page-121-0)[ClassTailoring](#page-121-0) shall match the name of an AUTOSAR specified abstract meta-

<span id="page-125-3"></span>**[constr\_2614] [PrimitiveAttributeCondition](#page-124-1).[attribute](#page-124-2) shall reference invariant owned [PrimitiveAttributeTailoring](#page-131-0), only** d The following conditions

• The referenced [PrimitiveAttributeTailoring](#page-131-0) is owned by an [ClassCon](#page-123-1)[tentConditional](#page-123-1) that has no [condition](#page-123-2) (invariant class content) **AND**

• The [ClassContentConditional](#page-123-1) that owns the referenced [PrimitiveAt](#page-131-0)[tributeTailoring](#page-131-0) and the [ClassContentConditional](#page-123-1) that owns this [PrimitiveAttributeCondition](#page-124-1) are owned by the same [ClassTailoring](#page-122-0).

<span id="page-125-4"></span>**[constr\_2615] [AggregationCondition](#page-122-3).[aggregation](#page-122-4) shall reference invariant owned [AggregationTailoring](#page-133-1), only** d The following conditions need to evaluate

• The referenced [AggregationTailoring](#page-133-1) is owned by an [ClassContentCon-](#page-123-1)

• The [ClassContentConditional](#page-123-1) that owns the referenced [Aggregation-](#page-133-1)[Tailoring](#page-133-1) and the [ClassContentConditional](#page-123-1) that owns this [Aggrega-](#page-122-3)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[ditional](#page-123-1) that has no [condition](#page-123-2) (invariant class content) **AND**

[tionCondition](#page-122-3) are owned by the same [ClassTailoring](#page-122-0).

to true for [AggregationCondition](#page-122-3).[aggregation](#page-122-4):

need to evaluate to true for [PrimitiveAttributeCondition](#page-124-1).[attribute](#page-124-2):

**[constr\_2616] [ReferenceCondition](#page-124-3).[reference](#page-124-4) shall reference invariant owned [ReferenceTailoring](#page-135-1), only** d The following conditions need to evaluate to

• The referenced [ReferenceTailoring](#page-135-1) is owned by an [ClassContentCon-](#page-123-1)

• The [ClassContentConditional](#page-123-1) that owns the referenced [ReferenceTai](#page-135-1)[loring](#page-135-1) and the [ClassContentConditional](#page-123-1) that owns this [ReferenceCon-](#page-124-3)

<span id="page-126-5"></span>**[constr\_2617] [ClassTailoring](#page-122-0).[variationRestriction](#page-123-3) only applicable for «atpVariation» classes** d If the tailored meta class is not marked with stereotype «atp-Variation» then [ClassTailoring](#page-122-0).[variationRestriction](#page-123-3) shall not be defined. c

<span id="page-126-2"></span>**[TPS\_STDT\_00163] Validation Semantics of [ConcreteClassTailoring](#page-123-0)** d If [Con](#page-123-0)[creteClassTailoring](#page-123-0).[inScope](#page-104-3) = true then the restrictions that are defined for this class are evaluated. If the restrictions are violated then a validation message with the

<span id="page-126-3"></span>**[TPS\_STDT\_00182] Validation Semantics of [AbstractClassTailoring](#page-121-0)** d [Ab](#page-121-0)[stractClassTailoring](#page-121-0)s may be used in order to define restrictions that shall apply

<span id="page-126-1"></span>**[TPS\_STDT\_00107] Validation Semantics of global [ConcreteClassTailor-](#page-123-0)**

If the [ConcreteClassTailoring](#page-123-0) is directly aggregated by [DataFormatTailor](#page-209-2)[ing](#page-209-2).[classTailoring](#page-209-3) and [ConcreteClassTailoring](#page-123-0).[validationRoot](#page-124-0)==true then the [MultiplicityRestrictionWithSeverity](#page-108-0) is evaluated for all instances of the concrete meta class in the context of the complete model (not only the reachable elements). This evaluation can happen before the set of reachable elements is

Example [8.2](#page-126-4) specifies a [ConcreteClassTailoring](#page-123-0) of a class that is used as [val](#page-124-0)[idationRoot](#page-124-0) element. The Validation semantics is: the complete model shall contain

<span id="page-126-4"></span>**Listing 8.2: Example of Multiplicity Restriction of class that is used as validation root**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[ditional](#page-123-1) that has no [condition](#page-123-2) (invariant class content) **AND**

[dition](#page-124-3) are owned by the same [ClassTailoring](#page-122-0).

<span id="page-126-0"></span>**8.4.1.3 Additional Validation Semantics for Reachable Elements**

specified severity shall be created. c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00121\)](#page-18-1)*

**[ing](#page-123-0).[multiplicityRestriction](#page-123-4) with [validationRoot](#page-124-0)==true** d

for all instances of this class. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

**<SHORT-NAME>MyExchangePoint</SHORT-NAME>**

**<CONCRETE-CLASS-TAILORING>**

calculated. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

exactly one System.

**<DATA-EXCHANGE-POINT>**

**<DATA-FORMAT-TAILORING> <CLASS-TAILORINGS>**

**element**

127 of 250

**<!-- -->**

true for [ReferenceCondition](#page-124-3).[reference](#page-124-4):

c*()*

*()*

**<SHORT-NAME>System</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**[ing](#page-123-0).[multiplicityRestriction](#page-123-4) with [validationRoot](#page-124-0)==false** d

the [MultiplicityRestrictionWithSeverity](#page-108-0). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

aggregations that contain FlexrayFrames are allowed.

**<SHORT-NAME>MyExchangePoint</SHORT-NAME>**

**<SHORT-NAME>FlexrayFrame</SHORT-NAME>**

**The set of reachable elements shall not contain**

**Note that FlexrayFrames might exist in parts of the model that are not reachable from the validation root element**. **</L-2>**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<CONCRETE-CLASS-TAILORING>**

**<L-2 L=**"EN"**>**

<span id="page-127-0"></span>**[TPS\_STDT\_00108] Validation Semantics of global [ConcreteClassTailor-](#page-123-0)**

If the [ConcreteClassTailoring](#page-123-0) is directly aggregated by [DataFormatTailor](#page-209-2)[ing](#page-209-2).[classTailoring](#page-209-3) and [ConcreteClassTailoring](#page-123-0).[validationRoot](#page-124-0)==false then the [MultiplicityRestrictionWithSeverity](#page-108-0) is evaluated for each instance of a reference and aggregation individually. I.e. for all reachable instances of references and all reachable instances of aggregations that have a type which is identical to the tailored meta class, the number of referenced / contained objects which are an instance of the tailored meta class is determined and evaluated with respect to

Example [8.3](#page-127-1) specifies a [ConcreteClassTailoring](#page-123-0) of a class that is not used as

The validation semantics of the example is: In the set of reachable elements no instances of references to FlexrayFrames are allowed. Additionally, not instances of

Note that FlexrayFrames might exist in parts of the model that are not reachable

<span id="page-127-1"></span>**Listing 8.3: Example of Multiplicity Restriction of class that is not used as validation root**

**<VALIDATION-ROOT>true</VALIDATION-ROOT>**

**<L-2 L=**"EN"**>The complete model shall contain exactly one** 'System'

**<DESC>**

**</DESC>**

**</CLASS-TAILORINGS> </DATA-FORMAT-TAILORING>**

**</DATA-EXCHANGE-POINT>**

[validationRoot](#page-124-0) element.

**<DATA-EXCHANGE-POINT>**

**<DESC>**

**any FlexrayFrames**.

**<DATA-FORMAT-TAILORING> <CLASS-TAILORINGS>**

**element**

128 of 250

**<!-- -->**

from selected validation root elements.

**</L-2>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING>**

**</DESC>**

**</CLASS-TAILORINGS> </DATA-FORMAT-TAILORING>**

**</DATA-EXCHANGE-POINT>**

**[plicityRestriction](#page-123-4)** d

*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-128-1"></span>**8.4.2.1 Description**

129 of 250

<span id="page-128-0"></span>**8.4.2 Tailoring of Attributes**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**0**</UPPER-MULTIPLICITY>**

<span id="page-128-2"></span>**[TPS\_STDT\_00113] Validation Semantics of [AbstractClassTailoring](#page-121-0).[multi-](#page-123-4)**

If the [AbstractClassTailoring](#page-121-0) is directly aggregated by [DataFormatTailor](#page-209-2)[ing](#page-209-2).[classTailoring](#page-209-3) then the [MultiplicityRestrictionWithSeverity](#page-108-0) is evaluated for each instance of a reference and aggregation individually. I.e. for all reachable instances of references and all reachable instances of aggregations which have a type which is a sub class of the tailored meta class, the number of referenced / contained objects which are an instance of the tailored meta class is determined and evaluated with respect to the [MultiplicityRestrictionWithSeverity](#page-108-0). c

<span id="page-128-3"></span>**[TPS\_STDT\_00144] Purpose of [AttributeTailoring](#page-129-2)** d The [AttributeTailor](#page-129-2)[ing](#page-129-2) specifies if an owned or inherited AUTOSAR Attribute is in scope and defines

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

which restrictions have to be considered. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

PrimitiveAttributeTailoring + defaultValueHandling :DefaultValueApplicationStrategyEnum [0..1]

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

DataFormatElementScope AttributeTailoring

+attributeTailoring 0..\*

+multiplicityRestriction

+variationRestriction

+subAttributeTailoring 0..\*

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Base* ARObject, [DataFormatElementReference,](#page-111-3) [DataFormatElementScope,](#page-112-3) [Identifiable,](#page-221-0)

**Table 8.32: AttributeTailoring**

<span id="page-129-4"></span>**[constr\_2618] ShortName of AttributeTailoring shall match owned or inherited attributes** d The [shortName](#page-232-0) shall match the name of an attribute that is owned or inherited by the AUTOSAR meta-class which is identified by the [ClassTailoring](#page-122-0)

<span id="page-129-5"></span>**[constr\_2619] No [AttributeTailoring](#page-129-2) for Derived or Abstract Attributes** d No [AttributeTailoring](#page-129-2)s are allowed for Attributes that are marked with

— AUTOSAR CONFIDENTIAL —

[MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) [SpecElementReference,](#page-102-1) [SpecElementScope](#page-104-2)

0..1 aggr Multiplicity restriction of the attribute

**Tags:** xml.sequenceOffset=10

0..1 aggr Restrictions on the usage of variant handling.

**Tags:** xml.sequenceOffset=20

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-129-2"></span>**Figure 8.19: Overview of AttributeTailoring**

0..1

0..1

Identifiable ClassContentConditional

ReferenceTailoring

AggregationTailoring

*Class* **AttributeTailoring (abstract)**

FormatTailoring

[MultiplicityRestri](#page-108-0) [ctionWithSeverit](#page-108-0)

[VariationRestric](#page-108-1) [tionWithSeverity](#page-108-1)

<span id="page-129-0"></span>**8.4.2.2 Additional Constraints**

that owns this [AttributeTailoring](#page-129-2). c*()*

stereotypes «atpDerived» or «atpAbstract». c*()*

*Attribute Type Mul. Kind Note*

*Note* Tailoring of Attributes

[y](#page-108-0)

<span id="page-129-1"></span>multiplicity Restriction

<span id="page-129-3"></span>variationR estriction

130 of 250

See [TPS\_GST\_00022] and [TPS\_GST\_00023] in [\[7\]](#page-8-6) for more details about the stereo-

<span id="page-130-7"></span>**[constr\_2624] [AttributeTailoring](#page-129-2).[variationRestriction](#page-129-3) only applicable for «atpVariation» attributes** d If the tailored attribute is not marked with stereotype «atpVariation» then [AttributeTailoring](#page-129-2).[variationRestriction](#page-129-3) shall not be

<span id="page-130-6"></span>**[TPS\_STDT\_00159] Semantics of Attribute that is in Scope** d If [AttributeTai](#page-129-2)[loring](#page-129-2).[inScope](#page-104-3) = true then the restrictions defined for the [AttributeTailoring](#page-129-2)

<span id="page-130-3"></span>**[TPS\_STDT\_00114] [MultiplicityRestrictionWithSeverity](#page-108-0) in the context**

• The [MultiplicityRestrictionWithSeverity](#page-108-0) that is aggregated via [AggregationTailoring](#page-133-1).[multiplicityRestriction](#page-129-1) evaluates the total

• The [MultiplicityRestrictionWithSeverity](#page-108-0) that is aggregated via [Ref](#page-135-1)[erenceTailoring](#page-135-1).[multiplicityRestriction](#page-129-1) evaluates the total number

• The [MultiplicityRestrictionWithSeverity](#page-108-0) that is aggregated via [ClassTailoring](#page-122-0).[multiplicityRestriction](#page-123-4) evaluates the total number of aggregated or referenced elements that are an instance of the tailored class per

<span id="page-130-4"></span>**[TPS\_STDT\_00142] Purpose of [PrimitiveAttributeTailoring](#page-131-0)** d The [Prim](#page-131-0)[itiveAttributeTailoring](#page-131-0) specifies if a owned or inherited Primitive Attribute is in scope. Additionally, it defines the handling of AUTOSAR specified de-

<span id="page-130-5"></span>**[TPS\_STDT\_00143] AUTOSAR Standardized Primitive Attributes of Meta-Class** d Within the context of a given AUTOSAR meta-class all inherited and owned primi-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**of [ClassTailoring](#page-122-0) vs. [AggregationTailoring](#page-133-1)/[ReferenceTailoring](#page-135-1)** d

number of contained elements per instance of the tailored aggregation.

of referenced elements per instance of the tailored reference.

See also [\[TPS\\_STDT\\_00108\]](#page-127-0), [\[TPS\\_STDT\\_00112\]](#page-134-3) and example [A.2](#page-159-1)

<span id="page-130-0"></span>**8.4.2.3 Additional Validation Semantics for Reachable Elements**

types «atpDerived» and «atpAbstract».

apply. c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00121\)](#page-18-1)*

instance of aggregation or reference.

<span id="page-130-1"></span>**8.4.3 Tailoring of Primitive Attributes**

fault values. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-130-2"></span>**8.4.3.1 Description**

131 of 250

defined. c*()*

> RestrictionWithSeverity ValueRestrictionWithSeverity

AbstractValueRestriction

+ maxLength :PositiveInteger [0..1]

+ minLength :PositiveInteger [0..1] + pattern :RegularExpression [0..1]

+ max :Limit [0..1]

+ min :Limit [0..1]

tive attributes that are not marked with «atpDerived» or «atpAbstract» may be tailored. The reference to the primitive attribute is established via the name of the

Note: In the context of this specification a primitive attribute is a UML property that has

RestrictionWithSeverity

RestrictionWithSeverity

+valueRestriction 0..1

0..1 attr Specification of how to handle AUTOSAR defined

\* aggr Tailors the attribute of a «primitive» data type.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

MultiplicityRestrictionWithSeverity

AbstractVariationRestriction + validBindingTime :FullBindingTimeEnum [0..\*]

+ variation :Boolean [0..1]

<span id="page-131-0"></span>**Figure 8.20: Tailoring of Primitive Attributes**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Note* Tailoring of primitive attributes. Primitive attributes are attributes that have a type which is marked by the stereotype «primitive» or «enumeration» *Base* ARObject, [AttributeTailoring,](#page-129-2) [DataFormatElementReference,](#page-111-3) [DataFormatElement](#page-112-3)

[Scope,](#page-112-3) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) [SpecElementReference,](#page-102-1)

default values.

**Table 8.33: PrimitiveAttributeTailoring**

— AUTOSAR CONFIDENTIAL —

0..1 aggr The restriction of the attribute value.

AbstractMultiplicityRestriction + lowerMultiplicity :PositiveInteger [0..1] + upperMultiplicity :PositiveInteger [0..1] + upperMultiplicityInfinite :Boolean [0..1]

VariationRestrictionWithSeverity

a type that is marked with a stereotype «primitive» or «enumeration».

+multiplicityRestriction

+variationRestriction

+subAttributeTailoring 0..\*

0..1

0..1

primitive attribute. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

PrimitiveAttributeTailoring + defaultValueHandling :DefaultValueApplicationStrategyEnum [0..1]

«enumeration» DefaultValueApplicationStrategyEnum

*Class* **PrimitiveAttributeTailoring**

FormatTailoring

[SpecElementScope](#page-104-2) *Attribute Type Mul. Kind Note*

> [DefaultValueAp](#page-132-6) [plicationStrateg](#page-132-6)

> [PrimitiveAttribut](#page-131-0) [eTailoring](#page-131-0)

[ValueRestriction](#page-107-0) [WithSeverity](#page-107-0)

[yEnum](#page-132-6)

 noDefault defaultIfRevisionUpdate defaultIfUndefined

<span id="page-131-1"></span>defaultValu eHandling

subAttribut eTailoring

<span id="page-131-2"></span>valueRestri ction

132 of 250

DataFormatElementScope AttributeTailoring

*Enumeration* **DefaultValueApplicationStrategyEnum**

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2 noDefault do not apply the AUTOSAR defined default value

**Tags:** atp.EnumerationValue=0

tribute of the Meta-Class in the referenced Baseline. c*()*

<span id="page-132-1"></span>**8.4.3.3 Additional Validation Semantics for Reachable Elements**

<span id="page-132-6"></span>FormatTailoring

*Literal Description*

<span id="page-132-0"></span>**8.4.3.2 Additional Constraints**

No additional validation semantics.

<span id="page-132-2"></span>**8.4.4 Tailoring of Aggregations**

<span id="page-132-3"></span>**8.4.4.1 Description**

<span id="page-132-5"></span>*[\(RS\\_STDT\\_00106\)](#page-16-4)*

*[\(RS\\_STDT\\_00106\)](#page-16-4)*

133 of 250

defaultIfRevisionUpdate

defaultIf Undefined

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

shall be added before further validation or processing.

*Note* Enumeration that describes how to handle AUTOSAR defined default values. If the

strategy requires application of the AUTOSAR defined default value, then the value

If the AUTOSAR model is older than the Baseline of the Data Exchange Point and the older version did not yet support the attribute, then the AUTOSAR defined default value SHALL be applied before further validation or processing.

If the AUTOSAR model does not explicitly specify a value, then the apply the AUTOSAR defined default value before further validation or processing.

**Table 8.34: DefaultValueApplicationStrategyEnum**

<span id="page-132-7"></span>**[constr\_2620] [shortName](#page-232-0) of [PrimitiveAttributeTailoring](#page-131-0) shall be a primitive attribute in the referenced Baseline** d The [shortName](#page-232-0) of [PrimitiveAt](#page-131-0)[tributeTailoring](#page-131-0) shall match the name of an AUTOSAR specified primitive at-

<span id="page-132-4"></span>**[TPS\_STDT\_00140] Purpose of [AggregationTailoring](#page-133-1)** d The [Aggregation-](#page-133-1)[Tailoring](#page-133-1) specifies if an owned or inherited Aggregation is in scope. c

**[TPS\_STDT\_00141] AUTOSAR Standardized Aggregations of Meta-Class** d Within the context of a given AUTOSAR meta-class all inherited and owned aggregations that are not marked with «atpDerived» or «atpAbstract» may be tailored. c

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

AbstractVariationRestriction RestrictionWithSeverity

AbstractMultiplicityRestriction RestrictionWithSeverity

MultiplicityRestrictionWithSeverity

VariationRestrictionWithSeverity

Note: In the context of this specification an aggregation is a UML property that has a type that is NOT marked with a stereotype «primitive» or «enumeration» and aggrega-

+multiplicityRestriction

+variationRestriction

<span id="page-133-1"></span>**Figure 8.21: Tailoring of Aggregations**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Base* ARObject, [AttributeTailoring,](#page-129-2) [DataFormatElementReference,](#page-111-3) [DataFormatElement](#page-112-3)

**Table 8.35: AggregationTailoring**

<span id="page-133-3"></span>**[constr\_2621] The [shortName](#page-232-0) of [AggregationTailoring](#page-133-1) shall match the name of an AUTOSAR specified aggregation of the meta-class** d The [shortName](#page-232-0) of [Ag](#page-133-1)[gregationTailoring](#page-133-1) shall match the name of an AUTOSAR specified aggregation

— AUTOSAR CONFIDENTIAL —

[Scope,](#page-112-3) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) [SpecElementReference,](#page-102-1)

[ClassTailoring](#page-122-0) \* aggr Local class tailoring which is applied if the content

is contained by this aggegation.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

0..1

+variationRestriction 0..1

+multiplicityRestriction 0..1

0..1

DataFormatElementScope

Identifiable ClassContentConditional

AttributeTailoring

ClassTailoring

+classContent 0..\*

+attributeTailoring 0..\*

AggregationTailoring

*Note* Tailoring of aggregations in the AUTOSAR meta-model

tion=AggegationKind::composite.

*Class* **AggregationTailoring**

<span id="page-133-0"></span>**8.4.4.2 Additional Constraints**

of the meta-class). c*()*

134 of 250

<span id="page-133-2"></span>typeTailori

ng

FormatTailoring

[SpecElementScope](#page-104-2) *Attribute Type Mul. Kind Note*

+typeTailoring 0..\*

<span id="page-134-0"></span>**8.4.4.3 Additional Validation Semantics for Reachable Elements**

[tyRestrictionWithSeverity](#page-108-0). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

See also example [A.3.](#page-161-1)

<span id="page-134-2"></span>**8.4.5.1 Description**

<span id="page-134-1"></span>**8.4.5 Tailoring of References**

tion=AggregationKind::none.

135 of 250

<span id="page-134-3"></span>**[TPS\_STDT\_00112] Validation Semantics of [ClassTailoring](#page-122-0).[multiplici](#page-123-4)[tyRestriction](#page-123-4) in the context of [AggregationTailoring](#page-133-1).[typeTailoring](#page-133-2)** d If the [ClassTailoring](#page-122-0) is directly aggregated by [AggregationTailoring](#page-133-1).[type-](#page-133-2)[Tailoring](#page-133-2) then the [MultiplicityRestrictionWithSeverity](#page-108-0) is evaluated for each instance the tailored aggregation individually. I.e. for each instance of the tailored aggregation, the number of contained objects which are an instance of the tailored meta class is determined and evaluated with respect to the [Multiplici-](#page-108-0)

<span id="page-134-4"></span>**[TPS\_STDT\_00138] Purpose of [ReferenceTailoring](#page-135-1)** d The [ReferenceTailor](#page-135-1)[ing](#page-135-1) specifies if an owned or inherited Reference is in scope. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-134-5"></span>**[TPS\_STDT\_00139] AUTOSAR Standardized References of Meta-Class** d Within the context of a given AUTOSAR Meta-Class all inherited and owned references that are not marked with «atpDerived» or «atpAbstract» may be tailored. The reference to the reference is established via the name of the reference. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

Note: in the context of this specification a reference is a UML property that has a type that is NOT marked with a stereotype «primitive» or «enumeration» and aggrega-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

AbstractVariationRestriction RestrictionWithSeverity

RestrictionWithSeverity

AbstractMultiplicityRestriction RestrictionWithSeverity

MultiplicityRestrictionWithSeverity

+multiplicityRestriction 0..1

0..1

+variationRestriction

+multiplicityRestriction

+unresolvedReferenceRestriction

<span id="page-135-1"></span>**Figure 8.22: Tailoring of References**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Base* ARObject, [AttributeTailoring,](#page-129-2) [DataFormatElementReference,](#page-111-3) [DataFormatElement](#page-112-3)

**Table 8.36: ReferenceTailoring**

<span id="page-135-4"></span>**[constr\_2622] The [shortName](#page-232-0) of [ReferenceTailoring](#page-135-1) shall match the name of an AUTOSAR specified reference of the meta-class** d The [shortName](#page-232-0) of [Ref](#page-135-1)[erenceTailoring](#page-135-1) shall match the name of an AUTOSAR specified reference of the

— AUTOSAR CONFIDENTIAL —

[Scope,](#page-112-3) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) [SpecElementReference,](#page-102-1)

[ClassTailoring](#page-122-0) \* aggr Local class tailoring for content that is referenced by this reference.

0..1 aggr Specifies the severity of unresolved references.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

0..1

+variationRestriction 0..1

0..1

VariationRestrictionWithSeverity

UnresolvedReferenceRestrictionWithSeverity

DataFormatElementScope

Identifiable ClassContentConditional

AttributeTailoring

+attributeTailoring 0..\*

+classContent 0..\*

ClassTailoring

+typeTailoring 0..\*

*Class* **ReferenceTailoring**

<span id="page-135-2"></span>typeTailori

<span id="page-135-3"></span>unresolved Reference Restriction

meta-class). c*()*

136 of 250

ng

FormatTailoring

[SpecElementScope](#page-104-2) *Attribute Type Mul. Kind Note*

> [UnresolvedRefe](#page-247-1) [renceRestriction](#page-247-1) [WithSeverity](#page-247-1)

<span id="page-135-0"></span>**8.4.5.2 Additional Constraints**

*Note* Tailoring of Non-Containment References.

ReferenceTailoring

> Identifiable Paginateable Traceable

RequirementsTracing:: TraceableText

+constraint

0..1

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-136-0"></span>**8.4.5.3 Additional Validation Semantics for Reachable Elements**

[tyRestrictionWithSeverity](#page-108-0). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

DataFormatTailoring ClassTailoring

+classTailoring 0..\*

+constraintTailoring

0..\*

<span id="page-136-3"></span>*[\(RS\\_STDT\\_00121\)](#page-18-1)*

See also example [A.2.](#page-159-1)

<span id="page-136-2"></span>**8.4.6.1 Description**

*[RS\\_STDT\\_00122\)](#page-18-4)*

137 of 250

<span id="page-136-1"></span>**8.4.6 Tailoring of Constraints**

[Point](#page-98-0). c*[\(RS\\_STDT\\_00108\)](#page-17-1)*

<span id="page-136-6"></span>**[TPS\_STDT\_00169] Handling of unresolved references** d If a reachable object defines an unresolved reference that is referenced by this [ReferenceTailoring](#page-135-1) then the [unresolvedReferenceRestriction](#page-135-3) specifies the severity of this violation. c

**[TPS\_STDT\_00119] Validation Semantics of [ClassTailoring](#page-122-0).[multiplici](#page-123-4)[tyRestriction](#page-123-4) in the context of [ReferenceTailoring](#page-135-1).[typeTailoring](#page-135-2)** d If the [ClassTailoring](#page-122-0) is directly aggregated by [ReferenceTailoring](#page-135-1).[type-](#page-135-2)[Tailoring](#page-135-2) then the [MultiplicityRestrictionWithSeverity](#page-108-0) is evaluated for each instance of the tailored reference individually. I.e. for each instance of the tailored reference, the number of referenced objects which are an instance of the tailored meta class is determined and evaluated with respect to the [Multiplici-](#page-108-0)

<span id="page-136-5"></span>**[TPS\_STDT\_00147] Purpose of [ConstraintTailoring](#page-137-5)** d The [ConstraintTai](#page-137-5)[loring](#page-137-5) specifies if the referenced Constraint is enabled for this [DataExchange-](#page-98-0)

<span id="page-136-4"></span>**[TPS\_STDT\_00111] AUTOSAR Standardized Constraints** d Constraints are Specification Elements that have an ID that starts with 'constr\_'. A complete list of constraints is available in document AUTOSARModelConstraints [\[21\]](#page-9-3). c*[\(RS\\_STDT\\_00108,](#page-17-1)*

Identifiable

**Figure 8.23: Tailoring of Constraints**

— AUTOSAR CONFIDENTIAL —

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

ClassContentConditional

+classContent 0..\*

+constraintTailoring 0..\*

*Class* **ConstraintTailoring**

<span id="page-137-0"></span>**8.4.6.2 Additional Constraints**

<span id="page-137-4"></span>*[\(RS\\_STDT\\_00108,](#page-17-1) [RS\\_STDT\\_00121\)](#page-18-1)*

<span id="page-137-2"></span>*[\(RS\\_STDT\\_00108,](#page-17-1) [RS\\_STDT\\_00121\)](#page-18-1)*

*[\(RS\\_STDT\\_00108,](#page-17-1) [RS\\_STDT\\_00121\)](#page-18-1)*

evaluation of the constraint:

correct trigger.

138 of 250

none

<span id="page-137-5"></span>FormatTailoring

[Reference,](#page-102-1) [SpecElementScope](#page-104-2) *Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Note* Tailoring of constraints. If a constraint is in scope, then the severity defines its Error Severity Level. If it is not in scope, then the constraint is disabled. *Base* ARObject, [DataFormatElementReference,](#page-111-3) [DataFormatElementScope,](#page-112-3) [Identifiable,](#page-221-0)

constraint [TraceableText](#page-31-0) 0..1 ref Reference to custom specification of constraint.

<span id="page-137-1"></span>**8.4.6.3 Additional Validation Semantics for Reachable Elements**

**[TPS\_STDT\_00125] Trigger for Evaluation of Constraints** d

**Table 8.37: ConstraintTailoring**

<span id="page-137-3"></span>**[TPS\_STDT\_00164] Semantics of a Constraint that is out of Scope** d If [Con](#page-137-5)[straintTailoring](#page-137-5).[inScope](#page-104-3) = false then the referenced constraint is disabled. c

**[TPS\_STDT\_00165] Semantics of Constraint that is in Scope** d If [Constraint-](#page-137-5)[Tailoring](#page-137-5).[inScope](#page-104-3) = true then the referenced constraint is evaluated. c

The context in which a [ConstraintTailoring](#page-137-5) is specified defines the trigger for the

able instances of the tailored meta class which fullfill the condition.

• If a [ConstraintTailoring](#page-137-5) is aggregated via [ClassContentCondi](#page-123-1)[tional](#page-123-1).[constraintTailoring](#page-123-5) then the constraint is only evaluated for reach-

• If a [ConstraintTailoring](#page-137-5) is aggregated via [DataFormatTailoring](#page-209-2).[con](#page-209-4)[straintTailoring](#page-209-4) then no explicit hint on instances of classes which trigger the evaluation are provided. It is up to the tool implementer to decide on the

Therefore, the author of a Profile of Data Exchange Point should attach [ConstraintTailoring](#page-137-5)s to [ClassTailoring](#page-122-0)s whenever this is possible. c

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) [RestrictionWithSeverity,](#page-106-6) [SpecElement](#page-102-1)

> Identifiable SdgElementWithGid

SdgClass

+ extendsMetaClass :MetaClassName [0..1]

+ caption :Boolean [0..1]

+sdgClass 0..\*

ARElement

+sdgClass 0..1

SdgDef tags atp.recommendedPackage = SdgDefs

<span id="page-138-3"></span>**Figure 8.24: Tailoring of Usage of Special Data Groups**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Base* ARObject, [DataFormatElementReference,](#page-111-3) [DataFormatElementScope,](#page-112-3) [Identifiable,](#page-221-0)

<span id="page-138-4"></span>sdgClass [SdgClass](#page-237-1) 0..1 ref Specification of the structure of the Special Data

**Table 8.38: SdgTailoring**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) [RestrictionWithSeverity,](#page-106-6) [SpecElement](#page-102-1)

Group.

*Note* Describes if the referenced Sdg may be attached to the current class.

<span id="page-138-0"></span>**8.4.7 Tailoring of Special Data Groups**

<span id="page-138-2"></span>**[TPS\_STDT\_00132] Purpose of [SdgTailoring](#page-138-3)** d [SdgTailoring](#page-138-3) specifies if a [SdgClass](#page-237-1) (Sdg with a specific gid and structure) may be added to a given Meta-

> DataFormatElementScope RestrictionWithSeverity

Identifiable ClassContentConditional

SdgTailoring

ClassTailoring

+classContent 0..\*

+sdgTailoring 0..\*

<span id="page-138-1"></span>**8.4.7.1 Description**

Class. c*[\(RS\\_STDT\\_00116\)](#page-17-9)*

*Class* **SdgTailoring**

139 of 250

FormatTailoring

[Reference,](#page-102-1) [SpecElementScope](#page-104-2) *Attribute Type Mul. Kind Note*

<span id="page-139-0"></span>**8.4.7.2 Additional Constraints**

*[\(RS\\_STDT\\_00121\)](#page-18-1)*

140 of 250

<span id="page-139-4"></span>**[constr\_2623] Referenced [SdgClass](#page-237-1) shall be part of a [SdgDef](#page-238-1) that is referenced by the [Baseline](#page-99-0)** d Referenced [SdgClass](#page-237-1) shall be part of a [SdgDef](#page-238-1) that is referenced

<span id="page-139-3"></span>**[TPS\_STDT\_00167] Semantics of SdgTailoring that is in scope** d If [SdgTailor](#page-138-3)[ing](#page-138-3).[inScope](#page-104-3) == true then Sdg structure of instance of the tailored class shall be evaluated against the structure that is specified by the referenced [SdgClass](#page-237-1). c

The Special Data Group Definition [SdgDef](#page-238-1) specifies the structure of special data group extensions. For a quick overview see figure [8.25.](#page-140-4) More detailed information is de-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

by the [Baseline](#page-99-0) of this Profile of Data Exchange Point. c*()*

<span id="page-139-1"></span>**8.4.7.3 Additional Validation Semantics for Reachable Elements**

<span id="page-139-2"></span>**8.4.8 Description of Special Data Group Definitions**

scribed in [TPS\_GST\_00374]ff in [\[7\]](#page-8-6).

SdgElementWithGid

+ max :Limit [0..1]

+ min :Limit [0..1]

AbstractValueRestriction

+ maxLength :PositiveInteger [0..1]

+ minLength :PositiveInteger [0..1] + pattern :RegularExpression [0..1]

SdgPrimitiveAttributeWithVariation

SdgAbstractPrimitiveAttribute

SdgPrimitiveAttribute

Identifiable SdgElementWithGid

+sdgConstraint 0..\*

Identifiable Paginateable Traceable TraceableText

SdgForeignReference

SdgForeignReferenceWithVariation

AbstractVariationRestriction + validBindingTime :FullBindingTimeEnum [0..\*]

**Figure 8.25: Special Data Group Definition**

Custom constraints are documented as [TraceableText](#page-31-0) with category==CONSTRAINT\_ITEM as defined in [\[TPS\\_STDT\\_00059\]](#page-24-0) and [\[constr\\_2540\]](#page-24-2)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-140-4"></span>+ variation :Boolean [0..1]

<span id="page-140-3"></span>**8.4.9.3 Additional Validation Semantics for Reachable Elements**

SdgAbstractForeignReference + destMetaClass :MetaClassName [0..1]

+attribute 0..\* {ordered}

Identifiable SdgAttribute

AbstractMultiplicityRestriction + lowerMultiplicity :PositiveInteger [0..1] + upperMultiplicity :PositiveInteger [0..1] + upperMultiplicityInfinite :Boolean [0..1]

SdgClass

ARElement SdgDef

+ extendsMetaClass :MetaClassName [0..1]

0..1

SdgReference

SdgElementWithGid SdgAggregationWithVariation

<span id="page-140-0"></span>**8.4.9 Description of Custom Constraints**

<span id="page-140-1"></span>**8.4.9.1 Description**

none

none

141 of 250

<span id="page-140-2"></span>**8.4.9.2 Additional Constraints**

+ caption :Boolean [0..1]

+destSdg

+sdgClass 0..\*

+subSdg 0..1

<span id="page-141-0"></span>**8.5 Default Values in Profiles of Data Exchange Point**

<span id="page-141-4"></span>declare the default values of the latest AUTOSAR releases.

• [inScope](#page-104-3) (see [\[TPS\\_STDT\\_00190\]](#page-142-1))

• [inScope](#page-104-3) (see [\[TPS\\_STDT\\_00195\]](#page-143-0))

c*[\(RS\\_STDT\\_00105,](#page-16-3) [RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-141-2"></span>contained elements.

142 of 250

<span id="page-141-1"></span>**8.5.1 Default Values in [SpecificationScope](#page-116-1)**

not relevant for the Data Exchange Point.

*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)*

Specification that contains it.

• [validationRoot](#page-124-0) (see [\[TPS\\_STDT\\_00196\]](#page-142-2))

• [multiplicityRestriction](#page-123-4) (see [\[TPS\\_STDT\\_00197\]](#page-142-3))

• [multiplicityRestriction](#page-129-1) (see [\[TPS\\_STDT\\_00198\]](#page-143-1))

• [variationRestriction](#page-129-3) (see [\[TPS\\_STDT\\_00199\]](#page-144-0))

• [defaultValueHandling](#page-131-1) (see [\[TPS\\_STDT\\_00204\]](#page-146-0))

Additionally, it specifies the default values of [AttributeTailoring](#page-129-2)s:

**[TPS\_STDT\_00192] Default Scope of AUTOSAR Specifications** d

• [variationRestriction](#page-123-3) (see [\[TPS\\_STDT\\_00200\]](#page-142-4))

**Point** d

[loring](#page-122-0)s:

This chapter describes rules for default values in Profile of Data Exchange Points which apply if a Profile does not explicitly specify that information. In addition to these rules AUTOSAR provides Baseline Profiles in [\[22\]](#page-9-4) which explicity

**[TPS\_STDT\_00191] Purpose of Baseline Profile of Data Exchange**

A Baseline Profile of Data Exchange Point is a Profile of Data Exchange Point that explicitly models the following default values of [ClassTai-](#page-122-0)

The following rules define the default scope of AUTOSAR Specifications and their

If [SpecificationDocumentScope](#page-117-2).[inScope](#page-104-3) is not explicitly specified for an AUTOSAR Specification then that AUTOSAR Specification is considered as

Default value of [SpecificationDocumentScope](#page-117-2).[inScope](#page-104-3) is false. c

[D](#page-117-2)efault value of [DocumentElementScope](#page-117-1).[inScope](#page-104-3) is [SpecificationDocu-](#page-117-2)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-141-3"></span>**[TPS\_STDT\_00193] Default Scope of AUTOSAR Specification Elements** d If [DocumentElementScope](#page-117-1).[inScope](#page-104-3) is not explicitly specified for an element in an AUTOSAR Specification then that element has the same scope as the AUTOSAR

[mentScope](#page-117-2).[inScope](#page-104-3) of the AUTOSAR Specification that contains the element.

The following rules define default scope and restrictions with respect to the Data For-

If [ConcreteClassTailoring](#page-123-0).[inScope](#page-104-3) is not explicitly specified for a Meta Class then instances of that Meta Class are considered as not relevant for the Data Ex-

Default value of [ConcreteClassTailoring](#page-123-0).[inScope](#page-104-3) is false. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

If [ConcreteClassTailoring](#page-123-0).[validationRoot](#page-124-0) is not explicitly specified for a Meta Class then instances of that Meta Class are no root elements for the vali-

Default value of [ConcreteClassTailoring](#page-123-0).[validationRoot](#page-124-0) is false. c

**Description**

**[TPS\_STDT\_00197] Default [multiplicityRestriction](#page-123-4) of Meta Classes** d If attributes of [ClassTailoring](#page-122-0).[multiplicityRestriction](#page-123-4) are not explicitly specified for a Meta Class then the default values as defined in table [8.39](#page-142-5) apply by default. Note that the default values depend on the life cycle status of the Meta

<span id="page-142-2"></span>**[TPS\_STDT\_00196] Default Validation Root of concrete Meta Classes** d

c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)*

change Point by default.

dation by default.

<span id="page-142-3"></span>*[\(RS\\_STDT\\_00106\)](#page-16-4)*

**Life cycle status of concrete Meta**

**Class**

<span id="page-142-4"></span>143 of 250

<span id="page-142-1"></span>mat.

<span id="page-142-0"></span>**8.5.2 Default Values in [DataFormatTailoring](#page-209-2)**

**[TPS\_STDT\_00190] Default Scope of concrete Meta Classes** d

<span id="page-142-5"></span>Class (see also [TPS\_GST\_00051] in [\[7\]](#page-8-6)). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

**Default value of [ClassTailoring](#page-122-0). [multiplicityRestric-](#page-123-4)**

**[tion](#page-123-4)**

**.[lowerMultiplicity](#page-108-4)**

**.[upperMultiplicity](#page-108-3)**

**.[upperMultiplicityInfinite](#page-108-5)**

**.[severity](#page-106-8)**

draft 0 0 n/a info Info Message if draft classes are used

valid 0 n/a true info No restrictions. Any number of this class may occur.

**Table 8.39: Default Multiplicity Restrictions of Meta Classes**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

obsolete 0 0 n/a warning Warning message if obsolete classes are used preliminary 0 0 n/a info Info Message if preliminary classes are used removed 0 0 n/a error Error Message if removed classes are used

**.[severity](#page-106-8)**

error

error

error

error

**[TPS\_STDT\_00200] Default [variationRestriction](#page-123-3) of Meta Classes** d

**Default value of**

blueprintDerivationTime true blueprintDerivationTime error

<span id="page-143-2"></span>(see also [TPS\_GST\_00182] in [\[7\]](#page-8-6)). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

**.[variation](#page-109-2)**

**vh.latestBindingTime**

systemDesignTime true

codeGenerationTime true

preCompileTime true

linkTime true

postBuild true

change Point by default.

144 of 250

<span id="page-143-0"></span>**[TPS\_STDT\_00195] Default Scope of Meta Attributes** d

**of Meta Class**

If a meta class is marked with stereotype «atpVariation» (see [TPS\_GST\_00189] in [\[7\]](#page-8-6)) and attributes of [ClassTailoring](#page-122-0).[variationRestriction](#page-123-3) are not explicitly specified then the default values as defined in table [8.40](#page-143-2) apply by default. Note that the default values depend on the vh.latestBindingTime of the Meta Attribute

**[ClassTailoring](#page-122-0).[variationRestriction](#page-123-3)**

blueprintDerivationTime, systemDesignTime error

blueprintDerivationTime, systemDesignTime, codeGenerationTime

blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime

blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime

blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime,

postBuild

**Table 8.40: Default Variation Restriction of Meta Classes**

If [AttributeTailoring](#page-129-2).[inScope](#page-104-3) is not explicitly specified for a Meta Attribute then occurrences of that Attribute are considered as not relevant for the Data Ex-

<span id="page-143-1"></span>**[TPS\_STDT\_00198] Default [multiplicityRestriction](#page-129-1) of Meta Attributes** d If attributes of [AttributeTailoring](#page-129-2).[multiplicityRestriction](#page-129-1) are not explicitly specified for a Meta Attribute then the default values as defined in table [8.41](#page-144-1) apply by default. Note that the default values depend on the life cycle status of the

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

Default value of [AttributeTailoring](#page-129-2).[inScope](#page-104-3) is false. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

Meta Attribute (see also [TPS\_GST\_00051] in [\[7\]](#page-8-6)). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

**.[validBindingTime](#page-109-3)**

Multiplicity is not restricted. Same rules [1](#page-144-2)apply as in

.[lowerMultiplicity](#page-108-4) = lower multiplicity of attribute

(upper multiplicity of attribute in the meta model is

(attribute is not marked with xml.attribute=true and it is owned by a class that is marked with stereotypes

.[upperMultiplicity](#page-108-3) = upper multiplicity as defined in meta model **and** .[upperMultiplicityInfinite](#page-108-5) =

'xml.enforceMinMultiplicity=true'

AUTOSAR XSD Schema [\[23\]](#page-9-5):

as defined in the meta model.

«atpMixed» or «atpMixed»)

.[upperMultiplicity](#page-108-3) = n/a **and** .[upperMultiplicityInfinite](#page-108-5) = true

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

.[lowerMultiplicity](#page-108-4) = 0

attribute is tagged with

<span id="page-144-1"></span>**Life cycle status of Meta Attribute**

145 of 250

**.[lowerMultiplicity](#page-108-4)**

**Default value of [AttributeTailoring](#page-129-2).**

**.[upperMultiplicityInfinite](#page-108-5)**

**.[severity](#page-106-8)**

**if**

**then**

**else**

**if**

infinite) **or**

**then**

**else**

n/a.

draft 0 0 n/a info Info Message if draft attribute is used

obsolete 0 0 n/a warning Warning message if obsolete attribute is used preliminary 0 0 n/a info Info Message if preliminary attribute is used removed 0 0 n/a error Error Message if removed attribute is used

**Table 8.41: Default Multiplicity Restrictions of Meta Attributes**

<span id="page-144-0"></span>**[TPS\_STDT\_00199] Default [variationRestriction](#page-129-3) of Meta Attributes** d If attributes of [AttributeTailoring](#page-129-2).[variationRestriction](#page-129-3) are not explicitly specified for a Meta Attribute then the default values as defined in table [8.42](#page-145-1) apply by default. Note that the default values depend on the vh.latestBindingTime of

the Meta Attribute (see also [TPS\_GST\_00182] in [\[7\]](#page-8-6)). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-144-2"></span><sup>1</sup>see [TPS\_XMLSPR\_00036], [TPS\_XMLSPR\_00046], [TPS\_XMLSPR\_00003] in [\[24\]](#page-9-6)

— AUTOSAR CONFIDENTIAL —

**Description**

**[multiplicityRestriction](#page-129-1)**

**.[upperMultiplicity](#page-108-3)**

valid (lower) (upper) (upperInf) info

**.[severity](#page-106-8)**

error

error

error

error

<span id="page-145-1"></span>**vh.latestBindingTime of Meta Attribute**

systemDesignTime true

codeGenerationTime true

preCompileTime true

linkTime true

postBuild true

**[tion](#page-131-2)** d

146 of 250

model. c*[\(RS\\_STDT\\_00113\)](#page-17-4)*

**Default value of**

blueprintDerivationTime true {blueprintDerivationTime} error

**.[variation](#page-109-2)**

**[AttributeTailoring](#page-129-2).[variationRestriction](#page-129-3)**

{blueprintDerivationTime, systemDesignTime} error

{blueprintDerivationTime, systemDesignTime, codeGenerationTime}

{blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime}

{blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime}

{blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime,

postBuild}

**Table 8.42: Default Variation Restriction of Meta Attributes**

<span id="page-145-0"></span>**[TPS\_STDT\_00203] Default [PrimitiveAttributeTailoring](#page-131-0).[valueRestric-](#page-131-2)**

If attributes of [PrimitiveAttributeTailoring](#page-131-0).[valueRestriction](#page-131-2) are not explicitly specified for a primitive Attribute then the default values as defined in table [8.43](#page-146-2) apply by default. In other words: By default the ValueRestriction of a primitive attribute semantically equals the declaration of its primitive type in the AUTOSAR meta

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**.[validBindingTime](#page-109-3)**

<span id="page-146-2"></span>**Attribute Default Value**

**if**

**then**

**else** .\*

**then**

**else if**

**then**

**else**

**then**

**else if**

**then**

**else**

**then**

**else** +INF

**then**

**else** 0

**if**

**if**

**if**

that is not +INF

that is not +INF

that is not -INF

that is not -INF

**if**

value of xml.xsd.pattern

+INF with [intervalType](#page-225-3)=infinite

-INF with [intervalType](#page-225-3)=infinite

value of xml.xsd.maxLength

value of xml.xsd.minLength

**Table 8.43: Default Values of Value Restrictions**

<span id="page-146-0"></span>**[TPS\_STDT\_00204] Default [PrimitiveAttributeTailoring](#page-131-0).[defaultValue-](#page-131-1)**

If attribute [PrimitiveAttributeTailoring](#page-131-0).[defaultValueHandling](#page-131-1) is not explicitly specified for a primitive Attribute then the no default values are applied by

Default value of [PrimitiveAttributeTailoring](#page-131-0).[defaultValueHandling](#page-131-1) is

<span id="page-146-1"></span>**[TPS\_STDT\_00207] Default [ReferenceTailoring](#page-135-1).[unresolvedReferenceRe-](#page-135-3)**

If [ReferenceTailoring](#page-135-1).[unresolvedReferenceRestriction](#page-135-3) or [Referenc](#page-135-1)[eTailoring](#page-135-1).[unresolvedReferenceRestriction](#page-135-3).[severity](#page-106-8) are not defined then the default value of [ReferenceTailoring](#page-135-1).[unresolvedReferenceRestric-](#page-135-3)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

the type of the primitive attribute specifies xml.xsd.pattern

the type of the primitive attribute specifies xml.xsd.maxInclusive

the type of the primitive attribute specifies xml.xsd.maxExclusive

the type of the primitive attribute specifies xml.xsd.minInclusive

the type of the primitive attribute specifies xml.xsd.minExclusive

value of xml.xsd.minInclusive with [intervalType](#page-225-3)=closed

value of xml.xsd.minExclusive with [intervalType](#page-225-3)=open

the type of the primitive attribute specifies xml.xsd.maxLength

the type of the primitive attribute specifies xml.xsd.minLength

value of xml.xsd.maxInclusive with [intervalType](#page-225-3)=closed

value of xml.xsd.maxExclusive with [intervalType](#page-225-3)=open

[pattern](#page-107-2)

[max](#page-107-3)

[min](#page-107-4)

[maxLength](#page-107-5)

[minLength](#page-107-6)

**[Handling](#page-131-1)** d

**[striction](#page-135-3)** d

147 of 250

default.

[severity](#page-106-8) error

noDefault. c*[\(RS\\_STDT\\_00111\)](#page-17-7)*

[tion](#page-135-3).[severity](#page-106-8) is error. c*[\(RS\\_STDT\\_00111\)](#page-17-7)*

<span id="page-147-0"></span>**8.6 Compatibility**

a subset of the data is consumed.

This section describes the meaning of compatibility of Profiles of Data Exchange Points and defines generic rules for evaluating the compatibility of profiles. Compatibility is a measure for the level of interoperability risk. When evaluating the compatibility of a producer's and consumer's profile, a workflow is assumed where both, the producer and consumer, validate an artifact against their individual profiles. A compatibility analysis shall answer the question "What interoperability issues might arise if an Autosar Model passes the producer's validation and is imported on the consumer's side?" Problems can occur, for example, if the consumer's profile is more restrictive than the producer's profile. On the other hand, an issue on the producer side may not necessarily result in a problem on the consumer side, for example, if only

• Note, the compatibility of Profiles of Data Exchange Points does not guarantee the absence of any interoperability issues. This compatibility however

• On the other hand, the incompatibility of Profiles of Data Exchange Points does not necessarily imply the presence of interoperability issues. This

Potential interoperability risks are identified using the following iterative approach. The approach focuses on early identification of incompatibilities with a high risk of producing interoperability issues. The following steps refer to the effective representation of

1. Compare the high level descriptions in [DataExchangePoint](#page-98-0).[longName](#page-226-1), [DataExchangePoint](#page-98-0).[desc](#page-221-2) and [DataExchangePoint](#page-98-0).[introduction](#page-222-0) in order to understand if the Profile of Data Exchange Points actually fit to each other with respect to the intended step in the Autosar Methodology. This is a fully manual step. If the profiles relate to completely different steps in the methodology, then an expert discussion about the methodological integration is

2. Compare the [Baseline](#page-99-0)s according to the rules defined in [\[TPS\\_STDT\\_00183\]](#page-149-4). If the [Baseline](#page-99-0)s are compatible then we can continue with the following steps. Otherwise, special caution is required, since specification items, constraints, meta model elements, etc. might have been added, removed or changed in the [Baseline](#page-99-0)s. Thus, in addition to the descriptions in the following steps, it is required to figure out if the changes between the baselines actually affect the

3. Identify matching [SpecElementReference](#page-102-1) elements. The key for matching of standardized Specification Elements is the relative [shortName](#page-232-0) path that is relative to the [DataExchangePoint](#page-98-0). The key for matching custom Specifi-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

incompatibility however is an indicator for a high interoperability risk.

<span id="page-147-1"></span>**[TPS\_STDT\_00110] Identification of Potential Interoperability Issues** d

is an indicator for a low overall interoperability risk.

compared Profile of Data Exchange Points.

the profiles as specified in [\[TPS\\_STDT\\_00106\]](#page-110-2).

required.

148 of 250

cation Elements is the absolute [shortName](#page-232-0) path of the referenced custom

(a) If there is no matching [SpecElementReference](#page-102-1) in the other profile, then expert discussion is needed. This can for instance happen if profiles with incompatible [Baseline](#page-99-0)s are compared or if custom extensions are used.

4. Identify not relevant elements: Elements that are not relevant ([SpecEle](#page-104-2)[mentScope](#page-104-2).[inScope](#page-104-3)==false) in both profiles result in low risk for interoperability

(a) Compare [SpecificationDocumentScope](#page-117-2).[inScope](#page-104-3) as defined in [\[TPS\\_STDT\\_00128\]](#page-149-2) and [\[TPS\\_STDT\\_00160\]](#page-149-3). Experts should discuss the

(a) Compare [ConcreteClassTailoring](#page-123-0).[inScope](#page-104-3) as defined in [\[TPS\\_STDT\\_00101\]](#page-150-1). Experts should discuss the identified incompatibilities. Suspect [ConcreteClassTailoring](#page-123-0)s are analyzed in the next

(b) Compare [ConcreteClassTailoring](#page-123-0).[validationRoot](#page-124-0)s. Expert dis-

(c) Compare [ClassTailoring](#page-122-0).[multiplicityRestriction](#page-123-4) [\[TPS\\_STDT\\_00210\]](#page-152-2) and [ClassTailoring](#page-122-0).[variationRestriction](#page-123-3)s [\[TPS\\_STDT\\_00201\]](#page-152-0). Experts should discuss the identified incompatibilities. Incompatible restrictions with [severity](#page-106-8)==error in the consumer's profile should be handled first, followed by restrictions with [severity](#page-106-8)==warning

(d) Compare [ClassTailoring](#page-122-0).[classContent](#page-122-5) [\[TPS\\_STDT\\_00135\]](#page-150-2). Two [ClassContentConditional](#page-123-1) match if the [condition](#page-123-2) is equal. Experts should discuss if there is no match in the other profile or if incompatibilities

(e) Compare [ClassContentConditional](#page-123-1).[attributeTailoring](#page-123-6)s [\[TPS\\_STDT\\_00131\]](#page-151-0)[\[TPS\\_STDT\\_00133\]](#page-151-1)[\[TPS\\_STDT\\_00134\]](#page-151-2), [Class-](#page-123-1)[ContentConditional](#page-123-1).[constraintTailoring](#page-123-5)s [\[TPS\\_STDT\\_00209\]](#page-151-4) and [ClassContentConditional](#page-123-1).[sdgTailoring](#page-123-7)s [\[TPS\\_STDT\\_00209\]](#page-151-4). Experts should discuss the identified incompatibilities. Incompatible restrictions with [severity](#page-106-8)==error in the consumer's profile should be handled first, followed by restrictions with [severity](#page-106-8)==warning and restrictions with

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

element.

(b) Otherwise: continue with next steps.

issues and are ignored in further analysis.

identified incompatibilities.

steps.

are identified.

[severity](#page-106-8)==info.

c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

149 of 250

5. Analyze the [SpecificationScope](#page-116-1) (see also section [8.6.2\)](#page-149-1):

6. Analyze [DataFormatTailoring](#page-209-2) (see also section [8.6.3\)](#page-150-0):

cussion is required if the values are not identical.

and restrictions with [severity](#page-106-8)==info.

[2](#page-149-5) and

<span id="page-149-0"></span>**8.6.1 Compatibility of [Baseline](#page-99-0)**

and

c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

<span id="page-149-6"></span>[8.44.](#page-149-6) c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

**producer**

changed between the revisions

150 of 250

**[SpecificationDocu](#page-117-2)[mentScope](#page-117-2).[inScope](#page-104-3) of**

**true** -

<span id="page-149-4"></span>**[TPS\_STDT\_00183] Compatibility of [Baseline](#page-99-0)s** d

<span id="page-149-1"></span>**8.6.2 Compatibility of [SpecificationScope](#page-116-1)**

Baselines are compatible if the following criteria are fulfilled

• [customSdgDef](#page-99-5)s refer to the same set of [SdgDef](#page-238-1)s.

• [standardRevision](#page-99-1)s specify the same revisions of Autosar standards

• [customSpecification](#page-99-4)s refer to the same set of custom [Documentation](#page-210-1)s

Otherwise the [Baseline](#page-99-0)s are not compatible and discussion by engineers is required.

[SpecificationDocumentScope](#page-117-2)s are incompatible if the attribute [inScope](#page-104-3) has different values. Further analysis of the contained [DocumentElementScope](#page-117-1)s is required if the specification is relevant in both profiles ([inScope](#page-104-3)==true). See also table

**false true**

**Table 8.44: Compatibility of [SpecificationDocumentScope](#page-117-2)**

[DocumentElementScope](#page-117-1)s are compatible if the attribute [inScope](#page-104-3) has the same

<span id="page-149-5"></span><sup>2</sup>Different [standardRevision](#page-99-1)s do not automatically result in problems with respect to tool interoperability. Especially, in case the Data Exchange Point relates to parts of the standard that have not

— AUTOSAR CONFIDENTIAL —

**[SpecificationDocumentScope](#page-117-2).[inScope](#page-104-3) of consumer** x = compatible, - = incompatible, ? = suspect

?

contained

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

required => see [\[TPS\\_STDT\\_00160\]](#page-149-3)

suspect, further analysis of

[DocumentElementScope](#page-117-1)s

<span id="page-149-2"></span>**[TPS\_STDT\_00128] Compatibility of [SpecificationDocumentScope](#page-117-2)s** d

**false** x -

<span id="page-149-3"></span>**[TPS\_STDT\_00160] Compatibility of [DocumentElementScope](#page-117-1)s** d

value. Otherwise it is incompatible. See also table [8.45.](#page-150-4) c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

**[DocumentElementScope](#page-117-1).[inScope](#page-104-3) of consumer** x = compatible, - = incompatible

**[ConcreteClassTailoring](#page-123-0).[inScope](#page-104-3) of consumer** x = compatible, - = incompatible, ? = suspect

?

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

Further analysis required

**false true**

**Table 8.45: Compatibility of [DocumentElementScope](#page-117-1)**

[ConcreteClassTailoring](#page-123-0)s are compatible if both the consumer and producer consider the related class as not relevant. (i.e. [ConcreteClassTailoring](#page-123-0).[in-](#page-104-3)[Scope](#page-104-3)==false). They are incompatible if the values of [ConcreteClassTailor](#page-123-0)[ing](#page-123-0).[inScope](#page-104-3) are different. Further analysis is required if both the consumer and producer consider the related class as relevant. (i.e. [ConcreteClassTailoring](#page-123-0).[in-](#page-104-3)

**false true**

**Table 8.46: Compatibility of [ConcreteClassTailoring](#page-123-0)**

Otherwise further analysis is required. See also [\[TPS\\_STDT\\_00131\]](#page-151-0), [\[TPS\\_STDT\\_00133\]](#page-151-1), [\[TPS\\_STDT\\_00134\]](#page-151-2), [\[TPS\\_STDT\\_00209\]](#page-151-4) and

• [multiplicityRestriction](#page-129-1) is incompatible [\[TPS\\_STDT\\_00210\]](#page-152-2) **OR**

— AUTOSAR CONFIDENTIAL —

<span id="page-150-4"></span>**[DocumentElementScope](#page-117-1).[in-](#page-104-3)**

<span id="page-150-0"></span>**8.6.3 Compatibility of [DataFormatTailoring](#page-209-2)**

<span id="page-150-5"></span>[Scope](#page-104-3)=true). See also table [8.46.](#page-150-5) c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

**false** x -

• elements in [attributeTailoring](#page-123-6) do not match **OR**

• elements in [constraintTailoring](#page-123-5) do not match **OR**

<span id="page-150-3"></span>**[TPS\_STDT\_00136] Compatibility of [AttributeTailoring](#page-129-2)** d Two [AttributeTailoring](#page-129-2)s are considered to be incompatible if

<span id="page-150-2"></span>**[TPS\_STDT\_00135] Compatibility of [ClassContentConditional](#page-123-1)** d Two [ClassContentConditional](#page-123-1)s are considered to be incompatible if

**[ConcreteClassTailor-](#page-123-0)**

**true** -

• [condition](#page-123-2) is not equivalent **OR**

[\[TPS\\_STDT\\_00208\]](#page-151-3). c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

151 of 250

• elements in [sdgTailoring](#page-123-7) do not match

**[ing](#page-123-0).[inScope](#page-104-3) of producer**

**false** x **true** - x

<span id="page-150-1"></span>**[TPS\_STDT\_00101] Compatibility of [ConcreteClassTailoring](#page-123-0)s** d

**[Scope](#page-104-3) of producer**

• [variationRestriction](#page-129-3) is incompatible [\[TPS\\_STDT\\_00201\]](#page-152-0)

<span id="page-151-0"></span>**[TPS\_STDT\_00131] Compatibility of [AggregationTailoring](#page-133-1)** d

• if they are incompatible according to [\[TPS\\_STDT\\_00136\]](#page-150-3) **OR**

If no incompatibilities were identified then it is considered as compatible. c

If no incompatibilities were identified then it is considered as compatible. c

Two [SdgTailoring](#page-138-3)s are considered to be compatible if their [sdgClass](#page-138-4) reference

Note: This definition of compatibility does not cover the case, where two [SdgClass](#page-237-1) definitions exist at different locations, but boil down to the equivalent [SdgClass](#page-237-1)es.

An interoperability risk exists if the severity of a constraint in the producer's profile is less than the severity in the consumer's profile. Another interoperability risk exists, if a custom constraint is referenced and the textual description is not identical in the

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-151-2"></span>**[TPS\_STDT\_00134] Compatibility of [PrimitiveAttributeTailoring](#page-131-0)** d

• if they are incompatible according to [\[TPS\\_STDT\\_00136\]](#page-150-3) **OR**

• if [valueRestriction](#page-131-2) [\[TPS\\_STDT\\_00205\]](#page-153-0) is incompatible

<span id="page-151-3"></span>**[TPS\_STDT\_00208] Compatibility of [ConstraintTailoring](#page-137-5)s** d

• if the elements in [typeTailoring](#page-133-2) are incompatible.

<span id="page-151-1"></span>**[TPS\_STDT\_00133] Compatibility of [ReferenceTailoring](#page-135-1)** d

• if the elements in [typeTailoring](#page-135-2) are incompatible **OR**

• if [unresolvedReferenceRestriction](#page-135-3) is incompatible

Two [PrimitiveAttributeTailoring](#page-131-0)s are incompatible

• if [defaultValueHandling](#page-131-1) is not the same **OR**

<span id="page-151-4"></span>**[TPS\_STDT\_00209] Compatibility of [SdgTailoring](#page-138-3)s** d

points to the same [SdgClass](#page-237-1). c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

This is accepted for simplicity of validation.

• if they are incompatible according to [\[TPS\\_STDT\\_00136\]](#page-150-3) **OR**

Two [AggregationTailoring](#page-133-1)s are incompatible

Two [ReferenceTailoring](#page-135-1)s are incompatible

c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

*[\(RS\\_STDT\\_00118\)](#page-18-0)*

*[\(RS\\_STDT\\_00118\)](#page-18-0)*

c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

152 of 250

producer's and consumer's profile. In both cases, expert discussion is needed. c

<span id="page-152-2"></span>**[TPS\_STDT\_00210] Compatibility of [MultiplicityRestrictionWithSever-](#page-108-0)**

[MultiplicityRestrictionWithSeverity](#page-108-0)s are compatible if the range that is specified by [lowerMultiplicity](#page-108-4) and [upperMultiplicity](#page-108-3)/[upperMultiplic](#page-108-5)[ityInfinite](#page-108-5) of the producer is fully covered by the range that is specified by the

> **0..0** x x x - - **0..1** - x x - - **0..\*** - - x - - **1..1** - x x x x **1..\*** - - x - x

> > **Table 8.47: Compatibility of Multiplicity Restrictions**

<span id="page-152-0"></span>**[TPS\_STDT\_00201] Compatibility of [VariationRestrictionWithSever-](#page-108-1)**

When evaluating the compatibility of [VariationRestrictionWithSeverity](#page-108-1)s the [variation](#page-109-2) attribute at the producer's and the consumer's side are compared in a first step. Table [8.48](#page-152-4) illustrates the outcome of this evaluation w.r.t. compatibility. c

**Table 8.48: Compatibility of Variation Restrictions**

<span id="page-152-1"></span>**[TPS\_STDT\_00202] Compatibility of [VariationRestrictionWithSever-](#page-108-1)**

In case the value of [VariationRestrictionWithSeverity](#page-108-1).[variation](#page-109-2) is true at both the producer's and the consumer's side, further evaluation of the [Vari](#page-108-1)[ationRestrictionWithSeverity](#page-108-1).[validBindingTime](#page-109-3) attribute is required. The [validBindingTime](#page-109-3) attributes at the producer's and the consumer's side are considered compatible if the the set of valid binding times of the producer is a subset

— AUTOSAR CONFIDENTIAL —

**Consumer**

**of the Producer false true false** compatible compatible

**Value of [VariationRestrictionWithSeverity](#page-108-1).[variation](#page-109-2) of the**

further evaluation of the

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[VariationRestrictionWith-](#page-108-1)[Severity](#page-108-1).[validBindingTime](#page-109-3) attribute is required. See [\[TPS\\_STDT\\_00202\]](#page-152-1)

**[MultiplicityRestrictionWithSeverity](#page-108-0) of Consumer** x = compatible, - = incompatible

**0..0 0..1 0..\* 1..1 1..\***

<span id="page-152-3"></span>consumer. See also table [8.47.](#page-152-3) c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

*[\(RS\\_STDT\\_00118\)](#page-18-0)*

**[Multiplici](#page-108-0)[tyRestriction-](#page-108-0)[WithSeverity](#page-108-0) of Producer**

**[ity](#page-108-1).[variation](#page-109-2)** d

<span id="page-152-4"></span>*[\(RS\\_STDT\\_00118\)](#page-18-0)*

**Value of [VariationRestric](#page-108-1)[tionWithSeverity](#page-108-1).[variation](#page-109-2)**

**[ity](#page-108-1).[validBindingTime](#page-109-3)** d

153 of 250

**true** incompatible

**[ity](#page-108-0)** d

of the set of valid binding times of the consumer. Otherwise the [validBindingTime](#page-109-3) attributes at the producer's and the consumer's side are considered incompatible. c

The compatibility of [ValueRestrictionWithSeverity](#page-107-0)s is calculated using the fol-

[ValueRestrictionWithSeverity](#page-107-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-107-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-107-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-107-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-107-0) is incompatible. Stop comparison.

<span id="page-153-1"></span>**[TPS\_STDT\_00206] Compatibility of [UnresolvedReferenceRestriction-](#page-247-1)**

For an existing reference attribute, the [UnresolvedReferenceRestrictionWith-](#page-247-1)[Severity](#page-247-1) defines the [severity](#page-106-8), if the given reference path cannot be resolved. An interoperability problem exists if the [UnresolvedReferenceRestriction-](#page-247-1)[WithSeverity](#page-247-1).[severity](#page-106-8) on the producer side is lower than the [Unresolve](#page-247-1)[dReferenceRestrictionWithSeverity](#page-247-1).[severity](#page-106-8) on the consumer side. c

<span id="page-153-2"></span><sup>3</sup>Note that this basically boils down to computing the intersection to the two languages describe by the two regular expressions and checking whether this intersection in equal to the language described by the regular expression at the producer's side. Since this is a rather complex check it is permissible that a validating tool simply performs a string comparison of the two pattern attributes and treats them

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

5. **if** any match to the regular expression defined in the [pattern](#page-107-2) attribute at the producer's side also yields a match to the regular expression defined in the [pat-](#page-107-2)

**then** [pattern](#page-107-2) is compatible. [ValueRestrictionWithSeverity](#page-107-0) is compatible

3. **if** [minLength](#page-107-6) of the producer >= [minLength](#page-107-6) of the consumer **then** [minLength](#page-107-6) is compatible. Continue with next attribute. **else**

4. **if** [maxLength](#page-107-5) of the producer <= [maxLength](#page-107-5) of the consumer **then** [maxLength](#page-107-5) is compatible. Continue with next attribute. **else**

**[TPS\_STDT\_00205] Compatibility of [ValueRestrictionWithSeverity](#page-107-0)** d

1. **if** [min](#page-107-4) of the producer >= [min](#page-107-4) of the consumer **then** [min](#page-107-4) is compatible. Continue with next attribute. **else**

2. **if** [max](#page-107-3) of the producer <= [max](#page-107-3) of the consumer **then** [max](#page-107-3) is compatible. Continue with next attribute. **else**

[tern](#page-107-2) attribute at the consumer's side[3](#page-153-2)

<span id="page-153-0"></span>*[\(RS\\_STDT\\_00118\)](#page-18-0)*

lowing algorithm:

**else**

c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

**[WithSeverity](#page-247-1)** d

*[\(RS\\_STDT\\_00118\)](#page-18-0)*

154 of 250

as incompatible if the two strings are not equal

Note: Unresolved references may happen by mistake or intentionally. For example, unresolved references may be tolerated by the consumer, if the data is not needed for

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

the intended methodology step.

155 of 250

<span id="page-155-0"></span>**A Example Profiles of Data Exchange Points**

**<STANDARD-REVISION>CP R4**.2.2**</STANDARD-REVISION>**

**<CUSTOM-SPECIFICATION-REF DEST=**"DOCUMENTATION"**>**

**<CUSTOM-SPECIFICATION-REF DEST=**"DOCUMENTATION"**>**

**CustomSpecificationOfOS</CUSTOM-SPECIFICATION-REF>**

**CustomDataFormatExtensions</CUSTOM-SPECIFICATION-REF>**

**<SHORT-NAME>ECU\_System\_Description</SHORT-NAME>**

**<L-2 L=**"EN"**>Reference to STANDARDIZED deliverable via**

**<ALTERNATIVE-NAME>ECU System Description</ALTERNATIVE-NAME>**

— AUTOSAR CONFIDENTIAL —

**alternativeName**. **The name of the deliverable contains spaces and thus it is required to use the alternativeName<**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<CUSTOM-SDG-DEF-REF DEST=**"SDG-DEF"**>SafetyExtensionSdgDef</CUSTOM-SDG-**

**<L-2 L=**"EN"**>Reference to STANDARDIZED element via shortName</**

Example [A.1](#page-155-2) shows examples of references to standardized and custom specification

**Listing A.1: Referencing Specification Elements**

**<SHORT-NAME>ExampleDataExchangePointWithCustomExtensions</SHORT-NAME>**

<span id="page-155-1"></span>**A.1 Referencing Specification Elements**

<span id="page-155-2"></span>elements.

**<DATA-EXCHANGE-POINT>**

**<REFERENCED-BASELINE>**

**<STANDARD-REVISIONS>**

**</STANDARD-REVISIONS>**

**DEF-REF> </CUSTOM-SDG-DEF-REFS> </REFERENCED-BASELINE> <SPECIFICATION-SCOPE>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

156 of 250

**<CUSTOM-SPECIFICATION-REFS>**

**</CUSTOM-SPECIFICATION-REFS> <CUSTOM-SDG-DEF-REFS>**

**<SPECIFICATION-DOCUMENT-SCOPES> <SPECIFICATION-DOCUMENT-SCOPE>**

> **<IN-SCOPE>true</IN-SCOPE> <DOCUMENT-ELEMENT-SCOPES> <DOCUMENT-ELEMENT-SCOPE>**

> > **L-2>**

**/L-2>**

**<SHORT-NAME>Methodology</SHORT-NAME>**

**<IN-SCOPE>true</IN-SCOPE> </DOCUMENT-ELEMENT-SCOPE> <DOCUMENT-ELEMENT-SCOPE>**

**<IN-SCOPE>true</IN-SCOPE> </DOCUMENT-ELEMENT-SCOPE> </DOCUMENT-ELEMENT-SCOPES> </SPECIFICATION-DOCUMENT-SCOPE>**

**<SHORT-NAME>Topology</SHORT-NAME>**

**<SPECIFICATION-DOCUMENT-SCOPE>**

**specification</L-2>**

**shortName</L-2>**

**<IN-SCOPE>true</IN-SCOPE> </DOCUMENT-ELEMENT-SCOPE> </DOCUMENT-ELEMENT-SCOPES> </SPECIFICATION-DOCUMENT-SCOPE> <SPECIFICATION-DOCUMENT-SCOPE>**

**<SHORT-NAME>SRS\_Os\_11005</SHORT-NAME>**

**<SHORT-NAME>CustomSpecificationOfOsScope</SHORT-NAME>**

**CustomSpecificationOfOS</CUSTOM-DOCUMENTATION-REF>**

**<SHORT-NAME>Custom\_SRS\_Os\_00001\_Scope</SHORT-NAME>**

**<CUSTOM-DOCUMENT-ELEMENT-REF DEST=**"STRUCTURED-REQ"**> CustomSpecificationOfOS**/**FunctionalExtensions**/ **Custom\_SRS\_Os\_00001</CUSTOM-DOCUMENT-ELEMENT-REF>**

**<ALTERNATIVE-NAME>Software Component Template</ALTERNATIVE-NAME>**

— AUTOSAR CONFIDENTIAL —

**<L-2 L=**"EN"**>Reference to STANDARDIZED specItem via shortName<**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<SHORT-NAME>Software\_Component\_Template</SHORT-NAME>**

**<SHORT-NAME>TPS\_SWCT\_01251</SHORT-NAME>**

**<L-2 L=**"EN"**>Reference to CUSTOM requirement via shortName**

**<CUSTOM-DOCUMENTATION-REF DEST=**"DOCUMENTATION"**>**

**<IN-SCOPE>true</IN-SCOPE> <DOCUMENT-ELEMENT-SCOPES> <DOCUMENT-ELEMENT-SCOPE>**

**<IN-SCOPE>true</IN-SCOPE>**

**<DOCUMENT-ELEMENT-SCOPES> <DOCUMENT-ELEMENT-SCOPE>**

**path</L-2>**

**</DOCUMENT-ELEMENT-SCOPE> </DOCUMENT-ELEMENT-SCOPES> </SPECIFICATION-DOCUMENT-SCOPE> <SPECIFICATION-DOCUMENT-SCOPE>**

**<DOCUMENT-ELEMENT-SCOPES> <DOCUMENT-ELEMENT-SCOPE>**

**/L-2>**

**<IN-SCOPE>true</IN-SCOPE> </DOCUMENT-ELEMENT-SCOPE> </DOCUMENT-ELEMENT-SCOPES> </SPECIFICATION-DOCUMENT-SCOPE> </SPECIFICATION-DOCUMENT-SCOPES>**

**<IN-SCOPE>true</IN-SCOPE>**

**<DESC>**

**</DESC>**

**NAME>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**</SPECIFICATION-SCOPE>**

157 of 250

**<SHORT-NAME>Specification\_of\_Operating\_System</SHORT-NAME>**

**<L-2 L=**"EN"**>Reference to STANDARDIZED Specification via alternative name that represents the title of the**

**<ALTERNATIVE-NAME>Specification of Operating System</ALTERNATIVE-**

**<L-2 L=**"EN"**>Reference to STANDARDIZED requirement via**

**<DATA-FORMAT-TAILORING> <CLASS-TAILORINGS>**

**<CONCRETE-CLASS-TAILORING>**

**<CLASS-CONTENTS>**

**</CLASS-CONTENTS>**

**</CLASS-TAILORINGS> <CONSTRAINT-TAILORINGS> <CONSTRAINT-TAILORING>**

**-2>**

**-2>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**</DATA-EXCHANGE-POINT>**

**<DOCUMENTATION-CONTENT>**

**<STRUCTURED-REQ>**

**<DESCRIPTION>**

**</DESCRIPTION> <RATIONALE>**

**<P>**

**</P>**

**<DOCUMENTATION>**

**<CHAPTER>**

158 of 250

**</CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE>**

**<IN-SCOPE>true</IN-SCOPE> <SEVERITY>ERROR</SEVERITY>**

**</CONSTRAINT-TAILORING> <CONSTRAINT-TAILORING>**

**</CONSTRAINT-TAILORING> </CONSTRAINT-TAILORINGS> </DATA-FORMAT-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE>**

**<SDG-TAILORINGS> <SDG-TAILORING>**

**</SDG-TAILORING> </SDG-TAILORINGS>**

**</CLASS-CONTENT-CONDITIONAL>**

**<SHORT-NAME>constr\_2508</SHORT-NAME>**

**<SHORT-NAME>CustomSpecificationOfOS</SHORT-NAME>**

**<SHORT-NAME>FunctionalExtensions</SHORT-NAME>**

**<SHORT-NAME>Custom\_SRS\_Os\_00001</SHORT-NAME>**

**<CLASS-CONTENT-CONDITIONAL>**

**<SHORT-NAME>StructuredReq</SHORT-NAME>**

**<SHORT-NAME>Invariant</SHORT-NAME>**

**<SEVERITY>WARNING</SEVERITY>**

**<SHORT-NAME>SafetyExtension</SHORT-NAME>**

**SafetyRequirement</SDG-CLASS-REF>**

**<SHORT-NAME>CUSTOM\_constr\_0001Tailoring</SHORT-NAME>**

**<SDG-CLASS-REF DEST=**"SDG-CLASS"**>SafetyExtensionSdgDef**/

**<L-2 L=**"EN"**>Reference to STANDARDIZED constraint via shortName</L**

**<L-2 L=**"EN"**>Reference to CUSTOM constraint via shortName path</L**

**<CONSTRAINT-REF DEST=**"TRACEABLE-TEXT"**>CustomDataFormatExtensions**/ **CustomConstraints**/**CUSTOM\_constr\_0001</CONSTRAINT-REF>**

**<L-1 L=**"EN"**>The description of the custom requirement</L-1>**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

— AUTOSAR CONFIDENTIAL —

**<L-1 L=**"EN"**>The rationale of the custom requirement</L-1>**

**<P>**

**</P> </RATIONALE> </STRUCTURED-REQ>**

**</DOCUMENTATION-CONTENT>**

**<DOCUMENTATION-CONTENT>**

**</DOCUMENTATION-CONTENT>**

**<SHORT-NAME>CustomDataFormatExtensions</SHORT-NAME>**

**<SHORT-NAME>CustomConstraints</SHORT-NAME>**

**<CATEGORY>CONSTRAINT\_ITEM</CATEGORY>**

**<SHORT-NAME>SafetyExtensionSdgDef</SHORT-NAME>**

**<L-2 L=**"EN"**>Sdgs used for safety extensions</L-2>**

**<SHORT-NAME>SafetyRequirement</SHORT-NAME>**

**<L-2 L=**"EN"**>**[**TPS\_SAFEX\_00104**] **Status attribute</L-2>**

**<EXTENDS-META-CLASS>StructuredReq</EXTENDS-META-CLASS>**

|**B**(**C**)|**B**(**D**)|**C**(**C**)|**C**(**D**)|**D**(**D**)**</PATTERN>**

**<L-2 L=**"EN"**>**[**TPS\_SAFEX\_00201**] **ASIL attribute of safety**

**<L-2 L=**"EN"**>**[**TPS\_SAFEX\_00104**] **Status attribute</L-2>**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<PATTERN>QM**|**A**|**B**|**C**|**D**|**QM**(**A**)|**QM**(**B**)|**QM**(**C**)|**QM**(**D**)|**A**(**B**)|**A**\(**C**\)|**A**(**D**)|**B**(**B**)

**<SHORT-NAME>CUSTOM\_constr\_0001</SHORT-NAME>**

**<L-1 L=**"EN"**>Description of the custom constraint</L-1>**

**</CHAPTER>**

**</DOCUMENTATION> <DOCUMENTATION>**

**<CHAPTER>**

**<TRACE>**

**<P>**

**</P> </TRACE> </CHAPTER>**

**</DOCUMENTATION>**

**<SDG-CLASSES> <SDG-CLASS>**

**<DESC>**

**</DESC>**

**<GID>SAFEX</GID>**

**<SDG-PRIMITIVE-ATTRIBUTE>**

**</SDG-PRIMITIVE-ATTRIBUTE> <SDG-PRIMITIVE-ATTRIBUTE>**

**<SHORT-NAME>asil</SHORT-NAME>**

**requirements</L-2>**

**<SHORT-NAME>status</SHORT-NAME>**

**<ATTRIBUTES>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**</ATTRIBUTES> </SDG-CLASS>**

159 of 250

**<GID>ASIL</GID>**

**<GID>STATUS</GID> </SDG-PRIMITIVE-ATTRIBUTE>**

**<SDG-DEF>**

**<DESC>**

**</DESC>**

<span id="page-159-0"></span>**A.2 Class Tailoring With MultiplicityRestrictions and ValueRe-**

• Requires exactly one instance of the meta class System in the complete model.

• This instance of System is a validationRoot element for determining the set of

• The value of the attribute category of that System shall be

• The number of elements that are referenced by System.fibexElement is re-

• Exactly one instance of EcuInstance shall be referenced in the role Sys-

• Exactly one instance of CanCluster shall be referenced in the role Sys-

<span id="page-159-1"></span>**Listing A.2: Example of Class Tailoring With MultiplicityRestrictions and ValueRestric-**

**<L-2 L=**"EN"**>The model must contain exactly one instance**.**</L-2>**

**<L-2 L=**"EN"**>The category shall be set to ECU\_SYSTEM\_DESCRIPTION</L**

**strictions**

reachable elements.

stricted to 100.

**tion**

**<DESC>**

**</DESC>**

tem.fibexElement

tem.fibexElement

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS>**

**<CLASS-CONTENTS>**

**<DESC>**

**</DESC>**

160 of 250

**-2>**

**<SHORT-NAME>System</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>Invariant</SHORT-NAME>**

**<PRIMITIVE-ATTRIBUTE-TAILORING>**

**</MULTIPLICITY-RESTRICTION>**

**<SEVERITY>ERROR</SEVERITY>**

**</PRIMITIVE-ATTRIBUTE-TAILORING>**

**<VALUE-RESTRICTION>**

**</VALUE-RESTRICTION>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**<SHORT-NAME>category</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<PATTERN>ECU\_SYSTEM\_DESCRIPTION</PATTERN>**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

Example [A.2](#page-159-1) specifies a [ClassTailoring](#page-122-0) that

"ECU\_SYSTEM\_DESCRIPTION"

**<REFERENCE-TAILORING>**

**<L-2 L=**"EN"**>**

**<TYPE-TAILORINGS>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**</TYPE-TAILORINGS>**

**</REFERENCE-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<VALIDATION-ROOT>true</VALIDATION-ROOT>**

**</CLASS-CONTENTS>**

161 of 250

**</CONCRETE-CLASS-TAILORING>**

**<DESC>**

**</L-2> </DESC>**

**<SHORT-NAME>fibexElement</SHORT-NAME>**

**and at most** 100 **elements**.

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> </CONCRETE-CLASS-TAILORING> <CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> </CONCRETE-CLASS-TAILORING>**

**<UNRESOLVED-REFERENCE-RESTRICTION> <SEVERITY>ERROR</SEVERITY> </UNRESOLVED-REFERENCE-RESTRICTION>**

**<SHORT-NAME>CanCluster</SHORT-NAME>**

**This reference is a collection of all elements that belong to the System**. **We expect at least one element**

**<L-2 L=**"EN"**>exactly one ECU instance is required</L-2>**

**<L-2 L=**"EN"**>exactly one CanCluster is required</L-2>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**100**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>ECUInstance</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-161-0"></span>**A.3 Class Tailoring With Global and Local MultiplicityRestrictions**

• PPortPrototypes and RPortPrototypes are in scope an may be used without restrictions with respect to the multiplicity. Any exception from this rule has to

• In the context of an ParameterSwComponentType an additional restriction ap-

plies which disallows the usage of RPortPrototypes in the role port.

<span id="page-161-1"></span>**Listing A.3: Example of Class Tailoring With Global and Local MultiplicityRestrictions**

**<L-2 L=**"EN"**>No restriction with respect to multiplicity of**

**<UPPER-MULTIPLICITY-INFINITE>true</UPPER-MULTIPLICITY-INFINITE>**

**<L-2 L=**"EN"**>No PRPortPrototypes are allowed in the set of**

**<L-2 L=**"EN"**>No restriction with respect to multiplicity of**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

Example [A.3](#page-161-1) specifies [ClassTailoring](#page-122-0)s that express the following semantics:

be defined explicitly by adding further multiplicity restrictions.

• PRPortPrototypes are not allowed.

**<SHORT-NAME>MyExchangePoint</SHORT-NAME>**

**<SHORT-NAME>PPortPrototype</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**0**</UPPER-MULTIPLICITY>**

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

**<SHORT-NAME>RPortPrototype</SHORT-NAME>**

**RPortPrototypes</L-2>**

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

**<SHORT-NAME>PRPortPrototype</SHORT-NAME>**

**reachable elements</L-2>**

**PPortPrototypes</L-2>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>INFO</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING> <CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING> <CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE>**

**<DATA-EXCHANGE-POINT>**

**<!-- -->**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

162 of 250

**<DATA-FORMAT-TAILORING> <CLASS-TAILORINGS>**

**<!-- -->**

**<MULTIPLICITY-RESTRICTION> <SEVERITY>INFO</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING> <CONCRETE-CLASS-TAILORING>**

**ParameterSwComponentTypes**.

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>INFO</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<DESC>**

**</DESC>**

**<!--**

**--> <!--**

**-->**

163 of 250

**<DESC>**

**<L-2 L=**"EN"**>**

**<CLASS-CONTENTS>**

**<DESC>**

**</DESC>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>ParameterSwComponentType</SHORT-NAME>**

**only PPortPrototypes are allowed**. (**constr\_1092**)**</L-2>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>invariant</SHORT-NAME>**

**<SHORT-NAME>port</SHORT-NAME>**

**PortPrototypes</L-2>**

**<MULTIPLICITY-RESTRICTION> <SEVERITY>INFO</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CONCRETE-CLASS-TAILORING>**

**INFINITE>**

**<TYPE-TAILORINGS>**

**No restriction with respect to the number of used**

**In the context of the ParameterSwComponentType**

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

**<UPPER-MULTIPLICITY-INFINITE>true</UPPER-MULTIPLICITY-INFINITE>**

**<UPPER-MULTIPLICITY-INFINITE>true</UPPER-MULTIPLICITY-INFINITE>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<L-2 L=**"EN"**>No restriction with respect to the number of**

**<UPPER-MULTIPLICITY-INFINITE>true</UPPER-MULTIPLICITY-**

**No additional restriction for PRPortPrototypes: Globally defined ClassTailoring applies which does not allow the use of PRPortPrototypes**

**in the context of all references and aggregations**

**<L-2 L=**"EN"**>No RPortPrototypes are allowed at**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**No additional restriction for PPortPrototypes: Globally defined ClassTailoring applies which allows for unrestricted number of PPortPrototypes in the context of all references and aggregations**

**<SHORT-NAME>RPortPrototype</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**ParameterSwComponentTypes</L-2>**

**</DESC>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<VALIDATION-ROOT>true</VALIDATION-ROOT>**

<span id="page-163-0"></span>**A.4 Class Tailoring That Depends On the Using Role**

**<SHORT-NAME>SwcInternalBehavior</SHORT-NAME>**

**<SHORT-NAME>Invariant</SHORT-NAME>**

**<IN-SCOPE>true</IN-SCOPE>**

**<CLASS-CONTENTS>**

**<CONCRETE-CLASS-TAILORING>**

**<DESC>**

**<IN-SCOPE>true</IN-SCOPE>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

• The initValue of a VariableDataPrototype is optional if the Variable-DataPrototype is used in the roles implicitInterRunnableVariable or

• The initValue of a VariableDataPrototype shall not exist if the VariableDataPrototype is used in the role dataElement of a Sender-

**Listing A.4: Example of Class Tailoring That Depends On the Using Role**

**<SHORT-NAME>explicitInterRunnableVariable</SHORT-NAME>**

**<SHORT-NAME>VariableDataPrototype</SHORT-NAME>**

**<SHORT-NAME>initValue</SHORT-NAME>**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>Invariant</SHORT-NAME>**

implicitInterRunnableVariable of a SwcInternalBehavior.

**</CLASS-CONTENTS>**

**</CLASS-TAILORINGS> </DATA-FORMAT-TAILORING>**

**</DATA-EXCHANGE-POINT>**

Example [A.4](#page-163-1) specifies:

ReceiverInterface.

<span id="page-163-1"></span>**<CONCRETE-CLASS-TAILORING>**

**<CLASS-CONTENTS>**

164 of 250

**<IN-SCOPE>true</IN-SCOPE>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<TYPE-TAILORINGS>**

**</CONCRETE-CLASS-TAILORING>**

**<MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> </CONCRETE-CLASS-TAILORING>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**0**</UPPER-MULTIPLICITY>**

**<L-2 L=**"EN"**>**[**TPS\_SWCT\_01268**] **Definition of**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**ParameterDataPrototype</L-2>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

**<SHORT-NAME>implicitInterRunnableVariable</SHORT-NAME>**

**<SHORT-NAME>VariableDataPrototype</SHORT-NAME>**

**<SHORT-NAME>initValue</SHORT-NAME>**

**ParameterDataPrototype</L-2>**

**<L-2 L=**"EN"**>**[**TPS\_SWCT\_01268**] **Definition of**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**initValue for a VariableDataPrototype or a**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<SHORT-NAME>Invariant</SHORT-NAME>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

— AUTOSAR CONFIDENTIAL —

**</AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**</AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**</DESC>**

**</CLASS-CONTENTS>**

**<IN-SCOPE>true</IN-SCOPE>**

**<CLASS-CONTENTS>**

**<CONCRETE-CLASS-TAILORING>**

**<DESC>**

**</DESC>**

**</CLASS-CONTENTS>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**</CLASS-CONTENTS>**

165 of 250

**</CONCRETE-CLASS-TAILORING> <CONCRETE-CLASS-TAILORING>**

**</CONCRETE-CLASS-TAILORING>**

**<SHORT-NAME>SenderReceiverInterface</SHORT-NAME>**

**<IN-SCOPE>true</IN-SCOPE>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> <AGGREGATION-TAILORING>**

**<TYPE-TAILORINGS>**

**</CONCRETE-CLASS-TAILORING>**

**initValue for a VariableDataPrototype or a**

**<IN-SCOPE>true</IN-SCOPE>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<TYPE-TAILORINGS>**

**<SHORT-NAME>Invariant</SHORT-NAME>**

**<IN-SCOPE>true</IN-SCOPE>**

**<CLASS-CONTENTS>**

**<CONCRETE-CLASS-TAILORING>**

**<DESC>**

**</DESC>**

**</CLASS-CONTENTS>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

<span id="page-165-1"></span>category for ImplementationDataType" in the [\[1\]](#page-8-0).

**<SHORT-NAME>ImplementationDataType</SHORT-NAME>**

**</CLASS-CONTENTS>**

**</CONCRETE-CLASS-TAILORING>**

**<CONCRETE-CLASS-TAILORING>**

**<DESC>**

166 of 250

**</CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<SHORT-NAME>dataElement</SHORT-NAME>**

**<SHORT-NAME>VariableDataPrototype</SHORT-NAME>**

**<SHORT-NAME>initValue</SHORT-NAME>**

**<L-2 L=**"EN"**>**[**TPS\_SWCT\_01269**] **In PortInterfaces**, **initial values defined for DataPrototypes are**

**<UPPER-MULTIPLICITY>**0**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>Invariant</SHORT-NAME>**

**ignored</L-2>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION>**

**</MULTIPLICITY-RESTRICTION>**

<span id="page-165-0"></span>**A.5 Class Tailoring That Depends On the Value of an Attribute**

Example [A.5](#page-165-1) specifies a [ClassTailoring](#page-122-0) that specifies the content model of an instance of SwDataDefProps if it attached to an ImplementationDataType with category VALUE or DATA\_REFERENCE as described in table "Allowed Attributes vs.

**Listing A.5: Example of Class Tailoring That Depends On the Value of an Attribute**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**</AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<CLASS-CONTENTS>**

**<L-2 L=**"EN"**>Example that demonstates how to express complex**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**to ImplementationDataTypes**.**</L-2>**

**<SHORT-NAME>Invariant</SHORT-NAME>**

**<PRIMITIVE-ATTRIBUTE-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION>**

**</MULTIPLICITY-RESTRICTION>**

**</PRIMITIVE-ATTRIBUTE-TAILORING>**

**<PRIMITIVE-ATTRIBUTE-CONDITION> <PATTERN>VALUE</PATTERN>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CLASS-CONTENTS>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS>**

**NAME>**

**category</ATTRIBUTE-REF> </PRIMITIVE-ATTRIBUTE-CONDITION>**

**<SHORT-NAME>swDataDefProps</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>SwDataDefProps</SHORT-NAME>**

**<SHORT-NAME>Invariant</SHORT-NAME>**

**<PRIMITIVE-ATTRIBUTE-TAILORING>**

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>additionalNativeTypeQualifier</SHORT-**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<VALUE-RESTRICTION>**

**</VALUE-RESTRICTION>**

**<SHORT-NAME>VALUE</SHORT-NAME>**

**</ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL> <CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<TYPE-TAILORINGS>**

**<CONDITION>**

**</CONDITION>**

167 of 250

**<SHORT-NAME>category</SHORT-NAME>**

**</DESC>**

**<IN-SCOPE>true</IN-SCOPE>**

**<DESC>**

**</DESC>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS>**

**<CLASS-CONTENTS>**

**constraints as defined in** [**constr\_1009**] **SwDataDefProps applicable**

**<L-2 L=**"EN"**>**[**TPS\_SWCT\_01251**] **Limited set of values for**

**<DEFAULT-VALUE-HANDLING>NO**-**DEFAULT</DEFAULT-VALUE-HANDLING>**

**<PATTERN>VALUE**|**DATA\_REFERENCE**|**FUNCTION\_REFERENCE**| **TYPE\_REFERENCE**|**STRUCTURE**|**UNION**|**ARRAY</PATTERN>**

**<ATTRIBUTE-REF DEST=**"PRIMITIVE-ATTRIBUTE-TAILORING"**>**

**ExampleClassTailoring**/**ImplementationDataType**/**Invariant**/

**category are applicable for ImplementationDataType**.**</L-2>**

**<IN-SCOPE>true</IN-SCOPE> </PRIMITIVE-ATTRIBUTE-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> </AGGREGATION-TAILORING> <REFERENCE-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<IN-SCOPE>true</IN-SCOPE>**

**<IN-SCOPE>true</IN-SCOPE>**

**<IN-SCOPE>true</IN-SCOPE> </PRIMITIVE-ATTRIBUTE-TAILORING>**

**<IN-SCOPE>false</IN-SCOPE>**

**<IN-SCOPE>true</IN-SCOPE> </AGGREGATION-TAILORING>**

**<ATTRIBUTE-REF DEST=**"PRIMITIVE-ATTRIBUTE-TAILORING"**>**

— AUTOSAR CONFIDENTIAL —

**ExampleClassTailoring**/**ImplementationDataType**/**Invariant**/

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<PRIMITIVE-ATTRIBUTE-TAILORING>**

**</REFERENCE-TAILORING> <REFERENCE-TAILORING>**

**</REFERENCE-TAILORING> <REFERENCE-TAILORING>**

**</REFERENCE-TAILORING>**

**<REFERENCE-TAILORING>**

**</REFERENCE-TAILORING> <AGGREGATION-TAILORING>**

**</ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<!-- ... -->**

**</CONCRETE-CLASS-TAILORING>**

**<SHORT-NAME>DATA\_REFERENCE</SHORT-NAME>**

**<PATTERN>DATA\_REFERENCE</PATTERN>**

**category</ATTRIBUTE-REF> </PRIMITIVE-ATTRIBUTE-CONDITION>**

**<SHORT-NAME>swDataDefProps</SHORT-NAME>**

**<PRIMITIVE-ATTRIBUTE-CONDITION>**

**</CLASS-CONTENTS>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL> <CLASS-CONTENT-CONDITIONAL>**

**<CONDITION>**

**</CONDITION>**

168 of 250

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<SHORT-NAME>annotation</SHORT-NAME>**

**<SHORT-NAME>baseType</SHORT-NAME>**

**<SHORT-NAME>compuMethod</SHORT-NAME>**

**<SHORT-NAME>dataConstr</SHORT-NAME>**

**<SHORT-NAME>displayFormat</SHORT-NAME>**

**<SHORT-NAME>invalidValue</SHORT-NAME>**

**<SHORT-NAME>implementationDataType</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<AGGREGATION-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CLASS-CONTENTS>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS>**

**NAME>**

**<TYPE-TAILORINGS>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>SwDataDefProps</SHORT-NAME>**

**<SHORT-NAME>Invariant</SHORT-NAME>**

**<PRIMITIVE-ATTRIBUTE-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> </PRIMITIVE-ATTRIBUTE-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> </AGGREGATION-TAILORING> <REFERENCE-TAILORING>**

**<IN-SCOPE>false</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<IN-SCOPE>false</IN-SCOPE>**

**<IN-SCOPE>false</IN-SCOPE>**

**<PRIMITIVE-ATTRIBUTE-TAILORING>**

**<IN-SCOPE>false</IN-SCOPE> </PRIMITIVE-ATTRIBUTE-TAILORING>**

**<IN-SCOPE>false</IN-SCOPE>**

**<IN-SCOPE>false</IN-SCOPE>**

— AUTOSAR CONFIDENTIAL —

**</REFERENCE-TAILORING> <REFERENCE-TAILORING>**

**</REFERENCE-TAILORING> <REFERENCE-TAILORING>**

**</REFERENCE-TAILORING>**

**<REFERENCE-TAILORING>**

**</REFERENCE-TAILORING> <AGGREGATION-TAILORING>**

**</AGGREGATION-TAILORING>**

**</ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<!-- ... -->**

**</CONCRETE-CLASS-TAILORING>**

**</CLASS-CONTENTS>**

**</TYPE-TAILORINGS>**

169 of 250

**<SHORT-NAME>annotation</SHORT-NAME>**

**<SHORT-NAME>baseType</SHORT-NAME>**

**<SHORT-NAME>compuMethod</SHORT-NAME>**

**<SHORT-NAME>dataConstr</SHORT-NAME>**

**<SHORT-NAME>displayFormat</SHORT-NAME>**

**<SHORT-NAME>invalidValue</SHORT-NAME>**

**<SHORT-NAME>implementationDataType</SHORT-NAME>**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<AGGREGATION-TAILORING>**

**<SHORT-NAME>additionalNativeTypeQualifier</SHORT-**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**</AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

<span id="page-169-1"></span>is mandatory and its value shall be bigger than 1.

**<SHORT-NAME>NvBlockDescriptor</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>romBlock</SHORT-NAME>**

**<SHORT-NAME>Invariant</SHORT-NAME>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<SHORT-NAME>UsingRomBlock</SHORT-NAME>**

**</AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL> <CLASS-CONTENT-CONDITIONAL>**

**<AGGREGATION-CONDITION>**

<span id="page-169-0"></span>**A.6 Class Tailoring That Depends on Existence of Attribute**

Example [A.6](#page-169-1) specifies a [ClassTailoring](#page-122-0) that specifies the content model of a class that depends on the existence of an attribute: If there exists an NvBlockDescriptor.romBlock then NvBlockDescriptor.nvBlockNeeds.nRomBlocks

**Listing A.6: Example of Class Tailoring That Depends on Existence of Attribute**

**<L-2 L=**"EN"**>The input may contain a** 'NvBlockDescriptor'.**</L-2>**

**<UPPER-MULTIPLICITY-INFINITE>true</UPPER-MULTIPLICITY-INFINITE>**

**<L-2 L=**"EN"**>The input may contain a** 'romBlock'.**</L-2>**

**<L-2 L=**"EN"**>Content that is required if romBlock is defined</L-2>**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

— AUTOSAR CONFIDENTIAL —

**</CLASS-CONTENTS>**

**</CONCRETE-CLASS-TAILORING>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>INFO</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<DESC>**

**</DESC>**

**<CLASS-CONTENTS>**

**<DESC>**

**</DESC> <CONDITION>**

170 of 250

**<DESC>**

**</DESC>**

**<AGGREGATION-REF DEST=**"AGGREGATION-TAILORING"**>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>NvBlockNeeds</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>Invariant</SHORT-NAME>**

**<PRIMITIVE-ATTRIBUTE-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</PRIMITIVE-ATTRIBUTE-TAILORING>**

— AUTOSAR CONFIDENTIAL —

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

**<VALUE-RESTRICTION>**

**</VALUE-RESTRICTION>**

**</ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**</CLASS-CONTENTS>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

171 of 250

**</CONCRETE-CLASS-TAILORING>**

**<SHORT-NAME>nRomBlocks</SHORT-NAME>**

**<L-2 L=**"EN"**>**'nRomBlocks' **must be present and and greater than** 0 **in case the enclosing NvBlockDescriptor has a romBlock**.**</L-2>**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<MIN INTERVAL-TYPE=**"CLOSED"**>**1**</MIN>**

**<SHORT-NAME>nvBlockNeeds</SHORT-NAME>**

**AGGREGATION-REF> </AGGREGATION-CONDITION>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CLASS-CONTENTS>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS>**

**<DESC>**

**</DESC>**

**<TYPE-TAILORINGS>**

**</CONDITION>**

**<DESC>**

**</DESC>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**ExampleClassTailoring**/**NvBlockDescriptor**/**Invariant**/**romBlock</**

**<L-2 L=**"EN"**>The input may contain** 'nvBlockNeeds'.**</L-2>**

**</CLASS-CONTENTS>**

172 of 250

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**</CONCRETE-CLASS-TAILORING>**

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[25\]](#page-9-7)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

— AUTOSAR CONFIDENTIAL —

ates different views (class tables, list of constraints, diagrams, XML Schema etc.)

model represents aspects suitable to the intended use according to the

Strictly speaking, this is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is representable

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

The AUTOSAR XML description can consist of several files. Each individual file represents an AUTOSAR partial model and shall validate successfully against the

scribing AUTOSAR systems. The AUTOSAR meta-model is an UML representation of the AUTOSAR templates. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes, UML tags and OCL expressions (object constraint language) are used for defining specific semantics

converting information from other AUTOSAR XML files. Example: ECU Flattener

could say that the parameter values are Instances of the definitions. But in the meta model hierarchy of AUTOSAR, definitions are also instances of the meta model and therefore considered as a description. Examples for AUTOSAR definitions are: EcucParameterDef, PostBuildVariantCriterion, SwSys-

AUTOSAR tasks in the methodology. Depending on the supported tasks, an AUTOSAR tool can act as an authoring tool, a converter tool, a processor tool or

At a high level, an artifact is represented as a single conceptual file.

as a combination of those (see separate definitions).

XML Descriptions. Example: System Description Editor.

<span id="page-172-0"></span>**B Glossary**

temconst.

AUTOSAR XML schema.

on the AUTOSAR meta-model.

according to the AUTOSAR meta-model.

AUTOSAR methodology.

and constraints.

173 of 250

**AUTOSAR Partial Model** In AUTOSAR, the possible partitioning of models is marked

**AUTOSAR Processor Tool** An AUTOSAR Tool used to create non-AUTOSAR files by processing information from AUTOSAR XML files. Example: RTE Generator

**AUTOSAR Specification Element** An AUTOSAR Specification Element is a named

**AUTOSAR Template** The term "Template" is used in AUTOSAR to describe the for-

**AUTOSAR Validation Tool** A specialized AUTOSAR Tool which is able to check an

**AUTOSAR XML Schema** This is a W3C XML schema that defines the language for

**Blueprint** This is a model from which other models can be derived by copy and re-

**Life Cycle** Life Cycle is the course of development/evolutionary stages of a model

**Meta-Model** This defines the building blocks of a model. In that sense, a Meta-Model

**Meta-Data** This includes pertinent information about data, including information about

**Model** A Model is an simplified representation of reality. The model represents the

**Partial Model** This is a part of a model which is intended to be persisted in one par-

**Pattern in GST** : This is an approach to simplify the definition of the meta model by ap-

— AUTOSAR CONFIDENTIAL —

plying a model transformation. This transformation creates an enhanced model

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

exchanging AUTOSAR models. This Schema is derived from the AUTOSAR meta-model. The AUTOSAR XML Schema defines the AUTOSAR data exchange

finement. Note that in contrast to meta model resp. types, this process is *not* an

element that is part of an AUTOSAR specification. Examples: requirement, constraint, specification item, class or attribute in the meta model, methodology, de-

mat different kinds of descriptions. The term template comes from the idea, that AUTOSAR defines a kind of form which shall be filled out in order to describe a

fulfill all semantic constraints applicable to an AUTOSAR model.

liverable, methodology activity, model element, bsw module etc.

In fact the AUTOSAR templates are now defined as a meta-model.

model. The filled form is then called the description.

AUTOSAR model against the rules defined by a profile.

**Instance** Generally this is a particular exemplar of a model or of a type.

the authorship, versioning, access-rights, timestamps etc.

format.

instantiation.

ticular artifact.

174 of 250

element during its life time.

out of an annotated model.

represents the language for building models.

aspects suitable for an intended purpose.

in the meta-model by atpSplitable. One partial model is represented in an AUTOSAR XML description by one file. The partial model does not need to

**Profile Authoring Support Data** Data that is used for efficient authoring of a profile.

**Profile Authoring Tool** A specialized AUTOSAR Tool which focuses on the authoring

**Profile Compatibility Checker Tool** A specialized AUTOSAR Tool which focuses on

**Profile Consistency Checker Tool** A specialized AUTOSAR Tool which focuses on

**Property** A property is a structural feature of an object. As an example a "connector"

**Prototype** This is the implementation of a role of a type within the definition of another

**Variability** Variability of a system is its quality to describe a set of variants. These

**Variant** A system variant is a concrete realization of a system, so that all its proper-

**Variation Binding** A variant is the result of a variation binding process that resolves

**Variation Binding Time** The variation binding time determines the step in the methodology at which the variability given by a set of variable properties is resolved.

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

ties have been set respectively selected. The software system has no variability

the variability of the system by assigning particular values/selections to all the

variants are characterized by variant specific property settings and / or selections. As an example, such a system property selection manifests itself in a particular

type. In other words a type may contain Prototypes that in turn are typed by "Types". Each one of these prototypes becomes an instance when this type is

model assets (blueprints)

assistance using more formal algorithms.

has the properties "receive port" and "send port"

**Value** This is a particular value assigned to a "Definition".

This is implemented using the atpVariation.

This is implemented using EvaluatedVariantSet.

anymore with respect to the binding time.

This is implemented by VariationPoint.

"receive port" for a connection.

system's properties.

175 of 250

Properties are made variant by the atpVariation.

**Type** A type provides features that can appear in various roles of this type.

checking the consistency of profiles.

profiles.

instantiated.

E.g. list of referable constraints, meta-classes, meta-attributes or other reusable

of profiles for data exchange points. It e.g. provides support for the creation of profiles from scratch, modification of existing profiles or composition of existing

checking the compatibility of profiles for data exchange. Note that this compatibility check includes manual compatibility checks by engineers and automated

This is implemented by vh.LatestBindingtime at the related properties .

**Variation Definition Time** The variation definition time determines the step in the

**Variation Point** A variation point indicates that a property is subject to variation. Fur-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

176 of 250

system context for the selection / setting of a concrete variant.

<span id="page-176-0"></span>**C Change History**

<span id="page-176-2"></span>**C.1.1 Added Constraints**

<span id="page-176-1"></span>**C.1 Change History R4.0.3**

**Number Heading**

[\[constr\\_2540\]](#page-24-2) Tagged text category

[\[constr\\_2500\]](#page-75-4) PortInterfacess shall be of same kind

[constr\_2543] Specify a name pattern in blueprints

havior

[\[constr\\_2570\]](#page-48-5) No Blueprints in system descriptions [\[constr\\_2571\]](#page-48-4) Outgoing references from Blueprints

[\[TPS\\_STDT\\_00041\]](#page-38-0) Constraints may be Violated in Blueprints

[\[TPS\\_STDT\\_00048\]](#page-50-2) Express Decisions when Deriving Objects

[\[TPS\\_STDT\\_00050\]](#page-29-1) namePattern for AUTOSAR delivered Files

[\[TPS\\_STDT\\_00051\]](#page-49-0) Handling references when deriving objects from blueprints

[\[TPS\\_STDT\\_00044\]](#page-53-1) Transferring VariationPoint [\[TPS\\_STDT\\_00045\]](#page-53-2) Transferring Objects in General [\[TPS\\_STDT\\_00046\]](#page-53-3) Configuration dependent properties

[\[TPS\\_STDT\\_00047\]](#page-50-1) Ignore Blueprint Attributes

[\[TPS\\_STDT\\_00049\]](#page-65-1) Blueprinting Enumerators

[\[TPS\\_STDT\\_00043\]](#page-69-4) Blueprinting LifeCycleDefinitionGroups

[\[constr\\_2565\]](#page-25-3) Trace shall not be nested

<span id="page-176-3"></span>**C.1.2 Added Specification Items**

**Number Heading** [\[TPS\\_STDT\\_00037\]](#page-59-4) Port Direction [\[TPS\\_STDT\\_00038\]](#page-32-1) Life Cycle Support [\[TPS\\_STDT\\_00040\]](#page-58-0) Influence of ECUC

177 of 250

[\[constr\\_2554\]](#page-47-3) Derived objects shall match the blueprints

jects

[\[constr\\_2526\]](#page-74-1) PortInterfaces need to be compatible to the blueprints [\[constr\\_2527\]](#page-74-2) Blueprints shall live in package of a proper category

erence proper PortInterfaces

[\[constr\\_2553\]](#page-48-3) shortName shall follow the pattern defined in the Blueprint

[constr\_2555] Derived objects may have more attributes than the blueprints

[\[constr\\_2564\]](#page-51-0) VariationPoint in Blueprints of PackageableElements

[\[constr\\_2566\]](#page-47-4) Blueprintmapping shall map appropriate elements [\[constr\\_2568\]](#page-82-8) SwComponentTypes shall be of same kind [\[constr\\_2569\]](#page-53-5) Purely Bluprint Motivated VariationPoints

[\[constr\\_2528\]](#page-74-3) PortPrototypes shall not refer to blueprints of a PortInterface [\[constr\\_2529\]](#page-74-4) PortPrototypeBlueprints and derived PortPrototypes shall ref-

[constr\_2542] Compatibility of introduction of blueprint and blueprinted element

[\[constr\\_2546\]](#page-49-3) References from Blueprint to Blueprint need to be replaced in derived ob-

[\[constr\\_2556\]](#page-53-4) No Blueprint Motivated VariationPoints in AUTOSAR Descriptions [\[constr\\_2563\]](#page-62-5) BswModuleDescription blueprints should not have a BswModuleBe-

**Table C.1: Added Constraints in 4.0.3**

[\[TPS\\_STDT\\_00042\]](#page-25-0) namePattern for short names of TraceableText in Template Documents

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[\[TPS\\_STDT\\_00052\]](#page-27-0) Characteristics of TraceableText

[\[TPS\\_STDT\\_00054\]](#page-29-0) Organisation of [TraceableText](#page-31-0) [\[TPS\\_STDT\\_00055\]](#page-56-0) General Syntax for Name Patterns

[\[TPS\\_STDT\\_00056\]](#page-25-2) Identifying not applicable requirements [\[TPS\\_STDT\\_00057\]](#page-26-0) Identifying generally fulfilled requirements

[\[TPS\\_STDT\\_00062\]](#page-61-10) Blueprinting Elements of AccessControl [\[TPS\\_STDT\\_00063\]](#page-64-3) Blueprinting [BuildActionManifest](#page-202-0)

[\[TPS\\_STDT\\_00066\]](#page-75-3) Blueprinting [PortInterface](#page-229-0)

[\[TPS\\_STDT\\_00071\]](#page-65-2) Blueprinting [ConsistencyNeeds](#page-207-0)

[\[TPS\\_STDT\\_00073\]](#page-66-0) Early definition of ConsistencyNeeds

[cyNeeds](#page-207-0)

[cyNeeds](#page-207-0)

[\[TPS\\_STDT\\_00077\]](#page-69-7) Blueprinting [KeywordSet](#page-89-3)

<span id="page-177-3"></span>**C.3 Change History R4.1.2**

<span id="page-177-4"></span>**C.3.1 Added Constraints**

178 of 250

[\[TPS\\_STDT\\_00069\]](#page-89-2) Attributes of Keyword [\[TPS\\_STDT\\_00070\]](#page-90-0) Classification of Keywords

[\[TPS\\_STDT\\_00058\]](#page-26-1) Identifying requirements which need more specialization

[\[TPS\\_STDT\\_00065\]](#page-50-0) Nested Blueprint Can be Used as Blueprint of its own

[\[TPS\\_STDT\\_00072\]](#page-38-1) Same Meta Class For Blueprints and Derived Objects

[\[TPS\\_STDT\\_00074\]](#page-67-0) Categorization of Blueprints of [ConsistencyNeeds](#page-207-0)

[\[TPS\\_STDT\\_00078\]](#page-21-0) Representation of requirements in AUTOSAR documents

[\[TPS\\_STDT\\_00067\]](#page-92-1) Standardized Path for Standardized Elements [\[TPS\\_STDT\\_00068\]](#page-91-0) Expressing "stem"-Relation of Keywords

**Table C.2: Added Specification Items in 4.0.3**

**Table C.3: Added Constraints in 4.1.1**

[\[TPS\\_STDT\\_00064\]](#page-33-0) Applied Life Cycle Information Sets on AUTOSAR provided Models (M1)

[\[TPS\\_STDT\\_00075\]](#page-67-1) Categories for [DataPrototypeGroup](#page-209-0) in a Blueprint of [Consisten-](#page-207-0)

[\[TPS\\_STDT\\_00076\]](#page-67-2) Categories for [RunnableEntityGroup](#page-237-0) in a Blueprint of [Consisten-](#page-207-0)

**Table C.4: Added Specification Items in 4.1.1**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[\[TPS\\_STDT\\_00053\]](#page-28-0) Expression of obligation

<span id="page-177-0"></span>**C.2 Change History R4.1.1**

**Number Heading**

<span id="page-177-2"></span>**C.2.2 Added Specification Items**

[\[TPS\\_STDT\\_00059\]](#page-24-0) [TraceableText](#page-31-0) [\[TPS\\_STDT\\_00060\]](#page-25-1) [StructuredReq](#page-31-1)

**Number Heading**

<span id="page-177-1"></span>**C.2.1 Added Constraints**

**Number Heading**

<span id="page-178-0"></span>**C.3.2 Added Specification Items**

<span id="page-178-1"></span>**C.4 Change History R4.1.3**

<span id="page-178-2"></span>**C.4.1 Added Constraints in 4.1.3**

<span id="page-178-3"></span>**C.4.2 Changed Constraints in 4.1.3**

<span id="page-178-4"></span>**C.4.3 Deleted Constraints in 4.1.3**

<span id="page-178-5"></span>**C.4.4 Added Traceables in 4.1.3**

<span id="page-178-6"></span>**C.4.5 Changed Traceables in 4.1.3**

[\[TPS\\_STDT\\_00026\]](#page-82-6) Blueprinting [SwAddrMethod](#page-239-1)

**Id Heading**

none

none

179 of 250

**Number Heading**

[\[TPS\\_STDT\\_00006\]](#page-59-1) Applying expressionPattern

[\[TPS\\_STDT\\_00079\]](#page-82-7) Blueprinting [VfbTiming](#page-248-2)

[\[TPS\\_STDT\\_00010\]](#page-59-2) General Syntax for Expression Patterns [\[TPS\\_STDT\\_00021\]](#page-59-3) Specialization of [BlueprintFormula](#page-192-3)

**Number Heading**

**Table C.5: Added Constraints in 4.1.2**

**Table C.6: Added Specification Items in 4.1.2**

[\[constr\\_2589\]](#page-83-1) In VFB Timing Blueprint [TDEventVfbPort](#page-247-0) shall reference [PortProto-](#page-73-0)

**Table C.7: Added Constraints in 4.1.3**

**Table C.8: Added Traceables in 4.1.3**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[\[TPS\\_STDT\\_00080\]](#page-20-1) Representation of specification items in AUTOSAR documents [\[TPS\\_STDT\\_00081\]](#page-21-1) Representation of constraint items in AUTOSAR documents

[typeBlueprint](#page-73-0)

**Id Heading**

<span id="page-179-0"></span>**C.4.6 Deleted Traceables in 4.1.3**

<span id="page-179-1"></span>**C.5 Change History R4.2.1**

<span id="page-179-2"></span>**C.5.1 Added Constraints in 4.2.1**

[\[constr\\_2592\]](#page-40-3) No BlueprintPolicy

[\[constr\\_2590\]](#page-39-3) One BlueprintPolicy is allowed [\[constr\\_2591\]](#page-39-4) BlueprintPolicyNotModifiable

<span id="page-179-3"></span>**C.5.2 Changed Constraints in 4.2.1**

[\[constr\\_2540\]](#page-24-2) Tagged text category

<span id="page-179-4"></span>**C.5.3 Deleted Constraints in 4.2.1**

<span id="page-179-5"></span>**C.5.4 Added Traceables in 4.2.1**

[\[TPS\\_STDT\\_00032\]](#page-39-1) BlueprintPolicy

**Id Heading**

[\[constr\\_2593\]](#page-40-4) Expression for identifying the attribute a BlueprintPolicy relates to

[\[TPS\\_STDT\\_00029\]](#page-23-0) Representation of test items in AUTOSAR documents

[\[TPS\\_STDT\\_00039\]](#page-40-0) Xpath Expressions for [BlueprintPolicy](#page-44-3)

[ComSpec](#page-228-1)s

[Blueprint](#page-73-0)

**Table C.10: Added Constraints in 4.2.1**

**Table C.11: Changed Constraints in 4.2.1**

[\[TPS\\_STDT\\_00061\]](#page-72-0) [PortPrototypeBlueprint](#page-73-0) can own both [RPortComSpec](#page-231-1)s and [PPort-](#page-228-1)

[\[TPS\\_STDT\\_00082\]](#page-72-1) Multiple existence of initValue in the context of a [PortPrototype-](#page-73-0)

**Table C.12: Added Traceables in 4.2.1**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Id Heading**

**Id Heading**

none

none

180 of 250

[\[TPS\\_STDT\\_00055\]](#page-56-0) General Syntax for Name Patterns [\[TPS\\_STDT\\_00057\]](#page-26-0) Identifying generally fulfilled requirements

**Table C.9: Changed Traceables in 4.1.3**

<span id="page-180-0"></span>**C.5.5 Changed Traceables in 4.2.1**

[\[TPS\\_STDT\\_00004\]](#page-58-1) Abbreviated Name [\[TPS\\_STDT\\_00012\]](#page-89-1) Defining Keywords

[\[TPS\\_STDT\\_00069\]](#page-89-2) Attributes of Keyword [\[TPS\\_STDT\\_00070\]](#page-90-0) Classification of Keywords

<span id="page-180-1"></span>**C.5.6 Deleted Traceables in 4.2.1**

<span id="page-180-2"></span>**C.6 Change History R4.2.2**

<span id="page-180-3"></span>**C.6.1 Added Constraints in 4.2.2**

<span id="page-180-4"></span>**C.6.2 Changed Constraints in 4.2.2**

**Id Heading**

[\[constr\\_2592\]](#page-40-3) No BlueprintPolicy

<span id="page-180-5"></span>**C.6.3 Deleted Constraints in 4.2.2**

<span id="page-180-6"></span>**C.6.4 Added Traceables in 4.2.2**

<span id="page-180-7"></span>**C.6.5 Changed Traceables in 4.2.2**

**Id Heading**

none

none

none

none

181 of 250

[\[TPS\\_STDT\\_00021\]](#page-59-3) Specialization of [BlueprintFormula](#page-192-3) [\[TPS\\_STDT\\_00041\]](#page-38-0) Constraints may be violated in Blueprints [\[TPS\\_STDT\\_00067\]](#page-92-1) Standardized Path for Standardized Elements [\[TPS\\_STDT\\_00068\]](#page-91-0) Expressing "stem"-Relation of Keywords

**Table C.13: Changed Traceables in 4.2.1**

**Table C.14: Changed Constraints in 4.2.2**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Id Heading**

[\[TPS\\_STDT\\_00039\]](#page-40-0) Xpath Expressions for [BlueprintPolicy](#page-44-3)

[\[constr\\_2603\]](#page-22-1) Use of "applies to" in context of the specification level [\[constr\\_2604\]](#page-22-2) Allowed uptraces in context of "applies to" values

[\[TPS\\_STDT\\_00080\]](#page-20-1) Representation of specification items in AUTOSAR documents [\[TPS\\_STDT\\_00081\]](#page-21-1) Representation of constraint items in AUTOSAR documents

**Table C.15: Changed Traceables in 4.2.2**

[\[constr\\_2597\]](#page-88-3) [ClientServerOperationBlueprintMapping](#page-88-0) constraints number of arguments [\[constr\\_2598\]](#page-88-4) [ClientServerOperationBlueprintMapping](#page-88-0) constraints the types of argu-

[\[constr\\_2608\]](#page-103-2) Custom extensions shall be part of the [Documentation](#page-210-1) that is referenced by the

[\[constr\\_2611\]](#page-102-4) Referenced AUTOSAR Specification Elements shall be part of the AUTOSAR Spec-

[\[constr\\_2612\]](#page-125-1) [shortName](#page-232-0) of [ConcreteClassTailoring](#page-123-0) shall match the name of an AUTOSAR

[\[constr\\_2613\]](#page-125-2) [shortName](#page-232-0) of [AbstractClassTailoring](#page-121-0) shall match the name of an AUTOSAR

[\[constr\\_2614\]](#page-125-3) [PrimitiveAttributeCondition](#page-124-1).[attribute](#page-124-2) shall reference invariant owned

[\[constr\\_2615\]](#page-125-4) [AggregationCondition](#page-122-3).[aggregation](#page-122-4) shall reference invariant owned [Aggre-](#page-133-1)

[\[constr\\_2616\]](#page-125-5) [ReferenceCondition](#page-124-3).[reference](#page-124-4) shall reference invariant owned [Referenc-](#page-135-1)

[\[constr\\_2617\]](#page-126-5) [ClassTailoring](#page-122-0).[variationRestriction](#page-123-3) only applicable for «atpVariation»

[\[constr\\_2620\]](#page-132-7) [shortName](#page-232-0) of [PrimitiveAttributeTailoring](#page-131-0) shall be a primitive attribute in

[\[constr\\_2621\]](#page-133-3) The [shortName](#page-232-0) of [AggregationTailoring](#page-133-1) shall match the name of an

[\[constr\\_2622\]](#page-135-4) The [shortName](#page-232-0) of [ReferenceTailoring](#page-135-1) shall match the name of an AUTOSAR

[\[constr\\_2623\]](#page-139-4) Referenced [SdgClass](#page-237-1) shall be part of a [SdgDef](#page-238-1) that is referenced by the [Base-](#page-99-0)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[\[constr\\_2618\]](#page-129-4) ShortName of AttributeTailoring shall match owned or inherited attributes

AUTOSAR specified aggregation of the meta-class

[\[TPS\\_STDT\\_00077\]](#page-69-7) Blueprinting [KeywordSet](#page-89-3)

<span id="page-181-0"></span>**C.6.6 Deleted Traceables in 4.2.2**

<span id="page-181-1"></span>**C.7 Change History R4.3.0**

<span id="page-181-2"></span>**C.7.1 Added Constraints in 4.3.0**

ments

[Baseline](#page-99-0)

[\[constr\\_2609\]](#page-97-2) Single revision per AUTOSAR standard

ification Baseline

[\[constr\\_2610\]](#page-102-3) No alternativeName if matching via shortName

specified concrete meta-class

specified abstract meta-class

[gationTailoring](#page-133-1), only

the referenced Baseline

[eTailoring](#page-135-1), only

classes

[line](#page-99-0)

182 of 250

[PrimitiveAttributeTailoring](#page-131-0), only

[\[constr\\_2619\]](#page-129-5) No [AttributeTailoring](#page-129-2) for Derived or Abstract Attributes

specified reference of the meta-class

**Id Heading**

none

[\[constr\\_2624\]](#page-130-7) [AttributeTailoring](#page-129-2).[variationRestriction](#page-129-3) only applicable for «atpVaria-

**Table C.16: Added Constraints in 4.3.0**

**Table C.17: Changed Constraints in 4.3.0**

[constr\_2542] Compatibility of [longName](#page-226-1), [desc](#page-221-2) and [introduction](#page-222-0) of blueprint and blueprinted

**Table C.18: Deleted Constraints in 4.3.0**

[\[TPS\\_STDT\\_00083\]](#page-86-1) Blueprinting [ClientServerInterfaceToBswModuleEntry-](#page-203-0)

[\[TPS\\_STDT\\_00084\]](#page-86-2) [ClientServerOperationBlueprintMapping](#page-88-0) predetermines the implementation of an [ClientServerOperation](#page-204-0) [\[TPS\\_STDT\\_00085\]](#page-48-0) Compatibility of [longName](#page-226-1), [desc](#page-221-2) and [introduction](#page-222-0) of blueprint and

[\[TPS\\_STDT\\_00088\]](#page-21-2) Representation of constraint items in AUTOSAR non template documents [\[TPS\\_STDT\\_00089\]](#page-27-1) Identifying specification items which are constraints in AUTOSAR non tem-

[\[TPS\\_STDT\\_00107\]](#page-126-1) Validation Semantics of global [ConcreteClassTailoring](#page-123-0).[multiplici](#page-123-4)[tyRestriction](#page-123-4) with [validationRoot](#page-124-0)==true [\[TPS\\_STDT\\_00108\]](#page-127-0) Validation Semantics of global [ConcreteClassTailoring](#page-123-0).[multiplici](#page-123-4)[tyRestriction](#page-123-4) with [validationRoot](#page-124-0)==false

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

tion» attributes

[\[constr\\_2546\]](#page-49-3) References in derived model elements

[\[constr\\_2553\]](#page-48-3) [shortName](#page-232-0) shall follow the pattern defined in the Blueprint

[constr\_2555] Derived objects may have more attributes than the blueprints

[BlueprintMapping](#page-203-0)

blueprinted element

plate documents [\[TPS\\_STDT\\_00090\]](#page-63-1) Blueprinting [BswEntryRelationshipSet](#page-63-3) [\[TPS\\_STDT\\_00091\]](#page-63-2) Blueprinting [BswEntryRelationshipSet](#page-63-3) [\[TPS\\_STDT\\_00100\]](#page-93-2) Motivation of Description of Data Exchange Points [\[TPS\\_STDT\\_00101\]](#page-150-1) Compatibility of [ConcreteClassTailoring](#page-123-0)s

[\[TPS\\_STDT\\_00104\]](#page-103-1) Referencing Custom Specification Elements

[\[TPS\\_STDT\\_00087\]](#page-48-2) Derived objects may have more attributes than the blueprints

[\[TPS\\_STDT\\_00102\]](#page-101-1) Referencing AUTOSAR Specification Elements via shortName [\[TPS\\_STDT\\_00103\]](#page-102-0) Referencing AUTOSAR Specification Elements via alternativeName

[\[TPS\\_STDT\\_00086\]](#page-48-1) Specify a name pattern in blueprints

<span id="page-182-0"></span>**C.7.2 Changed Constraints in 4.3.0**

<span id="page-182-1"></span>**C.7.3 Deleted Constraints in 4.3.0**

element

<span id="page-182-2"></span>**C.7.4 Added Traceables in 4.3.0**

[\[TPS\\_STDT\\_00105\]](#page-110-1) Serialized Profile [\[TPS\\_STDT\\_00106\]](#page-110-2) Effective Profile

183 of 250

**Id Heading**

[constr\_2543] Specify a name pattern in blueprints

**Id Heading**

**Id Heading**

[\[TPS\\_STDT\\_00109\]](#page-119-2) AUTOSAR Standardized Concrete Meta-Classes [\[TPS\\_STDT\\_00110\]](#page-147-1) Identification of Potential Interoperability Issues

[\[TPS\\_STDT\\_00112\]](#page-134-3) Validation Semantics of [ClassTailoring](#page-122-0).[multiplicityRestriction](#page-123-4)

[\[TPS\\_STDT\\_00113\]](#page-128-2) Validation Semantics of [AbstractClassTailoring](#page-121-0).[multiplicityRe-](#page-123-4)

[\[TPS\\_STDT\\_00114\]](#page-130-3) [MultiplicityRestrictionWithSeverity](#page-108-0) in the context of [ClassTai-](#page-122-0)

[\[TPS\\_STDT\\_00119\]](#page-136-3) Validation Semantics of [ClassTailoring](#page-122-0).[multiplicityRestriction](#page-123-4)

[\[TPS\\_STDT\\_00123\]](#page-116-0) Guidance on how to specify [SpecificationDocumentScope](#page-117-2) and [Docu-](#page-117-1)

in the context of [ReferenceTailoring](#page-135-1).[typeTailoring](#page-135-2)

[\[TPS\\_STDT\\_00116\]](#page-94-1) Limitation of Analysis of Profile of Data Exchange Points

in the context of [AggregationTailoring](#page-133-1).[typeTailoring](#page-133-2)

[loring](#page-122-0) vs. [AggregationTailoring](#page-133-1)/[ReferenceTailoring](#page-135-1)

[\[TPS\\_STDT\\_00111\]](#page-136-4) AUTOSAR Standardized Constraints

[striction](#page-123-4)

[\[TPS\\_STDT\\_00117\]](#page-95-0) Agreed Profile of Data Exchange Point

[\[TPS\\_STDT\\_00120\]](#page-96-2) Purpose of [DataExchangePoint](#page-98-0)

[\[TPS\\_STDT\\_00124\]](#page-104-1) Purpose of [SpecElementScope](#page-104-2) [\[TPS\\_STDT\\_00125\]](#page-137-2) Trigger for Evaluation of Constraints [\[TPS\\_STDT\\_00126\]](#page-105-1) Definition: Data Format Elements

[\[TPS\\_STDT\\_00130\]](#page-113-0) Navigation strategy for validation

[\[TPS\\_STDT\\_00132\]](#page-138-2) Purpose of [SdgTailoring](#page-138-3)

[\[TPS\\_STDT\\_00131\]](#page-151-0) Compatibility of [AggregationTailoring](#page-133-1)

[\[TPS\\_STDT\\_00133\]](#page-151-1) Compatibility of [ReferenceTailoring](#page-135-1)

[\[TPS\\_STDT\\_00140\]](#page-132-4) Purpose of [AggregationTailoring](#page-133-1)

[\[TPS\\_STDT\\_00144\]](#page-128-3) Purpose of [AttributeTailoring](#page-129-2) [\[TPS\\_STDT\\_00145\]](#page-119-3) Purpose of [ClassTailoring](#page-122-0)

[\[TPS\\_STDT\\_00147\]](#page-136-5) Purpose of [ConstraintTailoring](#page-137-5) [\[TPS\\_STDT\\_00156\]](#page-115-1) Purpose of [SpecificationScope](#page-116-1) [\[TPS\\_STDT\\_00157\]](#page-118-1) Purpose of [DataFormatTailoring](#page-209-2) [\[TPS\\_STDT\\_00159\]](#page-130-6) Semantics of Attribute that is in Scope [\[TPS\\_STDT\\_00160\]](#page-149-3) Compatibility of [DocumentElementScope](#page-117-1)s

[\[TPS\\_STDT\\_00168\]](#page-111-1) Share documentation of Rationale [\[TPS\\_STDT\\_00169\]](#page-136-6) Handling of unresolved references

184 of 250

[\[TPS\\_STDT\\_00122\]](#page-97-1) Purpose of [Baseline](#page-99-0)

[\[TPS\\_STDT\\_00127\]](#page-112-2) Validation Environment

[\[TPS\\_STDT\\_00118\]](#page-96-3) Compliance with Profile of Data Exchange Point

[mentElementScope](#page-117-1)

[\[TPS\\_STDT\\_00128\]](#page-149-2) Compatibility of [SpecificationDocumentScope](#page-117-2)s

[\[TPS\\_STDT\\_00134\]](#page-151-2) Compatibility of [PrimitiveAttributeTailoring](#page-131-0) [\[TPS\\_STDT\\_00135\]](#page-150-2) Compatibility of [ClassContentConditional](#page-123-1) [\[TPS\\_STDT\\_00136\]](#page-150-3) Compatibility of [AttributeTailoring](#page-129-2) [\[TPS\\_STDT\\_00138\]](#page-134-4) Purpose of [ReferenceTailoring](#page-135-1)

[\[TPS\\_STDT\\_00139\]](#page-134-5) AUTOSAR Standardized References of Meta-Class

[\[TPS\\_STDT\\_00141\]](#page-132-5) AUTOSAR Standardized Aggregations of Meta-Class [\[TPS\\_STDT\\_00142\]](#page-130-4) Purpose of [PrimitiveAttributeTailoring](#page-131-0)

[\[TPS\\_STDT\\_00146\]](#page-119-4) AUTOSAR Standardized Abstract Meta-Classes

[\[TPS\\_STDT\\_00163\]](#page-126-2) Validation Semantics of [ConcreteClassTailoring](#page-123-0)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[\[TPS\\_STDT\\_00164\]](#page-137-3) Semantics of a Constraint that is out of Scope [\[TPS\\_STDT\\_00165\]](#page-137-4) Semantics of Constraint that is in Scope [\[TPS\\_STDT\\_00167\]](#page-139-3) Semantics of SdgTailoring that is in scope

[\[TPS\\_STDT\\_00143\]](#page-130-5) AUTOSAR Standardized Primitive Attributes of Meta-Class

[\[TPS\\_STDT\\_00129\]](#page-112-1) Semantics of [DataFormatElementScope](#page-112-3) with [inScope](#page-104-3)==true

[\[TPS\\_STDT\\_00121\]](#page-97-0) High-level Overview Description of [DataExchangePoint](#page-98-0)

[\[TPS\\_STDT\\_00115\]](#page-94-0) Analysis of Tool Compatibility

[\[TPS\\_STDT\\_00170\]](#page-111-2) Local documentation of Rationale

[\[TPS\\_STDT\\_00176\]](#page-106-5) Context specific Tailoring [\[TPS\\_STDT\\_00177\]](#page-119-5) Global [ClassTailoring](#page-122-0) [\[TPS\\_STDT\\_00178\]](#page-119-6) Role Specific [ClassTailoring](#page-122-0) [\[TPS\\_STDT\\_00179\]](#page-119-7) Conditional [ClassTailoring](#page-122-0) [\[TPS\\_STDT\\_00180\]](#page-119-8) Invariant Content Model [\[TPS\\_STDT\\_00181\]](#page-119-9) Conditional Content Model

[\[TPS\\_STDT\\_00183\]](#page-149-4) Compatibility of [Baseline](#page-99-0)s

[\[TPS\\_STDT\\_00172\]](#page-106-3) Purpose of [RestrictionWithSeverity](#page-106-6) [\[TPS\\_STDT\\_00173\]](#page-106-2) Purpose of [ValueRestrictionWithSeverity](#page-107-0)

[\[TPS\\_STDT\\_00174\]](#page-106-0) Purpose of [MultiplicityRestrictionWithSeverity](#page-108-0) [\[TPS\\_STDT\\_00175\]](#page-106-4) Purpose of [VariationRestrictionWithSeverity](#page-108-1)

[\[TPS\\_STDT\\_00182\]](#page-126-3) Validation Semantics of [AbstractClassTailoring](#page-121-0)

[\[TPS\\_STDT\\_00191\]](#page-141-4) Purpose of Baseline Profile of Data Exchange Point

[\[TPS\\_STDT\\_00201\]](#page-152-0) Compatibility of [VariationRestrictionWithSeverity](#page-108-1).[variation](#page-109-2) [\[TPS\\_STDT\\_00202\]](#page-152-1) Compatibility of [VariationRestrictionWithSeverity](#page-108-1).[validBind-](#page-109-3)

[\[TPS\\_STDT\\_00206\]](#page-153-1) Compatibility of [UnresolvedReferenceRestrictionWithSeverity](#page-247-1) [\[TPS\\_STDT\\_00207\]](#page-146-1) Default [ReferenceTailoring](#page-135-1).[unresolvedReferenceRestriction](#page-135-3)

**Table C.19: Added Traceables in 4.3.0**

[\[TPS\\_STDT\\_00042\]](#page-25-0) namePattern for [shortName](#page-232-0)s of [TraceableText](#page-31-0) in Standardization Docu-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

[\[TPS\\_STDT\\_00203\]](#page-145-0) Default [PrimitiveAttributeTailoring](#page-131-0).[valueRestriction](#page-131-2) [\[TPS\\_STDT\\_00204\]](#page-146-0) Default [PrimitiveAttributeTailoring](#page-131-0).[defaultValueHandling](#page-131-1)

[\[TPS\\_STDT\\_00210\]](#page-152-2) Compatibility of [MultiplicityRestrictionWithSeverity](#page-108-0)

[\[TPS\\_STDT\\_00193\]](#page-141-3) Default Scope of AUTOSAR Specification Elements

[\[TPS\\_STDT\\_00186\]](#page-106-1) Scope and Restrictions of Data Format Elements

[\[TPS\\_STDT\\_00188\]](#page-115-3) Purpose of [SpecificationDocumentScope](#page-117-2) [\[TPS\\_STDT\\_00190\]](#page-142-1) Default Scope of concrete Meta Classes

[\[TPS\\_STDT\\_00192\]](#page-141-2) Default Scope of AUTOSAR Specifications

[\[TPS\\_STDT\\_00196\]](#page-142-2) Default Validation Root of concrete Meta Classes [\[TPS\\_STDT\\_00197\]](#page-142-3) Default [multiplicityRestriction](#page-123-4) of Meta Classes [\[TPS\\_STDT\\_00198\]](#page-143-1) Default [multiplicityRestriction](#page-129-1) of Meta Attributes [\[TPS\\_STDT\\_00199\]](#page-144-0) Default [variationRestriction](#page-129-3) of Meta Attributes [\[TPS\\_STDT\\_00200\]](#page-142-4) Default [variationRestriction](#page-123-3) of Meta Classes

[\[TPS\\_STDT\\_00205\]](#page-153-0) Compatibility of [ValueRestrictionWithSeverity](#page-107-0)

[\[TPS\\_STDT\\_00029\]](#page-23-0) Representation of test items in AUTOSAR documents

[\[TPS\\_STDT\\_00078\]](#page-21-0) Representation of requirements in AUTOSAR documents [\[TPS\\_STDT\\_00080\]](#page-20-1) Representation of specification items in AUTOSAR documents [\[TPS\\_STDT\\_00081\]](#page-21-1) Representation of constraint items in AUTOSAR documents

[\[TPS\\_STDT\\_00208\]](#page-151-3) Compatibility of [ConstraintTailoring](#page-137-5)s

[\[TPS\\_STDT\\_00187\]](#page-115-2) Purpose of [DocumentElementScope](#page-117-1)

[\[TPS\\_STDT\\_00195\]](#page-143-0) Default Scope of Meta Attributes

[ingTime](#page-109-3)

[\[TPS\\_STDT\\_00209\]](#page-151-4) Compatibility of [SdgTailoring](#page-138-3)s

<span id="page-184-0"></span>**C.7.5 Changed Traceables in 4.3.0**

[\[TPS\\_STDT\\_00005\]](#page-47-1) Compliance with Blueprints

ments [\[TPS\\_STDT\\_00044\]](#page-53-1) Transferring [VariationPoint](#page-52-1) [\[TPS\\_STDT\\_00077\]](#page-69-7) Blueprinting [KeywordSet](#page-89-3)

**Id Heading**

185 of 250

**Table C.20: Changed Traceables in 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-185-0"></span>**C.7.6 Deleted Traceables in 4.3.0**

<span id="page-185-1"></span>**C.8 Change History R4.3.1**

<span id="page-185-2"></span>**C.8.1 Added Constraints in 4.3.1**

<span id="page-185-3"></span>**C.8.2 Changed Constraints in 4.3.1**

<span id="page-185-4"></span>**C.8.3 Deleted Constraints in 4.3.1**

<span id="page-185-5"></span>**C.8.4 Added Traceables in 4.3.1**

<span id="page-185-6"></span>**C.8.5 Changed Traceables in 4.3.1**

<span id="page-185-7"></span>**C.8.6 Deleted Traceables in 4.3.1**

none

none

none

none

none

none

none

186 of 250

<span id="page-186-0"></span>**D Mentioned Class Tables**

[Element,](#page-229-1) [Referrable](#page-232-1) *Attribute Type Mul. Kind Note* – – – – –

*Class* **ARElement (abstract)**

*Class* **ARPackage**

element [PackageableEle](#page-229-1) [ment](#page-229-1)

187 of 250

ARElements.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* An element that can be defined stand-alone, i.e. without being part of another

*Base* ARObject, CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Packageable](#page-229-1)

<span id="page-186-1"></span>**Table D.1: ARElement**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* AUTOSAR package, allowing to create top level packages to structure the contained

This is an extended version of MSR's SW-SYSTEM.

[MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

*Base* ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement, [Identifiable,](#page-221-0)

arPackage [ARPackage](#page-186-1) \* aggr This represents a sub package within an

ARPackages are open sets. This means that in a file based description system multiple files can be used to partially describe the contents of a package.

package hierarchy.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=30

\* aggr Elements that are part of this package

xml.sequenceOffset=20

ARPackage, thus allowing for an unlimited

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

vh.latestBindingTime=blueprintDerivationTime

directly in the scope of describing specific meta-model semantics.

<span id="page-186-2"></span>element (except for packages of course).

This is the basis for all relative references within the package. The base needs to be selected according to the base attribute within the

ReferenceBase \* aggr This denotes the reference bases for the package.

references.

rights (access control lists) shall be defined. It basically can define the objects based

<span id="page-187-0"></span>**Table D.2: ARPackage**

*Note* This meta class represents the ability to denote a set of objects for which roles and

• the definition of the object (in a definition - value pattern)

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

aclScope AclScopeEnum 1 attr this indicates the scope of the referenced objects.

[AtpBlueprint](#page-44-0) \* ref This association indicates that the considered

model.

object.

— AUTOSAR CONFIDENTIAL —

to «atpSplitable»

collection [Collection](#page-204-1) 0..1 ref This indicates that the relevant objects are

\* attr This specifies that the considered objects as instances of the denoted meta class.

objects are the ones being derived from the

AclPermission relates to all objects in this partial

This also implies that the other objects in this set shall be placed in the specified engineering

Note that semantic constraints apply with respect

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

specified via a collection.

associated blueprint.

**Stereotypes:** atpUriDef

\* aggr This indicates an engineering object. The

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

• the artifact in which the objects are serialized

**Tags:** atp.recommendedPackage=AclObjectSets

• the nature of objects • the involved blueprints

*Attribute Type Mul. Kind Note*

ReferrableSubty pesEnum

AutosarEnginee ringObject

• individual reference objects

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortLabel xml.sequenceOffset=10

referenceB

aclObjectC lass

derivedFro mBlueprint

engineerin gObject

188 of 250

*Class* **AclObjectSet**

on

ase

small) set of objects (e.g. a singular package). Main usage is, if one does not want to create a collection specifically for access control.

example the right to manipulate the value of a particular ecuc parameter is denoted by reference

Note that this can also be a reference to a Standard Module Definition. Therefore it is

implied. Therefore the permission is also granted

under which the AclPemission is applicable. The values are subject to mutual agreement between

For examples the values can be the names of

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

the involved stakeholders.

binding times.

to the definition of the parameter.

stereotyped by atpUriDef.

**Stereotypes:** atpUriDef

object [Referrable](#page-232-1) \* ref This association applies a particular (usually

AtpDefinition \* ref This denotes an object by its definition. For

<span id="page-188-0"></span>**Table D.3: AclObjectSet**

*Note* This meta class represents the ability to denote a particular operation which may be

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

<span id="page-188-1"></span>**Table D.4: AclOperation**

*Note* This meta class represents the ability to represent permissions granted on objects in

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

aclObject [AclObjectSet](#page-187-0) \* ref This denotes an object to which the AclPermission applies.

— AUTOSAR CONFIDENTIAL —

aclContext NameToken \* attr This attribute is intended to specify the context

[AclOperation](#page-188-0) \* ref This indicates that the related operations are also

for this operation.

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

performed on objects in an AUTOSAR model.

*Attribute Type Mul. Kind Note*

an AUTOSAR model.

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=AclOperations

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

**Tags:** atp.recommendedPackage=AclPermissions

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

objectDefin ition

impliedOp eration

189 of 250

*Class* **AclOperation**

*Class* **AclPermission**

[AclOperation](#page-188-0) \* ref This denotes an operation which is granted by the given AclPermission.

<span id="page-189-0"></span>grant access rights to AUTOSAR model. The purpose of this meta-class is to support

granted.

aclScope AclScopeEnum 1 attr This indicates the scope of applied permissions:

**Table D.5: AclPermission**

*Note* This meta class represents the ability to specify a particular role which is used to

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

ldapUrl UriString 0..1 attr This is an URL which allows to represent users or

<span id="page-189-1"></span>**Table D.6: AclRole**

*Note* This meta-class represents a set of AliasNames. The AliasNameSet can for example

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

**Table D.7: AliasNameSet**

— AUTOSAR CONFIDENTIAL —

organization) for which the AclPermission. is

explicit, descendant, dependent;

organizations taking the particular role.

1..\* aggr AliasNames contained in the AliasNameSet.

**Tags:** atp.Splitkey=shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

aclRole [AclRole](#page-189-0) \* ref This denotes the role (individual or even

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

**Tags:** atp.recommendedPackage=AclRoles

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

**Tags:** atp.recommendedPackage=AliasNameSets

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

be an input to the A2L-Generator.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

the mutual agreements between the involved parties.

aclOperati

*Class* **AclRole**

*Class* **AliasNameSet**

aliasName AliasNameAssig nment

190 of 250

on

*Class* **ApplicationDataType (abstract)**

bit-size, endianess, etc.

ApplicationDataTypes only.

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

*Class* **AtomicSwComponentType (abstract)**

[Referrable,](#page-232-1) [SwComponentType](#page-240-0) *Attribute Type Mul. Kind Note*

ServerArgument ImplPolicyEnum

*Class* **ArgumentDataPrototype**

direction ArgumentDirecti onEnum

serverArgu mentImplP olicy

191 of 250

[PackageableElement,](#page-229-1) [Referrable](#page-232-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

<span id="page-190-0"></span>it should be used whenever something "physical" is at stake.

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) AtpClassifier, AtpType,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

decomposed and distributed across multiple ECUs.

*Note* An atomic software component is atomic in the sense that it cannot be further

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) AtpClassifier, AtpType,

— AUTOSAR CONFIDENTIAL —

*Note* ApplicationDataType defines a data type from the application point of view. Especially

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as

It should be possible to model the application level aspects of a VFB system by using

1 attr This attribute specifies the direction of the

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for primitive arguments and structures and to the value useArrayBaseType for

argument prototype.

<span id="page-190-1"></span>arrays.

CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1)

**Table D.9: ArgumentDataPrototype**

AutosarDataType, CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

<span id="page-190-2"></span>**Table D.8: ApplicationDataType**

*Note* An argument of an operation, much like a data element, but also carries direction information and is owned by a particular ClientServerOperation. *Base* ARObject, AtpFeature, AtpPrototype, AutosarDataPrototype, DataPrototype,

0..1 aggr The SwcInternalBehaviors owned by an

AtomicSwComponentType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

«atpSplitable».

Point.shortLabel

SymbolProps 0..1 aggr This represents the SymbolProps for the

<span id="page-191-0"></span>**Table D.10: AtomicSwComponentType**

*Note* This enumerator specifies the applicable binding times for the pre build variation

• Coding by hand, based on requirements document.

linkTime Configure what is included in object code, and what is omitted Based on which

opposed to those that are delivered as source code)

• Only code for the selected variant(s) is actually generated.

variant(s) are selected E.g. for modules that are delivered as object code (as

compilation process, e.g., because they are not required for the selected variant, because they are incompatible with the selected variant, because they require resources that are not present in the selected variant. Object code is only

generated for the selected variant(s). The code that is excluded at this stage code

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

This is typically the C-Preprocessor. Exclude parts of the code from the

— AUTOSAR CONFIDENTIAL —

• Tool based code generation, e.g. from a model.

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

• The model may contain variants.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

will not be available at later stages.

**Tags:** atp.EnumerationValue=2

AtomicSwComponentType can be located in a different physical file. Therefore the aggregation is

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=internalBehavior, variation

vh.latestBindingTime=preCompileTime

internalBe havior

symbolPro

ps

[SwcInternalBeh](#page-243-0)

[avior](#page-243-0)

*Enumeration* **BindingTimeEnum**

points.

*Literal Description*

codeGenerationTime

preCompile Time

192 of 250

systemDesignTime

• Designing the VFB.

• Designing the Topology

**Tags:** atp.EnumerationValue=3

blueprint-Value resp. blueprintCondition.

*Class* **atpMixedString BlueprintFormula**

*Attribute Type Mul. Kind Note*

ecuc EcucDefinitionEl ement

verbatim MultiLanguageV erbatim

*Class* **BlueprintMapping**

[e](#page-44-1)

<span id="page-192-2"></span>derivedObj

ect

193 of 250

Blueprint

*Base* ARObject, [AtpBlueprintMapping](#page-44-2)

[AtpBlueprintabl](#page-44-1)

*Attribute Type Mul. Kind Note*

• Software Component types (PortInterfaces).

• ECUs and interconnecting Networks

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintFormula

*Base* ARObject, FormulaExpression, SwSystemconstDependentFormula

*Note* This class express the extension of the Formula Language to provide formalized

<span id="page-192-0"></span>**Table D.12: BlueprintFormula**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintDedicated::Generic

*Note* This meta-class represents the ability to map two an object and its blueprint.

<span id="page-192-1"></span>blueprint [AtpBlueprint](#page-44-0) 1 ref This represents the mapped blueprint.

1 ref The EcucDefinitionElement serves as a argument

1 aggr This represents an informal term in the expression

1 ref This represents the object which was derived from

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

as verbatim text. Note that the result of this is same as formula keyword "undefined".

<span id="page-192-3"></span>for the formular.

the blueprint.

**Table D.13: BlueprintMapping**

— AUTOSAR CONFIDENTIAL —

• SWC Prototypes and the Connections between SWCprototypes.

• Designing the Communication Matrix and Data Mapping

**Table D.11: BindingTimeEnum**

*Class* **BswInternalBehavior**

arTypedPe rInstanceM emory

bswPerInst anceMemo ryPolicy

distinguish edPartition

194 of 250

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

Behavior, [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-248-1)

BswPerInstance MemoryPolicy

BswDistinguish edPartition

entity BswModuleEntit y

[ototype](#page-248-1)

*Note* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW Scheduler. It is possible to have several different BswInternalBehaviors referring to the same BswModuleDescription. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-221-0) Internal

<span id="page-193-0"></span>\* aggr Defines an AUTOSAR typed memory-block that

needs to be available for each instance of the Basic Software Module. The aggregation of arTypedPerInstanceMemory is subject to

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

policy selects the options of the Schedule

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=clientPolicy, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variationPoint.

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

\* aggr A code entity for which the behavior is described

enclosing BswModuleEntity can be executed.

\* aggr Indicates an abstract partition context in which the

selects the options of the Schedule Manager API

\* aggr Policy for a arTypedPerInstanceMemory The

Manager API generation.

Point.shortLabel

Point.shortLabel

Point.shortLabel

generation.

ShortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=5

xml.sequenceOffset=60

clientPolicy BswClientPolicy \* aggr Policy for a requiredClientServerEntry. The policy

variability with the purpose to support variability in the Basic Software Module's implementations. Typically different algorithms in the implementation are requiring different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

software module for its implementation.

**Tags:** atp.Splitkey=includedDataTypeSet

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

\* aggr Implementation policy for providing a mode group.

\* aggr Implementation policy for the reception of mode

BswInternalBehavior.. The policy selects the options of the Schedule Manager API generation.

**Tags:** atp.Splitkey=internalTriggeringPointPolicy,

**Tags:** atp.Splitkey=modeReceiverPolicy, variation

**Tags:** atp.Splitkey=modeSenderPolicy, variation

\* aggr The includedDataTypeSet is used by a basic

**Stereotypes:** atpSplitable

BswInternalBehavior. The policy selects the options of the Schedule Manager API generation.

**Tags:** atp.Splitkey=exclusiveAreaPolicy, variation

Point.shortLabel

Point.shortLabel

\* aggr An internal triggering point.

Point.shortLabel

xml.sequenceOffset=2

variationPoint.shortPoint

switches.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=25

xml.sequenceOffset=20

\* aggr Policy for an internalTriggeringPoint in this

xml.sequenceOffset=10

\* aggr Policy for an ExclusiveArea in this

event BswEvent \* aggr An event required by this module behavior.

exclusiveA reaPolicy

includedDa taTypeSet

internalTrig geringPoin

internalTrig geringPoin tPolicy

modeRece iverPolicy

modeSend erPolicy

195 of 250

t

BswExclusiveAr

IncludedDataTy

BswInternalTrig geringPoint

BswInternalTrig geringPointPolic

BswModeRecei verPolicy

BswModeSende

rPolicy

y

peSet

eaPolicy

\* aggr Policy for a perInstanceParameter in this

Point.shortLabel

calibration data.

variationPoint.shortLabel

xml.sequenceOffset=45

xml.sequenceOffset=55

variationPoint.shortLabel

variationPoint.ShortLabel

xml.sequenceOffset=50

— AUTOSAR CONFIDENTIAL —

Point.shortLabel

\* aggr Data reception policy for inter-partition and/or inter-core communication.

BswInternalBehavior. The policy selects the options of the Schedule Manager API generation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=parameterPolicy, variatio

vh.latestBindingTime=preCompileTime

perInstanceParameter is chosen in analogy to the similar role in the context of SwcInternalBehavior.

In contrast to constantMemory, this object is not allocated locally by the module's code, but by the BSW Scheduler and it is accessed from the BSW module via the BSW Scheduler API. The main use case is the support of software emulation of

The aggregation is subject to variability with the purpose to support implementation variants.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=atp.Splitkey shortName,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=receptionPolicy, variation

vh.latestBindingTime=preCompileTime

\* aggr Policy for a releasedTrigger. The policy selects the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=releasedTriggerPolicy,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=schedulerNamePrefix,

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

\* aggr Optional definition of one or more prefixes to be used for the BswScheduler.

options of the Schedule Manager API generation.

\* aggr Describes a read only memory object containing characteristic value(s) needed by this BswInternalBehavior. The role name

parameter Policy

perInstanc eParamete

receptionP olicy

releasedTri ggerPolicy

scheduler NamePrefi

196 of 250

x

r

BswParameterP

ParameterData Prototype

BswDataRecept ionPolicy

BswReleasedTri ggerPolicy

BswSchedulerN amePrefix

olicy

\* aggr Policy for a providedData. The policy selects the

Point.shortLabel

ServiceNeeds.

development steps.

Point.shortLabel

OS calls.

xml.sequenceOffset=40

variationPoint.shortLabel

xml.sequenceOffset=15

implementation.

<span id="page-196-0"></span>**Table D.14: BswInternalBehavior**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) AtpClassifier, AtpFeature, Atp StructureElement, CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=BswModuleDescriptions

describes a BSW module, the short name of this element equals the name of the

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

[PackageableElement,](#page-229-1) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

\* aggr Proxy of a variation points in the C/C++

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

for a particular item.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=sendPolicy, variation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services

options of the Schedule Manager API generation.

The aggregation is subject to variability with the purpose to support the conditional existence of

The aggregation is splitable in order to support that ServiceNeeds might be provided in later

**Tags:** atp.Splitkey=serviceDependency, variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Tags:** atp.Splitkey=triggerDirectImplementation,

\* aggr Specifies a trigger to be directly implemented via

sendPolicy BswDataSendP olicy

BswServiceDep

BswTriggerDire ctImplementatio

VariationPointPr

*Class* **BswModuleDescription**

BSW module.

n

oxy

endency

serviceDep endency

triggerDire ctImpleme ntation

variationPo intProxy

197 of 250

\* aggr Describes the dependency to another BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=bswModuleDocumentation,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=expectedEntry, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr The various BswInternalBehaviors associated with

can be called by other modules. This includes "main" functions, interrupt routines, and callbacks.

**Tags:** atp.Splitkey=implementedEntry, variation

a BswModuleDescription can be distributed over several physical files. Therefore the aggregation is

the AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally

\* ref Specifies an entry provided by this module which

Replacement of providedEntry /

module. Replacement of outgoingCallback /

0..1 aggr This adds a documentation to the BSW module.

module.

Point.shortLabel

xml.sequenceOffset=20

variationPoint.shortLabel

\* ref Indicates an entry which is required by this

xml.sequenceOffset=6

requiredEntry.

Point.shortLabel

expectedCallback.

Point.shortLabel

«atpSplitable».

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by

— AUTOSAR CONFIDENTIAL —

chosen.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=65

**Tags:** xml.sequenceOffset=5

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

bswModul eDepende ncy

bswModul eDocumen tation

<span id="page-197-1"></span>expectedE ntry

<span id="page-197-0"></span>implement edEntry

internalBe havior

198 of 250

BswModuleDep

SwComponentD ocumentation

[BswModuleEntr](#page-200-0)

[BswModuleEntr](#page-200-0)

[BswInternalBeh](#page-193-0)

[avior](#page-193-0)

[y](#page-200-0)

[y](#page-200-0)

endency

\* aggr Specifies that this module provides a client server

module via the configuration of the BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

\* aggr Specifies a data prototype provided by this module in order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData

> of another or the same module via the configuration of the BSW Scheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

this module or cluster. It can be connected to the requiredModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via

\* aggr A set of modes which is owned and provided by

EcuAbstractionSwComponentType or ComplexDeviceDriverSwComponentType.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

EcuAbstractionSwComponentType or ComplexDeviceDriverSwComponentType.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

be connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated

and will be connected to the

Scheduler.

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=55

ports by an associated ServiceSwComponentType,

Point.shortLabel

Trigger \* aggr A Trigger released by this module or cluster. It can

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=35

xml.sequenceOffset=25

ServiceSwComponentType,

xml.sequenceOffset=45

entry which can be called from another parition or core.This entry is declared locally to this context

requiredClientServerEntry of another or the same

providedCli entServerE

providedD ata

providedM odeGroup

releasedTri gger

199 of 250

BswModuleClie ntServerEntry

[VariableDataPr](#page-248-1)

ModeDeclaratio nGroupPrototyp

e

[ototype](#page-248-1)

ntry

\* aggr Specifies that this module requires a client server

entry which can be implemented on another parition or core.This entry is declared locally to this context and will be connected to the

module via the configuration of the BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

in oder to be provided from another partition or core.The requiredData is declared locally to this context and will be connected to the providedData

\* aggr Specifies a data prototype required by this module

of another or the same module via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

certain mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster

an external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via

via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

\* aggr Specifies that this module or cluster depends on a

Scheduler.

Point.shortLabel

Point.shortLabel

Point.shortLabel

Trigger \* aggr Specifies that this module or cluster reacts upon

Point.shortLabel

**Table D.15: BswModuleDescription**

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=40

xml.sequenceOffset=30

xml.sequenceOffset=60

xml.sequenceOffset=50

providedClientServerEntry of another or the same

requiredCli entServerE

requiredDa

requiredM odeGroup

requiredTri gger

200 of 250

ta

BswModuleClie ntServerEntry

[VariableDataPr](#page-248-1)

ModeDeclaratio nGroupPrototyp

e

[ototype](#page-248-1)

ntry

*Class* **BswModuleEntry**

argument (ordered)

bswEntryKi

executionC ontext

functionPr ototypeEmi

isReentran

201 of 250

tter

t

nd

<span id="page-200-0"></span>or cluster.

*Attribute Type Mul. Kind Note*

BswEntryKindE

BswExecutionC

ontext

num

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Note* This class represents a single API entry (C-function prototype) into the BSW module

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

Time

service.

NameToken 0..1 attr This attribute is used to control the generation of

Boolean 1 attr Reentrancy from the viewpoint of function callers:

— AUTOSAR CONFIDENTIAL —

Interlink Header File.

callType BswCallType 1 attr The type of call associated with this service.

for "infixes" apply, see description of class BswImplementation.

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

**Tags:** atp.recommendedPackage=BswModuleEntrys

The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules

[SwServiceArg](#page-241-0) \* aggr An argument belonging to this BswModuleEntry.

**Stereotypes:** atpVariation

xml.sequenceOffset=45

considered as concrete.

0..1 attr This describes whether the entry is concrete or

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=30

1 attr Specifies the execution context which is required

**Tags:** vh.latestBindingTime=blueprintDerivation

abstract. If the attribute is missing the entry is

(in case of entries into this module) or guaranteed (in case of entries called from this module) for this

function prototypes. If set to "RTE", the RTE generates the function prototypes in the Module

again before is has finished.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Tags:** xml.sequenceOffset=15

• True: Enables the service to be invoked again, before the service has finished. • False: It is prohibited to invoke the service

• True: This calls a synchronous service, i.e. the service is completed when the call

• False: The service (on semantical level) may not be complete when the call returns.

It shall be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one

Boolean 1 attr Synchronicity from the viewpoint of function callers:

returnType [SwServiceArg](#page-241-0) 0..1 aggr The return type belonging to this bswModuleEntry.

role [Identifier](#page-55-2) 0..1 attr Specifies the role of the entry in the given context.

serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

<span id="page-201-0"></span>**Table D.16: BswModuleEntry**

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest *Note* This meta-class represents the ability to specify a build action.

[MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

BuildActionIoEle

ment

*Base* ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) BuildActionEntity, [Identifiable,](#page-221-0)

instance).

returns.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

used for proprietary identification.

1 attr Denotes the implementation policy as a standard

be specified on interface level because it determines the signature of the call.

**Tags:** xml.sequenceOffset=5

**Tags:** xml.sequenceOffset=35

\* aggr This represents the artifacts which are cated by

**Tags:** xml.sequenceOffset=-80

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

the processor.

[BuildAction](#page-201-0) \* ref This association specifies a set of follow up actions.

— AUTOSAR CONFIDENTIAL —

Interfaces of AUTOSAR basic software. For non-standardized interfaces, it can optionally be

function call, inline function or macro. This has to

isSynchron

swServiceI mplPolicy

createdDat

followUpAc

a

tion

202 of 250

*Class* **BuildAction**

SwServiceImplP olicyEnum

ous

\* aggr This represents the artifacts which are read by the

These actions must be finished before but necessarily immediately after the given action..

These actions need to be performed in the

\* aggr This denotes the data which are modifed by the

**Tags:** xml.sequenceOffset=-90

to denote parameters for the BuildActionEnvironment.

1 ref This represents the environment which is required to use the specified Processor.

processor.

[BuildAction](#page-201-0) \* ref This association specifies a set of predecessors.

specified order.

action.

<span id="page-202-1"></span>**Table D.17: BuildAction**

sdg Sdg \* aggr This represents a general data structure intended

<span id="page-202-0"></span>**Table D.18: BuildActionEnvironment**

*Note* This meta-class represents the ability to specify a manifest for processing artifacts. An example use case is the processing of ECUC parameter values.

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

chain.

Time

Time

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** atpVariation

\* aggr This represents a build action environment.

**Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=blueprintDerivation

**Tags:** vh.latestBindingTime=blueprintDerivation

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

buildAction [BuildAction](#page-201-0) \* aggr This represents a particular action in the build

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest

**Tags:** atp.recommendedPackage=BuildActionManifests

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

*Note* This meta-class represents the ability to specify a build action environment. *Base* ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

inputData BuildActionIoEle ment

ment

BuildActionIoEle

[BuildActionEnvir](#page-202-1)

[onment](#page-202-1)

*Class* **BuildActionEnvironment**

[Referrable](#page-232-1)

*Class* **BuildActionManifest**

*Attribute Type Mul. Kind Note*

xml.globalElement=false

*Attribute Type Mul. Kind Note*

[BuildActionEnvir](#page-202-1)

[onment](#page-202-1)

modifiedD ata

predecess orAction

requiredEn vironment

buildAction Environme

nt

203 of 250

[BuildAction](#page-201-0) \* ref This denots an Action which is to be executed as

[BuildAction](#page-201-0) \* ref This specifies the set of action which shall be

were performed.

startAction [BuildAction](#page-201-0) \* ref This specifies the list of actions to be performed at

**Table D.19: BuildActionManifest**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::ClientServerInterfaceToBsw

PortDefinedArguments matches the signature of the BswModuleEntry.

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) CollectableElement, [Identifiable,](#page-221-0) [Multilanguage](#page-226-0)

**Table D.20: ClientServerInterfaceToBswModuleEntryBlueprintMapping**

— AUTOSAR CONFIDENTIAL —

dedicated to.

BswModuleEntry.

**Stereotypes:** atpVariation

and the BswModuleEntry.

**Stereotypes:** atpVariation

BswModuleEntry blueprint in order to express the intended implementation of ClientServerOperations by specific BswModuleEntries under consideration of PortDefinedArguments. Such a mapping enables the formal check whether the number of arguments and the data types of arguments of the operation + additional

*Note* This represents a mapping between one ClientServerInterface blueprint and

**Tags:** atp.recommendedPackage=BlueprintMappingSets

[Referrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

*Class* **ClientServerInterfaceToBswModuleEntryBlueprintMapping**

ModuleEntryMapping

*Attribute Type Mul. Kind Note*

ClientServerInte

[ClientServerOp](#page-88-0) [erationBlueprint](#page-88-0) [Mapping](#page-88-0)

PortDefinedArg umentBlueprint

rface

part of the dynamic action set.

the beginning of the process.

**Tags:** xml.sequenceOffset=-90

<span id="page-203-0"></span>**Tags:** xml.sequenceOffset=-80

1 ref The referenced ClientServerInterface represents the client server interface the mapping is

1..\* aggr This specifies the operations used in the mapping

\* aggr This specifies the PortDefinedArguments used in

between the ClientServerInterface and the

**Tags:** vh.latestBindingTime=preCompileTime

the mapping between the ClientServerInterface

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

performed after all other actions in the manifest

dynamicAc

tearDownA ction

clientServe rInterface

<span id="page-203-2"></span>operationM apping

<span id="page-203-1"></span>portDefine dArgumen tBlueprint (ordered)

204 of 250

tion

*Class* **ClientServerOperation**

argument (ordered)

possibleErr

*Class* **Collection**

or

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-221-0)

<span id="page-204-0"></span>\* aggr An argument of this ClientServerOperation

**Tags:** vh.latestBindingTime=blueprintDerivation

**Stereotypes:** atpVariation

Time

<span id="page-204-1"></span>**Table D.21: ClientServerOperation**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Element

*Note* This meta-class specifies a collection of elements. A collection can be utilized to

Note that Collection is an ARElement. Therefore it is applicable e.g. for

Usually the category of a Collection is "SET". On the other hand, a Collection can also express an arbitrary relationship between elements. This is denoted by the

> 0..1 attr This attribute reflects how far the referenced objects are part of the collection.

> > **Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=60

collections can be nested.

the target end of the relation.

**Tags:** xml.sequenceOffset=40

particular instance is part of the collection.

Collection itself is collectable. Therefore

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

In case of category="RELATION" this represents

In this case the collection represents an association from "sourceElement" to

AtpFeature \* iref This instance ref supports the use case that a

*Base* [ARElement,](#page-186-2) ARObject, CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

<span id="page-204-2"></span>element [Identifiable](#page-221-0) \* ref This is an element in the collection. Note that

— AUTOSAR CONFIDENTIAL —

express additional aspects for a set of elements.

category "RELATION" (see also [TPS\_GST\_00347]).

EvaluatedVariant, even if this is not obvious.

**Tags:** atp.recommendedPackage=Collections

"targetElement" in the role "role".

[PackageableElement,](#page-229-1) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

autoCollect AutoCollectEnu m

collectedIn stance

205 of 250

ApplicationError \* ref Possible errors that may by raised by the referring operation.

[MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

[ArgumentDataP](#page-190-2)

[rototype](#page-190-2)

Collection

the collection. Note that the applicable semantics shall be mutually agreed between the two parties.

In particular it denotes the role of element in the

[Identifier](#page-55-2) 0..1 attr This attribute allows to denote a particular role of

[Identifiable](#page-221-0) \* ref Only if Category = "RELATION". This represents

AtpFeature \* iref Only if Category = "RELATION". This represents

Note that this is still independent of the technical implementation in data types. It only specifies the formula how the internal value corresponds to its physical pendant.

<span id="page-205-0"></span>**Table D.22: Collection**

*Note* This meta-class represents the ability to express the relationship between a physical

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

unit Unit 0..1 ref This is the physical unit of the Physical values for

**Table D.23: CompuMethod**

— AUTOSAR CONFIDENTIAL —

Compu 0..1 aggr This specifies the computation from internal

Compu 0..1 aggr This represents the computation from physical

values to physical values.

**Tags:** xml.sequenceOffset=80

values to the internal values.

**Tags:** xml.sequenceOffset=90

0..1 attr This property specifies, how the physical value

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

which the CompuMethod applies.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

shall be displayed e.g. in documents or measurement and calibration tools.

context of sourceElement.

the source of a relation.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=50

the source instance of a relation.

**Tags:** xml.sequenceOffset=70

<span id="page-205-1"></span>elementRo

<span id="page-205-2"></span>sourceEle ment

sourceInst ance

compuInter nalToPhys

compuPhy sToInternal

displayFor mat

206 of 250

*Class* **CompuMethod**

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

DisplayFormatS

tring

value and the mathematical representation.

**Tags:** atp.recommendedPackage=CompuMethods

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

le

*Class* **CompuScale**

*Base* ARObject

compuInve rseValue

compuScal eContents

207 of 250

desc MultiLanguage

aph

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

<span id="page-206-0"></span>computation method.

OverviewParagr

CompuScaleCo

ntents

*Note* This meta-class represents the ability to specify one segment of a segmented

0..1 aggr <desc> represents a general but brief description

supports the case that the scale is not reversible

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=70; xml.type Element=false; xml.typeWrapperElement=false

**Tags:** vh.latestBindingTime=preCompileTime

methods every COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to be summed up. The sum is

The processing has to be done in order of the

particular scale. The name can for example be used to derive a programming language identifier.

CompuScale. The name will be used as is for the code generation, therefore it needs to be unique

this type of COMPU-METHOD, that

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=60

0..1 aggr This represents the computation details of the

**Stereotypes:** atpVariation

COMPU-SCALES overlap.

COMPU-SCALE elements.

**Tags:** xml.sequenceOffset=35

**Tags:** xml.sequenceOffset=20

within the generation context.

**Tags:** xml.sequenceOffset=25

generators to get a C identifier for the

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

finally transmitted.

xml.sequenceOffset=40

of the object in question.

CompuConst 0..1 aggr This is the inverse value of the constraint. This

per se.

scale.

lowerLimit [Limit](#page-225-2) 0..1 attr This specifies the lower limit of the scale.

mask PositiveInteger 0..1 attr In difference to all the other computational

shortLabel [Identifier](#page-55-2) 0..1 attr This element specifies a short name for the

symbol [CIdentifier](#page-56-2) 0..1 attr The symbol, if provided, is used by code

— AUTOSAR CONFIDENTIAL —

upperLimit [Limit](#page-225-2) 0..1 attr This specifies the upper limit of a of the scale.

<span id="page-207-0"></span>**Table D.24: CompuScale**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::ImplicitCommunicationBehavior

*Note* This meta-class represents the ability to define requirements on the implicit

*Base* ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

*Class* **ConsistencyNeeds**

[Referrable](#page-232-1)

[roup](#page-209-0)

[roup](#page-209-0)

[DataPrototypeG](#page-209-0)

[DataPrototypeG](#page-209-0)

[RunnableEntity](#page-237-0)

[Group](#page-237-0)

dpgDoesN otRequire Coherency

dpgRequir esCoheren

regDoesN otRequireS tability

208 of 250

cy

communication behavior.

*Attribute Type Mul. Kind Note*

**Stereotypes:** atpVariation

\* aggr This group of VariableDataPrototypes does not

communication behavior.

Point.shortLabel

coherent manner.

Point.shortLabel

Point.shortLabel

behavior.

— AUTOSAR CONFIDENTIAL —

require coherency with respect to the implicit

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

stability with respect to the implicit communication

\* aggr This group of RunnableEntities does not require

communication behavior, i.e. all read and write access to VariableDataPrototypes in the DataPrototypeGroup by the RunnableEntitys of the RunnableEntityGroup need to be handled in a

\* aggr This group of VariableDataPrototypes requires coherency with respect to the implicit

xml.sequenceOffset=50

**Tags:** vh.latestBindingTime=preCompileTime

\* aggr This group of RunnableEntities requires stability

VariableDataPrototypes in the

stable manner.

Point.shortLabel

\* aggr This represents a particular blueprint of

**Stereotypes:** atpVariation

consistencyNeeds. Note that it is

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=30; xml.type Element=false; xml.typeWrapperElement=false

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Table D.25: ConsistencyNeeds**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintDedicated::

**Tags:** atp.recommendedPackage=ConsistencyNeedsBlueprintSets *Base* [ARElement,](#page-186-2) ARObject, CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

<span id="page-208-1"></span>**Table D.26: ConsistencyNeedsBlueprintSet**

*Note* This meta class represents the ability to specify a set of blueprint for

with respect to the implicit communication behavior, i.e. all read and write access to

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

<span id="page-208-0"></span>vh.latestBindingTime=preCompileTime

DataPrototypeGroup by the RunnableEntitys of the RunnableEntityGroup need to be handled in a

regRequire sStability

<span id="page-208-2"></span>consistenc yNeeds

dataConstr Rule

209 of 250

[RunnableEntity](#page-237-0)

*Class* **ConsistencyNeedsBlueprintSet**

ConsistencyNeeds.

[ConsistencyNee](#page-207-0)

[ds](#page-207-0)

*Class* **DataConstr**

ConsistencyNeedsBlueprintSet

[PackageableElement,](#page-229-1) [Referrable](#page-232-1)

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to specify constraints on data.

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

**Table D.27: DataConstr**

— AUTOSAR CONFIDENTIAL —

DataConstrRule \* aggr This is one particular rule within the data constraints.

**Tags:** atp.recommendedPackage=DataConstrs

*Attribute Type Mul. Kind Note*

[Group](#page-237-0)

*Class* **DataFormatTailoring**

*Base* ARObject

[ng](#page-137-5)

*Class* **DataPrototypeGroup**

<span id="page-209-3"></span>classTailori

<span id="page-209-4"></span>constraintT ailoring

dataProtot ypeGroup

implicitDat aAccess

210 of 250

ng

<span id="page-209-2"></span>FormatTailoring

exchange point.

[ConstraintTailori](#page-137-5)

*Attribute Type Mul. Kind Note*

the collection can be nested.

*Attribute Type Mul. Kind Note*

[DataPrototypeG](#page-209-0)

[VariableDataPr](#page-248-1)

[roup](#page-209-0)

[ototype](#page-248-1)

*Class* **DataTypeMappingSet**

*Attribute Type Mul. Kind Note*

[MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Note* This class collects all rules that tailor the AUTOSAR templates for a specific data

[ClassTailoring](#page-122-0) \* aggr Specification of tailorings of Meta Classes

<span id="page-209-0"></span>**Table D.28: DataFormatTailoring**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::ImplicitCommunicationBehavior *Note* This meta-class represents the ability to define a collection of DataPrototypes that are

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-221-0)

subject to the formal definition of implicit communication behavior. The definition of

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

\* aggr Specification of tailorings of Constraints that are not explicitly owned by any Meta-Class

\* iref This represents the ability to define nested groups

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

VariableDataPrototypes that belong to the

of VariableDataPrototypes.

**Stereotypes:** atpVariation

enclosing DataPrototypeGroup

**Stereotypes:** atpVariation

\* iref This represents a collection of

<span id="page-209-1"></span>**Table D.29: DataPrototypeGroup**

ImplementationDataTypes. In addition, it can contain mappings between

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* This class represents a list of mappings between ApplicationDataTypes and

ImplementationDataTypes and ModeDeclarationGroups.

**Tags:** atp.recommendedPackage=DataTypeMappingSets *Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

DataTypeMap \* aggr This is one particular association between an

documentation. Standalone means, that such a documentation is not embedded in another ARElement or identifiable object. The standalone documentation is an entity of its own which denotes its context by reference to other objects and instances.

<span id="page-210-1"></span>**Table D.30: DataTypeMappingSet**

*Base* [ARElement,](#page-186-2) ARObject, CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

**Table D.31: Documentation**

*Note* This class represents a documentation block. It is made of basic text structure

figure MlFigure 0..1 aggr This represents a figure in the documentation

block.

— AUTOSAR CONFIDENTIAL —

defList DefList 0..1 aggr This represents a definition list in the

elements which can be displayed in a table cell.

*Package* M2::AUTOSARTemplates::GenericStructure::DocumentationOnM1 *Note* This meta-class represents the ability to handle a so called standalone

**Tags:** atp.recommendedPackage=Documentations

[PackageableElement,](#page-229-1) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

*Class* **atpMixed DocumentationBlock** *Package* M2::MSR::Documentation::BlockElements

*Attribute Type Mul. Kind Note*

PredefinedChap

ApplicationDataType and its ImplementationDataType.

\* aggr This is one particular association between an ModeDeclarationGroup and its ImplementationDataType.

\* aggr This is the context of the particular documentation.

0..1 aggr This is the content of the documentation related to

<span id="page-210-0"></span>**Tags:** xml.sequenceOffset=200

the specified contexts.

documentation block.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

xml.sequenceOffset=70

xml.sequenceOffset=40

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

dataTypeM

modeRequ estTypeMa ModeRequestT

ypeMap

*Class* **Documentation**

context Documentation Context

ter

*Base* ARObject

211 of 250

documenta tionConten

t

ap

p

formula MlFormula 0..1 aggr This is a formula in the definition block.

list List 0..1 aggr This represents numbered or unnumbered list.

note Note 0..1 aggr This represents a note in the text flow.

<span id="page-211-0"></span>trace [TraceableText](#page-31-0) 0..1 aggr This represents traceable text in the

labeledList LabeledList 0..1 aggr This represents a labeled list.

msrQuery P2

structured Req

212 of 250

p MultiLanguageP aragraph

verbatim MultiLanguageV erbatim

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

xml.sequenceOffset=30

DocumentationBlock.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

xml.sequenceOffset=100

**Stereotypes:** atpVariation

0..1 aggr This represents one particular verbatim text.

**Stereotypes:** atpVariation

xml.sequenceOffset=20

xml.sequenceOffset=90

xml.sequenceOffset=10

xml.sequenceOffset=80

0..1 aggr This is one particular paragraph.

[StructuredReq](#page-31-1) 0..1 aggr This aggregation supports structured

block.

**Table D.32: DocumentationBlock**

— AUTOSAR CONFIDENTIAL —

MsrQueryP2 0..1 aggr This represents automatically contributed contents

xml.sequenceOffset=50

xml.sequenceOffset=60

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

provided by an msrquery in the context of

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

documentation block. This allows to specify requirements/constraints in any documentation

The kind of the trace is specified in the category.

requirements embedded in a documentation block.

*Class* **atpVariation EcucAbstractStringParamDef (abstract)**

**Tags:** vh.latestBindingTime=codeGenerationTime

maxLength PositiveInteger 0..1 attr Max length allowed for this string. minLength PositiveInteger 0..1 attr Min length allowed for this string.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

the specified references will actually be used.

**Tags:** xml.sequenceOffset=0

*Attribute Type Mul. Kind Note*

*Note* Abstract class that is used to collect the common properties for StringParamDefs, LinkerSymbolDef, FunctionNameDef and MultilineStringParamDefs.

*Base* ARObject, AtpDefinition, EcucCommonAttributes, EcucDefinitionElement, [Ecuc](#page-218-0) [ParameterDef,](#page-218-0) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

**Table D.33: EcucAbstractStringParamDef**

*Note* Configuration parameter type for Boolean. Allowed values are true and false.

*Base* ARObject, AtpDefinition, EcucCommonAttributes, EcucDefinitionElement, [Ecuc](#page-218-0) [ParameterDef,](#page-218-0) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

> Boolean 0..1 attr Default value of the boolean configuration parameter.

> > **Table D.34: EcucBooleanParamDef**

*Note* Specify alternative references where in the ECU Configuration description only one of

*Base* ARObject, AtpDefinition, EcucAbstractInternalReferenceDef, EcucAbstractReference

— AUTOSAR CONFIDENTIAL —

Def, EcucCommonAttributes, EcucDefinitionElement, [Identifiable,](#page-221-0) [Multilanguage](#page-226-0)

VerbatimString 0..1 attr Default value of the string configuration parameter.

0..1 attr This represents the regular expression which shall

atpVariation: [RS\_ECUC\_00083]

**Tags:** vh.latestBindingTime=codeGenerationTime

**Stereotypes:** atpVariation

\* ref All the possible parameter containers for the reference are specified.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Stereotypes:** atpUriDef

be used to validate the string parameter value.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

atpVariation: [RS\_ECUC\_0083]

*Attribute Type Mul. Kind Note*

RegularExpress

*Class* **EcucBooleanParamDef**

*Class* **EcucChoiceReferenceDef**

destination [EcucContainerD](#page-213-0) [ef](#page-213-0)

213 of 250

[Referrable,](#page-226-0) [Referrable](#page-232-1) *Attribute Type Mul. Kind Note*

ion

defaultValu

regularExp ression

defaultValu

e

e

<span id="page-213-0"></span>**Table D.35: EcucChoiceReferenceDef**

*Note* Base class used to gather common attributes of configuration container definitions.

\* ref Several destinationUris can be defined for an

\* aggr Specifies which MultiplicityConfigurationClass this container is available for which

then this aggregation is mandatory.

EcucUriReferenceDefs.

**Stereotypes:** atpUriDef

Category

LASSES

means no.

<span id="page-213-1"></span>**Table D.36: EcucContainerDef**

Boolean 0..1 attr Used to define whether the value element for this

Boolean 0..1 attr Indicates if a container may have different number

EcucContainerDef. With such destinationUris an EcucContainerDef is applicable for several

ConfigurationVariant. This aggregation is optional

STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION,

**Tags:** xml.namePlural=MULTIPLICITY-CONFIG-C

if the surrounding EcucModuleDef has the

of instances in different post-build variants (previously known as post-build selectable configuration sets). TRUE means yes, FALSE

definition shall be provided with an index.

1 ref Reference to the definition of this Container in the ECU Configuration Parameter Definition.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Tags:** xml.sequenceOffset=-10

*Base* ARObject, AtpDefinition, EcucDefinitionElement, [Identifiable,](#page-221-0) [Multilanguage](#page-226-0)

*Class* **EcucContainerDef (abstract)**

EcucDestination

EcucMultiplicity ConfigurationCl

UriDef

ass

*Class* **EcucContainerValue**

definition [EcucContainerD](#page-213-0) [ef](#page-213-0)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mul. Kind Note*

*Note* Represents a Container definition in the ECU Configuration Description.

*Base* ARObject, EcucIndexableValue, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

— AUTOSAR CONFIDENTIAL —

destination

multiplicity ConfigClas

postBuildV ariantMulti plicity

requiresInd

214 of 250

ex

Uri

s

[Referrable,](#page-226-0) [Referrable](#page-232-1) *Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

\* aggr Aggregates all ECU Configuration Values within

atpVariation: [RS\_ECUC\_00079]

vh.latestBindingTime=postBuild

\* aggr Aggregates all References with this container.

atpVariation: [RS\_ECUC\_00079]

vh.latestBindingTime=postBuild

atpVariation: [RS\_ECUC\_00078]

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=definition, shortName,

\* aggr Aggregates all sub-containers within this

variationPoint.shortLabel vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=definition, variationPoint.short

**Tags:** atp.Splitkey=definition, variationPoint.short

this Container.

Label

Label

<span id="page-214-0"></span>**Table D.37: EcucContainerValue**

*Note* This represents the anchor point of an ECU Configuration Parameter Definition within

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

module [EcucModuleDef](#page-216-0) 1..\* ref References to the module definitions of individual

**Table D.38: EcucDefinitionCollection**

— AUTOSAR CONFIDENTIAL —

software modules.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Tags:** atp.recommendedPackage=EcucDefinitionCollections *Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

container.

parameter Value

referenceV alue

subContai ner

215 of 250

[EcucParameter](#page-218-1)

EcucAbstractRe ferenceValue

[EcucContainerV](#page-213-1)

*Class* **EcucDefinitionCollection**

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

the AUTOSAR templates structure.

*Attribute Type Mul. Kind Note*

[alue](#page-213-1)

[Value](#page-218-1)

*Class* **EcucEnumerationParamDef**

defaultValu

defaultValu

216 of 250

e

literal EcucEnumerati

onLiteralDef

*Class* **EcucFloatParamDef**

e

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Note* Configuration parameter type for Float.

**Tags:** xml.sequenceOffset=0

*Attribute Type Mul. Kind Note*

*Base* ARObject, AtpDefinition, EcucCommonAttributes, EcucDefinitionElement, [Ecuc](#page-218-0) [ParameterDef,](#page-218-0) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

[Identifier](#page-55-2) 0..1 attr Default value of the enumeration configuration

the category

**Table D.39: EcucEnumerationParamDef**

*Base* ARObject, AtpDefinition, EcucCommonAttributes, EcucDefinitionElement, [Ecuc](#page-218-0) [ParameterDef,](#page-218-0) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

max [Limit](#page-225-2) 0..1 attr Max value allowed for the parameter defined.

min [Limit](#page-225-2) 0..1 attr Min value allowed for the parameter defined.

**Table D.40: EcucFloatParamDef**

— AUTOSAR CONFIDENTIAL —

Float 0..1 attr Default value of the float configuration parameter.

atpVariation: [RS\_ECUC\_00083]

atpVariation: [RS\_ECUC\_00084]

atpVariation: [RS\_ECUC\_00084]

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

parameter. This string needs to be one of the

enumeration parameter. This aggregation is optional if the surrounding EcucModuleDef has

STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION

literals specified for this enumeration.

then this aggregation is mandatory.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

\* aggr Aggregation on the literals used to define this

*Note* Configuration parameter type for Enumeration.

**Tags:** xml.sequenceOffset=0

*Attribute Type Mul. Kind Note*

*Class* **EcucIntegerParamDef**

*Class* **EcucModuleDef**

apiService Prefix

217 of 250

[Element,](#page-229-1) [Referrable](#page-232-1) *Attribute Type Mul. Kind Note*

defaultValu

e

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Base* ARObject, AtpDefinition, EcucCommonAttributes, EcucDefinitionElement, [Ecuc](#page-218-0) [ParameterDef,](#page-218-0) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

max UnlimitedInteger 0..1 attr Max value allowed for the parameter defined.

min UnlimitedInteger 0..1 attr Min value allowed for the parameter defined.

<span id="page-216-0"></span>**Table D.41: EcucIntegerParamDef**

*Note* Used as the top-level element for configuration definition for Software Modules,

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) AtpDefinition, Collectable

Element, EcucDefinitionElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Packageable](#page-229-1)

apiServicePrefix.

described with this attribute.

[CIdentifier](#page-56-2) 0..1 attr For CDD modules this attribute holds the

— AUTOSAR CONFIDENTIAL —

including BSW and RTE as well as ECU Infrastructure.

**Tags:** atp.recommendedPackage=EcucModuleDefs

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

UnlimitedInteger 0..1 attr Default value of the integer configuration parameter.

atpVariation: [RS\_ECUC\_00083]

atpVariation: [RS\_ECUC\_00084]

atpVariation: [RS\_ECUC\_00084]

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

The shortName of the module definition of a Complex Driver is always "Cdd". Therefore for CDD modules the module apiServicePrefix is

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

*Note* Configuration parameter type for Integer.

*Attribute Type Mul. Kind Note*

**Tags:** xml.sequenceOffset=0

1..\* aggr Aggregates the top-level container definitions of this specific module definition.

variants (previously known as post-build

selectable configuration sets). TRUE means yes,

Module Definition to the Standardized Module Definition it refines. In case this EcucModuleDef

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this

VENDOR\_SPECIFIC\_MODULE\_DEFINITION

supported by this software module. This attribute is optional if the EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION

EcucModuleDef has the category

this reference is mandatory.

\* attr Specifies which ConfigurationVariants are

then this attribute is mandatory.

atpVariation: [RS\_ECUC\_00080]

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Stereotypes:** atpVariation

**Stereotypes:** atpUriDef

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=11

Boolean 0..1 attr Indicates if a module supports different post-build

[EcucModuleDef](#page-216-0) 0..1 ref Optional reference from the Vendor Specific

**Table D.42: EcucModuleDef**

value Numerical 1 attr Value which is subject to variant handling.

**Table D.43: EcucNumericalParamValue**

— AUTOSAR CONFIDENTIAL —

FALSE means no.

has the category

container [EcucContainerD](#page-213-0) [ef](#page-213-0)

postBuildV ariantSupp

<span id="page-217-0"></span>refinedMod uleDef

supported ConfigVari EcucConfigurati onVariantEnum

*Class* **EcucNumericalParamValue**

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding the value which is subject to variant handling. *Base* ARObject, EcucIndexableValue, [EcucParameterValue](#page-218-1)

ant

218 of 250

ort

*Class* **EcucParameterDef (abstract)**

derivation EcucDerivation

symbolicN ameValue

219 of 250

Specification

*Class* **EcucParameterValue (abstract)**

*Base* ARObject, EcucIndexableValue

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Common class to all types of configuration values.

<span id="page-218-0"></span>types defined as subclasses.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Note* Abstract class used to define the similarities of all ECU Configuration Parameter

Boolean 1 attr Specifies that this parameter's value is used,

these values.

<span id="page-218-1"></span>**Table D.44: EcucParameterDef**

annotation Annotation \* aggr Possibility to provide additional notes while

— AUTOSAR CONFIDENTIAL —

parameter to "true".

mere design notes.

**Tags:** xml.sequenceOffset=10

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

withAuto Boolean 0..1 attr Specifies whether it shall be allowed on the value

0..1 aggr A derivation of a Configuration Parameter value

to specify the computational rules.

specification for more details.

can be specified by an informal Calculation Formula or by a formal language that can be used

a symbolic name definition. See chapter "Representation of Symbolic Names" in Ecuc

implicit updated values might require a

together with the aggregating container, to derive

side to specify this parameter value as "AUTO".

If withAuto is "true" it shall be possible to set the "isAutoValue" attribute of the respective parameter to "true". This means that the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These

re-generation of other modules which reference

If withAuto is "false" it shall not be possible to set the "isAutoValue" attribute of the respective

If withAuto is not present the default is "false".

defining the ECU Configuration Parameter Values. These are not intended as documentation but are

*Base* ARObject, AtpDefinition, EcucCommonAttributes, EcucDefinitionElement,

1 ref Reference to the definition of this

Boolean 0..1 attr If withAuto is set to "true" for this parameter

these values.

**Table D.45: EcucParameterValue**

*Note* Specify references within the ECU Configuration Description between parameter

*Base* ARObject, AtpDefinition, EcucAbstractInternalReferenceDef, EcucAbstractReference

**Table D.46: EcucReferenceDef**

*Note* This meta-class specifies that the implementation of the reference is done using a symbolic name defined by the referenced Container's shortName. *Base* ARObject, AtpDefinition, EcucAbstractInternalReferenceDef, EcucAbstractReference

**Table D.47: EcucSymbolicNameReferenceDef**

— AUTOSAR CONFIDENTIAL —

Def, EcucCommonAttributes, EcucDefinitionElement, [Identifiable,](#page-221-0) [Multilanguage](#page-226-0)

Def, EcucCommonAttributes, EcucDefinitionElement, [Identifiable,](#page-221-0) [Multilanguage](#page-226-0)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

EcucParameterValue subclasses in the ECU

definition the isAutoValue can be set to "true". If isAutoValue is set to "true" the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These

re-generation of other modules which reference

If isAutoValue is not present the default is "false".

Configuration Parameter Definition.

implicit updated values might require a

**Tags:** xml.sequenceOffset=20

1 ref Exactly one reference to a parameter container is

1 ref Exactly one reference to a parameter container is

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

allowed as destination.

**Stereotypes:** atpUriDef

allowed as destination.

**Stereotypes:** atpUriDef

**Tags:** xml.sequenceOffset=-10

definition [EcucParameter](#page-218-0) [Def](#page-218-0)

*Class* **EcucReferenceDef**

destination [EcucContainerD](#page-213-0) [ef](#page-213-0)

destination EcucParamConf

220 of 250

ContainerDef

containers.

[Referrable,](#page-226-0) [Referrable](#page-232-1) *Attribute Type Mul. Kind Note*

*Class* **EcucSymbolicNameReferenceDef**

[Referrable,](#page-226-0) [Referrable](#page-232-1) *Attribute Type Mul. Kind Note*

isAutoValu

e

*Class* **EcucTextualParamValue**

*Class* **EcucUriReferenceDef**

destination

221 of 250

Uri

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding a value which is not subject to variation. *Base* ARObject, EcucIndexableValue, [EcucParameterValue](#page-218-1)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

system extract or ECU-extract.

*Attribute Type Mul. Kind Note*

by a RootSwCompositionPrototype.

**Tags:** atp.recommendedPackage=FlatMaps

value VerbatimString 1 attr Value of the parameter, not subject to variant

**Table D.48: EcucTextualParamValue**

*Note* Definition of reference with a destination that is specified via a destinationUri. With

*Base* ARObject, AtpDefinition, EcucAbstractInternalReferenceDef, EcucAbstractReference

<span id="page-220-0"></span>**Table D.49: EcucUriReferenceDef**

RootSwCompositionPrototype for which it is used, i.e. it can be applied to a system,

An instance of FlatMap may also be used in a preliminary context, e.g. in the scope of a software component before integration into a system. In this case it is not referred

*Note* Contains a flat list of references to software objects. This list is used to identify instances and to resolve name conflicts. The scope is given by the

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

handling.

such a reference it is possible to define a reference to a EcucContainerDef in a different module independent from the concrete definition of the target container.

Def, EcucCommonAttributes, EcucDefinitionElement, [Identifiable,](#page-221-0) [Multilanguage](#page-226-0)

1 ref Any EcucContainerDef with a destinationUri that is

here defines a valid target.

**Stereotypes:** atpUriDef

identical to the destinationUri that is referenced

*Attribute Type Mul. Kind Note*

[Referrable,](#page-226-0) [Referrable](#page-232-1) *Attribute Type Mul. Kind Note*

EcucDestination

UriDef

*Class* **FlatMap**

1..\* aggr A descriptor instance aggregated in the flat map.

distributed over several files.

vh.latestBindingTime=postBuild

Point.shortLabel

borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-221-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData AdminData 0..1 aggr This represents the administrative data for the

— AUTOSAR CONFIDENTIAL —

paragraph) description what the object in question

intended to be collected into overview tables. This property helps a human reader to identify the

More elaborate documentation, (in particular how

is about. It is only one paragraph! Desc is

the object is built or used) should go to

semantics of the Identifiable. It affects the expected existence of attributes and the

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

applicability of constraints.

identifiable object.

<span id="page-221-0"></span>**Table D.50: FlatMap**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

The variation point accounts for the fact, that the system in scope can be subject to variability, and thus the existence of some instances is variable.

The aggregation has been made splitable because the content might be contributed by different stakeholders at different times in the workflow. Plus, the overall size might be so big that eventually it becomes more manageable if it is

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

instance FlatInstanceDes criptor

*Class* **Identifiable (abstract)**

<span id="page-221-2"></span>desc MultiLanguage

222 of 250

aph

contain Identifiables.

OverviewParagr

*Attribute Type Mul. Kind Note*

*Base* ARObject, [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

defining a model element (e.g. the ECU

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

a DocumentationBlock.

0..1 aggr This represents more information about how the

Configuration Parameter Values). These are not intended as documentation but are mere design

object in question is built or is used. Therefore it is

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

**Tags:** xml.attribute=true

<span id="page-222-1"></span>**Table D.51: Identifiable**

AutosarDataType, CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

— AUTOSAR CONFIDENTIAL —

String 0..1 attr Specifies the profile which the array will follow in

case this data type is a variable size array.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* Describes a reusable data type on the implementation level. This will typically

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) AtpClassifier, AtpType,

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

annotation Annotation \* aggr Possibility to provide additional notes while

uuid String 0..1 attr The purpose of this attribute is to provide a

<span id="page-222-0"></span>introductio

[Documentation](#page-210-0)

*Class* **ImplementationDataType**

dynamicAr raySizePro

file

223 of 250

correspond to a typedef in C-code.

[PackageableElement,](#page-229-1) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

[Block](#page-210-0)

n

notes.

\* aggr Specifies an element of an array, struct, or union

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

AUTOSAR toolchain is supposed to trigger data

object. If no lcState is given then the default life cycle state of LifeCycleInfoSet is assumed.

periodBegin is given then the default period begin

does not have the denoted life cycle state lcState any more. If no periodEnd is given then the default period begin of LifeCycleInfoSet is assumed.

• why the element was given the specified life

the denoted life cycle state lcState. If no

• the semantics of useInstead

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

of LifeCycleInfoSet is assumed.

data type.

SymbolProps 0..1 aggr This represents the SymbolProps for the

<span id="page-223-1"></span>**Table D.52: ImplementationDataType**

*Note* LifeCycleInfo describes the life cycle state of an element together with additional

<span id="page-223-0"></span>lcObject [Referrable](#page-232-1) 1 ref Element(s) have the life cycle as described in

lcState [LifeCycleState](#page-225-0) 0..1 ref This denotes the particular state assigned to the

periodEnd LifeCyclePeriod 0..1 aggr Expiry date, i.e. end point of period the element

— AUTOSAR CONFIDENTIAL —

lcState.

LifeCyclePeriod 0..1 aggr Starting point of period in which the element has

0..1 aggr Remark describing for example

cycle

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

information like what to use instead

*Attribute Type Mul. Kind Note*

NameToken 0..1 attr This attribute is used to control which part of the

type definitions.

The aggregation of

**Stereotypes:** atpVariation

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

subElemen t (ordered)

symbolPro

typeEmitte

periodBegi

224 of 250

n

ps

r

Implementation DataTypeEleme

nt

*Class* **LifeCycleInfo**

*Base* ARObject

remark [Documentation](#page-210-0) [Block](#page-210-0)

<span id="page-224-1"></span>useInstead [Referrable](#page-232-1) \* ref Element(s) that should be used instead of the one

<span id="page-224-0"></span>**Table D.53: LifeCycleInfo**

*Note* This meta class represents the ability to attach a life cycle information to a particular

*Base* [ARElement,](#page-186-2) ARObject, CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

If no period is specified, the life cycle state applies forever.

**Tags:** atp.recommendedPackage=LifeCycleInfoSets

The information can be defined for a particular period. This supports the definition of

[LifeCycleState](#page-225-0) 1 ref This denotes the default life cycle state. To be

LifeCyclePeriod 0..1 aggr Default starting point of period in which all the

individually.

information.

[LifeCycleInfo](#page-223-1) \* aggr This represents one particular life cycle

**Table D.54: LifeCycleInfoSet**

— AUTOSAR CONFIDENTIAL —

LifeCyclePeriod 0..1 aggr Default expiry date, i.e. default end point of period

lifeCycleInfo individually.

current life cycle info set.

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

[PackageableElement,](#page-229-1) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

*Class* **LifeCycleInfoSet**

<span id="page-224-2"></span>defaultLcSt

defaultPeri odBegin

defaultPeri odEnd

lifeCycleInf

usedLifeCy cleStateDe finitionGro

o

up

225 of 250

ate

set of elements.

transition plans.

[LifeCycleStateD](#page-225-1) [efinitionGroup](#page-225-1)

denoted in referrable.

Only relevant in case of life cycle states lcState

used in all LifeCycleInfo elements within the LifeCycleInfoSet if no life cycle state is stated there explicitly. I.e. the defaultLcState can be

specified lifeCycleInfo apply. Note that the default period can be overridden for each lifeCycleInfo

for which all specified lifeCycleInfo apply. Note that the default period can be overridden for each

overwritten in LifeCycleInfo elements.

1 ref This denotes the life cycle states applicable to the

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

unlike "valid". In case there are multiple references the exact semantics must be individually described in the remark.

*Class* **LifeCycleState**

*Primitive* **Limit**

<span id="page-225-3"></span>intervalTyp

226 of 250

e

<span id="page-225-2"></span>Types

m

<span id="page-225-0"></span>[Referrable](#page-232-1)

*Attribute Type Mul. Kind Note* – – – – –

*Class* **LifeCycleStateDefinitionGroup**

particular life cycle.

*Attribute Type Mul. Kind Note*

*Attribute Datatype Mul. Kind Note*

IntervalTypeEnu

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

*Note* This meta class represents one particular state in the LifeCycle.

*Base* ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

*Note* This meta class represents the ability to define the states and properties of one

**Tags:** atp.recommendedPackage=LifeCycleStateDefintionGroups *Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

lcState [LifeCycleState](#page-225-0) \* aggr Describes a single life cycle state of this life cycle

**Table D.56: LifeCycleStateDefinitionGroup**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

E]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN; xml.xsd.type=string

*Note* This class represents the ability to express a numerical limit. Note that this is in fact a NumericalVariationPoint but has the additional attribute intervalType.

> **Tags:** xml.xsd.customType=LIMIT-VALUE; xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9][0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([e

> > **Table D.57: Limit**

— AUTOSAR CONFIDENTIAL —

state definition group.

0..1 attr This specifies the type of the interval. If the

**Tags:** xml.attribute=true

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

as "CLOSED".

attribute is missing the interval shall be considered

<span id="page-225-1"></span>**Table D.55: LifeCycleState**

*Class* **ModeDeclarationGroup**

[Referrable](#page-232-1)

ModeDeclaratio

ModeErrorBeha

ModeErrorBeha

*Class* **MultilanguageReferrable (abstract)**

*Attribute Type Mul. Kind Note*

*Base* ARObject, [Referrable](#page-232-1)

ongName

<span id="page-226-1"></span>longName MultilanguageL

227 of 250

initialMode ModeDeclaratio n

n

vior

vior

modeDecl aration

modeMana gerErrorBe havior

modeTran sition

modeUser ErrorBeha vior

onTransitio nValue

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified.

CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1)

occurred.

Time

mode user).

ModeTransition \* aggr This represents the avaliable ModeTransitions of

manager).

namespace borders). They also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In

headline.

**Table D.59: MultilanguageReferrable**

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr The value of this attribute shall be taken into

<span id="page-226-0"></span>**Table D.58: ModeDeclarationGroup**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Instances of this class can be referred to by their identifier (while adhering to

particular it does not contain other Referrables.

<span id="page-226-2"></span>1 ref The initial mode of the ModeDeclarationGroup.

1..\* aggr The ModeDeclarations collected in this ModeDeclarationGroup.

**Stereotypes:** atpVariation

0..1 aggr This represents the ability to define the error

the ModeDeclarationGroup

0..1 aggr This represents the definition of the error behavior

account by the RTE generator for

0..1 aggr This specifies the long name of the object. Long

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

name is targeted to human readers and acts like a

the transition between two statuses.

This mode is active before any mode switches

**Tags:** vh.latestBindingTime=blueprintDerivation

behavior expected by the mode manager in case of errors on the mode user side (e.g. terminated

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode

programmatically representing a value used for

**Tags:** atp.recommendedPackage=ModeDeclarationGroups *Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) AtpClassifier, AtpType,

*Class* **NonqueuedReceiverComSpec**

aliveTimeo

enableUpd

handleDat aStatus

handleNev erReceive

handleTim eoutType

timeoutSu bstitutionV alue

228 of 250

HandleTimeout

ValueSpecificati

Enum

initValue ValueSpecificati on

on

d

ate

ut

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

TimeValue 1 attr Specify the amount of time (in seconds) after

timing description.

Boolean 1 attr This attribute controls whether application code is

Boolean 0..1 attr If this attribute is set to true than the Rte\_IStatus

updated.

filter DataFilter 0..1 aggr The applicable filter algorithm for filtering the value

Boolean 1 attr This attribute specifies whether for the

cleared.

used.

**Table D.60: NonqueuedReceiverComSpec**

— AUTOSAR CONFIDENTIAL —

<span id="page-227-0"></span>which the software component (via the RTE) needs to be notified if the corresponding data item have not been received according to the specified

If the aliveTimeout attribute is 0 no timeout

entitled to check whether the value of the corresponding VariableDataPrototype has been

API shall exist. If the attribute does not exist or is set to false then the Rte\_IStatus API may still exist in response to the existence of further conditions.

corresponding VariableDataPrototype the "never received" flag is available. If yes, the RTE is supposed to assume that initially the

VariableDataPrototype has not been received

corresponding VariableDataPrototype the flag is

• If the value of this attribute is set to "true"

• If set to "false", the RTE shall not support the "never received" functionality for the corresponding VariableDataPrototype.

component is not yet initialized. If the sender also specifies an initial value the receiver's value will be

before. After the first reception of the

the flag is required.

1 attr This attribute controls the behavior with respect to

the handling of timeouts.

0..1 aggr Initial value to be used in case the sending

0..1 aggr This attribute represents the substitution value applicable in the case of a timeout.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

monitoring shall be performed.

of the corresponding dataElement.

*Note* Communication attributes specific to non-queued receiving.

*Base* ARObject, [RPortComSpec,](#page-231-1) ReceiverComSpec

*Attribute Type Mul. Kind Note*

*Class* **NonqueuedSenderComSpec**

*Class* **PPortComSpec (abstract)**

*Base* ARObject, [PPortComSpec,](#page-228-1) SenderComSpec *Attribute Type Mul. Kind Note*

side)

<span id="page-228-4"></span>initValue ValueSpecificati on

*Base* ARObject

*Class* **PPortPrototype**

*Class* **PRPortPrototype**

PortPrototype.

[Prototype,](#page-230-0) [Referrable](#page-232-1) *Attribute Type Mul. Kind Note*

providedInt erface

providedR equiredInte rface

229 of 250

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* This kind of PortPrototype can take the role of both a required and a provided

*Base* ARObject, AbstractProvidedPortPrototype, AbstractRequiredPortPrototype, [Atp](#page-44-1)

**Table D.64: PRPortPrototype**

— AUTOSAR CONFIDENTIAL —

[Blueprintable,](#page-44-1) AtpFeature, AtpPrototype, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Port](#page-230-0)

[PortInterface](#page-229-0) 1 tref This represents the PortInterface used to type the PRPortPrototype

**Stereotypes:** isOfType

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

*Base* ARObject, AbstractProvidedPortPrototype, [AtpBlueprintable,](#page-44-1) AtpFeature, Atp

*Note* Component port providing a certain port interface.

sender-receiver communication patterns.

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

*Note* Communication attributes of a provided PortPrototype. This class will contain

*Note* Communication attributes for non-queued sender/receiver communication (sender

<span id="page-228-1"></span>**Table D.61: NonqueuedSenderComSpec**

<span id="page-228-0"></span>**Table D.62: PPortComSpec**

Prototype, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PortPrototype,](#page-230-0) [Referrable](#page-232-1)

**Stereotypes:** isOfType

[PortInterface](#page-229-0) 1 tref The interface that this port provides.

<span id="page-228-2"></span>**Table D.63: PPortPrototype**

attributes that are valid for all kinds of provide ports, independent of client-server or

<span id="page-228-3"></span>1 aggr Initial value to be sent if sender component is not

yet fully initialized, but receiver needs data already.

*Class* **PackageableElement (abstract)**

*Class* **PortDefinedArgumentValue**

Options

*Base* ARObject

value ValueSpecificati on

valueType [Implementation](#page-222-1)

[DataType](#page-222-1)

*Class* **PortInterface (abstract)**

[Referrable](#page-232-1)

230 of 250

software component.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* This meta-class specifies the ability to be a member of an AUTOSAR package. *Base* ARObject, CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

<span id="page-229-2"></span><span id="page-229-1"></span>**Table D.65: PackageableElement**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPI

ClientServerOperations provided by a given PortPrototype. Note that this is restricted

1 aggr Specifies the actual value.

<span id="page-229-0"></span>**Table D.66: PortDefinedArgumentValue**

*Note* Abstract base class for an interface that is either provided or required by a port of a

isService Boolean 1 attr This flag is set if the PortInterface is to be used for

— AUTOSAR CONFIDENTIAL —

CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1)

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) AtpClassifier, AtpType,

1 tref The implementation type of this argument value. It should not be composite type or a pointer.

**Stereotypes:** isOfType

communication between an

Otherwise the flag is not set.

• ApplicationSwComponentType or • ServiceProxySwComponentType or • SensorActuatorSwComponentType or • ComplexDeviceDriverSwComponentType

• ServiceSwComponentType

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

• EcuAbstractionSwComponentType

and a ServiceSwComponentType (namely an AUTOSAR Service) located on the same ECU.

*Note* A PortDefinedArgumentValue is passed to a RunnableEntity dealing with the

to PPortPrototypes of a ClientServerInterface.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

0..1 attr This attribute provides further details about the nature of the applied service.

1..\* aggr Specifies one PortInterfaceMapping to support the connection of Ports typed by two different

(resolution or range).

**Stereotypes:** atpVariation

unequal names and/or unequal semantic

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

PortInterfaces with PortInterface elements having

**Tags:** vh.latestBindingTime=blueprintDerivation

<span id="page-230-1"></span>**Table D.67: PortInterface**

*Note* Specifies one PortInterfaceMapping to support the connection of Ports typed by two

<span id="page-230-2"></span>**Table D.68: PortInterfaceMapping**

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

Time

The aggregation of PortPrototypes is subject to variability with the purpose to support

<span id="page-230-0"></span>**Table D.69: PortInterfaceMappingSet**

*Base* ARObject, [AtpBlueprintable,](#page-44-1) AtpFeature, AtpPrototype, [Identifiable,](#page-221-0) [Multilanguage](#page-226-0)

— AUTOSAR CONFIDENTIAL —

*Base* ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

different PortInterfaces with PortInterface elements having unequal names and/or

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

the conditional existence of ports.

[Referrable,](#page-226-0) [Referrable](#page-232-1) *Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=PortInterfaceMappingSets *Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

*Note* Specifies a set of (one or more) PortInterfaceMappings.

unequal semantic (resolution or range).

serviceKin

portInterfa ceMapping

231 of 250

ServiceProvider

*Class* **PortInterfaceMapping (abstract)**

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

[PortInterfaceMa](#page-230-1)

*Class* **PortPrototype (abstract)**

[pping](#page-230-1)

[Referrable](#page-232-1)

*Class* **PortInterfaceMappingSet**

Enum

d

\* aggr Annotation of this PortPrototype with respect to client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this mode port.

\* aggr Annotations on this non voilatile data port.

\* aggr Annotations on this parameter port.

\* aggr Collection of annotations of this ports

\* aggr Annotations on this trigger port.

attributes that are valid for all kinds of require-ports, independent of client-server or

<span id="page-231-1"></span>**Table D.70: PortPrototype**

<span id="page-231-0"></span>**Table D.71: RPortComSpec**

Prototype, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PortPrototype,](#page-230-0) [Referrable](#page-232-1)

**Table D.72: RPortPrototype**

— AUTOSAR CONFIDENTIAL —

[PortInterface](#page-229-0) 1 tref The interface that this port requires, i.e. the port

**Stereotypes:** isOfType

interface.

depends on another port providing the specified

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base* ARObject, AbstractRequiredPortPrototype, [AtpBlueprintable,](#page-44-1) AtpFeature, Atp

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

sender-receiver communication patterns.

*Attribute Type Mul. Kind Note* – – – – –

*Note* Communication attributes of a required PortPrototype. This class will contain

sender/receiver communication.

clientServe rAnnotatio

delegated PortAnnota

ioHwAbstr actionServ erAnnotati

modePortA nnotation

nvDataPort Annotation

parameter PortAnnota

senderRec eiverAnnot ation

triggerPort Annotation

tion

ClientServerAnn

DelegatedPortA nnotation

IoHwAbstraction ServerAnnotatio

ModePortAnnot

NvDataPortAnn

ParameterPortA nnotation

SenderReceiver Annotation

TriggerPortAnn

*Class* **RPortComSpec (abstract)**

otation

n

ation

otation

otation

*Base* ARObject

*Class* **RPortPrototype**

requiredInt erface

232 of 250

n

tion

on

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

composed of several shortNameFragments.

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

\* aggr This represents the formal definition of a an argument to a RunnableEntity.

The aggregation of

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

\* aggr The server call result point admits a runnable to

fetch the result of an asynchronous server call.

AsynchronousServerCallResultPoint is subject to

PortPrototypes and the variant existence of server

variability with the purpose to support the conditional existence of client server

call result points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

xml.sequenceOffset=-100

*Class* **Referrable (abstract)**

*Base* ARObject

shortName Fragment

argument (ordered)

asynchron ousServer CallResult Point

233 of 250

<span id="page-232-1"></span>namespace borders).

ShortNameFrag

invocation on a server.

*Attribute Type Mul. Kind Note*

RunnableEntity Argument

AsynchronousS erverCallResult

Point

ment

*Class* **RunnableEntity**

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-232-0"></span>shortName [Identifier](#page-55-2) 1 attr This specifies an identifying shortName for the

<span id="page-232-2"></span>**Table D.73: Referrable**

RunnableEntities are for instance set up to respond to data reception or operation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior *Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponentType and are executed under control of the RTE.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, ExecutableEntity,

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

Boolean 1 attr If the value of this attribute is set to "true" the

VariableAccess \* aggr RunnableEntity has implicit read access to

implementation.

Point.shortLabel

Point.shortLabel

implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

VariableAccess \* aggr RunnableEntity has explicit read access to

VariableAccess \* aggr RunnableEntity has explicit read access to

enclosing RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponentType). This

implies that it is the responsibility of the

value of this attribute is set to "false".

nv data of a nv data PortPrototype.

implementation of the RunnableEntity to take care of this form of concurrency. Note that the default

dataElement of a sender-receiver PortPrototype or

The aggregation of dataReadAccess is subject to

dataElement of a sender-receiver PortPrototype or nv data of a nv data PortPrototype. The result is passed back to the application by means of an

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data

dataElement of a sender-receiver PortPrototype or

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointByValue is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant

variability with the purpose to support the conditional existence of sender receiver ports or the variant existence of dataReadAccess in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

argument in the function signature.

receive points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

nv data of a nv data PortPrototype.

existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

canBeInvo kedConcur rently

dataReadA ccess

dataReceiv ePointByAr gument

dataReceiv ePointByV alue

234 of 250

dataElement of a sender-receiver PortPrototype or

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data

nv data of a nv data PortPrototype.

send points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

nv data of a nv data PortPrototype.

dataElement of a sender-receiver PortPrototype or

The aggregation of dataWriteAccess is subject to

variability with the purpose to support the conditional existence of sender receiver ports or the variant existence of dataWriteAccess in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=externalTriggeringPoint,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

subject to variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in

subject to variability with the purpose to support the variant existence of internal triggering points in

\* aggr The aggregation of ExternalTriggeringPoint is

VariableAccess \* aggr RunnableEntity has explicit write access to

Point.shortLabel

implementation.

Point.shortLabel

the implementation.

the implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

variationPoint.shortLabel

\* aggr The aggregation of InternalTriggeringPoint is

VariableAccess \* aggr RunnableEntity has implicit write access to

dataSendP

dataWriteA ccess

externalTri ggeringPoi

internalTrig geringPoin

235 of 250

ExternalTriggeri

InternalTriggerin

gPoint

ngPoint

nt

t

oint

\* aggr The runnable has a mode access point. The

implementation.

Point.shortLabel

implementation.

Point.shortLabel

implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

aggregation of ModeAccessPoint is subject to variability with the purpose to support the

existence of mode access points in the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

existence of mode switch points in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

RunnableEntity needs read only access to a ParameterDataPrototype which may either be

variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of ParameterAccess (points) in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

The aggregation of ParameterAccess is subject to

\* aggr The presence of a ParameterAccess implies that a

local or within a PortPrototype.

\* aggr The runnable has a mode switch point. The

conditional existence of mode ports or the variant

**Tags:** atp.Splitkey=modeAccessPoint, variation

aggregation of ModeSwitchPoint is subject to variability with the purpose to support the

conditional existence of mode ports or the variant

modeAcce ssPoint

modeSwitc hPoint

parameter Access

236 of 250

ModeAccessPoi

ModeSwitchPoi

ParameterAcce

nt

nt

ss

VariableAccess \* aggr The presence of a readLocalVariable implies that

conditional existence of

implementation.

Point.shortLabel

Point.shortLabel

contract phase.

VariableAccess \* aggr The presence of a writtenLocalVariable implies

symbol [CIdentifier](#page-56-2) 1 attr The symbol describing this RunnableEntity's entry

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

a RunnableEntity needs read access to a VariableDataPrototype in the role of implicitInterRunnableVariable or explicitInterRunnableVariable.

variability with the purpose to support the

explicitInterRunnableVariable or the variant existence of readLocalVariable (points) in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

call points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

point. This is considered the API of the

VariableDataPrototype in the role of implicitInterRunnableVariable or explicitInterRunnableVariable.

implicitInterRunnableVariable and

explicitInterRunnableVariable or the variant existence of writtenLocalVariable (points) in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

conditional existence of

implementation.

Point.shortLabel

**Table D.74: RunnableEntity**

— AUTOSAR CONFIDENTIAL —

RunnableEntity and is required during the RTE

that a RunnableEntity needs write access to a

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server

PortPrototypes or the variant existence of server

implicitInterRunnableVariable and

The aggregation of readLocalVariable is subject to

readLocal Variable

serverCall Point

writtenLoc alVariable

237 of 250

that belong to the enclosing RunnableEntityGroup.

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

\* iref This represents the ability to define nested groups

*Class* **RunnableEntityGroup**

runnableE ntity

runnableE ntityGroup

attribute (ordered)

extendsMe taClass

sdgConstr aint

238 of 250

<span id="page-237-0"></span>collection can be nested.

*Attribute Type Mul. Kind Note*

[RunnableEntity](#page-237-0)

[Group](#page-237-0)

*Class* **SdgClass**

Def

[MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

proprietary data in an AUTOSAR model.

*Attribute Type Mul. Kind Note*

MetaClassNam

e

The SdgClass is similar to an UML stereotype.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::ImplicitCommunicationBehavior *Note* This meta-class represents the ability to define a collection of RunnableEntities. The

<span id="page-237-1"></span>**Table D.75: RunnableEntityGroup**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::SpecialData

*Note* An SdgClass specifies the name and structure of the SDG that may be used to store

*Base* ARObject, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) SdgElementWithGid

SdgAttribute \* aggr Defintion of the structure of the Sdg

caption Boolean 0..1 attr Specifies if a caption is required. Note: only Sdgs

**Table D.76: SdgClass**

— AUTOSAR CONFIDENTIAL —

[RunnableEntity](#page-232-2) \* iref This represents a collection of RunnableEntitys

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=40

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

by this SdgClass.

the special data group.

[TraceableText](#page-31-0) \* ref Semantic constraints that restrict the structure of

0..1 attr The AUTOSAR Meta-Class that may be extended

that have a caption can be referenced

of RunnableEntitys.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-221-0)

*Class* **SdgDef**

<span id="page-238-1"></span>Def

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::SpecialData

*Base* [ARElement,](#page-186-2) ARObject, CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

sdgClass [SdgClass](#page-237-1) \* aggr The owned sdgClasses which define the structure

<span id="page-238-0"></span>**Table D.77: SdgDef**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

shall not be read before one has written a value into it.

types in the XML schema to ensure backward compatibility.

**Tags:** xml.xsd.customType=SECTION-INITIALIZATION-POLICY-TYPE;

**Table D.78: SectionInitializationPolicyType**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

*Note* SectionInitializationPolicyType describes the intended initialization of

of the Sdgs

MemorySections. The following values are standardized in AUTOSAR Methodology: • **NO-INIT**: No initialization and no clearing is performed. Such data elements

• **INIT**: To be used for data that are initialized by every reset to the specified

• **CLEARED**: To be used for data that are initialized by every reset to zero.

Please note that the values are defined similar to the representation of enumeration

• **POWER-ON-INIT**: To be used for data that are initialized by "Power On" to the specified value (initValue). Note: there might be several resets between power

• **POWER-ON-CLEARED**: To be used for data that are initialized by "Power On" to zero. Note: there might be several resets between power on resets.

**Tags:** xml.namePlural=SDG-CLASSES

*Note* A SdgDef groups several SdgClasses which belong to the same extension.

The concept of an SdgDef is similiar to an UML Profile.

**Tags:** atp.recommendedPackage=SdgDefs

[PackageableElement,](#page-229-1) [Referrable](#page-232-1)

*Attribute Type Mul. Kind Note*

*Primitive* **SectionInitializationPolicyType**

value (initValue).

on resets.

xml.xsd.type=NMTOKEN

239 of 250

Types

*Class* **SenderReceiverInterface**

<span id="page-239-0"></span>received.

dataEleme

invalidation Policy

memoryAll ocationKey wordPolicy

sectionIniti alizationPo

licy

240 of 250

nt

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

[PackageableElement,](#page-229-1) [PortInterface,](#page-229-0) [Referrable](#page-232-1)

**Tags:** atp.recommendedPackage=SwAddrMethods

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Attribute Type Mul. Kind Note*

MemoryAllocati onKeywordPolic

[SectionInitializat](#page-238-0) [ionPolicyType](#page-238-0)

yType

[VariableDataPr](#page-248-1)

InvalidationPolic

[ototype](#page-248-1)

y

*Class* **SwAddrMethod**

*Note* A sender/receiver interface declares a number of data elements to be sent and

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) AtpClassifier, AtpType,

CollectableElement, DataInterface, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

<span id="page-239-1"></span>**Table D.79: SenderReceiverInterface**

*Note* Used to assign a common addressing method, e.g. common memory section, to data

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

option [Identifier](#page-55-2) \* attr This attribute introduces the ability to specify

or code objects. These objects could actually live in different modules or components.

1..\* aggr The data elements of this

SenderReceiverInterface.

\* aggr InvalidationPolicy for a particular dataElement

0..1 attr Enumeration to specify the name pattern of the Memory Allocation Keyword.

further intended properties of the MemorySection

These properties are handled as to be selected. The intended options are mentioned in the list.

In the Memory Mapping configuration, this option

variables (inclusive those which are implementing VariableDataPrototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarDataPrototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical

semantic as the attribute value "INIT"

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

in with the related objects shall be placed.

list is used to determine an appropriate

MemMapAddressingModeSet.

0..1 attr Specifies the expected initialization of the

mapped.

— AUTOSAR CONFIDENTIAL —

0..1 attr Defines the type of memory sections which can be associated with this addresssing method.

<span id="page-240-2"></span>**Table D.80: SwAddrMethod**

*Note* This meta-class represents a base type used within ECU software.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) AtpClassifier, AtpType,

*Note* Base class for AUTOSAR software components.

*Attribute Type Mul. Kind Note*

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0)

*Note* Role of a software component within a composition.

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) BaseType, Collectable

Element, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

<span id="page-240-1"></span>**Table D.81: SwBaseType**

1 tref Type of the instance.

CollectableElement, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1)

\* aggr This represents the collection of

SwComponentType.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

ConsistencyNeeds owned by the enclosing

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-240-0"></span>**Table D.82: SwComponentPrototype**

**Stereotypes:** isOfType

**Tags:** atp.recommendedPackage=BaseTypes

sectionTyp

MemorySection

*Package* M2::MSR::AsamHdo::BaseTypes

*Class* **SwComponentPrototype**

[Referrable](#page-232-1)

type [SwComponentT](#page-240-0) [ype](#page-240-0)

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

*Class* **SwComponentType (abstract)**

[Referrable](#page-232-1)

[ds](#page-207-0)

[ConsistencyNee](#page-207-0)

consistenc yNeeds

241 of 250

Type

*Class* **SwBaseType**

e

SwComponentType can communicate.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

UnitGroups are relevant in the context of

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

referencing SwComponentType.

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=swComponentDocumentation,

Point.shortLabel

0..1 aggr This adds a documentation to the SwComponentType.

**Stereotypes:** atpVariation

variationPoint.shortLabel

xml.sequenceOffset=-10

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of PortPrototypes.

port [PortPrototype](#page-230-0) \* aggr The PortPrototypes through which this

portGroup PortGroup \* aggr A port group being part of this component.

unitGroup UnitGroup \* ref This allows for the specification of which

<span id="page-241-0"></span>**Table D.83: SwComponentType**

*Note* Specifies the properties of a data object exchanged during the call of an SwService,

purpose the category shall be set to "MACRO". A reference to

The SwServiceArg can also be used in the argument list of a C-macro. For this

implementationDataType can optional be added if the actual argument has an

— AUTOSAR CONFIDENTIAL —

swCompon entDocum entation

242 of 250

SwComponentD ocumentation

*Class* **SwServiceArg**

*Package* M2::MSR::DataDictionary::ServiceProcessTask

e.g. an argument or a return value.

*Base* ARObject, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

implementationDataType.

*Attribute Type Mul. Kind Note*

0..1 attr Specifies the direction of the data transfer. The

The attribute is optional for backwards

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

0..1 aggr Data properties of this SwServiceArg.

arguments in C.

ValueList 0..1 aggr This turns the argument of the service to an array.

<span id="page-242-0"></span>**Table D.84: SwServiceArg**

coordinate the API generation and the scheduling for AUTOSAR Service

*Base* [ARElement,](#page-186-2) ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Collectable

Components, ECU Abstraction Components and Complex Driver Components by the

Element, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable](#page-232-1)

runnables.

— AUTOSAR CONFIDENTIAL —

1 ref The mapped BswInternalBehavior

\* aggr A mapping between a pair of SWC and BSW

\* aggr A pair of SWC and BSW mode group prototypes to be synchronized by the scheduler.

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

1 ref The mapped SwcInternalBehavior.

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

**Tags:** atp.recommendedPackage=SwcBswMappings

RTE and the BSW scheduling mechanisms.

*Attribute Type Mul. Kind Note*

[BswInternalBeh](#page-193-0)

SwcBswRunnab leMapping

[SwcInternalBeh](#page-243-0)

SwcBswSynchr onizedModeGro upPrototype

[avior](#page-193-0)

[avior](#page-243-0)

*Note* Maps an SwcInternalBehavior to an BswInternalBehavior. This is required to

direction shall indicate the direction of the actual information that is being consumed by the caller and/or the callee, not the direction of formal

compatibility reasons. For example, if a pointer is used to pass a memory address for the expected result, the direction shall be "out". If a pointer is used to pass a memory address with content to be read by the callee, its direction shall be "in".

direction ArgumentDirecti onEnum

SwDataDefProp

s

*Class* **SwcBswMapping**

swArraysiz

swDataDef Props

bswBehavi

runnableM apping

swcBehavi

synchroniz edModeGr oup

243 of 250

or

or

e

\* aggr A pair of SWC and BSW Triggers to be synchronized by the scheduler.

**Stereotypes:** atpVariation

\* aggr Defines an AUTOSAR typed memory-block that

This is typically only useful if

needs to be available for each instance of the

supportsMultipleInstantiation is set to "true" or if the component defines NVRAM access via

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support

implementations. Typically different algorithms in the implementation are requiring different number

variability in the software component's

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using DataReceivedEvents or due to different

scheduling needs of algorithms.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-243-0"></span>**Table D.85: SwcBswMapping**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

and the RTEEvents they respond to.

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-248-1)

[ototype](#page-248-1)

Behavior, [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-221-0) Internal

aspects of the software-component with respect to the RTE, i.e. the RunnableEntities

SW-component.

permanent blocks.

of memory objects.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

SwcInternalBehavior.

event RTEEvent \* aggr This is a RTEEvent specified for the particular

**Tags:** vh.latestBindingTime=preCompileTime

synchroniz edTrigger

arTypedPe rInstanceM emory

244 of 250

SwcBswSynchr onizedTrigger

*Class* **SwcInternalBehavior**

\* aggr Options how to generate the ExclusiveArea

\* aggr Implement state message semantics for

Point.shortLabel

both stop and restart.

Point.shortLabel

\* aggr Implement state message semantics for

apply.

related APIs. When no SwcExclusiveAreaPolicy is specified for an ExclusiveArea the default values

establishing communication among runnables of the same component. The aggregation of explicitInterRunnableVariable is subject to

variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=exclusiveAreaPolicy vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

stopping and restarting. The corresponding AtomicSwComponentType may either not support stop and restart, or support only stop, or support

establishing communication among runnables of the same component. The aggregation of implicitInterRunnableVariable is subject to

variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

**Tags:** atp.Splitkey=includedModeDeclaration

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

\* aggr The includedDataTypeSet is used by a software component for its implementation.

**Stereotypes:** atpSplitable

\* aggr This aggregation represents the included ModeDeclarationGroups

**Stereotypes:** atpSplitable

GroupSet

— AUTOSAR CONFIDENTIAL —

1 attr This attribute controls the behavior with respect to

exclusiveA reaPolicy

explicitInte rRunnable Variable

handleTer minationAn dRestart

implicitInte rRunnable Variable

includedDa taTypeSet

includedM odeDeclar ationGroup

Set

245 of 250

SwcExclusiveAr

[VariableDataPr](#page-248-1)

HandleTerminat ionAndRestartE

[VariableDataPr](#page-248-1)

IncludedDataTy

IncludedModeD eclarationGroup

peSet

Set

num

[ototype](#page-248-1)

[ototype](#page-248-1)

eaPolicy

\* aggr The purpose of this is that within the context of a given SwComponentType some data def properties of individual instantiations can be

> InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of PortPrototypes and component local

memories like "perInstanceParameter" or

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=instantiationDataDefProps,

vh.latestBindingTime=preCompileTime

this software component. The aggregation of PerInstanceMemory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

\* aggr Defines a per-instance memory object needed by

different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

the conditional existence of ports.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=portAPIOption, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

that needs to be available for each instance of the software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

port-related calls from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support

\* aggr Defines parameter(s) or characteristic value(s)

modified. The aggregation of

"arTypedPerInstanceMemory".

variationPoint.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

PortAPIOption \* aggr Options for generating the signature of

— AUTOSAR CONFIDENTIAL —

instantiatio nDataDefP rops

perInstanc eMemory

perInstanc eParamete

portAPIOpt

ion

246 of 250

r

InstantiationDat aDefProps

PerInstanceMe

ParameterData Prototype

mory

runnable [RunnableEntity](#page-232-2) \* aggr This is a RunnableEntity specified for the

serviceDep endency

sharedPar ameter

supportsM ultipleInsta ntiation

247 of 250

SwcServiceDep

ParameterData Prototype

endency

particular SwcInternalBehavior.

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of PortPrototypes using

DataReceivedEvents or due to different

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

conditional existence of ServiceNeeds.

physical file in order to support that

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

shared between SwComponentPrototypes of the same SwComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

\* aggr Defines parameter(s) or characteristic value(s)

different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

software-component can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance handle).

The SwcServiceDependency owned by an SwcInternalBehavior can be located in a different

SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the

\* aggr Defines the requirements on AUTOSAR Services

scheduling needs of algorithms.

Point.shortLabel

«atpSplitable».

Point.shortLabel

Point.shortLabel

Boolean 1 attr Indicate whether the corresponding

— AUTOSAR CONFIDENTIAL —

for a particular item.

\* aggr Proxy of a variation points in the C/C++

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

that are related to hardware I/O, like physical sensors and actuators, at Virtual Function Bus

0..1 ref The PortPrototypeBlueprint is the scope of the

implementation.

<span id="page-247-0"></span>**Table D.86: SwcInternalBehavior**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is the abstract parent class to describe specific timing event types at Virtual

*Base* ARObject, [Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable,](#page-232-1) TDEventVfb, Timing

isExternal Boolean 1 attr This attribute is used to refer to external events

**Table D.87: TDEventVfbPort**

**Table D.88: UnresolvedReferenceRestrictionWithSeverity**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::Data

*Note* This restriction defines the severity level of unresolved references.

port [PortPrototype](#page-230-0) 0..1 ref The port scope of the timing event.

(VFB) level.

<span id="page-247-1"></span>timing event.

variationPo intProxy

portPrototy peBlueprin

248 of 250

t

VariationPointPr

*Class* **TDEventVfbPort (abstract)**

[PortPrototypeBl](#page-73-0)

FormatTailoring

*Base* ARObject, [RestrictionWithSeverity](#page-106-6) *Attribute Type Mul. Kind Note* – – – – –

[ueprint](#page-73-0)

DescriptionEvents::TDEventVfb

Description, TimingDescriptionEvent

*Class* **UnresolvedReferenceRestrictionWithSeverity**

Function Bus (VFB) level.

*Attribute Type Mul. Kind Note*

oxy

*Class* **VariableDataPrototype**

initValue ValueSpecificati on

*Class* **VfbTiming**

Extension

<span id="page-248-3"></span>component [SwComponentT](#page-240-0) [ype](#page-240-0)

[Mapping](#page-203-2)

249 of 250

[finedArgumentBlueprint](#page-203-1)

*Attribute Type Mul. Kind Note*

<span id="page-248-0"></span>**E Variation Points in this Template**

[ClientServerInterfaceToBswModuleEntryBlueprintMapping](#page-203-0).[operation-](#page-203-2)

[ClientServerInterfaceToBswModuleEntryBlueprintMapping](#page-203-0).[portDe-](#page-203-1)

allocation can be avoided.

which it is used executes.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, AutosarDataPrototype, DataPrototype,

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [Referrable](#page-232-1)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means

<span id="page-248-2"></span>**Table D.89: VariableDataPrototype**

*Note* A model element used to define timing descriptions and constraints at VFB level.

to events which are derived from the class TDEventVfb.

*Base* [ARElement,](#page-186-2) ARObject, [AtpBlueprint,](#page-44-0) [AtpBlueprintable,](#page-44-1) CollectableElement,

**Tags:** atp.recommendedPackage=TimingExtensions

<span id="page-248-1"></span>that most likely a VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies might lead to a situation where the memory

In particular, the value of a VariableDataPrototype is likely to change as the ECU on

0..1 aggr Specifies initial value(s) of the

TimingDescriptions aggregated by VfbTiming are restricted to event chains referring

[Identifiable,](#page-221-0) [MultilanguageReferrable,](#page-226-0) [PackageableElement,](#page-229-1) [Referrable,](#page-232-1) Timing

**Table D.90: VfbTiming**

**Variation Point Latest Binding Time**

[ConsistencyNeedsBlueprintSet](#page-208-0).[consistencyNeeds](#page-208-2) preCompileTime SwDataDefProps codeGenerationTime SwDataDefProps.swValueBlockSize preCompileTime SwTextProps.swMaxTextSize preCompileTime ValueList.vf preCompileTime

[BlueprintPolicyList](#page-45-1).[maxNumberOfElements](#page-45-3) blueprintDerivationTime [BlueprintPolicyList](#page-45-1).[minNumberOfElements](#page-45-4) blueprintDerivationTime

— AUTOSAR CONFIDENTIAL —

1 ref This defines the scope of a VfbTiming. All

must be defined within this scope.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

corresponding timing descriptions and constraints

preCompileTime

preCompileTime

VariableDataPrototype

**Table E.1: Usage of variation points**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate.pdf

250 of 250