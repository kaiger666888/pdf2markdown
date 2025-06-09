<span id="page-0-0"></span>**Document Title** Standardization Template

**Document Change History**

• uptraces wrt. life cycles

• editorial changes

items

items

— AUTOSAR CONFIDENTIAL —

• extend Blueprintables • update specification levels

document structure

Exchange Points

• editorial changes

specification items

• include ARMQL relevant parts • harmonize Blueprint parts

• convert constraints in specification

• introduction of platform based

• introduction of Profiles for Data

• introduction of LifeCycleState for constraint and specification items

• introduction of Blueprint Policy • include safety extension relevant

• extension of acceptance test items

• editorial changes including tagged

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

• editorial changes including tagged

• extension of blueprinting to further

• editorial changes including tagged

• extension of blueprinting to further AUTOSAR classes (e.g. build action

• introduction of life cycle support

• refinement of traceability support

• improvement of document

specification items

AUTOSAR classes

specification items

manifest)

traceability

Administration Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

2013-10-31 4.1.2

2 of 239

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR Release Management

Administration

3 of 239

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

4 of 239

writing from the publisher.

**Table of Contents**

5 of 239

[1 Introduction](#page-10-0) 11

[2 Support for Traceability](#page-19-0) 20

[3 Life Cycle of AUTOSAR Definitions](#page-33-0) 34

[4 The Principles of Blueprints](#page-37-0) 38

[4.4 Applicable patterns to define attributes when deriving objects from](#page-56-0)

[5 Blueprintables defined in AUTOSAR Meta Model](#page-63-0) 64

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[5.1 Blueprinting AccessControl](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . 64 [5.2 Blueprinting AliasNameSet](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . . . . 64 [5.3 Blueprinting ApplicationDataType](#page-63-3) . . . . . . . . . . . . . . . . . . . . . 64 [5.4 Blueprinting ARPackage](#page-63-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [5.5 Blueprinting BswModuleDescription](#page-63-5) . . . . . . . . . . . . . . . . . . . . 64 [5.6 Blueprinting BswModuleEntry](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . 65 [5.7 Blueprinting BswEntryRelationshipSet](#page-65-0) . . . . . . . . . . . . . . . . . . 66 [5.8 Blueprinting BuildActionManifest](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67 [5.9 Blueprinting CompuMethod](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . 67 [5.10 Blueprinting ConsistencyNeeds](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . 68 [5.11 Blueprinting DataConstr](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [5.12 Blueprinting DataTypeMappingSet](#page-70-1) . . . . . . . . . . . . . . . . . . . . 71 [5.13 Blueprinting EcucDefinitionCollection](#page-70-2) . . . . . . . . . . . . . . . . . . . 71 [5.14 Blueprinting EcucModuleDef](#page-70-3) . . . . . . . . . . . . . . . . . . . . . . . . 71 [5.15 Blueprinting FlatMap](#page-70-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [5.16 Blueprinting ImplementationDataType](#page-71-0) . . . . . . . . . . . . . . . . . . 72 [5.17 Blueprinting KeywordSet](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [5.18 Blueprinting LifeCycleStateDefinitionGroups and LifeCycleStates](#page-71-2) . . . 72 [5.19 Blueprinting ModeDeclarationGroup](#page-71-3) . . . . . . . . . . . . . . . . . . . 72 [5.20 Blueprinting PortPrototype](#page-71-4) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [5.21 Blueprinting PortInterface](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . 77 [5.22 Blueprinting PortInterfaceMapping and PortInterfaceMappingSet](#page-77-0) . . . 78 [5.23 Blueprinting SwBaseType](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . 84 [5.24 Blueprinting SwComponentType](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . 84 [5.25 Blueprinting SwAddrMethods](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . 85

[4.1 Abstract pattern for Blueprints](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . 38 [4.2 Mapping of Blueprints to blueprinted Elements](#page-47-0) . . . . . . . . . . . . . . 48 [4.3 General Rules for Compliance of blueprint and blueprinted element](#page-48-0) . . 49

[blueprints](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [4.4.1 Name Patterns](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [4.4.2 Blueprint Formula](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . 61 [4.5 Ecu Configuration Parameters and Blueprints](#page-62-0) . . . . . . . . . . . . . . 63

[1.1 Document Conventions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.2 Requirements Tracing](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.26 Blueprinting VfbTiming](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [5.26.1 Example](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [5.27 Blueprinting ClientServerInterfaceToBswModuleEntryBlueprintMapping](#page-88-0) 89

[6 Keywords](#page-90-0) 91

[7 Deriving from AUTOSAR-provided Blueprints](#page-94-0) 95

[8 Description of Data Exchange Points](#page-95-0) 96

[8.1 Overview](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [8.2 General Patterns](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [8.2.1 Top Level Data Structure](#page-98-1) . . . . . . . . . . . . . . . . . . . . 99 [8.2.2 Referencing Standardized Specification Elements](#page-103-0) . . . . . . 104 [8.2.3 Referencing Custom Specification Elements](#page-104-0) . . . . . . . . . 105 [8.2.4 Scoping of Specification Elements](#page-106-0) . . . . . . . . . . . . . . . 107 [8.2.5 Tailoring of Data Format Elements](#page-107-0) . . . . . . . . . . . . . . . 108 [8.2.6 Effective vs. Serialized Profile](#page-111-0) . . . . . . . . . . . . . . . . . 112 [8.2.7 Documentation of Rationales](#page-112-0) . . . . . . . . . . . . . . . . . . 113 [8.2.8 Validation Semantics](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . 114 [8.3 Scoping of Specifications](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . . 117 [8.3.1 Addition Constraints](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . 119 [8.4 Tailoring of Data Format Elements](#page-119-0) . . . . . . . . . . . . . . . . . . . . 120 [8.4.1 Tailoring of Classes](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . 121 [8.4.1.1 Description](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . 121 [8.4.1.2 Additional Constraints](#page-125-0) . . . . . . . . . . . . . . . . . 126

[8.4.1.3 Additional Validation Semantics for Reachable Ele-](#page-126-0)

[8.4.2 Tailoring of Attributes](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . 130 [8.4.2.1 Description](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . . 130 [8.4.2.2 Additional Constraints](#page-129-2) . . . . . . . . . . . . . . . . . 130

[8.4.2.3 Additional Validation Semantics for Reachable Ele-](#page-130-0)

[8.4.3 Tailoring of Primitive Attributes](#page-131-0) . . . . . . . . . . . . . . . . . 132 [8.4.3.1 Description](#page-131-1) . . . . . . . . . . . . . . . . . . . . . . . 132 [8.4.3.2 Additional Constraints](#page-132-0) . . . . . . . . . . . . . . . . . 133

[8.4.3.3 Additional Validation Semantics for Reachable Ele-](#page-132-1)

[8.4.4 Tailoring of Aggregations](#page-133-0) . . . . . . . . . . . . . . . . . . . . 134 [8.4.4.1 Description](#page-133-1) . . . . . . . . . . . . . . . . . . . . . . . 134 [8.4.4.2 Additional Constraints](#page-134-0) . . . . . . . . . . . . . . . . . 135

[8.4.4.3 Additional Validation Semantics for Reachable Ele-](#page-134-1)

[8.4.5 Tailoring of References](#page-134-2) . . . . . . . . . . . . . . . . . . . . . 135 [8.4.5.1 Description](#page-134-3) . . . . . . . . . . . . . . . . . . . . . . . 135 [8.4.5.2 Additional Constraints](#page-135-0) . . . . . . . . . . . . . . . . . 136

[8.4.5.3 Additional Validation Semantics for Reachable Ele-](#page-135-1)

— AUTOSAR CONFIDENTIAL —

6 of 239

[ments](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 127

[ments](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 131

[ments](#page-132-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 133

[ments](#page-134-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 135

[ments](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 136

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[8.4.6 Tailoring of Constraints](#page-136-0) . . . . . . . . . . . . . . . . . . . . . 137 [8.4.6.1 Description](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . 137 [8.4.6.2 Additional Constraints](#page-137-0) . . . . . . . . . . . . . . . . . 138

[8.4.6.3 Additional Validation Semantics for Reachable Ele-](#page-137-1)

[8.4.7 Tailoring of Special Data Groups](#page-138-0) . . . . . . . . . . . . . . . . 139 [8.4.7.1 Description](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . 139 [8.4.7.2 Additional Constraints](#page-138-2) . . . . . . . . . . . . . . . . . 139

[8.4.7.3 Additional Validation Semantics for Reachable Ele-](#page-139-0)

[8.4.8 Description of Special Data Group Definitions](#page-139-1) . . . . . . . . . 140 [8.4.9 Description of Custom Constraints](#page-140-0) . . . . . . . . . . . . . . . 141 [8.4.9.1 Description](#page-140-1) . . . . . . . . . . . . . . . . . . . . . . . 141 [8.4.9.2 Additional Constraints](#page-140-2) . . . . . . . . . . . . . . . . . 141

[8.4.9.3 Additional Validation Semantics for Reachable Ele-](#page-140-3)

[8.5 Default Values in Profiles of Data Exchange Point](#page-140-4) . . . . . . . . . . . . 141 [8.5.1 Default Values in](#page-141-0) SpecificationScope . . . . . . . . . . 142 [8.5.2 Default Values in](#page-141-1) DataFormatTailoring . . . . . . . . . . 142

[8.6 Compatibility](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [8.6.1 Compatibility of](#page-149-0) Baseline . . . . . . . . . . . . . . . . . . . 150 [8.6.2 Compatibility of](#page-149-1) SpecificationScope . . . . . . . . . . . 150 [8.6.3 Compatibility of](#page-150-0) DataFormatTailoring . . . . . . . . . . . 151

[A Example Profiles of Data Exchange Points](#page-155-0) 156

[B Glossary](#page-172-0) 173

[C Change History](#page-176-0) 177

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

7 of 239

[C.1 Change History R4.0.3](#page-176-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 177 [C.1.1 Added Constraints](#page-176-2) . . . . . . . . . . . . . . . . . . . . . . . . 177 [C.1.2 Added Specification Items](#page-176-3) . . . . . . . . . . . . . . . . . . . 177 [C.2 Change History R4.1.1](#page-177-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [C.2.1 Added Constraints](#page-177-1) . . . . . . . . . . . . . . . . . . . . . . . . 178 [C.2.2 Added Specification Items](#page-177-2) . . . . . . . . . . . . . . . . . . . 178 [C.3 Change History R4.1.2](#page-177-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [C.3.1 Added Constraints](#page-177-4) . . . . . . . . . . . . . . . . . . . . . . . . 178 [C.3.2 Added Specification Items](#page-178-0) . . . . . . . . . . . . . . . . . . . 179 [C.4 Change History R4.1.3](#page-178-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 179 [C.4.1 Added Constraints in 4.1.3](#page-178-2) . . . . . . . . . . . . . . . . . . . 179 [C.4.2 Changed Constraints in 4.1.3](#page-178-3) . . . . . . . . . . . . . . . . . . 179

[A.1 Referencing Specification Elements](#page-155-1) . . . . . . . . . . . . . . . . . . . . 156 [A.2 Class Tailoring With MultiplicityRestrictions and ValueRestrictions](#page-159-0) . . . 160 [A.3 Class Tailoring With Global and Local MultiplicityRestrictions](#page-161-0) . . . . . . 162 [A.4 Class Tailoring That Depends On the Using Role](#page-163-0) . . . . . . . . . . . . 164 [A.5 Class Tailoring That Depends On the Value of an Attribute](#page-165-0) . . . . . . . 166 [A.6 Class Tailoring That Depends on Existence of Attribute](#page-169-0) . . . . . . . . . 170

[ments](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 138

[ments](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 140

[ments](#page-140-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 141

[C.4.3 Deleted Constraints in 4.1.3](#page-178-4) . . . . . . . . . . . . . . . . . . 179 [C.4.4 Added Traceables in 4.1.3](#page-178-5) . . . . . . . . . . . . . . . . . . . . 179 [C.4.5 Changed Traceables in 4.1.3](#page-178-6) . . . . . . . . . . . . . . . . . . 179 [C.4.6 Deleted Traceables in 4.1.3](#page-179-0) . . . . . . . . . . . . . . . . . . . 180 [C.5 Change History R4.2.1](#page-179-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 180 [C.5.1 Added Constraints in 4.2.1](#page-179-2) . . . . . . . . . . . . . . . . . . . 180 [C.5.2 Changed Constraints in 4.2.1](#page-179-3) . . . . . . . . . . . . . . . . . . 180 [C.5.3 Deleted Constraints in 4.2.1](#page-179-4) . . . . . . . . . . . . . . . . . . 180 [C.5.4 Added Traceables in 4.2.1](#page-179-5) . . . . . . . . . . . . . . . . . . . . 180 [C.5.5 Changed Traceables in 4.2.1](#page-180-0) . . . . . . . . . . . . . . . . . . 181 [C.5.6 Deleted Traceables in 4.2.1](#page-180-1) . . . . . . . . . . . . . . . . . . . 181 [C.6 Change History R4.2.2](#page-180-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 181 [C.6.1 Added Constraints in 4.2.2](#page-180-3) . . . . . . . . . . . . . . . . . . . 181 [C.6.2 Changed Constraints in 4.2.2](#page-180-4) . . . . . . . . . . . . . . . . . . 181 [C.6.3 Deleted Constraints in 4.2.2](#page-180-5) . . . . . . . . . . . . . . . . . . 181 [C.6.4 Added Traceables in 4.2.2](#page-180-6) . . . . . . . . . . . . . . . . . . . . 181 [C.6.5 Changed Traceables in 4.2.2](#page-180-7) . . . . . . . . . . . . . . . . . . 181 [C.6.6 Deleted Traceables in 4.2.2](#page-181-0) . . . . . . . . . . . . . . . . . . . 182 [C.7 Change History R4.3.0](#page-181-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 182 [C.7.1 Added Constraints in 4.3.0](#page-181-2) . . . . . . . . . . . . . . . . . . . 182 [C.7.2 Changed Constraints in 4.3.0](#page-182-0) . . . . . . . . . . . . . . . . . . 183 [C.7.3 Deleted Constraints in 4.3.0](#page-182-1) . . . . . . . . . . . . . . . . . . 183 [C.7.4 Added Traceables in 4.3.0](#page-182-2) . . . . . . . . . . . . . . . . . . . . 183 [C.7.5 Changed Traceables in 4.3.0](#page-184-0) . . . . . . . . . . . . . . . . . . 185 [C.7.6 Deleted Traceables in 4.3.0](#page-185-0) . . . . . . . . . . . . . . . . . . . 186 [C.8 Change History R4.3.1](#page-185-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 186 [C.8.1 Added Constraints in 4.3.1](#page-185-2) . . . . . . . . . . . . . . . . . . . 186 [C.8.2 Changed Constraints in 4.3.1](#page-185-3) . . . . . . . . . . . . . . . . . . 186 [C.8.3 Deleted Constraints in 4.3.1](#page-185-4) . . . . . . . . . . . . . . . . . . 186 [C.8.4 Added Traceables in 4.3.1](#page-185-5) . . . . . . . . . . . . . . . . . . . . 186 [C.8.5 Changed Traceables in 4.3.1](#page-185-6) . . . . . . . . . . . . . . . . . . 186 [C.8.6 Deleted Traceables in 4.3.1](#page-185-7) . . . . . . . . . . . . . . . . . . . 186 [C.9 Change History R4.4.0](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 187 [C.9.1 Added Constraints in 4.4.0](#page-186-1) . . . . . . . . . . . . . . . . . . . 187 [C.9.2 Changed Constraints in 4.4.0](#page-186-2) . . . . . . . . . . . . . . . . . . 187 [C.9.3 Deleted Constraints in 4.4.0](#page-186-3) . . . . . . . . . . . . . . . . . . 187 [C.9.4 Added Traceables in 4.4.0](#page-186-4) . . . . . . . . . . . . . . . . . . . . 187 [C.9.5 Changed Traceables in 4.4.0](#page-186-5) . . . . . . . . . . . . . . . . . . 187 [C.9.6 Deleted Traceables in 4.4.0](#page-186-6) . . . . . . . . . . . . . . . . . . . 187

[D Mentioned Class Tables](#page-187-0) 188

[E Variation Points in this Template](#page-238-0) 239

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**References**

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

9 of 239

AUTOSAR\_TPS\_ECUConfiguration

<span id="page-8-11"></span>[12] XML Specification of Application Interfaces AUTOSAR\_MOD\_AISpecification

AUTOSAR\_TPS\_TimingExtensions

AUTOSAR\_TR\_SWCModelingGuide

AUTOSAR\_TR\_InteroperabilityOfAutosarTools

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-8-5"></span>[6] Key words for use in RFCs to Indicate Requirement Levels

<span id="page-8-10"></span>[11] Unique Names for Documentation, Measurement and Calibration: Modeling and

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-8-1"></span>[2] Requirements on Standardization Template AUTOSAR\_RS\_StandardizationTemplate

<span id="page-9-0"></span>[18] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

AUTOSAR\_TR\_Methodology

AUTOSAR\_MMOD\_MetaModel

<span id="page-9-5"></span>[23] Meta Model-generated XML Schema AUTOSAR\_MMOD\_XMLSchema

<http://www.omg.org/spec/SPEM/2.0/>

<span id="page-9-3"></span>[21] Collection of constraints on AUTOSAR M1 models AUTOSAR\_TR\_AutosarModelConstraints

AUTOSAR\_TR\_InteroperabilityOfAutosarToolsSupplement

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-9-6"></span>[24] Software Process Engineering Meta-Model Specification

<span id="page-9-4"></span>[22] Interoperability Of Autosar Tools Supplement

<span id="page-9-1"></span>[19] Methodology

<span id="page-9-2"></span>[20] Meta Model

<span id="page-10-0"></span>**1 Introduction**

AUTOSAR models are in many cases not created from scratch but existing content is taken as the basis. The existing content could be contributed by the AUTOSAR

This document specifies the Standardization Template. This template is intended to

AUTOSAR 4.0 already specifies the blueprint approach for standardization. This approach is continued and refined by the Standardization Template. It thereby replaces

As an particular example, let us consider the standardization of application interfaces. That is, in terms of the AUTOSAR meta-model the standardization mainly applies to

Due to the structure of the AUTOSAR meta-model it is not possible to merely express a standardized PortPrototype because for good reasons the latter does not exist

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-224-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-224-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

*Class* **AUTOSAR**

*Base ARObject*

fileInfo Comment

field.

12 of 239

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:** xml.globalElement=true

*Attribute Type Mul. Kind Note*

The first rows in the table have the following meaning:

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

arPackage [ARPackage](#page-187-1) \* aggr This is the top level package in an AUTOSAR model.

introduction [DocumentationBlock](#page-206-0) 0..1 aggr This represents an introduction on the Autosar file. It is

**Table 1.1: AUTOSAR**

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Tags:** xml.sequenceOffset=10

xml.sequenceOffset=30

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment **Tags:** xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

**Tags:** xml.sequenceOffset=20

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

notes.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

intended for example to rpresent disclaimers and legal

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

and UML tags of the class are also denoted here.

ventions of the standard.

> [\[TPS\\_STDT\\_00027\]](#page-63-6) [\[TPS\\_STDT\\_00042\]](#page-26-0) [\[TPS\\_STDT\\_00065\]](#page-51-0) [\[TPS\\_STDT\\_00067\]](#page-94-1)

> [\[TPS\\_STDT\\_00040\]](#page-59-0) [\[TPS\\_STDT\\_00041\]](#page-39-0) [\[TPS\\_STDT\\_00049\]](#page-66-2) [\[TPS\\_STDT\\_00067\]](#page-94-1) [\[TPS\\_STDT\\_00090\]](#page-65-1) [\[TPS\\_STDT\\_00091\]](#page-65-2)

> [\[TPS\\_STDT\\_00047\]](#page-51-1) [\[TPS\\_STDT\\_00061\]](#page-74-0) [\[TPS\\_STDT\\_00082\]](#page-74-1)

> [\[TPS\\_STDT\\_00047\]](#page-51-1) [\[TPS\\_STDT\\_00055\]](#page-57-0)

> [\[TPS\\_STDT\\_00012\]](#page-90-1) [\[TPS\\_STDT\\_00068\]](#page-93-0) [\[TPS\\_STDT\\_00069\]](#page-91-0) [\[TPS\\_STDT\\_00070\]](#page-92-0)

> [\[TPS\\_STDT\\_00033\]](#page-40-0) [\[TPS\\_STDT\\_00041\]](#page-39-0) [\[TPS\\_STDT\\_00047\]](#page-51-1)

> [\[TPS\\_STDT\\_00041\]](#page-39-0) [\[TPS\\_STDT\\_00047\]](#page-51-1)

> [\[TPS\\_STDT\\_00001\]](#page-20-0) [\[TPS\\_STDT\\_00003\]](#page-56-2) [\[TPS\\_STDT\\_00012\]](#page-90-1) [\[TPS\\_STDT\\_00042\]](#page-26-0) [\[TPS\\_STDT\\_00048\]](#page-51-2) [\[TPS\\_STDT\\_00052\]](#page-28-0) [\[TPS\\_STDT\\_00054\]](#page-30-0) [\[TPS\\_STDT\\_00059\]](#page-25-0) [\[TPS\\_STDT\\_00060\]](#page-26-1)

> [\[TPS\\_STDT\\_00001\]](#page-20-0) [\[TPS\\_STDT\\_00042\]](#page-26-0) [\[TPS\\_STDT\\_00050\]](#page-30-1) [\[TPS\\_STDT\\_00052\]](#page-28-0) [\[TPS\\_STDT\\_00060\]](#page-26-1)

> [\[TPS\\_STDT\\_00040\]](#page-59-0)

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-13-0"></span>**1.2 Requirements Tracing**

ments of these.

The following table references the requirements specified in [\[2\]](#page-8-1) and links to the fulfill-

<span id="page-13-3"></span>**[RS\_STDT\_00001]** Shall support and explain Blueprints in general [\[TPS\\_STDT\\_00002\]](#page-37-2)

<span id="page-13-4"></span>**[RS\_STDT\_00002]** Formalized description of BSW SWS [\[TPS\\_STDT\\_00014\]](#page-64-1)

<span id="page-13-7"></span>**[RS\_STDT\_00003]** Shall allow to represent port blueprints [\[TPS\\_STDT\\_00007\]](#page-72-0)

<span id="page-13-8"></span>**[RS\_STDT\_00004]** Shall allow to represent shortName patterns [\[TPS\\_STDT\\_00003\]](#page-56-2)

<span id="page-13-10"></span>**[RS\_STDT\_00005]** Shall support keywords and keyword abbreviations [\[TPS\\_STDT\\_00004\]](#page-60-1)

<span id="page-13-6"></span>**[RS\_STDT\_00007]** Shall be based on the AUTOSAR XML schema [\[TPS\\_STDT\\_00033\]](#page-40-0)

conformity of implementations with the AUTOSAR

<span id="page-13-9"></span>**[RS\_STDT\_00010]** Shall refer to ECUC parameter definition [\[TPS\\_STDT\\_00025\]](#page-62-1)

<span id="page-13-12"></span><span id="page-13-11"></span>**[RS\_STDT\_00011]** Shall be able to standardize components [\[TPS\\_STDT\\_00024\]](#page-83-2) **[RS\_STDT\_00012]** Shall be able to standardize architecture [\[TPS\\_STDT\\_00024\]](#page-83-2)

— AUTOSAR CONFIDENTIAL —

<span id="page-13-5"></span>**[RS\_STDT\_00006]** Shall be implemented without compatibility

<span id="page-13-1"></span>**[RS\_STDT\_00008]** Shall provide means to support analyzing the

<span id="page-13-2"></span>**[RS\_STDT\_00009]** Shall be able to represent requirements stated in

standards

SWS

14 of 239

problems to existing template

**Requirement Description Satisfied by**

> [\[TPS\\_STDT\\_00013\]](#page-63-7) [\[TPS\\_STDT\\_00051\]](#page-50-0)

> [\[TPS\\_STDT\\_00053\]](#page-29-0) [\[TPS\\_STDT\\_00067\]](#page-94-1)

> [\[TPS\\_STDT\\_00028\]](#page-51-3)

[\[TPS\\_STDT\\_00038\]](#page-33-1)

[\[TPS\\_STDT\\_00005\]](#page-48-1) [\[TPS\\_STDT\\_00008\]](#page-76-1) [\[TPS\\_STDT\\_00051\]](#page-50-0) [\[TPS\\_STDT\\_00072\]](#page-39-1) [\[TPS\\_STDT\\_00085\]](#page-49-0) [\[TPS\\_STDT\\_00086\]](#page-49-1) [\[TPS\\_STDT\\_00087\]](#page-49-2)

[\[TPS\\_STDT\\_00014\]](#page-64-1) [\[TPS\\_STDT\\_00048\]](#page-51-2) [\[TPS\\_STDT\\_00090\]](#page-65-1) [\[TPS\\_STDT\\_00091\]](#page-65-2)

[\[TPS\\_STDT\\_00003\]](#page-56-2) [\[TPS\\_STDT\\_00006\]](#page-60-2) [\[TPS\\_STDT\\_00010\]](#page-60-3) [\[TPS\\_STDT\\_00021\]](#page-61-0) [\[TPS\\_STDT\\_00028\]](#page-51-3) [\[TPS\\_STDT\\_00048\]](#page-51-2)

[\[TPS\\_STDT\\_00030\]](#page-53-0) [\[TPS\\_STDT\\_00044\]](#page-54-0) [\[TPS\\_STDT\\_00045\]](#page-54-1) [\[TPS\\_STDT\\_00046\]](#page-54-2)

[\[TPS\\_STDT\\_00003\]](#page-56-2) [\[TPS\\_STDT\\_00036\]](#page-59-1) [\[TPS\\_STDT\\_00037\]](#page-60-4)

[\[TPS\\_STDT\\_00025\]](#page-62-1)

[\[TPS\\_STDT\\_00031\]](#page-71-5)

[\[TPS\\_STDT\\_00064\]](#page-33-2)

[\[TPS\\_STDT\\_00066\]](#page-76-2)

[\[TPS\\_STDT\\_00023\]](#page-63-9) [\[TPS\\_STDT\\_00067\]](#page-94-1)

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

15 of 239

<span id="page-14-7"></span>**[RS\_STDT\_00019]** Shall define the mandatory semantics for a

Blueprint

(e.g. invocation and callback/polling interfaces)

<span id="page-14-9"></span>**[RS\_STDT\_00020]** Shall support variants of a VariableDataprototype [\[TPS\\_STDT\\_00028\]](#page-51-3)

<span id="page-14-12"></span>**[RS\_STDT\_00023]** Shall be able to standardize Alias Names [\[TPS\\_STDT\\_00011\]](#page-63-8)

<span id="page-14-2"></span>**[RS\_STDT\_00025]** Shall be able to standardize life cycle states [\[TPS\\_STDT\\_00043\]](#page-71-6)

<span id="page-14-15"></span>**[RS\_STDT\_00026]** Shall allow to represent port interface blueprints [\[TPS\\_STDT\\_00009\]](#page-77-1)

<span id="page-14-5"></span>**[RS\_STDT\_00027]** Shall allow to evaluate the integrity of Blueprints [\[TPS\\_STDT\\_00034\]](#page-50-1)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

derived objects

Blueprints

<span id="page-14-0"></span>**[RS\_STDT\_00014]** Shall be able to express levels of obligation [\[TPS\\_STDT\\_00028\]](#page-51-3)

> [\[TPS\\_STDT\\_00015\]](#page-66-3) [\[TPS\\_STDT\\_00016\]](#page-70-5) [\[TPS\\_STDT\\_00017\]](#page-70-6) [\[TPS\\_STDT\\_00018\]](#page-70-7) [\[TPS\\_STDT\\_00019\]](#page-70-8) [\[TPS\\_STDT\\_00020\]](#page-71-7) [\[TPS\\_STDT\\_00022\]](#page-83-3) [\[TPS\\_STDT\\_00023\]](#page-63-9) [\[TPS\\_STDT\\_00026\]](#page-84-2) [\[TPS\\_STDT\\_00035\]](#page-70-9) [\[TPS\\_STDT\\_00049\]](#page-66-2) [\[TPS\\_STDT\\_00079\]](#page-84-3) [\[TPS\\_STDT\\_00083\]](#page-88-1) [\[TPS\\_STDT\\_00084\]](#page-88-2) [\[TPS\\_STDT\\_00090\]](#page-65-1)

> [\[TPS\\_STDT\\_00067\]](#page-94-1)

[\[TPS\\_STDT\\_00056\]](#page-26-2) [\[TPS\\_STDT\\_00057\]](#page-27-0) [\[TPS\\_STDT\\_00058\]](#page-27-1) [\[TPS\\_STDT\\_00089\]](#page-28-1)

[\[TPS\\_STDT\\_00062\]](#page-63-10)

[\[TPS\\_STDT\\_00063\]](#page-66-4) [\[TPS\\_STDT\\_00065\]](#page-51-0)

[\[TPS\\_STDT\\_00073\]](#page-68-0) [\[TPS\\_STDT\\_00074\]](#page-68-1) [\[TPS\\_STDT\\_00075\]](#page-68-2) [\[TPS\\_STDT\\_00076\]](#page-69-0)

[\[TPS\\_STDT\\_00078\]](#page-22-0)

[\[TPS\\_STDT\\_00080\]](#page-21-0)

[\[TPS\\_STDT\\_00081\]](#page-21-1) [\[TPS\\_STDT\\_00088\]](#page-21-2)

[\[TPS\\_STDT\\_00029\]](#page-24-0)

[\[TPS\\_STDT\\_00039\]](#page-41-0)

[\[TPS\\_STDT\\_00004\]](#page-60-1) [\[TPS\\_STDT\\_00012\]](#page-90-1) [\[TPS\\_STDT\\_00068\]](#page-93-0) [\[TPS\\_STDT\\_00069\]](#page-91-0) [\[TPS\\_STDT\\_00070\]](#page-92-0)

[\[TPS\\_STDT\\_00120\]](#page-98-2) [\[TPS\\_STDT\\_00121\]](#page-99-0)

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-15-9"></span>**[RS\_STDT\_00029]** Shall be able to represent further Blueprints [\[TPS\\_STDT\\_00014\]](#page-64-1)

<span id="page-15-10"></span>**[RS\_STDT\_00030]** Shall allow to standardize package structures [\[TPS\\_STDT\\_00013\]](#page-63-7)

<span id="page-15-4"></span>**[RS\_STDT\_00031]** Shall support general specification items [\[TPS\\_STDT\\_00042\]](#page-26-0)

<span id="page-15-11"></span>**[RS\_STDT\_00034]** Blueprinting of Implicit Communication Behavior [\[TPS\\_STDT\\_00071\]](#page-67-1)

<span id="page-15-12"></span>**[RS\_STDT\_00035]** Shall support blueprinting of keywords [\[TPS\\_STDT\\_00077\]](#page-71-8)

representation of specification items in AUTOSAR

representation of constraint items in AUTOSAR

<span id="page-15-5"></span>**[RS\_STDT\_00040]** Multiplicity of elements in derived objects [\[TPS\\_STDT\\_00032\]](#page-40-1)

— AUTOSAR CONFIDENTIAL —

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

16 of 239

Rights

Manifest

> [\[TPS\\_STDT\\_00100\]](#page-95-2) [\[TPS\\_STDT\\_00102\]](#page-103-1) [\[TPS\\_STDT\\_00103\]](#page-103-2) [\[TPS\\_STDT\\_00104\]](#page-104-1) [\[TPS\\_STDT\\_00123\]](#page-117-0) [\[TPS\\_STDT\\_00156\]](#page-116-1) [\[TPS\\_STDT\\_00187\]](#page-116-2) [\[TPS\\_STDT\\_00188\]](#page-116-3) [\[TPS\\_STDT\\_00192\]](#page-141-2) [\[TPS\\_STDT\\_00193\]](#page-141-3)

> [\[TPS\\_STDT\\_00100\]](#page-95-2) [\[TPS\\_STDT\\_00102\]](#page-103-1) [\[TPS\\_STDT\\_00103\]](#page-103-2) [\[TPS\\_STDT\\_00104\]](#page-104-1) [\[TPS\\_STDT\\_00123\]](#page-117-0) [\[TPS\\_STDT\\_00124\]](#page-106-1) [\[TPS\\_STDT\\_00156\]](#page-116-1) [\[TPS\\_STDT\\_00187\]](#page-116-2) [\[TPS\\_STDT\\_00188\]](#page-116-3) [\[TPS\\_STDT\\_00192\]](#page-141-2) [\[TPS\\_STDT\\_00193\]](#page-141-3)

> [\[TPS\\_STDT\\_00121\]](#page-99-0)

[\[TPS\\_STDT\\_00122\]](#page-99-1) [\[TPS\\_STDT\\_00191\]](#page-140-5) [\[TPS\\_STDT\\_00211\]](#page-99-2)

[\[TPS\\_STDT\\_00102\]](#page-103-1) [\[TPS\\_STDT\\_00103\]](#page-103-2) [\[TPS\\_STDT\\_00104\]](#page-104-1) [\[TPS\\_STDT\\_00107\]](#page-126-1) [\[TPS\\_STDT\\_00108\]](#page-127-0) [\[TPS\\_STDT\\_00109\]](#page-120-2) [\[TPS\\_STDT\\_00112\]](#page-134-4) [\[TPS\\_STDT\\_00113\]](#page-128-0) [\[TPS\\_STDT\\_00114\]](#page-130-1) [\[TPS\\_STDT\\_00119\]](#page-135-2) [\[TPS\\_STDT\\_00124\]](#page-106-1) [\[TPS\\_STDT\\_00126\]](#page-107-1) [\[TPS\\_STDT\\_00129\]](#page-113-1) [\[TPS\\_STDT\\_00138\]](#page-134-5) [\[TPS\\_STDT\\_00139\]](#page-134-6) [\[TPS\\_STDT\\_00140\]](#page-133-2) [\[TPS\\_STDT\\_00141\]](#page-133-3) [\[TPS\\_STDT\\_00142\]](#page-131-2) [\[TPS\\_STDT\\_00143\]](#page-131-3) [\[TPS\\_STDT\\_00144\]](#page-129-3) [\[TPS\\_STDT\\_00145\]](#page-120-3) [\[TPS\\_STDT\\_00146\]](#page-120-4) [\[TPS\\_STDT\\_00157\]](#page-119-1) [\[TPS\\_STDT\\_00159\]](#page-130-2)

<span id="page-16-0"></span>**[RS\_STDT\_00102]** Description of Data Exchange Point Shall Describe Work Product in Methodology

<span id="page-16-1"></span>**[RS\_STDT\_00103]** Description of Data Exchange Point Shall Describe

<span id="page-16-2"></span>**[RS\_STDT\_00104]** Description of Data Exchange Point Shall Describe Tool and Organization

<span id="page-16-3"></span>**[RS\_STDT\_00105]** Description of Data Exchange Point Shall Describe

<span id="page-16-4"></span>**[RS\_STDT\_00106]** Description of Data Exchange Point Shall Describe

Relevant or Excluded Subset of the AUTOSAR

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR Revision

Meta-Model

17 of 239

Intended Use

> [\[TPS\\_STDT\\_00163\]](#page-126-2) [\[TPS\\_STDT\\_00174\]](#page-108-0) [\[TPS\\_STDT\\_00177\]](#page-120-5) [\[TPS\\_STDT\\_00178\]](#page-120-6) [\[TPS\\_STDT\\_00179\]](#page-120-7) [\[TPS\\_STDT\\_00180\]](#page-120-8) [\[TPS\\_STDT\\_00181\]](#page-120-9) [\[TPS\\_STDT\\_00182\]](#page-126-3) [\[TPS\\_STDT\\_00186\]](#page-108-1) [\[TPS\\_STDT\\_00190\]](#page-141-4) [\[TPS\\_STDT\\_00191\]](#page-140-5) [\[TPS\\_STDT\\_00195\]](#page-143-0) [\[TPS\\_STDT\\_00196\]](#page-141-5) [\[TPS\\_STDT\\_00197\]](#page-141-6) [\[TPS\\_STDT\\_00198\]](#page-143-1) [\[TPS\\_STDT\\_00199\]](#page-144-0) [\[TPS\\_STDT\\_00200\]](#page-142-0)

> [\[TPS\\_STDT\\_00130\]](#page-114-0) [\[TPS\\_STDT\\_00157\]](#page-119-1)

> [\[TPS\\_STDT\\_00102\]](#page-103-1) [\[TPS\\_STDT\\_00103\]](#page-103-2) [\[TPS\\_STDT\\_00104\]](#page-104-1) [\[TPS\\_STDT\\_00111\]](#page-136-2) [\[TPS\\_STDT\\_00124\]](#page-106-1) [\[TPS\\_STDT\\_00125\]](#page-137-2) [\[TPS\\_STDT\\_00147\]](#page-136-3) [\[TPS\\_STDT\\_00157\]](#page-119-1) [\[TPS\\_STDT\\_00164\]](#page-137-3) [\[TPS\\_STDT\\_00165\]](#page-137-4)

> [\[TPS\\_STDT\\_00102\]](#page-103-1) [\[TPS\\_STDT\\_00103\]](#page-103-2) [\[TPS\\_STDT\\_00104\]](#page-104-1) [\[TPS\\_STDT\\_00124\]](#page-106-1) [\[TPS\\_STDT\\_00157\]](#page-119-1)

> [\[TPS\\_STDT\\_00157\]](#page-119-1) [\[TPS\\_STDT\\_00174\]](#page-108-0)

> [\[TPS\\_STDT\\_00127\]](#page-113-2) [\[TPS\\_STDT\\_00157\]](#page-119-1) [\[TPS\\_STDT\\_00204\]](#page-146-1) [\[TPS\\_STDT\\_00207\]](#page-146-2)

> [\[TPS\\_STDT\\_00157\]](#page-119-1) [\[TPS\\_STDT\\_00173\]](#page-108-2) [\[TPS\\_STDT\\_00203\]](#page-145-0)

> [\[TPS\\_STDT\\_00126\]](#page-107-1) [\[TPS\\_STDT\\_00157\]](#page-119-1) [\[TPS\\_STDT\\_00172\]](#page-108-3) [\[TPS\\_STDT\\_00186\]](#page-108-1)

> [\[TPS\\_STDT\\_00168\]](#page-112-1) [\[TPS\\_STDT\\_00170\]](#page-112-2)

> [\[TPS\\_STDT\\_00132\]](#page-138-3) [\[TPS\\_STDT\\_00157\]](#page-119-1)

> [\[TPS\\_STDT\\_00115\]](#page-96-0) [\[TPS\\_STDT\\_00116\]](#page-96-1)

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

18 of 239

Limitation of Values of Primitive Attributes

Severity Levels for Compliance with Individual

Usage of AUTOSAR Extension Mechanisms

Comparison of Profiles for Data Exchange Points

— AUTOSAR CONFIDENTIAL —

Relevant Spec Items

Model Completeness

Relevant Constraints

Relevant or Excluded Subset of Model

> [\[TPS\\_STDT\\_00101\]](#page-150-1) [\[TPS\\_STDT\\_00110\]](#page-147-0) [\[TPS\\_STDT\\_00115\]](#page-96-0) [\[TPS\\_STDT\\_00116\]](#page-96-1) [\[TPS\\_STDT\\_00128\]](#page-149-2) [\[TPS\\_STDT\\_00131\]](#page-151-0) [\[TPS\\_STDT\\_00133\]](#page-151-1) [\[TPS\\_STDT\\_00134\]](#page-151-2) [\[TPS\\_STDT\\_00135\]](#page-150-2) [\[TPS\\_STDT\\_00136\]](#page-150-3) [\[TPS\\_STDT\\_00160\]](#page-149-3) [\[TPS\\_STDT\\_00183\]](#page-149-4) [\[TPS\\_STDT\\_00201\]](#page-152-0) [\[TPS\\_STDT\\_00202\]](#page-152-1) [\[TPS\\_STDT\\_00205\]](#page-153-0) [\[TPS\\_STDT\\_00206\]](#page-153-1) [\[TPS\\_STDT\\_00208\]](#page-151-3) [\[TPS\\_STDT\\_00209\]](#page-151-4) [\[TPS\\_STDT\\_00210\]](#page-152-2)

> [\[TPS\\_STDT\\_00105\]](#page-111-1) [\[TPS\\_STDT\\_00106\]](#page-111-2)

> [\[TPS\\_STDT\\_00117\]](#page-97-0) [\[TPS\\_STDT\\_00118\]](#page-98-3) [\[TPS\\_STDT\\_00125\]](#page-137-2) [\[TPS\\_STDT\\_00129\]](#page-113-1) [\[TPS\\_STDT\\_00159\]](#page-130-2) [\[TPS\\_STDT\\_00163\]](#page-126-2) [\[TPS\\_STDT\\_00164\]](#page-137-3) [\[TPS\\_STDT\\_00165\]](#page-137-4) [\[TPS\\_STDT\\_00167\]](#page-139-2) [\[TPS\\_STDT\\_00169\]](#page-135-3)

> [\[TPS\\_STDT\\_00111\]](#page-136-2)

[\[TPS\\_STDT\\_00176\]](#page-108-5)

<span id="page-18-0"></span>**[RS\_STDT\_00118]** AUTOSAR Shall Provide Guidelines for

<span id="page-18-3"></span>**[RS\_STDT\_00120]** AUTOSAR Shall Provide Support for Handling of

<span id="page-18-1"></span>**[RS\_STDT\_00121]** AUTOSAR Shall Provide Guidance for Checking

for Data Exchange Points

<span id="page-18-4"></span>**[RS\_STDT\_00122]** AUTOSAR Shall Provide Guidance for

19 of 239

Incomplete Profiles for Data Exchange Points

Compliance of AUTOSAR Model Against Profiles

Identification of Not Yet Described Aspects within

<span id="page-18-2"></span>**[RS\_STDT\_00125]** Support of AUTOSAR Specific Modeling Patterns [\[TPS\\_STDT\\_00175\]](#page-108-4)

**Table 1.2: Requirements Tracing**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Profiles for Data Exchange Points

Compatibility of Profiles for Data Exchange Points

<span id="page-19-0"></span>**2 Support for Traceability**

1. AUTOSAR Project Objectives

2. AUTOSAR Main Requirements

The used abbreviations are defined in [\[3\]](#page-8-2).

as illustrated in figure [2.2.](#page-20-1)

20 of 239

AUTOSAR has defined four levels of requirements for its standardization work:

4. AUTOSAR Specifications (SWS, TPS, AI, TR, MOD, ATS, EXP etc.)

<span id="page-19-1"></span>**Figure 2.1: Specification levels**

The assignment of platform based documents is realized by the "applies to" relation

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

3. AUTOSAR Requirements Specifications (RS, SRS, ATR)

Mandatory

<span id="page-20-1"></span>**Figure 2.2: Platform based document structure**

<span id="page-20-0"></span>**[TPS\_STDT\_00001] Support bottom up tracing** d Standardization Template supports bottom up tracing between these levels by the meta-class Traceable. This allows to represent traceable entities and to establish traces between those. These entities reside within a [DocumentationBlock](#page-206-0). One prominent place is [Docu](#page-206-0)[mentationBlock](#page-206-0).[trace](#page-207-0) in particular within [Identifiable](#page-215-0).[introduction](#page-216-0). c

<span id="page-20-2"></span>**[constr\_2625] Allowed uptraces wrt. life cycles** d Table [2.1](#page-20-2) defines the allowed combinations of uptraces with respect to life cycle states [\[TPS\\_STDT\\_00064\]](#page-33-2). c*()*

Trace from draft valid obsolete preliminary removed shallBecome

draft 1 1 0 1 0 1 valid 0 1 0 0 0 0 obsolete 1 1 1 1 0 1 preliminary 1 1 0 1 0 1 removed 1 1 1 1 1 1 shallBecomeMandatory 0 1 0 0 0 1 **Table 2.1: Matrix of allowed uptraces wrt. life cycles**

There "'1"' means allowed and "'0"' means not allowed combination. The above [\[con](#page-20-3)[str\\_2625\]](#page-20-3) shall ensure that the tracing element does not have a life cycle state that is

— AUTOSAR CONFIDENTIAL —

Trace to

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-20-3"></span>*[\(RS\\_STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00009\)](#page-13-2)*

in contradiction to the life cycle state of the traced element. E.g. a specification items

**[TPS\_STDT\_00080] Representation of specification items in AUTOSAR documents** d AUTOSAR specification items are represented using the structure with the

• The headline consists of an Id (short name) which shall be written inside squared

• After the Id the [LifeCycleState](#page-218-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051]. If there

• After the [LifeCycleState](#page-218-0) an optional specification item title (long name)

• The next line starts with an opening half bracket and the content of the specification item follows. The end of it shall be marked by the closing half bracket.

• After the closing half bracket an opening round bracket indicates the comma separated list of requirements which are fulfilled by this specification item. The end of it shall be marked by the closing round bracket. If no up traces are available

• The specification items shall describe the semantics and syntax of models.

<span id="page-21-1"></span>**[TPS\_STDT\_00081] Representation of constraint items in AUTOSAR template documents** d AUTOSAR constraint items in template documents are represented us-

• The Id (short name) of the constraint is composed by "constr\_" and a four digit number as identifier. Both shall be written in squared brackets. The four digit

• After the Id the [LifeCycleState](#page-218-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051]. If there

• The constraint content shall be written inside the opening and closing half bracket.

<span id="page-21-2"></span>**[TPS\_STDT\_00088] Representation of constraint items in AUTOSAR non template documents** d AUTOSAR constraint items in AUTOSAR non template documents

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

number (identifier) shall be harmonized globally and committed.

is no [LifeCycleState](#page-218-0) information stated then the state is VALID.

• After the [LifeCycleState](#page-218-0) the constraint title (long name) follows.

• The constraint items shall further restrict the validity of models.

are represented using the structure with the following attributes:

is no [LifeCycleState](#page-218-0) information stated then the state is VALID.

brackets and shall follow [\[TPS\\_STDT\\_00042\]](#page-26-0).

should be stated to improve human readability.

ing the structure with the following attributes:

the round brackets shall be written with empty content.

<span id="page-21-0"></span>is tracing a requirement.

following attributes:

c*[\(RS\\_STDT\\_00037\)](#page-15-0)*

c*[\(RS\\_STDT\\_00038\)](#page-15-1)*

• The headline consists of an Id (short name) which shall be written inside squared

• After the Id the [LifeCycleState](#page-218-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051]. If there

• The constraint content shall be written inside the opening and closing half bracket.

<span id="page-22-0"></span>**[TPS\_STDT\_00078] Representation of requirements in AUTOSAR documents** d AUTOSAR requirements are represented using the structure of [\[TPS\\_STDT\\_00060\]](#page-26-1)

• The requirement (long name) shall be a complete English sentence using one of the keywords from [\[TPS\\_STDT\\_00053\]](#page-29-0). That means a mandatory requirement

• "applies to" shall contain a comma separated tag list with one or more of the

• Type, Description, Rationale, Applies To, Use Case, Dependencies and Support-

• The value of Type shall be one of "valid", "draft" or "obsolete", see

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

• Id (short name) and requirement (long name) are shown in the headline.

is no [LifeCycleState](#page-218-0) information stated then the state is VALID.

• After the [LifeCycleState](#page-218-0) the constraint title (long name) follows.

brackets and shall follow [\[TPS\\_STDT\\_00042\]](#page-26-0).

where the following attributes are presented as a table:

follows the written form: "<who> shall do <what>".

following values "CP", "AP", "FO", "TC", "TA"

ing Material are shown as table rows.

[\[TPS\\_STDT\\_00064\]](#page-33-2).

The rendition is illustrated in figure [2.3.](#page-23-0)

c*[\(RS\\_STDT\\_00036\)](#page-15-2)*

23 of 239

• "implements" represents the uptrace at the end of the table

c*[\(RS\\_STDT\\_00038\)](#page-15-1)*

<span id="page-23-0"></span>**Figure 2.3: Requirements Table**

<span id="page-23-1"></span>**[constr\_2603] Use of "applies to" in context of the specification level** d On specification level 1 and 2 only the requirements table including the appliesTo attribute shall be used. On the specification levels 3 and 4 only the requirements table without the appliesTo attribute shall be used. Exception: Documents of the foundation which are

Rational: This avoids unintentional cross references which disturb the structure of trac-

**[constr\_2604] Allowed uptraces in context of "applies to" values** d Traces to documents of upper specification levels shall be conform to the values assigned to ap-

Note: Patterns of not allowed uptraces are marked with "NOT ALLOWED" in figure [2.4.](#page-24-1)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

handled on specification level 3. c*()*

<span id="page-23-2"></span>ing.

pliesTo. c*()*

<span id="page-24-1"></span>**Figure 2.4: Use of appliesTo**

Note: Optional requirements on level 1 to 4 of the AUTOSAR requirements hierarchy are not allowed. An optional part of an implementation is only optional for the end-user of AUTOSAR. In order to provide this option, the corresponding choice must be mandatory in the according specification. That means, a feature described as "AUTOSAR should support foobar" can never be correct, because the underlying requirements layer is always static and would have no chance to decide whether "foobar" should be part of it or not. A correct writing would be e. g. "AUTOSAR shall support optional

**[TPS\_STDT\_00029] Representation of test items in AUTOSAR documents** d AUTOSAR test items are represented using the structure of [\[TPS\\_STDT\\_00060\]](#page-26-1) where

• Type, Description, Rationale, Use Case, Dependencies, Supporting Material and

• The value of Type shall be one of "valid", "draft" or "obsolete", see

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

• Id (short name) and test item (long name) are shown in the headline.

• The test item (long name) shall be a complete English sentence.

• "implements" represents the uptrace at the end of the table

the following attributes are presented as a table:

Tested Items are shown as table rows.

[\[TPS\\_STDT\\_00064\]](#page-33-2).

c*[\(RS\\_STDT\\_00039\)](#page-15-3)*

25 of 239

<span id="page-24-0"></span>foobar".

The representation of test items [\[TPS\\_STDT\\_00029\]](#page-24-0) can also be used in level 4 as in

<span id="page-25-1"></span>**Figure 2.5: Test Item Table**

Note: The unicodes of the half brackets are for opening half bracket: 0x2308 and for

• **[TPS\_STDT\_00059] [TraceableText](#page-32-0)** d This represents a paragraph level text which can be referenced in order to establish requirements tracing. It is an abstract class from which particular specializations support specific kinds of tracing

<span id="page-25-2"></span>**[constr\_2540] Tagged text category** d The [category](#page-216-1) of [TraceableText](#page-32-0) shall

**SPECIFICATION\_ITEM** The text represents a particular item in the specification. Such an item is a requirement for the implementation of the software

**REQUIREMENT\_ITEM** The text represents a particular requirement. Such an

**CONSTRAINT\_ITEM** The text represents a particular constraint. Such an item is applicable primarily in template specifications. It is similar to a specification item but represents issues that may be validated automatically e.g. by a tool.

**IMPLEMENTATION\_ITEM** The text represents a short description of an implementation. It is applicable primarily within the [introduction](#page-216-0) of a model

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

— AUTOSAR CONFIDENTIAL —

item is applicable primarily in requirement specifications.

such as requirements / constraints. c*[\(RS\\_STDT\\_00008\)](#page-13-1)*

level 3, see figure [2.1.](#page-19-1)

closing half bracket: 0x230B.

<span id="page-25-0"></span>[Traceable](#page-31-0) is specialized in

specification.

element.

26 of 239

be one of

The rendition is illustrated in figure [2.5.](#page-25-1)

**TEST\_ITEM** The text represents a short description of a test. Such an item is

**SAFETY\_\*** The text represents the type of safety requirements. The allowed

<span id="page-26-1"></span>• **[TPS\_STDT\_00060] [StructuredReq](#page-32-1)** d This represents a structured requirement as it is used within AUTOSAR RS documents. c*[\(RS\\_STDT\\_00008,](#page-13-1)*

Note that as [TraceableText](#page-32-0) is aggregated in [DocumentationBlock](#page-206-0) it also requires a proper rendition in printed documents. For an example of a proper rendition

**[constr\_2565] Trace shall not be nested** d Due to the intended atomicity of require-

<span id="page-26-0"></span>**[TPS\_STDT\_00042] namePattern for [shortName](#page-225-0)s of [TraceableText](#page-32-0) in Standardization Documents** d The intended name pattern applicable to short names [TraceableText](#page-32-0) (in fact representing e.g. requirement tags) in AUTOSAR standard-

• keyword(TraceCategory) is defined in [\[3\]](#page-8-2) in keyword set Information-

• module is either module abbreviation in [\[5\]](#page-8-4) or an entry of the keyword set DocumentAbbreviations with classification DocumentAbbreviation in [\[3\]](#page-8-2). Inside one document only the same module abbreviation or keyword shall be used.

• special is one of (SPEC, NA, GEN, CONSTR). Note that special may also have an optional index. This allows to provide different special items with more detailed

Note that some existing specifications historically contain multiple abbreviations inside the document and do therefore not follow this pattern. These are exceptions and shall

**[TPS\_STDT\_00056] Identifying not applicable requirements** d For those requirements which are not applicable to a particular specification, [\[TPS\\_STDT\\_00042\]](#page-26-0) allows

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

c*[\(RS\\_STDT\\_00009,](#page-13-2) [RS\\_STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00001,](#page-13-3) [RS\\_STDT\\_00031\)](#page-15-4)*

ments respectively specification items, [Traceable](#page-31-0) shall not be nested. c*()*

{keyword(TraceCategory)}\_{module}\_({special}[\_{index}])|{index}

Categories, entries with classification TraceCategory.

applicable primarily in test specifications.

c*()*

*[RS\\_STDT\\_00009\)](#page-13-2)*

<span id="page-26-3"></span>see [\[TPS\\_STDT\\_00001\]](#page-20-0) above.

ization documents is defined as

• index is a numerical index

<span id="page-26-2"></span>not be applied to new documents.

information.

the special to be NA.

27 of 239

In this pattern, the placeholders are defined as:

values (\*) are defined in [TPS\_SAFEX\_00102] in [\[4\]](#page-8-3).

In order to apply this, specification item with the [shortName](#page-225-0) e.g ([RS\_STDT\_NA] or even [RS\_STDT\_NA\_00099]) may be created which traces back to the not applicable

By this, not applicable requirements are easily identified in requirements tracing tables. Requirements tracing is complete since it also explicitly expresses the not applicable

<span id="page-27-0"></span>**[TPS\_STDT\_00057] Identifying generally fulfilled requirements** d For those requirements which are fulfilled by a generic concept, [\[TPS\\_STDT\\_00042\]](#page-26-0) allows the

In order to apply this, specification item with an appropriate [shortName](#page-225-0) (e.g. [RS\_STDT\_GEN] or even [RS\_STDT\_GEN\_00098]) may be created which traces back

By this, requirements considered to be fulfilled in general are easily identified in requirements tracing tables. Requirements tracing is complete since it also explicitly

<span id="page-27-1"></span>**[TPS\_STDT\_00058] Identifying requirements which need more specialization** d For those requirements which are fulfilled by items in a general specification together with items in individual specifications, [\[TPS\\_STDT\\_00042\]](#page-26-0) allows the special to be

In order to apply this, an item with an appropriate [shortName](#page-225-0) (e.g. [RS\_STDT\_SPEC] or even [RS\_STDT\_SPEC\_00092]) may be crated which traces back to the require-

By this,it is possible to identify the requirement items in the general specification, which need complementary items in an individual specification. This finally allows to perform

Figure [2.6](#page-28-2) illustrates a requirements tracing table which utilizes the features provided

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

ment items which need additional items in the individual specification.

a complete requirements tracing. c*[\(RS\\_STDT\\_00031\)](#page-15-4)*

by [\[TPS\\_STDT\\_00056\]](#page-26-2) and [\[TPS\\_STDT\\_00058\]](#page-27-1):

expresses the generally (or implicitly fulfilled) requirements. c*[\(RS\\_STDT\\_00031\)](#page-15-4)*

requirement items.

special to be GEN.

SPEC.

28 of 239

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

should[1](#page-28-3) be:

29 of 239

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

<span id="page-28-2"></span>**Figure 2.6: Example for trace table using NA and SPEC**

<span id="page-28-1"></span>**[TPS\_STDT\_00089] Identifying specification items which are constraints in AUTOSAR non template documents** d For those specification items which are constraints, [\[TPS\\_STDT\\_00042\]](#page-26-0) allows the special to be CONSTR. In order to apply this, an item with an appropriate shortName (e.g. [SWS\_Dem\_CONSTR\_06101]) may be

<span id="page-28-0"></span>**[TPS\_STDT\_00052] Characteristics of [TraceableText](#page-32-0)** d [TraceableText](#page-32-0)

<span id="page-28-3"></span><sup>1</sup>This usage of the word "should" indicates that this is not always easy to decide. For example

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

— AUTOSAR CONFIDENTIAL —

created. For this case, the numerical index is mandatory. c*[\(RS\\_STDT\\_00031\)](#page-15-4)*

[\[TPS\\_STDT\\_00052\]](#page-28-0) could also have been divided in one [TraceableText](#page-32-0) per item.

**Requirements traceability to SRS CAN**

[RS\_BSW\_007] Requirement title … [SWS\_CANIF\_0784]

• **identifiable**: [TraceableText](#page-32-0) shall be identified by a unique short name (see [\[TPS\\_STDT\\_00042\]](#page-26-0)). This is automatically fulfilled by applying the AUTOSAR

• **specific**: [TraceableText](#page-32-0) should be written such that the content is unambiguous and comprehensive - even if this would not result in an elegant writing style.

• **verifiable**: The content of [TraceableText](#page-32-0) should be written concrete such that it can be verified - not necessarily automatically but at least by human experts.

In particular the requirement levels specified in [\[TPS\\_STDT\\_00053\]](#page-29-0) shall be ap-

<span id="page-29-0"></span>**[TPS\_STDT\_00053] Expression of obligation** dThe following verbal forms for the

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

• **atomic**: One [TraceableText](#page-32-0) should cover one particular issue.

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

place requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

<span id="page-30-0"></span>**[TPS\_STDT\_00054] Organisation of [TraceableText](#page-32-0)** d A set of [TraceableText](#page-32-0)

• **hierarchical structure:** Multiple [TraceableText](#page-32-0)s shall be structured in several successive levels - this is mostly ensured by the templates for the different kind

• **completeness:** [TraceableText](#page-32-0) at one level shall fully implement all [Trace-](#page-32-0)

• **external consistency:** Multiple [TraceableText](#page-32-0)s shall not contradict each

• **no duplication of information within any level of the hierarchical structure**: The content of one [TraceableText](#page-32-0) shall not be repeated in any other [Trace-](#page-32-0)

• **maintainability:** A set of [TraceableText](#page-32-0) can be modified or extended, e.g. by introduction of new versions of TraceableText or by adding/removing [TraceableText](#page-32-0). The [shortName](#page-225-0) of [TraceableText](#page-32-0) shall not be reused or

<span id="page-30-1"></span>**[TPS\_STDT\_00050] namePattern for AUTOSAR delivered Files** d The intended

• keyword(DocumentCategory) is defined in [\[3\]](#page-8-2) in keyword set Informa-

• DocumentName is the [shortName](#page-225-0) of the [Keyword](#page-92-1) according to [\[3\]](#page-8-2), keyword set DocumentAbbreviation entries with classification DocumentAbbreviation

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[ableText](#page-32-0) within the same level of the hierarchical structure.

The levels mentioned in [\[TPS\\_STDT\\_00054\]](#page-30-0) are illustrated in figure [2.1.](#page-19-1)

AUTOSAR\_{keyword(DocumentCategory)}\_{DocumentName}

In this pattern, the placeholders are defined as:

or the shortName of the module in [\[5\]](#page-8-4)

name pattern applied for filenames of AUTOSAR delivered files is defined as

tionCategories, entries with classification DocumentCategory.

another vendor may omit the same item.

within a specification shall have the following properties:

of AUTOSAR specifications.

[ableText](#page-32-0) of the previous level.

provides.)

c*[\(RS\\_STDT\\_00014\)](#page-14-0)*

other.

changed.

c*[\(RS\\_STDT\\_00008\)](#page-13-1)*

c*[\(RS\\_STDT\\_00009\)](#page-13-2)*

Identifiable Paginateable

- - 

 

«atpVariation»

«atpVariation»

+structuredReq 0..1

+trace 0..1

> +rationale 0..1

+dependencies 0..1

+description 0..1

> +useCase 0..1

+conflicts 0..1

> 0..1 +remark 0..1

requirements / constraints. This supports for example the

ProjectObjectives <- MainRequirements <- Features <-

+supportingMaterial

- - 

-

- - 

-

> «invariant» {These elements shall not be nested recursively}

-

-

+text 1

 

 

 

 

 

 

«atpMixed» DocumentationBlock

Identifiable Paginateable

TraceableText

Referrable

StructuredReq + appliesTo: standardNameEnum [0..\*]

<span id="page-31-0"></span>**Figure 2.7: Requirements and Tracing**

Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

trace [Traceable](#page-31-0) \* ref This assocation represents the ability to trace to upstream

**Table 2.2: Traceable**

— AUTOSAR CONFIDENTIAL —

bottom up tracing

RequirementSpecs <- BSW/AI **Tags:** xml.sequenceOffset=20

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

+ date: DateTime + importance: String + issuedBy: String + type: String

«enumeration» standardNameEnum AP CP FO TA TC

Traceable

*Class Traceable* (abstract)

32 of 239

+trace 0..\*

MultilanguageReferrable

+testedItem 0..\*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

reference target for all Traceables. *Base ARObject*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1) Subclasses* [StructuredReq,](#page-32-1) *TimingConstraint*, [TraceableText](#page-32-0) *Attribute Type Mul. Kind Note*

*Class* **TraceableText**

*Class* **StructuredReq**

33 of 239

*[Traceable](#page-31-0)*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

Note that this can be rendered as a labeled list.

features are collected.

*Attribute Type Mul. Kind Note*

*[Traceable](#page-31-0)*

<span id="page-32-0"></span>• **shortName** represents the tag for tracing • **longName** represents the head line

• **category** represents the kind of the tagged text

The following approach appliles:

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to denote a traceable text item such as requirements etc.

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *Paginateable*, *[Referrable](#page-225-1)*,

<span id="page-32-1"></span>**Table 2.3: TraceableText**

*Note* This represents a structured requirement. This is intended for a case where specific requirements for

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *Paginateable*, *[Referrable](#page-225-1)*,

appliesTo standardNameEnum \* attr This attribute represents the platform the requirement is

conflicts [DocumentationBlock](#page-206-0) 0..1 aggr This represents an informal specification of conflicts.

date DateTime 1 attr This represents the date when the requirement was

dependencies [DocumentationBlock](#page-206-0) 0..1 aggr This represents an informal specifiaction of

description [DocumentationBlock](#page-206-0) 0..1 aggr Ths represents the general description of the

importance String 1 attr This allows to represent the importance of the

issuedBy String 1 attr This represents the person, organization or authority

5

— AUTOSAR CONFIDENTIAL —

assigned to.

initiated.

xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=5

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=8

which issued the requirement. **Tags:** xml.sequenceOffset=6

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

superclass Traceable.

requirement.

requirement.

**Tags:** xml.namePlural=APPLIES-TO-DEPENDENCIES

dependencies. Note that upstream tracing should be formalized in the property trace provided by the

**Tags:** xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

text [DocumentationBlock](#page-206-0) 1 aggr This represents the text to which the tag applies.

4

remark [DocumentationBlock](#page-206-0) 0..1 aggr This represents an informal remark. Note that this is not

testedItem [Traceable](#page-31-0) \* ref This assocation represents the ability to trace on the

type String 1 attr This attribute allows to denote the type of requirement to

useCase [DocumentationBlock](#page-206-0) 0..1 aggr This describes the relevant use cases. Note that formal

**Table 2.4: StructuredReq**

In order to support evolution and backward compatibility of the standardized model elements like port prototype blueprints, port interfaces, keyword abbreviations, SW-Cs (in ASW) or of the API of a BSW module etc. AUTOSAR supports life cycles. The meta model and the details of the application of this meta model is specified in chapter "Life

<span id="page-33-1"></span>**[TPS\_STDT\_00038] Life Cycle Support** d STDT is able to express information about the state of the blueprints by references from within a [LifeCycleInfoSet](#page-218-1). c

**[TPS\_STDT\_00064] Applied Life Cycle Information Sets on AUTOSAR provided**

The following life cycle states are applied for AUTOSAR provided model elements.

**valid** This indicates that the related entity is a valid part of the document. This is the

**draft** This indicates that the related entity is introduced newly in the model but still

— AUTOSAR CONFIDENTIAL —

experimental. This information is published but is subject to be changed without

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-33-0"></span>**3 Life Cycle of AUTOSAR Definitions**

Cycle Support" of Generic Structure Template [\[7\]](#page-8-6).

They correspond to [TPS\_GST\_00051]:

backward compatibility management.

<span id="page-33-2"></span>*[\(RS\\_STDT\\_00016\)](#page-14-1)*

default.

34 of 239

**Models (M1)** d

[DocumentationBlock](#page-206-0) 0..1 aggr This represents an informal specifiaction of the

etc.

relation.

**Tags:** xml.sequenceOffset=20

essential part of the requirement. **Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=7

**Tags:** xml.sequenceOffset=35

supporting material.

acceptance tests.

modeled as annotation, since these remark is still

same specification level. This supports for example the of

denote for example is it an "enhancement", "new feature"

references to use cases should be done in the trace

rationale [DocumentationBlock](#page-206-0) 0..1 aggr This represents the rationale of the requirement.

*Class* **StructuredReq**

supporting Material

**obsolete** This indicates that the related entity is obsolete and kept in the model for

**preliminary** This indicates that the related entity is preliminary in the model. It is sub-

**removed** This indicates that the related entity is removed from the model. It shall not

**shallBecomeMandatory** This indicates that the related entity should be mandatory

If an object is not referenced in a [LifeCycleInfoSet](#page-218-1), the related entity is a valid part

Note that according to [\[TPS\\_STDT\\_00064\]](#page-33-2) if there is no life cycle information for an element then it is defined that the element is valid. In other words, in general there is no need to define a [LifeCycleInfoSet](#page-218-1) with [defaultLcState](#page-218-3) "valid". Nevertheless there might be use cases when it could be useful to explicitly define such a [LifeCycleInfoSet](#page-218-1). For example if element "x" gets life cycle state "obsolete" and subsequently this is identified as an error and the life cycle returns back to "valid". This

Listing [3.1](#page-34-0) provides the ARXML representation of the life cycle according to

**Listing 3.1: AUTOSAR Standard [LifeCycleStateDefinitionGroup](#page-219-0)**

— AUTOSAR CONFIDENTIAL —

**<LIFE-CYCLE-STATE-DEFINITION-GROUP>**

Standards**</L-4>**

**<!-- LifeCycleStateDefinitionGroup: AutosarLifeCycleStates -->**

**<SHORT-NAME>**AutosarLifeCycleStates**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Life Cycle Definitions used in AUTOSAR

definitions used by AUTOSAR on M1 and M2 level. See also [TPS\_GST\_00051] respectively [TPS\_GST\_00064].**</**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<L-2 L=**"EN"**>**This set represents the life cycle

type [Referrable](#page-225-1): [lcObject](#page-217-0), respectively [useInstead](#page-218-2).

alternative solution.

provided whenever possible.

of the current model. c*[\(RS\\_STDT\\_00025\)](#page-14-2)*

could be documented in such a [LifeCycleInfoSet](#page-218-1).

<span id="page-34-0"></span>[TPS\_GST\_00051] respectively [\[TPS\\_STDT\\_00064\]](#page-33-2).

**<LONG-NAME>**

**</LONG-NAME>**

**L-2>**

**<!-- LifeCycleState: valid -->**

**<DESC>**

**</DESC> <LC-STATES>**

35 of 239

development.

compatibility reasons. If this tag is set, the note shall express the recommended

ject to be changed without backwards compatibility management. An AUTOSAR release does not contain such elements. It is intended for AUTOSAR internal

be used and should not even appear in documents. An AUTOSAR release does not contain such elements. It is intended for AUTOSAR internal development.

Even if such removed elements are not included in an .arxml they can still be referenced in a [LifeCycleInfoSet](#page-218-1) by using the atpUriDef attribute of

from the semantical perspective and will become mandatory in future. It is yet left optional to avoid backwards compatibility issues. Such elements should be

**<LIFE-CYCLE-STATE>**

**<LONG-NAME>**

**</LONG-NAME>**

**</LIFE-CYCLE-STATE>**

**<LIFE-CYCLE-STATE>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

**<!-- LifeCycleState: draft -->**

**<DESC>**

**</DESC>**

**<!-- LifeCycleState: obsolete --> <LIFE-CYCLE-STATE>**

**<LONG-NAME>**

**</LONG-NAME>**

**<INTRODUCTION>**

**</INTRODUCTION> </LIFE-CYCLE-STATE> <!-- LifeCycleState: preliminary --> <LIFE-CYCLE-STATE>**

**<DESC>**

**</DESC>**

**<P>**

**</P>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

36 of 239

recommended alternative solution.**</L-1>**

**</LIFE-CYCLE-STATE>**

**<SHORT-NAME>**valid**</SHORT-NAME>**

**<L-2 L=**"EN"**>**This indicates that the related entity is a valid part of the document. This is the

**<L-2 L=**"EN"**>**This indicates that the related entity is introduced newly in the (meta) model but still experimental. This information is

**<L-2 L=**"EN"**>**This indicates that the related entity is obsolete and kept in the (meta) model for

**<L-1 L=**"EN"**>**If this life cycle state is set, the

**<L-2 L=**"EN"**>**This indicates that the related entity is preliminary in the (meta) model. It is subject to be changed without backwards compatibility management. An AUTOSAR release

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

backward compatibility management.**</L-2>**

published but is subject to be changed without

**<L-4 L=**"EN"**>**VALID**</L-4>**

default.**</L-2>**

**<SHORT-NAME>**draft**</SHORT-NAME>**

**<SHORT-NAME>**obsolete**</SHORT-NAME>**

compatibility reasons. **</L-2>**

**<SHORT-NAME>**preliminary**</SHORT-NAME>**

**<L-4 L=**"EN"**>**PRELIMINARY**</L-4>**

— AUTOSAR CONFIDENTIAL —

**<L-4 L=**"EN"**>**OBSOLETE**</L-4>**

**<TT TYPE=**"ARMetaClassRole"**>**LifeCycleInfo.remark**</TT>** shall express the

**<L-4 L=**"EN"**>**DRAFT**</L-4>**

does not contain such elements. It is intended

**<L-2 L=**"EN"**>**This indicates that the related entity is still in the (meta) model for whatever reason

. It shall not be used and should not even

**<L-1 L=**"EN"**>**An AUTOSAR release does not contain such elements. It is intended for AUTOSAR internal development. **<BR />** Removed elements are not included in an .arxml delivery but can be referenced in a LifeCycleInformationSet by

**<SHORT-NAME>**shallBecomeMandatory**</SHORT-NAME>**

**<L-4 L=**"EN"**>**SHALL-BECOME-MANDATORY**</L-4>**

provided whenever possible.**</L-2>**

**<L-2 L=**"EN"**>**This indicates that the related entity should be mandatory from the semantical

perspective and will become mandatory in future. It is yet left optional to avoid backwards compatibility issues. Such elements should be

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

for AUTOSAR internal development.**</L-2>**

**</DESC>**

**<!-- LifeCycleState: removed -->**

**</LIFE-CYCLE-STATE>**

**<LIFE-CYCLE-STATE>**

**<LONG-NAME>**

**</LONG-NAME>**

**<INTRODUCTION>**

**<TT TYPE=**"ARStereotype"**>**atpUriDef**</TT>** attributes of type

**</INTRODUCTION> </LIFE-CYCLE-STATE>**

**<LIFE-CYCLE-STATE>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

**</LC-STATES>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

37 of 239

**</LIFE-CYCLE-STATE>**

**</LIFE-CYCLE-STATE-DEFINITION-GROUP>**

— AUTOSAR CONFIDENTIAL —

**</P>**

**<DESC>**

**</DESC>**

**<P>**

**<TT TYPE=**"ARMetaClass"**>**Referrable**</TT>**:

**<SHORT-NAME>**removed**</SHORT-NAME>**

appear in documents. **</L-2>**

**<L-4 L=**"EN"**>**REMOVED**</L-4>**

using the

**<TT TYPE=**"ARMetaClassRole"**>**LifeCycleInfo.lcObject**</TT>**, respectively **<TT TYPE=**"ARMetaClassRole"**>**LifeCycleInfo.useInstead**</TT>**.**</L-1>**

**<!-- LifeCycleState: shallBecomeMandatory -->**

Blueprinted Element Side (derived elements)

0..\*

«input»

VFB Interfaces

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-37-0"></span>**4 The Principles of Blueprints**

Blueprint Side

1

VFB AUTOSAR Standard Package

1 «SPEM\_Aggregation»

> AUTOSAR Specification of Application Interfaces

interfaces (namely [PortInterface](#page-223-0)s).

figure [4.2.](#page-38-0) It is based on three entities:

38 of 239

<span id="page-37-1"></span>**4.1 Abstract pattern for Blueprints**

*[\(RS\\_STDT\\_00001\)](#page-13-3)*

<span id="page-37-2"></span>**[TPS\_STDT\_00002] The Principles of Blueprints** d This chapter describes the support of the AUTOSAR meta-model for the pre-definition of model elements taken as the basis for further modeling. These pre-definitions are called blueprints. c

For example, an authoring tool provides the such predefined [PortInterface](#page-223-0) as a

Derive From Blueprint

«output»

Blueprint Blueprinted Element

BluePrint Validation Report

Define VFB Interfaces

<span id="page-37-3"></span>**Figure 4.1: Blueprint methodology approach**

Figure [4.1](#page-37-3) illustrates the usecase. The blueprint is on one hand used as an input to derive objects (DeriveFromBlueprint) and later also used to validate the derived objects. As an example the figure shows that the application interfaces are used to derive VFB

The blueprint approach is represented by the abstract blueprint structure as shown in

— AUTOSAR CONFIDENTIAL —

«output» 0..1 «input» 1..\*

Validate Blueprinted Element

«output»

kind of toolbox from which the definitions can be copied to a project.

«input»

«input»

• **Blueprint**, represented by [AtpBlueprint](#page-45-0), acts as the predefinition of the ele-

But there might be additional elements to support the fact that it is a blueprint. An example for this is that [PortPrototypeBlueprint](#page-75-0) also specifies [initValue](#page-75-1)s which is not the case for [PortPrototype](#page-224-0) which get their initial values from

• **Blueprinted Element**, represented by [AtpBlueprintable](#page-45-1), acts as the element which was derived from the Blueprint. These elements are derived from blueprints mainly by copy and refine. This "refine" may add further attribute values, update [shortName](#page-225-0) etc. The details of possible refinements are specified

Note that the subsequent processing of blueprinted elements (e.g. RTE genera-

• **Blueprint Mapping**, represented by [AtpBlueprintMapping](#page-45-2), acts as a reference between blueprints and their derived elements. The main purpose of this

**–** provide the ability to validate for each derived element that they conform to

Identifiable

BlueprintPolicySingle «atpMixed»

+blueprintPolicy 0..\*

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

BlueprintPolicy + attributeName: String

BlueprintPolicyNotModifiable

BlueprintPolicyModifiable

DocumentationBlock

+blueprintDerivationGuide 0..1

Identifiable

AtpBlueprint

BlueprintPolicyList

+ maxNumberOfElements: PositiveInteger + minNumberOfElements: PositiveInteger

«atpVariation»

<span id="page-38-0"></span>1

«atpAbstract,atpUriDef»

«atpAbstract» +/atpBlueprintedElement

of [AtpBlueprint](#page-45-0). An example is given in figure [4.3.](#page-39-2)

+/atpBlueprint 1

AtpBlueprintable

**Figure 4.2: Abstract Blueprint Structure**

Meta-classes for elements eligible for blueprinting are defined as specializations of [AtpBlueprintable](#page-45-1) while meta-classes for blueprints are defined as specializations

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

39 of 239

for each blueprint individually.

tion) does not refer to the blueprints anymore.

ARElement AtpStructureElement PortPrototypeBlueprint

BlueprintMapping

<span id="page-39-2"></span>**Figure 4.3: Port Blueprints as an example for separate meta-classes for Blueprint and**

<span id="page-39-1"></span>**[TPS\_STDT\_00072] Same Meta Class For Blueprints and Derived Objects** d For most of the elements eligible for blueprinting, no extra meta-class is required because the same meta-class applies for blueprints and blueprinted elements. The meta-class of such an element inherits from both [AtpBlueprint](#page-45-0) and [AtpBlueprintable](#page-45-1). c

**[TPS\_STDT\_00041] Constraints may be violated in Blueprints** d For blueprints using the same meta-class as the derived objects, the constraints defined for these ob-

• Referenced objects may not exist. Strictly speaking, references in blueprints can

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

<span id="page-39-0"></span>*[\(RS\\_STDT\\_00017\)](#page-14-3)* An example is given in figure [4.4.](#page-40-2)

jects may be violated by the blueprints such as:

all be considered as atpUriDef

c*[\(RS\\_STDT\\_00002,](#page-13-4) [RS\\_STDT\\_00006,](#page-13-5) [RS\\_STDT\\_00007\)](#page-13-6)*

• Required attributes may be missing.

AtpBlueprint

«atpAbstract,atpUriDef»

+/atpBlueprint 1

{redefines atpBlueprint}

+blueprint 1

**blueprinted Element**

Identifiable

{redefines atpBlueprintedElement}

AtpBlueprintable

«atpAbstract»

+derivedObject 1

ARElement AtpType

+/atpBlueprintedElement 1

Identifiable

«atpAbstract,atpUriDef»

+ isService: Boolean

AtpBlueprintMapping

PortInterface

<span id="page-40-2"></span>**Figure 4.4: PortInterface Blueprints as an example for using the same meta-class for**

<span id="page-40-0"></span>**[TPS\_STDT\_00033] Recognize Blueprints** d According to [\[7\]](#page-8-6) the blueprints reside in a package of [category](#page-216-1) "BLUEPRINT". Downstream AUTOSAR Tools such as RTEgenerator shall ignore Elements living in a package of [category](#page-216-1) "BLUEPRINT". c

Blueprints are specializations of [AtpBlueprint](#page-45-0). Introduction of standardization therefore does not introduce compatibility problems to existing templates. Note that since AUTOSAR 4.0.3 AtpBlueprint.shortNamePattern is replaced by [Identifier](#page-57-1).[namePattern](#page-57-2) resp. [CIdentifier](#page-57-3).[namePattern](#page-57-4). In addition since AUTOSAR 4.4.0 [blueprintValue](#page-56-3) exists and is used e.g. in the context of ARMQL

**[TPS\_STDT\_00032] BlueprintPolicy** d Blueprintable elements shall be characterized

• [BlueprintPolicyNotModifiable](#page-47-1) means, that the related attribute is not

• [BlueprintPolicyList](#page-46-0) means, that the related attribute is modifiable during the blueprinting. It applies only to an attribute with upper multiplicity greater than

• [BlueprintPolicySingle](#page-47-2) means, that the related attribute is modifiable during the blueprinting. It applies only to an attribute with upper multiplicity equal 1 (see

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

by BlueprintPolicy to indicate whether they will be modifiable or not modifiable.

modifiable during the blueprinting (see listing [4.1\)](#page-41-1).

+ serviceKind: ServiceProviderEnum [0..1]

BlueprintMapping

AtpBlueprint

+/atpBlueprint 1

{redefines atpBlueprint}

+blueprint 1

**Blueprint and blueprinted Element**

*[\(RS\\_STDT\\_00006,](#page-13-5) [RS\\_STDT\\_00007\)](#page-13-6)*

<span id="page-40-1"></span>(AUTOSAR Model Query Language).

1 (see listing [4.2\)](#page-42-0).

listing [4.3\)](#page-42-1).

<span id="page-40-3"></span>c*[\(RS\\_STDT\\_00040\)](#page-15-5)*

**[constr\_2590] One BlueprintPolicy is allowed** d For each attribute of a blueprint, at

<span id="page-41-3"></span>**[constr\_2591] BlueprintPolicyNotModifiable** d If [BlueprintPolicyNotModifi](#page-47-1)[able](#page-47-1) is assigned to an attribute, then during blueprinting it is not allowed to modify the

<span id="page-41-4"></span>**[constr\_2592] No BlueprintPolicy** d If no [BlueprintPolicy](#page-46-1) is assigned to an attribute, then arbitrary modifications are allowed while deriving from the blueprint. c

**[constr\_2593] Expression for identifying the attribute a BlueprintPolicy relates to** d The expression language for identifying the related attribute of a [BlueprintPolicy](#page-46-1) is a subset version of xpath, see [\[8\]](#page-8-7). For navigation over the model we use the names

<span id="page-41-0"></span>**[TPS\_STDT\_00039] Xpath Expressions for [BlueprintPolicy](#page-46-1)** d The [Blueprint-](#page-46-1)[Policy](#page-46-1) uses a subset of xpath expressions described in Table [4.1.](#page-41-2) Other xpath expressions shall not be use to avoid complexity. The root node is the blueprint owning

@<attribute>='<value>' Selects an element node, which has the <attribute> set to

**Table 4.1: Allowed xpath expressions in [BlueprintPolicy](#page-46-1)**

The xpath expression [n] in Table [4.1](#page-41-2) starts with [1] due to the XML Path Language Specification [\[8\]](#page-8-7). The use of [n] is only allowed for ordered elements. One

In listing [4.1](#page-41-1) the root node is selected by the nodename (COMPU-INTERNAL-TO-PHYS). In listing [4.2](#page-42-0) the root node is selected by nodename/nodename/\* (COMPU-

**Listing 4.1: Example for BlueprintPolicyNotModifiable**

**<ATTRIBUTE-NAME>**COMPU-INTERNAL-TO-PHYS**</ATTRIBUTE-NAME>**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<SHORT-NAME>**Dem\_DebounceResetStatusType**</SHORT-NAME>**

text()='<value>' Selects an element node, which contains the text <value>

nodename Selects all nodes with the name "nodename"

<value>

most one [BlueprintPolicy](#page-46-1) is allowed. c*()*

the [BlueprintPolicy](#page-46-1). c*[\(RS\\_STDT\\_00040\)](#page-15-5)*

@ Selects attributes

/ Selects from the root node

\* Matches any element node [n] Selects the n-th element node

[BlueprintPolicy](#page-46-1) can refine more than one attribute.

<span id="page-41-1"></span>INTERNAL-TO-PHYS/COMPU-SCALES/\*).

**<CATEGORY>**TEXTTABLE**</CATEGORY>**

**<BLUEPRINT-POLICY-NOT-MODIFIABLE>**

**</BLUEPRINT-POLICY-NOT-MODIFIABLE>**

**<COMPU-METHOD>**

42 of 239

**<BLUEPRINT-POLICYS>**

**</BLUEPRINT-POLICYS> <COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES>**

<span id="page-41-2"></span>**Path Expressions Description**

as they are used in XML. c*()*

<span id="page-41-5"></span>*()*

value of the attribute and all its contained content. c*()*

**<COMPU-SCALE>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-INTERNAL-TO-PHYS>**

**<CATEGORY>**TEXTTABLE**</CATEGORY>**

**<BLUEPRINT-POLICY-LIST>**

**</COMPU-METHOD>**

<span id="page-42-0"></span>**<COMPU-METHOD>**

**<BLUEPRINT-POLICYS>**

**NAME>**

**<P>**

**</P> <P>**

**</P> <P>**

**</P>**

**</BLUEPRINT-POLICYS> <COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES> <COMPU-SCALE>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x00**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x00**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x01**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x01**</UPPER-LIMIT>**

**Listing 4.2: Example for BlueprintPolicyList**

**<ATTRIBUTE-NAME>**COMPU-INTERNAL-TO-PHYS/COMPU-SCALES/\***</ATTRIBUTE-**

**<L-1 L=**"EN"**>**0x01...0x3F is configuration dependent**</L-1>**

**<L-1 L=**"EN"**>**0x40...0xFF is Reserved by Document**</L-1>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x00**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x00**</UPPER-LIMIT>**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<MAX-NUMBER-OF-ELEMENTS>**3**</MAX-NUMBER-OF-ELEMENTS>**

**<VT>**DEM\_DEBOUNCE\_STATUS\_FREEZE**</VT>**

**<VT>**DEM\_DEBOUNCE\_STATUS\_RESET**</VT>**

**<SHORT-NAME>**Dcm\_SecLevelType**</SHORT-NAME>**

**<L-1 L=**"EN"**>**0x00 is locked**</L-1>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE>**

**<VT>**DCM\_SEC\_LEV\_LOCKED**</VT>**

<span id="page-42-1"></span>The listing [4.3](#page-42-1) illustrates the use of [BlueprintPolicySingle](#page-47-2).

**</BLUEPRINT-POLICY-LIST>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-INTERNAL-TO-PHYS>**

**</COMPU-METHOD>**

**Listing 4.3: Example for BlueprintPolicySingle**

**<L-2 L=**"EN"**>**Cluster of information regarding acceleration and acceleration saturation feedbacks from Vehicle Longitudinal Control (VLC) to Adaptive Cruise Control (ACC). This information

**<L-1 L=**"EN"**>**Shall only refer to an interface of vendor xyz

AISpecification/PortInterfaces\_Blueprint/AFbForCmft1**</INTERFACE-REF**

**<ATTRIBUTE-NAME>**PORTS/P-PORT-PROTOTYPE/SHORT-NAME[@NAME-PATTERN='{Name}\_AsymDecrypt']**</ATTRIBUTE-NAME>**

> **<L-1 L=**"EN"**>**Name = {ecuc(Csm/CsmAsymDecrypt/ CsmAsymDecryptConfig.SHORT-NAME)}**</L-1>**

**<SHORT-NAME NAME-PATTERN=**"{Name}\_AsymDecrypt"**>**AsymDecrypt**</**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<PROVIDED-INTERFACE-TREF DEST=**"CLIENT-SERVER-INTERFACE"**>**/ AUTOSAR/Csm/ClientServerInterfaces\_Blueprint/ CsmAsymDecrypt**</PROVIDED-INTERFACE-TREF>**

In listing [4.4](#page-43-0) the [BlueprintPolicySingle](#page-47-2) selects an element node with attribute which equals a defined string (PORTS/P-PORT-PROTOTYPE/SHORT-

**Listing 4.4: Example for BlueprintPolicySingle with attribute name pattern**

**Listing 4.5: Selected element node <SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**AFbForCmft**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Acceleration Feedback for Comfort**</L-4>**

**<ATTRIBUTE-NAME>**INTERFACE-REF**</ATTRIBUTE-NAME>**

with the same shortname.**</L-1>**

**<INTERFACE-REF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/

is used for comfort reasons.**</L-2>**

**<PORT-PROTOTYPE-BLUEPRINT>**

**<BLUEPRINT-POLICYS>**

**<P>**

**</P>**

**</BLUEPRINT-POLICYS>**

**</PORT-PROTOTYPE-BLUEPRINT>**

**<BLUEPRINT-POLICY-SINGLE>**

**</BLUEPRINT-POLICY-SINGLE>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE>**

<span id="page-43-0"></span>NAME[@NAME-PATTERN='{Name}\_AsymDecrypt']).

**<BLUEPRINT-POLICY-SINGLE>**

**</BLUEPRINT-POLICY-SINGLE>**

**<P>**

**</P>**

**<P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

44 of 239

**SHORT-NAME>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE>**

<span id="page-43-1"></span>This results in the selection of the element node illustrated in listing [4.5.](#page-43-1)

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

**>**

In listing [4.6](#page-44-0) the [BlueprintPolicySingle](#page-47-2) selects an element node which contains a defined text pattern (OPERATIONS/CLIENT-SERVER-OPERATION[SHORT-NAME/text()="ReadData"]/ARGUMENTS/ARGUMENT-DATA-PROTOTYPE[SHORT-

**Listing 4.6: Example for BlueprintPolicySingle with text pattern**

SHORT-NAME/text()="Data"]**</ATTRIBUTE-NAME>**

This results in the selection of the element node (ARGUMENTS/ARGUMENT-DATA-PROTOTYPE/SHORT-NAME) with SHORT-NAME equal to 'Data' in case (CLIENT-

**Listing 4.7: Example for BlueprintPolicySingle with text pattern**

**<L-1 L=**"EN"**>**The server is not allowed to return

E\_NOT\_OK, but shall always provide a valid data value (e.g. a default/replacement value in an errorcase) to Dcm/Dem nevertheless the signature of the operation includes E\_NOT\_OK to ensure compatibility between server runnable and RTE Call API, since the RTE may return negative Std\_Return values in certain cases (e.g. partition of server stopped)**</L-1>**

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/Dem /ImplementationDataTypes\_Blueprint/DataArrayType**</**

**<POSSIBLE-ERROR-REF DEST=**"APPLICATION-ERROR"**>**/AUTOSAR/Dem/ ClientServerInterfaces\_Blueprint/DataServices/E\_OK**</**

**<POSSIBLE-ERROR-REF DEST=**"APPLICATION-ERROR"**>**/AUTOSAR/Dem/ ClientServerInterfaces\_Blueprint/DataServices/E\_NOT\_OK**<**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-44-1"></span>SERVER-OPERATION/SHORT-NAME) is equal to 'ReadData', see listing [4.7.](#page-44-1)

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

45 of 239

**<POSSIBLE-ERROR-REFS>**

**<P>**

**</P>**

**<OPERATIONS>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE>**

<span id="page-44-0"></span>NAME/text()="Data"]).

<span id="page-45-0"></span>**</POSSIBLE-ERROR-REFS> </CLIENT-SERVER-OPERATION>**

blueprint meta-classes inherit from this one. *Base ARObject*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure

particular blueprintable meta-classes inherit from this one.

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure

atpBlueprint [AtpBlueprint](#page-45-0) 1 ref This represents the blueprint.

*Base ARObject*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

[SwBaseType,](#page-231-0) *[SwComponentType](#page-232-0)*, [VfbTiming](#page-237-0)

*Attribute Type Mul. Kind Note* – – – – –

element derived from this blueprint.

*Attribute Type Mul. Kind Note*

*Class AtpBlueprintMapping* (abstract)

*Base ARObject Subclasses* [BlueprintMapping](#page-192-0)

46 of 239

*Note* This meta-class represents the ability to act as a Blueprint. As this class is an abstract one, particular

*Subclasses* [ARPackage,](#page-187-1) *AbstractImplementationDataType*, [AclObjectSet,](#page-188-0) [AclOperation,](#page-189-0) [AclPermission,](#page-189-1) [AclRole,](#page-190-0)

blueprintPolicy [BlueprintPolicy](#page-46-1) \* aggr This role indicates whether the blueprintable element will

<span id="page-45-1"></span>**Table 4.2: AtpBlueprint**

*Note* This meta-class represents the ability to be derived from a Blueprint. As this class is an abstract one,

*Subclasses* [ARPackage,](#page-187-1) *AbstractImplementationDataType*, [AclObjectSet,](#page-188-0) [AclOperation,](#page-189-0) [AclPermission,](#page-189-1) [AclRole,](#page-190-0)

<span id="page-45-2"></span>**Table 4.3: AtpBlueprintable**

5

— AUTOSAR CONFIDENTIAL —

*Note* This meta-class represents the ability to express a particular mapping between a blueprint and an

Particular mappings are defined by specializations of this meta-class.

[AliasNameSet,](#page-190-1) *[ApplicationDataType](#page-190-2)*, [BswEntryRelationshipSet,](#page-65-3) [BswModuleDescription,](#page-195-0) [BswModule](#page-198-0) [Entry,](#page-198-0) *BuildActionEntity*, [BuildActionEnvironment,](#page-200-0) [BuildActionManifest,](#page-200-1) [CompuMethod,](#page-202-0) [Consistency](#page-204-0) [Needs,](#page-204-0) [DataConstr,](#page-205-0) [DataTypeMappingSet,](#page-206-1) [EcucDefinitionCollection,](#page-210-0) EcucDestinationUriDefSet, [Ecuc](#page-211-0) [ModuleDef,](#page-211-0) [FlatMap,](#page-214-0) [KeywordSet,](#page-91-1) [LifeCycleState,](#page-218-0) [LifeCycleStateDefinitionGroup,](#page-219-0) [ModeDeclaration](#page-219-1) [Group,](#page-219-1) *[PortInterface](#page-223-0)*, *[PortInterfaceMapping](#page-223-1)*, [PortInterfaceMappingSet,](#page-223-2) *[PortPrototype](#page-224-0)*, [SwAddrMethod,](#page-230-0)

[AliasNameSet,](#page-190-1) *[ApplicationDataType](#page-190-2)*, [BswEntryRelationshipSet,](#page-65-3) [BswModuleDescription,](#page-195-0) [BswModule](#page-198-0) [Entry,](#page-198-0) *BuildActionEntity*, [BuildActionEnvironment,](#page-200-0) [BuildActionManifest,](#page-200-1) [ClientServerInterfaceToBsw](#page-200-2) [ModuleEntryBlueprintMapping,](#page-200-2) [CompuMethod,](#page-202-0) [ConsistencyNeeds,](#page-204-0) [DataConstr,](#page-205-0) [DataTypeMappingSet,](#page-206-1) [EcucDefinitionCollection,](#page-210-0) EcucDestinationUriDefSet, [EcucModuleDef,](#page-211-0) [FlatMap,](#page-214-0) [KeywordSet,](#page-91-1) [LifeCycle](#page-218-0) [State,](#page-218-0) [LifeCycleStateDefinitionGroup,](#page-219-0) [ModeDeclarationGroup,](#page-219-1) *[PortInterface](#page-223-0)*, *[PortInterfaceMapping](#page-223-1)*, [Port](#page-223-2) [InterfaceMappingSet,](#page-223-2) [PortPrototypeBlueprint,](#page-75-0) [SwAddrMethod,](#page-230-0) [SwBaseType,](#page-231-0) *[SwComponentType](#page-232-0)*, [Vfb](#page-237-0)

be modifiable or not motifiable.

**Stereotypes:** atpAbstract; atpUriDef **Tags:** xml.sequenceOffset=50

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**</OPERATIONS>**

*Class AtpBlueprint* (abstract)

[Timing](#page-237-0)

*Class AtpBlueprintable* (abstract)

4

<span id="page-46-1"></span>**Table 4.4: AtpBlueprintMapping**

*Note* This meta-class represents the ability to indicate whether blueprintable elements will be modifiable or not

attributeName String 1 attr This identifies the related attribute of a BlueprintPolicy.

<span id="page-46-0"></span>**Table 4.5: BlueprintPolicy**

*Note* The class represents that the related attribute is modifiable during the blueprinting. It applies only to

<span id="page-46-2"></span>**Table 4.6: BlueprintPolicyList**

[DocumentationBlock](#page-206-0) 0..1 aggr This role offers the possibility to give addtional

**Table 4.7: BlueprintPolicyModifiable**

— AUTOSAR CONFIDENTIAL —

PositiveInteger 1 attr Maximum number of elements in list. If the maximum

PositiveInteger 1 attr Minimum number of elements in the list. If the minimum

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

information to the policy.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure *Note* The class represents that the related attribute is modifiable during the blueprinting.

attribute with upper multiplicity greater than 1.

*Base ARObject*, *[BlueprintPolicy](#page-46-1)*, *[BlueprintPolicyModifiable](#page-46-2) Attribute Type Mul. Kind Note*

*Class BlueprintPolicyModifiable* (abstract)

*Subclasses* [BlueprintPolicyList,](#page-46-0) [BlueprintPolicySingle](#page-47-2)

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[BlueprintPolicy](#page-46-1)*

[AtpBlueprintable](#page-45-1) 1 ref This represents the bluprinted elements which shall be

mapped to the blueprint. **Stereotypes:** atpAbstract **Tags:** xml.sequenceOffset=60

expressions is used.

For navigation over the model a subset of xpath

number is not constraint it shall be set to "undefined".

**Tags:** vh.latestBindingTime=blueprintDerivationTime

number is not constraint it shall be set to "undefined".

**Tags:** vh.latestBindingTime=blueprintDerivationTime

*Class AtpBlueprintMapping* (abstract)

*Class BlueprintPolicy* (abstract)

modifiable.

*Subclasses [BlueprintPolicyModifiable](#page-46-2)*, [BlueprintPolicyNotModifiable](#page-47-1) *Attribute Type Mul. Kind Note*

*Base ARObject*

*Class* **BlueprintPolicyList**

<span id="page-46-3"></span>maxNumberOf Elements

<span id="page-46-4"></span>minNumberOf Elements

blueprint DerivationGuide

47 of 239

atpBlueprinted Element

*Class* **BlueprintPolicyNotModifiable**

*Attribute Type Mul. Kind Note* – – – – –

attribute with upper multiplicity equal 1. *Base ARObject*, *[BlueprintPolicy](#page-46-1)*, *[BlueprintPolicyModifiable](#page-46-2) Attribute Type Mul. Kind Note* – – – – –

*Base ARObject*, *[BlueprintPolicy](#page-46-1)*

*Class* **BlueprintPolicySingle**

[BlueprintMappingSet](#page-48-2).

48 of 239

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure *Note* The class represents that the related attribute is not modifiable during the blueprinting.

*Package* M2::AUTOSARTemplates::StandardizationTemplate::AbstractBlueprintStructure

<span id="page-47-0"></span>**4.2 Mapping of Blueprints to blueprinted Elements**

mentioned before - not impact the downstream model handling.

one particular specialization ([BlueprintMapping](#page-192-0))

<span id="page-47-2"></span><span id="page-47-1"></span>**Table 4.8: BlueprintPolicyNotModifiable**

*Note* The class represents that the related attribute is modifiable during the blueprinting. It applies only to

**Table 4.9: BlueprintPolicySingle**

In many cases it will be necessary to identify the relationship of a blueprinted element (e.g. [PortPrototype](#page-224-0)) to the corresponding blueprint (e.g. [PortPrototype-](#page-75-0)[Blueprint](#page-75-0)) after the blueprinted element has been created according to the blueprint.

For this purpose it would theoretically be possible to establish a reference from [Atp-](#page-45-1)[Blueprintable](#page-45-1) to [AtpBlueprint](#page-45-0) that identifies the pair of related model artifacts. However, this kind of information is relevant only in a narrow scope and does - as

Therefore, a [AtpBlueprintMapping](#page-45-2) is introduced which refers to both [Atp-](#page-45-1)[Blueprintable](#page-45-1) and [AtpBlueprint](#page-45-0) (see figure [4.2\)](#page-38-0). The [AtpBlueprintMap](#page-45-2)[ping](#page-45-2) is in turn aggregated at a container for the creation of blueprint mappings, the

In previous AUTOSAR Releases a specialization of [AtpBlueprintMapping](#page-45-2) was created for each particular meta class eligible for blueprinting. This has been replaced by

<span id="page-47-3"></span><sup>1</sup>For compatibility reasons, the abstract patten was not changed. The previous specializations Port-

— AUTOSAR CONFIDENTIAL —

InterfaceBlueprintMapping and PortPrototypeBlueprintMapping are removed.

[1](#page-47-3) .

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Identifiable

{redefines atpBlueprint}

BlueprintMapping

**Figure 4.5: Mapping of Derived Objects and their Blueprints**

<span id="page-48-4"></span>**[constr\_2566] Blueprintmapping shall map appropriate elements** d [BlueprintMapping](#page-192-0) shall map elements which represent a valid pair of blueprint / derived object. In most of the cases this means that [blueprint](#page-192-1) and [derivedObject](#page-192-2)

*Note* This represents a container of mappings between "actual" model elements and the "blueprint" that has

*Base [ARElement](#page-187-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Packageable](#page-222-0)*

blueprintMap [AtpBlueprintMapping](#page-45-2) \* aggr This represents a particular blueprint map in the set.

**Table 4.10: BlueprintMappingSet**

<span id="page-48-0"></span>**4.3 General Rules for Compliance of blueprint and blueprinted el-**

<span id="page-48-1"></span>**[TPS\_STDT\_00005] Compliance with Blueprints** d Constraints [\[constr\\_2554\]](#page-48-3) and [\[TPS\\_STDT\\_00087\]](#page-49-2) apply in general for the compliance of blueprints with the derived

<span id="page-48-3"></span>**[constr\_2554] Derived objects shall match the blueprints** d Unless specified explic-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

itly otherwise, the attributes of the blueprint shall appear in the derived objects.

AtpBlueprintMapping

+blueprintMap 0..\*

BlueprintMappingSet

ARElement

Identifiable

{redefines atpBlueprintedElement}

AtpBlueprintable

«atpAbstract»

+/atpBlueprintedElement 1

+derivedObject 1

AtpBlueprint

+blueprint 1

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintMapping

**Tags:** atp.recommendedPackage=BlueprintMappingSets

shall refer to objects of the same meta-class. c*()*

<span id="page-48-2"></span>been taken for their creation.

*Attribute Type Mul. Kind Note*

*[Element](#page-222-0)*, *[Referrable](#page-225-1)*

*Class* **BlueprintMappingSet**

**ement**

49 of 239

objects. c*[\(RS\\_STDT\\_00017\)](#page-14-3)*

«atpAbstract,atpUriDef» +/atpBlueprint 1

As an exception [namePattern](#page-57-2) and [blueprintValue](#page-56-3) may **not** be copied. c*()*

• those specified by the related templates but not specified in the blueprint

<span id="page-49-0"></span>**[TPS\_STDT\_00085] Compatibility of [longName](#page-220-1), [desc](#page-216-2) and [introduction](#page-216-0) of blueprint and blueprinted element** d Elements derived from blueprints are allowed

Note that [\[TPS\\_STDT\\_00085\]](#page-49-0) includes the ability to add text in a further language.

Note that [introduction](#page-216-0) should not be used to describe the derivation of objects from the blueprint. This is done in [blueprintCondition](#page-53-1) resp. [blueprintValue](#page-56-3). See

**[TPS\_STDT\_00086] Specify a name pattern or a blueprint value in blueprints** d For each blueprint, a [namePattern](#page-57-2) or a [blueprintValue](#page-56-3) shall be specified if the [shortName](#page-225-0) respectively a symbol is not fixed but intended to be defined when objects are derived from a blueprint. This is used to verify the appropriate naming of the derived

<span id="page-49-3"></span>**[constr\_2553] [shortName](#page-225-0) shall follow the pattern defined in the Blueprint** d The [shortName](#page-225-0) respectively symbol of the derived objects shall follow the pattern defined in [namePattern](#page-57-2) or [blueprintValue](#page-56-3) of the blueprint according to

**[constr\_2570] No Blueprints in system descriptions** d There shall be no blueprints in system descriptions. In consequence of this blueprint elements shall be referenced only from blueprints and [AtpBlueprintMapping](#page-45-2)s. Due to atpUriDef, the references from [AtpBlueprintMapping](#page-45-2) do not need to be resolved in system descrip-

<span id="page-49-4"></span>**[constr\_2571] Outgoing references from Blueprints** d Note that outgoing references from Blueprints are basically not limited. Practically, references to objects living in a

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

the blueprints. Such attributes can be

greater than 1

• change [longName](#page-220-1)

• change [introduction](#page-216-0)

<span id="page-49-1"></span>[\[TPS\\_STDT\\_00048\]](#page-51-2) for details.

<span id="page-49-5"></span>[\[TPS\\_STDT\\_00086\]](#page-49-1) c*()*

tions. c*()*

50 of 239

objects ([\[constr\\_2553\]](#page-49-3)). c*[\(RS\\_STDT\\_00017\)](#page-14-3)*

package of category EXAMPLE should not occur. c*()*

• change [desc](#page-216-2)

c*[\(RS\\_STDT\\_00017\)](#page-14-3)*

c*[\(RS\\_STDT\\_00017\)](#page-14-3)*

to

<span id="page-49-2"></span>**[TPS\_STDT\_00087] Derived objects may have more attributes than the blueprints** d Unless specified explicitly otherwise, derived objects may have more attributes than

• additional values if the upper multiplicity of the attribute in the meta-model is

> <<Standard>> y

> > (2)

(2)

<<derived>> obj2

<<Blueprint>> bp2

Reason for [\[constr\\_2571\]](#page-49-4) is the fact that these examples then also shall exist in the target system description but not as example. In such a case the example would take

Figure [4.6](#page-50-2) illustrates a scenario with standardized objects, blueprints and project re-

(3)

(3)

**Figure 4.6: Relations between Blueprints, "Derived Objects" and "Standardized Objects"**

**[TPS\_STDT\_00051] Handling references when deriving objects from blueprints** d

• Blueprints may reference standardized objects. These references also exist in

• Blueprints may reference other blueprints (3). These references need to be replaced in order to meet [\[constr\\_2546\]](#page-50-3). Therefore a reference from a derived

• Blueprints may contain references to arbitrary objects (4). According to [\[TPS\\_STDT\\_00041\]](#page-39-0) it is allowed that these objects even do not exist. Nevertheless to meet [\[constr\\_2554\]](#page-48-3) such references shall be copied to the derived objects

and the referenced objects shall exist in the target system description.

**[TPS\_STDT\_00034] Integrity of Blueprints** d The integrity of blueprints can be established by applying references to blueprints of related objects. For example, a blueprint of a [BswModuleDescription](#page-195-0) may refer to a blueprint of [BswModuleEn-](#page-198-0)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-50-0"></span>This diagram in particular illustrates how references in blueprints shall be handled:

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

<span id="page-50-2"></span>obj\_x

(4)

the derived objects (1), (2).

<span id="page-50-1"></span>c*[\(RS\\_STDT\\_00013,](#page-14-4) [RS\\_STDT\\_00017\)](#page-14-3)*

<span id="page-50-3"></span>[try](#page-198-0). c*[\(RS\\_STDT\\_00027\)](#page-14-5)*

51 of 239

object to a blueprint is not allowed.

lated objects.

(1)

**[constr\_2546] References in derived model elements** d Model elements derived

Note: A blueprint may refer to another blueprint. When deriving objects such a reference shall be replaced such that the new reference target is an object derived from the

**[TPS\_STDT\_00065] Nested Blueprint Can be Used as Blueprint of its own** d If specialization of [AtpBlueprint](#page-45-0) aggregates specialization of [AtpBlueprint](#page-45-0), then the such aggregated specialization of [AtpBlueprint](#page-45-0) acts as a blueprint on its own and can be derived beyond the context of objects derived from the aggregating specialization of [AtpBlueprint](#page-45-0). This definition allows to create blueprints which are not

In other words, If a blueprint contains blueprints, the "inner" blueprints can be derived independent from derived objects of the "outer" blueprint. c*[\(RS\\_STDT\\_00001,](#page-13-3)*

**[TPS\_STDT\_00047] Ignore Blueprint Attributes in Non Blueprints** d AUTOSAR Tools which do not process blueprints such as RTE-generator shall ignore [Identi](#page-57-1)[fier](#page-57-1).[namePattern](#page-57-2) resp. [CIdentifier](#page-57-3).[namePattern](#page-57-4) and [blueprintValue](#page-56-3).

The attributes [Identifier](#page-57-1).[namePattern](#page-57-2) resp. [CIdentifier](#page-57-3).[namePattern](#page-57-4) and [blueprintValue](#page-56-3) should be removed when deriving objects from blueprints. c

**[TPS\_STDT\_00048] Express Decisions when Deriving Objects** d Applying [VariationPoint](#page-53-2) is a suitable way to express intended decisions to be made when deriving objects from blueprints. In this case the value of the UML tag vh.latestBindingTime is blueprintDerivationTime and [Vari](#page-53-2)[ationPoint](#page-53-2).[blueprintCondition](#page-53-1) respectively [AttributeValueVariation-](#page-55-0)[Point](#page-55-0).[blueprintValue](#page-56-3) shall be used to express the intended derivation. c

**[TPS\_STDT\_00028] Resolving [VariationPoint](#page-53-2) in Blueprints** d If a [Varia](#page-53-2)[tionPoint](#page-53-2) has only [blueprintValue](#page-56-3) respectively [blueprintCondition](#page-53-1) but not [swSyscond](#page-53-3) nor [postBuildVariantCondition](#page-53-4) it shall be resolved when deriving elements. c*[\(RS\\_STDT\\_00014,](#page-14-0) [RS\\_STDT\\_00015,](#page-14-8) [RS\\_STDT\\_00019,](#page-14-7)*

• Even if [BindingTimeEnum](#page-191-0) does not contain the value blueprintDerivationTime, there are still [VariationPoint](#page-53-2)s which shall be bound on blueprint derivation. This is specified as blueprintDerivationTime in the UML tag

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Please refer to Generic Structure Template [\[7\]](#page-8-6) for the following aspects:

vh.latestBindingTime at the variation point in the meta model.

<span id="page-51-2"></span>*[\(RS\\_STDT\\_00003,](#page-13-7) [RS\\_STDT\\_00004,](#page-13-8) [RS\\_STDT\\_00006,](#page-13-5) [RS\\_STDT\\_00007\)](#page-13-6)*

from blueprints shall never refer to model elements that are blueprints. c*()*

<span id="page-51-0"></span>corresponding reference target in the blueprint.

<span id="page-51-1"></span>See chapter [5.8](#page-66-0) for an use case of [\[TPS\\_STDT\\_00065\]](#page-51-0).

<span id="page-51-3"></span>*[\(RS\\_STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00018,](#page-14-6) [RS\\_STDT\\_00019\)](#page-14-7)*

specializations of [ARElement](#page-187-2).

*[RS\\_STDT\\_00033\)](#page-15-6)*

*[RS\\_STDT\\_00020\)](#page-14-9)*

> «enumeration» BindingTimeEnum systemDesignTime codeGenerationTime preCompileTime linkTime

«enumeration» AdditionalBindingTimeEnum blueprintDerivationTime postBuild

MultiLanguageOverviewParagraph

Sdg

+ gid: NameToken

• In [constr\_2537] [VariationPoint](#page-53-2) is limited to [SwComponentType](#page-232-0), [BswMod](#page-195-0)[uleDescription](#page-195-0), [Documentation](#page-206-2), even if the meta model supports variation

**[constr\_2564] [VariationPoint](#page-53-2) in Blueprints of [PackageableElement](#page-222-0)** d To support standardization, constraint [constr\_2537] in [\[7\]](#page-8-6) is relaxed for blueprints. This means in particular, that all [PackageableElement](#page-222-0)s which inherit from [AtpBlueprint](#page-45-0) and live in a package of category BLUEPRINT may have a

In this case vh.latestBindingTime is considered as blueprintDerivationTime even if the meta model still states systemDesignTime for [Pack-](#page-222-0)

• See [constr\_2557]: System configurations shall not contain [VariationPoint](#page-53-2)s

• [constr\_2558]: If vh.latestBindingTime is blueprintDerivationTime

• See [constr\_2559]: [VariationPoint](#page-53-2)s shall not be nested. In particular this means that there shall not exist a [VariationPoint](#page-53-2) within the [Documenta-](#page-206-0)

> ARElement AtpDefinition

 

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+desc 0..1

> +sdg 0..1

PostBuildVariantCriterion

SwSystemconstDependentFormula «atpMixedString» BlueprintFormula

**Figure 4.7: Variation Point**

— AUTOSAR CONFIDENTIAL —

PostBuildVariantCondition

«atpVariation» + value: Integer

+matchingCriterion 1

+formalBlueprintCondition

0..1

- 

with vh.latestBindingTime set to blueprintDerivationTime.

then there shall only be [blueprintCondition](#page-53-1)/[blueprintValue](#page-56-3).

[tionBlock](#page-206-0) in the role [blueprintCondition](#page-53-1) in a [VariationPoint](#page-53-2).

• See [constr\_2567]: Attribute Value Blueprints should contain undefined.

VariationPoint

+swSyscond 0..1 +postBuildVariantCondition 0..\*

<span id="page-52-0"></span>point on any [PackageableElement](#page-222-0).

[VariationPoint](#page-53-2).

[ageableElement](#page-222-0). c*()*

+ shortLabel: Identifier [0..1]

SwSystemconstDependentFormula ConditionByFormula + bindingTime: BindingTimeEnum

> «atpMixed» DocumentationBlock

53 of 239

+introduction 0..1

BlueprintGenerator + expression: VerbatimString [0..1]

+blueprintCondition 0..1

+formalBlueprintGenerator 0..1

See chapter [5](#page-63-0) for such elements.

*Class* **VariationPoint**

*Base ARObject*

<span id="page-53-1"></span>blueprint Condition

<span id="page-53-6"></span>formalBlueprint Condition

formalBlueprint Generator

<span id="page-53-4"></span>postBuildVariant Condition

54 of 239

desc MultiLanguageOverview Paragraph

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mul. Kind Note*

Criterion is fulfilled.

PostBuildVariant Condition

*Note* This meta-class represents the ability to express a "structural variation point". The container of the

<span id="page-53-2"></span>variation point is part of the selected variant if swSyscond evaluates to true and each postBuildVariant

[DocumentationBlock](#page-206-0) 0..1 aggr This represents a description that documents how the

[BlueprintFormula](#page-192-3) 0..1 aggr This denotes a formal blueprintCondition. This shall be

the two.

BlueprintGenerator 0..1 aggr This represents a description that documents how the

point.

sdg Sdg 0..1 aggr An optional special data group is attached to every

<span id="page-53-5"></span>shortLabel [Identifier](#page-57-1) 0..1 attr This provides a name to the particular variation point to

<span id="page-53-3"></span>swSyscond ConditionByFormula 0..1 aggr This condition acts as Binding Function for the Variation

**Table 4.11: VariationPoint**

<span id="page-53-0"></span>**[TPS\_STDT\_00030] Blueprint of [VariationPoint](#page-53-2)** d A blueprint may contain [Vari](#page-53-2)[ationPoint](#page-53-2) with vh.latestBindingTime set to blueprintDerivationTime. These are considered as kind of blueprint of variation points which shall be handled

— AUTOSAR CONFIDENTIAL —

Point.

variation point.

from the blueprint.

blueprintCondition.

0..1 aggr This allows to describe shortly the purpose of the

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=28

**Tags:** atp.Status=obsolete xml.sequenceOffset=29

BlueprintGenerator. **Tags:** atp.Status=draft xml.sequenceOffset=30

from the blueprint by using ARMQL.

\* aggr This is the set of post build variant conditions which all

identifier, an URL or a specific classifier.

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=30

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

the same ShortName.

postBuild variants.

variation point shall be resolved when deriving objects

Note that variationPoints are not allowed within a

not in contradiction with blueprintCondition or formal BlueprintGenerator. It is recommended only to use one of

variation point shall be resolved when deriving objects

Note that variationPoints are not allowed within a formal

shall be fulfilled in order to (postbuild) bind the variation

variation point. These data can be used by external software systems to attach application specific data. For example, a variant management system might add an

support the RTE generator. It is necessary for supporting splitable aggregations and if binding time is later than codeGenerationTime, as well as some RTE conditions. It needs to be unique with in the enclosing Identifiables with

Note that the mulitplicity is 0..1 in order to support pure

when deriving objects. The following options apply for the container of the [Varia](#page-53-2)[tionPoint](#page-53-2) according to the information provided in [VariationPoint](#page-53-2).[blueprint-](#page-53-1)

• is resolved by a module generator. The resolver approach is not formalized but hard coded in the module generator. Note that in this case it is also likely that multiple objects are created by the module generator. This shall also be noted in

<span id="page-54-0"></span>**[TPS\_STDT\_00044] Transferring [VariationPoint](#page-53-2)** d Unless specified explicitly otherwise, [VariationPoint](#page-53-2)s with vh.latestBindingTime **not** set to BlueprintDerivationTime should be transferred to the derived objects (see also [\[TPS\\_STDT\\_00087\]](#page-49-2)). Thereby the [shortLabel](#page-53-5) of the [VariationPoint](#page-53-2) may be adapted according to the description in the [blueprintCondition](#page-53-1). c

<span id="page-54-3"></span>**[constr\_2556] No Blueprint Motivated [VariationPoint](#page-53-2)s in AUTOSAR Descriptions** d AUTOSAR descriptions which are not blueprints shall not have [blueprint-](#page-53-1)

<span id="page-54-4"></span>**[constr\_2569] Purely Blueprint Motivated [VariationPoint](#page-53-2)s** d [Variation-](#page-53-2)[Point](#page-53-2)s with vh.latestBindingTime set to blueprintDerivationTime shall

<span id="page-54-1"></span>**[TPS\_STDT\_00045] Transferring Objects in General** d Objects resp. references without [VariationPoint](#page-53-2) shall be transferred to the derived objects. Thereby the [namePattern](#page-57-2)s and the [blueprintValue](#page-56-3)s of the referenced Blueprints also apply

For more details about [VariationPoint](#page-53-2) refer to [\[7\]](#page-8-6), as all constraints are summa-

**[TPS\_STDT\_00046] Configuration dependent properties** d Some data types specify

This is supported by an additional attribute [blueprintValue](#page-56-3) in the [AttributeVal](#page-55-0)[ueVariationPoint](#page-55-0). This attribute correlates to [blueprintCondition](#page-53-1) in [Varia-](#page-53-2)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

have only [blueprintCondition](#page-53-1) respectively [blueprintValue](#page-56-3). c*()*

for rewriting the shortName path in the reference. c*[\(RS\\_STDT\\_00020\)](#page-14-9)*

NvM\_BlockIdType Range: 0..2\^(16- NvMDatasetSelectionBits)-1

configuration-dependent properties like limits, base types etc.

• is resolved manually when deriving objects.

• is converted to a subsequent VariationPoint

the [blueprintCondition](#page-53-1).

[Condition](#page-53-1) nor [blueprintValue](#page-56-3). c*()*

[tionPoint](#page-53-2). c*[\(RS\\_STDT\\_00020\)](#page-14-9)*

An example for [\[TPS\\_STDT\\_00046\]](#page-54-2) is:

Dem\_RatioIdType Type: uint8, uint16

[Condition](#page-53-1):

c*[\(RS\\_STDT\\_00020\)](#page-14-9)*

*[\(RS\\_STDT\\_00020\)](#page-14-9)*

<span id="page-54-2"></span>rized there.

> ARElement AtpDefinition

SwSystemconst

ConditionByFormula + bindingTime: BindingTimeEnum

FloatValueVariationPoint

+syscString

+sysc

+ base: Identifier [0..1] + enumTable: Ref [0..1]

AttributeValueVariationPoint AbstractEnumerationValueVariationPoint

BooleanValueVariationPoint

AbstractNumericalVariationPoint

<span id="page-55-0"></span>LimitValueVariationPoint + intervalType: IntervalTypeEnum [0..1]

If this attribute is missing, the attribute is not a variation point. In particular this means that It needs to be a single value according to the type specified in the pure model. It

FormulaExpression

1 {subsets atpStringReference}

1 {subsets atpReference}

NumericalValueVariationPoint

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling::AttributeValueVariationPoints *Note* This class represents the ability to derive the value of the Attribute from a system constant (by Sw

SystemconstDependentFormula). It also provides a bindingTime.

**Figure 4.8: Attribute Value Variation Point**

*Subclasses AbstractEnumerationValueVariationPoint*, *AbstractNumericalVariationPoint*, BooleanValueVariationPoint,

bindingTime [BindingTimeEnum](#page-191-0) 0..1 attr This is the binding time in which the attribute value needs

5

— AUTOSAR CONFIDENTIAL —

FloatValueVariationPoint, IntegerValueVariationPoint, PositiveIntegerValueVariationPoint, Unlimited

to be bound.

is an error if it is still a formula. **Tags:** xml.attribute=true

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

SwSystemconstDependentFormula

AttributeValueVariationPoint + bindingTime: BindingTimeEnum [0..1] + blueprintValue: String [0..1] + sd: String [0..1]

+ shortLabel: PrimitiveIdentifier [0..1]

IntegerValueVariationPoint

PositiveIntegerValueVariationPoint

UnlimitedIntegerValueVariationPoint

*Class* «atpMixedString» *AttributeValueVariationPoint* (abstract)

IntegerValueVariationPoint *Attribute Type Mul. Kind Note*

56 of 239

*Base ARObject*, *FormulaExpression*, *SwSystemconstDependentFormula*

value shall be defined when deriving objects from the

Attribute value variation points with variant management systems. The usage is subject of agreement between the

intended to allow RTE support for CompileTime Variation

4

blueprint.

points.

**Tags:** xml.attribute=true

**Tags:** xml.attribute=true

involved parties. **Tags:** xml.attribute=true

<span id="page-56-3"></span>blueprintValue String 0..1 attr This represents a description that documents how the

sd String 0..1 attr This special data is provided to allow synchronization of

shortLabel PrimitiveIdentifier 0..1 attr This allows to identify the variation point. It is also

**Table 4.12: AttributeValueVariationPoint**

<span id="page-56-0"></span>**4.4 Applicable patterns to define attributes when deriving objects**

<span id="page-56-2"></span>**[TPS\_STDT\_00003] Applying [namePattern](#page-57-2)** d When deriving an element from a blueprint it is often the case that a particular pattern shall be used to determine the [shortName](#page-225-0) respectively the symbol of the object. This use case is supported by the attribute [namePattern](#page-57-2) in [Identifier](#page-57-1) resp. [CIdentifier](#page-57-3). c*[\(RS\\_STDT\\_00004,](#page-13-8)*

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Class* «atpMixedString» *AttributeValueVariationPoint* (abstract)

*[RS\\_STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00019,](#page-14-7) [RS\\_STDT\\_00021\)](#page-14-10)*

**from blueprints**

<span id="page-56-1"></span>**4.4.1 Name Patterns**

value shall be defined when deriving objects from the

define the value of the identifier if the identifier in question

For more details refer to TPS\_StandardizationTemplate.

value shall be defined when deriving objects from the

define the value of the identifier if the CIdentifier in

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

For more details refer to TPS\_StandardizationTemplate.

*Primitive* **Identifier**

*Primitive* **CIdentifier**

<span id="page-57-5"></span>**grammar NamePattern**;

**namePattern**

58 of 239

**options** { **language** = **Ruby**;

**output** = **AST**;}

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

This datatype represents a string, that can be used as a c-Identifier. It shall start with a letter, may consist of letters, digits and underscores.

<span id="page-57-1"></span>programming languages define for their Identifiers.

**Tags:** xml.xsd.customType=IDENTIFIER

xml.xsd.pattern=[a-zA-Z][a-zA-Z0-9\_]\*

*Attribute Datatype Mul. Kind Note*

xml.xsd.maxLength=128

xml.xsd.type=string

xml.xsd.type=string

*Attribute Datatype Mul. Kind Note*

*Note* An Identifier is a string with a number of constraints on its appearance, satisfying the requirements typical

blueprintValue String 0..1 attr This represents a description that documents how the

<span id="page-57-2"></span>namePattern String 0..1 attr This attribute represents a pattern which shall be used to

<span id="page-57-3"></span>**Table 4.13: Identifier**

blueprintValue String 1 attr This represents a description that documents how the

<span id="page-57-4"></span>namePattern String 0..1 attr This attribute represents a pattern which shall be used to

**Table 4.14: CIdentifier**

<span id="page-57-0"></span>**[TPS\_STDT\_00055] General Syntax for Name Patterns** d The name pattern uses the syntax described in Listing [4.8](#page-57-5) defined according to ANTLR [\[9\]](#page-8-8). c*[\(RS\\_STDT\\_00004\)](#page-13-8)*

**Listing 4.8: Grammar for name pattern**

— AUTOSAR CONFIDENTIAL —

: (**fixedName** | **placeholder** | **separator**)+ ;

blueprint.

**Tags:** atp.Status=draft xml.attribute=true

question is part of a blueprint.

**Tags:** xml.attribute=true

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Note* This datatype represents a string, that follows the rules of C-identifiers. **Tags:** xml.xsd.customType=C-IDENTIFIER xml.xsd.pattern=[a-zA-Z\_][a-zA-Z0-9\_]\*

blueprint.

**Tags:** atp.Status=draft xml.attribute=true

is part of a blueprint.

**Tags:** xml.attribute=true

: '(' (**fixedName** | **placeholder** | **separator** )+ ')' ('?' | '\*' | '+')? ;

'capitalizedCallbackName' |

'keyword' '(' **kwClass** ')' |

'capitalizedMip' | 'codePeriode' | 'componentName' | 'componentTypeName' | 'componentPrototypeName' | 'ecucValue' '(' **ecucName** ')' |

**subPattern**

**placeholder** : '{'

('anyName' | 'anyNamePart' | 'blueprintName' |

'index' | 'initPolicy' |

'Mip' | 'modeName' | 'nameSpace' | 'portDir' | 'typeId' | **subPattern**

) '}' ;

: **PathSeparator** ;

**ecucName**: ( **anyNamePart** | **pathSeparator**)+;

**anyNamePart** : **MyName** (**separator MyName**)\*;

**MyName** : ( 'a'..'z' | ('A'..'Z') | ('0'..'9') | '-' )\*;

Example [4.1](#page-58-0) illustrates valid name patterns. Note that {blueprintName} etc. de-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**fixedName** : **MyName**;

**kwClass** : **MyName**;

: **Separator** ;

**Separator** : '\_' ;

<span id="page-58-0"></span>notes a placeholder.

**Example 4.1**

59 of 239

**PathSeparator** : '/' ;

{blueprintName}\_{anyName}

**separator**

**pathSeparator**

{portDir}\_{blueprintName}\_{keyword(Qualifier)}\_{componentName}\_{index}

**anyName** This represents a string which is valid [shortName](#page-225-0) according to [Identi-](#page-57-1)

**anyNamePart** This represents a string [a-zA-Z0-9\_]\* which is valid part of a [short-](#page-225-0)

**blueprintName** This represents the [shortName](#page-225-0) / shortLabel / symbol of the ap-

**capitalizedCallbackName** This represents the name of the callback function including

**capitalizedMip** This represents the capitalized module implementation prefix according to [SWS\_BSW\_00102]. All characters are converted to uppercase.

**codePeriode** This represents the period time value and unit. Units are: US micro seconds, MS milli seconds, S second. For example: 100US, 10MS, 1S.

**componentName** This represents the [shortName](#page-225-0) of the BSW module resp.

**componentTypeName** This represents the [shortName](#page-225-0) of the dedicated [SwCompo-](#page-232-0)

**componentPrototypeName** This represents the [shortName](#page-225-0) of the dedicated

<span id="page-59-0"></span>**ecucValue [TPS\_STDT\_00040] Influence of ECUC** d This indicates an influence of

— AUTOSAR CONFIDENTIAL —

the ECU configuration. This placeholder takes an argument which is intended as a keyword reflecting the kind of influence. More details shall be specified in the [blueprintCondition](#page-53-1) where the argument mentioned before can be taken for

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-59-1"></span>ject. "Related" mainly could be both, aggregating or referencing.

ASW SwComponentType / ASW component prototype related to the derived ob-

**[TPS\_STDT\_00036] Placeholder for Module / Component** d The placeholder componentName in particular supports multiple derivation of a [PortProto](#page-75-0)[typeBlueprint](#page-75-0) in the context of different software component types resp. mod-

Hint: The place holder "anyNamePart" shall not be used at the beginning of a

h\_b\_{(a\_{index}\_b\_{componentName}\_{(x\_{ecucValue(hugo)})\*})\*}

--> example for a match: R\_EngN\_Max\_Dem\_3

The semantics of the placeholder is defined as follows:

[shortName](#page-225-0) pattern to avoid invalid [shortName](#page-225-0)s.

module prefix, but written in upper case.

ules. c*[\(RS\\_STDT\\_00021\)](#page-14-10)*

[SwComponentPrototype](#page-231-1).

reference. c*[\(RS\\_STDT\\_00002,](#page-13-4) [RS\\_STDT\\_00010\)](#page-13-9)*

[nentType](#page-232-0).

60 of 239

{componentName}\_{ecucValue(item1)}

[fier](#page-57-1)

[Name](#page-225-0).

plied blueprint

**index** This represents a numerical index applicable for example to arrays.

*[RS\\_STDT\\_00042\)](#page-15-7)*

[SWS\_BSW\_00102].

<span id="page-60-0"></span>**4.4.2 Blueprint Formula**

<span id="page-60-6"></span>*[\(RS\\_STDT\\_00019\)](#page-14-7)*

61 of 239

Dcm\_{modeName}ModeEntry

for R-Port. c*[\(RS\\_STDT\\_00021\)](#page-14-10)*

[eterDef](#page-212-0) the return value is undefined. c*()*

<span id="page-60-5"></span>**Return values Description**

**typeId** This represents an indicator based on the type of the object.

<span id="page-60-4"></span>**portDir** This represents the direction of a port.

**initPolicy** This represents the initialization policy of variables according to [Section-](#page-230-1)

<span id="page-60-1"></span>**keyword [TPS\_STDT\_00004] Abbreviated Name** d This represents the [abbrName](#page-92-2)

**Mip** This represents the module implementation prefix according to

**modeName** This represents the shortName of the mode e.g.

<span id="page-60-2"></span>**[TPS\_STDT\_00006] Applying Expression Pattern** d When deriving an element from a blueprint it is often the case that a particular pattern shall be used to determine the value and or the condition of the object. This use case is supported by the attribute

<span id="page-60-3"></span>**[TPS\_STDT\_00010] General Syntax for Expression Patterns** d The expression pattern uses the syntax of the Formula Language as defined in [TPS\_GST\_00012]. c

**[TPS\_STDT\_00092] Return values of the [BlueprintFormula](#page-192-3).ecuc query** d The return values are defined in Table [4.15.](#page-60-5) In the case several [EcucContainerValue](#page-209-0)(s) or [EcucParameterValue](#page-213-0)(s) are asigned to the [EcucContainerDef](#page-208-0) / [EcucParam-](#page-212-0)

[EcucContainerDef](#page-208-0) Ecuc returns the value of the shortName of the [EcucCon-](#page-209-0)

[EcucBooleanParamDef](#page-208-1) Ecuc returns the assigned value of the [EcucNumerical-](#page-212-1)

[EcucIntegerParamDef](#page-211-1) Ecuc returns the assigned value of the [EcucNumerical-](#page-212-1)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[tainerValue](#page-209-0)

[ParamValue](#page-212-1)

[ParamValue](#page-212-1)

[blueprintValue](#page-56-3) resp. [formalBlueprintCondition](#page-53-6). c*[\(RS\\_STDT\\_00019\)](#page-14-7)*

**[TPS\_STDT\_00037] Port Direction** d The placeholder portDir in particular supports the case that the same blueprint is used for P-Port as well as for an R-Port. The values represented by this placeholder is P for P-Port respectively R

[InitializationPolicyType](#page-230-1) where the dashes are replaced by underscores, e.g. NO\_INIT, CLEARED, POWER\_ON\_CLEARED, INIT, POWER\_ON\_INIT.

of a keyword acting as a name part of the short name. The eligible keywords can be classified (using the argument kwClass). This classification shall match with one of the [classification](#page-92-3) of the applied keyword. c*[\(RS\\_STDT\\_00005,](#page-13-10)*

[EcucFloatParamDef](#page-210-1) Ecuc returns the assigned value of the [EcucNumerical-](#page-212-1)

[EcucEnumerationParamDef](#page-210-2) Ecuc returns the assigned value of the [EcucTextual-](#page-214-1)

[EcucAbstractStringParamDef](#page-207-1) Ecuc returns the assigned value of the [EcucTextual-](#page-214-1)

[EcucReferenceDef](#page-214-2) Ecuc returns the referenced container object qualified by the destination attribute. [EcucChoiceReferenceDef](#page-208-2) Ecuc returns the referenced container objects (list) qualified by the destination attributes. [EcucUriReferenceDef](#page-214-3) Ecuc returns the referenced container objects (list) qualified by the destinationUri attribute.

**Table 4.15: Return values of the [BlueprintFormula](#page-192-3).ecuc query**

<span id="page-61-0"></span>**[TPS\_STDT\_00021] Specialization of [BlueprintFormula](#page-192-3)** d These specialization(s) express the extension of the Formula Language to provide formalized

• ecuc: queries to the values described for ECUC-DEFINITION-ELEMENT. Depending on the ECUC-DEFINITION-ELEMENT a value or a string or an object is

• syscString: indicates that the referenced system constant shall be evaluated as

• ->: Reference Operator; a -> b the value of object 'b' as specified in

«atpMixedString» BlueprintFormula

**Figure 4.9: Blueprint Formula**

Listing [4.9](#page-62-2) illustrates valid expression patterns. Note that [blueprintValue](#page-56-3), [for-](#page-53-6)

— AUTOSAR CONFIDENTIAL —

SwSystemconstDependentFormula

EcucDefinitionElement + scope: EcucScopeEnum [0..1] «atpVariation»

+ lowerMultiplicity: PositiveInteger + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

AtpDefinition Identifiable

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[blueprintValue](#page-56-3) resp. [formalBlueprintCondition](#page-53-6):

• sysc: queries to the values assigned to SW-SYSTEMCONST

• <VERBATIM>: defines the ability to specify non formula parts

Paginateable

+verbatim 1 +ecuc 1

MultiLanguageVerbatim + allowBreak: NameToken [0..1] + float: FloatEnum [0..1] + helpEntry: String [0..1] + pgwide: PgwideEnum [0..1]

[malBlueprintCondition](#page-53-6) etc. denotes a placeholder.

the result, see [TPS\_GST\_00094]

c*[\(RS\\_STDT\\_00019\)](#page-14-7)*

62 of 239

a string according to [TPS\_SWCT\_01431]

[TPS\_GST\_00094] which is pointed to by 'a'

[ParamValue](#page-212-1)

[ParamValue](#page-214-1)

[ParamValue](#page-214-1)

**Listing 4.9: Use of Logical Expression**

**NvMCommon**/**NvMApiConfigClass</ECUC-REF>**== "NVM\_API\_CONFIG\_CLASS\_2")

**NvMCommon**/**NvMApiConfigClass</ECUC-REF>**== "NVM\_API\_CONFIG\_CLASS\_3")

**<L-5 L=**"EN" **xml:space=**"preserve"**>only permanent RAM block or explicit**

In listing [4.10](#page-62-3) the use of the Reference Operator is illustrated. The Reference Operator

**Listing 4.10: Use of Reference Operator**

(**<ECUC-REF DEST=**"ECUC-REFERENCE-DEF"**>**/**AUTOSAR**/**EcucDefs**/**Dcm**/**DcmConfigSet**/ **DcmDsp**/**DcmDspData**/**DcmDspDataInfoRef</ECUC-REF>**-&**gt**;**<ECUC-REF DEST=**" ECUC-BOOLEAN-PARAM-DEF"**>**/**AUTOSAR**/**EcucDefs**/**Dcm**/**DcmConfigSet**/**DcmDsp**/

<span id="page-62-1"></span>**[TPS\_STDT\_00025] Deriving VSMD from STMD Uses its own Mechanism** d Basically the Standard Module Definitions (STMD) specified by AUTOSAR according to [\[10\]](#page-8-9) could also be considered as blueprints. On the other hand, the relationship between vendor specific module definitions (VSMD) is a very strict one and was there before the general concept of Blueprints was introduced. Therefore for sake of compatibility

Nevertheless for company specific applications there is some support for ECU config-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

uration in Standardization Template.c*[\(RS\\_STDT\\_00022,](#page-14-11) [RS\\_STDT\\_00010\)](#page-13-9)*

(**<ECUC-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/**AUTOSAR**/**EcucDefs**/**Dcm**/ **DcmConfigSet**/**DcmDsp**/**DcmDspData**/**DcmDspDataUsePort</ECUC-REF>** ==

**DcmDspDataInfo**/**DcmDspDataFixedLength</ECUC-REF>** == **false**)

(**<ECUC-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/**AUTOSAR**/**EcucDefs**/**NvM**/

(**<ECUC-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/**AUTOSAR**/**EcucDefs**/**NvM**/

<span id="page-62-2"></span>**<FORMAL-BLUEPRINT-CONDITION>**

**</FORMAL-BLUEPRINT-CONDITION>**

**<FORMAL-BLUEPRINT-CONDITION>**

**</FORMAL-BLUEPRINT-CONDITION>**

<span id="page-62-3"></span>is inserted as a XML entity.

**synchronization is used</L-5>**

**USE\_DATA\_SYNCH\_CLIENT\_SERVER**) &**amp**;&**amp**;

<span id="page-62-0"></span>**4.5 Ecu Configuration Parameters and Blueprints**

this relationship is still maintained using [refinedModuleDef](#page-212-2).

See chapter [5.13](#page-70-2) resp. chapter [5.14](#page-70-3) for more details.

||

63 of 239

**<VERBATIM>**

**</VERBATIM>**

<span id="page-63-0"></span>**5 Blueprintables defined in AUTOSAR Meta Model**

are supported.

*[\(RS\\_STDT\\_00032\)](#page-15-8)*

<span id="page-63-1"></span>**5.1 Blueprinting AccessControl**

<span id="page-63-2"></span>**5.2 Blueprinting AliasNameSet**

<span id="page-63-3"></span>**5.3 Blueprinting ApplicationDataType**

blueprinted. c*[\(RS\\_STDT\\_00023\)](#page-14-12)*

<span id="page-63-4"></span>**5.4 Blueprinting ARPackage**

[\[7\]](#page-8-6). c*[\(RS\\_STDT\\_00013,](#page-14-4) [RS\\_STDT\\_00030\)](#page-15-10)*

or blueprint- API elements, in particular

64 of 239

<span id="page-63-5"></span>**5.5 Blueprinting BswModuleDescription**

[uleDescription](#page-195-0) can be blueprinted. c*[\(RS\\_STDT\\_00001\)](#page-13-3)*

The following sub chapters specify the particular model elements for which blueprints

<span id="page-63-10"></span>**[TPS\_STDT\_00062] Blueprinting Elements of AccessControl** d [AclObject-](#page-188-0)[Set](#page-188-0), [AclOperation](#page-189-0), [AclPermission](#page-189-1), [AclRole](#page-190-0) can be blueprinted. c

<span id="page-63-8"></span>**[TPS\_STDT\_00011] Blueprinting [AliasNameSet](#page-190-1)** d [AliasNameSet](#page-190-1) can be

<span id="page-63-9"></span>**[TPS\_STDT\_00023] Blueprinting [ApplicationDataType](#page-190-2)** d [Application-](#page-190-2)

<span id="page-63-7"></span>**[TPS\_STDT\_00013] Blueprinting [ARPackage](#page-187-1)** d [ARPackage](#page-187-1) can be blueprinted. Main use case is to support predefined package structures, e.g. those specified in

<span id="page-63-6"></span>**[TPS\_STDT\_00027] Blueprinting [BswModuleDescription](#page-195-0)** d [BswMod-](#page-195-0)

Blueprints for [BswModuleDescription](#page-195-0) are used in particular to describe dependencies to other modules. Note that in this case all references to other modules and module entries are targeting blueprints of the intended module. These references need to be replaced when deriving objects from the blueprint of [BswModuleDescription](#page-195-0).

A blueprint of [BswModuleDescription](#page-195-0) shall specify the references to the standard-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[DataType](#page-190-2) can be blueprinted. c*[\(RS\\_STDT\\_00028,](#page-14-13) [RS\\_STDT\\_00029\)](#page-15-9)*

• [BswModuleDescription](#page-195-0).[implementedEntry](#page-196-0)

Nevertheless, it is allowed that derived [BswModuleDescription](#page-195-0) adds further ones

Furthermore, optional elements like callbacks often come in 0..\* multiplicity. In this case, the blueprint should specify one callback reference (to one blueprint BswModuleEntry) and express the open multiplicity in its [namePattern](#page-57-2) respectively in the

<span id="page-64-2"></span>**Figure 5.1: Multiply derived Objects**

<span id="page-64-3"></span>**[constr\_2563] [BswModuleDescription](#page-195-0) blueprints should not have a [BswInter](#page-193-0)[nalBehavior](#page-193-0)** d A [BswModuleDescription](#page-195-0) blueprint should not have a [BswInter](#page-193-0)[nalBehavior](#page-193-0) since this is a matter of implementation and not subject to standardiza-

<span id="page-64-1"></span>**[TPS\_STDT\_00014] Blueprinting [BswModuleEntry](#page-198-0)** d [BswModuleEntry](#page-198-0) can be

The meta-class [BswModuleEntry](#page-198-0) and its composites ([SwServiceArg](#page-232-1)) contain optional as well as mandatory elements which are never or only sometimes standardized, e.g. executionContext, swServiceImplPolicy, parts of SwServiceArg.swDataDefProps. Nevertheless Standardization Template does not explicitly specify constraint which attributes shall, may or shall not be defined in the blueprint

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

blueprinted. c*[\(RS\\_STDT\\_00002,](#page-13-4) [RS\\_STDT\\_00018,](#page-14-6) [RS\\_STDT\\_00029\)](#page-15-9)*

tion. Exceptions might exist in vendor internal applications. c*()*

<span id="page-64-0"></span>**5.6 Blueprinting BswModuleEntry**

(see also [\[TPS\\_STDT\\_00049\]](#page-66-2)).

65 of 239

[VariationPoint](#page-53-2).[blueprintCondition](#page-53-1) as illustrated in Figure [5.1.](#page-64-2)

• [BswModuleDescription](#page-195-0).[expectedEntry](#page-196-1)

of these references.

> ARElement AtpBlueprint AtpBlueprintable

BswModuleEntry

+from 1 +to 1

BswEntryRelationship + bswEntryRelationshipType: BswEntryRelationshipEnum

+ bswEntryKind: BswEntryKindEnum [0..1]

+ executionContext: BswExecutionContext + functionPrototypeEmitter: NameToken [0..1]

+ swServiceImplPolicy: SwServiceImplPolicyEnum

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+ callType: BswCallType

+ isReentrant: Boolean + isSynchronous: Boolean + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

<span id="page-65-0"></span>**5.7 Blueprinting BswEntryRelationshipSet**

ARElement AtpBlueprint AtpBlueprintable BswEntryRelationshipSet

*Class* **BswEntryRelationshipSet**

bswEntry Relationship

66 of 239

«enumeration» BswEntryKindEnum

**Tags:** atp.recommendedPackage=BswEntryRelationshipSets

«enumeration» BswEntryRelationshipEnum derivedFrom

+bswEntryRelationship

1..\*

<span id="page-65-3"></span>**Figure 5.2: BswEntryRelationshipSet**

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

**Table 5.1: BswEntryRelationshipSet**

— AUTOSAR CONFIDENTIAL —

[BswEntryRelationship](#page-66-5) 1..\* aggr Relationship between two BswModuleEntrys.

 abstract concrete

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces *Note* Describes a set of relationships between two BswModuleEntrys.

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

<span id="page-65-2"></span>*[RS\\_STDT\\_00029\)](#page-15-9)*

*[RS\\_STDT\\_00018\)](#page-14-6)*

<span id="page-65-1"></span>**[TPS\_STDT\_00090] Blueprinting [BswEntryRelationshipSet](#page-65-3)** d [BswEntryRe](#page-65-3)[lationshipSet](#page-65-3) can be blueprinted. c*[\(RS\\_STDT\\_00002,](#page-13-4) [RS\\_STDT\\_00018,](#page-14-6)*

**[TPS\_STDT\_00091] Blueprinting [BswEntryRelationshipSet](#page-65-3)** d The [BswEn](#page-65-3)[tryRelationshipSet](#page-65-3) describes a collection of [BswEntryRelationship](#page-66-5)s. A [BswEntryRelationship](#page-66-5) describes a relationship between two [BswModuleEn](#page-198-0)[try](#page-198-0)s and the type of relationship. This is typically used to express that a concrete [BswModuleEntry](#page-198-0) is derived from an abstract [BswModuleEntry](#page-198-0). In this case the [bswEntryRelationshipType](#page-66-6) is set to [derivedFrom](#page-66-7), the [BswEntryRela](#page-66-5)[tionship](#page-66-5).[from](#page-66-8) references the abstract [BswModuleEntry](#page-198-0) and the [BswEntryRe](#page-66-5)[lationship](#page-66-5).[to](#page-66-9) references the concrete [BswModuleEntry](#page-198-0). c*[\(RS\\_STDT\\_00002,](#page-13-4)*

*Class* **BswEntryRelationship**

[Enum](#page-66-10)

*Enumeration* **BswEntryRelationshipEnum**

*Literal Description*

*Base ARObject*

<span id="page-66-6"></span>bswEntry Relationship Type

*Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.EnumerationValue=0

<span id="page-66-0"></span>**5.8 Blueprinting BuildActionManifest**

[dActionManifest](#page-200-1). c*[\(RS\\_STDT\\_00033\)](#page-15-6)*

<span id="page-66-1"></span>**5.9 Blueprinting CompuMethod**

blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

elements.

67 of 239

<span id="page-66-7"></span>"abstract" BswModuleEntry referenced as "from".

*Attribute Type Mul. Kind Note*

[BswEntryRelationship](#page-66-10)

*Note* Describes a relationship between two BswModuleEntrys and the type of relationship.

<span id="page-66-8"></span>from [BswModuleEntry](#page-198-0) 1 ref Type of relationship that refers to the abstract BswModule

<span id="page-66-10"></span>**Table 5.2: BswEntryRelationship**

<span id="page-66-9"></span>to [BswModuleEntry](#page-198-0) 1 ref Type of relationship that refers to the concrete Bsw

derivedFrom Describes that the BswModuleEntry referenced as "to" needs to have the same signature as the

**Table 5.3: BswEntryRelationshipEnum**

<span id="page-66-4"></span>**[TPS\_STDT\_00063] Blueprinting [BuildActionManifest](#page-200-1)** d [BuildActionMani](#page-200-1)[fest](#page-200-1) can be blueprinted. [\[TPS\\_STDT\\_00065\]](#page-51-0) applies such that blueprints of [Buil](#page-199-0)[dAction](#page-199-0) and [BuildActionEnvironment](#page-200-0)s are aggregated in a blueprint of [Buil-](#page-200-1)

<span id="page-66-3"></span>**[TPS\_STDT\_00015] Blueprinting [CompuMethod](#page-202-0)** d [CompuMethod](#page-202-0) can be

Sometimes it is required to extend a standardized enumeration with vendor specific

For example [SWS\_RamTst\_00192] states: If vendor specific algorithms were defined the enumeration fields of RamTst\_AlgorithmType should be extended accordingly.

<span id="page-66-2"></span>**[TPS\_STDT\_00049] Blueprinting Enumerators** d Extensions of enumerator values shall be expressed in the blueprint of the related [CompuMethod](#page-202-0) by the [Variation-](#page-53-2)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[Point](#page-53-2) at [CompuScale](#page-203-0). c*[\(RS\\_STDT\\_00002,](#page-13-4) [RS\\_STDT\\_00029\)](#page-15-9)*

Entry.

ModuleEntry

<span id="page-66-5"></span>1 attr Denotes the type of the relationship.

**Tags:** xml.sequenceOffset=5

Type shall be set to drivedFrom.

Please notice that in this case the bswEntryRelationship

CompuScale + mask: PositiveInteger [0..1] + shortLabel: Identifier [0..1] + symbol: CIdentifier [0..1] «atpVariation» + lowerLimit: Limit [0..1] + upperLimit: Limit [0..1]

+compuScale

ARElement

AtpBlueprint AtpBlueprintable Identifiable

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

«atpVariation»

0..\* {ordered}

Compu

CompuContent

+compuContent 1

CompuScales

ARElement AtpBlueprint AtpBlueprintable

+compuPhysToInternal

+compuInternalToPhys

0..1

0..1

ARElement

ARElement

**Figure 5.3: A [CompuMethod](#page-202-0) and its attributes define data semantics**

<span id="page-67-1"></span>**[TPS\_STDT\_00071] Blueprinting [ConsistencyNeeds](#page-204-0)** d [ConsistencyNeeds](#page-204-0) can be blueprinted. But as it is not derived from [ARElement](#page-187-2), all such blueprints are aggregated by [ConsistencyNeedsBlueprintSet](#page-204-1). This allows to apply

ConsistencyNeedsBlueprintSet

«atpVariation»

+consistencyNeeds 0..\*

ConsistencyNeeds

**Figure 5.4: Blueprinting [ConsistencyNeeds](#page-204-0)**

— AUTOSAR CONFIDENTIAL —

CompuMethod + displayFormat: DisplayFormatString [0..1]

Unit

+unit 0..1

PhysicalDimension + currentExp: Numerical [0..1] + lengthExp: Numerical [0..1] + luminousIntensityExp: Numerical [0..1] + massExp: Numerical [0..1] + molarAmountExp: Numerical [0..1] + temperatureExp: Numerical [0..1] + timeExp: Numerical [0..1]

+ factorSiToUnit: Float [0..1] + offsetSiToUnit: Float [0..1]

+physicalDimension 0..1

<span id="page-67-0"></span>**5.10 Blueprinting ConsistencyNeeds**

[\[TPS\\_STDT\\_00072\]](#page-39-1). c*[\(RS\\_STDT\\_00034\)](#page-15-11)*

> AtpBlueprint AtpBlueprintable Identifiable

«atpVariation,atpSplitable»

AtpStructureElement Identifiable

+dpgDoesNotRequireCoherency 0..\*

AutosarDataPrototype

+nvData 1..\*

DataInterface NvDataInterface

DataPrototypeGroup

VariableDataPrototype

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+implicitDataAccess 0..\*

«instanceRef»

DataInterface SenderReceiverInterface

+dataElement 1..\*

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

--- 

«atpVariation,atpSplitable»

+regRequiresStability 0..\*

«instanceRef»

+runnableEntityGroup 0..\*

-

 -

> AtpStructureElement Identifiable

+regDoesNotRequireStability 0..\*

«atpVariation,atpSplitable»

AtpStructureElement ExecutableEntity

RunnableEntityGroup

«instanceRef»

RunnableEntity + canBeInvokedConcurrently: Boolean

consistency is not required for unrelated DataPrototypes.

information. c*[\(RS\\_STDT\\_00034\)](#page-15-11)*

69 of 239

<span id="page-68-2"></span>[ConsistencyNeeds](#page-204-0). c*[\(RS\\_STDT\\_00034\)](#page-15-11)*

+ symbol: CIdentifier

+runnableEntity 0..\*

ConsistencyNeeds

«atpVariation,atpSplitable»

 -

+dpgRequiresCoherency 0..\*

«atpVariation,atpSplitable»

--- 

+consistencyNeeds 0..\*

-

«instanceRef»

**Figure 5.5: [ConsistencyNeeds](#page-204-0)**

<span id="page-68-0"></span>**[TPS\_STDT\_00073] Early definition of ConsistencyNeeds** d Grouping of Data shall be possible before the [RunnableEntity](#page-225-2)s with all the details (data access points) are known. In a top down approach the grouping of DataPrototypes can already be used to design the system in a way that consistency properties are guaranteed and that

Therefore the [DataPrototypeGroup](#page-205-1) in a [ConsistencyNeeds](#page-204-0) (Blueprint) can reference [VariableDataPrototype](#page-237-1)s of [PortInterface](#page-223-0)s without any further context

<span id="page-68-1"></span>**[TPS\_STDT\_00074] Categorization of Blueprints of [ConsistencyNeeds](#page-204-0)** d Since a [ConsistencyNeeds](#page-204-0)(Blueprint) can be designed before the software component is known in all details it is required to denote the purpose of the [DataPrototypeGroup](#page-205-1) and the [RunnableEntityGroup](#page-228-0) of a [ConsistencyNeeds](#page-204-0)(Blueprint). Therefore a set of [category](#page-216-1) values is predefined which supports the "abstract" blueprinting of

— AUTOSAR CONFIDENTIAL —

+dataPrototypeGroup 0..\*

**[TPS\_STDT\_00075] Categories for [DataPrototypeGroup](#page-205-1) in a Blueprint of [Con-](#page-204-0)**

**ALL\_PROVIDE\_DATA\_OF\_COMPONENT** [DataPrototypeGroup](#page-205-1) of the [Consisten-](#page-204-0)

**ALL\_REQUIRE\_DATA\_OF\_COMPONENT** [DataPrototypeGroup](#page-205-1) of the [Consisten-](#page-204-0)

**ALL\_PROVIDE\_DATA\_OF\_RUNNABLE\_GROUP** [DataPrototypeGroup](#page-205-1) of the [Con-](#page-204-0)

**ALL\_REQUIRE\_DATA\_OF\_RUNNABLE\_GROUP** [DataPrototypeGroup](#page-205-1) of the [Con-](#page-204-0)

**ALL\_PROVIDE\_AND\_REQUIRE\_PORTS\_OF\_RUNNABLE\_GROUP** [DataPrototype-](#page-205-1)

**EXPLICIT\_DATA\_PROTOTYPE\_GROUP** [DataPrototypeGroup](#page-205-1) of the [Consisten-](#page-204-0)

<span id="page-69-0"></span>**[TPS\_STDT\_00076] Categories for [RunnableEntityGroup](#page-228-0) in a Blueprint of [Con-](#page-204-0)**

**ALL\_RUNNABLES\_OF\_COMPONENT** [RunnableEntityGroup](#page-228-0) of the [Consisten](#page-204-0)[cyNeeds](#page-204-0) shall contain all [RunnableEntity](#page-225-2)s of the software component.

**ALL\_RUNNABLES\_READING\_FROM\_DATA\_PROTOTYPE\_GROUP** [RunnableEntity-](#page-228-0)

— AUTOSAR CONFIDENTIAL —

[Group](#page-228-0) of the [ConsistencyNeeds](#page-204-0) shall contain all [RunnableEntity](#page-225-2)s with a implicit write access to any of the [VariableDataPrototype](#page-237-1)s in the attached

[Group](#page-228-0) of the [ConsistencyNeeds](#page-204-0) shall contain all [RunnableEntity](#page-225-2)s with a implicit read access to any of the [VariableDataPrototype](#page-237-1)s in the attached

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**ALL\_RUNNABLES\_WRITING\_TO\_DATA\_PROTOTYP\_GROUP** [RunnableEntity-](#page-228-0)

**ALL\_PROVIDE\_AND\_REQUIRE\_DATA\_OF\_COMPONENT** [DataPrototypeGroup](#page-205-1)

instantiated in provide and require ports of the software component.

[cyNeeds](#page-204-0) shall contain all [VariableDataPrototype](#page-237-1)s instantiated in provide

[cyNeeds](#page-204-0) shall contain all [VariableDataPrototype](#page-237-1)s instantiated in require

of the [ConsistencyNeeds](#page-204-0) shall contain all [VariableDataPrototype](#page-237-1)s

[sistencyNeeds](#page-204-0) shall contain all [VariableDataPrototype](#page-237-1)s where any [RunnableEntity](#page-225-2) in the attached RunnableEntityGroup has a implicit write ac-

[sistencyNeeds](#page-204-0) shall contain all [VariableDataPrototype](#page-237-1)s where any [RunnableEntity](#page-225-2) in the attached RunnableEntityGroup has a implicit read ac-

[Group](#page-205-1) of the [ConsistencyNeeds](#page-204-0) shall contain all [VariableDataProto](#page-237-1)[type](#page-237-1)s where any [RunnableEntity](#page-225-2) in the attached RunnableEntityGroup has

[cyNeeds](#page-204-0) shall contain [VariableDataPrototype](#page-237-1)s according functional re-

**[sistencyNeeds](#page-204-0)** d

cess to it.

cess to it.

quirements

c*[\(RS\\_STDT\\_00034\)](#page-15-11)*

**[sistencyNeeds](#page-204-0)** d

70 of 239

[DataPrototypeGroup](#page-205-1).

[DataPrototypeGroup](#page-205-1).

ports of the software component.

ports of the software component.

a implicit write or read access to it.

**ALL\_RUNNABLES\_WRITING\_TO\_OR\_READING\_FROM\_DATA\_PROTOTYPE\_GROUP**

**EXPLICIT\_RUNNABLE\_ENTITY\_GROUP** [RunnableEntityGroup](#page-228-0) of the [Consis-](#page-204-0)

<span id="page-70-5"></span>**[TPS\_STDT\_00016] Blueprinting [DataConstr](#page-205-0)** d [DataConstr](#page-205-0) can be blueprinted. c

<span id="page-70-6"></span>**[TPS\_STDT\_00017] Blueprinting [DataTypeMappingSet](#page-206-1)** d [DataTypeMappingSet](#page-206-1)

<span id="page-70-7"></span>**[TPS\_STDT\_00018] Blueprinting [EcucDefinitionCollection](#page-210-0)** d [EcucDefini-](#page-210-0)

<span id="page-70-8"></span>**[TPS\_STDT\_00019] Blueprinting [EcucModuleDef](#page-211-0)** d [EcucModuleDef](#page-211-0) can be

<span id="page-70-9"></span>**[TPS\_STDT\_00035] Blueprinting [FlatMap](#page-214-0)** d [FlatMap](#page-214-0) can be blueprinted. c

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Note that this is intended for company internal use. Please refer to chapter [4.5.](#page-62-0)

[type](#page-237-1)s in the attached [DataPrototypeGroup](#page-205-1).

ments

c*[\(RS\\_STDT\\_00034\)](#page-15-11)*

*[\(RS\\_STDT\\_00029\)](#page-15-9)*

<span id="page-70-0"></span>**5.11 Blueprinting DataConstr**

can be blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

<span id="page-70-3"></span>**5.14 Blueprinting EcucModuleDef**

Usecase for blueprints of [FlatMap](#page-214-0) is given in [\[11\]](#page-8-10).

blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

<span id="page-70-4"></span>**5.15 Blueprinting FlatMap**

*[\(RS\\_STDT\\_00029\)](#page-15-9)*

71 of 239

<span id="page-70-1"></span>**5.12 Blueprinting DataTypeMappingSet**

<span id="page-70-2"></span>**5.13 Blueprinting EcucDefinitionCollection**

[tionCollection](#page-210-0) can be blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

RunnableEntityGroup of the ConsistencyNeed shall contain all [RunnableEn](#page-225-2)[tity](#page-225-2)s with a implicit write or read access to any of the [VariableDataProto-](#page-237-1)

[tencyNeeds](#page-204-0) shall contain [RunnableEntity](#page-225-2)s according functional require-

<span id="page-71-0"></span>**5.16 Blueprinting ImplementationDataType**

[tionDataType](#page-217-1) can be blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

<span id="page-71-1"></span>**5.17 Blueprinting KeywordSet**

provide additional [classification](#page-92-3).

<span id="page-71-3"></span>**5.19 Blueprinting ModeDeclarationGroup**

[tionGroup](#page-219-1) can be blueprinted. c*[\(RS\\_STDT\\_00024\)](#page-14-14)*

<span id="page-71-4"></span>**5.20 Blueprinting PortPrototype**

The following derivation rules apply:

c*[\(RS\\_STDT\\_00035\)](#page-15-12)*

72 of 239

**cleStates**

<span id="page-71-7"></span>**[TPS\_STDT\_00020] Blueprinting [ImplementationDataType](#page-217-1)** d [Implementa-](#page-217-1)

<span id="page-71-8"></span>**[TPS\_STDT\_00077] Blueprinting [KeywordSet](#page-91-1)** d [KeywordSet](#page-91-1) can be blueprinted.

• [\[TPS\\_STDT\\_00085\]](#page-49-0) applies except that [longName](#page-220-1) of [Keyword](#page-92-1) shall not be

• The [classification](#page-92-3) of a [Keyword](#page-92-1) shall not be changed but it is allowed to

<span id="page-71-2"></span>**5.18 Blueprinting LifeCycleStateDefinitionGroups and LifeCy-**

<span id="page-71-6"></span>**[TPS\_STDT\_00043] Blueprinting [LifeCycleStateDefinitionGroup](#page-219-0)** d [Life-](#page-219-0)[CycleStateDefinitionGroup](#page-219-0) and [LifeCycleState](#page-218-0) can be blueprinted. [\[TPS\\_STDT\\_00065\]](#page-51-0) applies such that blueprints of [LifeCycleState](#page-218-0) are aggregated

<span id="page-71-5"></span>**[TPS\_STDT\_00031] Blueprinting [ModeDeclarationGroup](#page-219-1)** d [ModeDeclara-](#page-219-1)

One of the major activities of the AUTOSAR initiative is the standardization of application interfaces. That is, in terms of the AUTOSAR meta-model the standardization

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

mainly applies to the definition of [PortPrototype](#page-224-0)s for specific purposes.

in a blueprint of [LifeCycleStateDefinitionGroup](#page-219-0). c*[\(RS\\_STDT\\_00025\)](#page-14-2)*

changed, but it is allowed to add representations in further languages.

• No keywords may be removed from or added to the [KeywordSet](#page-91-1)

• The [shortName](#page-225-0) of [Keyword](#page-92-1) shall not be changed or extended

• The [abbrName](#page-92-2) shall not be changed or extended(AbbrName)

Due to the structure of the AUTOSAR meta-model it is not possible to merely express a standardized [PortPrototype](#page-224-0) because for good reasons the latter does not exist

Therefore, in the past the standardization of "application interfaces" involuntarily also involved the creation of [SwComponentType](#page-232-0)s. This unnecessary complexity can be

<span id="page-72-0"></span>**[TPS\_STDT\_00007] Blueprinting [PortPrototype](#page-224-0)** d [PortPrototype](#page-224-0) can be blueprinted by the specific meta class [PortPrototypeBlueprint](#page-75-0). c

AtpBlueprintMapping

AtpPrototype

AtpBlueprintable

+derivedObject 1

«atpAbstract»

Identifiable

{redefines atpBlueprintedElement}

PortPrototype

+/atpBlueprintedElement 1

ARElement AtpStructureElement PortPrototypeBlueprint

BlueprintMapping

**Figure 5.6: Mapping of Port Prototype Blueprints**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

on its own but is always owned by a [SwComponentType](#page-232-0).

overcome by the usage of a [PortPrototypeBlueprint](#page-75-0).

Identifiable

AtpBlueprint

«atpAbstract,atpUriDef»

+/atpBlueprint 1

{redefines atpBlueprint}

+blueprint 1

*[\(RS\\_STDT\\_00003\)](#page-13-7)*

is

ARElement AtpBlueprint AtpBlueprintable AtpType

ValueSpecification + shortLabel: Identifier [0..1]

+value 1

PortInterface

PortPrototypeBlueprintInitValue

+ isService: Boolean

+ serviceKind: ServiceProviderEnum [0..1]

DataPrototype

AutosarDataPrototype

+dataPrototype 1

PPortComSpec

RPortComSpec

**Figure 5.7: Blueprinting Port Prototype**

• It is an [ARElement](#page-187-2) and does therefore not require any element other than an [ARPackage](#page-187-1) as context. It is therefore not necessary to involve "auxiliary" model elements into the definition of a standardized "application interface" for the mere

• It acts as a "blueprint" for the creation of [PortPrototype](#page-224-0)s. That is, probably supported by the used authoring tool, the user picks a specific [PortProto](#page-75-0)[typeBlueprint](#page-75-0) and creates a [PortPrototype](#page-224-0) out of it. The structure of the created [PortPrototype](#page-224-0) is indistinguishable from a [PortPrototype](#page-224-0) created without taking a [PortPrototypeBlueprint](#page-75-0) as a blueprint. An [PortProto](#page-75-0)[typeBlueprint](#page-75-0) can be taken as the blueprint for as many [PortPrototype](#page-224-0)s

• It is possible to define additional attributes that are taken over to the created [PortPrototype](#page-224-0). For example, in some cases the definition of an initial value[1](#page-73-0)

• It has a reference to the corresponding [PortInterface](#page-223-0). If the referenced [PortInterface](#page-223-0) is not a blueprint, it can directly be taken over by the [Port-](#page-224-0)[Prototype](#page-224-0) created out of the [PortPrototypeBlueprint](#page-75-0) such that the new [PortPrototype](#page-224-0) references the [PortInterface](#page-223-0). If the referenced [PortIn-](#page-223-0)

<span id="page-73-0"></span><sup>1</sup>AUTOSAR does not standardize init values for application interfaces, but it is supported for vendor

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

part of the definition of a standardized "application interface". Therefore, [Port-](#page-75-0)[PrototypeBlueprint](#page-75-0) also supports the definition of an [initValue](#page-75-1), which

+requiredComSpec

A [PortPrototypeBlueprint](#page-75-0) has the following characteristics:

purpose of conforming to the AUTOSAR meta-model.

needs to be moved to the appropriate ComSpecs.

as required.

internal use.

74 of 239

+providedComSpec

+interface 1

+initValue 0..\*

0..\*

0..\*

ARElement AtpBlueprint AtpStructureElement PortPrototypeBlueprint

[terface](#page-223-0) is a blueprint, it is necessary to derive a [PortInterface](#page-223-0) and refer-

• It does not make any assumptions whether the [PortPrototype](#page-224-0) created out of

• It can basically be used for all kinds of [PortInterface](#page-223-0)s, i.e. it is not constrained to e.g. [SenderReceiverInterface](#page-230-2)s although this kind of [PortIn](#page-223-0)[terface](#page-223-0) will most likely get a significant share of the usage of [PortProto-](#page-75-0)

• It can only be used for the standardization of "application interfaces". A [Port-](#page-75-0)[PrototypeBlueprint](#page-75-0) does not play any role in the formal description of any [SwComponentType](#page-232-0) or related model artifacts (see also [\[TPS\\_STDT\\_00044\]](#page-54-0)).

<span id="page-74-0"></span>**[TPS\_STDT\_00061] [PortPrototypeBlueprint](#page-75-0) can own both [RPortComSpec](#page-224-1)s and [PPortComSpec](#page-221-1)s** d [PortPrototypeBlueprint](#page-75-0) can own both [RPortComSpec](#page-224-1)s and [PPortComSpec](#page-221-1)s at the same time. The different ComSpecs are applicable for the derived [PPortPrototype](#page-221-0)s, [RPortPrototype](#page-225-3)s and [PRPortPrototype](#page-222-1)s according the given communication direction. The [constr\_1043] (PortInterface vs. Com-Spec) in Software Component Template ([\[1\]](#page-8-0)) is also applicable in this context. c

**[TPS\_STDT\_00082] Multiple existence of initValue in the context of a [Port-](#page-75-0)[PrototypeBlueprint](#page-75-0)** d If an initValue exists on the [NonqueuedReceiverCom-](#page-220-2)[Spec](#page-220-2) or at the [NonqueuedSenderComSpec](#page-221-2) the [initValue](#page-221-3)s at [PortPrototype-](#page-75-0)

In this context [TPS\_SWCT\_01219] needs also be respected for a valid blueprint.

**Listing 5.1: PortPrototypeBlueprint with ProvidedComSpecs**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>ALgtOnDoorAtFrntLe</SHORT-NAME>**

**<L-4 L=**"EN"**>Acceleration Longitudinal on Door at Front Left</L-4>**

**<L-2 L=**"EN"**>Longitudinal high**-**g acceleration measured in front left**

**<INTERFACE-REF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/**AUTOSAR**/**AISpecification** /**PortInterfaces\_Blueprint**/**AExtForOccptPedSfty1</INTERFACE-REF>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/**AUTOSAR**/**Platform**/

— AUTOSAR CONFIDENTIAL —

**BaseTypes\_Blueprint**/**nineBitMsbFirst1c</BASE-TYPE-REF> <COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>AccelerationOnBus</COMPU**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**door of vehicle** (**locking in driving direction**)**</L-2>**

it will be a [PPortPrototype](#page-221-0) or an [RPortPrototype](#page-225-3).

ence this in the [PortPrototype](#page-224-0).

[Blueprint](#page-75-0) shall be ignored. c*[\(RS\\_STDT\\_00003\)](#page-13-7)*

**<PORT-PROTOTYPE-BLUEPRINT>**

**<PROVIDED-COM-SPECS>**

**<NONQUEUED-SENDER-COM-SPEC> <NETWORK-REPRESENTATION>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**-METHOD-REF>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

[typeBlueprint](#page-75-0)

<span id="page-74-1"></span>*[\(RS\\_STDT\\_00003\)](#page-13-7)*

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<APPLICATION-VALUE-SPECIFICATION> <CATEGORY>VALUE</CATEGORY>**

**</APPLICATION-VALUE-SPECIFICATION>**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintDedicated::PortProtoypeBlueprint

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Collectable Element*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

interface [PortInterface](#page-223-0) 1 ref This is the interface for which the blueprint is defined. It

<span id="page-75-2"></span>**Table 5.4: PortPrototypeBlueprint**

*Note* This meta-class represents the ability to express init values in PortPrototypeBlueprints. These init values act as a kind of blueprint from which for example proper ComSpecs can be derived.

dataPrototype AutosarDataPrototype 1 ref This is the data prototype for which the init value applies

**Table 5.5: PortPrototypeBlueprintInitValue**

As an AUTOSAR model taken for downstream model handling (e.g. generation of an RTE) requires the usage of complete [PortInterface](#page-223-0)s it is necessary to derive an

— AUTOSAR CONFIDENTIAL —

value ValueSpecification 1 aggr This is the init value for the particular data prototype.

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintDedicated::PortProtoypeBlueprint

**Tags:** atp.recommendedPackage=PortPrototypeBlueprints

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by referring to a particular

<span id="page-75-0"></span>PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized Port

[PPortComSpec](#page-221-1) \* aggr Provided communication attributes per interface element

interface element.

[RPortComSpec](#page-224-1) \* aggr Required communication attributes, one for each

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

(data element or operation).

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

may be a blueprint itself or a standardized PortInterface

**</NETWORK-REPRESENTATION>**

**<SW-VALUE-CONT> <SW-VALUES-PHYS> <V>**42**</V> </SW-VALUES-PHYS> </SW-VALUE-CONT>**

**</NONQUEUED-SENDER-COM-SPEC>**

**<INIT-VALUE>**

**</INIT-VALUE>**

**</PROVIDED-COM-SPECS> </PORT-PROTOTYPE-BLUEPRINT>**

*Class* **PortPrototypeBlueprint**

Interfaces.

*Class* **PortPrototypeBlueprintInitValue**

<span id="page-75-1"></span>initValue [PortPrototypeBlueprint](#page-75-2) [InitValue](#page-75-2)

providedCom Spec

requiredCom Spec

76 of 239

*Base ARObject*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

"actual" [PortInterface](#page-223-0) out of a blueprinted [PortInterface](#page-223-0) defined in the stan-

<span id="page-76-1"></span>**[TPS\_STDT\_00008] Compatibility of [PortPrototype](#page-224-0) with Blueprint** d [\[con](#page-76-3)[str\\_2526\]](#page-76-3), [\[constr\\_2527\]](#page-76-4), [\[constr\\_2528\]](#page-76-5) and [\[constr\\_2529\]](#page-76-6) apply for the compatibility

<span id="page-76-3"></span>**[constr\_2526] [PortInterface](#page-223-0) need to be compatible to the blueprints** d [Port-](#page-223-0)[Interface](#page-223-0) shall be compatible to their respective blueprints according to the compat-

<span id="page-76-4"></span>**[constr\_2527] Blueprints shall live in package of a proper category** d As explained in detail in the [\[7\]](#page-8-6), model artifacts (in this case [PortPrototypeBlueprint](#page-75-0) and incompletely specified [PortInterface](#page-223-0)s) created for the purpose of becoming

<span id="page-76-5"></span>**[constr\_2528] [PortPrototype](#page-224-0)s shall not refer to blueprints of a [PortInter](#page-223-0)[face](#page-223-0)** d A port [PortPrototype](#page-224-0) shall not reference a [PortInterface](#page-223-0) which lives in

<span id="page-76-6"></span>**[constr\_2529] [PortPrototypeBlueprint](#page-75-0)s and derived [PortPrototype](#page-224-0)s shall reference proper [PortInterface](#page-223-0)s** d A [PortPrototypeBlueprint](#page-75-0) may reference a blueprint of [PortInterface](#page-223-0). According to [\[constr\\_2570\]](#page-49-5), a system description shall not contain blueprints. Therefore the reference to the [PortInterface](#page-223-0) may

In this case the [PortInterface](#page-223-0) referenced by the derived [PortPrototype](#page-224-0) shall be compatible to the [PortInterface](#page-223-0) (which is a blueprint) referenced by the [PortPro-](#page-75-0)

According to [\[constr\\_2526\]](#page-76-3) this can be ensured if the [PortInterface](#page-223-0) referenced by the [PortPrototypeBlueprint](#page-75-0) is the blueprint of the [PortInterface](#page-223-0) referenced

Note that [\[constr\\_2529\]](#page-76-6) is obviously also fulfilled if the [PortPrototypeBlueprint](#page-75-0) and the derived [PortPrototype](#page-224-0) reference a STANDARD [PortInterface](#page-223-0) (which

<span id="page-76-2"></span>**[TPS\_STDT\_00066] Blueprinting [PortInterface](#page-223-0)** d [PortInterface](#page-223-0) can be

<span id="page-76-7"></span>**[constr\_2500] [PortInterface](#page-223-0)s shall be of same kind** d Both objects ([Port-](#page-223-0)[Interface](#page-223-0)s) referenced by a blueprint mapping for port interfaces (represented by [BlueprintMapping](#page-192-0)) shall be of the same kind (e.g. both shall be [Sender-](#page-230-2)[ReceiverInterface](#page-230-2)s). In other words both interfaces shall be instances of the same

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

need to be rewritten when a [PortPrototype](#page-224-0) is derived from the blueprint.

of [PortPrototype](#page-224-0)s and [PortPrototypeBlueprint](#page-75-0)s c*[\(RS\\_STDT\\_00017\)](#page-14-3)*

blueprints shall reside in an [ARPackage](#page-187-1) of category BLUEPRINT. c*()*

dardization process.

ibility rules. c*()*

[totypeBlueprint](#page-75-0).

a package of category BLUEPRINT. c*()*

by the respective [PortPrototype](#page-224-0). c*()*

<span id="page-76-0"></span>**5.21 Blueprinting PortInterface**

blueprinted. c*[\(RS\\_STDT\\_00026\)](#page-14-15)*

meta class. c*()*

77 of 239

lives in a [ARPackage](#page-187-1) of [category](#page-216-1) "STANDARD").

**Receiver**

blueprint

x y

<<PortInterfaceMapping>> RMMap

derivedFrom

M/a -> R/x M/b -> R/y

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Note that [\[constr\\_2500\]](#page-76-7) is a special case of [\[constr\\_2566\]](#page-48-4).

derived from two blueprints (*SMMap* and *RMMap*)

**pingSet**

*RMMap*). From this, it is possible to

**Sender**

M/b -> S/a M/a -> S/b

78 of 239

<<PortInterfaceMapping>> SMMap

b a

<span id="page-77-0"></span>**5.22 Blueprinting PortInterfaceMapping and PortInterfaceMap-**

<span id="page-77-1"></span>**[TPS\_STDT\_00009] Blueprinting [PortInterfaceMapping](#page-223-1) and [Port-](#page-223-2)[InterfaceMappingSet](#page-223-2)** d [PortInterfaceMapping](#page-223-1) can be blueprinted. [\[TPS\\_STDT\\_00065\]](#page-51-0) applies such that the blueprints of [PortInterfaceMapping](#page-223-1) are aggregated in a blueprint of [PortInterfaceMappingSet](#page-223-2). c*[\(RS\\_STDT\\_00026\)](#page-14-15)*

The intended use cases for blueprinting [PortInterfaceMapping](#page-223-1) are illustrated by figure [5.8.](#page-77-2) This diagram shows an [PortInterface](#page-223-0)(Blueprint) (*M*), and two ports typed by [PortInterface](#page-223-0) (*S*) respectively by [PortInterface](#page-223-0)(*R*). (*S*) and (*R*) are mapped to the blueprint (*M*) by a [PortInterfaceMapping](#page-223-1)(Blueprint) (*SMMap* and

1. derive [PortInterfaceMapping](#page-223-1) (*SRMap*) between (*S* and *R*) which is then

M PortInterface blueprint

2. propose connectors between two components using the interfaces (*S* and *R*)

a b

blueprintMapping

<<PortInterfaceMapping>> SRMap

<span id="page-77-3"></span>The intended derived objects can be determined according to the following steps:

[Interface](#page-223-0)s containing *S* or *R* (in our example it would be *M*)

blueprintMapping blueprintMapping

**Figure 5.8: Deriving PortInterfaceMapping (1)**

<span id="page-77-4"></span>1. find all [PortInterface](#page-223-0)(blueprint)s within the [BlueprintMapping](#page-192-0)s of [Port-](#page-223-0)

— AUTOSAR CONFIDENTIAL —

S R

<span id="page-77-2"></span>S/a -> R/y S/b -> R/x

2. find all [PortInterfaceMapping](#page-223-1)(Blueprint)s containing one of the [PortIn](#page-223-0)[terface](#page-223-0)(Blueprint)s from step [1](#page-77-3) and one of the [PortInterface](#page-223-0)s *S* and *R* (in

<span id="page-78-0"></span>3. derive a non blueprint [PortInterfaceMapping](#page-223-1) between *S* and R from the ones found in step [2.](#page-77-4) Note that all [PortInterfaceMapping](#page-223-1)s found so far have

Take one of the [PortInterfaceMapping](#page-223-1)(Blueprint)s from step [2](#page-77-4) and replace the "blueprint reference" by the corresponding "non blueprint reference" of the

M/b (blueprint in SMMap) -> S/a <-> M/b (blueprint in RMmap) -> R/y M/a (blueprint in SMMap) -> S/b <-> M/a (blueprint in RMmap) -> R/x

For example *M/b* would be substituted by *R/y* and *M/a* by *R/x* resulting in the final

Same result is achieved if *M/b* would be substituted by *S/a* and *M/a* by *S/b* result-

Implicit mappings (i.e. if data element names between [PortInterface](#page-223-0) and [PortInterface](#page-223-0)(blueprint) are identical then no [PortInterfaceMap](#page-223-1)[ping](#page-223-1)(blueprint) is needed) have to be considered too (for example by creating

4. Create [BlueprintMapping](#page-192-0)s for the created [PortInterfaceMapping](#page-223-1) (*SRMap*) in step [3](#page-78-0) to the involved [PortInterfaceMapping](#page-223-1)(blueprints)

**Listing 5.2: Scenario for Blueprints of PortInterfaceMapping (1)**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>M</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>a</SHORT-NAME>**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<SHORT-NAME>PortInterfaces\_Blueprint</SHORT-NAME>**

our example it would be *SMMap* and *RMMap*)

other [PortInterfaceMapping](#page-223-1)(Blueprint)

ing in the final mapping (*S/a* → *R/y*, *S/b* → *R/x*).

mapping (*S/a* → *R/y*, *S/b* → *R/x*).

"temporary" mappings).

(*SMMap* and *RMMap*).

**<AR-PACKAGE>**

79 of 239

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

The scenario is shown in the now following listings:

• Listing [5.3](#page-79-0) shows the part of LeftCompany

• Listing [5.4](#page-80-0) shows the part of RightCompany

**<SHORT-NAME>AUTOSAR</SHORT-NAME>**

**<DATA-ELEMENTS>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**<SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

• Listing [5.2](#page-78-1) shows the definitions e.g. given by AUTOSAR.

<span id="page-78-1"></span>• Listing [5.5](#page-82-0) shows the part of the integration in a Project

a "blueprint reference" and a "non blueprint reference".

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>LeftCompany</SHORT-NAME>**

**<SENDER-RECEIVER-INTERFACE> <SHORT-NAME>S</SHORT-NAME>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<BLUEPRINT-MAPPING-SET>**

**-2>**

**<BLUEPRINT-MAPS>**

**</BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

**<BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPPING>**

**</SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>BlueprintMappingSets</SHORT-NAME>**

**<SHORT-NAME>S\_isDerivedFrom\_M</SHORT-NAME>**

**<L-2 L=**"EN"**>This states <E>that</E> S is derived from M</L**

**<DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE"**>**/**LeftCompany**/

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE"**>**/**AUTOSAR**/ **PortInterfaces\_Blueprint**/**M</BLUEPRINT-REF>**

**PortInterfaces**/**S</DERIVED-OBJECT-REF>**

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>PortInterfaces</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>b</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>a</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE>**

**</DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-79-0"></span>*SMMap*.

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**</ELEMENTS> </AR-PACKAGE>**

80 of 239

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>b</SHORT-NAME>**

Listing [5.3](#page-79-0) shows that "LeftCompany" has created the [PortInterface](#page-223-0) named *S* derived from the [PortInterface](#page-223-0)(Blueprint) *M*. Thereby the description **how** this takes place is given in the blueprint of an appropriate [PortInterfaceMapping](#page-223-1) named

**Listing 5.3: Scenario for Blueprints of PortInterfaceMapping (2)**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**<L-2 L=**"EN"**></L-2>**

**<PORT-INTERFACE-MAPPINGS>**

**<DATA-MAPPINGS>**

**<DATA-PROTOTYPE-MAPPING>**

**<PORT-INTERFACE-MAPPING-SET>**

**<SHORT-NAME>PortInterfaceMappingSets\_Blueprint</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>BP</SHORT-NAME>**

**therefore mapped to**) **from M</L-2>**

**FIRST-DATA-PROTOTYPE-REF>**

**FIRST-DATA-PROTOTYPE-REF>**

**</VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

Listing [5.4](#page-80-0) shows that "RightCompany" has crated the [PortInterface](#page-223-0) named *R* derived from the [PortInterface](#page-223-0)(Blueprint) *M*. Thereby the description **how** this takes place is given in the blueprint of an appropriate [PortInterfaceMapping](#page-223-1) named

**Listing 5.4: Scenario for Blueprints of PortInterfaceMapping (3)**

— AUTOSAR CONFIDENTIAL —

**-DATA-PROTOTYPE-REF>**

**-DATA-PROTOTYPE-REF>**

**</DATA-PROTOTYPE-MAPPING> <DATA-PROTOTYPE-MAPPING>**

**</DATA-PROTOTYPE-MAPPING>**

**</DATA-MAPPINGS>**

**<SHORT-NAME>RightCompany</SHORT-NAME>**

**<SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>PortInterfaces</SHORT-NAME>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-80-0"></span>*RMMap*.

81 of 239

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</PORT-INTERFACE-MAPPINGS> </PORT-INTERFACE-MAPPING-SET>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>SMMap</SHORT-NAME>**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

PROTOTYPE"**>**/**AUTOSAR**/**PortInterfaces\_Blueprint**/**M**/**a</**

PROTOTYPE"**>**/**LeftCompany**/**PortInterfaces**/**S**/**b</SECOND**

PROTOTYPE"**>**/**AUTOSAR**/**PortInterfaces\_Blueprint**/**M**/**b</**

PROTOTYPE"**>**/**LeftCompany**/**PortInterfaces**/**S**/**a</SECOND**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<L-2 L=**"EN"**>This defines <E>how</E> S is derived** (**and**

**<VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**<SHORT-NAME>R</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>x</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>y</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<BLUEPRINT-MAPPING-SET>**

**-2>**

**<BLUEPRINT-MAPS>**

**</BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

**<BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPPING>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**<PORT-INTERFACE-MAPPING-SET>**

**<PORT-INTERFACE-MAPPINGS>**

**<DATA-MAPPINGS>**

**<DATA-PROTOTYPE-MAPPING>**

**</DATA-PROTOTYPE-MAPPING> <DATA-PROTOTYPE-MAPPING>**

**<DESC>**

**</DESC>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

82 of 239

**</SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>BlueprintMappingSets</SHORT-NAME>**

**<SHORT-NAME>R\_isDerivedFrom\_M</SHORT-NAME>**

**<L-2 L=**"EN"**>This states <E>that</E> S is derived from M</L**

**<DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE"**>**/**RightCompany**/

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>RMMap</SHORT-NAME>**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**RightCompany**/**PortInterfaces**/**R**/**x</**

PROTOTYPE"**>**/**AUTOSAR**/**PortInterfaces\_Blueprint**/**M**/**a</**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<L-2 L=**"EN"**>This defines <E>how</E> R is derived** (**and**

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE"**>**/**AUTOSAR**/ **PortInterfaces\_Blueprint**/**M</BLUEPRINT-REF>**

**PortInterfaces**/**R</DERIVED-OBJECT-REF>**

**<SHORT-NAME>PortInterfaceMappingSets\_Blueprint</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>BP</SHORT-NAME>**

**therefore mapped to**) **from M</L-2>**

**FIRST-DATA-PROTOTYPE-REF>**

**SECOND-DATA-PROTOTYPE-REF>**

— AUTOSAR CONFIDENTIAL —

**<VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**RightCompany**/**PortInterfaces**/**R**/**y</**

**FIRST-DATA-PROTOTYPE-REF>**

**SECOND-DATA-PROTOTYPE-REF>**

**</VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

Listing [5.5](#page-82-0) shows that "Project" used contributions from "RightCompany" and "Left-Company". Thereby it maps *S* to *R* in [PortInterfaceMapping](#page-223-1) *SRMap*. This is

**Listing 5.5: Scenario for Blueprints of PortInterfaceMapping (4)**

**<SHORT-NAME>PortInterfaceMappingSets</SHORT-NAME>**

**<SHORT-NAME>SRMap</SHORT-NAME>**

**<DATA-PROTOTYPE-MAPPING>**

**</DATA-PROTOTYPE-MAPPING> <DATA-PROTOTYPE-MAPPING>**

**</DATA-PROTOTYPE-MAPPING>**

**</DATA-MAPPINGS>**

**</PORT-INTERFACE-MAPPINGS>**

**DATA-PROTOTYPE-REF>**

**DATA-PROTOTYPE-REF>**

**SECOND-DATA-PROTOTYPE-REF>**

**SECOND-DATA-PROTOTYPE-REF>**

**</VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

— AUTOSAR CONFIDENTIAL —

**<VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**<L-2 L=**"EN"**>This defines <E>how</E> S is mapped R</L-2>**

PROTOTYPE"**>**/**LeftCompany**/**PortInterfaces**/**S**/**b</FIRST-**

PROTOTYPE"**>**/**LeftCompany**/**PortInterfaces**/**S**/**a</FIRST-**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**RightCompany**/**PortInterfaces**/**R**/**x</**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**RightCompany**/**PortInterfaces**/**R**/**y</**

**</DATA-PROTOTYPE-MAPPING>**

**</DATA-MAPPINGS>**

<span id="page-82-0"></span>derived from two blueprints (*SMMap* and *SRMap*).

**<SHORT-NAME>Project</SHORT-NAME>**

**<DESC>**

**</DESC>**

**<PORT-INTERFACE-MAPPING-SET> <SHORT-NAME>Set1</SHORT-NAME> <PORT-INTERFACE-MAPPINGS>**

**<DATA-MAPPINGS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

**<AR-PACKAGE>**

83 of 239

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</PORT-INTERFACE-MAPPINGS> </PORT-INTERFACE-MAPPING-SET>**

PROTOTYPE"**>**/**AUTOSAR**/**PortInterfaces\_Blueprint**/**M**/**b</**

**</PORT-INTERFACE-MAPPING-SET>**

**<BLUEPRINT-MAPPING-SET>**

**<BLUEPRINT-MAPS>**

**<BLUEPRINT-MAPPING>**

**BLUEPRINT-REF>**

**RMMap</BLUEPRINT-REF>**

**OBJECT-REF> </BLUEPRINT-MAPPING> <BLUEPRINT-MAPPING>**

**OBJECT-REF> </BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-83-0"></span>**5.23 Blueprinting SwBaseType**

<span id="page-83-1"></span>**5.24 Blueprinting SwComponentType**

blueprinted. c*[\(RS\\_STDT\\_00011,](#page-13-11) [RS\\_STDT\\_00012\)](#page-13-12)*

*[\(RS\\_STDT\\_00029\)](#page-15-9)*

84 of 239

**<SHORT-NAME>BlueprintMappingSets</SHORT-NAME>**

**<SHORT-NAME>ProjectMap1</SHORT-NAME>**

**SMMap and RMMap simultaneously</L-2>**

**<L-2 L=**"EN"**>This states <E>that</E> SRMap is derived from**

**<DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/

**<DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/

<span id="page-83-3"></span>**[TPS\_STDT\_00022] Blueprinting [SwBaseType](#page-231-0)** d [SwBaseType](#page-231-0) can be blueprinted. c

<span id="page-83-2"></span>**[TPS\_STDT\_00024] Blueprinting [SwComponentType](#page-232-0)** d [SwComponentType](#page-232-0) can be

<span id="page-83-4"></span>**[constr\_2568] [SwComponentType](#page-232-0)s shall be of same kind** d Both objects ([SwCom](#page-232-0)[ponentType](#page-232-0)s) referenced by a blueprint mapping for port interfaces (represented by [BlueprintMapping](#page-192-0)) shall be of the same kind (e.g. both shall be [AtomicSwCom-](#page-191-1)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/**LeftCompany** /**PortInterfaceMappingSets\_Blueprint**/**BP**/**SMMap</**

**Project**/**PortInterfaceMappingSets**/**Set1**/**SRMap</DERIVED-**

**RightCompany**/**PortInterfaceMappingSets\_Blueprint**/**BP**/

**Project**/**PortInterfaceMappingSets**/**Set1**/**SRMap</DERIVED-**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

[ponentType](#page-191-1)s). In other words both components shall be instances of the same meta

<span id="page-84-2"></span>**[TPS\_STDT\_00026] Blueprinting [SwAddrMethod](#page-230-0)** d [SwAddrMethod](#page-230-0) can be

<span id="page-84-3"></span>**[TPS\_STDT\_00079] Blueprinting [VfbTiming](#page-237-0)** d [VfbTiming](#page-237-0) can be blueprinted. c

One of the essential purposes of blueprinting VFB Timing is enabling one to specify temporal characteristics of interfaces specified in the AUTOSAR Application Interface Table [\[12\]](#page-8-11). In particular, one likes to specify timing constraints imposed on sampling

Figure [5.9](#page-84-4) shows the basic structure of a VFB Timing Blueprint and how the specified timing elements reference other blueprint elements, specifically the elements [Port-](#page-75-0)[PrototypeBlueprint](#page-75-0) and port interface elements which are referenced by the element [PortInterface](#page-223-0); like variable data prototypes (data elements), client-server

<span id="page-84-4"></span>**Figure 5.9: VFB Timing Blueprint**

A VFB Timing Blueprint consists of timing descriptions events related to the AUTOSAR VFB view, timing description event chains, and timing constraints as defined in the

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Note that [\[constr\\_2568\]](#page-83-4) is a special case of [\[constr\\_2566\]](#page-48-4).

<span id="page-84-0"></span>**5.25 Blueprinting SwAddrMethods**

rate, recurrence, age, latency, etc. for such interfaces.

"AUTOSAR Specification of Timing Extensions" [\[13\]](#page-8-12).

operations, mode declarations, and triggers.

blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

*[\(RS\\_STDT\\_00029\)](#page-15-9)*

85 of 239

<span id="page-84-1"></span>**5.26 Blueprinting VfbTiming**

class. c*()*

A VFB Timing references the software component it is associated with. In case of a VFB Timing Blueprint this reference need not to be set, but in the derived VFB Timing the [VfbTiming](#page-237-0).[component](#page-238-1) shall be set properly. In addition, any reference to [PortPrototypeBlueprint](#page-75-0) shall be replaced by the corresponding reference to the

The following constraints apply to VFB Timing Blueprints and shall be considered when

**[constr\_2589] In VFB Timing Blueprint [TDEventVfbPort](#page-237-2) shall reference [Port-](#page-75-0)[PrototypeBlueprint](#page-75-0)** d In a VFB Timing Blueprint [TDEventVfbPort](#page-237-2) shall reference [PortPrototypeBlueprint](#page-75-0). In other words, a VFB Timing Description Event specified in a VFB Timing Blueprint shall always reference a Port Prototype Blueprint.

In this subsection an example for a VFB Timing Blueprint is given. It is based on contents of the AUTOSAR document "Explanation of Application Interfaces of the Power-

<span id="page-85-1"></span>**Figure 5.10: VFB Timing Blueprint Simple Example**

As sketched in Figure [5.10](#page-85-1) a VFB Timing Blueprint is specified. This blueprint consists of a timing description event called "tde\_Vdpr\_AccrPedlRat" that references the port prototype blueprint called "AccrPedlRat"; and also references the variable data prototype called "AccrPedlRat" of the port interface called "AccrPedlRat1". The latter is referenced by the mentioned port prototype blueprint, too. In addition, a timing constraint, specifically a periodic event triggering constraint, is imposed on the timing description event. In essence, this timing model specifies that the variable data prototype called "AccrPedlRat" shall be received at a rate given by the periodic event

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[PortPrototype](#page-224-0).

<span id="page-85-0"></span>**5.26.1 Example**

train Domain" [\[14\]](#page-8-13).

triggering constraint.

86 of 239

c*()*

<span id="page-85-2"></span>creating such blueprints.

The listing [5.6](#page-86-0) provides the corresponding contents of the ARXML file related to the example shown in Figure [5.10,](#page-85-1) but contains further timing description events and an additional age timing constraint imposed on the receiption of the specific variable data

**Listing 5.6: Example for VFB Timing Blueprint**

**<SHORT-NAME>vfbTiming\_AccrPedlRat</SHORT-NAME>**

**<SHORT-NAME>tde\_Vdps\_AccrPedlRat</SHORT-NAME>**

**<SHORT-NAME>tde\_Vdpr\_AccrPedlRat</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**>**/**AUTOSAR**/**AISpecification**/

**AccrPedlRat</DATA-ELEMENT-REF>**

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

— AUTOSAR CONFIDENTIAL —

**PROTOTYPE-BLUEPRINT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<PERIODIC-EVENT-TRIGGERING>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

87 of 239

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>VfbTimingBlueprint</SHORT-NAME>**

**<PORT-PROTOTYPE-BLUEPRINT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT"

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

<span id="page-86-0"></span>prototype.

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<VFB-TIMING>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**<TIMING-DESCRIPTIONS>**

**<EVENT-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **VfbTimingBlueprint**/**vfbTiming\_AccrPedlRat**/

**tde\_Vdp\_AccrPedlRat</EVENT-REF>**

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-NAME>ac\_AccrPedlRat</SHORT-NAME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**tde\_Vdpr\_AccrPedlRat</SCOPE-REF>**

**<SCOPE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **VfbTimingBlueprint**/**vfbTiming\_AccrPedlRat**/

Figure [5.11](#page-87-0) shows the VFB Timing Blueprint and the derived VFB Timing for a specific

**Figure 5.11: Deriving a VFB Timing Blueprint**

— AUTOSAR CONFIDENTIAL —

<span id="page-87-0"></span>Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<CSE-CODE>**0**</CSE-CODE>**

**<CSE-CODE>**0**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING>**

**<CSE-CODE>**0**</CSE-CODE>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<MAXIMUM>**

**</MAXIMUM>**

**</AGE-CONSTRAINT> </TIMING-REQUIREMENTS>**

**</VFB-TIMING>**

software component called "SW-C\_A".

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

88 of 239

**<AGE-CONSTRAINT>**

<span id="page-88-0"></span>**5.27 Blueprinting ClientServerInterfaceToBswModuleEntry-**

<span id="page-88-1"></span>**[TPS\_STDT\_00083] Blueprinting [ClientServerInterfaceToBswModuleEn](#page-200-2)[tryBlueprintMapping](#page-200-2)** d [ClientServerInterfaceToBswModuleEntry-](#page-200-2)

<span id="page-88-2"></span>**[TPS\_STDT\_00084] [ClientServerOperationBlueprintMapping](#page-89-0) predetermines the implementation of an [ClientServerOperation](#page-201-0)** d A [ClientServer-](#page-89-0)[OperationBlueprintMapping](#page-89-0) expresses the intended implementation of a [ClientServerOperation](#page-201-0) by a specific [BswModuleEntry](#page-198-0) under consideration of

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

the expected usage of [PortDefinedArgumentValue](#page-222-2)s. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

[BlueprintMapping](#page-200-2) can be blueprinted. c*[\(RS\\_STDT\\_00029\)](#page-15-9)*

**BlueprintMapping**

> Identifiable PortInterface:: ApplicationError + errorCode: Integer

ARElement AtpBlueprint AtpBlueprintable

Identifiable

«atpVariation» +argument 0..\* {ordered}

AutosarDataPrototype

PortInterface PortInterface:: ClientServerInterface

> AtpStructureElement Identifiable PortInterface:: ClientServerOperation

+possibleError

+possibleError 0..\*

0..\*

BswInterfaces::BswModuleEntry + bswEntryKind: BswEntryKindEnum [0..1]

PortInterface::ArgumentDataPrototype

+argument \* {ordered} «atpVariation»

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

+ swServiceImplPolicy: SwServiceImplPolicyEnum

ServiceProcessTask::SwServiceArg + direction: ArgumentDirectionEnum [0..1]

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+ executionContext: BswExecutionContext + functionPrototypeEmitter: NameToken [0..1]

+ callType: BswCallType

+ direction: ArgumentDirectionEnum

1

+operation 1..\* «atpVariation»

+ isReentrant: Boolean + isSynchronous: Boolean + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

+returnType 0..1

ARElement AtpBlueprint

+clientServerInterface

1

+clientServerOperation

+bswModuleEntry 1

ClientServerOperationBlueprintMapping

+operationMapping 1..\*

«atpVariation»

«atpMixed» BlockElements:: DocumentationBlock

+blueprintMappingGuide

**Figure 5.12: Client Server Operation Blueprint Mapping**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::ClientServerInterfaceToBswModuleEntryMapping *Note* This class describes a specific mapping between a ClientServerOperation in a ClientServerInterface

<span id="page-89-0"></span>5

— AUTOSAR CONFIDENTIAL —

0..1

+blueprintMappingGuide 0..1

ClientServerInterfaceToBswModuleEntryBlueprintMapping

AbstractImplementationDataType

ImplementationDataTypes:: ImplementationDataType + dynamicArraySizeProfile: String [0..1] + isStructWithOptionalElement: Boolean [0..1] + typeEmitter: NameToken [0..1]

*Class* **ClientServerOperationBlueprintMapping**

blueprint and a BswModuleEntry blueprint.

*Attribute Type Mul. Kind Note*

+valueType 1

PortDefinedArgumentBlueprint

0..\* {ordered}

+portDefinedArgumentBlueprint

*Base ARObject*

90 of 239

«atpVariation»

4

**Table 5.6: ClientServerOperationBlueprintMapping**

The [ClientServerOperationBlueprintMapping](#page-89-0) can be used to ensure and/or track the compatibility of [BswModuleEntry](#page-198-0)s which are supposed to implement [ClientServerOperation](#page-201-0)s. It can already be defined in an early phase of the methodology when interfaces are defined. Thereby the [ClientServerOpera](#page-89-0)[tionBlueprintMapping](#page-89-0) can already be defined without all implementation details of the later required [SwComponentType](#page-232-0), [SwcInternalBehavior](#page-233-0), [BswMod-](#page-195-0)

Please note that the [ClientServerInterfaceToBswModuleEntry-](#page-200-2)[BlueprintMapping](#page-200-2) has no direct impact to the later generated RTE. The setup of the RTE is solely determined by the derived objects of [ClientServerOperation](#page-201-0), [BswModuleEntry](#page-198-0) and the completed software component descriptions and basic

Such a mapping enables the formal check whether the number of arguments and the data types of arguments of the operation + additional [PortDefinedArgument-](#page-222-2)

**[constr\_2597] [ClientServerOperationBlueprintMapping](#page-89-0) constraints number of arguments** d The number of arguments of the [BswModuleEntry](#page-198-0) referenced by a [bswModuleEntry](#page-90-2) shall be identical to the number of portDefinedArgumentBlueprints of the owning [ClientServerInterfaceToBswModuleEntry-](#page-200-2)[BlueprintMapping](#page-200-2) plus the number of [ArgumentDataPrototype](#page-191-2)s aggregated in

<span id="page-90-5"></span>**[constr\_2598] [ClientServerOperationBlueprintMapping](#page-89-0) constraints the types of arguments** d The arguments in the ordered lists [bswModuleEntry](#page-90-2) and the matching arguments in the set union of the ordered lists [portDefinedArgument-](#page-201-1)[Blueprint](#page-201-1) plus [clientServerOperation](#page-90-3) shall result in the identical C data type

<span id="page-90-1"></span>**[TPS\_STDT\_00012] Defining Keywords** d The meta-class [KeywordSet](#page-91-1) can be used to define sets of [Keyword](#page-92-1)s. The purpose of a [Keyword](#page-92-1) is to contribute parts of names for AUTOSAR model elements. c*[\(RS\\_STDT\\_00005,](#page-13-10) [RS\\_STDT\\_00008,](#page-13-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[uleDescription](#page-195-0), [BswInternalBehavior](#page-193-0) and [SwcBswMapping](#page-233-1).

[DocumentationBlock](#page-206-0) 0..1 aggr This attribute offers the possibility to provide additional

[BswModuleEntry](#page-198-0) 1 ref The referenced BswModuleEntry represents the Bsw

[ClientServerOperation](#page-201-0) 1 ref The referenced ClientServerOperation represents the

information with respect to the mapping.

ModuleEntry the mapping is dedicated to.

client server operation the mapping is dedicated to.

*Class* **ClientServerOperationBlueprintMapping**

software module descriptions respectively.

<span id="page-90-4"></span>[Value](#page-222-2)s matches the signature of the [BswModuleEntry](#page-198-0).

the role argument of the [clientServerOperation](#page-90-3) c*()*

blueprint MappingGuide

<span id="page-90-2"></span>bswModule Entry

<span id="page-90-3"></span>clientServer Operation

definitions. c*()*

<span id="page-90-0"></span>**6 Keywords**

*[RS\\_STDT\\_00042\)](#page-15-7)*

Identifiable

Keyword + abbrName: NameToken + classification: NameToken [0..\*]

Keywords are referenced to be part of name pattern as specified in Chapter [4.4.1.](#page-56-1)

the [abbrName](#page-92-2) "Cmft" and "Mngt".

comfortable or convenient".

c*[\(RS\\_STDT\\_00005,](#page-13-10) [RS\\_STDT\\_00042\)](#page-15-7)*

*Class* **KeywordSet**

92 of 239

additional explanations or examples.

*Package* M2::AUTOSARTemplates::StandardizationTemplate::Keyword

<span id="page-91-1"></span>**Tags:** atp.recommendedPackage=KeywordSets

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

*Note* This meta–class represents the ability to collect a set of predefined keywords.

as follows.

ARElement AtpBlueprint AtpBlueprintable KeywordSet

contributed name part is taken from [abbrName](#page-92-2).

technical term. In the example above it would be "Comfort".

As an example, the [shortName](#page-225-0) "CmftMngt" is composed out of two [Keyword](#page-92-1)s with

+keyword 0..\*

**Figure 6.1: Keyword and KeywordSet**

<span id="page-91-0"></span>**[TPS\_STDT\_00069] Attributes of Keyword** d The meta-class [Keyword](#page-92-1) is derived from [Identifiable](#page-215-0). The attributes of [Identifiable](#page-215-0) shall be applied for [Keyword](#page-92-1)

**[shortName](#page-225-0)** represents the unique name of the keyword. In the example above it

**[longName](#page-220-1)** represents the long form of the keyword, typically its an unabbreviated

**[desc](#page-216-2)** represents the definition of the keyword in terms of a verbal description allow-

**[introduction](#page-216-0)** represents a verbal description of a use case. This can be used for

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

**Table 6.1: KeywordSet**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

keyword [Keyword](#page-92-1) \* aggr This is one particular keyword in the keyword set.

ing to identify whether the keyword applies for a specific case. In the example above the description would be "This keyword is used to express something as

would be "Cmft". Note that this is used only for identifying the keyword. The

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token. E.g. it

Keyword such as MEAN, ACTION, CONDITION, INDEX,

AUTOSAR naming conventions.

may consist of digits only.

PREPOSITION

*Class* **Keyword**

Preposition .

**<AR-PACKAGES> <AR-PACKAGE>**

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

**<SHORT-NAME>AUTOSAR</SHORT-NAME>**

**<KEYWORD-SET>**

**<KEYWORDS> <KEYWORD>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**<SHORT-NAME>AISpecification</SHORT-NAME>**

**<SHORT-NAME>KeywordSets</SHORT-NAME>**

**<SHORT-NAME>KeywordList</SHORT-NAME>**

**<SHORT-NAME>Cmft</SHORT-NAME>**

**<L-4 L=**"EN"**>Comfort</L-4>**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

/r4.0 AUTOSAR\_4-1-3.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<AR-PACKAGES> <AR-PACKAGE>**

<span id="page-92-4"></span>seen in [\[3\]](#page-8-2).

93 of 239

*Package* M2::AUTOSARTemplates::StandardizationTemplate::Keyword

keywords is not limited to particular names. *Base ARObject*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1) Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to predefine keywords which may subsequently be used to

<span id="page-92-2"></span>abbrName NameToken 1 attr This attribute specifies an abbreviated name of a

<span id="page-92-3"></span>classification NameToken \* attr This attribute allows to attach classification to the

**Table 6.2: Keyword**

<span id="page-92-0"></span>**[TPS\_STDT\_00070] Classification of Keywords** d The attribute [classification](#page-92-3) depends on the applied naming convention. c*[\(RS\\_STDT\\_00005,](#page-13-10) [RS\\_STDT\\_00042\)](#page-15-7)*

For example, the values could be according to table 2 of [\[15\]](#page-8-14) such as Action-PhysicalType, Condition-Qualifier, Index, Mean-Environment-Device,

Listing [6.1](#page-92-4) illustrates an example how to use [Keyword](#page-92-1). More elaborate usage can be

**Listing 6.1: example for keywords**

**<AUTOSAR xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance" **xmlns=**"http: //autosar.org/schema/r4.0" **xsi:schemaLocation=**"http://autosar.org/schema

<span id="page-92-1"></span>construct names following a given naming convention, e.g. the AUTOSAR naming conventions. Note that such names is not only shortName. It could be symbol, or even longName. Application of

.

**<L-2 L=**"EN"**>comfort**. **this keyword is used to**

**L-2>**

**<CLASSIFICATIONS>**

**</CLASSIFICATIONS>**

**>**

**<ABBR-NAME>Cmft</ABBR-NAME>**

<span id="page-93-0"></span>**[TPS\_STDT\_00068] Expressing "stem"-Relation of Keywords** d There are keywords which basically stem from the same root. This relationship is expressed by an [Collection](#page-201-2) where the [elementRole](#page-202-1) is named DECLINATION\_OF. The root is denoted [sourceElement](#page-202-2). The declinations are denoted in [element](#page-202-3). The root is not a declination of itself, and therefore is not mentioned as an [element](#page-202-3) again. c

As an example for [\[TPS\\_STDT\\_00068\]](#page-93-0) the keywords Drvr, Drvg stem from Drv[1](#page-93-1)

**Listing 6.2: Example for Stem Relation of Keywords**

**<ELEMENT-REF BASE=**"KW" **DEST=**"KEYWORD"**>KeywordList**/**Drvr</ELEMENT-REF> <ELEMENT-REF BASE=**"KW" **DEST=**"KEYWORD"**>KeywordList**/**Drvg</ELEMENT-REF>**

**<SOURCE-ELEMENT-REF BASE=**"KW" **DEST=**"KEYWORD"**>KeywordList**/**Drv</SOURCE-**

<span id="page-93-1"></span><sup>1</sup>Note that Drv is not an [element](#page-202-3) of this [Collection](#page-201-2) since it is not a declination of itself.

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**</DESC>**

**</KEYWORD> </KEYWORDS> </KEYWORD-SET>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

*[\(RS\\_STDT\\_00005,](#page-13-10) [RS\\_STDT\\_00042\)](#page-15-7)*

**<CATEGORY>RELATION</CATEGORY>**

<span id="page-93-2"></span>This is delivered according to the example in Listing [6.2](#page-93-2)

**<SHORT-NAME>Drv\_declinations</SHORT-NAME>**

**<ELEMENT-ROLE>DECLINATION\_OF</ELEMENT-ROLE>**

**</AUTOSAR>**

**<COLLECTION>**

**<ELEMENT-REFS>**

**</ELEMENT-REFS>**

**</COLLECTION>**

94 of 239

**<SOURCE-ELEMENT-REFS>**

**ELEMENT-REF> </SOURCE-ELEMENT-REFS>** **express something as comfortable or convenient</**

**<CLASSIFICATION>Condition**-**Qualifier</CLASSIFICATION**

BSW Types

<span id="page-94-0"></span>**7 Deriving from AUTOSAR-provided Blueprints**

structure specified in [TPS\_GST\_00080].

BSW Standard Package

For example the Platformtypes [\[16\]](#page-8-15) blueprinted in

/AUTOSAR\_Platform/ImplementationDatatypes/uint8

/AUTOSAR/Platform/ImplementationDatatypes\_Blueprint/uint8

shall be implemented in (and therefore safely be accessible through)

*[RS\\_STDT\\_00030\)](#page-15-10)*

95 of 239

Model elements provided by AUTOSAR are mainly provided as blueprints. This holds true in particular for the Application Interfaces [\[12\]](#page-8-11) but also for the Software Specifications of the BSW layer. These AUTOSAR delivered model elements follow the package

Figure [7.1](#page-94-2) illustrates the methodology to define data types for BSW module. The BSW Standard Package contains blueprints. In the above scenario, [\[TPS\\_STDT\\_00067\]](#page-94-1) shall be followed but of course also holds true for the data types of other modules.

Basic Software Designer Basic Software Module Developer

«performs»

<span id="page-94-2"></span>Define BSW Types

**Figure 7.1: Define Bsw Types**

<span id="page-94-1"></span>**[TPS\_STDT\_00067] Standardized Path for Standardized Elements** d Objects derived from standardized blueprints, shall follow a package path as specified in [TPS\_GST\_00083]. That is, providers of Software components can rely that all AUTOSAR defined model elements can be accessed through a predicable path. c*[\(RS\\_STDT\\_00001,](#page-13-3) [RS\\_STDT\\_00002,](#page-13-4) [RS\\_STDT\\_00014,](#page-14-0) [RS\\_STDT\\_00028,](#page-14-13)*

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

0..1 «input» «inoutput»

1

«performs»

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

<span id="page-95-3"></span>**Figure 8.1: Overview of Description of Data Exchange Point**

Profiles of Data Exchange Points intend to improve the interoperability between tools by describing which data is expected for a given activity or task in the

— AUTOSAR CONFIDENTIAL —

<span id="page-95-2"></span>**[TPS\_STDT\_00100] Motivation of Description of Data Exchange Points** d

methodology. c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)* (see figure [8.1\)](#page-95-3)

*AtpPrototype Identifiable*

+ containerIPduHeaderByteOrder :ByteOrderEnum [0..1] + ecuExtractVersion :RevisionLabelString [0..1] + pncVectorLength :PositiveInteger [0..1] + pncVectorOffset :PositiveInteger [0..1] + systemVersion :RevisionLabelString

*FibexElement*

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

<span id="page-95-0"></span>**8 Description of Data Exchange Points**

<span id="page-95-1"></span>**8.1 Overview**

96 of 239

Profile of Data Exchange Point

> Profile of Data Exchange Point (Consuming Tool)

Producing Tool Consuming Tool

<span id="page-96-2"></span>**Figure 8.2: Documentation and Analysis of Data Interface of Tools**

<span id="page-96-0"></span>**[TPS\_STDT\_00115] Analysis of Tool Compatibility** d Profile of Data Exchange Points enable structured documentation of the subset of the AUTOSAR

In other words: the profile describes the data interface of the tool. The availability of profiles enables initial checks of compatibility of tools before actual AUTOSAR models are available (e.g. due to IP issues, new features that are not yet implemented, ...). Commonalities usually show low risk of interoperability issues. Differences or unde-

The formalized description of Data Exchange Points additionally enables tool support for finding locations with high risk of interoperability issues. However, the interpretation of the results requires engineering know how and interaction between tool vendors and

<span id="page-96-1"></span>**[TPS\_STDT\_00116] Limitation of Analysis of Profile of Data Exchange**

The analysis of the compatibility of two or more Profile of Data Exchange Points has the goal to identify potential interoperability issues. The analysis of profiles can help identifying some issues. However, the analysis cannot guarantee the absence of interoperability issues. This analysis does not replace other interoperability check mechanisms such as the creation and processing of example AUTOSAR models that make use of the intended features (reference models). c*[\(RS\\_STDT\\_00117,](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

standard that is supported or explicitly not supported by a tool.

fined information show potential high risk of interoperability issues.

users. c*[\(RS\\_STDT\\_00117,](#page-17-0) [RS\\_STDT\\_00118\)](#page-18-0)* (see figure [8.2\)](#page-96-2)

**Points** d

97 of 239

*[RS\\_STDT\\_00118\)](#page-18-0)*

**Analyze Compatibility**

Profile of Data Exchange Point (Producing Tool)

Profile of Data Exchange Point (Consuming Tool)

**Create Agreed Profile of Data Exchange Point**

<span id="page-97-1"></span>Agreed Profile of Data Exchange Point

**Figure 8.3: Creation of an agreed Profile of Data Exchange Point**

The result of the analysis and negotiation of Profile of Data Exchange Points can be documented as an Agreed Profile of Data Exchange Point. Usage

• Validation of the AUTOSAR models that are created by the producing tool with respect to compliance with the agreed contract. This validation can, for instance, be used as a quality gate before the actual AUTOSAR model is passed to the

• A Profile of Data Exchange Point can be used as a specification for intended future functionality. Tool vendors can analyze the Agreed Profile for

Data Exchange in order to identify features that are not yet implemented.

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-97-0"></span>**[TPS\_STDT\_00117] Agreed Profile of Data Exchange Point** d

consuming tool.

98 of 239

c*[\(RS\\_STDT\\_00121\)](#page-18-1)* (see figure [8.3\)](#page-97-1)

scenarios for the Agreed Profile for Data Exchange include:

Profile of Data Exchange Point (Producing Tool)

Validate Compliance of AUTOSAR Model against Profile for Data Exchange Point

Producing Tool Consuming Tool

.ARXML

Agreed Profile of Data Exchange Point

<span id="page-98-3"></span>**[TPS\_STDT\_00118] Compliance with Profile of Data Exchange Point** d

**Point**

*[\(RS\\_STDT\\_00121\)](#page-18-1)* (see figure [8.4\)](#page-98-4)

<span id="page-98-0"></span>**8.2 General Patterns**

99 of 239

<span id="page-98-1"></span>**8.2.1 Top Level Data Structure**

<span id="page-98-4"></span>**Figure 8.4: Validation of Compliance of AUTOSAR Models with Profile of Data Exchange**

A Profile of Data Exchange Point can tailor the AUTOSAR Data Format for a specific Data Exchange Point. This tailoring of Data Format Elements (Meta-Classes, Attributes, Constraints, Sdg usage) specifies a subset of the meta model that is relevant for this specific Data Exchange Point and defines which AUTOSAR and custom validation rules have to be evaluated. An AUTOSAR Model complies with a Profile of Data Exchange Point if all validation rules evaluate to true. c

Note: The following patterns, meta classes and attributes focus on the description of self-contained Profile of Data Exchange Points. Support for authoring of profiles such as the composition of a profile out of profile assets is not yet covered.

<span id="page-98-2"></span>**[TPS\_STDT\_00120] Purpose of [DataExchangePoint](#page-100-0)** d For a given Data Ex-

• The [Baseline](#page-101-0) of the AUTOSAR standard that is referenced by the profile

• Short description of the data exchange point using [longName](#page-220-1), [desc](#page-216-2) and [in-](#page-216-0)

• High-Level specification of the data exchange point by selection of the relevant

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

change Point the [DataExchangePoint](#page-100-0) specifies the following aspects:

[troduction](#page-216-0) (inherited from [Identifiable](#page-215-0)).

parts of the AUTOSAR Specifications.

> ARElement Documentation

> > ARElement SdgDef

«enumeration» DataExchangePointKind

 producer consumer agreed

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+customSpecification

+customSdgDef 0..\*

0..\*

• Detailed tailoring of the AUTOSAR Data Format (Meta-Classes, Attributes,

The aspects that are described by the [DataExchangePoint](#page-100-0) are located on the Meta Level (M2 as described in [\[7\]](#page-8-6) and [\[17\]](#page-8-16)). On this level we can find the AUTOSAR Meta Model and the AUTOSAR XML Schema. Although a Profile of Data Exchange Point specifies information on M2 level we reuse the approach for the specification of the Profile of Data Exchange Point language that is already used by the AUTOSAR Template specifications. Using this approach, we can store a Profile of Data Exchange Point in a .arxml file and we can reuse existing meta classes such

SpecificationScope

+ standardRevision: String [0..\*]

Baseline

DataFormatTailoring

**Figure 8.5: Overview of Data Exchange Point**

<span id="page-99-0"></span>**[TPS\_STDT\_00121] High-level Overview Description of [DataExchangePoint](#page-100-0)** d The high-level overview description is provided by means of its attributes [longName](#page-220-1),

<span id="page-99-1"></span>**[TPS\_STDT\_00122] Purpose of [Baseline](#page-101-0)** d [Baseline](#page-101-0) specifies a baseline of the AUTOSAR standard that is used as a reference for all references to AUTOSAR Specification Elements in this [DataExchangePoint](#page-100-0). The baseline is specified by listing the AUTOSAR standards and their revisions. Custom defined functionality and deviations are described using the [Documentation](#page-206-2) M1 Documentation capabilities. c

**[TPS\_STDT\_00211] Specification of the AUTOSAR Standards that are part of the [Baseline](#page-101-0)** d AUTOSAR is modularised into several standards. A combination of those AUTOSAR standards in a specific version is identified by specifying the [standard-](#page-101-1)

— AUTOSAR CONFIDENTIAL —

Constraints, Special Data Group Definitions).

as [ARPackage](#page-187-1), [Documentation](#page-206-2), [Identifiable](#page-215-0), etc.

+referencedBaseline

1

+specificationScope

+dataFormatTailoring

0..1

0..1

[desc](#page-216-2) and [introduction](#page-216-0). c*[\(RS\\_STDT\\_00101,](#page-15-13) [RS\\_STDT\\_00104\)](#page-16-2)*

[Revision](#page-101-1) of each included standard. c*[\(RS\\_STDT\\_00105\)](#page-16-3)*

ARElement

DataExchangePoint + kind: DataExchangePointKind

c*[\(RS\\_STDT\\_00101\)](#page-15-13)*

<span id="page-99-2"></span>*[\(RS\\_STDT\\_00105\)](#page-16-3)*

100 of 239

For details see sections [8.3](#page-116-0) and [8.4.](#page-119-0)

Note: the identifiers of the standards that have an impact on the XML schema are referenced in section "Covered Standards:" of the readme.txt that is part the

The [standardRevision](#page-101-1) may only contain a single revision per AUTOSAR standard. E.g. it is allowed to combine the AUTOSAR standards "Foundation" in revision 1.0.0 with the "Classic Platform" in revision 4.3.0. However, it is not allowed to reference the

*Note* The Data Exchange Point describes the relationship between a work product and its intended use in the

• agreed profile between partner A and partner B in project xyz

*Base [ARElement](#page-187-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Packageable](#page-222-0)*

[DataFormatTailoring](#page-205-2) 0..1 aggr tailoring to the Autosar Exchange Data Format

The subset and tailoring of the templates specifications (Meta-Classes, Attributes, Sdgs, Constraints, SpecItems)

**Tags:** xml.sequenceOffset=40

• an agreed profile

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=30

[Baseline](#page-101-0) 1 aggr The baseline of the AUTOSAR standard that is used as a

[SpecificationScope](#page-117-1) 0..1 aggr The speficication of the relevant subset of Autosar

**Table 8.1: DataExchangePoint**

— AUTOSAR CONFIDENTIAL —

1 attr Specifies the kind of this DataExchangePoint. It provides information if this DataExchangePoint represents • the output of a tool that produce data, • the input of a tool that consumes data or

reference within this Data Exchange Point.

standardized and custom specifications.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

An informal description is provided by the 'desc' and 'introduction' attributes of the DataExchangePoint. The informal description SHOULD include the subject that is described by this data exchange point.

revisions 4.2.2 and 4.3.0 of the "Classic Platform" in the same [Baseline](#page-101-0). c*()*

MMOD\_XMLSchema\_230.

*Class* **DataExchangePoint**

E.g.

kind [DataExchangePoint](#page-101-2) [Kind](#page-101-2)

dataFormat Tailoring

referenced Baseline

specification Scope

101 of 239

*[Element](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

[standardRevision](#page-101-1)[0]="FO 1.4.0", [standardRevision](#page-101-1)[1]="CP 4.4.0", [standardRevision](#page-101-1)[2]="AP 18-10"

<span id="page-100-1"></span>**[constr\_2609] Single revision per AUTOSAR standard** d

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint

• producible data of tool A, version x • consumable data of tool B, version y

<span id="page-100-0"></span>methodology with a tailoring of the AUTOSAR templates.

**Tags:** atp.recommendedPackage=DataExchangePoints

E.g.:

*Class* **Baseline**

*Base ARObject*

*Enumeration* **DataExchangePointKind**

*Literal Description*

**<AR-PACKAGE>**

**<ELEMENTS>**

**<DATA-EXCHANGE-POINT>**

**CAN</L-4>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

102 of 239

*Note* Specifies the kind of a DataExchangePoint.

during data exchange

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

**<SHORT-NAME>DataExchangePoints</SHORT-NAME>**

custom Specification

<span id="page-101-1"></span>standard Revision

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint

and deviations to the standard can be provided as well.

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint

consumer the data exchange point description represents the input of a consuming tool.

producer the data exchange point description represents the output of a producing tool.

**<SHORT-NAME>ECU\_System\_Description</SHORT-NAME>**

<span id="page-101-4"></span>are part of this specification baseline.

*Attribute Type Mul. Kind Note*

*Note* Specification of the baseline of the AUTOSAR standard this Data Exchange Point relates to. The

customSdgDef [SdgDef](#page-229-0) \* ref Reference to custom SdgDefs that extend the data format

<span id="page-101-2"></span>**Table 8.2: Baseline**

agreed the data exchange point description represents the agreed data exchange point that should be used

**Table 8.3: DataExchangePointKind**

**Listing 8.1: Example of Top Level Structure**

— AUTOSAR CONFIDENTIAL —

**<L-4 L=**"EN"**>ECU System Description for Configuration of ComStack for Unsegmented Unmultiplexed Signal**-**Based Communication on**

**<L-2 L=**"EN"**>This profile describes the data that is exchanged in the deliverable** "ECU System Description" **and focuses on data**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-101-0"></span>baseline is specified by listing the AUTOSAR products and their revisions. Custom defined functionality

All references to specification elements in this Data Exchange Point refer to specification elements that

<span id="page-101-3"></span>[Documentation](#page-206-2) \* ref Reference tof custom specifications that extend this baseline,

String \* attr Specifies a combination of revisions of AUTOSAR

of this baseline,

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

standards that are used as the specification baseline of this Data Exchange Point. All standard specification elements that are referenced by this Profile of Data Exchange Point have to be part of specifications that belong to the defined AUTOSAR standards.

**that is required for configuring the behavior of the ECU on the CAN network with respect to unsegmented signal**-**based communication**. **The profile shows the supported input of**

**<L-1 L=**"EN"**>Consumer**, **Tool: FancyCanStackConfigurator version**

**<CUSTOM-SPECIFICATION-REF DEST=**"DOCUMENTATION"**>**/**VendorName**/

**DataExchangePoints**/**CustomExtensions</CUSTOM-SPECIFICATION-**

**<L-1 L=**"EN"**>Description of the change request</L-1>**

**FancyCanStackConfigurator version** 1.2.2**</L-2>**

1.2.2, **invoked using** "fancy -buildCar"**</L-1>**

**<STANDARD-REVISION>CP R4**.3.0**</STANDARD-REVISION> <STANDARD-REVISION>FO R1**.0.0**</STANDARD-REVISION>**

**</DESC>**

**<P>**

**</P>**

**<INTRODUCTION>**

**</INTRODUCTION>**

**<KIND>CONSUMER</KIND> <REFERENCED-BASELINE> <STANDARD-REVISIONS>**

**</STANDARD-REVISIONS>**

**REF>**

**<!-- -->**

**<!-- -->**

**<DOCUMENTATION>**

**<CHAPTER>**

**</REFERENCED-BASELINE> <SPECIFICATION-SCOPE>**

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

103 of 239

**</DATA-EXCHANGE-POINT>**

**<CUSTOM-SPECIFICATION-REFS>**

**</CUSTOM-SPECIFICATION-REFS>**

**<SHORT-NAME>CustomExtensions</SHORT-NAME>**

**<SHORT-NAME>Example\_RFC12345</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<SHORT-NAME>RFCs</SHORT-NAME>**

<span id="page-103-0"></span>**8.2.2 Referencing Standardized Specification Elements**

Referrable + shortName: Identifier

-

 --

-

 

 -

 
 --

-

 -

  

 -

 

 

-

-

**Figure 8.6: Referencing Specification Elements**

<span id="page-103-1"></span>**[TPS\_STDT\_00102] Referencing AUTOSAR Specification Elements via short-Name** d If the name of the AUTOSAR Specification Element follows the rules of [shortName](#page-225-0)s (see [Identifier](#page-57-1)), then [SpecElementReference](#page-104-2).[short-](#page-225-0)[Name](#page-225-0) shall describe the name of the referenced AUTOSAR Specification Element. c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103,](#page-16-1) [RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00108,](#page-17-1)*

**[TPS\_STDT\_00103] Referencing AUTOSAR Specification Elements via alternativeName** d If the name of the AUTOSAR Specification Element does not follow the rules of [shortName](#page-225-0)s (see [Identifier](#page-57-1)), then [alternativeName](#page-104-3) shall describe the name of the referenced AUTOSAR Specification Element. The [shortName](#page-225-0)

• replace all characters, that are not allowed by the shortName rules (see [Iden-](#page-57-1)

• If the shortName is longer than 128 characters, then the following algorithm ap-

1. get the first 121 characters. This leaves room for a separator and a CRC

3. append a CRC16 checksum in hex format (uppercase) of the original name.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

For more information about the CRC16 algorithm see [\[18\]](#page-9-0).

c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103,](#page-16-1) [RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00108,](#page-17-1)*

— AUTOSAR CONFIDENTIAL —

shall contain a simplified name that is created using the following rules:

  - - 

-

 

 

 - 

  - 

 

SpecElementReference + alternativeName: String [0..1]

<span id="page-103-2"></span>*[RS\\_STDT\\_00109\)](#page-17-2)*

plies:

<span id="page-103-3"></span>*[RS\\_STDT\\_00109\)](#page-17-2)*

104 of 239

[tifier](#page-57-1)) by '\_' (underline)

number.

2. append "\_0x"

Identifiable + category: CategoryString [0..1] + uuid: String [0..1]

MultilanguageReferrable

**[constr\_2610] No alternativeName if matching via shortName** d The [alterna](#page-104-3)[tiveName](#page-104-3) shall not be set if the referenced AUTOSAR Specification Element matches

<span id="page-104-5"></span>**[constr\_2611] Referenced AUTOSAR Specification Elements shall be part of the AUTOSAR Specification Baseline** d If the [SpecElementReference](#page-104-2) references an AUTOSAR specification element then the [shortName](#page-225-0) or [alternativeName](#page-104-3) shall match the name of the AUTOSAR specification element in a specification that is part

<span id="page-104-2"></span>String 0..1 attr Alternative name of a specification element if its name

**Table 8.4: SpecElementReference**

<span id="page-104-1"></span>**[TPS\_STDT\_00104] Referencing Custom Specification Elements** d If it is required to define custom specification elements that go beyond the AUTOSAR standardized specification elements, then the Description of Data Exchange Points allows the referencing of those descriptions via AUTOSAR [shortName](#page-225-0) path based references. If a reference to a custom Specification Element is defined, then this reference is used for identification of the Specification element. No matching of AUTOSAR defined Specification Elements via [alternativeName](#page-104-3) or [shortName](#page-225-0) applies. c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103,](#page-16-1) [RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00108,](#page-17-1)*

**[constr\_2608] Custom extensions shall be part of the [Documentation](#page-206-2) that is referenced by the [Baseline](#page-101-0)** d If a [SpecElementReference](#page-104-2) references a custom defined specification element, then this specification element shall be part of a [Docu-](#page-206-2)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[mentation](#page-206-2) that is referenced by the [Baseline](#page-101-0) of this Profile. c*()*

contains spaces.

doesn't fit into the shortName. E.g. because the name

of the revision of the standard that is specified in [Baseline](#page-101-0). c*()*

*Note* This is a reference to a specification element in the Autosar standard.

*Base ARObject*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1) Subclasses [DataFormatElementReference](#page-113-3)*, *[SpecElementScope](#page-106-2) Attribute Type Mul. Kind Note*

<span id="page-104-0"></span>**8.2.3 Referencing Custom Specification Elements**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::CommonPatterns

the rules of [Identifier](#page-57-1). c*()*

See also example [A.1.](#page-155-2)

<span id="page-104-3"></span>alternative Name

<span id="page-104-4"></span>*[RS\\_STDT\\_00109\)](#page-17-2)*

105 of 239

*Class SpecElementReference* (abstract)

> Identifiable SdgElementWithGid

> > Identifiable Paginateable Traceable

> > > Identifiable Paginateable

StructuredReq + appliesTo: standardNameEnum [0..\*]

+ date: DateTime + importance: String + issuedBy: String + type: String

Identifiable Paginateable TraceableText

+customDocumentElement

0..\*

SdgClass

+ extendsMetaClass: MetaClassName [0..1]

TraceableText

SpecElementScope DocumentElementScope

MultilanguageReferrable Traceable

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+sdgConstraint 0..\*

+constraint 0..1

+documentElementScope

**Figure 8.7: Referencing Custom Defined Constraints and Special Data Groups**

+customDocumentation 0..1 0..1

**Figure 8.8: Referencing elements in custom specifications**

— AUTOSAR CONFIDENTIAL —

SpecificationDocumentScope

ARElement Documentation

+sdgClass 0..1

+ caption: Boolean [0..1]

DataFormatElementScope RestrictionWithSeverity

DataFormatElementScope RestrictionWithSeverity

SdgTailoring

ConstraintTailoring

SpecificationScope SpecElementScope

0..\*

+specificationDocumentScope

See also example [A.1.](#page-155-2)

MultiLanguageOverviewParagraph

+desc 0..1

+introduction 0..1

**Figure 8.9: Scoping of Specification Elements**

<span id="page-106-1"></span>**[TPS\_STDT\_00124] Purpose of [SpecElementScope](#page-106-2)** d For all AUTOSAR specification elements and custom functionality a Data Exchange Point describes if a referenced specification element is relevant for the Data Exchange Point. If [inScope](#page-106-3)==true, then the specification element is relevant. (e.g. a requirement needs to be fullfilled, a constraint is enabled, an attribute shall exist, ...). If [inScope](#page-106-3)==false, then the specification element is not relevant. (e.g. a requirement does not apply, a constraint is disabled, it is not relevant if an attribute exists, ...) c*[\(RS\\_STDT\\_00103,](#page-16-1) [RS\\_STDT\\_00106,](#page-16-4)*

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::CommonPatterns

*Base ARObject*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*, *[SpecElementReference](#page-104-2) Subclasses [DataFormatElementScope](#page-113-4)*, [DocumentElementScope,](#page-118-1) [SpecificationDocumentScope](#page-118-2)

*Note* This class defines if a specification element is relevant within the context of this data exchange point.

<span id="page-106-3"></span>inScope Boolean 0..1 attr indicates, if a specification element is relevant for this

<span id="page-106-2"></span>**Table 8.5: SpecElementScope**

— AUTOSAR CONFIDENTIAL —

data exchange point. It is relevant if inScope==true.

It is not relevant or don't care if inScope=false.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

«atpMixed» DocumentationBlock

<span id="page-106-0"></span>**8.2.4 Scoping of Specification Elements**

SpecElementScope

SpecElementReference + alternativeName: String [0..1]

MultilanguageReferrable Identifiable + category: CategoryString [0..1] + uuid: String [0..1]

+ inScope: Boolean [0..1]

*[RS\\_STDT\\_00108,](#page-17-1) [RS\\_STDT\\_00109\)](#page-17-2)*

*Class SpecElementScope* (abstract)

107 of 239

*Attribute Type Mul. Kind Note*

«enumeration» SeverityEnum

RestrictionWithSeverity + severity: SeverityEnum

> «enumeration» FullBindingTimeEnum blueprintDerivationTime systemDesignTime codeGenerationTime preCompileTime linkTime postBuild

«primitive» Limit + intervalType: IntervalTypeEnum [0..1]

«enumerati... IntervalTypeEnum

Attributes + closed + open

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

 info warning error

0..\*

**Figure 8.10: Tailoring of Data Format Elements**

VariationRestrictionWithSeverity

AbstractVariationRestriction + validBindingTime: FullBindingTimeEnum [0..\*]

AbstractMultiplicityRestriction + lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

MultiplicityRestrictionWithSeverity

AbstractValueRestriction

+ maxLength: PositiveInteger [0..1]

+ minLength: PositiveInteger [0..1] + pattern: RegularExpression [0..1]

+ max: Limit [0..1]

+ min: Limit [0..1]

ValueRestrictionWithSeverity

UnresolvedReferenceRestrictionWithSeverity

DataFormatElementScope SdgTailoring

DataFormatElementScope ConstraintTailoring

**Figure 8.11: Restrictions with Severity**

<span id="page-107-1"></span>**[TPS\_STDT\_00126] Definition: Data Format Elements** d Data Format Elements are Meta-Classes, Meta-Attributes, Constraints and Special Data

— AUTOSAR CONFIDENTIAL —

<span id="page-107-0"></span>**8.2.5 Tailoring of Data Format Elements**

SpecElementScope

DataFormatElementReference

SpecElementReference + alternativeName: String [0..1]

Identifiable

DataFormatElementScope +restriction

+ variation: Boolean [0..1]

+ inScope: Boolean [0..1]

RestrictionWithSeverity + severity: SeverityEnum

> «enumerati... SeverityEnum info warning error

Group Definitions that have direct impact on the AUTOSAR data exchange for-

<span id="page-108-1"></span>**[TPS\_STDT\_00186] Scope and Restrictions of Data Format Elements** d A [DataFormatElementScope](#page-113-4) defines if a Data Format Element is relevant for the Data Exchange Point. If [inScope](#page-106-3) == true then restrictions with severity specify

<span id="page-108-3"></span>**[TPS\_STDT\_00172] Purpose of [RestrictionWithSeverity](#page-108-6)** d A [Restriction-](#page-108-6)[WithSeverity](#page-108-6) defines constraints on the model. The severity describes the severity

<span id="page-108-2"></span>**[TPS\_STDT\_00173] Purpose of [ValueRestrictionWithSeverity](#page-109-0)** d A [ValueR](#page-109-0)[estrictionWithSeverity](#page-109-0) defines constraints on the value of a simple attribute

<span id="page-108-0"></span>**[TPS\_STDT\_00174] Purpose of [MultiplicityRestrictionWithSeverity](#page-109-1)** d A [MultiplicityRestrictionWithSeverity](#page-109-1) specifies the valid number of occurrences of an element in the current context. c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00110\)](#page-17-5)*

<span id="page-108-4"></span>**[TPS\_STDT\_00175] Purpose of [VariationRestrictionWithSeverity](#page-110-0)** d A [VariationRestrictionWithSeverity](#page-110-0) specifies constraints on the usage of vari-

<span id="page-108-5"></span>**[TPS\_STDT\_00176] Context specific Tailoring** d The tailoring of a Meta Class can

• conditions that depend for instance on attribute values (e.g. the value of

additional constraints and their severity. c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00114\)](#page-17-3)*

level that is reported in case the restriction is violated. c*[\(RS\\_STDT\\_00114\)](#page-17-3)*

mat. c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00114\)](#page-17-3)*

(string, integer, float). c*[\(RS\\_STDT\\_00113\)](#page-17-4)*

optionally depend on

"category")

*Base ARObject*

109 of 239

*Class RestrictionWithSeverity* (abstract)

<span id="page-108-6"></span>restriction is violated.

*Attribute Type Mul. Kind Note*

c*[\(RS\\_STDT\\_00125\)](#page-18-2)*

ation and on the valid binding times. c*[\(RS\\_STDT\\_00125\)](#page-18-2)*

• the role by which an object is aggregated or referenced and

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::CommonPatterns *Note* A restriction that has a severity. The severity describes the severity level that is reported in case the

*Subclasses* [ConstraintTailoring,](#page-137-5) [MultiplicityRestrictionWithSeverity,](#page-109-1) [SdgTailoring,](#page-138-4) [UnresolvedReferenceRestriction](#page-237-3) [WithSeverity,](#page-237-3) [ValueRestrictionWithSeverity,](#page-109-0) [VariationRestrictionWithSeverity](#page-110-0)

<span id="page-108-7"></span>severity [SeverityEnum](#page-109-2) 1 attr Severity level that is reported in case the restriction is

**Table 8.6: RestrictionWithSeverity**

— AUTOSAR CONFIDENTIAL —

violated.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Enumeration* **SeverityEnum**

*Literal Description*

*Note* Definition of severity levels.

*Class* **ValueRestrictionWithSeverity**

evaluate to true.

*Class AbstractValueRestriction* (abstract)

*Class* **MultiplicityRestrictionWithSeverity**

*Base ARObject*

110 of 239

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint

info Something was found that is worth mentioning. Low risk of interoperability issues.

warning Something might be wrong depending on the context. Medium risk of interoperability issues.

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ModelRestrictionTypes *Note* Restricts primitive values. A value is valid if all rules that are defined by this restriction evaluate to true.

<span id="page-109-5"></span>max [Limit](#page-219-2) 0..1 attr Specifies the upper bounds for numeric values.

<span id="page-109-8"></span><span id="page-109-6"></span>min [Limit](#page-219-2) 0..1 attr Specifies the lower bounds for numeric values. minLength PositiveInteger 0..1 attr Specifies the minimal number of characters of textual

<span id="page-109-4"></span>pattern RegularExpression 0..1 attr Defines the exact sequence of characters that are

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring *Note* Restriction that specifies the valid number of occurrences of an element in the current context.

*Base ARObject*, *[AbstractMultiplicityRestriction](#page-110-1)*, *[RestrictionWithSeverity](#page-108-6)*

*Attribute Type Mul. Kind Note* – – – – –

**Table 8.9: AbstractValueRestriction**

**Table 8.10: MultiplicityRestrictionWithSeverity**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-109-7"></span>maxLength PositiveInteger 0..1 attr Specifies the maximum number of characters of textual

values.

values.

<span id="page-109-1"></span>acceptable.

*Subclasses* [PrimitiveAttributeCondition,](#page-125-1) *SdgAbstractPrimitiveAttribute*, [ValueRestrictionWithSeverity](#page-109-0)

<span id="page-109-0"></span>**Table 8.7: SeverityEnum**

*Note* Specifies valid values of primitive data types. A value is valid if all rules defined by this ValueRestriction

<span id="page-109-3"></span>**Table 8.8: ValueRestrictionWithSeverity**

error Something is not right. High risk of interoperability issues. **Tags:** atp.EnumerationValue=2

<span id="page-109-2"></span>**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Base ARObject*, *[AbstractValueRestriction](#page-109-3)*, *[RestrictionWithSeverity](#page-108-6)*

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

<span id="page-110-1"></span>occur. If this primitive attribute is not set, then the object

occur. If this primitive attribute is not set, then there is no

restricted. Note: The use of 'upperMultiplicityInfinite' and

limit with respect to the maximum occurrence.

<span id="page-110-0"></span>'upperMultiplicity' is mutual exclusive.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Point at this location.

*Class AbstractMultiplicityRestriction* (abstract)

*Class* **VariationRestrictionWithSeverity**

*Subclasses [AttributeCondition](#page-123-0)*, [MultiplicityRestrictionWithSeverity,](#page-109-1) *SdgAttribute*

*Attribute Type Mul. Kind Note*

*Base ARObject*

<span id="page-110-6"></span>upperMultiplicity Infinite

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ModelRestrictionTypes *Note* Restriction that specifies the valid number of occurrences of an element in the current context.

<span id="page-110-5"></span>lowerMultiplicity PositiveInteger 0..1 attr Specifies the minimal number of times an object shall

upperMultiplicity PositiveInteger 0..1 attr Specifies the maximum number of times an object may

**Table 8.11: AbstractMultiplicityRestriction**

<span id="page-110-2"></span>**Table 8.12: VariationRestrictionWithSeverity**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ModelRestrictionTypes

[FullBindingTimeEnum](#page-110-3) \* attr List of valid binding times.

*Subclasses* SdgAggregationWithVariation, SdgForeignReferenceWithVariation, SdgPrimitiveAttributeWithVariation,

<span id="page-110-7"></span>variation Boolean 0..1 attr Defines if the AUTOSAR model may define a Variation

<span id="page-110-3"></span>**Table 8.13: AbstractVariationRestriction**

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ModelRestrictionTypes

*Note* This enumeration specifies the BindingTimes that can be used in AUTOSAR models.

The point in time when an object is created from a blueprint.

*Note* Defines constraints on the usage of variation and on the valid binding times.

*Note* Defines constraints on the usage of variation and on the valid binding times.

*Base ARObject*, *[AbstractVariationRestriction](#page-110-2)*, *[RestrictionWithSeverity](#page-108-6)*

*Attribute Type Mul. Kind Note* – – – – –

[VariationRestrictionWithSeverity](#page-110-0) *Attribute Type Mul. Kind Note*

**Tags:** atp.EnumerationValue=0

*Class AbstractVariationRestriction* (abstract)

*Enumeration* **FullBindingTimeEnum**

*Literal Description*

blueprintDerivation

Time

111 of 239

*Base ARObject*

<span id="page-110-8"></span>validBinding Time

is optional.

<span id="page-110-4"></span>Boolean 0..1 attr This explicitly specifies, that the upper multiplicity is NOT

4

• Coding by hand, based on requirements document. • Tool based code generation, e.g. from a model.

• Only code for the selected variant(s) is actually generated.

postBuild PostBuild is the binding time which is bound latest at startup of the ECU. In other words this is everything between creation of the executable program and startup of the ECU.

because they require resources that are not present in the selected variant.

The code that is excluded at this stage code will not be available at later stages.

• SWC Prototypes and the Connections between SWCprototypes.

**Table 8.14: FullBindingTimeEnum**

The Serialized Profile of Data Exchange Point is the ARXML Description of a Profile of Data Exchange Points. This ARXML representation shall explicitly specify the parts of a Profile that deviate from the default values. It may explicitly specify values that do not deviate from the default values. c

The Effective Profile of Data Exchange Point is a logical representation

• a tailoring and restrictions for each Meta Class and Attribute,

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

— AUTOSAR CONFIDENTIAL —

• a scope for all AUTOSAR Specifications and their elements and

• Designing the Communication Matrix and Data Mapping

Exclude parts of the code from the compilation process, e.g., because they are not required for the selected variant, because they are incompatible with the selected variant,

Object code is only generated for the selected variant(s).

• Software Component types (PortInterfaces).

• ECUs and interconnecting Networks

E.g. for modules that are delivered as object code (as opposed to those that are delivered as source

• The model may contain variants.

**Tags:** atp.EnumerationValue=2 linkTime Configure what is included in object code, and what is omitted Based on which variant(s) are selected

**Tags:** atp.EnumerationValue=4

**Tags:** atp.EnumerationValue=5

**Tags:** atp.EnumerationValue=3

• Designing the Topology

**Tags:** atp.EnumerationValue=1

*Enumeration* **FullBindingTimeEnum**

code)

preCompileTime This is typically the C-Preprocessor.

systemDesignTime • Designing the VFB.

<span id="page-111-0"></span>**8.2.6 Effective vs. Serialized Profile**

<span id="page-111-1"></span>**[TPS\_STDT\_00105] Serialized Profile** d

*[\(RS\\_STDT\\_00120\)](#page-18-3)* (see section [8.5\)](#page-140-4)

of a Profile that provides

112 of 239

Constraint, etc.

<span id="page-111-2"></span>**[TPS\_STDT\_00106] Effective Profile** d

codeGeneration

Time

of a dedicated AUTOSAR revision. It is calculated by applying the default values that are described in section 8.5 whenever the given profile does not explicitly specify a

[desc](#page-216-2) and [introduction](#page-216-0) of the [SpecElementScope](#page-106-2) objects can be used to document why something is in scope or tailored in a specific way. c*[\(RS\\_STDT\\_00115\)](#page-17-6)*

A [DocumentElementScope](#page-118-1) can reference multiple [DataFormatElementRefer](#page-113-3)[ence](#page-113-3)s in order to document that it is the rationale for the referenced tailorings. c

> SpecElementScope DocumentElementScope

> > SpecElementScope

AttributeTailoring RestrictionWithSeverity

SdgTailoring

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

RestrictionWithSeverity ConstraintTailoring

DataFormatElementScope

**Figure 8.12: Shared Rationale**

— AUTOSAR CONFIDENTIAL —

SpecElementReference DataFormatElementReference

+tailoring 0..\*

ClassTailoring

ConcreteClassTailoring + validationRoot: Boolean [0..1]

ClassTailoring AbstractClassTailoring

113 of 239

value. c*[\(RS\\_STDT\\_00120\)](#page-18-3)*

For details see section [8.5.](#page-140-4)

*[\(RS\\_STDT\\_00115\)](#page-17-6)*

<span id="page-112-0"></span>**8.2.7 Documentation of Rationales**

<span id="page-112-2"></span>**[TPS\_STDT\_00170] Local documentation of Rationale** d

<span id="page-112-1"></span>**[TPS\_STDT\_00168] Share documentation of Rationale** d

*Class DataFormatElementReference* (abstract)

*Class DataFormatElementScope* (abstract)

Exchange Point.

<span id="page-113-0"></span>**8.2.8 Validation Semantics**

in [\[7\]](#page-8-6).

[Handling](#page-132-3).

c*[\(RS\\_STDT\\_00111\)](#page-17-7)*

114 of 239

*Subclasses* [AbstractClassTailoring,](#page-122-0) *[DataFormatElementScope](#page-113-4) Attribute Type Mul. Kind Note* – – – – –

*[ElementReference](#page-104-2)*, *[SpecElementScope](#page-106-2)*

*Attribute Type Mul. Kind Note* – – – – –

an AUTOSAR Model with a profile assumes that:

• Variation is bound (temporarily).

*Subclasses [AttributeTailoring](#page-129-4)*, [ConcreteClassTailoring,](#page-124-0) [ConstraintTailoring,](#page-137-5) [SdgTailoring](#page-138-4)

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::CommonPatterns *Note* Superclass of all references to specification elements that have direct impact on the data exchange

<span id="page-113-4"></span><span id="page-113-3"></span>**Table 8.15: DataFormatElementReference**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring *Note* This class specifies if a Meta Class, Meta Attribute, Constraint or SdgDef is relevant for the Data

*Base ARObject*, *[DataFormatElementReference](#page-113-3)*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*, *[Spec](#page-104-2)*

**Table 8.16: DataFormatElementScope**

<span id="page-113-2"></span>**[TPS\_STDT\_00127] Validation Environment** d The evaluation of the compliance of

• The model is loaded and merged according to the splitable rules as defined

• Default values that are standardized by AUTOSAR are applied according to the strategy defined in [PrimitiveAttributeTailoring](#page-132-2).[defaultValue-](#page-132-3)

<span id="page-113-1"></span>**[TPS\_STDT\_00129] Semantics of [DataFormatElementScope](#page-113-4) with [in-](#page-106-3)[Scope](#page-106-3)==true** d If [inScope](#page-106-3) of [DataFormatElementScope](#page-113-4) is true then all attached restrictions are enabled otherwise they are disabled. E.g. If a meta class is out of scope, then the AUTOSAR model may contain an instance of that meta class. However

this instance is not subject of validation. c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00121\)](#page-18-1)*

Figure [8.13](#page-114-1) visualizes the semantics of the scope of [DataFormatElementScope](#page-113-4).

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

format (Meta-Classes, Meta-Attributes, constraints, SdgDefs) *Base ARObject*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*, *[SpecElementReference](#page-104-2)*

AUTOSAR Model

x

in Scope

x

in Scope out of Scope

<span id="page-114-1"></span>**Figure 8.13: Example of AUTOSAR Model with Scoping.**

<span id="page-114-0"></span>**[TPS\_STDT\_00130] Navigation strategy for validation** d The evaluation of the restrictions that are enabled or implied by the profile focuses on the subset of the AUTOSAR Model that is reachable from one or more validationRoot objects using the following navigation strategy. In contrast to the scoping based on meta classes and attributes as described in [\[TPS\\_STDT\\_00129\]](#page-113-1) this navigation strategy allows to collect all objects in the current model that are actually used directly or indirectly by the instances of [ConcreteClassTailoring](#page-124-0)s with [inScope](#page-106-3)==true. E.g. It can be used to differentiate interfaces that are used from interfaces that are not used. Interfaces that

are not used may contain errors while interfaces that are used should be valid.

the selection of one or more elements that are subject of validation.

• Start with an instance of a Meta-Class that is specified as a root element for the validation ([ConcreteClassTailoring](#page-124-0).[validationRoot](#page-124-1)==true). If there are more than one validationRoot elements, then the validating tool should support

— AUTOSAR CONFIDENTIAL —

x

x

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

x

instance of Class

reference

115 of 239

aggregation or attribute

• Follow the aggregations if the following preconditions evaluate to true:

1. The aggregation is in scope and the aggregation is not explicitly excluded ([AggregationTailoring](#page-133-4).[inScope](#page-106-3)==true AND [AggregationTailor-](#page-133-4)

[ing](#page-133-4).[multiplicityRestriction](#page-129-5).[upperMultiplicity](#page-110-4)!=0) AND

([ConcreteClassTailoring](#page-124-0).[inScope](#page-106-3)==true AND [Concrete-](#page-124-0)[ClassTailoring](#page-124-0).[multiplicityRestriction](#page-129-5).[upperMultiplic-](#page-110-4)

([ReferenceTailoring](#page-135-4).[inScope](#page-106-3)==true AND [ReferenceTailor-](#page-135-4)

([ConcreteClassTailoring](#page-124-0).[inScope](#page-106-3)==true AND [Concrete-](#page-124-0)[ClassTailoring](#page-124-0).[multiplicityRestriction](#page-129-5).[upperMultiplic-](#page-110-4)

[ing](#page-135-4).[multiplicityRestriction](#page-129-5).[upperMultiplicity](#page-110-4)!=0) AND

2. The referneced object is in scope and and not explicitly excluded

Figure [8.14](#page-116-4) shows an example of the application of the aforementioned navigation

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

2. The aggregated object is in scope and it is not explicitly excluded

• Follow the references if the following preconditions evaluate to true:

1. The reference is in scope and it is not explicitly excluded

[ity](#page-110-4)!=0)

[ity](#page-110-4)!=0)

c*[\(RS\\_STDT\\_00107\)](#page-17-8)*

strategy.

AUTOSAR Model

validationRoot

0..0 0..0

x

in scope but not reachable

0..0

0..0

**Figure 8.14: Example of AUTOSAR Model with Scoping (Elements that are reachable**

<span id="page-116-1"></span>**[TPS\_STDT\_00156] Purpose of [SpecificationScope](#page-117-1)** d The [Specifica](#page-117-1)[tionScope](#page-117-1) specifies the subset of AUTOSAR Specifications and AUTOSAR specification elements that is relevant for this [DataExchangePoint](#page-100-0). c

**[TPS\_STDT\_00188] Purpose of [SpecificationDocumentScope](#page-118-2)** d The [Speci](#page-118-2)[ficationDocumentScope](#page-118-2) if an AUTOSAR or custom specification is in scope of this [DataExchangePoint](#page-100-0). Autosar specifications are identified by their title. Custom specifications are referenced by [SpecificationDocumentScope](#page-118-2).[customDoc-](#page-118-3)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

in Scope

x

in scope and reachable

x

out of scope

x

x

instance of Class

<span id="page-116-4"></span>reference

117 of 239

**during validation are marked green)**

<span id="page-116-0"></span>**8.3 Scoping of Specifications**

<span id="page-116-3"></span>*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)* (See [8.15\)](#page-117-2)

<span id="page-116-2"></span>[umentation](#page-118-3). c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)*

aggregation or attribute

**[TPS\_STDT\_00187] Purpose of [DocumentElementScope](#page-118-1)** d The [DocumentEle](#page-118-1)[mentScope](#page-118-1) specifies if an element in an AUTOSAR or custom specification is relevant for this [DataExchangePoint](#page-100-0). Elements of Autosar Specifications are identified by their Id (e.g. TPS\_STDT\_00187) that is composed according to [\[TPS\\_STDT\\_00042\]](#page-26-0) or its name if the specification element is a SPEM Work Definition or SPEM Work Product in the Methodology specification [\[19\]](#page-9-1). Custom elements are referenced by [DocumentElementScope](#page-118-1).[customDocumentElement](#page-118-4). c

**[TPS\_STDT\_00123] Guidance on how to specify [SpecificationDocu](#page-118-2)[mentScope](#page-118-2) and [DocumentElementScope](#page-118-1)** d When specifying the [Specifi](#page-118-2)[cationDocumentScope](#page-118-2)s and [DocumentElementScope](#page-118-1)s of a Data Exchange Point then the author should focus on Autosar Specifcations and Specification Elements that describe the current status of the data and on the description of how the data will be used after data exchange. c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)*

For example, a Profile of Data Exchange Point should refer to the Autosar Specification "Methodology" [\[19\]](#page-9-1) and should refer to a deliverable. Additionally, it should describe which follow-up activities are intended to be performed based

However, the author does not need to describe how the deliverable was produced.

SpecificationDocumentScope

<span id="page-117-1"></span>**Figure 8.15: Overview SpecificationScope**

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::SpecificationScope

<span id="page-117-2"></span>0..\*

*Note* Specification of the relevant subset of Autosar specifications.

*Attribute Type Mul. Kind Note*

CommonPatterns::SpecElementScope

+documentElementScope

0..\*

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

CommonPatterns:: SpecElementReference + alternativeName: String [0..1]

Identifiable

+ inScope: Boolean [0..1]

DocumentElementScope +specificationDocumentScope

<span id="page-117-0"></span>*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)*

on that deliverable.

SpecificationScope

*Class* **SpecificationScope**

*Base ARObject*

\* aggr The Autosar or custom specifications that contain that are considered in this Data Exchange Point.

\* aggr An element with a name or ID that is specified in the

\* ref Data Format Element that is implied by this element in the specification. Used to share one rationale for more

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Spcification Document.

definition or activity is in scope of this data exchange point. The DocumentElementScope may reference all specification elements that have a name or ID. The only exception are Meta Classes, Meta Attribute and constraints which are handled in the Data Format Tailoring section of the Profile of Data Exchange

Elements of Autosar specification documents are referenced via their ID (requirement, specification

[Traceable](#page-31-0) 0..1 ref Reference to a custom defined specification element.

tailorings.

4

<span id="page-118-2"></span>**Table 8.17: SpecificationScope**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::SpecificationScope

Main Requirements, Specification of Communication, etc. Autosar specifications are referenced via their title.

*Note* Represents a standardized or custom specification document such as Software Component Template,

*Base ARObject*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*, *[SpecElementReference](#page-104-2)*, *[SpecElement](#page-106-2)*

<span id="page-118-3"></span>[Documentation](#page-206-2) 0..1 ref reference to a custom defined specification.

<span id="page-118-1"></span>**Table 8.18: SpecificationDocumentScope**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::SpecificationScope *Note* Specifies if a specification element such as a requirement, specification, deliverable, artifact, task

*Base ARObject*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*, *[SpecElementReference](#page-104-2)*, *[SpecElement](#page-106-2)*

**Table 8.19: DocumentElementScope**

— AUTOSAR CONFIDENTIAL —

items) or name (deliverable, artifact, task definition or activity)

*Class* **SpecificationScope**

[Scope](#page-118-2)

*Class* **SpecificationDocumentScope**

*[Scope](#page-106-2)*

[Scope](#page-118-1)

*Class* **DocumentElementScope**

Point.

*[Scope](#page-106-2)*

tailoring [DataFormatElement](#page-113-3)

<span id="page-118-0"></span>**8.3.1 Addition Constraints**

[Reference](#page-113-3)

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[DocumentElement](#page-118-1)

[SpecificationDocument](#page-118-2)

specification Document Scope

custom Documentation

<span id="page-118-4"></span>custom Document Element

None

119 of 239

document ElementScope

> DataFormatElementScope AttributeTailoring

DataFormatElementScope RestrictionWithSeverity SdgTailoring

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

0..\*

+constraintTailoring

0..\*

+constraintTailoring

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+sdgTailoring 0..\*

+attributeTailoring

0..1

0..1

0..\*

+multiplicityRestriction

+variationRestriction

<span id="page-119-0"></span>**8.4 Tailoring of Data Format Elements**

Scope) of the data exchange point.

• Declaration of completeness

point. This includes:

*[RS\\_STDT\\_00116\)](#page-17-9)*

120 of 239

DataFormatTailoring

<span id="page-119-1"></span>**[TPS\_STDT\_00157] Purpose of [DataFormatTailoring](#page-205-2)** d The [DataFormatTai](#page-205-2)[loring](#page-205-2) tailors the AUTOSAR Data Exchange Format for a specific data exchange

• Identification if meta-classes, attributes, constraints, or SDGs are relevant (in-

• Restriction of multiplicities, attribute values and use of variation

• Declaration on how to handle AUTOSAR defined default values

• Definition of the start element and navigation strategy during validation

+variationRestriction

+multiplicityRestriction

c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00107,](#page-17-8) [RS\\_STDT\\_00108,](#page-17-1) [RS\\_STDT\\_00109,](#page-17-2) [RS\\_STDT\\_00110,](#page-17-5) [RS\\_STDT\\_00111,](#page-17-7) [RS\\_STDT\\_00113,](#page-17-4) [RS\\_STDT\\_00114,](#page-17-3)*

0..1

0..1

DataFormatElementScope ConcreteClassTailoring + validationRoot: Boolean [0..1]

**Figure 8.16: Overview of DataFormatTailoring**

— AUTOSAR CONFIDENTIAL —

+classContent 0..\*

Identifiable ClassContentConditional

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

• Specification of severities in case a rule is violated

• Specification of the structure of Special Data Group

ClassTailoring

DataFormatElementReference AbstractClassTailoring

+classTailoring 0..\*

<span id="page-120-0"></span>**8.4.1 Tailoring of Classes**

<span id="page-120-3"></span>**[TPS\_STDT\_00145] Purpose of [ClassTailoring](#page-123-1)** d The [ClassTailoring](#page-123-1) tailors a Meta-Class with respect to the relevant attributes, applicable constraints, number of occurances, use of variation and the extensibility via Sdgs. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-120-2"></span>**[TPS\_STDT\_00109] AUTOSAR Standardized Concrete Meta-Classes** d AUTOSAR standardized concrete meta-classes are specified by concrete UML classes (abstract=false) that are not representing primitive types (no stereotype «primitive», «enumeration») in the AUTOSAR MetaModel [\[20\]](#page-9-2), sub-packages "M2::AUTOSAR DataFor-

The reference is established via the name of the UML classes. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

The reference is established via the name of the UML classes. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

all reachable instances of the class. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-120-5"></span>**[TPS\_STDT\_00177] Global [ClassTailoring](#page-123-1)** d [ClassTailoring](#page-123-1)s that are directly contained by [DataFormatTailoring](#page-205-2) are global [ClassTailoring](#page-123-1)s. If a global [ConcreteClassTailoring](#page-124-0) is [inScope](#page-106-3) then its tailorings and restrictions apply for

<span id="page-120-6"></span>**[TPS\_STDT\_00178] Role Specific [ClassTailoring](#page-123-1)** d [ClassTailoring](#page-123-1)s that are contained by [AggregationTailoring](#page-133-4).[typeTailoring](#page-133-5) or [ReferenceTailor](#page-135-4)[ing](#page-135-4).[typeTailoring](#page-135-5) are context specific [ClassTailoring](#page-123-1)s. Their tailorings and

• the object in the AUTOSAR model is aggregated or referenced by the specified

<span id="page-120-7"></span>**[TPS\_STDT\_00179] Conditional [ClassTailoring](#page-123-1)** d The content model of a metaclass is tailored via one or more [ClassContentConditional](#page-124-2)s. Multiple [Class-](#page-124-2)

<span id="page-120-8"></span>**[TPS\_STDT\_00180] Invariant Content Model** d If [condition](#page-124-3) does not exist, then the tailorings and restrictions defined by this [ClassContentConditional](#page-124-2) shall be

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[ContentConditional](#page-124-2)s may apply for a single object. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-120-9"></span>applied for all instances within the current context. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-120-4"></span>**[TPS\_STDT\_00146] AUTOSAR Standardized Abstract Meta-Classes** d AUTOSAR standardized abstract meta-classes are specified by abstract UML classes (abstract=true) that are not representing primitive types (no stereotype «primitive», «enumeration») in the AUTOSAR Meta Model [\[20\]](#page-9-2), sub-packages "M2::AUTOSAR DataFor-

<span id="page-120-1"></span>**8.4.1.1 Description**

mat" or "M2::MSR".

mat" or "M2::MSR".

restrictions are applicable if

role.

121 of 239

c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

• [inScope](#page-106-3) == true AND

See also examples [A.2,](#page-159-1) [A.3](#page-161-1) and [A.4.](#page-163-1)

> Identifiable SdgElementWithGid

> > Identifiable Paginateable Traceable RequirementsTracing:: TraceableText

+constraint 0..1

SpecialDataDef::SdgClass

+sdgClass 0..1

DataFormatElementScope AttributeTailoring

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

DataFormatElementScope RestrictionWithSeverity SdgTailoring

+ extendsMetaClass: MetaClassName [0..1]

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+sdgConstraint 0..\*

+ caption: Boolean [0..1]

**[TPS\_STDT\_00181] Conditional Content Model** d If [condition](#page-124-3) is defined, then the restrictions defined by this [ClassContentConditional](#page-124-2) shall apply if that condition

> Identifiable ClassContentConditional

> > +constraintTailoring

+sdgTailoring 0..\*

+attributeTailoring

0..1

0..\*

0..\*

+variationRestriction

+multiplicityRestriction

0..1

AbstractCondition

+condition 0..1

AttributeCondition TextualCondition

+ text: String

**Figure 8.17: Overview of ClassTailoring**

— AUTOSAR CONFIDENTIAL —

AbstractMultiplicityRestriction

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

evaluates to true. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

See also example [A.5.](#page-165-1)

DataFormatElementReference AbstractClassTailoring

122 of 239

DataFormatElementScope ConcreteClassTailoring + validationRoot: Boolean [0..1]

+classContent 0..\*

0..1

0..1

+multiplicityRestriction

+variationRestriction

ClassTailoring

> AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

ReferenceTailoring AggregationTailoring

+aggregation 1

ReferenceCondition AggregationCondition

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

DataFormatElementScope RestrictionWithSeverity SdgTailoring

+sdgTailoring 0..\*

0..\*

+constraintTailoring

+attributeTailoring

0..\*

DataFormatElementScope AttributeTailoring

+multiplicityRestriction

+variationRestriction

+subAttributeTailoring 0..\*

0..1

0..1

+reference 1

PrimitiveAttributeTailoring + defaultValueHandling: DefaultValueApplicationStrategyEnum [0..1]

PrimitiveAttributeCondition

<span id="page-122-0"></span>**Figure 8.18: Overview of ClassContentConditional**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Base ARObject*, *[ClassTailoring](#page-123-1)*, *[DataFormatElementReference](#page-113-3)*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*,

**Table 8.20: AbstractClassTailoring**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+attribute 1

AbstractMultiplicityRestriction AttributeCondition

AbstractCondition

*Class* **AbstractClassTailoring**

123 of 239

+condition 0..1

+condition 1

> TextualCondition + text: String

InvertCondition AbstractValueRestriction

*Note* Tailoring of abststract classes in the AUTOSAR meta-model

*[Referrable](#page-225-1)*, *[SpecElementReference](#page-104-2) Attribute Type Mul. Kind Note* – – – – –

Identifiable

ClassContentConditional

*Class AbstractCondition* (abstract)

*Class* **AggregationCondition**

condition.

*Class AttributeCondition* (abstract)

condition.

*Class ClassTailoring* (abstract)

Sdgs.

<span id="page-123-7"></span>[Conditional](#page-124-2)

<span id="page-123-5"></span>[Severity](#page-110-0)

<span id="page-123-6"></span>[MultiplicityRestriction](#page-109-1) [WithSeverity](#page-109-1)

[VariationRestrictionWith](#page-110-0)

*Base ARObject*

classContent [ClassContent](#page-124-2)

multiplicity Restriction

variation Restriction

124 of 239

*Base ARObject*

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

<span id="page-123-4"></span>aggregation [AggregationTailoring](#page-133-4) 1 ref The aggregation that has to be accepted by the

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring *Note* The AttributeCondition evaluates to true, if the referenced attribute is accepted by all rules of this

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Base ARObject*, *[AbstractCondition](#page-123-2)*, *[AbstractMultiplicityRestriction](#page-110-1)*, *[AttributeCondition](#page-123-0)*

<span id="page-123-3"></span><span id="page-123-2"></span>**Table 8.21: AbstractCondition**

*Note* The AggregationCondition evaluates to true, if the referenced aggregation is accepted by all rules of this

<span id="page-123-0"></span>**Table 8.22: AggregationCondition**

<span id="page-123-1"></span>**Table 8.23: AttributeCondition**

*Note* The ClassTailoring is an abstract class that allows the tailoring of its attributes, applicable constraints and

**Table 8.24: ClassTailoring**

— AUTOSAR CONFIDENTIAL —

restrictions of this AggregationCondition

\* aggr Specifies the accepted / not accepted content of the

**Tags:** xml.sequenceOffset=30

0..1 aggr Specifies the multiplicity of the class in the current

**Tags:** xml.sequenceOffset=10

0..1 aggr Specifies restrictions on the usage of variant handling. **Tags:** xml.sequenceOffset=20

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

ContentConditional

context.

class. All rules apply that fullfill the condition of the Class

*Note* A premise upon which the fulfillment of an agreement depends

*Subclasses [AttributeCondition](#page-123-0)*, [InvertCondition,](#page-124-4) [TextualCondition](#page-125-2) *Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[AbstractCondition](#page-123-2)*, *[AbstractMultiplicityRestriction](#page-110-1)*

*Attribute Type Mul. Kind Note* – – – – –

*Subclasses* [AbstractClassTailoring,](#page-122-0) [ConcreteClassTailoring](#page-124-0) *Attribute Type Mul. Kind Note*

*Subclasses* [AggregationCondition,](#page-123-3) [PrimitiveAttributeCondition,](#page-125-1) [ReferenceCondition](#page-125-3)

*Class* **ClassContentConditional**

*Class* **ConcreteClassTailoring**

*Class* **InvertCondition**

125 of 239

*Note* inverts the nested condition *Base ARObject*, *[AbstractCondition](#page-123-2)*

*Note* Tailoring of concrete meta classes.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

condition [AbstractCondition](#page-123-2) 1 aggr The inverted condition

<span id="page-124-6"></span>attribute Tailoring

<span id="page-124-5"></span>constraint Tailoring

<span id="page-124-2"></span>attribute 'category')

*Base ARObject*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1) Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Note* Specifies the valid content of the class. The content can optionally depend on a condition. (E.g. value of

<span id="page-124-3"></span>condition [AbstractCondition](#page-123-2) 0..1 aggr The rules on the content of this class are enabled if the

<span id="page-124-7"></span>sdgTailoring [SdgTailoring](#page-138-4) \* aggr Specification of the applicable Special Data Group

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Base ARObject*, *[ClassTailoring](#page-123-1)*, *[DataFormatElementReference](#page-113-3)*, *[DataFormatElementScope](#page-113-4)*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*, *[SpecElementReference](#page-104-2)*, *[SpecElementScope](#page-106-2)*

<span id="page-124-1"></span>validationRoot Boolean 0..1 attr Specification if this concrete Meta-Class is a root element

<span id="page-124-4"></span>**Table 8.26: ConcreteClassTailoring**

**Table 8.27: InvertCondition**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

<span id="page-124-0"></span>**Table 8.25: ClassContentConditional**

[AttributeTailoring](#page-129-4) \* aggr Tailorings of the owned and inherited attributes of this Meta Classes

[ConstraintTailoring](#page-137-5) \* aggr Specification of tailorings of Constraints of that are owned

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

for validation. I.e.: The validation starts at an object of this concrete Meta-Class and continues by following all aggregations and references that are in scope of this

condition validates to true. **Tags:** xml.sequenceOffset=10

by this Meta Classes

Data Exchange Point.

**Tags:** xml.sequenceOffset=10

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Class* **PrimitiveAttributeCondition**

[Tailoring](#page-132-2)

condition.

<span id="page-125-4"></span>attribute [PrimitiveAttribute](#page-132-2)

*Class* **ReferenceCondition**

*Class* **TextualCondition**

language. *Base ARObject*, *[AbstractCondition](#page-123-2)*

<span id="page-125-0"></span>**8.4.1.2 Additional Constraints**

class). c*()*

class). c*()*

126 of 239

rules of this condition.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring *Note* The PrimitiveAttributeCondition evaluates to true, if the referenced primitive attribute is accepted by all

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring *Note* The ReferenceCondition evaluates to true, if the referenced reference is accepted by all rules of this

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

text String 1 attr Human language description of the condition.

*Base ARObject*, *[AbstractCondition](#page-123-2)*, *[AbstractMultiplicityRestriction](#page-110-1)*, *[AttributeCondition](#page-123-0)*

*Base ARObject*, *[AbstractCondition](#page-123-2)*, *[AbstractMultiplicityRestriction](#page-110-1)*, *[AbstractValueRestriction](#page-109-3)*, *[AttributeCondition](#page-123-0)*

<span id="page-125-3"></span>**Table 8.28: PrimitiveAttributeCondition**

<span id="page-125-5"></span>reference [ReferenceTailoring](#page-135-4) 1 ref The reference that has to be accepted by the restrictions

<span id="page-125-2"></span>**Table 8.29: ReferenceCondition**

*Note* Specifies additional conditions for one or more model elements. The condition is described using human

**Table 8.30: TextualCondition**

<span id="page-125-6"></span>**[constr\_2612] [shortName](#page-225-0) of [ConcreteClassTailoring](#page-124-0) shall match the name of an AUTOSAR specified concrete meta-class** d [shortName](#page-225-0) of [Concrete-](#page-124-0)[ClassTailoring](#page-124-0) shall match the name of an AUTOSAR specified concrete meta-

<span id="page-125-7"></span>**[constr\_2613] [shortName](#page-225-0) of [AbstractClassTailoring](#page-122-0) shall match the name of an AUTOSAR specified abstract meta-class** d [shortName](#page-225-0) of [Abstract-](#page-122-0)[ClassTailoring](#page-122-0) shall match the name of an AUTOSAR specified abstract meta-

<span id="page-125-8"></span>**[constr\_2614] [PrimitiveAttributeCondition](#page-125-1).[attribute](#page-125-4) shall reference invariant owned [PrimitiveAttributeTailoring](#page-132-2), only** d The following conditions

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

need to evaluate to true for [PrimitiveAttributeCondition](#page-125-1).[attribute](#page-125-4):

<span id="page-125-1"></span>1 ref The primitive attribute that has to be accepted by the restrictions of this PrimitiveAttributeCondition

of this ReferenceCondition

• The referenced [PrimitiveAttributeTailoring](#page-132-2) is owned by an [ClassCon](#page-124-2)[tentConditional](#page-124-2) that has no [condition](#page-124-3) (invariant class content) **AND**

• The [ClassContentConditional](#page-124-2) that owns the referenced [PrimitiveAt](#page-132-2)[tributeTailoring](#page-132-2) and the [ClassContentConditional](#page-124-2) that owns this [PrimitiveAttributeCondition](#page-125-1) are owned by the same [ClassTailoring](#page-123-1).

<span id="page-126-4"></span>**[constr\_2615] [AggregationCondition](#page-123-3).[aggregation](#page-123-4) shall reference invariant owned [AggregationTailoring](#page-133-4), only** d The following conditions need to evaluate

• The referenced [AggregationTailoring](#page-133-4) is owned by an [ClassContentCon-](#page-124-2)

• The [ClassContentConditional](#page-124-2) that owns the referenced [Aggregation-](#page-133-4)[Tailoring](#page-133-4) and the [ClassContentConditional](#page-124-2) that owns this [Aggrega-](#page-123-3)

<span id="page-126-5"></span>**[constr\_2616] [ReferenceCondition](#page-125-3).[reference](#page-125-5) shall reference invariant owned [ReferenceTailoring](#page-135-4), only** d The following conditions need to evaluate to

• The referenced [ReferenceTailoring](#page-135-4) is owned by an [ClassContentCon-](#page-124-2)

• The [ClassContentConditional](#page-124-2) that owns the referenced [ReferenceTai](#page-135-4)[loring](#page-135-4) and the [ClassContentConditional](#page-124-2) that owns this [ReferenceCon-](#page-125-3)

<span id="page-126-6"></span>**[constr\_2617] [ClassTailoring](#page-123-1).[variationRestriction](#page-123-5) only applicable for «atpVariation» classes** d If the tailored meta class is not marked with stereotype «atp-Variation» then [ClassTailoring](#page-123-1).[variationRestriction](#page-123-5) shall not be defined. c

<span id="page-126-2"></span>**[TPS\_STDT\_00163] Validation Semantics of [ConcreteClassTailoring](#page-124-0)** d If [Con](#page-124-0)[creteClassTailoring](#page-124-0).[inScope](#page-106-3) = true then the restrictions that are defined for this class are evaluated. If the restrictions are violated then a validation message with the

<span id="page-126-3"></span>**[TPS\_STDT\_00182] Validation Semantics of [AbstractClassTailoring](#page-122-0)** d [Ab](#page-122-0)[stractClassTailoring](#page-122-0)s may be used in order to define restrictions that shall apply

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[ditional](#page-124-2) that has no [condition](#page-124-3) (invariant class content) **AND**

[tionCondition](#page-123-3) are owned by the same [ClassTailoring](#page-123-1).

[ditional](#page-124-2) that has no [condition](#page-124-3) (invariant class content) **AND**

[dition](#page-125-3) are owned by the same [ClassTailoring](#page-123-1).

<span id="page-126-0"></span>**8.4.1.3 Additional Validation Semantics for Reachable Elements**

specified severity shall be created. c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00121\)](#page-18-1)*

<span id="page-126-1"></span>for all instances of this class. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

to true for [AggregationCondition](#page-123-3).[aggregation](#page-123-4):

true for [ReferenceCondition](#page-125-3).[reference](#page-125-5):

c*()*

c*()*

c*()*

*()*

**[TPS\_STDT\_00107] Validation Semantics of global [ConcreteClassTailor-](#page-124-0)**

If the [ConcreteClassTailoring](#page-124-0) is directly aggregated by [DataFormatTailor](#page-205-2)[ing](#page-205-2).[classTailoring](#page-205-3) and [ConcreteClassTailoring](#page-124-0).[validationRoot](#page-124-1)==true then the [MultiplicityRestrictionWithSeverity](#page-109-1) is evaluated for all instances of the concrete meta class in the context of the complete model (not only the reachable elements). This evaluation can happen before the set of reachable elements is

Example [8.2](#page-127-1) specifies a [ConcreteClassTailoring](#page-124-0) of a class that is used as [val](#page-124-1)[idationRoot](#page-124-1) element. The Validation semantics is: the complete model shall contain

<span id="page-127-1"></span>**Listing 8.2: Example of Multiplicity Restriction of class that is used as validation root**

<span id="page-127-0"></span>**[TPS\_STDT\_00108] Validation Semantics of global [ConcreteClassTailor-](#page-124-0)**

If the [ConcreteClassTailoring](#page-124-0) is directly aggregated by [DataFormatTailor](#page-205-2)[ing](#page-205-2).[classTailoring](#page-205-3) and [ConcreteClassTailoring](#page-124-0).[validationRoot](#page-124-1)==false then the [MultiplicityRestrictionWithSeverity](#page-109-1) is evaluated for each instance of a reference and aggregation individually. I.e. for all reachable instances of references and all reachable instances of aggregations that have a type which is identical to the tailored meta class, the number of referenced / contained objects which are an instance of the tailored meta class is determined and evaluated with respect to

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<L-2 L=**"EN"**>The complete model shall contain exactly one** 'System'

**[ing](#page-124-0).[multiplicityRestriction](#page-123-6) with [validationRoot](#page-124-1)==true** d

calculated. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

**<SHORT-NAME>MyExchangePoint</SHORT-NAME>**

**<SHORT-NAME>System</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**[ing](#page-124-0).[multiplicityRestriction](#page-123-6) with [validationRoot](#page-124-1)==false** d

the [MultiplicityRestrictionWithSeverity](#page-109-1). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

**<VALIDATION-ROOT>true</VALIDATION-ROOT>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING>**

**</L-2>**

exactly one System.

**<DATA-EXCHANGE-POINT>**

**<DESC>**

**</DESC>**

**</CLASS-TAILORINGS> </DATA-FORMAT-TAILORING>**

**</DATA-EXCHANGE-POINT>**

128 of 239

**<DATA-FORMAT-TAILORING> <CLASS-TAILORINGS>**

**element**

**<!-- -->**

Example [8.3](#page-128-1) specifies a [ConcreteClassTailoring](#page-124-0) of a class that is not used as

The validation semantics of the example is: In the set of reachable elements no instances of references to FlexrayFrames are allowed. Additionally, not instances of

Note that FlexrayFrames might exist in parts of the model that are not reachable

<span id="page-128-1"></span>**Listing 8.3: Example of Multiplicity Restriction of class that is not used as validation root**

[validationRoot](#page-124-1) element.

**<DATA-EXCHANGE-POINT>**

**<DESC>**

**any FlexrayFrames**.

**</DESC>**

**</CLASS-TAILORINGS> </DATA-FORMAT-TAILORING>**

**</DATA-EXCHANGE-POINT>**

**[plicityRestriction](#page-123-6)** d

*[\(RS\\_STDT\\_00106\)](#page-16-4)*

129 of 239

**<DATA-FORMAT-TAILORING> <CLASS-TAILORINGS>**

**element**

**<!-- -->**

from selected validation root elements.

aggregations that contain FlexrayFrames are allowed.

**<SHORT-NAME>MyExchangePoint</SHORT-NAME>**

**<SHORT-NAME>FlexrayFrame</SHORT-NAME>**

**The set of reachable elements shall not contain**

**Note that FlexrayFrames might exist in parts of the model that are not reachable from the validation root element**. **</L-2>**

> **<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**0**</UPPER-MULTIPLICITY>**

<span id="page-128-0"></span>**[TPS\_STDT\_00113] Validation Semantics of [AbstractClassTailoring](#page-122-0).[multi-](#page-123-6)**

If the [AbstractClassTailoring](#page-122-0) is directly aggregated by [DataFormatTailor](#page-205-2)[ing](#page-205-2).[classTailoring](#page-205-3) then the [MultiplicityRestrictionWithSeverity](#page-109-1) is evaluated for each instance of a reference and aggregation individually. I.e. for all reachable instances of references and all reachable instances of aggregations which have a type which is a sub class of the tailored meta class, the number of referenced / contained objects which are an instance of the tailored meta class is determined and evaluated with respect to the [MultiplicityRestrictionWithSeverity](#page-109-1). c

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING>**

**<L-2 L=**"EN"**>**

<span id="page-129-0"></span>**8.4.2 Tailoring of Attributes**

AggregationTailoring

*Class AttributeTailoring* (abstract)

<span id="page-129-6"></span>[Severity](#page-110-0)

<span id="page-129-2"></span>**8.4.2.2 Additional Constraints**

*Note* Tailoring of Attributes

multiplicity Restriction

variation Restriction

130 of 239

<span id="page-129-3"></span>**[TPS\_STDT\_00144] Purpose of [AttributeTailoring](#page-129-4)** d The [AttributeTailor](#page-129-4)[ing](#page-129-4) specifies if an owned or inherited AUTOSAR Attribute is in scope and defines

+variationRestriction

+subAttributeTailoring 0..\*

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Base ARObject*, *[DataFormatElementReference](#page-113-3)*, *[DataFormatElementScope](#page-113-4)*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0) [Referrable](#page-220-0)*, *[Referrable](#page-225-1)*, *[SpecElementReference](#page-104-2)*, *[SpecElementScope](#page-106-2)*

**Table 8.31: AttributeTailoring**

<span id="page-129-7"></span>**[constr\_2618] ShortName of AttributeTailoring shall match owned or inherited attributes** d The [shortName](#page-225-0) shall match the name of an attribute that is owned or

— AUTOSAR CONFIDENTIAL —

<span id="page-129-4"></span>**Figure 8.19: Overview of AttributeTailoring**

+multiplicityRestriction

0..1

0..1

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

PrimitiveAttributeTailoring + defaultValueHandling: DefaultValueApplicationStrategyEnum [0..1]

0..1 aggr Multiplicity restriction of the attribute

**Tags:** xml.sequenceOffset=10

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

0..1 aggr Restrictions on the usage of variant handling. **Tags:** xml.sequenceOffset=20

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

which restrictions have to be considered. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

Identifiable ClassContentConditional

> DataFormatElementScope AttributeTailoring

+attributeTailoring 0..\*

ReferenceTailoring

*Subclasses* [AggregationTailoring,](#page-133-4) [PrimitiveAttributeTailoring,](#page-132-2) [ReferenceTailoring](#page-135-4)

*Attribute Type Mul. Kind Note*

<span id="page-129-5"></span>[MultiplicityRestriction](#page-109-1) [WithSeverity](#page-109-1)

[VariationRestrictionWith](#page-110-0)

<span id="page-129-1"></span>**8.4.2.1 Description**

inherited by the AUTOSAR meta-class which is identified by the [ClassTailoring](#page-123-1)

<span id="page-130-3"></span>**[constr\_2619] No [AttributeTailoring](#page-129-4) for Derived or Abstract Attributes** d No [AttributeTailoring](#page-129-4)s are allowed for Attributes that are marked with

See [TPS\_GST\_00022] and [TPS\_GST\_00023] in [\[7\]](#page-8-6) for more details about the stereo-

**[constr\_2624] [AttributeTailoring](#page-129-4).[variationRestriction](#page-129-6) only applicable for «atpVariation» attributes** d If the tailored attribute is not marked with stereotype «atpVariation» then [AttributeTailoring](#page-129-4).[variationRestriction](#page-129-6) shall not be

<span id="page-130-2"></span>**[TPS\_STDT\_00159] Semantics of Attribute that is in Scope** d If [AttributeTai](#page-129-4)[loring](#page-129-4).[inScope](#page-106-3) = true then the restrictions defined for the [AttributeTailoring](#page-129-4)

<span id="page-130-1"></span>**[TPS\_STDT\_00114] [MultiplicityRestrictionWithSeverity](#page-109-1) in the context**

• The [MultiplicityRestrictionWithSeverity](#page-109-1) that is aggregated via [AggregationTailoring](#page-133-4).[multiplicityRestriction](#page-129-5) evaluates the total

• The [MultiplicityRestrictionWithSeverity](#page-109-1) that is aggregated via [Ref](#page-135-4)[erenceTailoring](#page-135-4).[multiplicityRestriction](#page-129-5) evaluates the total number

• The [MultiplicityRestrictionWithSeverity](#page-109-1) that is aggregated via [ClassTailoring](#page-123-1).[multiplicityRestriction](#page-123-6) evaluates the total number of aggregated or referenced elements that are an instance of the tailored class per

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**of [ClassTailoring](#page-123-1) vs. [AggregationTailoring](#page-133-4)/[ReferenceTailoring](#page-135-4)** d

number of contained elements per instance of the tailored aggregation.

of referenced elements per instance of the tailored reference.

See also [\[TPS\\_STDT\\_00108\]](#page-127-0), [\[TPS\\_STDT\\_00112\]](#page-134-4) and example [A.2](#page-159-1)

<span id="page-130-0"></span>**8.4.2.3 Additional Validation Semantics for Reachable Elements**

that owns this [AttributeTailoring](#page-129-4). c*()*

<span id="page-130-4"></span>types «atpDerived» and «atpAbstract».

apply. c*[\(RS\\_STDT\\_00106,](#page-16-4) [RS\\_STDT\\_00121\)](#page-18-1)*

instance of aggregation or reference.

c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

131 of 239

defined. c*()*

stereotypes «atpDerived» or «atpAbstract». c*()*

> RestrictionWithSeverity ValueRestrictionWithSeverity

AbstractValueRestriction

+ maxLength: PositiveInteger [0..1]

+ minLength: PositiveInteger [0..1] + pattern: RegularExpression [0..1]

+ max: Limit [0..1]

+ min: Limit [0..1]

<span id="page-131-0"></span>**8.4.3 Tailoring of Primitive Attributes**

fault values. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

primitive attribute. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

PrimitiveAttributeTailoring + defaultValueHandling: DefaultValueApplicationStrategyEnum [0..1]

+subAttributeTailoring 0..\*

+variationRestriction

+multiplicityRestriction

0..1

0..1

«enumeration» DefaultValueApplicationStrategyEnum

 noDefault defaultIfRevisionUpdate defaultIfUndefined

132 of 239

DataFormatElementScope AttributeTailoring

<span id="page-131-2"></span>**[TPS\_STDT\_00142] Purpose of [PrimitiveAttributeTailoring](#page-132-2)** d The [Prim](#page-132-2)[itiveAttributeTailoring](#page-132-2) specifies if a owned or inherited Primitive Attribute is in scope. Additionally, it defines the handling of AUTOSAR specified de-

<span id="page-131-3"></span>**[TPS\_STDT\_00143] AUTOSAR Standardized Primitive Attributes of Meta-Class** d Within the context of a given AUTOSAR meta-class all inherited and owned primitive attributes that are not marked with «atpDerived» or «atpAbstract» may be tailored. The reference to the primitive attribute is established via the name of the

Note: In the context of this specification a primitive attribute is a UML property that has

RestrictionWithSeverity

RestrictionWithSeverity

+valueRestriction 0..1

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

MultiplicityRestrictionWithSeverity

AbstractVariationRestriction + validBindingTime: FullBindingTimeEnum [0..\*]

+ variation: Boolean [0..1]

**Figure 8.20: Tailoring of Primitive Attributes**

— AUTOSAR CONFIDENTIAL —

AbstractMultiplicityRestriction + lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

VariationRestrictionWithSeverity

a type that is marked with a stereotype «primitive» or «enumeration».

<span id="page-131-1"></span>**8.4.3.1 Description**

*Class* **PrimitiveAttributeTailoring**

*Note* Tailoring of primitive attributes.

<span id="page-132-3"></span>defaultValue Handling

subAttribute Tailoring

«enumeration»

*Attribute Type Mul. Kind Note*

[DefaultValueApplication](#page-132-4) [StrategyEnum](#page-132-4)

*Enumeration* **DefaultValueApplicationStrategyEnum**

<span id="page-132-5"></span>[PrimitiveAttribute](#page-132-2) [Tailoring](#page-132-2)

valueRestriction [ValueRestrictionWith](#page-109-0) [Severity](#page-109-0)

*Literal Description*

<span id="page-132-0"></span>**8.4.3.2 Additional Constraints**

No additional validation semantics.

133 of 239

defaultIfRevision Update

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Base ARObject*, *[AttributeTailoring](#page-129-4)*, *[DataFormatElementReference](#page-113-3)*, *[DataFormatElementScope](#page-113-4)*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*, *[SpecElementReference](#page-104-2)*, *[SpecElementScope](#page-106-2)*

**Table 8.32: PrimitiveAttributeTailoring**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

defaultIfUndefined If the AUTOSAR model does not explicitly specify a value, then the apply the AUTOSAR defined

**Table 8.33: DefaultValueApplicationStrategyEnum**

<span id="page-132-6"></span>**[constr\_2620] [shortName](#page-225-0) of [PrimitiveAttributeTailoring](#page-132-2) shall be a primitive attribute in the referenced Baseline** d The [shortName](#page-225-0) of [PrimitiveAt](#page-132-2)[tributeTailoring](#page-132-2) shall match the name of an AUTOSAR specified primitive at-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Note* Enumeration that describes how to handle AUTOSAR defined default values.

default value before further validation or processing.

added before further validation or processing.

further validation or processing. **Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2 noDefault do not apply the AUTOSAR defined default value **Tags:** atp.EnumerationValue=0

tribute of the Meta-Class in the referenced Baseline. c*()*

<span id="page-132-1"></span>**8.4.3.3 Additional Validation Semantics for Reachable Elements**

Primitive attributes are attributes that have a type which is marked by the stereotype «primitive» or

values.

If the strategy requires application of the AUTOSAR defined default value, then the value shall be

If the AUTOSAR model is older than the Baseline of the Data Exchange Point and the older version did not yet support the attribute, then the AUTOSAR defined default value SHALL be applied before

<span id="page-132-2"></span>0..1 attr Specification of how to handle AUTOSAR defined default

\* aggr Tailors the attribute of a «primitive» data type.

<span id="page-132-4"></span>0..1 aggr The restriction of the attribute value.

AbstractVariationRestriction RestrictionWithSeverity

AbstractMultiplicityRestriction RestrictionWithSeverity

MultiplicityRestrictionWithSeverity

VariationRestrictionWithSeverity

contained by this aggegation.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-133-0"></span>**8.4.4 Tailoring of Aggregations**

tion=AggegationKind::composite.

*Class* **AggregationTailoring**

134 of 239

+typeTailoring 0..\*

<span id="page-133-2"></span>**[TPS\_STDT\_00140] Purpose of [AggregationTailoring](#page-133-4)** d The [Aggregation-](#page-133-4)[Tailoring](#page-133-4) specifies if an owned or inherited Aggregation is in scope. c

**[TPS\_STDT\_00141] AUTOSAR Standardized Aggregations of Meta-Class** d Within the context of a given AUTOSAR meta-class all inherited and owned aggregations that are not marked with «atpDerived» or «atpAbstract» may be tailored. c

Note: In the context of this specification an aggregation is a UML property that has a type that is NOT marked with a stereotype «primitive» or «enumeration» and aggrega-

+multiplicityRestriction

+variationRestriction

<span id="page-133-4"></span>**Figure 8.21: Tailoring of Aggregations**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Base ARObject*, *[AttributeTailoring](#page-129-4)*, *[DataFormatElementReference](#page-113-3)*, *[DataFormatElementScope](#page-113-4)*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*, *[SpecElementReference](#page-104-2)*, *[SpecElementScope](#page-106-2)*

<span id="page-133-5"></span>typeTailoring [ClassTailoring](#page-123-1) \* aggr Local class tailoring which is applied if the content is

**Table 8.34: AggregationTailoring**

— AUTOSAR CONFIDENTIAL —

0..1

0..1

+multiplicityRestriction 0..1

+variationRestriction 0..1

DataFormatElementScope

Identifiable ClassContentConditional

AttributeTailoring

ClassTailoring

+classContent 0..\*

+attributeTailoring 0..\*

AggregationTailoring

*Note* Tailoring of aggregations in the AUTOSAR meta-model

*Attribute Type Mul. Kind Note*

<span id="page-133-1"></span>**8.4.4.1 Description**

<span id="page-133-3"></span>*[\(RS\\_STDT\\_00106\)](#page-16-4)*

*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-134-0"></span>**8.4.4.2 Additional Constraints**

of the meta-class). c*()*

See also example [A.3.](#page-161-1)

<span id="page-134-3"></span>**8.4.5.1 Description**

<span id="page-134-2"></span>**8.4.5 Tailoring of References**

tion=AggregationKind::none.

135 of 239

<span id="page-134-7"></span>**[constr\_2621] The [shortName](#page-225-0) of [AggregationTailoring](#page-133-4) shall match the name of an AUTOSAR specified aggregation of the meta-class** d The [shortName](#page-225-0) of [Ag](#page-133-4)[gregationTailoring](#page-133-4) shall match the name of an AUTOSAR specified aggregation

<span id="page-134-4"></span>**[TPS\_STDT\_00112] Validation Semantics of [ClassTailoring](#page-123-1).[multiplici](#page-123-6)[tyRestriction](#page-123-6) in the context of [AggregationTailoring](#page-133-4).[typeTailoring](#page-133-5)** d If the [ClassTailoring](#page-123-1) is directly aggregated by [AggregationTailoring](#page-133-4).[type-](#page-133-5)[Tailoring](#page-133-5) then the [MultiplicityRestrictionWithSeverity](#page-109-1) is evaluated for each instance the tailored aggregation individually. I.e. for each instance of the tailored aggregation, the number of contained objects which are an instance of the tailored meta class is determined and evaluated with respect to the [Multiplici-](#page-109-1)

<span id="page-134-5"></span>**[TPS\_STDT\_00138] Purpose of [ReferenceTailoring](#page-135-4)** d The [ReferenceTailor](#page-135-4)[ing](#page-135-4) specifies if an owned or inherited Reference is in scope. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

<span id="page-134-6"></span>**[TPS\_STDT\_00139] AUTOSAR Standardized References of Meta-Class** d Within the context of a given AUTOSAR Meta-Class all inherited and owned references that are not marked with «atpDerived» or «atpAbstract» may be tailored. The reference to the reference is established via the name of the reference. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

Note: in the context of this specification a reference is a UML property that has a type that is NOT marked with a stereotype «primitive» or «enumeration» and aggrega-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-134-1"></span>**8.4.4.3 Additional Validation Semantics for Reachable Elements**

[tyRestrictionWithSeverity](#page-109-1). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

AbstractVariationRestriction RestrictionWithSeverity

RestrictionWithSeverity

AbstractMultiplicityRestriction RestrictionWithSeverity

MultiplicityRestrictionWithSeverity

+multiplicityRestriction 0..1

+variationRestriction 0..1

0..1

0..1

reference.

0..1 aggr Specifies the severity of unresolved references.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

0..1

+multiplicityRestriction

+variationRestriction

+unresolvedReferenceRestriction

<span id="page-135-4"></span>**Figure 8.22: Tailoring of References**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Base ARObject*, *[AttributeTailoring](#page-129-4)*, *[DataFormatElementReference](#page-113-3)*, *[DataFormatElementScope](#page-113-4)*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*, *[SpecElementReference](#page-104-2)*, *[SpecElementScope](#page-106-2)*

typeTailoring [ClassTailoring](#page-123-1) \* aggr Local class tailoring for content that is referenced by this

**Table 8.35: ReferenceTailoring**

<span id="page-135-7"></span>**[constr\_2622] The [shortName](#page-225-0) of [ReferenceTailoring](#page-135-4) shall match the name of an AUTOSAR specified reference of the meta-class** d The [shortName](#page-225-0) of [Ref](#page-135-4)[erenceTailoring](#page-135-4) shall match the name of an AUTOSAR specified reference of the

<span id="page-135-3"></span>**[TPS\_STDT\_00169] Handling of unresolved references** d If a reachable object defines an unresolved reference that is referenced by this [ReferenceTailoring](#page-135-4) then the [unresolvedReferenceRestriction](#page-135-6) specifies the severity of this violation. c

— AUTOSAR CONFIDENTIAL —

<span id="page-135-1"></span>**8.4.5.3 Additional Validation Semantics for Reachable Elements**

VariationRestrictionWithSeverity

UnresolvedReferenceRestrictionWithSeverity

DataFormatElementScope

Identifiable ClassContentConditional

AttributeTailoring

+attributeTailoring 0..\*

+classContent 0..\*

+typeTailoring 0..\*

*Class* **ReferenceTailoring**

unresolved Reference Restriction

meta-class). c*()*

<span id="page-135-2"></span>*[\(RS\\_STDT\\_00121\)](#page-18-1)*

136 of 239

*Note* Tailoring of Non-Containment References.

<span id="page-135-6"></span><span id="page-135-5"></span>[UnresolvedReference](#page-237-3) [RestrictionWithSeverity](#page-237-3)

<span id="page-135-0"></span>**8.4.5.2 Additional Constraints**

*Attribute Type Mul. Kind Note*

ClassTailoring

ReferenceTailoring

> Identifiable Paginateable Traceable

RequirementsTracing:: TraceableText

+constraint

0..1

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**[TPS\_STDT\_00119] Validation Semantics of [ClassTailoring](#page-123-1).[multiplici](#page-123-6)[tyRestriction](#page-123-6) in the context of [ReferenceTailoring](#page-135-4).[typeTailoring](#page-135-5)** d If the [ClassTailoring](#page-123-1) is directly aggregated by [ReferenceTailoring](#page-135-4).[type-](#page-135-5)[Tailoring](#page-135-5) then the [MultiplicityRestrictionWithSeverity](#page-109-1) is evaluated for each instance of the tailored reference individually. I.e. for each instance of the tailored reference, the number of referenced objects which are an instance of the tailored meta class is determined and evaluated with respect to the [Multiplici-](#page-109-1)

<span id="page-136-3"></span>**[TPS\_STDT\_00147] Purpose of [ConstraintTailoring](#page-137-5)** d The [ConstraintTai](#page-137-5)[loring](#page-137-5) specifies if the referenced Constraint is enabled for this [DataExchange-](#page-100-0)

<span id="page-136-2"></span>**[TPS\_STDT\_00111] AUTOSAR Standardized Constraints** d Constraints are Specification Elements that have an ID that starts with 'constr\_'. A complete list of constraints is available in document AUTOSARModelConstraints [\[21\]](#page-9-3). c*[\(RS\\_STDT\\_00108,](#page-17-1)*

Identifiable

**Figure 8.23: Tailoring of Constraints**

— AUTOSAR CONFIDENTIAL —

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

ClassContentConditional

+classContent 0..\*

+constraintTailoring 0..\*

[tyRestrictionWithSeverity](#page-109-1). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

DataFormatTailoring ClassTailoring

+classTailoring 0..\*

+constraintTailoring

0..\*

See also example [A.2.](#page-159-1)

<span id="page-136-1"></span>**8.4.6.1 Description**

*[RS\\_STDT\\_00122\)](#page-18-4)*

137 of 239

<span id="page-136-0"></span>**8.4.6 Tailoring of Constraints**

[Point](#page-100-0). c*[\(RS\\_STDT\\_00108\)](#page-17-1)*

*Class* **ConstraintTailoring**

<span id="page-137-0"></span>**8.4.6.2 Additional Constraints**

<span id="page-137-4"></span>*[\(RS\\_STDT\\_00108,](#page-17-1) [RS\\_STDT\\_00121\)](#page-18-1)*

<span id="page-137-2"></span>*[\(RS\\_STDT\\_00108,](#page-17-1) [RS\\_STDT\\_00121\)](#page-18-1)*

*[\(RS\\_STDT\\_00108,](#page-17-1) [RS\\_STDT\\_00121\)](#page-18-1)*

evaluation of the constraint:

correct trigger.

138 of 239

none

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Base ARObject*, *[DataFormatElementReference](#page-113-3)*, *[DataFormatElementScope](#page-113-4)*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

constraint [TraceableText](#page-32-0) 0..1 ref Reference to custom specification of constraint.

<span id="page-137-1"></span>**8.4.6.3 Additional Validation Semantics for Reachable Elements**

**[TPS\_STDT\_00125] Trigger for Evaluation of Constraints** d

<span id="page-137-5"></span>not in scope, then the constraint is disabled.

*Attribute Type Mul. Kind Note*

*Note* Tailoring of constraints. If a constraint is in scope, then the severity defines its Error Severity Level. If it is

**Table 8.36: ConstraintTailoring**

<span id="page-137-3"></span>**[TPS\_STDT\_00164] Semantics of a Constraint that is out of Scope** d If [Con](#page-137-5)[straintTailoring](#page-137-5).[inScope](#page-106-3) = false then the referenced constraint is disabled. c

**[TPS\_STDT\_00165] Semantics of Constraint that is in Scope** d If [Constraint-](#page-137-5)[Tailoring](#page-137-5).[inScope](#page-106-3) = true then the referenced constraint is evaluated. c

The context in which a [ConstraintTailoring](#page-137-5) is specified defines the trigger for the

able instances of the tailored meta class which fullfill the condition.

• If a [ConstraintTailoring](#page-137-5) is aggregated via [ClassContentCondi](#page-124-2)[tional](#page-124-2).[constraintTailoring](#page-124-5) then the constraint is only evaluated for reach-

• If a [ConstraintTailoring](#page-137-5) is aggregated via [DataFormatTailoring](#page-205-2).[con](#page-205-4)[straintTailoring](#page-205-4) then no explicit hint on instances of classes which trigger the evaluation are provided. It is up to the tool implementer to decide on the

Therefore, the author of a Profile of Data Exchange Point should attach [ConstraintTailoring](#page-137-5)s to [ClassTailoring](#page-123-1)s whenever this is possible. c

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*[Referrable](#page-220-0)*, *[Referrable](#page-225-1)*, *[RestrictionWithSeverity](#page-108-6)*, *[SpecElementReference](#page-104-2)*, *[SpecElementScope](#page-106-2)*

> Identifiable SdgElementWithGid

SdgClass

+ extendsMetaClass: MetaClassName [0..1]

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+ caption: Boolean [0..1]

+sdgClass 0..\*

ARElement

+sdgClass 0..1

SdgDef tags atp.recommendedPackage = SdgDefs

<span id="page-138-4"></span>**Figure 8.24: Tailoring of Usage of Special Data Groups**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

*Base ARObject*, *[DataFormatElementReference](#page-113-3)*, *[DataFormatElementScope](#page-113-4)*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

<span id="page-138-5"></span>sdgClass [SdgClass](#page-229-1) 0..1 ref Specification of the structure of the Special Data Group. **Table 8.37: SdgTailoring**

<span id="page-138-6"></span>**[constr\_2623] Referenced [SdgClass](#page-229-1) shall be part of a [SdgDef](#page-229-0) that is referenced by the [Baseline](#page-101-0)** d Referenced [SdgClass](#page-229-1) shall be part of a [SdgDef](#page-229-0) that is referenced

— AUTOSAR CONFIDENTIAL —

by the [Baseline](#page-101-0) of this Profile of Data Exchange Point. c*()*

*[Referrable](#page-220-0)*, *[Referrable](#page-225-1)*, *[RestrictionWithSeverity](#page-108-6)*, *[SpecElementReference](#page-104-2)*, *[SpecElementScope](#page-106-2)*

*Note* Describes if the referenced Sdg may be attached to the current class.

*Attribute Type Mul. Kind Note*

<span id="page-138-0"></span>**8.4.7 Tailoring of Special Data Groups**

<span id="page-138-3"></span>**[TPS\_STDT\_00132] Purpose of [SdgTailoring](#page-138-4)** d [SdgTailoring](#page-138-4) specifies if a [SdgClass](#page-229-1) (Sdg with a specific gid and structure) may be added to a given Meta-

> DataFormatElementScope RestrictionWithSeverity

Identifiable ClassContentConditional

SdgTailoring

ClassTailoring

+classContent 0..\*

+sdgTailoring 0..\*

<span id="page-138-1"></span>**8.4.7.1 Description**

Class. c*[\(RS\\_STDT\\_00116\)](#page-17-9)*

*Class* **SdgTailoring**

<span id="page-138-2"></span>**8.4.7.2 Additional Constraints**

<span id="page-139-0"></span>**8.4.7.3 Additional Validation Semantics for Reachable Elements**

<span id="page-139-1"></span>**8.4.8 Description of Special Data Group Definitions**

Identifiable SdgElementWithGid

+sdgConstraint 0..\*

Identifiable Paginateable Traceable TraceableText

SdgForeignReference

SdgForeignReferenceWithVariation

AbstractVariationRestriction + validBindingTime: FullBindingTimeEnum [0..\*]

**Figure 8.25: Special Data Group Definition**

— AUTOSAR CONFIDENTIAL —

<span id="page-139-3"></span>+ variation: Boolean [0..1]

SdgAbstractForeignReference + destMetaClass: MetaClassName [0..1]

+attribute 0..\* {ordered}

scribed in [TPS\_GST\_00374]ff in [\[7\]](#page-8-6).

ARElement SdgDef

SdgClass

+ extendsMetaClass: MetaClassName [0..1]

0..1

SdgReference

SdgElementWithGid SdgAggregationWithVariation

+ caption: Boolean [0..1]

+subSdg 0..1

140 of 239

+sdgClass 0..\*

+destSdg

*[\(RS\\_STDT\\_00121\)](#page-18-1)*

<span id="page-139-2"></span>**[TPS\_STDT\_00167] Semantics of SdgTailoring that is in scope** d If [SdgTailor](#page-138-4)[ing](#page-138-4).[inScope](#page-106-3) == true then Sdg structure of instance of the tailored class shall be evaluated against the structure that is specified by the referenced [SdgClass](#page-229-1). c

The Special Data Group Definition [SdgDef](#page-229-0) specifies the structure of special data group extensions. For a quick overview see figure [8.25.](#page-139-3) More detailed information is de-

> Identifiable SdgAttribute

AbstractMultiplicityRestriction + lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

SdgElementWithGid

+ max: Limit [0..1]

+ min: Limit [0..1]

AbstractValueRestriction

+ maxLength: PositiveInteger [0..1]

+ minLength: PositiveInteger [0..1] + pattern: RegularExpression [0..1]

SdgPrimitiveAttributeWithVariation

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

SdgAbstractPrimitiveAttribute

SdgPrimitiveAttribute

<span id="page-140-0"></span>**8.4.9 Description of Custom Constraints**

Custom constraints are documented as [TraceableText](#page-32-0) with category==CONSTRAINT\_ITEM as defined in [\[TPS\\_STDT\\_00059\]](#page-25-0) and [\[constr\\_2540\]](#page-25-2)

<span id="page-140-3"></span>**8.4.9.3 Additional Validation Semantics for Reachable Elements**

<span id="page-140-4"></span>**8.5 Default Values in Profiles of Data Exchange Point**

<span id="page-140-5"></span>declare the default values of the latest AUTOSAR releases.

• [inScope](#page-106-3) (see [\[TPS\\_STDT\\_00190\]](#page-141-4))

• [inScope](#page-106-3) (see [\[TPS\\_STDT\\_00195\]](#page-143-0))

c*[\(RS\\_STDT\\_00105,](#page-16-3) [RS\\_STDT\\_00106\)](#page-16-4)*

• [validationRoot](#page-124-1) (see [\[TPS\\_STDT\\_00196\]](#page-141-5))

• [multiplicityRestriction](#page-123-6) (see [\[TPS\\_STDT\\_00197\]](#page-141-6))

• [multiplicityRestriction](#page-129-5) (see [\[TPS\\_STDT\\_00198\]](#page-143-1))

• [variationRestriction](#page-129-6) (see [\[TPS\\_STDT\\_00199\]](#page-144-0))

• [defaultValueHandling](#page-132-3) (see [\[TPS\\_STDT\\_00204\]](#page-146-1))

Additionally, it specifies the default values of [AttributeTailoring](#page-129-4)s:

• [variationRestriction](#page-123-5) (see [\[TPS\\_STDT\\_00200\]](#page-142-0))

This chapter describes rules for default values in Profile of Data Exchange Points which apply if a Profile does not explicitly specify that information. In addition to these rules AUTOSAR provides Baseline Profiles in [\[22\]](#page-9-4) which explicity

**[TPS\_STDT\_00191] Purpose of Baseline Profile of Data Exchange**

A Baseline Profile of Data Exchange Point is a Profile of Data Exchange Point that explicitly models the following default values of [ClassTai-](#page-123-1)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-140-1"></span>**8.4.9.1 Description**

none

none

**Point** d

[loring](#page-123-1)s:

141 of 239

<span id="page-140-2"></span>**8.4.9.2 Additional Constraints**

<span id="page-141-0"></span>**8.5.1 Default Values in [SpecificationScope](#page-117-1)**

not relevant for the Data Exchange Point.

*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)*

c*[\(RS\\_STDT\\_00102,](#page-16-0) [RS\\_STDT\\_00103\)](#page-16-1)*

<span id="page-141-1"></span>**8.5.2 Default Values in [DataFormatTailoring](#page-205-2)**

**[TPS\_STDT\_00190] Default Scope of concrete Meta Classes** d

Class (see also [TPS\_GST\_00051] in [\[7\]](#page-8-6)). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

Specification that contains it.

change Point by default.

dation by default.

<span id="page-141-6"></span>*[\(RS\\_STDT\\_00106\)](#page-16-4)*

142 of 239

<span id="page-141-2"></span>contained elements.

<span id="page-141-4"></span>mat.

The following rules define the default scope of AUTOSAR Specifications and their

If [SpecificationDocumentScope](#page-118-2).[inScope](#page-106-3) is not explicitly specified for an AUTOSAR Specification then that AUTOSAR Specification is considered as

Default value of [SpecificationDocumentScope](#page-118-2).[inScope](#page-106-3) is false. c

Default value of [DocumentElementScope](#page-118-1).[inScope](#page-106-3) is [SpecificationDocu](#page-118-2)[mentScope](#page-118-2).[inScope](#page-106-3) of the AUTOSAR Specification that contains the element.

The following rules define default scope and restrictions with respect to the Data For-

If [ConcreteClassTailoring](#page-124-0).[inScope](#page-106-3) is not explicitly specified for a Meta Class then instances of that Meta Class are considered as not relevant for the Data Ex-

Default value of [ConcreteClassTailoring](#page-124-0).[inScope](#page-106-3) is false. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

If [ConcreteClassTailoring](#page-124-0).[validationRoot](#page-124-1) is not explicitly specified for a Meta Class then instances of that Meta Class are no root elements for the vali-

Default value of [ConcreteClassTailoring](#page-124-0).[validationRoot](#page-124-1) is false. c

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**[TPS\_STDT\_00197] Default [multiplicityRestriction](#page-123-6) of Meta Classes** d If attributes of [ClassTailoring](#page-123-1).[multiplicityRestriction](#page-123-6) are not explicitly specified for a Meta Class then the default values as defined in table [8.38](#page-142-1) apply by default. Note that the default values depend on the life cycle status of the Meta

<span id="page-141-5"></span>**[TPS\_STDT\_00196] Default Validation Root of concrete Meta Classes** d

<span id="page-141-3"></span>**[TPS\_STDT\_00193] Default Scope of AUTOSAR Specification Elements** d If [DocumentElementScope](#page-118-1).[inScope](#page-106-3) is not explicitly specified for an element in an AUTOSAR Specification then that element has the same scope as the AUTOSAR

**[TPS\_STDT\_00192] Default Scope of AUTOSAR Specifications** d

<span id="page-142-1"></span>**Life cycle status of concrete Meta** **Default value of [ClassTailoring](#page-123-1). [multiplicityRestric-](#page-123-6)** **Description**

**[tion](#page-123-6)**

**.[lowerMultiplicity](#page-110-5)**

**.[upperMultiplicity](#page-110-4)**

**.[upperMultiplicityInfinite](#page-110-6)**

<span id="page-142-2"></span>(see also [TPS\_GST\_00182] in [\[7\]](#page-8-6)). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

**.[variation](#page-110-7)**

**vh.latestBindingTime**

systemDesignTime true

codeGenerationTime true

preCompileTime true

linkTime true

143 of 239

**of Meta Class**

**.[severity](#page-108-7)**

draft 0 0 n/a info Info Message if draft classes are used

valid 0 n/a true info No restrictions. Any number of this class may occur.

<span id="page-142-0"></span>**[TPS\_STDT\_00200] Default [variationRestriction](#page-123-5) of Meta Classes** d

**Default value of**

blueprintDerivationTime true blueprintDerivationTime error

**Table 8.38: Default Multiplicity Restrictions of Meta Classes**

If a meta class is marked with stereotype «atpVariation» (see [TPS\_GST\_00189] in [\[7\]](#page-8-6)) and attributes of [ClassTailoring](#page-123-1).[variationRestriction](#page-123-5) are not explicitly specified then the default values as defined in table [8.39](#page-142-2) apply by default. Note that the default values depend on the vh.latestBindingTime of the Meta Attribute

**[ClassTailoring](#page-123-1).[variationRestriction](#page-123-5)**

blueprintDerivationTime, systemDesignTime error

blueprintDerivationTime, systemDesignTime, codeGenerationTime

blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime

blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime **.[severity](#page-108-7)**

error

error

error

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**.[validBindingTime](#page-110-8)**

5

— AUTOSAR CONFIDENTIAL —

obsolete 0 0 n/a warning Warning message if obsolete classes are used preliminary 0 0 n/a info Info Message if preliminary classes are used removed 0 0 n/a error Error Message if removed classes are used

**Class**

**.[severity](#page-108-7)**

error

Multiplicity is not restricted. Same rules [1](#page-0-0)apply as in

5

AUTOSAR XSD Schema [\[23\]](#page-9-5):

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

attribute is tagged with

4

**.[validBindingTime](#page-110-8)**

postBuild

**Table 8.39: Default Variation Restriction of Meta Classes**

If [AttributeTailoring](#page-129-4).[inScope](#page-106-3) is not explicitly specified for a Meta Attribute then occurrences of that Attribute are considered as not relevant for the Data Ex-

<span id="page-143-1"></span>**[TPS\_STDT\_00198] Default [multiplicityRestriction](#page-129-5) of Meta Attributes** d If attributes of [AttributeTailoring](#page-129-4).[multiplicityRestriction](#page-129-5) are not explicitly specified for a Meta Attribute then the default values as defined in table [8.40](#page-143-2) apply by default. Note that the default values depend on the life cycle status of the

Default value of [AttributeTailoring](#page-129-4).[inScope](#page-106-3) is false. c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

Meta Attribute (see also [TPS\_GST\_00051] in [\[7\]](#page-8-6)). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

**.[severity](#page-108-7)**

**if**

5

— AUTOSAR CONFIDENTIAL —

**[ClassTailoring](#page-123-1).[variationRestriction](#page-123-5)**

blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime,

**Description**

**Default value of**

**.[variation](#page-110-7)**

<span id="page-143-0"></span>**[TPS\_STDT\_00195] Default Scope of Meta Attributes** d

**Default value of [AttributeTailoring](#page-129-4).**

**.[upperMultiplicityInfinite](#page-110-6)**

**[multiplicityRestriction](#page-129-5)**

**.[upperMultiplicity](#page-110-4)**

valid (lower) (upper) (upperInf) info

**vh.latestBindingTime**

postBuild true

**of Meta Class**

change Point by default.

**.[lowerMultiplicity](#page-110-5)**

<span id="page-143-2"></span>**Life cycle status of Meta Attribute**

4

.[lowerMultiplicity](#page-110-5) = lower multiplicity of attribute

(upper multiplicity of attribute in the meta model is

(attribute is not marked with xml.attribute=true and it is owned by a class that is marked with stereotypes

.[upperMultiplicity](#page-110-4) = upper multiplicity as defined in meta model **and** .[upperMultiplicityInfinite](#page-110-6) =

'xml.enforceMinMultiplicity=true'

as defined in the meta model.

«atpMixed» or «atpMixed»)

.[upperMultiplicity](#page-110-4) = n/a **and** .[upperMultiplicityInfinite](#page-110-6) = true

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

.[lowerMultiplicity](#page-110-5) = 0

4

**.[severity](#page-108-7)**

draft 0 0 n/a info Info Message if draft attribute is used

obsolete 0 0 n/a warning Warning message if obsolete attribute is used preliminary 0 0 n/a info Info Message if preliminary attribute is used removed 0 0 n/a error Error Message if removed attribute is used

**Table 8.40: Default Multiplicity Restrictions of Meta Attributes**

<span id="page-144-0"></span>**[TPS\_STDT\_00199] Default [variationRestriction](#page-129-6) of Meta Attributes** d If attributes of [AttributeTailoring](#page-129-4).[variationRestriction](#page-129-6) are not explicitly specified for a Meta Attribute then the default values as defined in table [8.41](#page-145-1) apply by default. Note that the default values depend on the vh.latestBindingTime of

the Meta Attribute (see also [TPS\_GST\_00182] in [\[7\]](#page-8-6)). c*[\(RS\\_STDT\\_00106\)](#page-16-4)*

— AUTOSAR CONFIDENTIAL —

**Description**

**then**

**else**

**if**

infinite) **or**

**then**

**else**

n/a.

**Default value of [AttributeTailoring](#page-129-4).**

**.[upperMultiplicityInfinite](#page-110-6)**

**[multiplicityRestriction](#page-129-5)**

**.[upperMultiplicity](#page-110-4)**

**Life cycle status of Meta Attribute**

145 of 239

**.[lowerMultiplicity](#page-110-5)**

**.[severity](#page-108-7)**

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

**Attribute Default Value**

**if**

**then**

**else** .\*

**then**

**else if**

that is not +INF

**if**

**[tion](#page-132-5)** d

<span id="page-145-2"></span>model. c*[\(RS\\_STDT\\_00113\)](#page-17-4)*

[pattern](#page-109-4)

[max](#page-109-5)

146 of 239

**Default value of**

blueprintDerivationTime true {blueprintDerivationTime} error

**.[variation](#page-110-7)**

**[AttributeTailoring](#page-129-4).[variationRestriction](#page-129-6)**

{blueprintDerivationTime, systemDesignTime} error

{blueprintDerivationTime, systemDesignTime, codeGenerationTime}

{blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime}

{blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime}

{blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime,

the type of the primitive attribute specifies xml.xsd.pattern

the type of the primitive attribute specifies xml.xsd.maxInclusive

the type of the primitive attribute specifies xml.xsd.maxExclusive 5

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

value of xml.xsd.maxInclusive with [intervalType](#page-219-3)=closed

postBuild}

**Table 8.41: Default Variation Restriction of Meta Attributes**

<span id="page-145-0"></span>**[TPS\_STDT\_00203] Default [PrimitiveAttributeTailoring](#page-132-2).[valueRestric-](#page-132-5)**

If attributes of [PrimitiveAttributeTailoring](#page-132-2).[valueRestriction](#page-132-5) are not explicitly specified for a primitive Attribute then the default values as defined in table [8.42](#page-145-2) apply by default. In other words: By default the ValueRestriction of a primitive attribute semantically equals the declaration of its primitive type in the AUTOSAR meta

value of xml.xsd.pattern

5

— AUTOSAR CONFIDENTIAL —

**.[validBindingTime](#page-110-8)**

4

+INF with [intervalType](#page-219-3)=infinite

-INF with [intervalType](#page-219-3)=infinite

value of xml.xsd.maxLength

value of xml.xsd.minLength

**Table 8.42: Default Values of Value Restrictions**

<span id="page-146-1"></span>**[TPS\_STDT\_00204] Default [PrimitiveAttributeTailoring](#page-132-2).[defaultValue-](#page-132-3)**

If attribute [PrimitiveAttributeTailoring](#page-132-2).[defaultValueHandling](#page-132-3) is not explicitly specified for a primitive Attribute then the no default values are applied by

Default value of [PrimitiveAttributeTailoring](#page-132-2).[defaultValueHandling](#page-132-3) is

<span id="page-146-2"></span>**[TPS\_STDT\_00207] Default [ReferenceTailoring](#page-135-4).[unresolvedReferenceRe-](#page-135-6)**

If [ReferenceTailoring](#page-135-4).[unresolvedReferenceRestriction](#page-135-6) or [Referenc](#page-135-4)[eTailoring](#page-135-4).[unresolvedReferenceRestriction](#page-135-6).[severity](#page-108-7) are not defined then the default value of [ReferenceTailoring](#page-135-4).[unresolvedReferenceRestric-](#page-135-6)

This section describes the meaning of compatibility of Profiles of Data Exchange Points and defines generic rules for evaluating the compatibility of profiles.

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

that is not +INF

that is not -INF

that is not -INF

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

4

value of xml.xsd.maxExclusive with [intervalType](#page-219-3)=open

the type of the primitive attribute specifies xml.xsd.minInclusive

the type of the primitive attribute specifies xml.xsd.minExclusive

value of xml.xsd.minInclusive with [intervalType](#page-219-3)=closed

value of xml.xsd.minExclusive with [intervalType](#page-219-3)=open

the type of the primitive attribute specifies xml.xsd.maxLength

the type of the primitive attribute specifies xml.xsd.minLength

**Attribute Default Value**

[min](#page-109-6)

[maxLength](#page-109-7)

[minLength](#page-109-8)

**[Handling](#page-132-3)** d

**[striction](#page-135-6)** d

147 of 239

<span id="page-146-0"></span>**8.6 Compatibility**

default.

[severity](#page-108-7) error

noDefault. c*[\(RS\\_STDT\\_00111\)](#page-17-7)*

[tion](#page-135-6).[severity](#page-108-7) is error. c*[\(RS\\_STDT\\_00111\)](#page-17-7)*

Compatibility is a measure for the level of interoperability risk. When evaluating the compatibility of a producer's and consumer's profile, a workflow is assumed where both, the producer and consumer, validate an artifact against their individual profiles. A compatibility analysis shall answer the question "What interoperability issues might arise if an Autosar Model passes the producer's validation and is imported on the consumer's side?" Problems can occur, for example, if the consumer's profile is more restrictive than the producer's profile. On the other hand, an issue on the producer side may not necessarily result in a problem on the consumer side, for example, if only

• Note, the compatibility of Profiles of Data Exchange Points does not guarantee the absence of any interoperability issues. This compatibility however

• On the other hand, the incompatibility of Profiles of Data Exchange Points does not necessarily imply the presence of interoperability issues. This

Potential interoperability risks are identified using the following iterative approach. The approach focuses on early identification of incompatibilities with a high risk of producing interoperability issues. The following steps refer to the effective representation of

1. Compare the high level descriptions in [DataExchangePoint](#page-100-0).[longName](#page-220-1), [DataExchangePoint](#page-100-0).[desc](#page-216-2) and [DataExchangePoint](#page-100-0).[introduction](#page-216-0) in order to understand if the Profile of Data Exchange Points actually fit to each other with respect to the intended step in the Autosar Methodology. This is a fully manual step. If the profiles relate to completely different steps in the methodology, then an expert discussion about the methodological integration is

2. Compare the [Baseline](#page-101-0)s according to the rules defined in [\[TPS\\_STDT\\_00183\]](#page-149-4). If the [Baseline](#page-101-0)s are compatible then we can continue with the following steps. Otherwise, special caution is required, since specification items, constraints, meta model elements, etc. might have been added, removed or changed in the [Baseline](#page-101-0)s. Thus, in addition to the descriptions in the following steps, it is required to figure out if the changes between the baselines actually affect the

3. Identify matching [SpecElementReference](#page-104-2) elements. The key for matching of standardized Specification Elements is the relative [shortName](#page-225-0) path that is relative to the [DataExchangePoint](#page-100-0). The key for matching custom Specification Elements is the absolute [shortName](#page-225-0) path of the referenced custom

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

incompatibility however is an indicator for a high interoperability risk.

<span id="page-147-0"></span>**[TPS\_STDT\_00110] Identification of Potential Interoperability Issues** d

is an indicator for a low overall interoperability risk.

compared Profile of Data Exchange Points.

the profiles as specified in [\[TPS\\_STDT\\_00106\]](#page-111-2).

required.

element.

148 of 239

a subset of the data is consumed.

(a) If there is no matching [SpecElementReference](#page-104-2) in the other profile, then expert discussion is needed. This can for instance happen if profiles with incompatible [Baseline](#page-101-0)s are compared or if custom extensions are used.

4. Identify not relevant elements: Elements that are not relevant ([SpecEle](#page-106-2)[mentScope](#page-106-2).[inScope](#page-106-3)==false) in both profiles result in low risk for interoperability

(a) Compare [SpecificationDocumentScope](#page-118-2).[inScope](#page-106-3) as defined in [\[TPS\\_STDT\\_00128\]](#page-149-2) and [\[TPS\\_STDT\\_00160\]](#page-149-3). Experts should discuss the

(a) Compare [ConcreteClassTailoring](#page-124-0).[inScope](#page-106-3) as defined in [\[TPS\\_STDT\\_00101\]](#page-150-1). Experts should discuss the identified incompatibilities. Suspect [ConcreteClassTailoring](#page-124-0)s are analyzed in the next

(b) Compare [ConcreteClassTailoring](#page-124-0).[validationRoot](#page-124-1)s. Expert dis-

(c) Compare [ClassTailoring](#page-123-1).[multiplicityRestriction](#page-123-6) [\[TPS\\_STDT\\_00210\]](#page-152-2) and [ClassTailoring](#page-123-1).[variationRestriction](#page-123-5)s [\[TPS\\_STDT\\_00201\]](#page-152-0). Experts should discuss the identified incompatibilities. Incompatible restrictions with [severity](#page-108-7)==error in the consumer's profile should be handled first, followed by restrictions with [severity](#page-108-7)==warning

(d) Compare [ClassTailoring](#page-123-1).[classContent](#page-123-7) [\[TPS\\_STDT\\_00135\]](#page-150-2). Two [ClassContentConditional](#page-124-2) match if the [condition](#page-124-3) is equal. Experts should discuss if there is no match in the other profile or if incompatibilities

(e) Compare [ClassContentConditional](#page-124-2).[attributeTailoring](#page-124-6)s [\[TPS\\_STDT\\_00131\]](#page-151-0)[\[TPS\\_STDT\\_00133\]](#page-151-1)[\[TPS\\_STDT\\_00134\]](#page-151-2), [Class-](#page-124-2)[ContentConditional](#page-124-2).[constraintTailoring](#page-124-5)s [\[TPS\\_STDT\\_00209\]](#page-151-4) and [ClassContentConditional](#page-124-2).[sdgTailoring](#page-124-7)s [\[TPS\\_STDT\\_00209\]](#page-151-4). Experts should discuss the identified incompatibilities. Incompatible restrictions with [severity](#page-108-7)==error in the consumer's profile should be handled first, followed by restrictions with [severity](#page-108-7)==warning and restrictions with

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

(b) Otherwise: continue with next steps.

issues and are ignored in further analysis.

identified incompatibilities.

steps.

are identified.

[severity](#page-108-7)==info.

c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

149 of 239

5. Analyze the [SpecificationScope](#page-117-1) (see also section 8.6.2):

6. Analyze [DataFormatTailoring](#page-205-2) (see also section 8.6.3):

cussion is required if the values are not identical.

and restrictions with [severity](#page-108-7)==info.

[2](#page-149-5) and

<span id="page-149-0"></span>**8.6.1 Compatibility of [Baseline](#page-101-0)**

and

c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

<span id="page-149-6"></span>[8.43.](#page-149-6) c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

**producer**

changed between the revisions

150 of 239

**[SpecificationDocu](#page-118-2)[mentScope](#page-118-2).[inScope](#page-106-3) of**

**true** -

<span id="page-149-4"></span>**[TPS\_STDT\_00183] Compatibility of [Baseline](#page-101-0)s** d

<span id="page-149-1"></span>**8.6.2 Compatibility of [SpecificationScope](#page-117-1)**

Baselines are compatible if the following criteria are fulfilled

• [customSdgDef](#page-101-4)s refer to the same set of [SdgDef](#page-229-0)s.

• [standardRevision](#page-101-1)s specify the same revisions of Autosar standards

• [customSpecification](#page-101-3)s refer to the same set of custom [Documentation](#page-206-2)s

Otherwise the [Baseline](#page-101-0)s are not compatible and discussion by engineers is required.

[SpecificationDocumentScope](#page-118-2)s are incompatible if the attribute [inScope](#page-106-3) has different values. Further analysis of the contained [DocumentElementScope](#page-118-1)s is required if the specification is relevant in both profiles ([inScope](#page-106-3)==true). See also table

**false true**

**Table 8.43: Compatibility of [SpecificationDocumentScope](#page-118-2)**

[DocumentElementScope](#page-118-1)s are compatible if the attribute [inScope](#page-106-3) has the same

<span id="page-149-5"></span><sup>2</sup>Different [standardRevision](#page-101-1)s do not automatically result in problems with respect to tool interoperability. Especially, in case the Data Exchange Point relates to parts of the standard that have not

— AUTOSAR CONFIDENTIAL —

**[SpecificationDocumentScope](#page-118-2).[inScope](#page-106-3) of consumer** x = compatible, - = incompatible, ? = suspect

?

contained

required => see [\[TPS\\_STDT\\_00160\]](#page-149-3)

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

suspect, further analysis of

[DocumentElementScope](#page-118-1)s

<span id="page-149-2"></span>**[TPS\_STDT\_00128] Compatibility of [SpecificationDocumentScope](#page-118-2)s** d

**false** x -

<span id="page-149-3"></span>**[TPS\_STDT\_00160] Compatibility of [DocumentElementScope](#page-118-1)s** d

value. Otherwise it is incompatible. See also table [8.44.](#page-150-4) c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

**[DocumentElementScope](#page-118-1).[inScope](#page-106-3) of consumer** x = compatible, - = incompatible

**[ConcreteClassTailoring](#page-124-0).[inScope](#page-106-3) of consumer** x = compatible, - = incompatible, ? = suspect

?

Further analysis required

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**false true**

**Table 8.44: Compatibility of [DocumentElementScope](#page-118-1)**

[ConcreteClassTailoring](#page-124-0)s are compatible if both the consumer and producer consider the related class as not relevant. (i.e. [ConcreteClassTailoring](#page-124-0).[in-](#page-106-3)[Scope](#page-106-3)==false). They are incompatible if the values of [ConcreteClassTailor](#page-124-0)[ing](#page-124-0).[inScope](#page-106-3) are different. Further analysis is required if both the consumer and producer consider the related class as relevant. (i.e. [ConcreteClassTailoring](#page-124-0).[in-](#page-106-3)

**false true**

**Table 8.45: Compatibility of [ConcreteClassTailoring](#page-124-0)**

Otherwise further analysis is required. See also [\[TPS\\_STDT\\_00131\]](#page-151-0), [\[TPS\\_STDT\\_00133\]](#page-151-1), [\[TPS\\_STDT\\_00134\]](#page-151-2), [\[TPS\\_STDT\\_00209\]](#page-151-4) and

• [multiplicityRestriction](#page-129-5) is incompatible [\[TPS\\_STDT\\_00210\]](#page-152-2) **OR**

— AUTOSAR CONFIDENTIAL —

<span id="page-150-4"></span>**[DocumentElementScope](#page-118-1).[in-](#page-106-3)**

<span id="page-150-0"></span>**8.6.3 Compatibility of [DataFormatTailoring](#page-205-2)**

<span id="page-150-5"></span>[Scope](#page-106-3)=true). See also table [8.45.](#page-150-5) c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

**false** x -

• elements in [attributeTailoring](#page-124-6) do not match **OR**

• elements in [constraintTailoring](#page-124-5) do not match **OR**

<span id="page-150-3"></span>**[TPS\_STDT\_00136] Compatibility of [AttributeTailoring](#page-129-4)** d Two [AttributeTailoring](#page-129-4)s are considered to be incompatible if

<span id="page-150-2"></span>**[TPS\_STDT\_00135] Compatibility of [ClassContentConditional](#page-124-2)** d Two [ClassContentConditional](#page-124-2)s are considered to be incompatible if

**[ConcreteClassTailor-](#page-124-0)**

**true** -

• [condition](#page-124-3) is not equivalent **OR**

[\[TPS\\_STDT\\_00208\]](#page-151-3). c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

151 of 239

• elements in [sdgTailoring](#page-124-7) do not match

**[ing](#page-124-0).[inScope](#page-106-3) of producer**

**false** x **true** - x

<span id="page-150-1"></span>**[TPS\_STDT\_00101] Compatibility of [ConcreteClassTailoring](#page-124-0)s** d

**[Scope](#page-106-3) of producer**

• [variationRestriction](#page-129-6) is incompatible [\[TPS\\_STDT\\_00201\]](#page-152-0)

<span id="page-151-0"></span>**[TPS\_STDT\_00131] Compatibility of [AggregationTailoring](#page-133-4)** d

• if they are incompatible according to [\[TPS\\_STDT\\_00136\]](#page-150-3) **OR**

If no incompatibilities were identified then it is considered as compatible. c

If no incompatibilities were identified then it is considered as compatible. c

Two [SdgTailoring](#page-138-4)s are considered to be compatible if their [sdgClass](#page-138-5) reference

Note: This definition of compatibility does not cover the case, where two [SdgClass](#page-229-1) definitions exist at different locations, but boil down to the equivalent [SdgClass](#page-229-1)es.

An interoperability risk exists if the severity of a constraint in the producer's profile is less than the severity in the consumer's profile. Another interoperability risk exists, if a custom constraint is referenced and the textual description is not identical in the

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-151-2"></span>**[TPS\_STDT\_00134] Compatibility of [PrimitiveAttributeTailoring](#page-132-2)** d

• if they are incompatible according to [\[TPS\\_STDT\\_00136\]](#page-150-3) **OR**

• if [valueRestriction](#page-132-5) [\[TPS\\_STDT\\_00205\]](#page-153-0) is incompatible

<span id="page-151-3"></span>**[TPS\_STDT\_00208] Compatibility of [ConstraintTailoring](#page-137-5)s** d

• if the elements in [typeTailoring](#page-133-5) are incompatible.

<span id="page-151-1"></span>**[TPS\_STDT\_00133] Compatibility of [ReferenceTailoring](#page-135-4)** d

• if the elements in [typeTailoring](#page-135-5) are incompatible **OR**

• if [unresolvedReferenceRestriction](#page-135-6) is incompatible

Two [PrimitiveAttributeTailoring](#page-132-2)s are incompatible

• if [defaultValueHandling](#page-132-3) is not the same **OR**

<span id="page-151-4"></span>**[TPS\_STDT\_00209] Compatibility of [SdgTailoring](#page-138-4)s** d

points to the same [SdgClass](#page-229-1). c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

This is accepted for simplicity of validation.

• if they are incompatible according to [\[TPS\\_STDT\\_00136\]](#page-150-3) **OR**

Two [AggregationTailoring](#page-133-4)s are incompatible

Two [ReferenceTailoring](#page-135-4)s are incompatible

c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

*[\(RS\\_STDT\\_00118\)](#page-18-0)*

*[\(RS\\_STDT\\_00118\)](#page-18-0)*

c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

producer's and consumer's profile. In both cases, expert discussion is needed. c

<span id="page-152-2"></span>**[TPS\_STDT\_00210] Compatibility of [MultiplicityRestrictionWithSever-](#page-109-1)**

[MultiplicityRestrictionWithSeverity](#page-109-1)s are compatible if the range that is specified by [lowerMultiplicity](#page-110-5) and [upperMultiplicity](#page-110-4)/[upperMultiplic](#page-110-6)[ityInfinite](#page-110-6) of the producer is fully covered by the range that is specified by the

> **0..0** x x x - - **0..1** - x x - - **0..\*** - - x - - **1..1** - x x x x **1..\*** - - x - x

> > **Table 8.46: Compatibility of Multiplicity Restrictions**

<span id="page-152-0"></span>**[TPS\_STDT\_00201] Compatibility of [VariationRestrictionWithSever-](#page-110-0)**

When evaluating the compatibility of [VariationRestrictionWithSeverity](#page-110-0)s the [variation](#page-110-7) attribute at the producer's and the consumer's side are compared in a first step. Table [8.47](#page-152-4) illustrates the outcome of this evaluation w.r.t. compatibility. c

**Table 8.47: Compatibility of Variation Restrictions**

<span id="page-152-1"></span>**[TPS\_STDT\_00202] Compatibility of [VariationRestrictionWithSever-](#page-110-0)**

In case the value of [VariationRestrictionWithSeverity](#page-110-0).[variation](#page-110-7) is true at both the producer's and the consumer's side, further evaluation of the [Vari](#page-110-0)[ationRestrictionWithSeverity](#page-110-0).[validBindingTime](#page-110-8) attribute is required. The [validBindingTime](#page-110-8) attributes at the producer's and the consumer's side are considered compatible if the the set of valid binding times of the producer is a subset

— AUTOSAR CONFIDENTIAL —

**Consumer**

**of the Producer false true false** compatible compatible

**Value of [VariationRestrictionWithSeverity](#page-110-0).[variation](#page-110-7) of the**

further evaluation of the

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[VariationRestrictionWith-](#page-110-0)[Severity](#page-110-0).[validBindingTime](#page-110-8) attribute is required. See [\[TPS\\_STDT\\_00202\]](#page-152-1)

**[MultiplicityRestrictionWithSeverity](#page-109-1) of Consumer** x = compatible, - = incompatible

**0..0 0..1 0..\* 1..1 1..\***

<span id="page-152-3"></span>consumer. See also table [8.46.](#page-152-3) c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

*[\(RS\\_STDT\\_00118\)](#page-18-0)*

**[Multiplici](#page-109-1)[tyRestriction-](#page-109-1)[WithSeverity](#page-109-1) of Producer**

**[ity](#page-110-0).[variation](#page-110-7)** d

<span id="page-152-4"></span>*[\(RS\\_STDT\\_00118\)](#page-18-0)*

**Value of [VariationRestric](#page-110-0)[tionWithSeverity](#page-110-0).[variation](#page-110-7)**

**[ity](#page-110-0).[validBindingTime](#page-110-8)** d

153 of 239

**true** incompatible

**[ity](#page-109-1)** d

of the set of valid binding times of the consumer. Otherwise the [validBindingTime](#page-110-8) attributes at the producer's and the consumer's side are considered incompatible. c

The compatibility of [ValueRestrictionWithSeverity](#page-109-0)s is calculated using the fol-

[ValueRestrictionWithSeverity](#page-109-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-109-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-109-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-109-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-109-0) is incompatible. Stop comparison.

<span id="page-153-1"></span>**[TPS\_STDT\_00206] Compatibility of [UnresolvedReferenceRestriction-](#page-237-3)**

For an existing reference attribute, the [UnresolvedReferenceRestrictionWith-](#page-237-3)[Severity](#page-237-3) defines the [severity](#page-108-7), if the given reference path cannot be resolved. An interoperability problem exists if the [UnresolvedReferenceRestriction-](#page-237-3)[WithSeverity](#page-237-3).[severity](#page-108-7) on the producer side is lower than the [Unresolve](#page-237-3)[dReferenceRestrictionWithSeverity](#page-237-3).[severity](#page-108-7) on the consumer side. c

<span id="page-153-2"></span><sup>3</sup>Note that this basically boils down to computing the intersection to the two languages describe by the two regular expressions and checking whether this intersection in equal to the language described by the regular expression at the producer's side. Since this is a rather complex check it is permissible that a validating tool simply performs a string comparison of the two pattern attributes and treats them

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

5. **if** any match to the regular expression defined in the [pattern](#page-109-4) attribute at the producer's side also yields a match to the regular expression defined in the [pat-](#page-109-4)

**then** [pattern](#page-109-4) is compatible. [ValueRestrictionWithSeverity](#page-109-0) is compatible

3. **if** [minLength](#page-109-8) of the producer >= [minLength](#page-109-8) of the consumer **then** [minLength](#page-109-8) is compatible. Continue with next attribute. **else**

4. **if** [maxLength](#page-109-7) of the producer <= [maxLength](#page-109-7) of the consumer **then** [maxLength](#page-109-7) is compatible. Continue with next attribute. **else**

**[TPS\_STDT\_00205] Compatibility of [ValueRestrictionWithSeverity](#page-109-0)** d

1. **if** [min](#page-109-6) of the producer >= [min](#page-109-6) of the consumer **then** [min](#page-109-6) is compatible. Continue with next attribute. **else**

2. **if** [max](#page-109-5) of the producer <= [max](#page-109-5) of the consumer **then** [max](#page-109-5) is compatible. Continue with next attribute. **else**

[tern](#page-109-4) attribute at the consumer's side[3](#page-153-2)

<span id="page-153-0"></span>*[\(RS\\_STDT\\_00118\)](#page-18-0)*

lowing algorithm:

**else**

c*[\(RS\\_STDT\\_00118\)](#page-18-0)*

**[WithSeverity](#page-237-3)** d

*[\(RS\\_STDT\\_00118\)](#page-18-0)*

154 of 239

as incompatible if the two strings are not equal

Note: Unresolved references may happen by mistake or intentionally. For example, unresolved references may be tolerated by the consumer, if the data is not needed for

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

the intended methodology step.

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

156 of 239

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

157 of 239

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

158 of 239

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

159 of 239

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

160 of 239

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Example [A.2](#page-159-1) specifies a [ClassTailoring](#page-123-1) that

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

161 of 239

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Example [A.3](#page-161-1) specifies [ClassTailoring](#page-123-1)s that express the following semantics:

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

162 of 239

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

163 of 239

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

164 of 239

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

165 of 239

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

166 of 239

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

Example [A.5](#page-165-1) specifies a [ClassTailoring](#page-123-1) that specifies the content model of an instance of SwDataDefProps if it attached to an ImplementationDataType with category VALUE or DATA\_REFERENCE as described in table "Allowed Attributes vs.

**Listing A.5: Example of Class Tailoring That Depends On the Value of an Attribute**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<VALUE-RESTRICTION>**

**</VALUE-RESTRICTION>**

**<SHORT-NAME>VALUE</SHORT-NAME>**

**</ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL> <CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<TYPE-TAILORINGS>**

**<CONDITION>**

**</CONDITION>**

167 of 239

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

168 of 239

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

169 of 239

**<SHORT-NAME>annotation</SHORT-NAME>**

**<SHORT-NAME>baseType</SHORT-NAME>**

**<SHORT-NAME>compuMethod</SHORT-NAME>**

**<SHORT-NAME>dataConstr</SHORT-NAME>**

**<SHORT-NAME>displayFormat</SHORT-NAME>**

**<SHORT-NAME>invalidValue</SHORT-NAME>**

**<SHORT-NAME>implementationDataType</SHORT-NAME>**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

Example [A.6](#page-169-1) specifies a [ClassTailoring](#page-123-1) that specifies the content model of a class that depends on the existence of an attribute: If there exists an NvBlockDescriptor.romBlock then NvBlockDescriptor.nvBlockNeeds.nRomBlocks

**Listing A.6: Example of Class Tailoring That Depends on Existence of Attribute**

**<L-2 L=**"EN"**>The input may contain a** 'NvBlockDescriptor'.**</L-2>**

**<UPPER-MULTIPLICITY-INFINITE>true</UPPER-MULTIPLICITY-INFINITE>**

**<L-2 L=**"EN"**>The input may contain a** 'romBlock'.**</L-2>**

**<L-2 L=**"EN"**>Content that is required if romBlock is defined</L-2>**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

170 of 239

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

171 of 239

**</CONCRETE-CLASS-TAILORING>**

**<SHORT-NAME>nRomBlocks</SHORT-NAME>**

**<L-2 L=**"EN"**>**'nRomBlocks' **must be present and and greater than** 0 **in case the enclosing NvBlockDescriptor has a romBlock**.**</L-2>**

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

172 of 239

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**</CONCRETE-CLASS-TAILORING>**

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[24\]](#page-9-6)).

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

174 of 239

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

175 of 239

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

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

176 of 239

system context for the selection / setting of a concrete variant.

<span id="page-176-0"></span>**C Change History**

<span id="page-176-2"></span>**C.1.1 Added Constraints**

<span id="page-176-1"></span>**C.1 Change History R4.0.3**

**Number Heading**

[\[constr\\_2540\]](#page-25-2) Tagged text category

[\[constr\\_2500\]](#page-76-7) PortInterfacess shall be of same kind

[constr\_2543] Specify a name pattern in blueprints

havior

[\[constr\\_2570\]](#page-49-5) No Blueprints in system descriptions [\[constr\\_2571\]](#page-49-4) Outgoing references from Blueprints

[\[TPS\\_STDT\\_00041\]](#page-39-0) Constraints may be Violated in Blueprints

[\[TPS\\_STDT\\_00048\]](#page-51-2) Express Decisions when Deriving Objects

[\[TPS\\_STDT\\_00050\]](#page-30-1) namePattern for AUTOSAR delivered Files

[\[TPS\\_STDT\\_00051\]](#page-50-0) Handling references when deriving objects from blueprints

[\[TPS\\_STDT\\_00044\]](#page-54-0) Transferring VariationPoint [\[TPS\\_STDT\\_00045\]](#page-54-1) Transferring Objects in General [\[TPS\\_STDT\\_00046\]](#page-54-2) Configuration dependent properties

[\[TPS\\_STDT\\_00047\]](#page-51-1) Ignore Blueprint Attributes

[\[TPS\\_STDT\\_00049\]](#page-66-2) Blueprinting Enumerators

[\[TPS\\_STDT\\_00043\]](#page-71-6) Blueprinting LifeCycleDefinitionGroups

[\[constr\\_2565\]](#page-26-3) Trace shall not be nested

<span id="page-176-3"></span>**C.1.2 Added Specification Items**

**Number Heading** [\[TPS\\_STDT\\_00037\]](#page-60-4) Port Direction [\[TPS\\_STDT\\_00038\]](#page-33-1) Life Cycle Support [\[TPS\\_STDT\\_00040\]](#page-59-0) Influence of ECUC

177 of 239

[\[constr\\_2554\]](#page-48-3) Derived objects shall match the blueprints

jects

[\[constr\\_2526\]](#page-76-3) PortInterfaces need to be compatible to the blueprints [\[constr\\_2527\]](#page-76-4) Blueprints shall live in package of a proper category

erence proper PortInterfaces

[\[constr\\_2553\]](#page-49-3) shortName shall follow the pattern defined in the Blueprint

[constr\_2555] Derived objects may have more attributes than the blueprints

[\[constr\\_2564\]](#page-52-0) VariationPoint in Blueprints of PackageableElements

[\[constr\\_2566\]](#page-48-4) Blueprintmapping shall map appropriate elements [\[constr\\_2568\]](#page-83-4) SwComponentTypes shall be of same kind [\[constr\\_2569\]](#page-54-4) Purely Bluprint Motivated VariationPoints

[\[constr\\_2528\]](#page-76-5) PortPrototypes shall not refer to blueprints of a PortInterface [\[constr\\_2529\]](#page-76-6) PortPrototypeBlueprints and derived PortPrototypes shall ref-

[constr\_2542] Compatibility of introduction of blueprint and blueprinted element

[\[constr\\_2546\]](#page-50-3) References from Blueprint to Blueprint need to be replaced in derived ob-

[\[constr\\_2556\]](#page-54-3) No Blueprint Motivated VariationPoints in AUTOSAR Descriptions [\[constr\\_2563\]](#page-64-3) BswModuleDescription blueprints should not have a BswModuleBe-

**Table C.1: Added Constraints in 4.0.3**

[\[TPS\\_STDT\\_00042\]](#page-26-0) namePattern for short names of TraceableText in Template Documents

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00052\]](#page-28-0) Characteristics of TraceableText

[\[TPS\\_STDT\\_00054\]](#page-30-0) Organisation of [TraceableText](#page-32-0) [\[TPS\\_STDT\\_00055\]](#page-57-0) General Syntax for Name Patterns

[\[TPS\\_STDT\\_00056\]](#page-26-2) Identifying not applicable requirements [\[TPS\\_STDT\\_00057\]](#page-27-0) Identifying generally fulfilled requirements

[\[TPS\\_STDT\\_00062\]](#page-63-10) Blueprinting Elements of AccessControl [\[TPS\\_STDT\\_00063\]](#page-66-4) Blueprinting [BuildActionManifest](#page-200-1)

[\[TPS\\_STDT\\_00066\]](#page-76-2) Blueprinting [PortInterface](#page-223-0)

[\[TPS\\_STDT\\_00071\]](#page-67-1) Blueprinting [ConsistencyNeeds](#page-204-0)

[\[TPS\\_STDT\\_00073\]](#page-68-0) Early definition of ConsistencyNeeds

[cyNeeds](#page-204-0)

[cyNeeds](#page-204-0)

[\[TPS\\_STDT\\_00077\]](#page-71-8) Blueprinting [KeywordSet](#page-91-1)

<span id="page-177-3"></span>**C.3 Change History R4.1.2**

<span id="page-177-4"></span>**C.3.1 Added Constraints**

178 of 239

[\[TPS\\_STDT\\_00069\]](#page-91-0) Attributes of Keyword [\[TPS\\_STDT\\_00070\]](#page-92-0) Classification of Keywords

[\[TPS\\_STDT\\_00058\]](#page-27-1) Identifying requirements which need more specialization

[\[TPS\\_STDT\\_00065\]](#page-51-0) Nested Blueprint Can be Used as Blueprint of its own

[\[TPS\\_STDT\\_00072\]](#page-39-1) Same Meta Class For Blueprints and Derived Objects

[\[TPS\\_STDT\\_00074\]](#page-68-1) Categorization of Blueprints of [ConsistencyNeeds](#page-204-0)

[\[TPS\\_STDT\\_00078\]](#page-22-0) Representation of requirements in AUTOSAR documents

[\[TPS\\_STDT\\_00067\]](#page-94-1) Standardized Path for Standardized Elements [\[TPS\\_STDT\\_00068\]](#page-93-0) Expressing "stem"-Relation of Keywords

**Table C.2: Added Specification Items in 4.0.3**

**Table C.3: Added Constraints in 4.1.1**

[\[TPS\\_STDT\\_00064\]](#page-33-2) Applied Life Cycle Information Sets on AUTOSAR provided Models (M1)

[\[TPS\\_STDT\\_00075\]](#page-68-2) Categories for [DataPrototypeGroup](#page-205-1) in a Blueprint of [Consisten-](#page-204-0)

[\[TPS\\_STDT\\_00076\]](#page-69-0) Categories for [RunnableEntityGroup](#page-228-0) in a Blueprint of [Consisten-](#page-204-0)

**Table C.4: Added Specification Items in 4.1.1**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00053\]](#page-29-0) Expression of obligation

<span id="page-177-0"></span>**C.2 Change History R4.1.1**

**Number Heading**

<span id="page-177-2"></span>**C.2.2 Added Specification Items**

[\[TPS\\_STDT\\_00059\]](#page-25-0) [TraceableText](#page-32-0) [\[TPS\\_STDT\\_00060\]](#page-26-1) [StructuredReq](#page-32-1)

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

[\[TPS\\_STDT\\_00026\]](#page-84-2) Blueprinting [SwAddrMethod](#page-230-0)

**Id Heading**

none

none

179 of 239

**Number Heading**

[\[TPS\\_STDT\\_00006\]](#page-60-2) Applying expressionPattern

[\[TPS\\_STDT\\_00079\]](#page-84-3) Blueprinting [VfbTiming](#page-237-0)

[\[TPS\\_STDT\\_00010\]](#page-60-3) General Syntax for Expression Patterns [\[TPS\\_STDT\\_00021\]](#page-61-0) Specialization of [BlueprintFormula](#page-192-3)

**Number Heading**

**Table C.5: Added Constraints in 4.1.2**

**Table C.6: Added Specification Items in 4.1.2**

[\[constr\\_2589\]](#page-85-2) In VFB Timing Blueprint [TDEventVfbPort](#page-237-2) shall reference [PortProto-](#page-75-0)

**Table C.7: Added Constraints in 4.1.3**

**Table C.8: Added Traceables in 4.1.3**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00080\]](#page-21-0) Representation of specification items in AUTOSAR documents [\[TPS\\_STDT\\_00081\]](#page-21-1) Representation of constraint items in AUTOSAR documents

[typeBlueprint](#page-75-0)

**Id Heading**

<span id="page-179-0"></span>**C.4.6 Deleted Traceables in 4.1.3**

<span id="page-179-1"></span>**C.5 Change History R4.2.1**

<span id="page-179-2"></span>**C.5.1 Added Constraints in 4.2.1**

[\[constr\\_2592\]](#page-41-4) No BlueprintPolicy

[\[constr\\_2590\]](#page-40-3) One BlueprintPolicy is allowed [\[constr\\_2591\]](#page-41-3) BlueprintPolicyNotModifiable

<span id="page-179-3"></span>**C.5.2 Changed Constraints in 4.2.1**

[\[constr\\_2540\]](#page-25-2) Tagged text category

<span id="page-179-4"></span>**C.5.3 Deleted Constraints in 4.2.1**

<span id="page-179-5"></span>**C.5.4 Added Traceables in 4.2.1**

[\[TPS\\_STDT\\_00032\]](#page-40-1) BlueprintPolicy

**Id Heading**

[\[constr\\_2593\]](#page-41-5) Expression for identifying the attribute a BlueprintPolicy relates to

[\[TPS\\_STDT\\_00029\]](#page-24-0) Representation of test items in AUTOSAR documents

[\[TPS\\_STDT\\_00039\]](#page-41-0) Xpath Expressions for [BlueprintPolicy](#page-46-1)

[ComSpec](#page-221-1)s

[Blueprint](#page-75-0)

**Table C.10: Added Constraints in 4.2.1**

**Table C.11: Changed Constraints in 4.2.1**

[\[TPS\\_STDT\\_00061\]](#page-74-0) [PortPrototypeBlueprint](#page-75-0) can own both [RPortComSpec](#page-224-1)s and [PPort-](#page-221-1)

[\[TPS\\_STDT\\_00082\]](#page-74-1) Multiple existence of initValue in the context of a [PortPrototype-](#page-75-0)

**Table C.12: Added Traceables in 4.2.1**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Id Heading**

**Id Heading**

none

none

180 of 239

[\[TPS\\_STDT\\_00055\]](#page-57-0) General Syntax for Name Patterns [\[TPS\\_STDT\\_00057\]](#page-27-0) Identifying generally fulfilled requirements

**Table C.9: Changed Traceables in 4.1.3**

<span id="page-180-0"></span>**C.5.5 Changed Traceables in 4.2.1**

[\[TPS\\_STDT\\_00004\]](#page-60-1) Abbreviated Name [\[TPS\\_STDT\\_00012\]](#page-90-1) Defining Keywords

[\[TPS\\_STDT\\_00069\]](#page-91-0) Attributes of Keyword [\[TPS\\_STDT\\_00070\]](#page-92-0) Classification of Keywords

<span id="page-180-1"></span>**C.5.6 Deleted Traceables in 4.2.1**

<span id="page-180-2"></span>**C.6 Change History R4.2.2**

<span id="page-180-3"></span>**C.6.1 Added Constraints in 4.2.2**

<span id="page-180-4"></span>**C.6.2 Changed Constraints in 4.2.2**

**Id Heading**

[\[constr\\_2592\]](#page-41-4) No BlueprintPolicy

<span id="page-180-5"></span>**C.6.3 Deleted Constraints in 4.2.2**

<span id="page-180-6"></span>**C.6.4 Added Traceables in 4.2.2**

<span id="page-180-7"></span>**C.6.5 Changed Traceables in 4.2.2**

**Id Heading**

none

none

none

none

181 of 239

[\[TPS\\_STDT\\_00021\]](#page-61-0) Specialization of [BlueprintFormula](#page-192-3) [\[TPS\\_STDT\\_00041\]](#page-39-0) Constraints may be violated in Blueprints [\[TPS\\_STDT\\_00067\]](#page-94-1) Standardized Path for Standardized Elements [\[TPS\\_STDT\\_00068\]](#page-93-0) Expressing "stem"-Relation of Keywords

**Table C.13: Changed Traceables in 4.2.1**

**Table C.14: Changed Constraints in 4.2.2**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Id Heading**

[\[TPS\\_STDT\\_00039\]](#page-41-0) Xpath Expressions for [BlueprintPolicy](#page-46-1)

[\[constr\\_2603\]](#page-23-1) Use of "applies to" in context of the specification level [\[constr\\_2604\]](#page-23-2) Allowed uptraces in context of "applies to" values

[\[TPS\\_STDT\\_00080\]](#page-21-0) Representation of specification items in AUTOSAR documents [\[TPS\\_STDT\\_00081\]](#page-21-1) Representation of constraint items in AUTOSAR documents

**Table C.15: Changed Traceables in 4.2.2**

[\[constr\\_2597\]](#page-90-4) [ClientServerOperationBlueprintMapping](#page-89-0) constraints number of arguments [\[constr\\_2598\]](#page-90-5) [ClientServerOperationBlueprintMapping](#page-89-0) constraints the types of argu-

[\[constr\\_2608\]](#page-104-4) Custom extensions shall be part of the [Documentation](#page-206-2) that is referenced by the

[\[constr\\_2611\]](#page-104-5) Referenced AUTOSAR Specification Elements shall be part of the AUTOSAR Spec-

[\[constr\\_2612\]](#page-125-6) [shortName](#page-225-0) of [ConcreteClassTailoring](#page-124-0) shall match the name of an AUTOSAR

[\[constr\\_2613\]](#page-125-7) [shortName](#page-225-0) of [AbstractClassTailoring](#page-122-0) shall match the name of an AUTOSAR

[\[constr\\_2614\]](#page-125-8) [PrimitiveAttributeCondition](#page-125-1).[attribute](#page-125-4) shall reference invariant owned

[\[constr\\_2615\]](#page-126-4) [AggregationCondition](#page-123-3).[aggregation](#page-123-4) shall reference invariant owned [Aggre-](#page-133-4)

[\[constr\\_2616\]](#page-126-5) [ReferenceCondition](#page-125-3).[reference](#page-125-5) shall reference invariant owned [Referenc-](#page-135-4)

[\[constr\\_2617\]](#page-126-6) [ClassTailoring](#page-123-1).[variationRestriction](#page-123-5) only applicable for «atpVariation»

[\[constr\\_2620\]](#page-132-6) [shortName](#page-225-0) of [PrimitiveAttributeTailoring](#page-132-2) shall be a primitive attribute in

[\[constr\\_2621\]](#page-134-7) The [shortName](#page-225-0) of [AggregationTailoring](#page-133-4) shall match the name of an

[\[constr\\_2622\]](#page-135-7) The [shortName](#page-225-0) of [ReferenceTailoring](#page-135-4) shall match the name of an AUTOSAR

[\[constr\\_2623\]](#page-138-6) Referenced [SdgClass](#page-229-1) shall be part of a [SdgDef](#page-229-0) that is referenced by the [Base-](#page-101-0)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[constr\\_2618\]](#page-129-7) ShortName of AttributeTailoring shall match owned or inherited attributes

AUTOSAR specified aggregation of the meta-class

[\[TPS\\_STDT\\_00077\]](#page-71-8) Blueprinting [KeywordSet](#page-91-1)

<span id="page-181-0"></span>**C.6.6 Deleted Traceables in 4.2.2**

<span id="page-181-1"></span>**C.7 Change History R4.3.0**

<span id="page-181-2"></span>**C.7.1 Added Constraints in 4.3.0**

ments

[Baseline](#page-101-0)

[\[constr\\_2609\]](#page-100-1) Single revision per AUTOSAR standard

ification Baseline

[\[constr\\_2610\]](#page-103-3) No alternativeName if matching via shortName

specified concrete meta-class

specified abstract meta-class

[gationTailoring](#page-133-4), only

the referenced Baseline

[eTailoring](#page-135-4), only

classes

[line](#page-101-0)

182 of 239

[PrimitiveAttributeTailoring](#page-132-2), only

[\[constr\\_2619\]](#page-130-3) No [AttributeTailoring](#page-129-4) for Derived or Abstract Attributes

specified reference of the meta-class

**Id Heading**

none

[\[constr\\_2624\]](#page-130-4) [AttributeTailoring](#page-129-4).[variationRestriction](#page-129-6) only applicable for «atpVaria-

**Table C.16: Added Constraints in 4.3.0**

**Table C.17: Changed Constraints in 4.3.0**

[constr\_2542] Compatibility of [longName](#page-220-1), [desc](#page-216-2) and [introduction](#page-216-0) of blueprint and blueprinted

**Table C.18: Deleted Constraints in 4.3.0**

[\[TPS\\_STDT\\_00083\]](#page-88-1) Blueprinting [ClientServerInterfaceToBswModuleEntry-](#page-200-2)

[\[TPS\\_STDT\\_00084\]](#page-88-2) [ClientServerOperationBlueprintMapping](#page-89-0) predetermines the implementation of an [ClientServerOperation](#page-201-0) [\[TPS\\_STDT\\_00085\]](#page-49-0) Compatibility of [longName](#page-220-1), [desc](#page-216-2) and [introduction](#page-216-0) of blueprint and

[\[TPS\\_STDT\\_00088\]](#page-21-2) Representation of constraint items in AUTOSAR non template documents [\[TPS\\_STDT\\_00089\]](#page-28-1) Identifying specification items which are constraints in AUTOSAR non tem-

[\[TPS\\_STDT\\_00107\]](#page-126-1) Validation Semantics of global [ConcreteClassTailoring](#page-124-0).[multiplici](#page-123-6)[tyRestriction](#page-123-6) with [validationRoot](#page-124-1)==true [\[TPS\\_STDT\\_00108\]](#page-127-0) Validation Semantics of global [ConcreteClassTailoring](#page-124-0).[multiplici](#page-123-6)[tyRestriction](#page-123-6) with [validationRoot](#page-124-1)==false

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

tion» attributes

[\[constr\\_2546\]](#page-50-3) References in derived model elements

[\[constr\\_2553\]](#page-49-3) [shortName](#page-225-0) shall follow the pattern defined in the Blueprint

[constr\_2555] Derived objects may have more attributes than the blueprints

[BlueprintMapping](#page-200-2)

blueprinted element

plate documents [\[TPS\\_STDT\\_00090\]](#page-65-1) Blueprinting [BswEntryRelationshipSet](#page-65-3) [\[TPS\\_STDT\\_00091\]](#page-65-2) Blueprinting [BswEntryRelationshipSet](#page-65-3) [\[TPS\\_STDT\\_00100\]](#page-95-2) Motivation of Description of Data Exchange Points [\[TPS\\_STDT\\_00101\]](#page-150-1) Compatibility of [ConcreteClassTailoring](#page-124-0)s

[\[TPS\\_STDT\\_00104\]](#page-104-1) Referencing Custom Specification Elements

[\[TPS\\_STDT\\_00087\]](#page-49-2) Derived objects may have more attributes than the blueprints

[\[TPS\\_STDT\\_00102\]](#page-103-1) Referencing AUTOSAR Specification Elements via shortName [\[TPS\\_STDT\\_00103\]](#page-103-2) Referencing AUTOSAR Specification Elements via alternativeName

[\[TPS\\_STDT\\_00086\]](#page-49-1) Specify a name pattern in blueprints

<span id="page-182-0"></span>**C.7.2 Changed Constraints in 4.3.0**

<span id="page-182-1"></span>**C.7.3 Deleted Constraints in 4.3.0**

element

<span id="page-182-2"></span>**C.7.4 Added Traceables in 4.3.0**

[\[TPS\\_STDT\\_00105\]](#page-111-1) Serialized Profile [\[TPS\\_STDT\\_00106\]](#page-111-2) Effective Profile

183 of 239

**Id Heading**

[constr\_2543] Specify a name pattern in blueprints

**Id Heading**

**Id Heading**

[\[TPS\\_STDT\\_00109\]](#page-120-2) AUTOSAR Standardized Concrete Meta-Classes [\[TPS\\_STDT\\_00110\]](#page-147-0) Identification of Potential Interoperability Issues

[\[TPS\\_STDT\\_00112\]](#page-134-4) Validation Semantics of [ClassTailoring](#page-123-1).[multiplicityRestriction](#page-123-6)

[\[TPS\\_STDT\\_00113\]](#page-128-0) Validation Semantics of [AbstractClassTailoring](#page-122-0).[multiplicityRe-](#page-123-6)

[\[TPS\\_STDT\\_00114\]](#page-130-1) [MultiplicityRestrictionWithSeverity](#page-109-1) in the context of [ClassTai-](#page-123-1)

[\[TPS\\_STDT\\_00119\]](#page-135-2) Validation Semantics of [ClassTailoring](#page-123-1).[multiplicityRestriction](#page-123-6)

[\[TPS\\_STDT\\_00123\]](#page-117-0) Guidance on how to specify [SpecificationDocumentScope](#page-118-2) and [Docu-](#page-118-1)

in the context of [ReferenceTailoring](#page-135-4).[typeTailoring](#page-135-5)

[\[TPS\\_STDT\\_00116\]](#page-96-1) Limitation of Analysis of Profile of Data Exchange Points

in the context of [AggregationTailoring](#page-133-4).[typeTailoring](#page-133-5)

[loring](#page-123-1) vs. [AggregationTailoring](#page-133-4)/[ReferenceTailoring](#page-135-4)

[\[TPS\\_STDT\\_00111\]](#page-136-2) AUTOSAR Standardized Constraints

[striction](#page-123-6)

[\[TPS\\_STDT\\_00117\]](#page-97-0) Agreed Profile of Data Exchange Point

[\[TPS\\_STDT\\_00120\]](#page-98-2) Purpose of [DataExchangePoint](#page-100-0)

[\[TPS\\_STDT\\_00124\]](#page-106-1) Purpose of [SpecElementScope](#page-106-2) [\[TPS\\_STDT\\_00125\]](#page-137-2) Trigger for Evaluation of Constraints [\[TPS\\_STDT\\_00126\]](#page-107-1) Definition: Data Format Elements

[\[TPS\\_STDT\\_00130\]](#page-114-0) Navigation strategy for validation

[\[TPS\\_STDT\\_00132\]](#page-138-3) Purpose of [SdgTailoring](#page-138-4)

[\[TPS\\_STDT\\_00131\]](#page-151-0) Compatibility of [AggregationTailoring](#page-133-4)

[\[TPS\\_STDT\\_00133\]](#page-151-1) Compatibility of [ReferenceTailoring](#page-135-4)

[\[TPS\\_STDT\\_00140\]](#page-133-2) Purpose of [AggregationTailoring](#page-133-4)

[\[TPS\\_STDT\\_00144\]](#page-129-3) Purpose of [AttributeTailoring](#page-129-4) [\[TPS\\_STDT\\_00145\]](#page-120-3) Purpose of [ClassTailoring](#page-123-1)

[\[TPS\\_STDT\\_00147\]](#page-136-3) Purpose of [ConstraintTailoring](#page-137-5) [\[TPS\\_STDT\\_00156\]](#page-116-1) Purpose of [SpecificationScope](#page-117-1) [\[TPS\\_STDT\\_00157\]](#page-119-1) Purpose of [DataFormatTailoring](#page-205-2) [\[TPS\\_STDT\\_00159\]](#page-130-2) Semantics of Attribute that is in Scope [\[TPS\\_STDT\\_00160\]](#page-149-3) Compatibility of [DocumentElementScope](#page-118-1)s

[\[TPS\\_STDT\\_00168\]](#page-112-1) Share documentation of Rationale [\[TPS\\_STDT\\_00169\]](#page-135-3) Handling of unresolved references

184 of 239

[\[TPS\\_STDT\\_00122\]](#page-99-1) Purpose of [Baseline](#page-101-0)

[\[TPS\\_STDT\\_00127\]](#page-113-2) Validation Environment

[\[TPS\\_STDT\\_00118\]](#page-98-3) Compliance with Profile of Data Exchange Point

[mentElementScope](#page-118-1)

[\[TPS\\_STDT\\_00128\]](#page-149-2) Compatibility of [SpecificationDocumentScope](#page-118-2)s

[\[TPS\\_STDT\\_00134\]](#page-151-2) Compatibility of [PrimitiveAttributeTailoring](#page-132-2) [\[TPS\\_STDT\\_00135\]](#page-150-2) Compatibility of [ClassContentConditional](#page-124-2) [\[TPS\\_STDT\\_00136\]](#page-150-3) Compatibility of [AttributeTailoring](#page-129-4) [\[TPS\\_STDT\\_00138\]](#page-134-5) Purpose of [ReferenceTailoring](#page-135-4)

[\[TPS\\_STDT\\_00139\]](#page-134-6) AUTOSAR Standardized References of Meta-Class

[\[TPS\\_STDT\\_00141\]](#page-133-3) AUTOSAR Standardized Aggregations of Meta-Class [\[TPS\\_STDT\\_00142\]](#page-131-2) Purpose of [PrimitiveAttributeTailoring](#page-132-2)

[\[TPS\\_STDT\\_00146\]](#page-120-4) AUTOSAR Standardized Abstract Meta-Classes

[\[TPS\\_STDT\\_00163\]](#page-126-2) Validation Semantics of [ConcreteClassTailoring](#page-124-0)

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00164\]](#page-137-3) Semantics of a Constraint that is out of Scope [\[TPS\\_STDT\\_00165\]](#page-137-4) Semantics of Constraint that is in Scope [\[TPS\\_STDT\\_00167\]](#page-139-2) Semantics of SdgTailoring that is in scope

[\[TPS\\_STDT\\_00143\]](#page-131-3) AUTOSAR Standardized Primitive Attributes of Meta-Class

[\[TPS\\_STDT\\_00129\]](#page-113-1) Semantics of [DataFormatElementScope](#page-113-4) with [inScope](#page-106-3)==true

[\[TPS\\_STDT\\_00121\]](#page-99-0) High-level Overview Description of [DataExchangePoint](#page-100-0)

[\[TPS\\_STDT\\_00115\]](#page-96-0) Analysis of Tool Compatibility

[\[TPS\\_STDT\\_00170\]](#page-112-2) Local documentation of Rationale

[\[TPS\\_STDT\\_00176\]](#page-108-5) Context specific Tailoring [\[TPS\\_STDT\\_00177\]](#page-120-5) Global [ClassTailoring](#page-123-1) [\[TPS\\_STDT\\_00178\]](#page-120-6) Role Specific [ClassTailoring](#page-123-1) [\[TPS\\_STDT\\_00179\]](#page-120-7) Conditional [ClassTailoring](#page-123-1) [\[TPS\\_STDT\\_00180\]](#page-120-8) Invariant Content Model [\[TPS\\_STDT\\_00181\]](#page-120-9) Conditional Content Model

[\[TPS\\_STDT\\_00183\]](#page-149-4) Compatibility of [Baseline](#page-101-0)s

[\[TPS\\_STDT\\_00172\]](#page-108-3) Purpose of [RestrictionWithSeverity](#page-108-6) [\[TPS\\_STDT\\_00173\]](#page-108-2) Purpose of [ValueRestrictionWithSeverity](#page-109-0)

[\[TPS\\_STDT\\_00174\]](#page-108-0) Purpose of [MultiplicityRestrictionWithSeverity](#page-109-1) [\[TPS\\_STDT\\_00175\]](#page-108-4) Purpose of [VariationRestrictionWithSeverity](#page-110-0)

[\[TPS\\_STDT\\_00182\]](#page-126-3) Validation Semantics of [AbstractClassTailoring](#page-122-0)

[\[TPS\\_STDT\\_00191\]](#page-140-5) Purpose of Baseline Profile of Data Exchange Point

[\[TPS\\_STDT\\_00201\]](#page-152-0) Compatibility of [VariationRestrictionWithSeverity](#page-110-0).[variation](#page-110-7) [\[TPS\\_STDT\\_00202\]](#page-152-1) Compatibility of [VariationRestrictionWithSeverity](#page-110-0).[validBind-](#page-110-8)

[\[TPS\\_STDT\\_00206\]](#page-153-1) Compatibility of [UnresolvedReferenceRestrictionWithSeverity](#page-237-3) [\[TPS\\_STDT\\_00207\]](#page-146-2) Default [ReferenceTailoring](#page-135-4).[unresolvedReferenceRestriction](#page-135-6)

**Table C.19: Added Traceables in 4.3.0**

[\[TPS\\_STDT\\_00042\]](#page-26-0) namePattern for [shortName](#page-225-0)s of [TraceableText](#page-32-0) in Standardization Docu-

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00203\]](#page-145-0) Default [PrimitiveAttributeTailoring](#page-132-2).[valueRestriction](#page-132-5) [\[TPS\\_STDT\\_00204\]](#page-146-1) Default [PrimitiveAttributeTailoring](#page-132-2).[defaultValueHandling](#page-132-3)

[\[TPS\\_STDT\\_00210\]](#page-152-2) Compatibility of [MultiplicityRestrictionWithSeverity](#page-109-1)

[\[TPS\\_STDT\\_00193\]](#page-141-3) Default Scope of AUTOSAR Specification Elements

[\[TPS\\_STDT\\_00186\]](#page-108-1) Scope and Restrictions of Data Format Elements

[\[TPS\\_STDT\\_00188\]](#page-116-3) Purpose of [SpecificationDocumentScope](#page-118-2) [\[TPS\\_STDT\\_00190\]](#page-141-4) Default Scope of concrete Meta Classes

[\[TPS\\_STDT\\_00192\]](#page-141-2) Default Scope of AUTOSAR Specifications

[\[TPS\\_STDT\\_00196\]](#page-141-5) Default Validation Root of concrete Meta Classes [\[TPS\\_STDT\\_00197\]](#page-141-6) Default [multiplicityRestriction](#page-123-6) of Meta Classes [\[TPS\\_STDT\\_00198\]](#page-143-1) Default [multiplicityRestriction](#page-129-5) of Meta Attributes [\[TPS\\_STDT\\_00199\]](#page-144-0) Default [variationRestriction](#page-129-6) of Meta Attributes [\[TPS\\_STDT\\_00200\]](#page-142-0) Default [variationRestriction](#page-123-5) of Meta Classes

[\[TPS\\_STDT\\_00205\]](#page-153-0) Compatibility of [ValueRestrictionWithSeverity](#page-109-0)

[\[TPS\\_STDT\\_00029\]](#page-24-0) Representation of test items in AUTOSAR documents

[\[TPS\\_STDT\\_00078\]](#page-22-0) Representation of requirements in AUTOSAR documents [\[TPS\\_STDT\\_00080\]](#page-21-0) Representation of specification items in AUTOSAR documents [\[TPS\\_STDT\\_00081\]](#page-21-1) Representation of constraint items in AUTOSAR documents

[\[TPS\\_STDT\\_00208\]](#page-151-3) Compatibility of [ConstraintTailoring](#page-137-5)s

[\[TPS\\_STDT\\_00187\]](#page-116-2) Purpose of [DocumentElementScope](#page-118-1)

[\[TPS\\_STDT\\_00195\]](#page-143-0) Default Scope of Meta Attributes

[ingTime](#page-110-8)

[\[TPS\\_STDT\\_00209\]](#page-151-4) Compatibility of [SdgTailoring](#page-138-4)s

<span id="page-184-0"></span>**C.7.5 Changed Traceables in 4.3.0**

[\[TPS\\_STDT\\_00005\]](#page-48-1) Compliance with Blueprints

ments [\[TPS\\_STDT\\_00044\]](#page-54-0) Transferring [VariationPoint](#page-53-2) [\[TPS\\_STDT\\_00077\]](#page-71-8) Blueprinting [KeywordSet](#page-91-1)

**Id Heading**

**Table C.20: Changed Traceables in 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

<span id="page-186-0"></span>**C.9 Change History R4.4.0**

<span id="page-186-1"></span>**C.9.1 Added Constraints in 4.4.0**

[\[constr\\_2625\]](#page-20-3) Allowed uptraces wrt. life cycles

<span id="page-186-2"></span>**C.9.2 Changed Constraints in 4.4.0**

<span id="page-186-3"></span>**C.9.3 Deleted Constraints in 4.4.0**

<span id="page-186-4"></span>**C.9.4 Added Traceables in 4.4.0**

<span id="page-186-5"></span>**C.9.5 Changed Traceables in 4.4.0**

<span id="page-186-6"></span>**C.9.6 Deleted Traceables in 4.4.0**

[\[TPS\\_STDT\\_00006\]](#page-60-2) Applying Expression Pattern

[\[TPS\\_STDT\\_00045\]](#page-54-1) Transferring Objects in General

[\[TPS\\_STDT\\_00021\]](#page-61-0) Specialization of [BlueprintFormula](#page-192-3)

[\[TPS\\_STDT\\_00047\]](#page-51-1) Ignore Blueprint Attributes in Non Blueprints

[\[TPS\\_STDT\\_00086\]](#page-49-1) Specify a name pattern or a blueprint value in blueprints

**Number Heading**

**Number Heading**

**Table C.21: Added Constraints in 4.4.0**

**Table C.22: Changed Constraints in 4.4.0**

[\[constr\\_2553\]](#page-49-3) [shortName](#page-225-0) shall follow the pattern defined in the Blueprint

[\[TPS\\_STDT\\_00092\]](#page-60-6) Return values of the [BlueprintFormula](#page-192-3).ecuc query

[\[TPS\\_STDT\\_00211\]](#page-99-2) Specification of the AUTOSAR Standards that are part of the [Baseline](#page-101-0)

**Table C.23: Added Traceables in 4.4.0**

**Table C.24: Changed Traceables in 4.4.0**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[constr\\_2554\]](#page-48-3) Derived objects shall match the blueprints [\[constr\\_2569\]](#page-54-4) Purely Blueprint Motivated [VariationPoint](#page-53-2)s

**Number Heading**

**Number Heading**

none

none

<span id="page-187-0"></span>**D Mentioned Class Tables**

<span id="page-187-2"></span>packages of course).

*Class ARElement* (abstract)

Set

*[Referrable](#page-225-1)*

*Class* **ARPackage**

188 of 239

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1) Subclasses* [AclObjectSet,](#page-188-0) [AclOperation,](#page-189-0) [AclPermission,](#page-189-1) [AclRole,](#page-190-0) [AliasNameSet,](#page-190-1) ApplicationPartition, *AutosarData*

<span id="page-187-1"></span>**Table D.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*,

arPackage [ARPackage](#page-187-1) \* aggr This represents a sub package within an ARPackage,

5

— AUTOSAR CONFIDENTIAL —

ARPackages are open sets. This means that in a file based description system multiple files can be used

thus allowing for an unlimited package hierarchy.

vh.latestBindingTime=blueprintDerivationTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=30

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*Type*, *BaseType*, [BlueprintMappingSet,](#page-48-2) [BswEntryRelationshipSet,](#page-65-3) [BswModuleDescription,](#page-195-0) [BswModule](#page-198-0) [Entry,](#page-198-0) [BuildActionManifest,](#page-200-1) CalibrationParameterValueSet, ClientIdDefinitionSet, [ClientServerInterfaceTo](#page-200-2) [BswModuleEntryBlueprintMapping,](#page-200-2) [Collection,](#page-201-2) [CompuMethod,](#page-202-0) [ConsistencyNeedsBlueprintSet,](#page-204-1) Constant Specification, ConstantSpecificationMappingSet, CryptoServiceCertificate, CryptoServiceKey, Crypto ServicePrimitive, [DataConstr,](#page-205-0) [DataExchangePoint,](#page-100-0) DataTransformationSet, [DataTypeMappingSet,](#page-206-1) *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DiagnosticMasterTo SlaveEventMappingSet, [Documentation,](#page-206-2) [EcucDefinitionCollection,](#page-210-0) EcucDestinationUriDefSet, Ecuc ModuleConfigurationValues, [EcucModuleDef,](#page-211-0) EcucValueCollection, EndToEndProtectionSet, Evaluated VariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, [FlatMap,](#page-214-0) General PurposeConnection, HwCategory, HwElement, HwType, IPv6ExtHeaderFilterSet, *Implementation*, InterpolationRoutineMappingSet, J1939ControllerApplication, [KeywordSet,](#page-91-1) [LifeCycleInfoSet,](#page-218-1) [LifeCycle](#page-219-0) [StateDefinitionGroup,](#page-219-0) McFunction, McGroup, [ModeDeclarationGroup,](#page-219-1) ModeDeclarationMappingSet, PhysicalDimension, PhysicalDimensionMappingSet, *[PortInterface](#page-223-0)*, [PortInterfaceMappingSet,](#page-223-2) [Port](#page-75-0) [PrototypeBlueprint,](#page-75-0) PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, [SdgDef,](#page-229-0) [SwAddrMethod,](#page-230-0) SwAxisType, *[SwComponentType](#page-232-0)*, SwRecord Layout, SwSystemconst, SwSystemconstantValueSet, [SwcBswMapping,](#page-233-1) System, SystemSignal, System SignalGroup, TcpOptionFilterSet, *TimingExtension*, TransformationPropsSet, Unit, UnitGroup, ViewMap

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

\* attr This specifies that the considered objects as instances of

\* aggr This indicates an engineering object. The AclPermission relates to all objects in this partial model.

placed in the specified engineering object.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

the ones being derived from the associated blueprint.

This also implies that the other objects in this set shall be

Note that semantic constraints apply with respect to «atp

objects (e.g. a singular package). Main usage is, if one does not want to create a collection specifically for access

the denoted meta class.

**Stereotypes:** atpUriDef

collection.

[AtpBlueprint](#page-45-0) \* ref This association indicates that the considered objects are

Splitable»

control.

object [Referrable](#page-225-1) \* ref This association applies a particular (usually small) set of

5

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=20

attribute within the references. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortLabel xml.sequenceOffset=10

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

the basis for all relative references within the package. The base needs to be selected according to the base

4

referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

<span id="page-188-0"></span>**Table D.2: ARPackage**

*Note* This meta class represents the ability to denote a set of objects for which roles and rights (access control

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

aclScope AclScopeEnum 1 attr this indicates the scope of the referenced objects. collection [Collection](#page-201-2) 0..1 ref This indicates that the relevant objects are specified via a

lists) shall be defined. It basically can define the objects based on

• the definition of the object (in a definition - value pattern)

• the artifact in which the objects are serialized

element [PackageableElement](#page-222-0) \* aggr Elements that are part of this package

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

• individual reference objects **Tags:** atp.recommendedPackage=AclObjectSets

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

AutosarEngineering

Object

• the nature of objects • the involved blueprints

*Class* **ARPackage**

*Class* **AclObjectSet**

aclObjectClass ReferrableSubtypes Enum

derivedFrom Blueprint

engineering Object

right to manipulate the value of a particular ecuc parameter is denoted by reference to the definition of the

Note that this can also be a reference to a Standard Module Definition. Therefore it is stereotyped by atpUri

Therefore the permission is also granted for this

which the AclPemission is applicable. The values are subject to mutual agreement between the involved

For examples the values can be the names of binding

4

objectDefinition AtpDefinition \* ref This denotes an object by its definition. For example the

<span id="page-189-0"></span>**Table D.3: AclObjectSet**

*Note* This meta class represents the ability to denote a particular operation which may be performed on

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

<span id="page-189-1"></span>**Table D.4: AclOperation**

*Note* This meta class represents the ability to represent permissions granted on objects in an AUTOSAR

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

aclContext NameToken \* attr This attribute is intended to specify the context under

aclObject [AclObjectSet](#page-188-0) \* ref This denotes an object to which the AclPermission

aclOperation [AclOperation](#page-189-0) \* ref This denotes an operation which is granted by the given

aclRole [AclRole](#page-190-0) \* ref This denotes the role (individual or even organization) for

aclScope AclScopeEnum 1 attr This indicates the scope of applied permissions: explicit,

**Table D.5: AclPermission**

— AUTOSAR CONFIDENTIAL —

parameter.

[AclOperation](#page-189-0) \* ref This indicates that the related operations are also implied.

operation.

stakeholders.

AclPermission.

descendant, dependent;

which the AclPermission. is granted.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

times.

applies.

**Stereotypes:** atpUriDef

Def.

*Class* **AclObjectSet**

*Class* **AclOperation**

*Class* **AclPermission**

model.

implied Operation

190 of 239

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

**Tags:** atp.recommendedPackage=AclOperations

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

**Tags:** atp.recommendedPackage=AclPermissions

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

objects in an AUTOSAR model.

*Attribute Type Mul. Kind Note*

*Class* **AclRole**

*Class* **AliasNameSet**

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

**Tags:** atp.recommendedPackage=AclRoles

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=AliasNameSets

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, ApplicationPrimitiveDataType

*Attribute Type Mul. Kind Note* – – – – –

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

involved parties.

A2L-Generator.

*Class ApplicationDataType* (abstract)

Types only.

191 of 239

*Note* This meta class represents the ability to specify a particular role which is used to grant access rights to

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

<span id="page-190-1"></span>**Table D.6: AclRole**

*Note* This meta-class represents a set of AliasNames. The AliasNameSet can for example be an input to the

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

<span id="page-190-2"></span>**Table D.7: AliasNameSet**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *AtpClassifier*, *AtpType*, *AutosarDataType*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

**Table D.8: ApplicationDataType**

— AUTOSAR CONFIDENTIAL —

aliasName AliasNameAssignment 1..\* aggr AliasNames contained in the AliasNameSet.

ldapUrl UriString 0..1 attr This is an URL which allows to represent users or

<span id="page-190-0"></span>AUTOSAR model. The purpose of this meta-class is to support the mutual agreements between the

organizations taking the particular role.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortLabel vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Class* **ArgumentDataPrototype**

direction ArgumentDirection Enum

serverArgument ImplPolicy

*[Referrable](#page-220-0)*, *[Referrable](#page-225-1)*

ServerArgumentImpl PolicyEnum

*Class AtomicSwComponentType* (abstract)

*Enumeration* **BindingTimeEnum**

*Literal Description*

codeGeneration

Time

192 of 239

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

owned by a particular ClientServerOperation.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

**Tags:** atp.EnumerationValue=0

• The model may contain variants.

distributed across multiple ECUs.

Type, ServiceSwComponentType *Attribute Type Mul. Kind Note*

*Note* An argument of an operation, much like a data element, but also carries direction information and is

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

<span id="page-191-1"></span>**Table D.9: ArgumentDataPrototype**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior [SwcInternalBehavior](#page-233-0) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Note* This enumerator specifies the applicable binding times for the pre build variation points.

• Coding by hand, based on requirements document. • Tool based code generation, e.g. from a model.

• Only code for the selected variant(s) is actually generated.

5

— AUTOSAR CONFIDENTIAL —

<span id="page-191-0"></span>**Table D.10: AtomicSwComponentType**

*[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*, *[SwComponentType](#page-232-0) Subclasses* ApplicationSwComponentType, ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

Label

ComponentType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

prototype.

<span id="page-191-2"></span>1 attr This attribute specifies the direction of the argument

primitive arguments and structures.

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for

ComponentType can be located in a different physical file.

**Tags:** atp.Splitkey=internalBehavior, variationPoint.short

Therefore the aggregation is «atpSplitable». **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

4

because they require resources that are not present in the selected variant.

The code that is excluded at this stage code will not be available at later stages.

• SWC Prototypes and the Connections between SWCprototypes.

<span id="page-192-3"></span>**Table D.11: BindingTimeEnum**

*Note* This class express the extension of the Formula Language to provide formalized blueprint-Value resp.

ecuc EcucDefinitionElement 1 ref The EcucDefinitionElement serves as a argument for the

<span id="page-192-0"></span>**Table D.12: BlueprintFormula**

verbatim MultiLanguageVerbatim 1 aggr This represents an informal term in the expression as

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintDedicated::GenericBlueprint

<span id="page-192-1"></span>blueprint [AtpBlueprint](#page-45-0) 1 ref This represents the mapped blueprint.

<span id="page-192-2"></span>derivedObject [AtpBlueprintable](#page-45-1) 1 ref This represents the object which was derived from the

**Table D.13: BlueprintMapping**

— AUTOSAR CONFIDENTIAL —

*Note* This meta-class represents the ability to map two an object and its blueprint.

formular.

blueprint.

verbatim text. Note that the result of this is same as

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

formula keyword "undefined".

• Designing the Communication Matrix and Data Mapping

Exclude parts of the code from the compilation process, e.g., because they are not required for the selected variant, because they are incompatible with the selected variant,

Object code is only generated for the selected variant(s).

• Software Component types (PortInterfaces).

• ECUs and interconnecting Networks

E.g. for modules that are delivered as object code (as opposed to those that are delivered as source

linkTime Configure what is included in object code, and what is omitted Based on which variant(s) are selected

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

• Designing the Topology

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintFormula

*Base ARObject*, *FormulaExpression*, *SwSystemconstDependentFormula*

**Tags:** atp.EnumerationValue=3

*Enumeration* **BindingTimeEnum**

code)

systemDesignTime • Designing the VFB.

*Class* «atpMixedString» **BlueprintFormula**

blueprintCondition.

*Class* **BlueprintMapping**

193 of 239

*Base ARObject*, *[AtpBlueprintMapping](#page-45-2)*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

preCompileTime This is typically the C-Preprocessor.

*Class* **BswInternalBehavior**

arTypedPer Instance Memory

bswPerInstance MemoryPolicy

distinguished Partition

exclusiveArea Policy

194 of 239

<span id="page-193-0"></span>Scheduler.

*[Referrable](#page-220-0)*, *[Referrable](#page-225-1)*

BswPerInstance MemoryPolicy

BswDistinguished Partition

BswExclusiveArea

Policy

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Note* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-215-0)*, *InternalBehavior*, *[Multilanguage](#page-220-0)*

clientPolicy BswClientPolicy \* aggr Policy for a requiredClientServerEntry. The policy selects

entity BswModuleEntity \* aggr A code entity for which the behavior is described

event BswEvent \* aggr An event required by this module behavior.

It is possible to have several different BswInternalBehaviors referring to the same BswModuleDescription.

[VariableDataPrototype](#page-237-1) \* aggr Defines an AUTOSAR typed memory-block that needs to

Module.

generation.

be available for each instance of the Basic Software

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Policy for an ExclusiveArea in this BswInternalBehavior.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=exclusiveAreaPolicy, variation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

enclosing BswModuleEntity can be executed. **Stereotypes:** atpSplitable; atpVariation

\* aggr Indicates an abstract partition context in which the

xml.sequenceOffset=60

xml.sequenceOffset=5

xml.sequenceOffset=10

API generation.

Point.shortLabel

5

— AUTOSAR CONFIDENTIAL —

\* aggr Policy for a arTypedPerInstanceMemory The policy

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the Basic Software Module's implementations. Typically different algorithms in the implementation are requiring

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

the options of the Schedule Manager API generation.

**Tags:** atp.Splitkey=clientPolicy, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.ShortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The policy selects the options of the Schedule Manager

selects the options of the Schedule Manager API

4

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a basic software

\* aggr An internal triggering point.

module for its implementation. **Stereotypes:** atpSplitable

xml.sequenceOffset=2

Manager API generation.

Point.shortPoint

Point.shortLabel

Point.shortLabel

BswModeSenderPolicy \* aggr Implementation policy for providing a mode group.

Label

Behavior.

Point.shortLabel

communication.

Label

5

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=45

xml.sequenceOffset=55

parameterPolicy BswParameterPolicy \* aggr Policy for a perInstanceParameter in this BswInternal

xml.sequenceOffset=25

xml.sequenceOffset=20

Manager API generation.

**Tags:** atp.Splitkey=includedDataTypeSet

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Policy for an internalTriggeringPoint in this BswInternal

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=modeSenderPolicy, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

software emulation of calibration data.

vh.latestBindingTime=preCompileTime

\* aggr Data reception policy for inter-partition and/or inter-core

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

to support implementation variants. **Stereotypes:** atpSplitable; atpVariation

\* aggr Describes a read only memory object containing

Behavior. The policy selects the options of the Schedule

**Tags:** atp.Splitkey=parameterPolicy, variatioPoint.short

In contrast to constantMemory, this object is not allocated locally by the module's code, but by the BSW Scheduler and it is accessed from the BSW module via the BSW Scheduler API. The main use case is the support of

The aggregation is subject to variability with the purpose

**Tags:** atp.Splitkey=atp.Splitkey shortName, variation

**Tags:** atp.Splitkey=receptionPolicy, variationPoint.short

characteristic value(s) needed by this BswInternal Behavior. The role name perInstanceParameter is chosen in analogy to the similar role in the context of SwcInternal

\* aggr Implementation policy for the reception of mode switches. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=modeReceiverPolicy, variation

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Behavior.. The policy selects the options of the Schedule

**Tags:** atp.Splitkey=internalTriggeringPointPolicy, variation

*Class* **BswInternalBehavior**

Point

BswInternalTriggering

BswInternalTriggering

BswModeReceiver

ParameterData Prototype

receptionPolicy BswDataReception Policy

PointPolicy

Policy

includedData TypeSet

internal TriggeringPoint

internal TriggeringPoint Policy

modeReceiver Policy

modeSender Policy

perInstance Parameter

4

sendPolicy BswDataSendPolicy \* aggr Policy for a providedData. The policy selects the options

\* aggr Policy for a releasedTrigger. The policy selects the

Point.shortLabel

the BswScheduler.

Point.ShortLabel

particular item.

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=40

xml.sequenceOffset=15

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

steps.

calls.

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

In case it describes a BSW module, the short name of this element equals the name of the BSW module.

<span id="page-195-0"></span>**Table D.14: BswInternalBehavior**

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

5

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=50

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Optional definition of one or more prefixes to be used for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

of the Schedule Manager API generation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=serviceDependency, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

\* aggr Specifies a trigger to be directly implemented via OS

options of the Schedule Manager API generation.

**Tags:** atp.Splitkey=releasedTriggerPolicy, variation

**Tags:** atp.Splitkey=schedulerNamePrefix, variation

**Tags:** atp.Splitkey=sendPolicy, variationPoint.shortLabel

The aggregation is subject to variability with the purpose to support the conditional existence of ServiceNeeds. The aggregation is splitable in order to support that ServiceNeeds might be provided in later development

**Tags:** atp.Splitkey=triggerDirectImplementation, variation

*Class* **BswInternalBehavior**

Policy

Prefix

BswService Dependency

BswTriggerDirect Implementation

*Class* **BswModuleDescription**

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

*Attribute Type Mul. Kind Note*

*Note* Root element for the description of a single BSW module or BSW cluster.

**Tags:** atp.recommendedPackage=BswModuleDescriptions

BswReleasedTrigger

BswSchedulerName

releasedTrigger Policy

schedulerName

Prefix

service Dependency

triggerDirect Implementation

variationPoint Proxy

4

<span id="page-196-1"></span>expectedEntry [BswModuleEntry](#page-198-0) \* ref Indicates an entry which is required by this module.

internalBehavior [BswInternalBehavior](#page-193-0) \* aggr The various BswInternalBehaviors associated with a Bsw

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by the

providedData [VariableDataPrototype](#page-237-1) \* aggr Specifies a data prototype provided by this module in

5

— AUTOSAR CONFIDENTIAL —

BswModuleDependency \* aggr Describes the dependency to another BSW module.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=implementedEntry, variation

vh.latestBindingTime=preCompileTime

interrupt routines, and callbacks.

xml.sequenceOffset=20

Point.shortLabel

Label

[BswModuleEntry](#page-198-0) \* ref Specifies an entry provided by this module which can be

Point.shortLabel

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=65

**Tags:** xml.sequenceOffset=5

Scheduler.

\* aggr Specifies that this module provides a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

xml.sequenceOffset=45

xml.sequenceOffset=55

xml.sequenceOffset=6

0..1 aggr This adds a documentation to the BSW module.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=bswModuleDocumentation, variation

Replacement of outgoingCallback / requiredEntry.

**Tags:** atp.Splitkey=expectedEntry, variationPoint.short

called by other modules. This includes "main" functions,

Replacement of providedEntry / expectedCallback.

ModuleDescription can be distributed over several physical files. Therefore the aggregation is «atpSplitable».

AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally chosen.

which can be called from another parition or core.This entry is declared locally to this context and will be connected to the requiredClientServerEntry of another or the same module via the configuration of the BSW

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData of another or the same module via the configuration of the BSW Scheduler.

*Class* **BswModuleDescription**

SwComponent Documentation

BswModuleClientServer

Entry

bswModule Dependency

bswModule Documentation

<span id="page-196-0"></span>implemented Entry

providedClient ServerEntry

4

releasedTrigger Trigger \* aggr A Trigger released by this module or cluster. It can be

\* aggr A set of modes which is owned and provided by this

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Specifies that this module requires a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Specifies that this module or cluster depends on a certain

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

which can be implemented on another parition or core.This entry is declared locally to this context and will be connected to the providedClientServerEntry of another or the same module via the configuration of the BSW

ComponentType.

xml.sequenceOffset=25

SwComponentType.

xml.sequenceOffset=35

xml.sequenceOffset=50

xml.sequenceOffset=60

xml.sequenceOffset=30

BswScheduler.

Scheduler.

requiredData [VariableDataPrototype](#page-237-1) \* aggr Specifies a data prototype required by this module in oder

5

— AUTOSAR CONFIDENTIAL —

module or cluster. It can be connected to the required ModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via ports by an associated ServiceSwComponentType, EcuAbstraction SwComponentType or ComplexDeviceDriverSw

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated ServiceSwComponentType, Ecu AbstractionSwComponentType or ComplexDeviceDriver

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

*Class* **BswModuleDescription**

Prototype

ModeDeclarationGroup

BswModuleClientServer

ModeDeclarationGroup

Prototype

Entry

providedMode Group

requiredClient ServerEntry

requiredMode Group

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

4

<span id="page-198-0"></span>**Table D.15: BswModuleDescription**

The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules for "infixes" apply, see description of class

[SwServiceArg](#page-232-1) \* aggr An argument belonging to this BswModuleEntry.

concrete.

BswExecutionContext 1 attr Specifies the execution context which is required (in case

NameToken 0..1 attr This attribute is used to control the generation of function

*Note* This class represents a single API entry (C-function prototype) into the BSW module or cluster.

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

bswEntryKind BswEntryKindEnum 0..1 attr This describes whether the entry is concrete or abstract.

callType BswCallType 1 attr The type of call associated with this service.

isReentrant Boolean 1 attr Reentrancy from the viewpoint of function callers:

5

— AUTOSAR CONFIDENTIAL —

BswScheduler.

xml.sequenceOffset=40

**Stereotypes:** atpVariation

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=30

xml.sequenceOffset=45

**Tags:** vh.latestBindingTime=blueprintDerivationTime

If the attribute is missing the entry is considered as

of entries into this module) or guaranteed (in case of entries called from this module) for this service.

prototypes. If set to "RTE", the RTE generates the function prototypes in the Module Interlink Header File.

before the service has finished.

before is has finished.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Tags:** xml.sequenceOffset=15

• True: Enables the service to be invoked again,

• False: It is prohibited to invoke the service again

requiredTrigger Trigger \* aggr Specifies that this module or cluster reacts upon an

*Class* **BswModuleDescription**

*Class* **BswModuleEntry**

argument (ordered)

execution Context

function Prototype Emitter

199 of 239

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.recommendedPackage=BswModuleEntrys

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

BswImplementation.

• True: This calls a synchronous service, i.e. the service is completed when the call returns. • False: The service (on semantical level) may not

be complete when the call returns.

be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one instance).

non-standardized interfaces, it can optionally be used for

call, inline function or macro. This has to be specified on interface level because it determines the signature of the

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=35

**Tags:** xml.sequenceOffset=-80

immediately after the given action..

**Tags:** xml.sequenceOffset=-90

the specified Processor.

actions must be finished before but necessarily

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

These actions need to be performed in the specified

proprietary identification. **Tags:** xml.sequenceOffset=5

call.

processor.

processor.

[BuildAction](#page-199-0) \* ref This association specifies a set of predecessors. These

order.

[BuildActionEnvironment](#page-200-0) 1 ref This represents the environment which is required to use

<span id="page-199-0"></span>**Table D.16: BswModuleEntry**

*Base ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *BuildActionEntity*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*,

createdData BuildActionIoElement \* aggr This represents the artifacts which are cated by the

followUpAction [BuildAction](#page-199-0) \* ref This association specifies a set of follow up actions.

inputData BuildActionIoElement \* aggr This represents the artifacts which are read by the

modifiedData BuildActionIoElement \* aggr This denotes the data which are modifed by the action.

**Table D.17: BuildAction**

— AUTOSAR CONFIDENTIAL —

Interfaces of AUTOSAR basic software. For

1 attr Denotes the implementation policy as a standard function

4

isSynchronous Boolean 1 attr Synchronicity from the viewpoint of function callers:

returnType [SwServiceArg](#page-232-1) 0..1 aggr The return type belonging to this bswModuleEntry.

serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

role [Identifier](#page-57-1) 0..1 attr Specifies the role of the entry in the given context. It shall

*Class* **BswModuleEntry**

swServiceImpl Policy

predecessor Action

required Environment

200 of 239

SwServiceImplPolicy

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest *Note* This meta-class represents the ability to specify a build action.

*Attribute Type Mul. Kind Note*

Enum

*[Referrable](#page-225-1)*

*Class* **BuildAction**

denote parameters for the BuildActionEnvironment.

**Tags:** vh.latestBindingTime=blueprintDerivationTime

**Tags:** vh.latestBindingTime=blueprintDerivationTime

after all other actions in the manifest were performed.

client server interface the mapping is dedicated to.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Class* **BuildActionEnvironment**

*Class* **BuildActionManifest**

buildAction Environment

clientServer Interface

201 of 239

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest

is the processing of ECUC parameter values.

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Class* **ClientServerInterfaceToBswModuleEntryBlueprintMapping**

under consideration of PortDefinedArguments.

*[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1) Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=BlueprintMappingSets

Entry.

**Tags:** atp.recommendedPackage=BuildActionManifests

*Attribute Type Mul. Kind Note*

xml.globalElement=false

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to specify a build action environment.

*Base ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

sdg Sdg \* aggr This represents a general data structure intended to

<span id="page-200-1"></span><span id="page-200-0"></span>**Table D.18: BuildActionEnvironment**

*Note* This meta-class represents the ability to specify a manifest for processing artifacts. An example use case

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

buildAction [BuildAction](#page-199-0) \* aggr This represents a particular action in the build chain.

[BuildActionEnvironment](#page-200-0) \* aggr This represents a build action environment.

dynamicAction [BuildAction](#page-199-0) \* ref This denots an Action which is to be executed as part of

startAction [BuildAction](#page-199-0) \* ref This specifies the list of actions to be performed at the

tearDownAction [BuildAction](#page-199-0) \* ref This specifies the set of action which shall be performed

**Table D.19: BuildActionManifest**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::ClientServerInterfaceToBswModuleEntryMapping *Note* This represents a mapping between one ClientServerInterface blueprint and BswModuleEntry blueprint

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*,

5

— AUTOSAR CONFIDENTIAL —

in order to express the intended implementation of ClientServerOperations by specific BswModuleEntries

Such a mapping enables the formal check whether the number of arguments and the data types of arguments of the operation + additional PortDefinedArguments matches the signature of the BswModule

ClientServerInterface 1 ref The referenced ClientServerInterface represents the

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

the dynamic action set.

beginning of the process. **Tags:** xml.sequenceOffset=-90

<span id="page-200-2"></span>**Tags:** xml.sequenceOffset=-80

4

**Table D.20: ClientServerInterfaceToBswModuleEntryBlueprintMapping**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*,

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ElementCollection

*Note* This meta-class specifies a collection of elements. A collection can be utilized to express additional

*Base [ARElement](#page-187-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Packageable](#page-222-0)*

autoCollect AutoCollectEnum 0..1 attr This attribute reflects how far the referenced objects are

5

— AUTOSAR CONFIDENTIAL —

<span id="page-201-2"></span>**Table D.21: ClientServerOperation**

[ArgumentDataPrototype](#page-191-2) \* aggr An argument of this ClientServerOperation

operation.

Note that Collection is an ARElement. Therefore it is applicable e.g. for EvaluatedVariant, even if this is

In this case the collection represents an association from "sourceElement" to "targetElement" in the role

AtpFeature \* iref This instance ref supports the use case that a particular

part of the collection.

**Tags:** xml.sequenceOffset=20

instance is part of the collection. **Tags:** xml.sequenceOffset=60

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Usually the category of a Collection is "SET". On the other hand, a Collection can also express an arbitrary relationship between elements. This is denoted by the category "RELATION" (see also

Entry.

ModuleEntry.

1..\* aggr This specifies the operations used in the mapping

\* aggr This specifies the PortDefinedArguments used in the

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

between the ClientServerInterface and the BswModule

mapping between the ClientServerInterface and the Bsw

**Tags:** vh.latestBindingTime=preCompileTime

<span id="page-201-0"></span>**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=blueprintDerivationTime

*Class* **ClientServerInterfaceToBswModuleEntryBlueprintMapping**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mul. Kind Note*

aspects for a set of elements.

**Tags:** atp.recommendedPackage=Collections

not obvious.

"role".

[TPS\_GST\_00347]).

*[Element](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

[ClientServerOperation](#page-89-0) [BlueprintMapping](#page-89-0)

PortDefinedArgument

Blueprint

*Class* **ClientServerOperation**

*[Referrable](#page-225-1)*

<span id="page-201-3"></span>operation Mapping

<span id="page-201-1"></span>portDefined Argument Blueprint (ordered)

argument (ordered)

collected Instance

202 of 239

*Class* **Collection**

itself is collectable. Therefore collections can be nested. In case of category="RELATION" this represents the

collection. Note that the applicable semantics shall be

In particular it denotes the role of element in the context

mutually agreed between the two parties.

target end of the relation. **Tags:** xml.sequenceOffset=40

of sourceElement.

source of a relation.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=50

source instance of a relation. **Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=80

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=20

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

displayed e.g. in documents or measurement and

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

4

<span id="page-202-3"></span>element [Identifiable](#page-215-0) \* ref This is an element in the collection. Note that Collection

<span id="page-202-1"></span>elementRole [Identifier](#page-57-1) 0..1 attr This attribute allows to denote a particular role of the

<span id="page-202-2"></span>sourceElement [Identifiable](#page-215-0) \* ref Only if Category = "RELATION". This represents the

sourceInstance AtpFeature \* iref Only if Category = "RELATION". This represents the

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

**Table D.23: CompuMethod**

— AUTOSAR CONFIDENTIAL —

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

Note that this is still independent of the technical implementation in data types. It only specifies the

Compu 0..1 aggr This specifies the computation from internal values to physical values.

Compu 0..1 aggr This represents the computation from physical values to

the internal values.

calibration tools.

<span id="page-202-0"></span>**Table D.22: Collection**

*Class* **Collection**

*Class* **CompuMethod**

compuInternal ToPhys

compuPhysTo Internal

203 of 239

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Attribute Type Mul. Kind Note*

*Class* **CompuScale**

*Base ARObject*

compuInverse Value

compuScale Contents

204 of 239

desc MultiLanguageOverview Paragraph

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to specify one segment of a segmented computation method.

lowerLimit [Limit](#page-219-2) 0..1 attr This specifies the lower limit of the scale.

mask PositiveInteger 0..1 attr In difference to all the other computational methods every

shortLabel [Identifier](#page-57-1) 0..1 attr This element specifies a short name for the particular

symbol [CIdentifier](#page-57-3) 0..1 attr The symbol, if provided, is used by code generators to get

**Table D.24: CompuScale**

— AUTOSAR CONFIDENTIAL —

upperLimit [Limit](#page-219-2) 0..1 attr This specifies the upper limit of a of the scale.

<span id="page-203-0"></span>0..1 aggr <desc> represents a general but brief description of the

the case that the scale is not reversible per se.

**Tags:** vh.latestBindingTime=preCompileTime

be summed up. The sum is finally transmitted. The processing has to be done in order of the

COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for this type of COMPU-METHOD,

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to

scale. The name can for example be used to derive a

a C identifier for the CompuScale. The name will be used as is for the code generation, therefore it needs to be

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=60

**Tags:** xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=70 xml.typeElement=false xml.typeWrapperElement=false

**Stereotypes:** atpVariation

that COMPU-SCALES overlap.

COMPU-SCALE elements. **Tags:** xml.sequenceOffset=35

programming language identifier. **Tags:** xml.sequenceOffset=20

unique within the generation context. **Tags:** xml.sequenceOffset=25

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Stereotypes:** atpVariation

xml.sequenceOffset=50

xml.sequenceOffset=40

object in question.

CompuConst 0..1 aggr This is the inverse value of the constraint. This supports

CompuScaleContents 0..1 aggr This represents the computation details of the scale.

coherency with respect to the implicit communication

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

with respect to the implicit communication behavior, i.e. all read and write access to VariableDataPrototypes in the DataPrototypeGroup by the RunnableEntitys of the RunnableEntityGroup need to be handled in a coherent

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

respect to the implicit communication behavior, i.e. all read and write access to VariableDataPrototypes in the DataPrototypeGroup by the RunnableEntitys of the RunnableEntityGroup need to be handled in a stable

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

with respect to the implicit communication behavior.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

*Class* **ConsistencyNeeds**

dpgDoesNot Require Coherency

dpgRequires Coherency

regDoesNot RequireStability

regRequires Stability

<span id="page-204-2"></span>consistency Needs

205 of 239

*Class* **ConsistencyNeedsBlueprintSet**

*[Element](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::ImplicitCommunicationBehavior

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

*Note* This meta-class represents the ability to define requirements on the implicit communication behavior.

<span id="page-204-0"></span>[DataPrototypeGroup](#page-205-1) \* aggr This group of VariableDataPrototypes does not require

behavior.

[DataPrototypeGroup](#page-205-1) \* aggr This group of VariableDataPrototypes requires coherency

manner.

[RunnableEntityGroup](#page-228-0) \* aggr This group of RunnableEntities does not require stability

[RunnableEntityGroup](#page-228-0) \* aggr This group of RunnableEntities requires stability with

manner.

<span id="page-204-1"></span>**Table D.25: ConsistencyNeeds**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintDedicated::ConsistencyNeedsBlueprintSet

**Table D.26: ConsistencyNeedsBlueprintSet**

— AUTOSAR CONFIDENTIAL —

[ConsistencyNeeds](#page-204-0) \* aggr This represents a particular blueprint of consistency

Needs. Note that it is **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Note* This meta class represents the ability to specify a set of blueprint for ConsistencyNeeds. **Tags:** atp.recommendedPackage=ConsistencyNeedsBlueprintSets

*Base [ARElement](#page-187-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Packageable](#page-222-0)*

*Class* **DataConstr**

*Class* **DataFormatTailoring**

*Class* **DataPrototypeGroup**

*[Referrable](#page-225-1)*

*Base ARObject*

<span id="page-205-4"></span>constraint Tailoring

dataPrototype Group

implicitData Access

206 of 239

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to specify constraints on data. **Tags:** atp.recommendedPackage=DataConstrs

<span id="page-205-0"></span>*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

dataConstrRule DataConstrRule \* aggr This is one particular rule within the data constraints.

<span id="page-205-2"></span>**Table D.27: DataConstr**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring *Note* This class collects all rules that tailor the AUTOSAR templates for a specific data exchange point.

classTailoring [ClassTailoring](#page-123-1) \* aggr Specification of tailorings of Meta Classes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::ImplicitCommunicationBehavior

**Tags:** xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

**Tags:** xml.sequenceOffset=10

explicitly owned by any Meta-Class **Tags:** xml.sequenceOffset=20

<span id="page-205-3"></span>[ConstraintTailoring](#page-137-5) \* aggr Specification of tailorings of Constraints that are not

formal definition of implicit communication behavior. The definition of the collection can be nested.

[DataPrototypeGroup](#page-205-1) \* iref This represents the ability to define nested groups of

[VariableDataPrototype](#page-237-1) \* iref This represents a collection of VariableDataPrototypes

**Table D.29: DataPrototypeGroup**

— AUTOSAR CONFIDENTIAL —

VariableDataPrototypes. **Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

that belong to the enclosing DataPrototypeGroup

<span id="page-205-1"></span>**Table D.28: DataFormatTailoring**

*Note* This meta-class represents the ability to define a collection of DataPrototypes that are subject to the

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*,

DataType and its AbstractImplementationDataType.

DeclarationGroup and its AbstractImplementationData

*Class* **DataTypeMappingSet**

*Class* **Documentation**

and instances.

*Class* «atpMixed» **DocumentationBlock** *Package* M2::MSR::Documentation::BlockElements

displayed in a table cell.

*Attribute Type Mul. Kind Note*

*[Element](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

modeRequest TypeMap

documentation Content

207 of 239

*Base ARObject*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::DocumentationOnM1

**Tags:** atp.recommendedPackage=Documentations

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=DataTypeMappingSets

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

dataTypeMap DataTypeMap \* aggr This is one particular association between an Application

<span id="page-206-2"></span>**Table D.30: DataTypeMappingSet**

*Note* This meta-class represents the ability to handle a so called standalone documentation. Standalone

*Base [ARElement](#page-187-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Packageable](#page-222-0)*

context DocumentationContext \* aggr This is the context of the particular documentation.

<span id="page-206-0"></span>**Table D.31: Documentation**

*Note* This class represents a documentation block. It is made of basic text structure elements which can be

defList DefList 0..1 aggr This represents a definition list in the documentation

figure MlFigure 0..1 aggr This represents a figure in the documentation block.

5

— AUTOSAR CONFIDENTIAL —

formula MlFormula 0..1 aggr This is a formula in the definition block.

<span id="page-206-1"></span>In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

ModeRequestTypeMap \* aggr This is one particular association between an Mode

Type.

means, that such a documentation is not embedded in another ARElement or identifiable object. The standalone documentation is an entity of its own which denotes its context by reference to other objects

PredefinedChapter 0..1 aggr This is the content of the documentation related to the

block.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

xml.sequenceOffset=60

xml.sequenceOffset=70

xml.sequenceOffset=40

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

specified contexts.

**Tags:** xml.sequenceOffset=200

4

list List 0..1 aggr This represents numbered or unnumbered list.

msrQueryP2 MsrQueryP2 0..1 aggr This represents automatically contributed contents

structuredReq [StructuredReq](#page-32-1) 0..1 aggr This aggregation supports structured requirements

verbatim MultiLanguageVerbatim 0..1 aggr This represents one particular verbatim text.

*Class* «atpVariation» *EcucAbstractStringParamDef* (abstract) *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

atpVariation: [RS\_ECUC\_00083]

*Attribute Type Mul. Kind Note*

208 of 239

FunctionNameDef and MultilineStringParamDefs.

**Tags:** vh.latestBindingTime=codeGenerationTime

*[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

<span id="page-207-0"></span>trace [TraceableText](#page-32-0) 0..1 aggr This represents traceable text in the documentation block.

**Table D.32: DocumentationBlock**

*Note* Abstract class that is used to collect the common properties for StringParamDefs, LinkerSymbolDef,

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-212-0)*,

*Subclasses* EcucFunctionNameDef, EcucLinkerSymbolDef, EcucMultilineStringParamDef, EcucStringParamDef

defaultValue VerbatimString 0..1 attr Default value of the string configuration parameter. 5

— AUTOSAR CONFIDENTIAL —

note Note 0..1 aggr This represents a note in the text flow.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

xml.sequenceOffset=100

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

<span id="page-207-1"></span>xml.sequenceOffset=20

xml.sequenceOffset=90

documentation block.

xml.sequenceOffset=10

xml.sequenceOffset=80

0..1 aggr This is one particular paragraph.

xml.sequenceOffset=30

Block.

xml.sequenceOffset=50

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

embedded in a documentation block.

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

**Tags:** vh.latestBindingTime=postBuild

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

This allows to specify requirements/constraints in any

The kind of the trace is specified in the category.

provided by an msrquery in the context of Documentation

labeledList LabeledList 0..1 aggr This represents a labeled list.

*Class* «atpMixed» **DocumentationBlock**

p MultiLanguage

Paragraph

4

<span id="page-208-1"></span>**Table D.33: EcucAbstractStringParamDef**

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-212-0)*,

defaultValue Boolean 0..1 attr Default value of the boolean configuration parameter.

<span id="page-208-2"></span>**Table D.34: EcucBooleanParamDef**

*Note* Specify alternative references where in the ECU Configuration description only one of the specified

*Base ARObject*, *AtpDefinition*, *EcucAbstractInternalReferenceDef*, *EcucAbstractReferenceDef*, *EcucCommon Attributes*, *EcucDefinitionElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

destination [EcucContainerDef](#page-208-0) \* ref All the possible parameter containers for the reference

<span id="page-208-0"></span>**Table D.35: EcucChoiceReferenceDef**

*Base ARObject*, *AtpDefinition*, *EcucDefinitionElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

destinationUri EcucDestinationUriDef \* ref Several destinationUris can be defined for an Ecuc

5

— AUTOSAR CONFIDENTIAL —

Defs.

**Stereotypes:** atpUriDef

are specified.

**Stereotypes:** atpUriDef

RegularExpression 0..1 attr This represents the regular expression which shall be

used to validate the string parameter value.

atpVariation: [RS\_ECUC\_00083] **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=codeGenerationTime

ContainerDef. With such destinationUris an Ecuc ContainerDef is applicable for several EcucUriReference

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Class* «atpVariation» *EcucAbstractStringParamDef* (abstract)

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:** xml.sequenceOffset=0

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

references will actually be used.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Subclasses* EcucChoiceContainerDef, EcucParamConfContainerDef *Attribute Type Mul. Kind Note*

*Note* Base class used to gather common attributes of configuration container definitions.

*Class* **EcucBooleanParamDef**

*Class* **EcucChoiceReferenceDef**

*Class EcucContainerDef* (abstract)

209 of 239

regular Expression

maxLength PositiveInteger 0..1 attr Max length allowed for this string. minLength PositiveInteger 0..1 attr Min length allowed for this string.

*Note* Configuration parameter type for Boolean. Allowed values are true and false.

*[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

4

\* aggr Specifies which MultiplicityConfigurationClass this

this aggregation is mandatory.

means yes, FALSE means no.

STANDARDIZED\_MODULE\_DEFINITION.

Plural=MULTIPLICITY-CONFIG-CLASSES

definition shall be provided with an index.

Configuration Parameter Definition. **Tags:** xml.sequenceOffset=-10

atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

atpVariation: [RS\_ECUC\_00078] **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

Point.shortLabel

\* aggr Aggregates all References with this container. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=definition, variationPoint.shortLabel

**Tags:** atp.Splitkey=definition, variationPoint.shortLabel

**Tags:** atp.Splitkey=definition, shortName, variation

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

instances in different post-build variants (previously known as post-build selectable configuration sets). TRUE

has the Category

**Tags:** xml.name

Boolean 0..1 attr Indicates if a container may have different number of

requiresIndex Boolean 0..1 attr Used to define whether the value element for this

<span id="page-209-0"></span>**Table D.36: EcucContainerDef**

definition [EcucContainerDef](#page-208-0) 1 ref Reference to the definition of this Container in the ECU

parameterValue [EcucParameterValue](#page-213-0) \* aggr Aggregates all ECU Configuration Values within this

subContainer [EcucContainerValue](#page-209-0) \* aggr Aggregates all sub-containers within this container.

**Table D.37: EcucContainerValue**

— AUTOSAR CONFIDENTIAL —

Container.

container is available for which ConfigurationVariant. This aggregation is optional if the surrounding EcucModuleDef

If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION and if the upperMultiplicity is greater than the lowerMultiplicity then

*Class EcucContainerDef* (abstract)

*Class* **EcucContainerValue**

referenceValue EcucAbstractReference Value

210 of 239

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mul. Kind Note*

*Note* Represents a Container definition in the ECU Configuration Description.

*Base ARObject*, *EcucIndexableValue*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

EcucMultiplicity ConfigurationClass

multiplicity ConfigClass

postBuildVariant Multiplicity

*Class* **EcucDefinitionCollection**

*Class* **EcucEnumerationParamDef**

literal EcucEnumerationLiteral Def

*Class* **EcucFloatParamDef**

211 of 239

<span id="page-210-0"></span>templates structure.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

*Note* Configuration parameter type for Enumeration. **Tags:** xml.sequenceOffset=0

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

**Tags:** xml.sequenceOffset=0

*Attribute Type Mul. Kind Note*

*Note* Configuration parameter type for Float.

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Note* This represents the anchor point of an ECU Configuration Parameter Definition within the AUTOSAR

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

<span id="page-210-2"></span>**Table D.38: EcucDefinitionCollection**

software modules.

enumeration.

\* aggr Aggregation on the literals used to define this enumeration parameter.

ModuleDef has the category

aggregation is mandatory. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

atpVariation: [RS\_ECUC\_00083] **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=codeGenerationTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

This string needs to be one of the literals specified for this

This aggregation is optional if the surrounding Ecuc

STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION then this

module [EcucModuleDef](#page-211-0) 1..\* ref References to the module definitions of individual

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-212-0)*,

defaultValue [Identifier](#page-57-1) 0..1 attr Default value of the enumeration configuration parameter.

<span id="page-210-1"></span>**Table D.39: EcucEnumerationParamDef**

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-212-0)*,

defaultValue Float 0..1 attr Default value of the float configuration parameter.

5

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=EcucDefinitionCollections

4

<span id="page-211-1"></span>**Table D.40: EcucFloatParamDef**

atpVariation: [RS\_ECUC\_00084] **Stereotypes:** atpVariation

atpVariation: [RS\_ECUC\_00084] **Stereotypes:** atpVariation

atpVariation: [RS\_ECUC\_00083] **Stereotypes:** atpVariation

atpVariation: [RS\_ECUC\_00084] **Stereotypes:** atpVariation

atpVariation: [RS\_ECUC\_00084] **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

The shortName of the module definition of a Complex Driver is always "Cdd". Therefore for CDD modules the module apiServicePrefix is described with this attribute.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

max [Limit](#page-219-2) 0..1 attr Max value allowed for the parameter defined.

min [Limit](#page-219-2) 0..1 attr Min value allowed for the parameter defined.

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-212-0)*,

max UnlimitedInteger 0..1 attr Max value allowed for the parameter defined.

min UnlimitedInteger 0..1 attr Min value allowed for the parameter defined.

<span id="page-211-0"></span>**Table D.41: EcucIntegerParamDef**

*Note* Used as the top-level element for configuration definition for Software Modules, including BSW and RTE

*DefinitionElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

Prefix.

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *AtpDefinition*, *CollectableElement*, *Ecuc*

apiServicePrefix [CIdentifier](#page-57-3) 0..1 attr For CDD modules this attribute holds the apiService

5

— AUTOSAR CONFIDENTIAL —

defaultValue UnlimitedInteger 0..1 attr Default value of the integer configuration parameter.

*Class* **EcucFloatParamDef**

*Class* **EcucIntegerParamDef**

*Class* **EcucModuleDef**

212 of 239

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

*Note* Configuration parameter type for Integer.

**Tags:** xml.sequenceOffset=0

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:** atp.recommendedPackage=EcucModuleDefs

as well as ECU Infrastructure.

*Attribute Type Mul. Kind Note*

4

<span id="page-212-1"></span>**Table D.42: EcucModuleDef**

<span id="page-212-0"></span>**Table D.43: EcucNumericalParamValue**

*Note* Abstract class used to define the similarities of all ECU Configuration Parameter types defined as

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

*Subclasses [EcucAbstractStringParamDef](#page-207-1)*, EcucAddInfoParamDef, [EcucBooleanParamDef,](#page-208-1) [EcucEnumerationParam](#page-210-2)

5

— AUTOSAR CONFIDENTIAL —

value Numerical 1 attr Value which is subject to variant handling.

specific module definition. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=11

ModuleDef has the category

reference is mandatory. **Stereotypes:** atpUriDef

this software module.

attribute is mandatory.

atpVariation: [RS\_ECUC\_00080] **Stereotypes:** atpVariation

0..1 aggr A derivation of a Configuration Parameter value can be

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

computational rules.

specified by an informal Calculation Formula or by a formal language that can be used to specify the

**Tags:** vh.latestBindingTime=preCompileTime

(previously known as post-build selectable configuration

Definition to the Standardized Module Definition it refines.

this reference shall not be provided. In case this Ecuc

This attribute is optional if the EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION then this

VENDOR\_SPECIFIC\_MODULE\_DEFINITION this

sets). TRUE means yes, FALSE means no.

In case this EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION

\* attr Specifies which ConfigurationVariants are supported by

Boolean 0..1 attr Indicates if a module supports different post-build variants

[EcucModuleDef](#page-211-0) 0..1 ref Optional reference from the Vendor Specific Module

container [EcucContainerDef](#page-208-0) 1..\* aggr Aggregates the top-level container definitions of this

*Class* **EcucModuleDef**

EcucConfiguration VariantEnum

*Class* **EcucNumericalParamValue**

*Class EcucParameterDef* (abstract)

subclasses.

Specification

derivation EcucDerivation

213 of 239

*[Referrable](#page-220-0)*, *[Referrable](#page-225-1)*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding the value which is subject to variant handling. *Base ARObject*, *EcucIndexableValue*, *[EcucParameterValue](#page-213-0) Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mul. Kind Note*

[Def,](#page-210-2) [EcucFloatParamDef,](#page-210-1) [EcucIntegerParamDef](#page-211-1)

postBuildVariant Support

refinedModule

supported ConfigVariant

<span id="page-212-2"></span>Def

with the aggregating container, to derive a symbolic name definition. See chapter "Representation of Symbolic Names" in Ecuc specification for more details.

If withAuto is "true" it shall be possible to set the "isAuto Value" attribute of the respective parameter to "true". This means that the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These implicit updated values might require a re-generation of other modules which reference these

If withAuto is "false" it shall not be possible to set the "is AutoValue" attribute of the respective parameter to "true".

ECU Configuration Parameter Values. These are not intended as documentation but are mere design notes.

subclasses in the ECU Configuration Parameter

If isAutoValue is set to "true" the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These implicit updated values might require a re-generation of other modules which

If isAutoValue is not present the default is "false".

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=-10

isAutoValue can be set to "true".

reference these values.

**Tags:** xml.sequenceOffset=20

Definition.

If withAuto is not present the default is "false".

specify this parameter value as "AUTO".

4

withAuto Boolean 0..1 attr Specifies whether it shall be allowed on the value side to

<span id="page-213-0"></span>**Table D.44: EcucParameterDef**

annotation Annotation \* aggr Possibility to provide additional notes while defining the

definition [EcucParameterDef](#page-212-0) 1 ref Reference to the definition of this EcucParameterValue

isAutoValue Boolean 0..1 attr If withAuto is set to "true" for this parameter definition the

**Table D.45: EcucParameterValue**

— AUTOSAR CONFIDENTIAL —

Boolean 1 attr Specifies that this parameter's value is used, together

values.

*Class EcucParameterDef* (abstract)

*Class EcucParameterValue* (abstract)

*Base ARObject*, *EcucIndexableValue*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Common class to all types of configuration values.

*Attribute Type Mul. Kind Note*

*Subclasses* EcucAddInfoParamValue, [EcucNumericalParamValue,](#page-212-1) [EcucTextualParamValue](#page-214-1)

symbolicName Value

*Class* **EcucReferenceDef**

*Class* **EcucTextualParamValue**

*Class* **EcucUriReferenceDef**

*Class* **FlatMap**

215 of 239

Prototype.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding a value which is not subject to variation. *Base ARObject*, *EcucIndexableValue*, *[EcucParameterValue](#page-213-0) Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

applied to a system, system extract or ECU-extract.

**Tags:** atp.recommendedPackage=FlatMaps

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

concrete definition of the target container.

*Note* Specify references within the ECU Configuration Description between parameter containers.

*Base ARObject*, *AtpDefinition*, *EcucAbstractInternalReferenceDef*, *EcucAbstractReferenceDef*, *EcucCommon Attributes*, *EcucDefinitionElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

destination [EcucContainerDef](#page-208-0) 1 ref Exactly one reference to a parameter container is allowed

<span id="page-214-2"></span><span id="page-214-1"></span>**Table D.46: EcucReferenceDef**

value VerbatimString 1 attr Value of the parameter, not subject to variant handling. **Table D.47: EcucTextualParamValue**

*Note* Definition of reference with a destination that is specified via a destinationUri. With such a reference it is

*Base ARObject*, *AtpDefinition*, *EcucAbstractInternalReferenceDef*, *EcucAbstractReferenceDef*, *EcucCommon Attributes*, *EcucDefinitionElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

<span id="page-214-0"></span>**Table D.48: EcucUriReferenceDef**

*Note* Contains a flat list of references to software objects. This list is used to identify instances and to resolve

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

5

— AUTOSAR CONFIDENTIAL —

name conflicts. The scope is given by the RootSwCompositionPrototype for which it is used, i.e. it can be

An instance of FlatMap may also be used in a preliminary context, e.g. in the scope of a software component before integration into a system. In this case it is not referred by a RootSwComposition

destinationUri EcucDestinationUriDef 1 ref Any EcucContainerDef with a destinationUri that is

<span id="page-214-3"></span>possible to define a reference to a EcucContainerDef in a different module independent from the

defines a valid target. **Stereotypes:** atpUriDef

identical to the destinationUri that is referenced here

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

as destination.

**Stereotypes:** atpUriDef

The variation point accounts for the fact, that the system in scope can be subject to variability, and thus the existence of some instances is variable.

The aggregation has been made splitable because the content might be contributed by different stakeholders at different times in the workflow. Plus, the overall size might be so big that eventually it becomes more manageable if

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

it is distributed over several files. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

4

**Table D.49: FlatMap**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* [ARPackage,](#page-187-1) *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

<span id="page-215-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

CryptoCipherSuite, Topic1, TpAddress, [TraceableText,](#page-32-0) *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, VariableAccess, VariationPointProxy, ViewMap, VlanConfig, Wait

5

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServer CallResultPoint, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgument Instance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModuleDependency, *BuildAction Entity*, [BuildActionEnvironment,](#page-200-0) CanTpAddress, CanTpChannel, CanTpNode, Chapter, [ClassContent](#page-124-2) [Conditional,](#page-124-2) ClientIdDefinition, [ClientServerOperation,](#page-201-0) Code, *CollectableElement*, ComManagement Mapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, [ConsistencyNeeds,](#page-204-0) ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *Crypto ServiceMapping*, [DataPrototypeGroup,](#page-205-1) DataTransformation, DependencyOnArtifact, *DiagEvent DebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibit Source, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutineSubfunction*, DoIpLogicAddress, EC UMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, [EcucContainerValue,](#page-209-0) *EcucDefinition Element*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, End ToEndProtection, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTp Node, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPv6Ext HeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939 SharedAddressCluster, J1939TpNode, [Keyword,](#page-92-1) [LifeCycleState,](#page-218-0) LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *[Packageable](#page-222-0) [Element](#page-222-0)*, ParameterAccess, PduToFrameMapping, PduTriggering, PerInstanceMemory, *Physical Channel*, PortGroup, *[PortInterfaceMapping](#page-223-1)*, PossibleErrorReaction, ResourceConsumption, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, [RunnableEntityGroup,](#page-228-0) *SdgAttribute*, [SdgClass,](#page-229-1) SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, *ServerCallPoint*, *ServiceNeeds*, SocketAddress, SomeipTpChannel, *[SpecElementReference](#page-104-2)*, *StackUsage*, [Structured](#page-32-1) [Req,](#page-32-1) SwGenericAxisParamType, [SwServiceArg,](#page-232-1) SwcServiceDependency, SwcToApplicationPartition Mapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilterList, Timing Condition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Tls

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

instance FlatInstanceDescriptor 1..\* aggr A descriptor instance aggregated in the flat map.

*Class* **FlatMap**

*Class Identifiable* (abstract)

Point

216 of 239

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

4

<span id="page-216-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-216-0"></span>introduction [DocumentationBlock](#page-206-0) 0..1 aggr This represents more information about how the object in

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

models.

An example is

**Table D.50: Identifiable**

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.attribute=true

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

the IDs is not in practice disputed.

question is built or is used. Therefore it is a

are mere design notes.

DocumentationBlock.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR

The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of

If the id namespace is omitted, DCE is assumed.

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-216-2"></span>*Class Identifiable* (abstract) desc MultiLanguageOverview Paragraph

*Class* **ImplementationDataType**

<span id="page-217-1"></span>C-code.

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Class* **LifeCycleInfo**

*Base ARObject*

218 of 239

use instead

*[Element](#page-222-0)*, *[Referrable](#page-225-1)*

ImplementationData TypeElement

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base [ARElement](#page-187-2)*, *ARObject*, *AbstractImplementationDataType*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Packageable](#page-222-0)*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

DataType.

definitions.

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-217-2"></span>**Table D.51: ImplementationDataType**

*Note* LifeCycleInfo describes the life cycle state of an element together with additional information like what to

<span id="page-217-0"></span>lcObject [Referrable](#page-225-1) 1 ref Element(s) have the life cycle as described in lcState. lcState [LifeCycleState](#page-218-0) 0..1 ref This denotes the particular state assigned to the object.

periodBegin LifeCyclePeriod 0..1 aggr Starting point of period in which the element has the

5

— AUTOSAR CONFIDENTIAL —

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

**Tags:** atp.Status=draft

data type is a variable size array.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

AUTOSAR toolchain is supposed to trigger data type

If no lcState is given then the default life cycle state of Life

denoted life cycle state lcState. If no periodBegin is given then the default period begin of LifeCycleInfoSet is

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

CycleInfoSet is assumed.

assumed.

have the denoted life cycle state lcState any more. If no periodEnd is given then the default period begin of Life

Only relevant in case of life cycle states lcState unlike

In case there are multiple references the exact semantics

LifeCycleInfo elements within the LifeCycleInfoSet if no life cycle state is stated there explicitly. I.e. the defaultLc State can be overwritten in LifeCycleInfo elements.

lifeCycleInfo apply. Note that the default period can be overridden for each lifeCycleInfo individually.

which all specified lifeCycleInfo apply. Note that the default period can be overridden for each lifeCycleInfo

1 ref This denotes the life cycle states applicable to the current

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

• the semantics of useInstead

must be individually described in the remark.

• why the element was given the specified life cycle

CycleInfoSet is assumed.

denoted in referrable.

"valid".

The information can be defined for a particular period. This supports the definition of transition plans.

LifeCyclePeriod 0..1 aggr Default starting point of period in which all the specified

LifeCyclePeriod 0..1 aggr Default expiry date, i.e. default end point of period for

individually.

life cycle info set.

4

periodEnd LifeCyclePeriod 0..1 aggr Expiry date, i.e. end point of period the element does not

<span id="page-218-2"></span>useInstead [Referrable](#page-225-1) \* ref Element(s) that should be used instead of the one

<span id="page-218-1"></span>**Table D.52: LifeCycleInfo**

*Note* This meta class represents the ability to attach a life cycle information to a particular set of elements.

*Base [ARElement](#page-187-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Packageable](#page-222-0)*

defaultLcState [LifeCycleState](#page-218-0) 1 ref This denotes the default life cycle state. To be used in all

lifeCycleInfo [LifeCycleInfo](#page-217-2) \* aggr This represents one particular life cycle information.

*Base ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

<span id="page-218-0"></span>**Table D.53: LifeCycleInfoSet**

5

— AUTOSAR CONFIDENTIAL —

remark [DocumentationBlock](#page-206-0) 0..1 aggr Remark describing for example

If no period is specified, the life cycle state applies forever. **Tags:** atp.recommendedPackage=LifeCycleInfoSets

*Class* **LifeCycleInfo**

*Class* **LifeCycleInfoSet**

defaultPeriod Begin

defaultPeriod End

usedLifeCycle StateDefinition Group

219 of 239

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

<span id="page-218-3"></span>*[Element](#page-222-0)*, *[Referrable](#page-225-1)*

[LifeCycleStateDefinition](#page-219-0)

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

*Attribute Type Mul. Kind Note*

*Note* This meta class represents one particular state in the LifeCycle.

[Group](#page-219-0)

*Class* **LifeCycleState**

*Attribute Type Mul. Kind Note*

4

<span id="page-219-0"></span>**Table D.54: LifeCycleState**

*Note* This meta class represents the ability to define the states and properties of one particular life cycle.

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

lcState [LifeCycleState](#page-218-0) \* aggr Describes a single life cycle state of this life cycle state

<span id="page-219-2"></span>**Table D.55: LifeCycleStateDefinitionGroup**

*Note* This class represents the ability to express a numerical limit. Note that this is in fact a NumericalVariation

intervalType IntervalTypeEnum 0..1 attr This specifies the type of the interval. If the attribute is

<span id="page-219-1"></span>**Table D.56: Limit**

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

initialMode ModeDeclaration 1 ref The initial mode of the ModeDeclarationGroup. This

5

— AUTOSAR CONFIDENTIAL —

ModeDeclaration 1..\* aggr The ModeDeclarations collected in this ModeDeclaration Group.

ModeErrorBehavior 0..1 aggr This represents the ability to define the error behavior

**Stereotypes:** atpVariation

definition group.

**Tags:** xml.attribute=true

missing the interval shall be considered as "CLOSED".

mode is active before any mode switches occurred.

**Tags:** vh.latestBindingTime=blueprintDerivationTime

mode user side (e.g. terminated mode user).

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

expected by the mode manager in case of errors on the

**Tags:** atp.recommendedPackage=LifeCycleStateDefintionGroups

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

*Class* **LifeCycleState**

*Primitive* **Limit**

– – – – –

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

*Attribute Type Mul. Kind Note*

<span id="page-219-3"></span>xml.xsd.type=string

*Class* **ModeDeclarationGroup**

mode Declaration

modeManager ErrorBehavior

220 of 239

*Attribute Datatype Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Attribute Type Mul. Kind Note*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:** atp.ManifestKind=ExecutionManifest,MachineManifest atp.recommendedPackage=ModeDeclarationGroups

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

Point but has the additional attribute intervalType. **Tags:** xml.xsd.customType=LIMIT-VALUE

*Class* **LifeCycleStateDefinitionGroup**

4

<span id="page-220-0"></span>**Table D.57: ModeDeclarationGroup**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

**Table D.58: MultilanguageReferrable**

aliveTimeout TimeValue 1 attr Specify the amount of time (in seconds) after which the

enableUpdate Boolean 1 attr This attribute controls whether application code is entitled

filter DataFilter 0..1 aggr The applicable filter algorithm for filtering the value of the

5

— AUTOSAR CONFIDENTIAL —

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-215-0)*, SdgCaption, *TraceReferrable*, *[Traceable](#page-31-0)*

also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

ModeErrorBehavior 0..1 aggr This represents the definition of the error behavior

PositiveInteger 0..1 attr The value of this attribute shall be taken into account by

ModeDeclarationGroup

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode manager).

the RTE generator for programmatically representing a value used for the transition between two statuses.

<span id="page-220-2"></span>0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

software component (via the RTE) needs to be notified if the corresponding data item have not been received according to the specified timing description.

If the aliveTimeout attribute is 0 no timeout monitoring

to check whether the value of the corresponding Variable

exist. If the attribute does not exist or is set to false then the Rte\_IStatus API may still exist in response to the

5

VariableDataPrototype the "never received" flag is available. If yes, the RTE is supposed to assume that initially the VariableDataPrototype has not been received

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

shall be performed.

Boolean 0..1 attr If this attribute is set to true than the Rte\_IStatus API shall

Boolean 1 attr This attribute specifies whether for the corresponding

before.

DataPrototype has been updated.

corresponding dataElement.

existence of further conditions.

modeTransition ModeTransition \* aggr This represents the avaliable ModeTransitions of the

*Class* **ModeDeclarationGroup**

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Note* Communication attributes specific to non-queued receiving.

*Base ARObject*, *[RPortComSpec](#page-224-1)*, *ReceiverComSpec Attribute Type Mul. Kind Note*

*Base ARObject*, *[Referrable](#page-225-1)*

<span id="page-220-1"></span>longName MultilanguageLong Name

*Class* **NonqueuedReceiverComSpec**

modeUserError Behavior

onTransition Value

handleData Status

handleNever Received

4 After the first reception of the corresponding VariableData

• If the value of this attribute is set to "true" the flag

• If set to "false", the RTE shall not support the "never received" functionality for the corresponding VariableDataPrototype.

not yet initialized. If the sender also specifies an initial

value the receiver's value will be used.

initialized, but receiver needs data already.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Prototype the flag is cleared.

is required.

handling of timeouts.

in the case of a timeout.

HandleTimeoutEnum 1 attr This attribute controls the behavior with respect to the

ValueSpecification 0..1 aggr This attribute represents the substitution value applicable

4

initValue ValueSpecification 0..1 aggr Initial value to be used in case the sending component is

<span id="page-221-2"></span>**Table D.59: NonqueuedReceiverComSpec**

<span id="page-221-3"></span>initValue ValueSpecification 1 aggr Initial value to be sent if sender component is not yet fully

<span id="page-221-1"></span>**Table D.60: NonqueuedSenderComSpec**

*Note* Communication attributes of a provided PortPrototype. This class will contain attributes that are valid for

*Subclasses* ModeSwitchSenderComSpec, NvProvideComSpec, ParameterProvideComSpec, *SenderComSpec*,

<span id="page-221-0"></span>**Table D.61: PPortComSpec**

*Base ARObject*, *AbstractProvidedPortPrototype*, *[AtpBlueprintable](#page-45-1)*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-215-0)*,

5

— AUTOSAR CONFIDENTIAL —

all kinds of provide ports, independent of client-server or sender-receiver communication patterns.

*Class* **NonqueuedReceiverComSpec**

*Class* **NonqueuedSenderComSpec**

*Class PPortComSpec* (abstract)

ServerComSpec

*Attribute Type Mul. Kind Note* – – – – –

*Note* Component port providing a certain port interface.

*Attribute Type Mul. Kind Note*

*Base ARObject*

*Class* **PPortPrototype**

222 of 239

*Base ARObject*, *[PPortComSpec](#page-221-1)*, *SenderComSpec Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*[MultilanguageReferrable](#page-220-0)*, *[PortPrototype](#page-224-0)*, *[Referrable](#page-225-1)*

*Note* Communication attributes for non-queued sender/receiver communication (sender side)

handleTimeout

Type

timeout Substitution Value

4

[PortInterface](#page-223-0) 1 tref The interface that this port provides.

<span id="page-222-1"></span>**Table D.62: PPortPrototype**

<span id="page-222-0"></span>**Table D.63: PRPortPrototype**

<span id="page-222-2"></span>**Table D.64: PackageableElement**

*Note* A PortDefinedArgumentValue is passed to a RunnableEntity dealing with the ClientServerOperations

**Table D.65: PortDefinedArgumentValue**

— AUTOSAR CONFIDENTIAL —

provided by a given PortPrototype. Note that this is restricted to PPortPrototypes of a ClientServer

1 tref The implementation type of this argument value. It should not be composite type or a pointer.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Stereotypes:** isOfType

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPIOptions

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *[AtpBlueprintable](#page-45-1)*, *Atp Feature*, *AtpPrototype*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[PortPrototype](#page-224-0)*, *[Referrable](#page-225-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* This meta-class specifies the ability to be a member of an AUTOSAR package. *Base ARObject*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Attribute Type Mul. Kind Note*

*Subclasses [ARElement](#page-187-2)*, EnumerationMappingTable, *FibexElement Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

value ValueSpecification 1 aggr Specifies the actual value.

*Class PackageableElement* (abstract)

*Class* **PortDefinedArgumentValue**

Interface.

valueType [ImplementationData](#page-217-1) [Type](#page-217-1)

*Base ARObject*

223 of 239

**Stereotypes:** isOfType

[PortInterface](#page-223-0) 1 tref This represents the PortInterface used to type the PRPort Prototype

**Stereotypes:** isOfType

*Class* **PPortPrototype**

*Class* **PRPortPrototype**

provided Interface

provided Required Interface

<span id="page-223-0"></span>*Class PortInterface* (abstract)

*Class PortInterfaceMapping* (abstract)

InterfaceMapping

*Attribute Type Mul. Kind Note* – – – – –

range).

*Class* **PortInterfaceMappingSet**

224 of 239

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

**Tags:** atp.recommendedPackage=PortInterfaceMappingSets

*Note* Specifies a set of (one or more) PortInterfaceMappings.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

*Subclasses* ClientServerInterface, *DataInterface*, ModeSwitchInterface, TriggerInterface

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

isService Boolean 1 attr This flag is set if the PortInterface is to be used for

serviceKind ServiceProviderEnum 0..1 attr This attribute provides further details about the nature of

<span id="page-223-1"></span>**Table D.66: PortInterface**

*Note* Specifies one PortInterfaceMapping to support the connection of Ports typed by two different Port

*Subclasses* ClientServerInterfaceMapping, ModeInterfaceMapping, TriggerInterfaceMapping, VariableAndParameter

<span id="page-223-2"></span>**Table D.67: PortInterfaceMapping**

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

5

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Base ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

communication between an

Otherwise the flag is not set.

the applied service.

Interfaces with PortInterface elements having unequal names and/or unequal semantic (resolution or

• ApplicationSwComponentType or • ServiceProxySwComponentType or • SensorActuatorSwComponentType or • ComplexDeviceDriverSwComponentType

• ServiceSwComponentType • EcuAbstractionSwComponentType and a ServiceSwComponentType (namely an AUTOSAR Service) located on the same ECU.

connection of Ports typed by two different PortInterfaces with PortInterface elements having unequal names and/or

**Tags:** vh.latestBindingTime=blueprintDerivationTime

unequal semantic (resolution or range).

**Stereotypes:** atpVariation

client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

4

<span id="page-224-0"></span>**Table D.68: PortInterfaceMappingSet**

*Base ARObject*, *[AtpBlueprintable](#page-45-1)*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

<span id="page-224-1"></span>**Table D.69: PortPrototype**

*Note* Communication attributes of a required PortPrototype. This class will contain attributes that are valid for

*Subclasses* ClientComSpec, ModeSwitchReceiverComSpec, NvRequireComSpec, ParameterRequireComSpec,

**Table D.70: RPortComSpec**

— AUTOSAR CONFIDENTIAL —

all kinds of require-ports, independent of client-server or sender-receiver communication patterns.

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

[PortInterfaceMapping](#page-223-1) 1..\* aggr Specifies one PortInterfaceMapping to support the

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to

*Class* **PortInterfaceMappingSet**

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

*Class RPortComSpec* (abstract)

*ReceiverComSpec*

*Attribute Type Mul. Kind Note* – – – – –

*Base ARObject*

Annotation

IoHwAbstractionServer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Attribute Type Mul. Kind Note*

portInterface Mapping

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

*Class* **RPortPrototype**

*Class Referrable* (abstract)

TpConnectionIdent

*[Referrable](#page-220-0)*, *[Referrable](#page-225-1)*

AsynchronousServer CallResultPoint

RunnableEntity Argument

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Base ARObject*

*Class* **RunnableEntity**

required Interface

shortName Fragment

argument (ordered)

asynchronous ServerCall ResultPoint

226 of 239

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-225-3"></span>*[MultilanguageReferrable](#page-220-0)*, *[PortPrototype](#page-224-0)*, *[Referrable](#page-225-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Base ARObject*, *AbstractRequiredPortPrototype*, *[AtpBlueprintable](#page-45-1)*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-215-0)*,

<span id="page-225-1"></span>**Table D.71: RPortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-225-0"></span>shortName [Identifier](#page-57-1) 1 attr This specifies an identifying shortName for the object. It

<span id="page-225-2"></span>**Table D.72: Referrable**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *ExecutableEntity*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

[PortInterface](#page-223-0) 1 tref The interface that this port requires, i.e. the port depends

VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *[MultilanguageReferrable](#page-220-0)*, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, TimeSyncServerConfiguration,

**Stereotypes:** isOfType

on another port providing the specified interface.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Tags:** xml.enforceMinMultiplicity=true

composed of several shortNameFragments.

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and 5

xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

4 the variant existence of server call result points in the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this form of concurrency. Note that the default value of this

of a sender-receiver PortPrototype or nv data of a nv data

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of

The aggregation of dataReceivePointByValue is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of 5

of data receive points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

an argument in the function signature.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

4

implementation.

attribute is set to "false".

Boolean 1 attr If the value of this attribute is set to "true" the enclosing

VariableAccess \* aggr RunnableEntity has implicit read access to dataElement

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

dataSendPoint VariableAccess \* aggr RunnableEntity has explicit write access to dataElement

5

— AUTOSAR CONFIDENTIAL —

PortPrototype.

the return value.

PortPrototype.

PortPrototype.

*Class* **RunnableEntity**

canBeInvoked Concurrently

dataRead Access

dataReceive PointBy Argument

dataReceive PointByValue

4 sender receiver PortPrototype or the variant existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

**Tags:** atp.Splitkey=externalTriggeringPoint, variation

variability with the purpose to support the variant existence of internal triggering points in the

The aggregation of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode

The aggregation of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional 5

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

access points in the implementation. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=modeAccessPoint, variation

vh.latestBindingTime=preCompileTime

switch points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

4

VariableAccess \* aggr RunnableEntity has implicit write access to dataElement

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

ModeAccessPoint \* aggr The runnable has a mode access point.

ModeSwitchPoint \* aggr The runnable has a mode switch point.

5

— AUTOSAR CONFIDENTIAL —

ParameterAccess \* aggr The presence of a ParameterAccess implies that a

Prototype.

Point.shortLabel

implementation.

Point.shortLabel

PortPrototype.

*Class* **RunnableEntity**

dataWrite Access

external TriggeringPoint

internal TriggeringPoint

modeAccess Point

modeSwitch Point

parameter Access

4 existence of parameter ports and component local parameters as well as the variant existence of Parameter

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

server call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

required during the RTE contract phase.

explicitInterRunnableVariable.

explicitInterRunnableVariable.

4

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint.

symbol [CIdentifier](#page-57-3) 1 attr The symbol describing this RunnableEntity's entry point.

<span id="page-228-0"></span>**Table D.73: RunnableEntity**

*Note* This meta-class represents the ability to define a collection of RunnableEntities. The collection can be

5

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::ImplicitCommunicationBehavior

VariableAccess \* aggr The presence of a writtenLocalVariable implies that a

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

VariableAccess \* aggr The presence of a readLocalVariable implies that a

*Class* **RunnableEntity**

readLocal Variable

writtenLocal Variable

229 of 239

*Class* **RunnableEntityGroup**

nested.

*[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

belong to the enclosing RunnableEntityGroup.

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=40

**Tags:** xml.namePlural=SDG-CLASSES

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

special data group.

MetaClassName 0..1 attr The AUTOSAR Meta-Class that may be extended by this SdgClass.

have a caption can be referenced **Tags:** xml.sequenceOffset=20

4

<span id="page-229-1"></span>**Table D.74: RunnableEntityGroup**

*Note* An SdgClass specifies the name and structure of the SDG that may be used to store proprietary data in

SdgAttribute \* aggr Defintion of the structure of the Sdg

caption Boolean 0..1 attr Specifies if a caption is required. Note: only Sdgs that

sdgConstraint [TraceableText](#page-32-0) \* ref Semantic constraints that restrict the structure of the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::SpecialDataDef

*Base [ARElement](#page-187-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Packageable](#page-222-0)*

sdgClass [SdgClass](#page-229-1) \* aggr The owned sdgClasses which define the structure of the

**Table D.76: SdgDef**

— AUTOSAR CONFIDENTIAL —

Sdgs

*Note* A SdgDef groups several SdgClasses which belong to the same extension. The concept of an SdgDef is similiar to an UML Profile.

<span id="page-229-0"></span>**Tags:** atp.recommendedPackage=SdgDefs

*[Element](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

**Table D.75: SdgClass**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::SpecialDataDef

*Base ARObject*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*, *SdgElementWithGid*

The SdgClass is similar to an UML stereotype.

[RunnableEntityGroup](#page-228-0) \* iref This represents the ability to define nested groups of

RunnableEntitys.

runnableEntity [RunnableEntity](#page-225-2) \* iref This represents a collection of RunnableEntitys that

*Class* **RunnableEntityGroup**

runnableEntity Group

attribute (ordered)

extendsMeta Class

230 of 239

*Class* **SdgDef**

*Class* **SdgClass**

an AUTOSAR model.

*Attribute Type Mul. Kind Note*

*Primitive* **SectionInitializationPolicyType**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes *Note* SectionInitializationPolicyType describes the intended initialization of MemorySections. The following values are standardized in AUTOSAR Methodology:

there might be several resets between power on resets.

**Tags:** xml.xsd.customType=SECTION-INITIALIZATION-POLICY-TYPE

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-237-1) 1..\* aggr The data elements of this SenderReceiverInterface.

<span id="page-230-0"></span>**Table D.78: SenderReceiverInterface**

*Note* Used to assign a common addressing method, e.g. common memory section, to data or code objects.

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

5

— AUTOSAR CONFIDENTIAL —

0..1 attr Enumeration to specify the name pattern of the Memory

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Allocation Keyword.

These objects could actually live in different modules or components.

**Tags:** atp.recommendedPackage=SwAddrMethods

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

<span id="page-230-1"></span>before one has written a value into it.

schema to ensure backward compatibility.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::DataDictionary::AuxillaryObjects

MemoryAllocation KeywordPolicyType

**Tags:** atp.recommendedPackage=PortInterfaces

xml.xsd.type=NMTOKEN

*Class* **SenderReceiverInterface**

*Class* **SwAddrMethod**

invalidation Policy

memory Allocation KeywordPolicy

231 of 239

• **NO-INIT**: No initialization and no clearing is performed. Such data elements shall not be read

• **INIT**: To be used for data that are initialized by every reset to the specified value (initValue). • **POWER-ON-INIT**: To be used for data that are initialized by "Power On" to the specified value

• **POWER-ON-CLEARED**: To be used for data that are initialized by "Power On" to zero. Note:

Please note that the values are defined similar to the representation of enumeration types in the XML

*DataInterface*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[PortInterface](#page-223-0)*, *[Referrable](#page-225-1)*

InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

(initValue). Note: there might be several resets between power on resets. • **CLEARED**: To be used for data that are initialized by every reset to zero.

<span id="page-230-2"></span>**Table D.77: SectionInitializationPolicyType**

intended properties of the MemorySection in with the

These properties are handled as to be selected. The

In the Memory Mapping configuration, this option list is used to determine an appropriate MemMapAddressing

(inclusive those which are implementing VariableData Prototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarData Prototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical semantic

intended options are mentioned in the list.

related objects shall be placed.

0..1 attr Specifies the expected initialization of the variables

as the attribute value "INIT"

**Stereotypes:** isOfType

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

associated with this addresssing method.

ModeSet.

mapped.

4

option [Identifier](#page-57-1) \* attr This attribute introduces the ability to specify further

sectionType MemorySectionType 0..1 attr Defines the type of memory sections which can be

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *BaseType*, *CollectableElement*, *[Identifiable](#page-215-0)*,

<span id="page-231-1"></span>**Table D.80: SwBaseType**

**Table D.81: SwComponentPrototype**

— AUTOSAR CONFIDENTIAL —

<span id="page-231-0"></span>**Table D.79: SwAddrMethod**

*Class* **SwAddrMethod**

*Class* **SwBaseType**

*Package* M2::MSR::AsamHdo::BaseTypes

*Class* **SwComponentPrototype**

232 of 239

*Note* This meta-class represents a base type used within ECU software. **Tags:** atp.recommendedPackage=BaseTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

type [SwComponentType](#page-232-0) 1 tref Type of the instance.

*Attribute Type Mul. Kind Note* – – – – –

*Note* Role of a software component within a composition.

*Attribute Type Mul. Kind Note*

*[MultilanguageReferrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*

[SectionInitialization](#page-230-1) [PolicyType](#page-230-1)

section Initialization Policy

*Class SwComponentType* (abstract)

SwComponent Documentation

*Package* M2::MSR::DataDictionary::ServiceProcessTask

argument has an implementationDataType. *Base ARObject*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1) Attribute Type Mul. Kind Note*

a return value.

*Class* **SwServiceArg**

direction ArgumentDirection Enum

233 of 239

consistency Needs

swComponent Documentation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1) Subclasses [AtomicSwComponentType](#page-191-1)*, CompositionSwComponentType, ParameterSwComponentType

port [PortPrototype](#page-224-0) \* aggr The PortPrototypes through which this SwComponent

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

<span id="page-232-1"></span>**Table D.82: SwComponentType**

*Note* Specifies the properties of a data object exchanged during the call of an SwService, e.g. an argument or

5

— AUTOSAR CONFIDENTIAL —

The SwServiceArg can also be used in the argument list of a C-macro. For this purpose the category shall be set to "MACRO". A reference to implementationDataType can optional be added if the actual

reasons.

portGroup PortGroup \* aggr A port group being part of this component.

<span id="page-232-0"></span>[ConsistencyNeeds](#page-204-0) \* aggr This represents the collection of ConsistencyNeeds

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 attr Specifies the direction of the data transfer. The direction

direction of formal arguments in C.

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=swComponentDocumentation,

relevant in the context of referencing SwComponentType.

shall indicate the direction of the actual information that is being consumed by the caller and/or the callee, not the

The attribute is optional for backwards compatibility

For example, if a pointer is used to pass a memory address for the expected result, the direction shall be 5

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Type can communicate.

**Stereotypes:** atpVariation

variationPoint.shortLabel

xml.sequenceOffset=-10

PortPrototypes.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

*Note* Base class for AUTOSAR software components.

*Attribute Type Mul. Kind Note*

4

If a pointer is used to pass a memory address with content to be read by the callee, its direction shall be "in".

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

\* aggr A mapping between a pair of SWC and BSW runnables.

\* aggr A pair of SWC and BSW mode group prototypes to be synchronized by the scheduler. **Stereotypes:** atpVariation

\* aggr A pair of SWC and BSW Triggers to be synchronized by

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

the scheduler.

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

<span id="page-233-0"></span>**Table D.84: SwcBswMapping**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-215-0)*, *InternalBehavior*, *[Multilanguage](#page-220-0)*

5

— AUTOSAR CONFIDENTIAL —

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

4

swArraysize ValueList 0..1 aggr This turns the argument of the service to an array.

*Note* Maps an SwcInternalBehavior to an BswInternalBehavior. This is required to coordinate the API

*Base [ARElement](#page-187-2)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*

Complex Driver Components by the RTE and the BSW scheduling mechanisms.

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

*Attribute Type Mul. Kind Note*

SwcBswRunnable Mapping

SwcBswSynchronized ModeGroupPrototype

SwcBswSynchronized

*[Referrable](#page-220-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

Trigger

*Class* **SwcInternalBehavior**

to.

**Tags:** atp.recommendedPackage=SwcBswMappings

bswBehavior [BswInternalBehavior](#page-193-0) 1 ref The mapped BswInternalBehavior

swcBehavior [SwcInternalBehavior](#page-233-0) 1 ref The mapped SwcInternalBehavior.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

SwDataDefProps 0..1 aggr Data properties of this SwServiceArg.

<span id="page-233-1"></span>**Table D.83: SwServiceArg**

"out".

generation and the scheduling for AUTOSAR Service Components, ECU Abstraction Components and

*Class* **SwServiceArg**

*Class* **SwcBswMapping**

swDataDef Props

runnable Mapping

synchronized ModeGroup

synchronized Trigger

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

When no SwcExclusiveAreaPolicy is specified for an

4

event RTEEvent \* aggr This is a RTEEvent specified for the particular Swc

[VariableDataPrototype](#page-237-1) \* aggr Defines an AUTOSAR typed memory-block that needs to

access via permanent blocks.

number of memory objects.

InternalBehavior.

algorithms.

[VariableDataPrototype](#page-237-1) \* aggr Implement state message semantics for establishing

[VariableDataPrototype](#page-237-1) \* aggr Implement state message semantics for establishing

5

— AUTOSAR CONFIDENTIAL —

component.

component.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=exclusiveAreaPolicy vh.latestBindingTime=preCompileTime

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

1 attr This attribute controls the behavior with respect to

communication among runnables of the same

The aggregation of explicitInterRunnableVariable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

stopping and restarting. The corresponding AtomicSw ComponentType may either not support stop and restart, or support only stop, or support both stop and restart.

communication among runnables of the same

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

The aggregation of implicitInterRunnableVariable is subject to variability with the purpose to support variability in the software components implementations. Typically 5

*Class* **SwcInternalBehavior**

arTypedPer Instance Memory

exclusiveArea Policy

explicitInter Runnable Variable

handle TerminationAnd Restart

implicitInter Runnable Variable

235 of 239

SwcExclusiveArea

HandleTerminationAnd RestartEnum

Policy

4 different algorithms in the implementation are requiring

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=includedModeDeclarationGroupSet

SwComponentType some data def properties of individual

The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of PortPrototypes and component local memories like "perInstanceParameter" or "arTypedPer

**Tags:** atp.Splitkey=instantiationDataDefProps, variation

The aggregation of PerInstanceMemory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true".

The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of

5

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

from a runnable to the RTE and vice versa.

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

instantiations can be modified.

DeclarationGroups **Stereotypes:** atpSplitable

InstanceMemory".

Point.shortLabel

software component.

number of memory objects.

number of memory objects.

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

5

— AUTOSAR CONFIDENTIAL —

ports.

4

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

*Class* **SwcInternalBehavior**

IncludedMode DeclarationGroupSet

Props

InstantiationDataDef

ParameterData Prototype

includedData TypeSet

includedMode Declaration GroupSet

instantiation DataDefProps

perInstance Memory

perInstance Parameter

4

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be

steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

between SwComponentPrototypes of the same Sw

The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=portAPIOption, variationPoint.short

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

provided in later development

aggregation is «atpSplitable».

number of memory objects.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

\* aggr Defines parameter(s) or characteristic value(s) shared

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

4

runnable [RunnableEntity](#page-225-2) \* aggr This is a RunnableEntity specified for the particular Swc

Label

InternalBehavior.

particular item.

ServiceNeeds.

ComponentType

Boolean 1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

**Table D.85: SwcInternalBehavior**

— AUTOSAR CONFIDENTIAL —

*Class* **SwcInternalBehavior**

SwcService Dependency

ParameterData Prototype

service Dependency

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

<span id="page-237-3"></span>related to hardware I/O, like physical sensors and actuators, at Virtual Function Bus (VFB) level.

*Class TDEventVfbPort* (abstract)

level.

portPrototype Blueprint

<span id="page-237-2"></span>Events::TDEventVfb

*DescriptionEvent*

*Attribute Type Mul. Kind Note*

*Class* **UnresolvedReferenceRestrictionWithSeverity**

*Attribute Type Mul. Kind Note* – – – – –

*Base ARObject*, *[RestrictionWithSeverity](#page-108-6)*

*Class* **VariableDataPrototype**

executes.

*Class* **VfbTiming**

238 of 239

*[Referrable](#page-220-0)*, *[Referrable](#page-225-1)*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

derived from the class TDEventVfb.

*Note* This restriction defines the severity level of unresolved references.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Note* A model element used to define timing descriptions and constraints at VFB level.

*[Referrable](#page-220-0)*, *[PackageableElement](#page-222-0)*, *[Referrable](#page-225-1)*, *TimingExtension*

**Tags:** atp.recommendedPackage=TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe specific timing event types at Virtual Function Bus (VFB)

*Base ARObject*, *[Identifiable](#page-215-0)*, *[MultilanguageReferrable](#page-220-0)*, *[Referrable](#page-225-1)*, *TDEventVfb*, *TimingDescription*, *Timing*

isExternal Boolean 1 attr This attribute is used to refer to external events that are

**Table D.86: TDEventVfbPort**

<span id="page-237-1"></span>**Table D.87: UnresolvedReferenceRestrictionWithSeverity**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table D.88: VariableDataPrototype**

*Base [ARElement](#page-187-2)*, *ARObject*, *[AtpBlueprint](#page-45-0)*, *[AtpBlueprintable](#page-45-1)*, *CollectableElement*, *[Identifiable](#page-215-0)*, *[Multilanguage](#page-220-0)*

5

— AUTOSAR CONFIDENTIAL —

might lead to a situation where the memory allocation can be avoided.

VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

<span id="page-237-0"></span>TimingDescriptions aggregated by VfbTiming are restricted to event chains referring to events which are

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::StandardizationTemplate::DataExchangePoint::DataFormatTailoring

[PortPrototypeBlueprint](#page-75-0) 0..1 ref The PortPrototypeBlueprint is the scope of the timing event.

*Subclasses* TDEventModeDeclaration, TDEventOperation, TDEventTrigger, TDEventVariableDataPrototype

port [PortPrototype](#page-224-0) 0..1 ref The port scope of the timing event.

timing descriptions and constraints must be defined within

preCompileTime

preCompileTime

4

<span id="page-238-1"></span>component [SwComponentType](#page-232-0) 1 ref This defines the scope of a VfbTiming. All corresponding

**Table D.89: VfbTiming**

**Variation Point Latest Binding Time**

[ConsistencyNeedsBlueprintSet](#page-204-1).[consistencyNeeds](#page-204-2) preCompileTime SwDataDefProps codeGenerationTime SwDataDefProps.swValueBlockSize preCompileTime SwDataDefProps.swValueBlockSizeMult preCompileTime SwTextProps.swMaxTextSize preCompileTime ValueList.vf preCompileTime

[BlueprintPolicyList](#page-46-0).[maxNumberOfElements](#page-46-3) blueprintDerivationTime [BlueprintPolicyList](#page-46-0).[minNumberOfElements](#page-46-4) blueprintDerivationTime

**Table E.1: Usage of variation points**

— AUTOSAR CONFIDENTIAL —

Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

this scope.

*Class* **VfbTiming**

[Mapping](#page-201-3)

239 of 239

[finedArgumentBlueprint](#page-201-1)

*Attribute Type Mul. Kind Note*

<span id="page-238-0"></span>**E Variation Points in this Template**

[ClientServerInterfaceToBswModuleEntryBlueprintMapping](#page-200-2).[operation-](#page-201-3)

[ClientServerInterfaceToBswModuleEntryBlueprintMapping](#page-200-2).[portDe-](#page-201-1)