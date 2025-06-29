**Document Title** Standardization Template

**Document Change History**

• introduce advisory markup

FormalBlueprintGenerator

• Migration of document to standard

• changed Document Status from Final

• editorial changes

• editorial changes

• editorial changes

items

1 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

• extend Blueprintables • update specification levels

document structure

Exchange Points

to published

• harmonize the use of BlueprintCondition,

• uptraces wrt. life cycles

• include ARMQL relevant parts • harmonize Blueprint parts

• convert constraints in specification

• introduction of platform based

• introduction of Profiles for Data

FO

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

**Document Identification No** 535

• introduction of LifeCycleState for constraint and specification items

• introduction of Blueprint Policy • include safety extension relevant

• extension of acceptance test items

• editorial changes including tagged

• editorial changes including tagged

• extension of blueprinting to further

• editorial changes including tagged

• extension of blueprinting to further AUTOSAR classes (e.g. build action

• introduction of life cycle support

• refinement of traceability support

• improvement of document

• update content of specification levels

• editorial changes

specification items

specification items

AUTOSAR classes

specification items

manifest)

traceability

Administration Initial Release

2 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

items

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Introduction](#page-10-0) 11

[2 Support for Traceability](#page-17-0) 18

[3 Life Cycle of AUTOSAR Definitions](#page-31-0) 32

[4 The Principles of Blueprints](#page-36-0) 37

[4.4 Applicable patterns to define attributes when deriving objects from](#page-55-0)

[5 Blueprintables defined in AUTOSAR Meta Model](#page-62-0) 63

4 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[5.1 Blueprinting AccessControl](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . 63 [5.2 Blueprinting AliasNameSet](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . 63 [5.3 Blueprinting ApplicationDataType](#page-62-3) . . . . . . . . . . . . . . . . . . . . . 63 [5.4 Blueprinting ARPackage](#page-62-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [5.5 Blueprinting BswModuleDescription](#page-62-5) . . . . . . . . . . . . . . . . . . . . 63 [5.6 Blueprinting BswModuleEntry](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64 [5.7 Blueprinting BswEntryRelationshipSet](#page-63-1) . . . . . . . . . . . . . . . . . . 64 [5.8 Blueprinting BuildActionManifest](#page-65-0) . . . . . . . . . . . . . . . . . . . . . 66 [5.9 Blueprinting CompuMethod](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . 66 [5.10 Blueprinting ConsistencyNeeds](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . 67 [5.11 Blueprinting DataConstr](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [5.12 Blueprinting DataTypeMappingSet](#page-69-1) . . . . . . . . . . . . . . . . . . . . 70 [5.13 Blueprinting EcucDefinitionCollection](#page-69-2) . . . . . . . . . . . . . . . . . . . 70 [5.14 Blueprinting EcucModuleDef](#page-69-3) . . . . . . . . . . . . . . . . . . . . . . . . 70 [5.15 Blueprinting FlatMap](#page-69-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [5.16 Blueprinting ImplementationDataType](#page-70-0) . . . . . . . . . . . . . . . . . . 71 [5.17 Blueprinting KeywordSet](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [5.18 Blueprinting LifeCycleStateDefinitionGroups and LifeCycleStates](#page-70-2) . . . 71 [5.19 Blueprinting ModeDeclarationGroup](#page-70-3) . . . . . . . . . . . . . . . . . . . 71 [5.20 Blueprinting PortPrototype](#page-70-4) . . . . . . . . . . . . . . . . . . . . . . . . . 71 [5.21 Blueprinting PortInterface](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . 77 [5.22 Blueprinting PortInterfaceMapping and PortInterfaceMappingSet](#page-76-1) . . . 77 [5.23 Blueprinting SwBaseType](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . 84 [5.24 Blueprinting SwComponentType](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . 84 [5.25 Blueprinting SwAddrMethods](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . . 84

[4.1 Abstract pattern for Blueprints](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [4.2 Mapping of Blueprints to blueprinted Elements](#page-46-0) . . . . . . . . . . . . . . 47 [4.3 General Rules for Compliance of blueprint and blueprinted element](#page-47-0) . . 48

[blueprints](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [4.4.1 Name Patterns](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [4.4.2 Blueprint Formula](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . 60 [4.5 Ecu Configuration Parameters and Blueprints](#page-61-0) . . . . . . . . . . . . . . 62

[1.1 Document Conventions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.2 Requirements Tracing](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.26 Blueprinting VfbTiming](#page-83-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [5.26.1 Example](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [5.27 Blueprinting ClientServerInterfaceToBswModuleEntryBlueprintMapping](#page-87-0) 88

[6 Keywords](#page-89-0) 90

[7 Deriving from AUTOSAR-provided Blueprints](#page-92-0) 93

[8 Description of Data Exchange Points](#page-94-0) 95

[8.1 Overview](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [8.2 General Patterns](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.2.1 Top Level Data Structure](#page-97-1) . . . . . . . . . . . . . . . . . . . . 98 [8.2.2 Referencing Standardized Specification Elements](#page-102-0) . . . . . . 103 [8.2.3 Referencing Custom Specification Elements](#page-103-0) . . . . . . . . . 104 [8.2.4 Scoping of Specification Elements](#page-105-0) . . . . . . . . . . . . . . . 106 [8.2.5 Tailoring of Data Format Elements](#page-106-0) . . . . . . . . . . . . . . . 107 [8.2.6 Effective vs. Serialized Profile](#page-110-0) . . . . . . . . . . . . . . . . . 111 [8.2.7 Documentation of Rationales](#page-111-0) . . . . . . . . . . . . . . . . . . 112 [8.2.8 Validation Semantics](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . 113 [8.3 Scoping of Specifications](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . 116 [8.3.1 Addition Constraints](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . 118 [8.4 Tailoring of Data Format Elements](#page-118-0) . . . . . . . . . . . . . . . . . . . . 119 [8.4.1 Tailoring of Classes](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . 120 [8.4.1.1 Description](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . 120 [8.4.1.2 Additional Constraints](#page-124-0) . . . . . . . . . . . . . . . . . 125

[8.4.1.3 Additional Validation Semantics for Reachable Ele-](#page-126-0)

[8.4.2 Tailoring of Attributes](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . 129 [8.4.2.1 Description](#page-128-1) . . . . . . . . . . . . . . . . . . . . . . . 129 [8.4.2.2 Additional Constraints](#page-129-0) . . . . . . . . . . . . . . . . . 130

[8.4.2.3 Additional Validation Semantics for Reachable Ele-](#page-129-1)

[8.4.3 Tailoring of Primitive Attributes](#page-130-0) . . . . . . . . . . . . . . . . . 131 [8.4.3.1 Description](#page-130-1) . . . . . . . . . . . . . . . . . . . . . . . 131 [8.4.3.2 Additional Constraints](#page-132-0) . . . . . . . . . . . . . . . . . 133

[8.4.3.3 Additional Validation Semantics for Reachable Ele-](#page-132-1)

[8.4.4 Tailoring of Aggregations](#page-132-2) . . . . . . . . . . . . . . . . . . . . 133 [8.4.4.1 Description](#page-132-3) . . . . . . . . . . . . . . . . . . . . . . . 133 [8.4.4.2 Additional Constraints](#page-133-0) . . . . . . . . . . . . . . . . . 134

[8.4.4.3 Additional Validation Semantics for Reachable Ele-](#page-133-1)

[8.4.5 Tailoring of References](#page-134-0) . . . . . . . . . . . . . . . . . . . . . 135 [8.4.5.1 Description](#page-134-1) . . . . . . . . . . . . . . . . . . . . . . . 135 [8.4.5.2 Additional Constraints](#page-135-0) . . . . . . . . . . . . . . . . . 136

[8.4.5.3 Additional Validation Semantics for Reachable Ele-](#page-135-1)

5 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[ments](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 127

[ments](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 130

[ments](#page-132-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 133

[ments](#page-133-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 134

[ments](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 136

[8.4.6 Tailoring of Constraints](#page-136-0) . . . . . . . . . . . . . . . . . . . . . 137 [8.4.6.1 Description](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . 137 [8.4.6.2 Additional Constraints](#page-136-2) . . . . . . . . . . . . . . . . . 137

[8.4.6.3 Additional Validation Semantics for Reachable Ele-](#page-137-0)

[8.4.7 Tailoring of Special Data Groups](#page-137-1) . . . . . . . . . . . . . . . . 138 [8.4.7.1 Description](#page-137-2) . . . . . . . . . . . . . . . . . . . . . . . 138 [8.4.7.2 Additional Constraints](#page-138-0) . . . . . . . . . . . . . . . . . 139

[8.4.7.3 Additional Validation Semantics for Reachable Ele-](#page-138-1)

[8.4.8 Description of Special Data Group Definitions](#page-139-0) . . . . . . . . . 140 [8.4.9 Description of Custom Constraints](#page-139-1) . . . . . . . . . . . . . . . 140 [8.4.9.1 Description](#page-139-2) . . . . . . . . . . . . . . . . . . . . . . . 140 [8.4.9.2 Additional Constraints](#page-140-0) . . . . . . . . . . . . . . . . . 141

[8.4.9.3 Additional Validation Semantics for Reachable Ele-](#page-140-1)

[8.5 Default Values in Profiles of Data Exchange Point](#page-140-2) . . . . . . . . . . . . 141 [8.5.1 Default Values in](#page-140-3) SpecificationScope . . . . . . . . . . 141 [8.5.2 Default Values in](#page-141-0) DataFormatTailoring . . . . . . . . . . 142

[8.6 Compatibility](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [8.6.1 Compatibility of](#page-149-0) Baseline . . . . . . . . . . . . . . . . . . . 150 [8.6.2 Compatibility of](#page-149-1) SpecificationScope . . . . . . . . . . . 150 [8.6.3 Compatibility of](#page-150-0) DataFormatTailoring . . . . . . . . . . . 151

[A Example Profiles of Data Exchange Points](#page-154-0) 155

[B Glossary](#page-171-0) 172

[C Change History](#page-175-0) 176

6 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[C.1 Change History R4.0.3](#page-175-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 [C.1.1 Added Constraints](#page-175-2) . . . . . . . . . . . . . . . . . . . . . . . . 176 [C.1.2 Added Specification Items](#page-175-3) . . . . . . . . . . . . . . . . . . . 176 [C.2 Change History R4.1.1](#page-176-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 177 [C.2.1 Added Constraints](#page-176-1) . . . . . . . . . . . . . . . . . . . . . . . . 177 [C.2.2 Added Specification Items](#page-176-2) . . . . . . . . . . . . . . . . . . . 177 [C.3 Change History R4.1.2](#page-176-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 177 [C.3.1 Added Constraints](#page-176-4) . . . . . . . . . . . . . . . . . . . . . . . . 177 [C.3.2 Added Specification Items](#page-177-0) . . . . . . . . . . . . . . . . . . . 178 [C.4 Change History R4.1.3](#page-177-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [C.4.1 Added Constraints in 4.1.3](#page-177-2) . . . . . . . . . . . . . . . . . . . 178 [C.4.2 Changed Constraints in 4.1.3](#page-177-3) . . . . . . . . . . . . . . . . . . 178

[A.1 Referencing Specification Elements](#page-154-1) . . . . . . . . . . . . . . . . . . . . 155 [A.2 Class Tailoring With MultiplicityRestrictions and ValueRestrictions](#page-158-0) . . . 159 [A.3 Class Tailoring With Global and Local MultiplicityRestrictions](#page-160-0) . . . . . . 161 [A.4 Class Tailoring That Depends On the Using Role](#page-162-0) . . . . . . . . . . . . 163 [A.5 Class Tailoring That Depends On the Value of an Attribute](#page-164-0) . . . . . . . 165 [A.6 Class Tailoring That Depends on Existence of Attribute](#page-168-0) . . . . . . . . . 169

[ments](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 138

[ments](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 139

[ments](#page-140-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 141

[C.4.3 Deleted Constraints in 4.1.3](#page-177-4) . . . . . . . . . . . . . . . . . . 178 [C.4.4 Added Traceables in 4.1.3](#page-177-5) . . . . . . . . . . . . . . . . . . . . 178 [C.4.5 Changed Traceables in 4.1.3](#page-177-6) . . . . . . . . . . . . . . . . . . 178 [C.4.6 Deleted Traceables in 4.1.3](#page-178-0) . . . . . . . . . . . . . . . . . . . 179 [C.5 Change History R4.2.1](#page-178-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 179 [C.5.1 Added Constraints in 4.2.1](#page-178-2) . . . . . . . . . . . . . . . . . . . 179 [C.5.2 Changed Constraints in 4.2.1](#page-178-3) . . . . . . . . . . . . . . . . . . 179 [C.5.3 Deleted Constraints in 4.2.1](#page-178-4) . . . . . . . . . . . . . . . . . . 179 [C.5.4 Added Traceables in 4.2.1](#page-178-5) . . . . . . . . . . . . . . . . . . . . 179 [C.5.5 Changed Traceables in 4.2.1](#page-179-0) . . . . . . . . . . . . . . . . . . 180 [C.5.6 Deleted Traceables in 4.2.1](#page-179-1) . . . . . . . . . . . . . . . . . . . 180 [C.6 Change History R4.2.2](#page-179-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 180 [C.6.1 Added Constraints in 4.2.2](#page-179-3) . . . . . . . . . . . . . . . . . . . 180 [C.6.2 Changed Constraints in 4.2.2](#page-179-4) . . . . . . . . . . . . . . . . . . 180 [C.6.3 Deleted Constraints in 4.2.2](#page-179-5) . . . . . . . . . . . . . . . . . . 180 [C.6.4 Added Traceables in 4.2.2](#page-179-6) . . . . . . . . . . . . . . . . . . . . 180 [C.6.5 Changed Traceables in 4.2.2](#page-179-7) . . . . . . . . . . . . . . . . . . 180 [C.6.6 Deleted Traceables in 4.2.2](#page-180-0) . . . . . . . . . . . . . . . . . . . 181 [C.7 Change History R4.3.0](#page-180-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 181 [C.7.1 Added Constraints in 4.3.0](#page-180-2) . . . . . . . . . . . . . . . . . . . 181 [C.7.2 Changed Constraints in 4.3.0](#page-181-0) . . . . . . . . . . . . . . . . . . 182 [C.7.3 Deleted Constraints in 4.3.0](#page-181-1) . . . . . . . . . . . . . . . . . . 182 [C.7.4 Added Traceables in 4.3.0](#page-181-2) . . . . . . . . . . . . . . . . . . . . 182 [C.7.5 Changed Traceables in 4.3.0](#page-183-0) . . . . . . . . . . . . . . . . . . 184 [C.7.6 Deleted Traceables in 4.3.0](#page-184-0) . . . . . . . . . . . . . . . . . . . 185 [C.8 Change History R4.3.1](#page-184-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 185 [C.8.1 Added Constraints in 4.3.1](#page-184-2) . . . . . . . . . . . . . . . . . . . 185 [C.8.2 Changed Constraints in 4.3.1](#page-184-3) . . . . . . . . . . . . . . . . . . 185 [C.8.3 Deleted Constraints in 4.3.1](#page-184-4) . . . . . . . . . . . . . . . . . . 185 [C.8.4 Added Traceables in 4.3.1](#page-184-5) . . . . . . . . . . . . . . . . . . . . 185 [C.8.5 Changed Traceables in 4.3.1](#page-184-6) . . . . . . . . . . . . . . . . . . 185 [C.8.6 Deleted Traceables in 4.3.1](#page-184-7) . . . . . . . . . . . . . . . . . . . 185 [C.9 Change History R4.4.0](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 186 [C.9.1 Added Constraints in 4.4.0](#page-185-1) . . . . . . . . . . . . . . . . . . . 186 [C.9.2 Changed Constraints in 4.4.0](#page-185-2) . . . . . . . . . . . . . . . . . . 186 [C.9.3 Deleted Constraints in 4.4.0](#page-185-3) . . . . . . . . . . . . . . . . . . 186 [C.9.4 Added Traceables in 4.4.0](#page-185-4) . . . . . . . . . . . . . . . . . . . . 186 [C.9.5 Changed Traceables in 4.4.0](#page-185-5) . . . . . . . . . . . . . . . . . . 186 [C.9.6 Deleted Traceables in 4.4.0](#page-185-6) . . . . . . . . . . . . . . . . . . . 186 [C.10 Change History R19-11](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 187 [C.10.1 Added Constraints in 19-11](#page-186-1) . . . . . . . . . . . . . . . . . . . 187 [C.10.2 Changed Constraints in 19-11](#page-186-2) . . . . . . . . . . . . . . . . . 187 [C.10.3 Deleted Constraints in 19-11](#page-186-3) . . . . . . . . . . . . . . . . . . 187 [C.10.4 Added Traceables in 19-11](#page-186-4) . . . . . . . . . . . . . . . . . . . 187 [C.10.5 Changed Traceables in 19-11](#page-186-5) . . . . . . . . . . . . . . . . . . 187 [C.10.6 Deleted Traceables in 19-11](#page-186-6) . . . . . . . . . . . . . . . . . . 187

7 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[C.11 Change History R20-11](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 188 [C.11.1 Added Constraints in R20-11](#page-187-1) . . . . . . . . . . . . . . . . . . 188 [C.11.2 Changed Constraints in R20-11](#page-187-2) . . . . . . . . . . . . . . . . 188 [C.11.3 Deleted Constraints in R20-11](#page-187-3) . . . . . . . . . . . . . . . . . 188 [C.11.4 Added Traceables in R20-11](#page-187-4) . . . . . . . . . . . . . . . . . . 188 [C.11.5 Changed Traceables in R20-11](#page-187-5) . . . . . . . . . . . . . . . . . 188 [C.11.6 Deleted Traceables in R20-11](#page-187-6) . . . . . . . . . . . . . . . . . 188

[D Mentioned Class Tables](#page-188-0) 189

[E Variation Points in this Template](#page-242-0) 243

8 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**References**

<span id="page-8-0"></span>[1] Software Component Template

<span id="page-8-2"></span>[3] Predefined Names in AUTOSAR

<span id="page-8-3"></span>[4] Specification of Safety Extensions AUTOSAR\_TPS\_SafetyExtensions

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

<span id="page-8-15"></span>[16] Specification of Platform Types

<span id="page-8-16"></span>[17] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

AUTOSAR\_TPS\_ECUConfiguration

<span id="page-8-11"></span>[12] XML Specification of Application Interfaces AUTOSAR\_MOD\_AISpecification

AUTOSAR\_TPS\_TimingExtensions

AUTOSAR\_TR\_SWCModelingGuide

AUTOSAR\_TR\_PredefinedNames

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-8-5"></span>[6] Key words for use in RFCs to Indicate Requirement Levels

<span id="page-8-10"></span>[11] Unique Names for Documentation, Measurement and Calibration: Modeling and

9 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-8-1"></span>[2] Requirements on Standardization Template AUTOSAR\_RS\_StandardizationTemplate

<span id="page-9-0"></span>[18] Methodology

<span id="page-9-1"></span>[19] Meta Model

AUTOSAR\_TR\_Methodology

AUTOSAR\_MMOD\_MetaModel

<span id="page-9-4"></span>[22] Meta Model-generated XML Schema AUTOSAR\_MMOD\_XMLSchema

<http://www.omg.org/spec/SPEM/2.0/>

<span id="page-9-3"></span>[21] XML Schema Production Rules

<span id="page-9-2"></span>[20] Collection of constraints on AUTOSAR M1 models AUTOSAR\_TR\_AutosarModelConstraints

AUTOSAR\_TPS\_XMLSchemaProductionRules

<span id="page-9-5"></span>[23] Software Process Engineering Meta-Model Specification

10 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-10-0"></span>**1 Introduction**

AUTOSAR models are in many cases not created from scratch but existing content is taken as the basis. The existing content could be contributed by the AUTOSAR

This document specifies the Standardization Template. This template is intended to

AUTOSAR 4.0 already specifies the blueprint approach for standardization. This approach is continued and refined by the Standardization Template. It thereby replaces

As an particular example, let us consider the standardization of application interfaces. That is, in terms of the AUTOSAR meta-model the standardization mainly applies to

Due to the structure of the AUTOSAR meta-model it is not possible to merely express a standardized PortPrototype because for good reasons the latter does not exist

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-227-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-227-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

11 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

extract shall be applied when the Ecu configuration for the Com stack is created.

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

Point.shortLabel

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

**Tags:**xml.sequenceOffset=20

arPackage [ARPackage](#page-188-1) \* aggr This is the top level package in an AUTOSAR model.

introduction [DocumentationBlock](#page-210-0) 0..1 aggr This represents an introduction on the Autosar file. It is

**Table 1.1: AUTOSAR**

**Package**: The UML package the class is defined in. This is only listed to help locating

12 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Tags:**xml.sequenceOffset=10

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

intended for example to rpresent disclaimers and legal

be violated because an incomplete model will obviously show inconsistencies.

against misconfiguration.

*Class* **AUTOSAR**

*Base ARObject*

fileInfo Comment

for implementers of AUTOSAR authoring tools.

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:**xml.globalElement=true

*Attribute Type Mult. Kind Note*

The first rows in the table have the following meaning:

the class in the overall meta model.

**Class**: The name of the class as defined in the UML model.

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

13 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

field.

ventions of the standard.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

[\[TPS\\_STDT\\_00002\]](#page-36-2) [\[TPS\\_STDT\\_00027\]](#page-62-6) [\[TPS\\_STDT\\_00042\]](#page-24-0) [\[TPS\\_STDT\\_00065\]](#page-50-0)

[\[TPS\\_STDT\\_00041\]](#page-38-0) [\[TPS\\_STDT\\_00049\]](#page-65-2) [\[TPS\\_STDT\\_00067\]](#page-93-0) [\[TPS\\_STDT\\_00090\]](#page-63-3)

[\[TPS\\_STDT\\_00007\]](#page-71-0) [\[TPS\\_STDT\\_00047\]](#page-50-1) [\[TPS\\_STDT\\_00061\]](#page-73-0) [\[TPS\\_STDT\\_00082\]](#page-73-1)

[\[TPS\\_STDT\\_00003\]](#page-55-2) [\[TPS\\_STDT\\_00047\]](#page-50-1)

[\[TPS\\_STDT\\_00004\]](#page-59-1) [\[TPS\\_STDT\\_00012\]](#page-89-1) [\[TPS\\_STDT\\_00068\]](#page-92-1) [\[TPS\\_STDT\\_00069\]](#page-90-0)

[\[TPS\\_STDT\\_00033\]](#page-39-0) [\[TPS\\_STDT\\_00041\]](#page-38-0)

[\[TPS\\_STDT\\_00033\]](#page-39-0) [\[TPS\\_STDT\\_00041\]](#page-38-0)

[\[TPS\\_STDT\\_00001\]](#page-18-0) [\[TPS\\_STDT\\_00003\]](#page-55-2) [\[TPS\\_STDT\\_00012\]](#page-89-1) [\[TPS\\_STDT\\_00042\]](#page-24-0) [\[TPS\\_STDT\\_00048\]](#page-50-2) [\[TPS\\_STDT\\_00052\]](#page-26-0) [\[TPS\\_STDT\\_00054\]](#page-28-0) [\[TPS\\_STDT\\_00059\]](#page-23-0)

[\[TPS\\_STDT\\_00001\]](#page-18-0) [\[TPS\\_STDT\\_00042\]](#page-24-0) [\[TPS\\_STDT\\_00050\]](#page-28-1) [\[TPS\\_STDT\\_00052\]](#page-26-0)

[\[TPS\\_STDT\\_00025\]](#page-61-1) [\[TPS\\_STDT\\_00040\]](#page-58-0)

[\[TPS\\_STDT\\_00013\]](#page-62-7) [\[TPS\\_STDT\\_00051\]](#page-49-0)

[\[TPS\\_STDT\\_00028\]](#page-50-3) [\[TPS\\_STDT\\_00053\]](#page-27-0)

[\[TPS\\_STDT\\_00005\]](#page-47-1) [\[TPS\\_STDT\\_00008\]](#page-75-0) [\[TPS\\_STDT\\_00051\]](#page-49-0) [\[TPS\\_STDT\\_00072\]](#page-38-1) [\[TPS\\_STDT\\_00085\]](#page-48-0) [\[TPS\\_STDT\\_00086\]](#page-48-1)

[\[TPS\\_STDT\\_00014\]](#page-63-2) [\[TPS\\_STDT\\_00048\]](#page-50-2) [\[TPS\\_STDT\\_00090\]](#page-63-3) [\[TPS\\_STDT\\_00091\]](#page-64-0)

[\[TPS\\_STDT\\_00067\]](#page-93-0)

[\[TPS\\_STDT\\_00091\]](#page-64-0)

[\[TPS\\_STDT\\_00055\]](#page-56-0)

[\[TPS\\_STDT\\_00070\]](#page-91-0)

[\[TPS\\_STDT\\_00047\]](#page-50-1)

[\[TPS\\_STDT\\_00047\]](#page-50-1)

[\[TPS\\_STDT\\_00060\]](#page-24-1)

[\[TPS\\_STDT\\_00060\]](#page-24-1)

[\[TPS\\_STDT\\_00024\]](#page-83-4)

[\[TPS\\_STDT\\_00024\]](#page-83-4)

[\[TPS\\_STDT\\_00067\]](#page-93-0)

[\[TPS\\_STDT\\_00028\]](#page-50-3)

[\[TPS\\_STDT\\_00038\]](#page-32-0)

[\[TPS\\_STDT\\_00087\]](#page-48-2)

<span id="page-13-0"></span>**1.2 Requirements Tracing**

**Requirement Description Satisfied by**

compatibility problems to existing

analyzing the conformity of implementations with the AUTOSAR

requirements stated in SWS

reference paths resp. package

to derive from Blueprints

about the state of model elements

blueprints and derived objects

dependencies of APIs (e.g. invocation and callback/polling

5

14 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-13-3"></span>**[RS\_STDT\_00001]** Shall support and explain Blueprints in general

<span id="page-13-11"></span>**[RS\_STDT\_00003]** Shall allow to represent port

<span id="page-13-8"></span>**[RS\_STDT\_00006]** Shall be implemented without

blueprints

<span id="page-13-12"></span>**[RS\_STDT\_00004]** Shall allow to represent shortName patterns

<span id="page-13-16"></span>**[RS\_STDT\_00005]** Shall support keywords and keyword abbreviations

template

standards

components

architecture

hierarchies

<span id="page-13-9"></span>**[RS\_STDT\_00007]** Shall be based on the AUTOSAR XML schema

<span id="page-13-1"></span>**[RS\_STDT\_00008]** Shall provide means to support

<span id="page-13-2"></span>**[RS\_STDT\_00009]** Shall be able to represent

<span id="page-13-15"></span>**[RS\_STDT\_00010]** Shall refer to ECUC parameter definition

<span id="page-13-17"></span>**[RS\_STDT\_00011]** Shall be able to standardize

<span id="page-13-18"></span>**[RS\_STDT\_00012]** Shall be able to standardize

<span id="page-13-10"></span>**[RS\_STDT\_00013]** Shall be able to express parts of

<span id="page-13-4"></span>**[RS\_STDT\_00014]** Shall be able to express levels of obligation

<span id="page-13-14"></span>**[RS\_STDT\_00015]** Shall support different Approaches

<span id="page-13-5"></span>**[RS\_STDT\_00016]** Shall be able to express information

interfaces)

<span id="page-13-6"></span>**[RS\_STDT\_00017]** Shall cover the compatibility of

<span id="page-13-13"></span>**[RS\_STDT\_00018]** Shall allow to describe the

ments of these.

The following table references the requirements specified in [\[2\]](#page-8-1) and links to the fulfill-

<span id="page-13-7"></span>**[RS\_STDT\_00002]** Formalized description of BSW SWS [\[TPS\\_STDT\\_00014\]](#page-63-2) [\[TPS\\_STDT\\_00040\]](#page-58-0)

[\[TPS\\_STDT\\_00003\]](#page-55-2) [\[TPS\\_STDT\\_00006\]](#page-59-2) [\[TPS\\_STDT\\_00010\]](#page-59-3) [\[TPS\\_STDT\\_00021\]](#page-60-0) [\[TPS\\_STDT\\_00028\]](#page-50-3) [\[TPS\\_STDT\\_00048\]](#page-50-2)

[\[TPS\\_STDT\\_00028\]](#page-50-3) [\[TPS\\_STDT\\_00030\]](#page-52-0) [\[TPS\\_STDT\\_00044\]](#page-53-0) [\[TPS\\_STDT\\_00045\]](#page-53-1)

[\[TPS\\_STDT\\_00003\]](#page-55-2) [\[TPS\\_STDT\\_00036\]](#page-58-1)

[\[TPS\\_STDT\\_00043\]](#page-70-6) [\[TPS\\_STDT\\_00064\]](#page-32-1)

[\[TPS\\_STDT\\_00009\]](#page-76-2) [\[TPS\\_STDT\\_00066\]](#page-76-3)

[\[TPS\\_STDT\\_00023\]](#page-62-9) [\[TPS\\_STDT\\_00067\]](#page-93-0)

[\[TPS\\_STDT\\_00014\]](#page-63-2) [\[TPS\\_STDT\\_00015\]](#page-65-3) [\[TPS\\_STDT\\_00016\]](#page-69-5) [\[TPS\\_STDT\\_00017\]](#page-69-6) [\[TPS\\_STDT\\_00018\]](#page-69-7) [\[TPS\\_STDT\\_00019\]](#page-69-8) [\[TPS\\_STDT\\_00020\]](#page-70-7) [\[TPS\\_STDT\\_00022\]](#page-83-5) [\[TPS\\_STDT\\_00023\]](#page-62-9) [\[TPS\\_STDT\\_00026\]](#page-83-6) [\[TPS\\_STDT\\_00035\]](#page-69-9) [\[TPS\\_STDT\\_00049\]](#page-65-2) [\[TPS\\_STDT\\_00079\]](#page-83-7) [\[TPS\\_STDT\\_00083\]](#page-87-1) [\[TPS\\_STDT\\_00084\]](#page-87-2) [\[TPS\\_STDT\\_00090\]](#page-63-3)

[\[TPS\\_STDT\\_00013\]](#page-62-7) [\[TPS\\_STDT\\_00067\]](#page-93-0)

[\[TPS\\_STDT\\_00042\]](#page-24-0) [\[TPS\\_STDT\\_00056\]](#page-25-0) [\[TPS\\_STDT\\_00057\]](#page-25-1) [\[TPS\\_STDT\\_00058\]](#page-25-2)

[\[TPS\\_STDT\\_00063\]](#page-65-4) [\[TPS\\_STDT\\_00065\]](#page-50-0)

[\[TPS\\_STDT\\_00071\]](#page-66-1) [\[TPS\\_STDT\\_00073\]](#page-67-0) [\[TPS\\_STDT\\_00074\]](#page-67-1) [\[TPS\\_STDT\\_00075\]](#page-67-2)

[\[TPS\\_STDT\\_00046\]](#page-53-2)

[\[TPS\\_STDT\\_00037\]](#page-59-4)

[\[TPS\\_STDT\\_00025\]](#page-61-1)

[\[TPS\\_STDT\\_00011\]](#page-62-8)

[\[TPS\\_STDT\\_00031\]](#page-70-5)

[\[TPS\\_STDT\\_00034\]](#page-49-1)

[\[TPS\\_STDT\\_00089\]](#page-26-1)

[\[TPS\\_STDT\\_00062\]](#page-62-10)

[\[TPS\\_STDT\\_00076\]](#page-68-0)

[\[TPS\\_STDT\\_00077\]](#page-70-8)

[\[TPS\\_STDT\\_00078\]](#page-20-0)

[\[TPS\\_STDT\\_00080\]](#page-19-0)

4

**Requirement Description Satisfied by**

semantics for a Blueprint

for an example SWC with Port

stakeholders for blueprints

Names and Display Names

"Standard AUTOSAR Interface" description from model

interface blueprints

<span id="page-14-6"></span>**[RS\_STDT\_00019]** Shall define the mandatory

<span id="page-14-7"></span>**[RS\_STDT\_00020]** Shall support variants of a Variable Dataprototype

<span id="page-14-8"></span>**[RS\_STDT\_00021]** Shall support multiple instantiation

Blueprint

<span id="page-14-9"></span>**[RS\_STDT\_00022]** Means of exchange format between

<span id="page-14-11"></span>**[RS\_STDT\_00023]** Shall be able to standardize Alias Names

<span id="page-14-17"></span>**[RS\_STDT\_00024]** Shall be able to standardize Unique

<span id="page-14-3"></span>**[RS\_STDT\_00025]** Shall be able to standardize life cycle states

<span id="page-14-4"></span>**[RS\_STDT\_00027]** Shall allow to evaluate the integrity of Blueprints

<span id="page-14-13"></span>**[RS\_STDT\_00029]** Shall be able to represent further Blueprints

<span id="page-14-14"></span>**[RS\_STDT\_00030]** Shall allow to standardize package structures

<span id="page-14-2"></span>**[RS\_STDT\_00031]** Shall support general specification items

<span id="page-14-10"></span>**[RS\_STDT\_00032]** Shall be able to provide Blueprints

<span id="page-14-5"></span>**[RS\_STDT\_00033]** Shall be able to provide Blueprints

<span id="page-14-15"></span>**[RS\_STDT\_00034]** Blueprinting of Implicit

<span id="page-14-16"></span>**[RS\_STDT\_00035]** Shall support blueprinting of

<span id="page-14-1"></span>**[RS\_STDT\_00036]** StandardizationTemplate shall

<span id="page-14-0"></span>**[RS\_STDT\_00037]** StandardizationTemplate shall

keywords

documents

documents

for Roles and Rights

for Build Action Manifest

Communication Behavior

specify the representation of requirements in AUTOSAR

specify the representation of specification items in AUTOSAR

5

15 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-14-18"></span>**[RS\_STDT\_00026]** Shall allow to represent port

<span id="page-14-12"></span>**[RS\_STDT\_00028]** Shall allow to generate BSW

[\[TPS\\_STDT\\_00081\]](#page-19-1) [\[TPS\\_STDT\\_00088\]](#page-20-1)

[\[TPS\\_STDT\\_00032\]](#page-39-1) [\[TPS\\_STDT\\_00039\]](#page-40-0)

[\[TPS\\_STDT\\_00004\]](#page-59-1) [\[TPS\\_STDT\\_00012\]](#page-89-1) [\[TPS\\_STDT\\_00068\]](#page-92-1) [\[TPS\\_STDT\\_00069\]](#page-90-0)

[\[TPS\\_STDT\\_00120\]](#page-97-2) [\[TPS\\_STDT\\_00121\]](#page-98-0)

[\[TPS\\_STDT\\_00100\]](#page-94-2) [\[TPS\\_STDT\\_00102\]](#page-102-1) [\[TPS\\_STDT\\_00103\]](#page-102-2) [\[TPS\\_STDT\\_00104\]](#page-103-1) [\[TPS\\_STDT\\_00123\]](#page-116-0) [\[TPS\\_STDT\\_00156\]](#page-115-1) [\[TPS\\_STDT\\_00187\]](#page-116-1) [\[TPS\\_STDT\\_00188\]](#page-115-2) [\[TPS\\_STDT\\_00192\]](#page-140-4) [\[TPS\\_STDT\\_00193\]](#page-141-1)

[\[TPS\\_STDT\\_00100\]](#page-94-2) [\[TPS\\_STDT\\_00102\]](#page-102-1) [\[TPS\\_STDT\\_00103\]](#page-102-2) [\[TPS\\_STDT\\_00104\]](#page-103-1) [\[TPS\\_STDT\\_00123\]](#page-116-0) [\[TPS\\_STDT\\_00124\]](#page-105-1) [\[TPS\\_STDT\\_00156\]](#page-115-1) [\[TPS\\_STDT\\_00187\]](#page-116-1) [\[TPS\\_STDT\\_00188\]](#page-115-2) [\[TPS\\_STDT\\_00192\]](#page-140-4)

[\[TPS\\_STDT\\_00122\]](#page-98-1) [\[TPS\\_STDT\\_00191\]](#page-140-5)

[\[TPS\\_STDT\\_00102\]](#page-102-1) [\[TPS\\_STDT\\_00103\]](#page-102-2) [\[TPS\\_STDT\\_00104\]](#page-103-1) [\[TPS\\_STDT\\_00107\]](#page-126-1) [\[TPS\\_STDT\\_00108\]](#page-126-2) [\[TPS\\_STDT\\_00109\]](#page-119-2) [\[TPS\\_STDT\\_00112\]](#page-133-2) [\[TPS\\_STDT\\_00113\]](#page-127-0) [\[TPS\\_STDT\\_00114\]](#page-129-2) [\[TPS\\_STDT\\_00119\]](#page-135-2) [\[TPS\\_STDT\\_00124\]](#page-105-1) [\[TPS\\_STDT\\_00126\]](#page-106-1) [\[TPS\\_STDT\\_00129\]](#page-112-1) [\[TPS\\_STDT\\_00138\]](#page-134-2) [\[TPS\\_STDT\\_00139\]](#page-134-3) [\[TPS\\_STDT\\_00140\]](#page-132-4) [\[TPS\\_STDT\\_00141\]](#page-132-5) [\[TPS\\_STDT\\_00142\]](#page-130-2) [\[TPS\\_STDT\\_00143\]](#page-130-3) [\[TPS\\_STDT\\_00144\]](#page-128-2) [\[TPS\\_STDT\\_00145\]](#page-119-3) [\[TPS\\_STDT\\_00146\]](#page-119-4) [\[TPS\\_STDT\\_00157\]](#page-118-1) [\[TPS\\_STDT\\_00159\]](#page-129-3) [\[TPS\\_STDT\\_00163\]](#page-126-3) [\[TPS\\_STDT\\_00174\]](#page-107-0) [\[TPS\\_STDT\\_00177\]](#page-119-5) [\[TPS\\_STDT\\_00178\]](#page-119-6) [\[TPS\\_STDT\\_00179\]](#page-119-7) [\[TPS\\_STDT\\_00180\]](#page-119-8) [\[TPS\\_STDT\\_00181\]](#page-120-0) [\[TPS\\_STDT\\_00182\]](#page-126-4) [\[TPS\\_STDT\\_00186\]](#page-107-1) [\[TPS\\_STDT\\_00190\]](#page-141-2) [\[TPS\\_STDT\\_00191\]](#page-140-5) [\[TPS\\_STDT\\_00195\]](#page-143-0) [\[TPS\\_STDT\\_00196\]](#page-141-3) [\[TPS\\_STDT\\_00197\]](#page-141-4) [\[TPS\\_STDT\\_00198\]](#page-143-1) [\[TPS\\_STDT\\_00199\]](#page-144-0)

[\[TPS\\_STDT\\_00029\]](#page-22-0)

[\[TPS\\_STDT\\_00070\]](#page-91-0)

[\[TPS\\_STDT\\_00193\]](#page-141-1)

[\[TPS\\_STDT\\_00121\]](#page-98-0)

[\[TPS\\_STDT\\_00211\]](#page-98-2)

[\[TPS\\_STDT\\_00200\]](#page-142-0)

[\[TPS\\_STDT\\_00130\]](#page-113-0) [\[TPS\\_STDT\\_00157\]](#page-118-1)

4

**Requirement Description Satisfied by**

specify the representation of constraint items in AUTOSAR

specify the representation of test items in AUTOSAR documents

naming conventions for public

Shall Provide a Human Readable

Shall Describe Work Product in

Shall Describe Intended Use

Shall Describe Tool and

Subset of the AUTOSAR

Shall Describe AUTOSAR Revision

Shall Describe Relevant or Excluded

Shall Describe Relevant or Excluded

5

16 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

High-Level Overview

<span id="page-15-0"></span>**[RS\_STDT\_00038]** StandardizationTemplate shall

<span id="page-15-1"></span>**[RS\_STDT\_00039]** StandardizationTemplate shall

<span id="page-15-2"></span>**[RS\_STDT\_00040]** Multiplicity of elements in derived objects

<span id="page-15-3"></span>**[RS\_STDT\_00042]** Shall provide the ability to define

symbols

<span id="page-15-6"></span>**[RS\_STDT\_00101]** Description of Data Exchange Point

<span id="page-15-4"></span>**[RS\_STDT\_00102]** Description of Data Exchange Point

<span id="page-15-5"></span>**[RS\_STDT\_00103]** Description of Data Exchange Point

<span id="page-15-7"></span>**[RS\_STDT\_00104]** Description of Data Exchange Point

<span id="page-15-8"></span>**[RS\_STDT\_00105]** Description of Data Exchange Point

<span id="page-15-9"></span>**[RS\_STDT\_00106]** Description of Data Exchange Point

<span id="page-15-10"></span>**[RS\_STDT\_00107]** Description of Data Exchange Point

Subset of Model

Organization

Meta-Model

Methodology

documents

[\[TPS\\_STDT\\_00102\]](#page-102-1) [\[TPS\\_STDT\\_00103\]](#page-102-2) [\[TPS\\_STDT\\_00104\]](#page-103-1) [\[TPS\\_STDT\\_00111\]](#page-136-3) [\[TPS\\_STDT\\_00124\]](#page-105-1) [\[TPS\\_STDT\\_00125\]](#page-137-3) [\[TPS\\_STDT\\_00147\]](#page-136-4) [\[TPS\\_STDT\\_00157\]](#page-118-1) [\[TPS\\_STDT\\_00164\]](#page-137-4) [\[TPS\\_STDT\\_00165\]](#page-137-5)

[\[TPS\\_STDT\\_00102\]](#page-102-1) [\[TPS\\_STDT\\_00103\]](#page-102-2) [\[TPS\\_STDT\\_00104\]](#page-103-1) [\[TPS\\_STDT\\_00124\]](#page-105-1)

[\[TPS\\_STDT\\_00157\]](#page-118-1) [\[TPS\\_STDT\\_00174\]](#page-107-0)

[\[TPS\\_STDT\\_00127\]](#page-112-2) [\[TPS\\_STDT\\_00157\]](#page-118-1) [\[TPS\\_STDT\\_00204\]](#page-146-0) [\[TPS\\_STDT\\_00207\]](#page-146-1)

[\[TPS\\_STDT\\_00157\]](#page-118-1) [\[TPS\\_STDT\\_00173\]](#page-107-2)

[\[TPS\\_STDT\\_00126\]](#page-106-1) [\[TPS\\_STDT\\_00157\]](#page-118-1) [\[TPS\\_STDT\\_00172\]](#page-107-3) [\[TPS\\_STDT\\_00186\]](#page-107-1)

[\[TPS\\_STDT\\_00168\]](#page-111-1) [\[TPS\\_STDT\\_00170\]](#page-111-2)

[\[TPS\\_STDT\\_00132\]](#page-137-6) [\[TPS\\_STDT\\_00157\]](#page-118-1)

[\[TPS\\_STDT\\_00115\]](#page-95-0) [\[TPS\\_STDT\\_00116\]](#page-95-1)

[\[TPS\\_STDT\\_00101\]](#page-150-1) [\[TPS\\_STDT\\_00110\]](#page-147-1) [\[TPS\\_STDT\\_00115\]](#page-95-0) [\[TPS\\_STDT\\_00116\]](#page-95-1) [\[TPS\\_STDT\\_00128\]](#page-149-2) [\[TPS\\_STDT\\_00131\]](#page-151-0) [\[TPS\\_STDT\\_00133\]](#page-151-1) [\[TPS\\_STDT\\_00134\]](#page-151-2) [\[TPS\\_STDT\\_00135\]](#page-150-2) [\[TPS\\_STDT\\_00136\]](#page-150-3) [\[TPS\\_STDT\\_00160\]](#page-149-3) [\[TPS\\_STDT\\_00183\]](#page-149-4) [\[TPS\\_STDT\\_00201\]](#page-152-0) [\[TPS\\_STDT\\_00202\]](#page-152-1) [\[TPS\\_STDT\\_00205\]](#page-153-0) [\[TPS\\_STDT\\_00206\]](#page-153-1) [\[TPS\\_STDT\\_00208\]](#page-151-3) [\[TPS\\_STDT\\_00209\]](#page-151-4)

[\[TPS\\_STDT\\_00105\]](#page-110-1) [\[TPS\\_STDT\\_00106\]](#page-110-2)

[\[TPS\\_STDT\\_00117\]](#page-96-0) [\[TPS\\_STDT\\_00118\]](#page-97-3) [\[TPS\\_STDT\\_00125\]](#page-137-3) [\[TPS\\_STDT\\_00129\]](#page-112-1) [\[TPS\\_STDT\\_00159\]](#page-129-3) [\[TPS\\_STDT\\_00163\]](#page-126-3) [\[TPS\\_STDT\\_00164\]](#page-137-4) [\[TPS\\_STDT\\_00165\]](#page-137-5) [\[TPS\\_STDT\\_00167\]](#page-138-2) [\[TPS\\_STDT\\_00169\]](#page-135-3)

[\[TPS\\_STDT\\_00175\]](#page-107-4) [\[TPS\\_STDT\\_00176\]](#page-107-5)

[\[TPS\\_STDT\\_00157\]](#page-118-1)

[\[TPS\\_STDT\\_00203\]](#page-145-0)

[\[TPS\\_STDT\\_00210\]](#page-152-2)

[\[TPS\\_STDT\\_00111\]](#page-136-3)

4

**Requirement Description Satisfied by**

Shall Describe Relevant Constraints

Shall Describe Relevant Spec Items

Shall Describe Model Completeness

Shall Describe Limitation of Values

Shall Support Severity Levels for Compliance with Individual Rules of

Shall Describe Rationales of

Extension Mechanisms

Exchange Points

Exchange Points

Shall Describe Usage of AUTOSAR

for Comparison of Profiles for Data

for Compatibility of Profiles for Data

Handling of Incomplete Profiles for

Data Exchange Points

for Checking Compliance of AUTOSAR Model Against Profiles for Data Exchange Points

for Identification of Not Yet

Data Exchange Points

Modeling Patterns

Described Aspects within Profiles for

**Table 1.2: RequirementsTracing**

17 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Shall Describe Applicability of

<span id="page-16-3"></span>**[RS\_STDT\_00108]** Description of Data Exchange Point

<span id="page-16-4"></span>**[RS\_STDT\_00109]** Description of Data Exchange Point

<span id="page-16-7"></span>**[RS\_STDT\_00110]** Description of Data Exchange Point

<span id="page-16-11"></span>**[RS\_STDT\_00111]** Description of Data Exchange Point

<span id="page-16-6"></span>**[RS\_STDT\_00113]** Description of Data Exchange Point

<span id="page-16-5"></span>**[RS\_STDT\_00114]** Description of Data Exchange Point

<span id="page-16-10"></span>**[RS\_STDT\_00115]** Description of Data Exchange Point

<span id="page-16-12"></span>**[RS\_STDT\_00116]** Description of Data Exchange Point

<span id="page-16-0"></span>**[RS\_STDT\_00117]** AUTOSAR Shall Provide Guidelines

<span id="page-16-1"></span>**[RS\_STDT\_00118]** AUTOSAR Shall Provide Guidelines

<span id="page-16-9"></span>**[RS\_STDT\_00120]** AUTOSAR Shall Provide Support for

<span id="page-16-2"></span>**[RS\_STDT\_00121]** AUTOSAR Shall Provide Guidance

<span id="page-16-13"></span>**[RS\_STDT\_00122]** AUTOSAR Shall Provide Guidance

<span id="page-16-8"></span>**[RS\_STDT\_00125]** Support of AUTOSAR Specific

the Profile

Decisions

Default Values

of Primitive Attributes

<span id="page-17-0"></span>**2 Support for Traceability**

1. AUTOSAR Project Objectives

2. AUTOSAR Main Requirements

The used abbreviations are defined in [\[3\]](#page-8-2).

as illustrated in figure [2.2.](#page-18-1)

AUTOSAR has defined four levels of requirements for its standardization work:

4. AUTOSAR Specifications (SWS, TPS, AI, TR, MOD, ATS, EXP etc.)

<span id="page-17-1"></span>**Figure 2.1: Specification levels**

The assignment of platform based documents is realized by the "applies to" relation

18 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

3. AUTOSAR Requirements Specifications (RS, SRS, ATR)

> come Mandatory

<span id="page-18-1"></span>**Figure 2.2: Platform based document structure**

<span id="page-18-0"></span>**[TPS\_STDT\_00001] Support bottom up tracing** dStandardization Template supports bottom up tracing between these levels by the meta-class Traceable. This allows to represent traceable entities and to establish traces between those. These entities reside within a [DocumentationBlock](#page-210-0). One prominent place is [Documen](#page-210-0)[tationBlock](#page-210-0).[trace](#page-211-0) in particular within [Identifiable](#page-219-0).[introduction](#page-220-0).c*[\(RS\\_-](#page-13-1)*

<span id="page-18-3"></span>**[constr\_2625] Allowed uptraces wrt. life cycles** dTable [2.1](#page-18-2) defines the allowed

Trace from draft valid obsolete preliminary removed shallBe-

draft 1 1 0 1 0 1 valid 0 1 0 0 0 0 obsolete 1 1 1 1 0 1 preliminary 1 1 0 1 0 1 removed 1 1 1 1 1 1 shallBecomeMandatory 0 1 0 0 0 1 **Table 2.1: Matrix of allowed uptraces wrt. life cycles**

19 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Trace to

<span id="page-18-2"></span>combinations of uptraces with respect to life cycle states [\[TPS\\_STDT\\_00064\]](#page-32-1).c*()*

*[STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00009\)](#page-13-2)*

There "'1"' means allowed and "'0"' means not allowed combination. The above [\[con](#page-18-3)[str\\_2625\]](#page-18-3) shall ensure that the tracing element does not have a life cycle state that is in contradiction to the life cycle state of the traced element. E.g. a specification items

<span id="page-19-0"></span>**[TPS\_STDT\_00080] Representation of specification items in AUTOSAR documents** dAUTOSAR specification items are represented using the structure with the

• The headline consists of an Id (short name) which shall be written inside squared

• After the Id the [LifeCycleState](#page-222-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051]. If there

• After the [LifeCycleState](#page-222-0) an optional specification item title (long name)

• The next line starts with an opening half bracket and the content of the specification item follows. The end of it shall be marked by the closing half bracket.

• After the closing half bracket an opening round bracket indicates the comma separated list of requirements which are fulfilled by this specification item. The end of it shall be marked by the closing round bracket. If no up traces are available

• The specification items shall describe the semantics and syntax of models.

<span id="page-19-1"></span>**[TPS\_STDT\_00081] Representation of constraint items in AUTOSAR template documents** dAUTOSAR constraint items in template documents are represented using

• The Id (short name) of the constraint is composed by "constr\_" and a four digit number as identifier. Both shall be written in squared brackets. The four digit

• After the Id the [LifeCycleState](#page-222-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051]. If there

• The constraint content shall be written inside the opening and closing half bracket.

20 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

number (identifier) shall be harmonized globally and committed.

is no [LifeCycleState](#page-222-0) information stated then the state is VALID.

• After the [LifeCycleState](#page-222-0) the constraint title (long name) follows.

• The constraint items shall further restrict the validity of models.

is no [LifeCycleState](#page-222-0) information stated then the state is VALID.

brackets and shall follow [\[TPS\\_STDT\\_00042\]](#page-24-0).

should be stated to improve human readability.

the round brackets shall be written with empty content.

is tracing a requirement.

following attributes:

c*[\(RS\\_STDT\\_00037\)](#page-14-0)*

c*[\(RS\\_STDT\\_00038\)](#page-15-0)*

the structure with the following attributes:

<span id="page-20-1"></span>**[TPS\_STDT\_00088] Representation of constraint items in AUTOSAR non template documents** dAUTOSAR constraint items in AUTOSAR non template documents

• The headline consists of an Id (short name) which shall be written inside squared

• After the Id the [LifeCycleState](#page-222-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051]. If there

• The constraint content shall be written inside the opening and closing half bracket.

<span id="page-20-0"></span>**[TPS\_STDT\_00078] Representation of requirements in AUTOSAR documents** dAUTOSAR requirements are represented using the structure of [\[TPS\\_STDT\\_00060\]](#page-24-1)

• The requirement (long name) shall be a complete English sentence using one of the keywords from [\[TPS\\_STDT\\_00053\]](#page-27-0). That means a mandatory requirement

• "applies to" shall contain a comma separated tag list with one or more of the

• Type, Description, Rationale, Applies To, Use Case, Dependencies and Support-

• The value of Type shall be one of "valid", "draft" or "obsolete", see

21 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

• Id (short name) and requirement (long name) are shown in the headline.

is no [LifeCycleState](#page-222-0) information stated then the state is VALID.

• After the [LifeCycleState](#page-222-0) the constraint title (long name) follows.

are represented using the structure with the following attributes:

brackets and shall follow [\[TPS\\_STDT\\_00042\]](#page-24-0).

where the following attributes are presented as a table:

follows the written form: "<who> shall do <what>".

following values "CP", "AP", "FO", "TC", "TA"

ing Material are shown as table rows.

[\[TPS\\_STDT\\_00064\]](#page-32-1).

The rendition is illustrated in figure [2.3.](#page-21-0)

c*[\(RS\\_STDT\\_00036\)](#page-14-1)*

• "implements" represents the uptrace at the end of the table

c*[\(RS\\_STDT\\_00038\)](#page-15-0)*

<span id="page-21-0"></span>**Figure 2.3: Requirements Table**

<span id="page-21-1"></span>**[constr\_2603] Use of "applies to" in context of the specification level** dOn specification level 1 and 2 only the requirements table including the appliesTo attribute shall be used. On the specification levels 3 and 4 only the requirements table without the appliesTo attribute shall be used. Exception: Documents of the foundation which are

Rational: This avoids unintentional cross references which disturb the structure of trac-

<span id="page-21-2"></span>**[constr\_2604] Allowed uptraces in context of "applies to" values** dTraces to documents of upper specification levels shall be conform to the values assigned to ap-

Note: Patterns of not allowed uptraces are marked with "NOT ALLOWED" in figure [2.4.](#page-22-1)

22 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

handled on specification level 3.c*()*

ing.

pliesTo.c*()*

<span id="page-22-1"></span>**Figure 2.4: Use of appliesTo**

Note: Optional requirements on level 1 to 4 of the AUTOSAR requirements hierarchy are not allowed. An optional part of an implementation is only optional for the end-user of AUTOSAR. In order to provide this option, the corresponding choice shall be mandatory in the according specification. That means, a feature described as "AUTOSAR should support foobar" can never be correct, because the underlying requirements layer is always static and would have no chance to decide whether "foobar" should be part of it or not. A correct writing would be e. g. "AUTOSAR shall support optional

<span id="page-22-0"></span>**[TPS\_STDT\_00029] Representation of test items in AUTOSAR documents** dAUTOSAR test items are represented using the structure of [\[TPS\\_STDT\\_00060\]](#page-24-1)

• Type, Description, Rationale, Use Case, Dependencies, Supporting Material and

• The value of Type shall be one of "valid", "draft" or "obsolete", see

23 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

• Id (short name) and test item (long name) are shown in the headline.

• The test item (long name) shall be a complete English sentence.

• "implements" represents the uptrace at the end of the table

where the following attributes are presented as a table:

Tested Items are shown as table rows.

[\[TPS\\_STDT\\_00064\]](#page-32-1).

c*[\(RS\\_STDT\\_00039\)](#page-15-1)*

foobar".

The representation of test items [\[TPS\\_STDT\\_00029\]](#page-22-0) can also be used in level 4 as in

<span id="page-23-1"></span>**Figure 2.5: Test Item Table**

Note: The unicodes of the half brackets are for opening half bracket: 0x2308 and for

<span id="page-23-0"></span>• **[TPS\_STDT\_00059] [TraceableText](#page-30-0)** dThis represents a paragraph level text which can be referenced in order to establish requirements tracing. It is an abstract class from which particular specializations support specific kinds of tracing

<span id="page-23-2"></span>**[constr\_2540] Tagged text category** dThe [category](#page-220-1) of [TraceableText](#page-30-0) shall

**ADVISORY\_ITEM** The text represents a particular advisory. Such an item is applicable primarily in template specifications. It is similar to a constraint item but represents the characteristic of a WARNING rather than an ERROR.

**CONSTRAINT\_ITEM** The text represents a particular constraint. Such an item is applicable primarily in template specifications. It is similar to a specification item but represents issues that may be validated automatically e.g. by a tool.

**IMPLEMENTATION\_ITEM** The text represents a short description of an implementation. It is applicable primarily within the [introduction](#page-220-0) of a model

**REQUIREMENT\_ITEM** The text represents a particular requirement. Such an

24 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

item is applicable primarily in requirement specifications.

such as requirements / constraints.c*[\(RS\\_STDT\\_00008\)](#page-13-1)*

level 3, see figure [2.1.](#page-17-1)

closing half bracket: 0x230B.

[Traceable](#page-29-0) is specialized in

element.

be one of

The rendition is illustrated in figure [2.5.](#page-23-1)

**SAFETY\_\*** The text represents the type of safety requirements. The allowed

**SPECIFICATION\_ITEM** The text represents a particular item in the specification. Such an item is a requirement for the implementation of the software

**TEST\_ITEM** The text represents a short description of a test. Such an item is

<span id="page-24-1"></span>• **[TPS\_STDT\_00060] [StructuredReq](#page-30-1)** dThis represents a structured requirement as it is used within AUTOSAR RS documents.c*[\(RS\\_STDT\\_00008,](#page-13-1) [RS\\_-](#page-13-2)*

Note that as [TraceableText](#page-30-0) is aggregated in [DocumentationBlock](#page-210-0) it also requires a proper rendition in printed documents. For an example of a proper rendition

<span id="page-24-2"></span>**[constr\_2565] Trace shall not be nested** dDue to the intended atomicity of require-

<span id="page-24-0"></span>**[TPS\_STDT\_00042] namePattern for [shortName](#page-228-0)s of [TraceableText](#page-30-0) in Standardization Documents** dThe intended name pattern applicable to short names [TraceableText](#page-30-0) (in fact representing e.g. requirement tags) in AUTOSAR standard-

• keyword(TraceCategory) is defined in [\[3\]](#page-8-2) in keyword set Information-

• module is either module abbreviation in [\[5\]](#page-8-4) or an entry of the keyword set DocumentAbbreviations with classification DocumentAbbreviation in [\[3\]](#page-8-2). Inside one document only the same module abbreviation or keyword shall be used.

• special is one of (SPEC, NA, GEN, CONSTR). Note that special may also have an optional index. This allows to provide different special items with more detailed

Note that some existing specifications historically contain multiple abbreviations inside the document and do therefore not follow this pattern. These are exceptions and shall

25 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

c*[\(RS\\_STDT\\_00009,](#page-13-2) [RS\\_STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00001,](#page-13-3) [RS\\_STDT\\_00031\)](#page-14-2)*

ments respectively specification items, [Traceable](#page-29-0) shall not be nested.c*()*

{keyword(TraceCategory)}\_{module}\_({special}[\_{index}])|{index}

Categories, entries with classification TraceCategory.

values (\*) are defined in [TPS\_SAFEX\_00102] in [\[4\]](#page-8-3).

**SRC** The text represents the source code content.

applicable primarily in test specifications.

specification.

c*()*

*[STDT\\_00009\)](#page-13-2)*

see [\[TPS\\_STDT\\_00001\]](#page-18-0) above.

ization documents is defined as

• index is a numerical index

not be applied to new documents.

information.

In this pattern, the placeholders are defined as:

<span id="page-25-0"></span>**[TPS\_STDT\_00056] Identifying not applicable requirements** dFor those requirements which are not applicable to a particular specification, [\[TPS\\_STDT\\_00042\]](#page-24-0) allows

In order to apply this, specification item with the [shortName](#page-228-0) e.g ([RS\_STDT\_NA] or even [RS\_STDT\_NA\_00099]) may be created which traces back to the not applicable

By this, not applicable requirements are easily identified in requirements tracing tables. Requirements tracing is complete since it also explicitly expresses the not applicable

<span id="page-25-1"></span>**[TPS\_STDT\_00057] Identifying generally fulfilled requirements** dFor those requirements which are fulfilled by a generic concept, [\[TPS\\_STDT\\_00042\]](#page-24-0) allows the spe-

In order to apply this, specification item with an appropriate [shortName](#page-228-0) (e.g. [RS\_- STDT\_GEN] or even [RS\_STDT\_GEN\_00098]) may be created which traces back to

By this, requirements considered to be fulfilled in general are easily identified in requirements tracing tables. Requirements tracing is complete since it also explicitly

<span id="page-25-2"></span>**[TPS\_STDT\_00058] Identifying requirements which need more specialization** dFor those requirements which are fulfilled by items in a general specification together with items in individual specifications, [\[TPS\\_STDT\\_00042\]](#page-24-0) allows the special to be

In order to apply this, an item with an appropriate [shortName](#page-228-0) (e.g. [RS\_STDT\_- SPEC] or even [RS\_STDT\_SPEC\_00092]) may be crated which traces back to the

By this,it is possible to identify the requirement items in the general specification, which need complementary items in an individual specification. This finally allows to perform

Figure [2.6](#page-26-2) illustrates a requirements tracing table which utilizes the features provided

26 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

requirement items which need additional items in the individual specification.

a complete requirements tracing.c*[\(RS\\_STDT\\_00031\)](#page-14-2)*

by [\[TPS\\_STDT\\_00056\]](#page-25-0) and [\[TPS\\_STDT\\_00058\]](#page-25-2):

expresses the generally (or implicitly fulfilled) requirements.c*[\(RS\\_STDT\\_00031\)](#page-14-2)*

the special to be NA.

requirements.c*[\(RS\\_STDT\\_00031\)](#page-14-2)*

the generally fulfilled requirement items.

requirement items.

cial to be GEN.

SPEC.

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

be:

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

<span id="page-26-2"></span>**Figure 2.6: Example for trace table using NA and SPEC**

<span id="page-26-1"></span>**[TPS\_STDT\_00089] Identifying specification items which are constraints in AUTOSAR non template documents** dFor those specification items which are constraints, [\[TPS\\_STDT\\_00042\]](#page-24-0) allows the special to be CONSTR. In order to apply this, an item with an appropriate shortName (e.g. [SWS\_Dem\_CONSTR\_06101]) may be

<span id="page-26-0"></span>**[TPS\_STDT\_00052] Characteristics of [TraceableText](#page-30-0)** d[TraceableText](#page-30-0) should[1](#page-26-3)

<span id="page-26-3"></span><sup>1</sup>This usage of the word "should" indicates that this is not always easy to decide. For example

27 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

created. For this case, the numerical index is mandatory.c*[\(RS\\_STDT\\_00031\)](#page-14-2)*

[\[TPS\\_STDT\\_00052\]](#page-26-0) could also have been divided in one [TraceableText](#page-30-0) per item.

**Requirements traceability to SRS CAN**

[RS\_BSW\_007] Requirement title … [SWS\_CANIF\_0784]

• **identifiable**: [TraceableText](#page-30-0) shall be identified by a unique short name (see [\[TPS\\_STDT\\_00042\]](#page-24-0)). This is automatically fulfilled by applying the AUTOSAR

• **specific**: [TraceableText](#page-30-0) should be written such that the content is unambiguous and comprehensive - even if this would not result in an elegant writing style.

• **verifiable**: The content of [TraceableText](#page-30-0) should be written concrete such that it can be verified - not necessarily automatically but at least by human experts.

In particular the requirement levels specified in [\[TPS\\_STDT\\_00053\]](#page-27-0) shall be ap-

<span id="page-27-0"></span>**[TPS\_STDT\_00053] Expression of obligation** dThe following verbal forms for the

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

28 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

• **atomic**: One [TraceableText](#page-30-0) should cover one particular issue.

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

<span id="page-28-0"></span>**[TPS\_STDT\_00054] Organisation of [TraceableText](#page-30-0)** dA set of [TraceableText](#page-30-0)

• **hierarchical structure:** Multiple [TraceableText](#page-30-0)s shall be structured in several successive levels - this is mostly ensured by the templates for the different kind

• **completeness:** [TraceableText](#page-30-0) at one level shall fully implement all [Trace-](#page-30-0)

• **external consistency:** Multiple [TraceableText](#page-30-0)s shall not contradict each

• **no duplication of information within any level of the hierarchical structure**: The content of one [TraceableText](#page-30-0) shall not be repeated in any other [Trace-](#page-30-0)

• **maintainability:** A set of [TraceableText](#page-30-0) can be modified or extended, e.g. by introduction of new versions of TraceableText or by adding/removing [TraceableText](#page-30-0). The [shortName](#page-228-0) of [TraceableText](#page-30-0) shall not be reused or

<span id="page-28-1"></span>**[TPS\_STDT\_00050] namePattern for AUTOSAR delivered Files** dThe intended

• keyword(DocumentCategory) is defined in [\[3\]](#page-8-2) in keyword set Informa-

• DocumentName is the [shortName](#page-228-0) of the [Keyword](#page-91-1) according to [\[3\]](#page-8-2), keyword set DocumentAbbreviation entries with classification DocumentAbbreviation

29 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[ableText](#page-30-0) within the same level of the hierarchical structure.

The levels mentioned in [\[TPS\\_STDT\\_00054\]](#page-28-0) are illustrated in figure [2.1.](#page-17-1)

AUTOSAR\_{keyword(DocumentCategory)}\_{DocumentName}

In this pattern, the placeholders are defined as:

or the shortName of the module in [\[5\]](#page-8-4)

name pattern applied for filenames of AUTOSAR delivered files is defined as

tionCategories, entries with classification DocumentCategory.

another vendor may omit the same item.

within a specification shall have the following properties:

of AUTOSAR specifications.

[ableText](#page-30-0) of the previous level.

provides.)

c*[\(RS\\_STDT\\_00014\)](#page-13-4)*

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

- - 

-

- - 

-

> «invariant» {These elements shall not be nested recursively}

-

-

+text 1

+useCase 0..1

+rationale 0..1

+dependencies 0..1

+description 0..1

> +conflicts 0..1

> > 0..1

+remark 0..1

+supportingMaterial

 

 

 

 

 

 

«atpMixed» DocumentationBlock

Identifiable Paginateable

Identifiable Paginateable

TraceableText

Referrable

StructuredReq + appliesTo: standardNameEnum [0..\*]

TraceableTable

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

<span id="page-29-0"></span>**Figure 2.7: Requirements and Tracing**

Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

5

30 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+ date: DateTime + importance: String + issuedBy: String + type: String

«enumeration» standardNameEnum AP CP FO TA TC

Traceable

*Class Traceable* (abstract)

+trace 0..\*

MultilanguageReferrable

+testedItem 0..\*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Subclasses* [StructuredReq,](#page-30-1) *TimingConstraint*, TraceableTable, [TraceableText](#page-30-0)

reference target for all Traceables. *Base ARObject*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

requirements / constraints. This supports for example the

ProjectObjectives <- MainRequirements <- Features <-

4

trace [Traceable](#page-29-0) \* ref This assocation represents the ability to trace to upstream

<span id="page-30-0"></span>**Table 2.2: Traceable**

*Note* This meta-class represents the ability to denote a traceable text item such as requirements etc.

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *Paginateable*, *[Referrable](#page-228-1)*,

<span id="page-30-1"></span>**Table 2.3: TraceableText**

*Note* This represents a structured requirement. This is intended for a case where specific requirements for

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *Paginateable*, *[Referrable](#page-228-1)*,

appliesTo standardNameEnum \* attr This attribute represents the platform the requirement is

conflicts [DocumentationBlock](#page-210-0) 0..1 aggr This represents an informal specification of conflicts.

date DateTime 1 attr This represents the date when the requirement was

5

31 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

assigned to. **Tags:**

initiated.

xml.sequenceOffset=25

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=5

xml.namePlural=APPLIES-TO-DEPENDENCIES

**Tags:**

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

text [DocumentationBlock](#page-210-0) 1 aggr This represents the text to which the tag applies.

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

Note that this can be rendered as a labeled list.

features are collected.

*Attribute Type Mult. Kind Note*

*[Traceable](#page-29-0)*

• **shortName** represents the tag for tracing • **longName** represents the head line

• **category** represents the kind of the tagged text

The following approach applies:

*Attribute Type Mult. Kind Note*

bottom up tracing

RequirementSpecs <- BSW/AI **Tags:**xml.sequenceOffset=20

*Class Traceable* (abstract)

*Class* **TraceableText**

*Class* **StructuredReq**

*[Traceable](#page-29-0)*

dependencies. Note that upstream tracing should be formalized in the property trace provided by the

superclass Traceable. **Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=8

which issued the requirement. **Tags:**xml.sequenceOffset=6

**Tags:**xml.sequenceOffset=20

essential part of the requirement. **Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=7

**Tags:**xml.sequenceOffset=35

supporting material.

acceptance tests.

modeled as annotation, since these remark is still

same specification level. This supports for example the of

denote for example is it an "enhancement", "new feature"

references to use cases should be done in the trace

requirement.

requirement.

4

dependencies [DocumentationBlock](#page-210-0) 0..1 aggr This represents an informal specifiaction of

description [DocumentationBlock](#page-210-0) 0..1 aggr Ths represents the general description of the

importance String 1 attr This allows to represent the importance of the

issuedBy String 1 attr This represents the person, organization or authority

rationale [DocumentationBlock](#page-210-0) 0..1 aggr This represents the rationale of the requirement.

remark [DocumentationBlock](#page-210-0) 0..1 aggr This represents an informal remark. Note that this is not

testedItem [Traceable](#page-29-0) \* ref This assocation represents the ability to trace on the

type String 1 attr This attribute allows to denote the type of requirement to

useCase [DocumentationBlock](#page-210-0) 0..1 aggr This describes the relevant use cases. Note that formal

**Table 2.4: StructuredReq**

In order to support evolution and backward compatibility of the standardized model elements like port prototype blueprints, port interfaces, keyword abbreviations, SW-Cs (in ASW) or of the API of a BSW module etc. AUTOSAR supports life cycles. The meta model and the details of the application of this meta model is specified in chapter "Life

32 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-31-0"></span>**3 Life Cycle of AUTOSAR Definitions**

Cycle Support" of Generic Structure Template [\[7\]](#page-8-6).

[DocumentationBlock](#page-210-0) 0..1 aggr This represents an informal specifiaction of the

etc.

relation.

*Class* **StructuredReq**

supporting Material

<span id="page-32-0"></span>**[TPS\_STDT\_00038] Life Cycle Support** dSTDT is able to express information about the state of the blueprints by references from within a [LifeCycleInfoSet](#page-222-1).c*[\(RS\\_-](#page-13-5)*

<span id="page-32-1"></span>**[TPS\_STDT\_00064] Applied Life Cycle Information Sets on AUTOSAR provided**

The following life cycle states are applied for AUTOSAR provided model elements.

**valid** This indicates that the related entity is a valid part of the document. This is the

**draft** This indicates that the related entity is introduced newly in the model but still

**obsolete** This indicates that the related entity is obsolete and kept in the model for

**preliminary** This indicates that the related entity is preliminary in the model. It is sub-

**removed** This indicates that the related entity is removed from the model. It shall not

**shallBecomeMandatory** This indicates that the related entity should be mandatory

If an object is not referenced in a [LifeCycleInfoSet](#page-222-1), the related entity is a valid part

Note that according to [\[TPS\\_STDT\\_00064\]](#page-32-1) if there is no life cycle information for an element then it is defined that the element is valid. In other words, in general there is no need to define a [LifeCycleInfoSet](#page-222-1) with [defaultLcState](#page-222-2) "valid". Nevertheless there might be use cases when it could be useful to explicitly define such a [LifeCycleInfoSet](#page-222-1). For example if element "x" gets life cycle state "obsolete" and subsequently this is identified as an error and the life cycle returns back to "valid". This

Listing [3.1](#page-33-0) provides the ARXML representation of the life cycle according to [TPS\_-

33 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

type [Referrable](#page-228-1): [lcObject](#page-221-0), respectively [useInstead](#page-221-1).

experimental. This information is published but is subject to be changed without

compatibility reasons. If this tag is set, the note shall express the recommended

ject to be changed without backwards compatibility management. An AUTOSAR release does not contain such elements. It is intended for AUTOSAR internal

be used and should not even appear in documents. An AUTOSAR release does not contain such elements. It is intended for AUTOSAR internal development.

Even if such removed elements are not included in an .arxml they can still be referenced in a [LifeCycleInfoSet](#page-222-1) by using the atpUriDef attribute of

from the semantical perspective and will become mandatory in future. It is yet left optional to avoid backwards compatibility issues. Such elements should be

*[STDT\\_00016\)](#page-13-5)*

**Models (M1)** d

default.

They correspond to [TPS\_GST\_00051]:

alternative solution.

provided whenever possible.

of the current model.c*[\(RS\\_STDT\\_00025\)](#page-14-3)*

could be documented in such a [LifeCycleInfoSet](#page-222-1).

GST\_00051] respectively [\[TPS\\_STDT\\_00064\]](#page-32-1).

development.

backward compatibility management.

<span id="page-33-0"></span>**Listing 3.1: AUTOSAR Standard [LifeCycleStateDefinitionGroup](#page-222-3)**

**<SHORT-NAME>**valid**</SHORT-NAME>**

**<L-4 L=**"EN"**>**VALID**</L-4>**

default.**</L-2>**

**<SHORT-NAME>**draft**</SHORT-NAME>**

**<SHORT-NAME>**obsolete**</SHORT-NAME>**

compatibility reasons. **</L-2>**

**<L-4 L=**"EN"**>**OBSOLETE**</L-4>**

34 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<L-4 L=**"EN"**>**DRAFT**</L-4>**

**<LIFE-CYCLE-STATE-DEFINITION-GROUP>**

Standards**</L-4>**

**<LONG-NAME>**

**</LONG-NAME>**

**L-2>**

**<!-- LifeCycleState: valid --> <LIFE-CYCLE-STATE>**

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

**<DESC>**

**</DESC>**

**<P>**

**</LIFE-CYCLE-STATE>**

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

backward compatibility management.**</L-2>**

published but is subject to be changed without

**<L-2 L=**"EN"**>**This set represents the life cycle

**<TT TYPE=**"ARMetaClassRole"**>**LifeCycleInfo.remark**</TT>** shall express the

**<SHORT-NAME>**preliminary**</SHORT-NAME>**

**<L-2 L=**"EN"**>**This indicates that the related entity is preliminary in the (meta) model. It is subject to be changed without backwards compatibility management. An AUTOSAR release does not contain such elements. It is intended

**<L-2 L=**"EN"**>**This indicates that the related entity is still in the (meta) model for whatever reason

. It shall not be used and should not even

**<L-1 L=**"EN"**>**An AUTOSAR release does not contain such elements. It is intended for AUTOSAR internal development. **<BR />** Removed elements are not included in an .arxml delivery but can be referenced in a LifeCycleInformationSet by

**<SHORT-NAME>**shallBecomeMandatory**</SHORT-NAME>**

**<L-4 L=**"EN"**>**SHALL-BECOME-MANDATORY**</L-4>**

35 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<L-2 L=**"EN"**>**This indicates that the related entity should be mandatory from the semantical

for AUTOSAR internal development.**</L-2>**

**<L-4 L=**"EN"**>**PRELIMINARY**</L-4>**

**<SHORT-NAME>**removed**</SHORT-NAME>**

appear in documents. **</L-2>**

**<L-4 L=**"EN"**>**REMOVED**</L-4>**

using the

**<TT TYPE=**"ARMetaClassRole"**>**LifeCycleInfo.lcObject**</TT>**, respectively **<TT TYPE=**"ARMetaClassRole"**>**LifeCycleInfo.useInstead**</TT>**.**</L-1>**

**<!-- LifeCycleState: shallBecomeMandatory -->**

recommended alternative solution.**</L-1>**

**</P>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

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

**</P>**

**<DESC>**

**</DESC>**

**<P>**

**<TT TYPE=**"ARMetaClass"**>**Referrable**</TT>**:

**</INTRODUCTION> </LIFE-CYCLE-STATE> <!-- LifeCycleState: preliminary --> <LIFE-CYCLE-STATE>**

perspective and will become mandatory in future. It is yet left optional to avoid backwards compatibility issues. Such elements should be

provided whenever possible.**</L-2>**

**</DESC>**

**</LC-STATES>**

**</LIFE-CYCLE-STATE>**

**</LIFE-CYCLE-STATE-DEFINITION-GROUP>**

36 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

interfaces (namely [PortInterface](#page-226-0)s).

figure [4.2.](#page-37-0) It is based on three entities:

<span id="page-36-1"></span>**4.1 Abstract pattern for Blueprints**

*[00001\)](#page-13-3)*

<span id="page-36-2"></span>**[TPS\_STDT\_00002] The Principles of Blueprints** dThis chapter describes the support of the AUTOSAR meta-model for the pre-definition of model elements taken as the basis for further modeling. These pre-definitions are called blueprints.c*[\(RS\\_STDT\\_-](#page-13-3)*

For example, an authoring tool provides the such predefined [PortInterface](#page-226-0) as a

Derive From Blueprint

«output»

Blueprint Blueprinted Element

BluePrint Validation Report

Define VFB Interfaces

<span id="page-36-3"></span>**Figure 4.1: Blueprint methodology approach**

Figure [4.1](#page-36-3) illustrates the usecase. The blueprint is on one hand used as an input to derive objects (DeriveFromBlueprint) and later also used to validate the derived objects. As an example the figure shows that the application interfaces are used to derive VFB

The blueprint approach is represented by the abstract blueprint structure as shown in

37 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

«output» 0..1 «input» 1..\*

Validate Blueprinted Element

«output»

kind of toolbox from which the definitions can be copied to a project.

«input»

«input»

• **Blueprint**, represented by [AtpBlueprint](#page-44-0), acts as the predefinition of the ele-

But there might be additional elements to support the fact that it is a blueprint. An example for this is that [PortPrototypeBlueprint](#page-74-0) also specifies [initValue](#page-74-1)s which is not the case for [PortPrototype](#page-227-0) which get their initial values from

• **Blueprinted Element**, represented by [AtpBlueprintable](#page-44-1), acts as the element which was derived from the Blueprint. These elements are derived from blueprints mainly by copy and refine. This "refine" may add further attribute values, update [shortName](#page-228-0) etc. The details of possible refinements are specified

Note that the subsequent processing of blueprinted elements (e.g. RTE genera-

• **Blueprint Mapping**, represented by [AtpBlueprintMapping](#page-44-2), acts as a reference between blueprints and their derived elements. The main purpose of this

**–** provide the ability to validate for each derived element that they conform to

Identifiable

BlueprintPolicySingle «atpMixed»

+blueprintPolicy 0..\*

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

<span id="page-37-0"></span>1

«atpAbstract,atpUriDef»

«atpAbstract» +/atpBlueprintedElement

of [AtpBlueprint](#page-44-0). An example is given in figure [4.3.](#page-38-2)

+/atpBlueprint 1

AtpBlueprintable

**Figure 4.2: Abstract Blueprint Structure**

Meta-classes for elements eligible for blueprinting are defined as specializations of [AtpBlueprintable](#page-44-1) while meta-classes for blueprints are defined as specializations

38 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**–** reflect the fact that the derived elements are part of a common concept.

ment. Basically it follows the same structure as the derived elements.

appropriate ComSpecs.

blueprint mapping is to

the blueprint.

BlueprintMappingSet

ARElement

AtpBlueprintMapping

+blueprintMap 0..\*

for each blueprint individually.

tion) does not refer to the blueprints anymore.

ARElement AtpStructureElement PortPrototypeBlueprint

BlueprintMapping

<span id="page-38-2"></span>**Figure 4.3: Port Blueprints as an example for separate meta-classes for Blueprint and**

<span id="page-38-1"></span>**[TPS\_STDT\_00072] Same Meta Class For Blueprints and Derived Objects** dFor most of the elements eligible for blueprinting, no extra meta-class is required because the same meta-class applies for blueprints and blueprinted elements. The meta-class of such an element inherits from both [AtpBlueprint](#page-44-0) and [AtpBlueprintable](#page-44-1).c

<span id="page-38-0"></span>**[TPS\_STDT\_00041] Constraints may be violated in Blueprints** dFor blueprints using the same meta-class as the derived objects, the constraints defined for these ob-

• Referenced objects may not exist. Strictly speaking, references in blueprints can

39 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

*[\(RS\\_STDT\\_00017\)](#page-13-6)* An example is given in figure [4.4.](#page-39-2)

jects may be violated by the blueprints such as:

all be considered as atpUriDef

c*[\(RS\\_STDT\\_00002,](#page-13-7) [RS\\_STDT\\_00006,](#page-13-8) [RS\\_STDT\\_00007\)](#page-13-9)*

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

+ isService: Boolean [0..1] + serviceKind: ServiceProviderEnum [0..1]

AtpBlueprintMapping

PortInterface

<span id="page-39-2"></span>**Figure 4.4: PortInterface Blueprints as an example for using the same meta-class for**

<span id="page-39-0"></span>**[TPS\_STDT\_00033] Recognize Blueprints** dAccording to [\[7\]](#page-8-6) the blueprints reside in a package of [category](#page-220-1) "BLUEPRINT". Downstream AUTOSAR Tools such as RTEgenerator shall ignore Elements living in a package of [category](#page-220-1) "BLUEPRINT".c

Blueprints are specializations of [AtpBlueprint](#page-44-0). Introduction of standardization therefore does not introduce compatibility problems to existing templates. Note that since AUTOSAR 4.0.3 AtpBlueprint.shortNamePattern is replaced by [Identifier](#page-55-3).[namePattern](#page-56-1) resp. [CIdentifier](#page-56-2).[namePattern](#page-56-3). In addition since AUTOSAR 4.4.0 [blueprintValue](#page-55-4) exists and is used e.g. in the context of ARMQL

<span id="page-39-1"></span>**[TPS\_STDT\_00032] BlueprintPolicy** dBlueprintable elements shall be characterized

• [BlueprintPolicyNotModifiable](#page-46-1) means, that the related attribute is not

• [BlueprintPolicyList](#page-45-0) means, that the related attribute is modifiable during the blueprinting. It applies only to an attribute with upper multiplicity greater than

• [BlueprintPolicySingle](#page-46-2) means, that the related attribute is modifiable during the blueprinting. It applies only to an attribute with upper multiplicity equal 1 (see

40 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

by BlueprintPolicy to indicate whether they will be modifiable or not modifiable.

modifiable during the blueprinting (see listing [4.1\)](#page-40-1).

BlueprintMapping

AtpBlueprint

+/atpBlueprint 1

{redefines atpBlueprint}

+blueprint 1

**Blueprint and blueprinted Element**

*[\(RS\\_STDT\\_00006,](#page-13-8) [RS\\_STDT\\_00007\)](#page-13-9)*

(AUTOSAR Model Query Language).

1 (see listing [4.2\)](#page-41-0).

listing [4.3\)](#page-41-1).

c*[\(RS\\_STDT\\_00040\)](#page-15-2)*

<span id="page-40-3"></span>**[constr\_2590] One BlueprintPolicy is allowed** dFor each attribute of a blueprint, at

<span id="page-40-4"></span>**[constr\_2591] BlueprintPolicyNotModifiable** dIf [BlueprintPolicyNotModifi](#page-46-1)[able](#page-46-1) is assigned to an attribute, then during blueprinting it is not allowed to modify

<span id="page-40-5"></span>**[constr\_2592] No BlueprintPolicy** dIf no [BlueprintPolicy](#page-45-1) is assigned to an attribute, then arbitrary modifications are allowed while deriving from the blueprint.c*()*

<span id="page-40-6"></span>**[constr\_2593] Expression for identifying the attribute a BlueprintPolicy relates to** dThe expression language for identifying the related attribute of a [BlueprintPolicy](#page-45-1) is a subset version of xpath, see [\[8\]](#page-8-7). For navigation over the model we use the names

<span id="page-40-0"></span>**[TPS\_STDT\_00039] Xpath Expressions for [BlueprintPolicy](#page-45-1)** dThe [Blueprint-](#page-45-1)[Policy](#page-45-1) uses a subset of xpath expressions described in Table [4.1.](#page-40-2) Other xpath expressions shall not be use to avoid complexity. The root node is the blueprint owning

@<attribute>='<value>' Selects an element node, which has the <attribute> set to

**Table 4.1: Allowed xpath expressions in [BlueprintPolicy](#page-45-1)**

The xpath expression [n] in Table [4.1](#page-40-2) starts with [1] due to the XML Path Language Specification [\[8\]](#page-8-7). The use of [n] is only allowed for ordered elements. One

In listing [4.1](#page-40-1) the root node is selected by the nodename (COMPU-INTERNAL-TO-PHYS). In listing [4.2](#page-41-0) the root node is selected by nodename/nodename/\* (COMPU-

**Listing 4.1: Example for BlueprintPolicyNotModifiable**

41 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

text()='<value>' Selects an element node, which contains the text <value>

nodename Selects all nodes with the name "nodename"

<value>

most one [BlueprintPolicy](#page-45-1) is allowed.c*()*

the [BlueprintPolicy](#page-45-1).c*[\(RS\\_STDT\\_00040\)](#page-15-2)*

@ Selects attributes

/ Selects from the root node

\* Matches any element node [n] Selects the n-th element node

[BlueprintPolicy](#page-45-1) can refine more than one attribute.

**<SHORT-NAME>**Dem\_DebounceResetStatusType**</SHORT-NAME>**

**<ATTRIBUTE-NAME>**COMPU-INTERNAL-TO-PHYS**</ATTRIBUTE-NAME>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x00**</LOWER-LIMIT>**

<span id="page-40-1"></span>INTERNAL-TO-PHYS/COMPU-SCALES/\*).

**<CATEGORY>**TEXTTABLE**</CATEGORY>**

**<BLUEPRINT-POLICY-NOT-MODIFIABLE>**

**</BLUEPRINT-POLICY-NOT-MODIFIABLE>**

**<COMPU-METHOD>**

**<BLUEPRINT-POLICYS>**

**</BLUEPRINT-POLICYS> <COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES> <COMPU-SCALE>**

<span id="page-40-2"></span>**Path Expressions Description**

as they are used in XML.c*()*

the value of the attribute and all its contained content.c*()*

**<UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x00**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x01**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x01**</UPPER-LIMIT>**

**Listing 4.2: Example for BlueprintPolicyList**

**<ATTRIBUTE-NAME>**COMPU-INTERNAL-TO-PHYS/COMPU-SCALES/\***</ATTRIBUTE-NAME>**

**<L-1 L=**"EN"**>**The range 0x40...0xFF is reserved by document**</L-1>**

**<MAX-NUMBER-OF-ELEMENTS BLUEPRINT-VALUE=**"undefined"**>**undefined**</MAX-**

**Listing 4.3: Example for BlueprintPolicySingle**

42 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**AFbForCmft**</SHORT-NAME>**

**<MIN-NUMBER-OF-ELEMENTS>**1**</MIN-NUMBER-OF-ELEMENTS>**

<span id="page-41-1"></span>The listing [4.3](#page-41-1) illustrates the use of [BlueprintPolicySingle](#page-46-2).

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x00**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x00**</UPPER-LIMIT>**

**<L-1 L=**"EN"**>**The range 0x01...0x3F is used configuration dependent**</L**

**<VT>**DEM\_DEBOUNCE\_STATUS\_FREEZE**</VT>**

**<VT>**DEM\_DEBOUNCE\_STATUS\_RESET**</VT>**

**<SHORT-NAME>**Dcm\_SecLevelType**</SHORT-NAME>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE>**

**<VT>**DCM\_SEC\_LEV\_LOCKED**</VT>**

**NUMBER-OF-ELEMENTS>**

**</BLUEPRINT-POLICY-LIST>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-INTERNAL-TO-PHYS>**

**<PORT-PROTOTYPE-BLUEPRINT>**

**</COMPU-METHOD>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-INTERNAL-TO-PHYS>**

**<CATEGORY>**TEXTTABLE**</CATEGORY>**

**<BLUEPRINT-POLICY-LIST>**

**-1>**

<span id="page-41-0"></span>**</COMPU-METHOD>**

**<COMPU-METHOD>**

**<BLUEPRINT-POLICYS>**

**<P>**

**</P> <P>**

**</P>**

**</BLUEPRINT-POLICYS> <COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES> <COMPU-SCALE>**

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

**<PROVIDED-INTERFACE-TREF DEST=**"CLIENT-SERVER-INTERFACE"**>**/ AUTOSAR/Csm/ClientServerInterfaces\_Blueprint/ CsmAsymDecrypt**</PROVIDED-INTERFACE-TREF>**

In listing [4.4](#page-42-0) the [BlueprintPolicySingle](#page-46-2) selects an element node with attribute which equals a defined string (PORTS/P-PORT-PROTOTYPE/SHORT-

**Listing 4.4: Example for BlueprintPolicySingle with attribute name pattern**

**Listing 4.5: Selected element node <SHORT-NAME>**

In listing [4.6](#page-43-0) the [BlueprintPolicySingle](#page-46-2) selects an element node which contains a defined text pattern (OPERATIONS/CLIENT-SERVER-OPERATION[SHORT-

43 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

<span id="page-43-1"></span>SERVER-OPERATION/SHORT-NAME) is equal to 'ReadData', see listing [4.7.](#page-43-1)

**<SHORT-NAME>**ReadData**</SHORT-NAME>**

**<ARGUMENT-DATA-PROTOTYPE>**

**TYPE-TREF>**

**</ARGUMENT-DATA-PROTOTYPE>**

**POSSIBLE-ERROR-REF>**

**/POSSIBLE-ERROR-REF>**

44 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

**<POSSIBLE-ERROR-REFS>**

**</POSSIBLE-ERROR-REFS> </CLIENT-SERVER-OPERATION>**

**<P>**

**</P>**

**<OPERATIONS>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE>**

<span id="page-43-0"></span>NAME/text()="Data"]).

*Class AtpBlueprint* (abstract)

[Timing](#page-242-1)

*Class AtpBlueprintable* (abstract)

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to act as a Blueprint. As this class is an abstract one, particular

*Subclasses* [ARPackage,](#page-188-1) *AbstractImplementationDataType*, [AclObjectSet,](#page-189-0) [AclOperation,](#page-190-0) [AclPermission,](#page-190-1) [AclRole,](#page-191-0)

blueprintPolicy [BlueprintPolicy](#page-45-1) \* aggr This role indicates whether the blueprintable element will

<span id="page-44-1"></span>**Table 4.2: AtpBlueprint**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to be derived from a Blueprint. As this class is an abstract one,

*Subclasses* [ARPackage,](#page-188-1) *AbstractImplementationDataType*, [AclObjectSet,](#page-189-0) [AclOperation,](#page-190-0) [AclPermission,](#page-190-1) [AclRole,](#page-191-0)

<span id="page-44-2"></span>**Table 4.3: AtpBlueprintable**

5

45 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to express a particular mapping between a blueprint and an

Particular mappings are defined by specializations of this meta-class.

atpBlueprint [AtpBlueprint](#page-44-0) 1 ref This represents the blueprint.

[AliasNameSet,](#page-191-1) *[ApplicationDataType](#page-191-2)*, [BswEntryRelationshipSet,](#page-64-1) [BswModuleDescription,](#page-198-0) [BswModule](#page-200-0) [Entry,](#page-200-0) *BuildActionEntity*, [BuildActionEnvironment,](#page-202-0) [BuildActionManifest,](#page-202-1) [CompuMethod,](#page-205-0) [Consistency](#page-207-0) [Needs,](#page-207-0) [DataConstr,](#page-208-0) [DataTypeMappingSet,](#page-209-0) [EcucDefinitionCollection,](#page-213-0) EcucDestinationUriDefSet, [Ecuc](#page-215-0) [ModuleDef,](#page-215-0) [FlatMap,](#page-218-0) [KeywordSet,](#page-90-1) [LifeCycleState,](#page-222-0) [LifeCycleStateDefinitionGroup,](#page-222-3) [ModeDeclaration](#page-223-1) [Group,](#page-223-1) *[PortInterface](#page-226-0)*, *[PortInterfaceMapping](#page-227-1)*, [PortInterfaceMappingSet,](#page-227-2) *[PortPrototype](#page-227-0)*, [SwAddrMethod,](#page-234-0)

particular blueprintable meta-classes inherit from this one.

*Base ARObject*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

[SwBaseType,](#page-235-0) *[SwComponentType](#page-236-0)*, [VfbTiming](#page-242-1)

*Attribute Type Mult. Kind Note* – – – – –

element derived from this blueprint.

*Attribute Type Mult. Kind Note*

*Class AtpBlueprintMapping* (abstract)

*Base ARObject Subclasses* [BlueprintMapping](#page-194-0)

<span id="page-44-0"></span>[AliasNameSet,](#page-191-1) *[ApplicationDataType](#page-191-2)*, [BswEntryRelationshipSet,](#page-64-1) [BswModuleDescription,](#page-198-0) [BswModule](#page-200-0) [Entry,](#page-200-0) *BuildActionEntity*, [BuildActionEnvironment,](#page-202-0) [BuildActionManifest,](#page-202-1) [ClientServerInterfaceToBsw](#page-203-0) [ModuleEntryBlueprintMapping,](#page-203-0) [CompuMethod,](#page-205-0) [ConsistencyNeeds,](#page-207-0) [DataConstr,](#page-208-0) [DataTypeMappingSet,](#page-209-0) [EcucDefinitionCollection,](#page-213-0) EcucDestinationUriDefSet, [EcucModuleDef,](#page-215-0) [FlatMap,](#page-218-0) [KeywordSet,](#page-90-1) [LifeCycle](#page-222-0) [State,](#page-222-0) [LifeCycleStateDefinitionGroup,](#page-222-3) [ModeDeclarationGroup,](#page-223-1) *[PortInterface](#page-226-0)*, *[PortInterfaceMapping](#page-227-1)*, [Port](#page-227-2) [InterfaceMappingSet,](#page-227-2) [PortPrototypeBlueprint,](#page-74-0) [SwAddrMethod,](#page-234-0) [SwBaseType,](#page-235-0) *[SwComponentType](#page-236-0)*, [Vfb](#page-242-1)

be modifiable or not motifiable.

**Stereotypes:** atpAbstract; atpUriDef **Tags:**xml.sequenceOffset=50

blueprint meta-classes inherit from this one. *Base ARObject*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

4

<span id="page-45-1"></span>**Table 4.4: AtpBlueprintMapping**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to indicate whether blueprintable elements will be modifiable or not

attributeName String 1 attr This identifies the related attribute of a BlueprintPolicy.

<span id="page-45-0"></span>**Table 4.5: BlueprintPolicy**

PositiveInteger 1 attr Maximum number of elements in list. If the maximum

PositiveInteger 1 attr Minimum number of elements in the list. If the minimum

<span id="page-45-2"></span>**Table 4.6: BlueprintPolicyList**

[DocumentationBlock](#page-210-0) 0..1 aggr This role offers the possibility to give addtional

**Table 4.7: BlueprintPolicyModifiable**

46 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure

*Note* The class represents that the related attribute is modifiable during the blueprinting.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

information to the policy.

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* The class represents that the related attribute is modifiable during the blueprinting. It applies only to

[AtpBlueprintable](#page-44-1) 1 ref This represents the bluprinted elements which shall be

mapped to the blueprint. **Stereotypes:** atpAbstract **Tags:**xml.sequenceOffset=60

expressions is used.

For navigation over the model a subset of xpath

number is not constraint it shall be set to "undefined".

**Tags:**vh.latestBindingTime=blueprintDerivationTime

number is not constraint it shall be set to "undefined".

**Tags:**vh.latestBindingTime=blueprintDerivationTime

*Class AtpBlueprintMapping* (abstract)

*Class BlueprintPolicy* (abstract)

modifiable.

*Subclasses [BlueprintPolicyModifiable](#page-45-2)*, [BlueprintPolicyNotModifiable](#page-46-1) *Attribute Type Mult. Kind Note*

attribute with upper multiplicity greater than 1.

*Base ARObject*, *[BlueprintPolicy](#page-45-1)*, *[BlueprintPolicyModifiable](#page-45-2) Attribute Type Mult. Kind Note*

*Class BlueprintPolicyModifiable* (abstract)

*Subclasses* [BlueprintPolicyList,](#page-45-0) [BlueprintPolicySingle](#page-46-2)

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[BlueprintPolicy](#page-45-1)*

*Base ARObject*

*Class* **BlueprintPolicyList**

<span id="page-45-3"></span>maxNumberOf Elements

<span id="page-45-4"></span>minNumberOf Elements

blueprint DerivationGuide

atpBlueprinted Element

*Class* **BlueprintPolicyNotModifiable**

*Attribute Type Mult. Kind Note* – – – – –

attribute with upper multiplicity equal 1. *Base ARObject*, *[BlueprintPolicy](#page-45-1)*, *[BlueprintPolicyModifiable](#page-45-2) Attribute Type Mult. Kind Note* – – – – –

<span id="page-46-0"></span>**4.2 Mapping of Blueprints to blueprinted Elements**

mentioned before - not impact the downstream model handling.

one particular specialization ([BlueprintMapping](#page-194-0))

*Base ARObject*, *[BlueprintPolicy](#page-45-1)*

*Class* **BlueprintPolicySingle**

[BlueprintMappingSet](#page-47-2).

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure

<span id="page-46-2"></span><span id="page-46-1"></span>**Table 4.8: BlueprintPolicyNotModifiable**

**Table 4.9: BlueprintPolicySingle**

In many cases it will be necessary to identify the relationship of a blueprinted element (e.g. [PortPrototype](#page-227-0)) to the corresponding blueprint (e.g. [PortPrototype-](#page-74-0)[Blueprint](#page-74-0)) after the blueprinted element has been created according to the blueprint.

For this purpose it would theoretically be possible to establish a reference from [Atp-](#page-44-1)[Blueprintable](#page-44-1) to [AtpBlueprint](#page-44-0) that identifies the pair of related model artifacts. However, this kind of information is relevant only in a narrow scope and does - as

Therefore, a [AtpBlueprintMapping](#page-44-2) is introduced which refers to both [Atp-](#page-44-1)[Blueprintable](#page-44-1) and [AtpBlueprint](#page-44-0) (see figure [4.2\)](#page-37-0). The [AtpBlueprintMap](#page-44-2)[ping](#page-44-2) is in turn aggregated at a container for the creation of blueprint mappings, the

In previous AUTOSAR Releases a specialization of [AtpBlueprintMapping](#page-44-2) was created for each particular meta class eligible for blueprinting. This has been replaced by

<span id="page-46-3"></span><sup>1</sup>For compatibility reasons, the abstract patten was not changed. The previous specializations Port-

47 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

InterfaceBlueprintMapping and PortPrototypeBlueprintMapping are removed.

[1](#page-46-3) .

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* The class represents that the related attribute is modifiable during the blueprinting. It applies only to

*Note* The class represents that the related attribute is not modifiable during the blueprinting.

Identifiable

{redefines atpBlueprint}

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintMapping

**Tags:**atp.recommendedPackage=BlueprintMappingSets

*Note* This represents a container of mappings between "actual" model elements and the "blueprint" that has

*Base [ARElement](#page-188-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Packageable](#page-226-1)*

blueprintMap [AtpBlueprintMapping](#page-44-2) \* aggr This represents a particular blueprint map in the set. **Table 4.10: BlueprintMappingSet**

<span id="page-47-0"></span>**4.3 General Rules for Compliance of blueprint and blueprinted el-**

<span id="page-47-1"></span>**[TPS\_STDT\_00005] Compliance with Blueprints** dConstraints [\[constr\\_2554\]](#page-47-3) and [\[TPS\\_STDT\\_00087\]](#page-48-2) apply in general for the compliance of blueprints with the derived

<span id="page-47-3"></span>**[constr\_2554] Derived objects shall match the blueprints** dUnless specified explic-

48 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

itly otherwise, the attributes of the blueprint shall appear in the derived objects.

As an exception [namePattern](#page-56-1) and [blueprintValue](#page-55-4) may **not** be copied.c*()*

BlueprintMapping

**Figure 4.5: Mapping of Derived Objects and their Blueprints**

<span id="page-47-4"></span>**[constr\_2566] Blueprintmapping shall map appropriate elements** [d](#page-194-0) [BlueprintMapping](#page-194-0) shall map elements which represent a valid pair of blueprint / derived object. In most of the cases this means that [blueprint](#page-194-1) and [derivedObject](#page-194-2)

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

shall refer to objects of the same meta-class.c*()*

<span id="page-47-2"></span>been taken for their creation.

*Attribute Type Mult. Kind Note*

*[Element](#page-226-1)*, *[Referrable](#page-228-1)*

*Class* **BlueprintMappingSet**

**ement**

objects.c*[\(RS\\_STDT\\_00017\)](#page-13-6)*

«atpAbstract,atpUriDef» +/atpBlueprint 1

<span id="page-48-2"></span>**[TPS\_STDT\_00087] Derived objects may have more attributes than the blueprints** dUnless specified explicitly otherwise, derived objects may have more attributes than

• additional values if the upper multiplicity of the attribute in the meta-model is

• those specified by the related templates but not specified in the blueprint

<span id="page-48-0"></span>**[TPS\_STDT\_00085] Compatibility of [longName](#page-224-0), [desc](#page-220-2) and [introduction](#page-220-0) of blueprint and blueprinted element** dElements derived from blueprints are allowed

Note that [\[TPS\\_STDT\\_00085\]](#page-48-0) includes the ability to add text in a further language.

Note that [introduction](#page-220-0) should not be used to describe the derivation of objects from

<span id="page-48-1"></span>**[TPS\_STDT\_00086] Specify a name pattern or a blueprint value in blueprints** dFor each blueprint, a [namePattern](#page-56-1) or a [blueprintValue](#page-55-4) shall be specified if the [shortName](#page-228-0) respectively a symbol is not fixed but intended to be defined when objects are derived from a blueprint. This is used to verify the appropriate naming of the

<span id="page-48-3"></span>**[constr\_2553] [shortName](#page-228-0) shall follow the pattern defined in the Blueprint** dThe [shortName](#page-228-0) respectively symbol of the derived objects shall follow the pattern defined in [namePattern](#page-56-1) or [blueprintValue](#page-55-4) of the blueprint according to

<span id="page-48-5"></span>**[constr\_2570] No Blueprints in system descriptions** dThere shall be no blueprints in system descriptions. In consequence of this blueprint elements shall be referenced only from blueprints and [AtpBlueprintMapping](#page-44-2)s. Due to atpUriDef, the references from [AtpBlueprintMapping](#page-44-2) do not need to be resolved in system descrip-

<span id="page-48-4"></span>**[constr\_2571] Outgoing references from Blueprints** dNote that outgoing references from Blueprints are basically not limited. Practically, references to objects living in a

Reason for [\[constr\\_2571\]](#page-48-4) is the fact that these examples then also shall exist in the target system description but not as example. In such a case the example would take

49 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

the blueprints. Such attributes can be

greater than 1

• change [longName](#page-224-0)

• change [introduction](#page-220-0)

the blueprint. See [\[TPS\\_STDT\\_00048\]](#page-50-2) for details.

derived objects ([\[constr\\_2553\]](#page-48-3)).c*[\(RS\\_STDT\\_00017\)](#page-13-6)*

package of category EXAMPLE should not occur.c*()*

• change [desc](#page-220-2)

c*[\(RS\\_STDT\\_00017\)](#page-13-6)*

[\[TPS\\_STDT\\_00086\]](#page-48-1)c*()*

the role of a blueprint.

tions.c*()*

c*[\(RS\\_STDT\\_00017\)](#page-13-6)*

to

<<Standard>> y

(2)

(2)

<<derived>> obj2

<<Blueprint>> bp2

Figure [4.6](#page-49-2) illustrates a scenario with standardized objects, blueprints and project re-

(3)

(3)

**Figure 4.6: Relations between Blueprints, "Derived Objects" and "Standardized Objects"**

<span id="page-49-0"></span>**[TPS\_STDT\_00051] Handling references when deriving objects from blueprints** d

• Blueprints may reference standardized objects. These references also exist in

• Blueprints may reference other blueprints (3). These references need to be replaced in order to meet [\[constr\\_2546\]](#page-49-3). Therefore a reference from a derived

• Blueprints may contain references to arbitrary objects (4). According to [\[TPS\\_STDT\\_00041\]](#page-38-0) it is allowed that these objects even do not exist. Nevertheless to meet [\[constr\\_2554\]](#page-47-3) such references shall be copied to the derived objects

and the referenced objects shall exist in the target system description.

<span id="page-49-1"></span>**[TPS\_STDT\_00034] Integrity of Blueprints** dThe integrity of blueprints can be established by applying references to blueprints of related objects. For example, a blueprint of a [BswModuleDescription](#page-198-0) may refer to a blueprint of [BswModuleEntry](#page-200-0).c*[\(RS\\_-](#page-14-4)*

<span id="page-49-3"></span>**[constr\_2546] References in derived model elements** dModel elements derived

50 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

from blueprints shall never refer to model elements that are blueprints.c*()*

This diagram in particular illustrates how references in blueprints shall be handled:

<<derived from> <<derived from>

 )

forbidden

(

(4) obj\_x

lated objects.

(1)

<<Standard>> x

(1)

<<derived>> obj1

<<Blueprint>> bp1

<span id="page-49-2"></span>obj\_x

(4)

the derived objects (1), (2).

c*[\(RS\\_STDT\\_00013,](#page-13-10) [RS\\_STDT\\_00017\)](#page-13-6)*

*[STDT\\_00027\)](#page-14-4)*

object to a blueprint is not allowed.

Note: A blueprint may refer to another blueprint. When deriving objects such a reference shall be replaced such that the new reference target is an object derived from the

<span id="page-50-0"></span>**[TPS\_STDT\_00065] Nested Blueprint Can be Used as Blueprint of its own** dIf specialization of [AtpBlueprint](#page-44-0) aggregates specialization of [AtpBlueprint](#page-44-0), then the such aggregated specialization of [AtpBlueprint](#page-44-0) acts as a blueprint on its own and can be derived beyond the context of objects derived from the aggregating specialization of [AtpBlueprint](#page-44-0). This definition allows to create blueprints which are not

In other words, If a blueprint contains blueprints, the "inner" blueprints can be derived independent from derived objects of the "outer" blueprint.c*[\(RS\\_STDT\\_00001,](#page-13-3) [RS\\_-](#page-14-5)*

<span id="page-50-1"></span>**[TPS\_STDT\_00047] Ignore Blueprint Attributes in Non Blueprints** dAUTOSAR Tools which do not process blueprints such as RTE-generator shall ignore [Identi](#page-55-3)[fier](#page-55-3).[namePattern](#page-56-1) resp. [CIdentifier](#page-56-2).[namePattern](#page-56-3) and [blueprintValue](#page-55-4).

The attributes [Identifier](#page-55-3).[namePattern](#page-56-1) resp. [CIdentifier](#page-56-2).[namePattern](#page-56-3) and [blueprintValue](#page-55-4) should be removed when deriving objects from blueprints.c*[\(RS\\_-](#page-13-11)*

<span id="page-50-2"></span>**[TPS\_STDT\_00048] Express Decisions when Deriving Objects** dApplying [Vari](#page-52-1)[ationPoint](#page-52-1) is a suitable way to express intended decisions to be made when deriving objects from blueprints. In this case the value of the UML tag vh.latestBindingTime is blueprintDerivationTime and [VariationPoint](#page-52-1)[.](#page-52-2) [blueprintCondition](#page-52-2), [VariationPoint](#page-52-1).[formalBlueprintGenerator](#page-52-3) respectively [AttributeValueVariationPoint](#page-54-0).[blueprintValue](#page-55-4) shall be used to express the intended derivation.c*[\(RS\\_STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00018,](#page-13-13) [RS\\_STDT\\_-](#page-14-6)*

<span id="page-50-3"></span>**[TPS\_STDT\_00028] Resolving [VariationPoint](#page-52-1) in Blueprints** dIf a [Variation-](#page-52-1)[Point](#page-52-1) has only [blueprintValue](#page-55-4) respectively [blueprintCondition](#page-52-2), [formal-](#page-52-3)[BlueprintGenerator](#page-52-3) but not [swSyscond](#page-52-4) nor [postBuildVariantCondition](#page-52-5) it shall be resolved when deriving elements.c*[\(RS\\_STDT\\_00014,](#page-13-4) [RS\\_STDT\\_00015,](#page-13-14)*

• Even if [BindingTimeEnum](#page-193-0) does not contain the value blueprintDerivationTime, there are still [VariationPoint](#page-52-1)s which shall be bound on blueprint derivation. This is specified as blueprintDerivationTime in the UML tag

• In [constr\_2537] [VariationPoint](#page-52-1) is limited to [SwComponentType](#page-236-0), [BswMod](#page-198-0)[uleDescription](#page-198-0), [Documentation](#page-209-1), even if the meta model supports variation

51 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*[STDT\\_00003,](#page-13-11) [RS\\_STDT\\_00004,](#page-13-12) [RS\\_STDT\\_00006,](#page-13-8) [RS\\_STDT\\_00007\)](#page-13-9)*

Please refer to Generic Structure Template [\[7\]](#page-8-6) for the following aspects:

vh.latestBindingTime at the variation point in the meta model.

corresponding reference target in the blueprint.

See chapter [5.8](#page-65-0) for an use case of [\[TPS\\_STDT\\_00065\]](#page-50-0).

specializations of [ARElement](#page-188-2).

*[RS\\_STDT\\_00019,](#page-14-6) [RS\\_STDT\\_00020\)](#page-14-7)*

point on any [PackageableElement](#page-226-1).

*[STDT\\_00033\)](#page-14-5)*

*[00019\)](#page-14-6)*

«enumeration» BindingTimeEnum systemDesignTime codeGenerationTime preCompileTime linkTime

«enumeration» AdditionalBindingTimeEnum blueprintDerivationTime postBuild

MultiLanguageOverviewParagraph

Sdg

+ gid: NameToken

<span id="page-51-0"></span>**[constr\_2564] [VariationPoint](#page-52-1) in Blueprints of [PackageableElement](#page-226-1)** dTo support standardization, constraint [constr\_2537] in [\[7\]](#page-8-6) is relaxed for blueprints. This means in particular, that all [PackageableElement](#page-226-1)s which inherit from [AtpBlueprint](#page-44-0) and live in a package of category BLUEPRINT may have a

In this case vh.latestBindingTime is considered as blueprintDerivationTime even if the meta model still states systemDesignTime for [Pack-](#page-226-1)

• See [constr\_2557]: System configurations shall not contain [VariationPoint](#page-52-1)s

• [constr\_2558]: If vh.latestBindingTime is blueprintDerivationTime then there shall only be [blueprintCondition](#page-52-2), [formalBlueprintGener-](#page-52-3)

• See [constr\_2559]: [VariationPoint](#page-52-1)s shall not be nested. In particular this means that there shall not exist a [VariationPoint](#page-52-1) within the [Documenta-](#page-210-0)

> ARElement AtpDefinition

 

+sdg 0..1

+desc 0..1

PostBuildVariantCriterion

SwSystemconstDependentFormula «atpMixedString» BlueprintFormula

**Figure 4.7: Variation Point**

52 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

PostBuildVariantCondition

«atpVariation» + value: Integer

+matchingCriterion 1

+postBuildVariantCondition 0..\*

- 

[tionBlock](#page-210-0) in the role [blueprintCondition](#page-52-2) in a [VariationPoint](#page-52-1).

• See [constr\_2567]: Attribute Value Blueprints should contain undefined.

with vh.latestBindingTime set to blueprintDerivationTime.

[VariationPoint](#page-52-1).

[ageableElement](#page-226-1).c*()*

«atpIdentityContributor» + shortLabel: Identifier [0..1]

+swSyscond 0..1

SwSystemconstDependentFormula ConditionByFormula + bindingTime: BindingTimeEnum

> «atpMixed» DocumentationBlock

> > +introduction 0..1

BlueprintGenerator + expression: VerbatimString [0..1]

+blueprintCondition 0..1

+formalBlueprintGenerator 0..1

See chapter [5](#page-62-0) for such elements.

[ator](#page-52-3) respectively [blueprintValue](#page-55-4).

VariationPoint

variation point shall be resolved when deriving objects

variation point shall be resolved when deriving objects

Note that variationPoints are not allowed within a formal

shall be fulfilled in order to (postbuild) bind the variation

variation point. These data can be used by external software systems to attach application specific data. For example, a variant management system might add an

support the RTE generator. It is necessary for supporting splitable aggregations and if binding time is later than codeGenerationTime, as well as some RTE conditions. It needs to be unique with in the enclosing Identifiables with

Point. Note that the mulitplicity is 0..1 in order to support

Note that variationPoints are not allowed within a

*Class* **VariationPoint**

*Base ARObject*

desc MultiLanguageOverview Paragraph

> PostBuildVariant Condition

<span id="page-52-2"></span>blueprint Condition

<span id="page-52-3"></span>formalBlueprint Generator

<span id="page-52-5"></span>postBuildVariant Condition

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mult. Kind Note*

Criterion is fulfilled.

*Note* This meta-class represents the ability to express a "structural variation point". The container of the

<span id="page-52-1"></span>variation point is part of the selected variant if swSyscond evaluates to true and each postBuildVariant

[DocumentationBlock](#page-210-0) 0..1 aggr This represents a description that documents how the

from the blueprint.

blueprintCondition.

variation point.

BlueprintGenerator.

atp.Status=draft xml.sequenceOffset=30

BlueprintGenerator 0..1 aggr This represents a description that documents how the

**Tags:**

point.

sdg Sdg 0..1 aggr An optional special data group is attached to every

<span id="page-52-6"></span>shortLabel [Identifier](#page-55-3) 0..1 attr This provides a name to the particular variation point to

<span id="page-52-4"></span>swSyscond ConditionByFormula 0..1 aggr This condition acts as Binding Function for the Variation

**Table 4.11: VariationPoint**

<span id="page-52-0"></span>**[TPS\_STDT\_00030] Blueprint of [VariationPoint](#page-52-1)** dA blueprint may contain [Vari](#page-52-1)[ationPoint](#page-52-1) with vh.latestBindingTime set to blueprintDerivationTime. These are considered as kind of blueprint of variation points which shall be handled when deriving objects. The following options apply for the container of the [Varia-](#page-52-1)

53 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[tionPoint](#page-52-1) according to chosen approach for blueprint derivation:

1. If [blueprintCondition](#page-52-2) is specified: resolved manually

**Tags:**xml.sequenceOffset=28

0..1 aggr This allows to describe shortly the purpose of the

**Tags:**xml.sequenceOffset=20

from the blueprint by using ARMQL.

\* aggr This is the set of post build variant conditions which all

identifier, an URL or a specific classifier.

**Stereotypes:** atpIdentityContributor **Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=50

the same ShortName.

pure postBuild variants. **Tags:**xml.sequenceOffset=30

2. If [formalBlueprintGenerator](#page-52-3) is specified: resolved by a module generator. The resolver approach is formalized using ARMQL. Note that in this case it is

After resolving the [VariationPoint](#page-52-1) by one of these conditions the remaining varia-

<span id="page-53-0"></span>**[TPS\_STDT\_00044] Transferring [VariationPoint](#page-52-1)** dUnless specified explicitly otherwise, [VariationPoint](#page-52-1)s with vh.latestBindingTime **not** set to BlueprintDerivationTime should be transferred to the derived objects (see also [\[TPS\\_STDT\\_00087\]](#page-48-2)). Thereby the [shortLabel](#page-52-6) of the [VariationPoint](#page-52-1) may be adapted according to the specification in the [blueprintCondition](#page-52-2) and [formal-](#page-52-3)

<span id="page-53-3"></span>**[constr\_2556] No Blueprint Motivated [VariationPoint](#page-52-1)s in AUTOSAR Descriptions** dAUTOSAR descriptions which are not blueprints shall not have [blueprint-](#page-52-2)

<span id="page-53-4"></span>**[constr\_2569] Purely Blueprint Motivated [VariationPoint](#page-52-1)s** d[Variation-](#page-52-1)[Point](#page-52-1)s with vh.latestBindingTime set to blueprintDerivationTime shall have only [blueprintCondition](#page-52-2) or [formalBlueprintGenerator](#page-52-3) respectively

<span id="page-53-1"></span>**[TPS\_STDT\_00045] Transferring Objects in General** dObjects resp. references without [VariationPoint](#page-52-1) shall be transferred to the derived objects. Thereby the [namePattern](#page-56-1)s and the [blueprintValue](#page-55-4)s of the referenced Blueprints also apply

For more details about [VariationPoint](#page-52-1) refer to [\[7\]](#page-8-6), as all constraints are summa-

<span id="page-53-2"></span>**[TPS\_STDT\_00046] Configuration dependent properties** dSome data types specify configuration-dependent properties like limits, base types etc. This is supported by an additional attribute [blueprintValue](#page-55-4) in the [AttributeValueVariationPoint](#page-54-0).c

54 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

also likely that multiple objects are created by the module generator.

tion is converted to a subsequent [VariationPoint](#page-52-1).c*[\(RS\\_STDT\\_00020\)](#page-14-7)*

[Condition](#page-52-2), [formalBlueprintGenerator](#page-52-3) nor [blueprintValue](#page-55-4).c*()*

for rewriting the shortName path in the reference.c*[\(RS\\_STDT\\_00020\)](#page-14-7)*

NvM\_BlockIdType Range: 0..2\^(16- NvMDatasetSelectionBits)-1

[BlueprintGenerator](#page-52-3).c*[\(RS\\_STDT\\_00020\)](#page-14-7)*

[blueprintValue](#page-55-4).c*()*

rized there.

*[\(RS\\_STDT\\_00020\)](#page-14-7)*

An example for [\[TPS\\_STDT\\_00046\]](#page-53-2) is:

Dem\_RatioIdType Type: uint8, uint16

AtpDefinition

SwSystemconst

ConditionByFormula + bindingTime: BindingTimeEnum

SwSystemconstDependentFormula ARElement

{subsets atpReference}

+syscString 1

+sysc 1

FloatValueVariationPoint

+ base: Identifier [0..1] + enumTable: Ref [0..1]

{subsets atpStringReference}

AttributeValueVariationPoint AbstractEnumerationValueVariationPoint

BooleanValueVariationPoint

AbstractNumericalVariationPoint

<span id="page-54-0"></span>LimitValueVariationPoint + intervalType: IntervalTypeEnum [0..1]

NumericalValueVariationPoint

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling::AttributeValueVariationPoints *Note* This class represents the ability to derive the value of the Attribute from a system constant (by Sw

SystemconstDependentFormula). It also provides a bindingTime.

**Figure 4.8: Attribute Value Variation Point**

*Subclasses AbstractEnumerationValueVariationPoint*, *AbstractNumericalVariationPoint*, BooleanValueVariationPoint,

5

55 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

FloatValueVariationPoint, IntegerValueVariationPoint, PositiveIntegerValueVariationPoint, TimeValue

AttributeValueVariationPoint + bindingTime: BindingTimeEnum [0..1] + blueprintValue: String [0..1] + sd: String [0..1]

+ shortLabel: PrimitiveIdentifier [0..1]

IntegerValueVariationPoint

«atpMixedString» FormulaExpression

PositiveIntegerValueVariationPoint

UnlimitedIntegerValueVariationPoint

TimeValueValueVariationPoint

*Class* <<atpMixedString>> *AttributeValueVariationPoint* (abstract)

*Base ARObject*, *FormulaExpression*, *SwSystemconstDependentFormula*

*Attribute Type Mult. Kind Note*

ValueVariationPoint, UnlimitedIntegerValueVariationPoint

If this attribute is missing, the attribute is not a variation point. In particular this means that It needs to be a single value according to the type specified in the pure model. It

value shall be defined when deriving objects from the

Attribute value variation points with variant management systems. The usage is subject of agreement between the

intended to allow RTE support for CompileTime Variation

4

bindingTime [BindingTimeEnum](#page-193-0) 0..1 attr This is the binding time in which the attribute value needs

<span id="page-55-4"></span>blueprintValue String 0..1 attr This represents a description that documents how the

sd String 0..1 attr This special data is provided to allow synchronization of

shortLabel PrimitiveIdentifier 0..1 attr This allows to identify the variation point. It is also

**Table 4.12: AttributeValueVariationPoint**

<span id="page-55-0"></span>**4.4 Applicable patterns to define attributes when deriving objects**

<span id="page-55-2"></span>**[TPS\_STDT\_00003] Applying [namePattern](#page-56-1)** dWhen deriving an element from a blueprint it is often the case that a particular pattern shall be used to determine the [shortName](#page-228-0) respectively the symbol of the object. This use case is supported by the attribute [namePattern](#page-56-1) in [Identifier](#page-55-3) resp. [CIdentifier](#page-56-2).c*[\(RS\\_STDT\\_00004,](#page-13-12)*

*Note* An Identifier is a string with a number of constraints on its appearance, satisfying the requirements typical

5

56 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

to be bound.

blueprint.

points.

is an error if it is still a formula. **Tags:**xml.attribute=true

**Tags:**xml.attribute=true

**Tags:**xml.attribute=true

involved parties. **Tags:**xml.attribute=true

*Class* <<atpMixedString>> *AttributeValueVariationPoint* (abstract)

**from blueprints**

*[RS\\_STDT\\_00008,](#page-13-1) [RS\\_STDT\\_00019,](#page-14-6) [RS\\_STDT\\_00021\)](#page-14-8)*

xml.xsd.customType=IDENTIFIER xml.xsd.maxLength=128

xml.xsd.pattern=[a-zA-Z][a-zA-Z0-9\_]\*

<span id="page-55-3"></span>programming languages define for their Identifiers.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

This datatype represents a string, that can be used as a c-Identifier. It shall start with a letter, may consist of letters, digits and underscores.

<span id="page-55-1"></span>**4.4.1 Name Patterns**

*Primitive* **Identifier**

**Tags:**

xml.xsd.type=string

value shall be defined when deriving objects from the

define the value of the identifier if the identifier in question

For more details refer to TPS\_StandardizationTemplate.

value shall be defined when deriving objects from the

define the value of the identifier if the CIdentifier in

For more details refer to TPS\_StandardizationTemplate.

4

blueprintValue String 0..1 attr This represents a description that documents how the

<span id="page-56-1"></span>namePattern String 0..1 attr This attribute represents a pattern which shall be used to

**Table 4.13: Identifier**

blueprintValue String 1 attr This represents a description that documents how the

<span id="page-56-3"></span>namePattern String 0..1 attr This attribute represents a pattern which shall be used to

**Table 4.14: CIdentifier**

<span id="page-56-0"></span>**[TPS\_STDT\_00055] General Syntax for Name Patterns** dThe name pattern uses the syntax described in Listing [4.8](#page-56-4) defined according to ANTLR [\[9\]](#page-8-8).c*[\(RS\\_STDT\\_00004\)](#page-13-12)*

**Listing 4.8: Grammar for name pattern**

: '(' (**fixedName** | **placeholder** | **separator** )+ ')' ('?' | '\*' | '+')? ;

57 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

: (**fixedName** | **placeholder** | **separator**)+ ;

blueprint. **Tags:**

atp.Status=draft xml.attribute=true

question is part of a blueprint.

**Tags:**xml.attribute=true

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Note* This datatype represents a string, that follows the rules of C-identifiers.

xml.xsd.customType=C-IDENTIFIER xml.xsd.pattern=[a-zA-Z\_][a-zA-Z0-9\_]\*

*Attribute Type Mult. Kind Note*

blueprint. **Tags:**

atp.Status=draft xml.attribute=true

is part of a blueprint.

**Tags:**xml.attribute=true

*Primitive* **Identifier**

*Primitive* **CIdentifier**

<span id="page-56-4"></span>**grammar NamePattern**;

**namePattern**

**subPattern**

**placeholder** : '{'

**options** { **language** = **Ruby**;

**output** = **AST**;}

<span id="page-56-2"></span>**Tags:**

xml.xsd.type=string

*Attribute Type Mult. Kind Note*

('anyName' | 'anyNamePart' | 'blueprintName' |

'index' | 'initPolicy' |

'Mip' | 'modeName' | 'nameSpace' | 'portDir' | 'typeId' | **subPattern**

) '}' ;

: **PathSeparator** ;

**ecucName**: ( **anyNamePart** | **pathSeparator**)+;

**anyNamePart** : **MyName** (**separator MyName**)\*;

--> example for a match: R\_EngN\_Max\_Dem\_3

**MyName** : ( 'a'..'z' | ('A'..'Z') | ('0'..'9') | '-' )\*;

Example [4.1](#page-57-0) illustrates valid name patterns. Note that {blueprintName} etc. de-

{portDir}\_{blueprintName}\_{keyword(Qualifier)}\_{componentName}\_{index}

58 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**fixedName** : **MyName**;

**kwClass** : **MyName**;

: **Separator** ;

**Separator** : '\_' ;

<span id="page-57-0"></span>notes a placeholder.

**Example 4.1**

**PathSeparator** : '/' ;

{blueprintName}\_{anyName}

{componentName}\_{ecucValue(item1)}

**separator**

**pathSeparator**

'capitalizedCallbackName' |

'keyword' '(' **kwClass** ')' |

'capitalizedMip' | 'codePeriode' | 'componentName' | 'componentTypeName' | 'componentPrototypeName' | 'ecucValue' '(' **ecucName** ')' |

h\_b\_{(a\_{index}\_b\_{componentName}\_{(x\_{ecucValue(hugo)})\*})\*}

**anyName** This represents a string which is valid [shortName](#page-228-0) according to [Identi-](#page-55-3)

**anyNamePart** This represents a string [a-zA-Z0-9\_]\* which is valid part of a [short-](#page-228-0)

**blueprintName** This represents the [shortName](#page-228-0) / shortLabel / symbol of the ap-

**capitalizedCallbackName** This represents the name of the callback function including

**capitalizedMip** This represents the capitalized module implementation prefix according to [SWS\_BSW\_00102]. All characters are converted to uppercase.

**codePeriode** This represents the period time value and unit. Units are: US micro seconds, MS milli seconds, S second. For example: 100US, 10MS, 1S.

**componentName** This represents the [shortName](#page-228-0) of the BSW module resp.

**componentTypeName** This represents the [shortName](#page-228-0) of the dedicated [SwCompo-](#page-236-0)

**componentPrototypeName** This represents the [shortName](#page-228-0) of the dedicated

**ecucValue [TPS\_STDT\_00040] Influence of ECUC** dThis indicates an influence of

59 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

the ECU configuration. This placeholder takes an argument which is intended as a keyword reflecting the kind of influence. More details shall be specified in the [blueprintCondition](#page-52-2) where the argument mentioned before can be taken for

ject. "Related" mainly could be both, aggregating or referencing.

ASW SwComponentType / ASW component prototype related to the derived ob-

<span id="page-58-1"></span>**[TPS\_STDT\_00036] Placeholder for Module / Component** dThe placeholder componentName in particular supports multiple derivation of a [PortProto](#page-74-0)[typeBlueprint](#page-74-0) in the context of different software component types resp. mod-

Hint: The place holder "anyNamePart" shall not be used at the beginning of a

The semantics of the placeholder is defined as follows:

[shortName](#page-228-0) pattern to avoid invalid [shortName](#page-228-0)s.

module prefix, but written in upper case.

[fier](#page-55-3)

[Name](#page-228-0).

plied blueprint

ules.c*[\(RS\\_STDT\\_00021\)](#page-14-8)*

<span id="page-58-0"></span>[SwComponentPrototype](#page-235-1).

reference.c*[\(RS\\_STDT\\_00002,](#page-13-7) [RS\\_STDT\\_00010\)](#page-13-15)*

**index** This represents a numerical index applicable for example to arrays.

[nentType](#page-236-0).

**initPolicy** This represents the initialization policy of variables according to [Section-](#page-234-1)

**keyword [TPS\_STDT\_00004] Abbreviated Name** dThis represents the [abbrName](#page-91-2) of

**Mip** This represents the module implementation prefix according to [SWS\_BSW\_-

**modeName** This represents the shortName of the mode e.g.

<span id="page-59-2"></span>**[TPS\_STDT\_00006] Applying Expression Pattern** dWhen deriving an element from a blueprint it is often the case that a particular pattern shall be used to determine the value and or the condition of the object. This use case is supported by the attribute

<span id="page-59-3"></span>**[TPS\_STDT\_00010] General Syntax for Expression Patterns** dThe expression pattern uses the syntax of the Formula Language as defined in [TPS\_GST\_00012].c*[\(RS\\_-](#page-14-6)*

<span id="page-59-6"></span>**[TPS\_STDT\_00092] Return values of the [BlueprintFormula](#page-193-1).ecuc query** dThe return values are defined in Table [4.15.](#page-59-5) In the case several [EcucContainerValue](#page-212-0)(s) or [EcucParameterValue](#page-217-0)(s) are asigned to the [EcucContainerDef](#page-212-1) / [EcucParam-](#page-216-0)

[EcucContainerDef](#page-212-1) Ecuc returns the value of the shortName of the [EcucCon-](#page-212-0)

[EcucBooleanParamDef](#page-211-1) Ecuc returns the assigned value of the [EcucNumerical-](#page-216-1)

[EcucIntegerParamDef](#page-214-0) Ecuc returns the assigned value of the [EcucNumerical-](#page-216-1)

60 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[tainerValue](#page-212-0)

[ParamValue](#page-216-1)

[ParamValue](#page-216-1)

**typeId** This represents an indicator based on the type of the object.

<span id="page-59-4"></span>**[TPS\_STDT\_00037] Port Direction** dThe placeholder portDir in particular supports the case that the same blueprint is used for P-Port as well as for an R-Port. The values represented by this placeholder is P for P-Port respectively R

*[STDT\\_00042\)](#page-15-3)*

<span id="page-59-0"></span>**4.4.2 Blueprint Formula**

*[STDT\\_00019\)](#page-14-6)*

Dcm\_{modeName}ModeEntry

for R-Port.c*[\(RS\\_STDT\\_00021\)](#page-14-8)*

[blueprintValue](#page-55-4).c*[\(RS\\_STDT\\_00019\)](#page-14-6)*

[eterDef](#page-216-0) the return value is undefined.c*()*

<span id="page-59-5"></span>**Return values Description**

**portDir** This represents the direction of a port.

00102].

[InitializationPolicyType](#page-234-1) where the dashes are replaced by underscores, e.g. NO\_INIT, CLEARED, POWER\_ON\_CLEARED, INIT, POWER\_ON\_INIT.

<span id="page-59-1"></span>a keyword acting as a name part of the short name. The eligible keywords can be classified (using the argument kwClass). This classification shall match with one of the [classification](#page-91-3) of the applied keyword.c*[\(RS\\_STDT\\_00005,](#page-13-16) [RS\\_-](#page-15-3)*

[EcucFloatParamDef](#page-214-1) Ecuc returns the assigned value of the [EcucNumerical-](#page-216-1)

[EcucEnumerationParamDef](#page-213-1) Ecuc returns the assigned value of the [EcucTextual-](#page-218-1)

[EcucAbstractStringParamDef](#page-211-2) Ecuc returns the assigned value of the [EcucTextual-](#page-218-1)

[EcucReferenceDef](#page-217-1) Ecuc returns the referenced container object qualified by the destination attribute. [EcucChoiceReferenceDef](#page-212-2) Ecuc returns the referenced container objects (list) qualified by the destination attributes. [EcucUriReferenceDef](#page-218-2) Ecuc returns the referenced container objects (list) qualified by the destinationUri attribute.

**Table 4.15: Return values of the [BlueprintFormula](#page-193-1).ecuc query**

<span id="page-60-0"></span>**[TPS\_STDT\_00021] Specialization of [BlueprintFormula](#page-193-1)** dThese specialization(s) express the extension of the Formula Language to provide formalized [blueprint-](#page-55-4)

• ecuc: queries to the values described for ECUC-DEFINITION-ELEMENT. Depending on the ECUC-DEFINITION-ELEMENT a value or a string or an object is

• syscString: indicates that the referenced system constant shall be evaluated as

• ->: Reference Operator; a -> b the value of object 'b' as specified in [TPS\_GST\_-

«atpMixedString» BlueprintFormula

**Figure 4.9: Blueprint Formula**

Listing [4.9](#page-61-2) illustrates valid expression patterns. Note that [blueprintValue](#page-55-4) denotes

61 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

SwSystemconstDependentFormula

EcucDefinitionElement + scope: EcucScopeEnum [0..1] «atpVariation»

+ lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

AtpDefinition Identifiable

• sysc: queries to the values assigned to SW-SYSTEMCONST

• <VERBATIM>: defines the ability to specify non formula parts

Paginateable

+verbatim 1 +ecuc 1

MultiLanguageVerbatim + allowBreak: NameToken [0..1] + float: FloatEnum [0..1] + helpEntry: String [0..1] + pgwide: PgwideEnum [0..1]

[Value](#page-55-4):

the result, see [TPS\_GST\_00094]

00094] which is pointed to by 'a'

c*[\(RS\\_STDT\\_00019\)](#page-14-6)*

a placeholder.

a string according to [TPS\_SWCT\_01431]

[ParamValue](#page-216-1)

[ParamValue](#page-218-1)

[ParamValue](#page-218-1)

**Listing 4.9: Use of Logical Expression**

**NvMCommon**/**NvMApiConfigClass</ECUC-REF>**== "NVM\_API\_CONFIG\_CLASS\_2")

**NvMCommon**/**NvMApiConfigClass</ECUC-REF>**== "NVM\_API\_CONFIG\_CLASS\_3")

**<L-5 L=**"EN" **xml:space=**"preserve"**>only permanent RAM block or explicit**

In listing [4.10](#page-61-3) the use of the Reference Operator is illustrated. The Reference Operator

**Listing 4.10: Use of Reference Operator**

(**<ECUC-REF DEST=**"ECUC-REFERENCE-DEF"**>**/**AUTOSAR**/**EcucDefs**/**Dcm**/**DcmConfigSet**/ **DcmDsp**/**DcmDspData**/**DcmDspDataInfoRef</ECUC-REF>**-&**gt**;**<ECUC-REF DEST=**" ECUC-BOOLEAN-PARAM-DEF"**>**/**AUTOSAR**/**EcucDefs**/**Dcm**/**DcmConfigSet**/**DcmDsp**/

<span id="page-61-1"></span>**[TPS\_STDT\_00025] Deriving VSMD from STMD Uses its own Mechanism** dBasically the Standard Module Definitions (STMD) specified by AUTOSAR according to [\[10\]](#page-8-9) could also be considered as blueprints. On the other hand, the relationship between vendor specific module definitions (VSMD) is a very strict one and was there before the general concept of Blueprints was introduced. Therefore for sake of com-

Nevertheless for company specific applications there is some support for ECU config-

62 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

(**<ECUC-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/**AUTOSAR**/**EcucDefs**/**Dcm**/ **DcmConfigSet**/**DcmDsp**/**DcmDspData**/**DcmDspDataUsePort</ECUC-REF>** ==

**DcmDspDataInfo**/**DcmDspDataFixedLength</ECUC-REF>** == **false**)

(**<ECUC-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/**AUTOSAR**/**EcucDefs**/**NvM**/

(**<ECUC-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/**AUTOSAR**/**EcucDefs**/**NvM**/

<span id="page-61-2"></span>**<FORMAL-BLUEPRINT-CONDITION>**

**</FORMAL-BLUEPRINT-CONDITION>**

**<FORMAL-BLUEPRINT-CONDITION>**

**</FORMAL-BLUEPRINT-CONDITION>**

<span id="page-61-3"></span>is inserted as a XML entity.

**synchronization is used</L-5>**

**USE\_DATA\_SYNCH\_CLIENT\_SERVER**) &**amp**;&**amp**;

<span id="page-61-0"></span>**4.5 Ecu Configuration Parameters and Blueprints**

patibility this relationship is still maintained using [refinedModuleDef](#page-215-1).

See chapter [5.13](#page-69-2) resp. chapter [5.14](#page-69-3) for more details.

uration in Standardization Template.c*[\(RS\\_STDT\\_00022,](#page-14-9) [RS\\_STDT\\_00010\)](#page-13-15)*

||

**<VERBATIM>**

**</VERBATIM>**

<span id="page-62-0"></span>**5 Blueprintables defined in AUTOSAR Meta Model**

are supported.

<span id="page-62-1"></span>**5.1 Blueprinting AccessControl**

<span id="page-62-2"></span>**5.2 Blueprinting AliasNameSet**

<span id="page-62-3"></span>**5.3 Blueprinting ApplicationDataType**

blueprinted.c*[\(RS\\_STDT\\_00023\)](#page-14-11)*

<span id="page-62-4"></span>**5.4 Blueprinting ARPackage**

[\[7\]](#page-8-6).c*[\(RS\\_STDT\\_00013,](#page-13-10) [RS\\_STDT\\_00030\)](#page-14-14)*

or blueprint- API elements, in particular

<span id="page-62-5"></span>**5.5 Blueprinting BswModuleDescription**

[uleDescription](#page-198-0) can be blueprinted.c*[\(RS\\_STDT\\_00001\)](#page-13-3)*

• [BswModuleDescription](#page-198-0).[implementedEntry](#page-198-1)

The following sub chapters specify the particular model elements for which blueprints

<span id="page-62-10"></span>**[TPS\_STDT\_00062] Blueprinting Elements of AccessControl** d[AclObjectSet](#page-189-0), [AclOperation](#page-190-0), [AclPermission](#page-190-1), [AclRole](#page-191-0) can be blueprinted.c*[\(RS\\_STDT\\_00032\)](#page-14-10)*

<span id="page-62-8"></span>**[TPS\_STDT\_00011] Blueprinting [AliasNameSet](#page-191-1)** d[AliasNameSet](#page-191-1) can be

<span id="page-62-9"></span>**[TPS\_STDT\_00023] Blueprinting [ApplicationDataType](#page-191-2)** d[Application-](#page-191-2)

<span id="page-62-7"></span>**[TPS\_STDT\_00013] Blueprinting [ARPackage](#page-188-1)** d[ARPackage](#page-188-1) can be blueprinted. Main use case is to support predefined package structures, e.g. those specified in

<span id="page-62-6"></span>**[TPS\_STDT\_00027] Blueprinting [BswModuleDescription](#page-198-0)** d[BswMod-](#page-198-0)

Blueprints for [BswModuleDescription](#page-198-0) are used in particular to describe dependencies to other modules. Note that in this case all references to other modules and module entries are targeting blueprints of the intended module. These references need to be replaced when deriving objects from the blueprint of [BswModuleDescription](#page-198-0).

A blueprint of [BswModuleDescription](#page-198-0) shall specify the references to the standard-

63 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[DataType](#page-191-2) can be blueprinted.c*[\(RS\\_STDT\\_00028,](#page-14-12) [RS\\_STDT\\_00029\)](#page-14-13)*

• [BswModuleDescription](#page-198-0).[expectedEntry](#page-198-2)

[malBlueprintGenerator](#page-52-3) as illustrated in Figure [5.1.](#page-63-4)

tion. Exceptions might exist in vendor internal applications.c*()*

<span id="page-63-1"></span>**5.7 Blueprinting BswEntryRelationshipSet**

blueprinted.c*[\(RS\\_STDT\\_00002,](#page-13-7) [RS\\_STDT\\_00018,](#page-13-13) [RS\\_STDT\\_00029\)](#page-14-13)*

<span id="page-63-0"></span>**5.6 Blueprinting BswModuleEntry**

(see also [\[TPS\\_STDT\\_00049\]](#page-65-2)).

*[STDT\\_00029\)](#page-14-13)*

of these references.

Nevertheless, it is allowed that derived [BswModuleDescription](#page-198-0) adds further ones

Furthermore, optional elements like callbacks often come in 0..\* multiplicity. In this case, the blueprint should specify one callback reference (to one blueprint BswModuleEntry) and express the open multiplicity in its [namePattern](#page-56-1) respectively in the [VariationPoint](#page-52-1).[blueprintCondition](#page-52-2) or [VariationPoint](#page-52-1).[for-](#page-52-3)

<span id="page-63-4"></span>**Figure 5.1: Multiply derived Objects**

<span id="page-63-5"></span>**[constr\_2563] [BswModuleDescription](#page-198-0) blueprints should not have a [BswInter](#page-194-3)[nalBehavior](#page-194-3)** dA [BswModuleDescription](#page-198-0) blueprint should not have a [BswInter](#page-194-3)[nalBehavior](#page-194-3) since this is a matter of implementation and not subject to standardiza-

<span id="page-63-2"></span>**[TPS\_STDT\_00014] Blueprinting [BswModuleEntry](#page-200-0)** d[BswModuleEntry](#page-200-0) can be

The meta-class [BswModuleEntry](#page-200-0) and its composites ([SwServiceArg](#page-236-1)) contain optional as well as mandatory elements which are never or only sometimes standardized, e.g. executionContext, swServiceImplPolicy, parts of SwServiceArg.swDataDefProps. Nevertheless Standardization Template does not explicitly specify constraint which attributes shall, may or shall not be defined in the blueprint

<span id="page-63-3"></span>**[TPS\_STDT\_00090] Blueprinting [BswEntryRelationshipSet](#page-64-1)** d[BswEntryRe](#page-64-1)[lationshipSet](#page-64-1) can be blueprinted.c*[\(RS\\_STDT\\_00002,](#page-13-7) [RS\\_STDT\\_00018,](#page-13-13) [RS\\_-](#page-14-13)*

64 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

> ARElement AtpBlueprint AtpBlueprintable

BswModuleEntry

+from 1 +to 1

BswEntryRelationship + bswEntryRelationshipType: BswEntryRelationshipEnum

+ bswEntryKind: BswEntryKindEnum [0..1]

+ executionContext: BswExecutionContext + functionPrototypeEmitter: NameToken [0..1]

+ swServiceImplPolicy: SwServiceImplPolicyEnum

+ callType: BswCallType

+ isReentrant: Boolean + isSynchronous: Boolean + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

<span id="page-64-0"></span>**[TPS\_STDT\_00091] Blueprinting [BswEntryRelationshipSet](#page-64-1)** dThe [BswEn](#page-64-1)[tryRelationshipSet](#page-64-1) describes a collection of [BswEntryRelationship](#page-64-2)s. A [BswEntryRelationship](#page-64-2) describes a relationship between two [BswModuleEntry](#page-200-0)s and the type of relationship. This is typically used to express that a concrete [BswModuleEntry](#page-200-0) is derived from an abstract [BswModuleEntry](#page-200-0). In this case the [bswEntryRelationshipType](#page-64-3) is set to [derivedFrom](#page-65-5), the [BswEntryRelation](#page-64-2)[ship](#page-64-2).[from](#page-65-6) references the abstract [BswModuleEntry](#page-200-0) and the [BswEntryRela](#page-64-2)[tionship](#page-64-2).[to](#page-65-7) references the concrete [BswModuleEntry](#page-200-0).c*[\(RS\\_STDT\\_00002,](#page-13-7) [RS\\_-](#page-13-13)*

*[STDT\\_00018\)](#page-13-13)*

bswEntry Relationship

<span id="page-64-3"></span>bswEntry Relationship Type

ARElement AtpBlueprint AtpBlueprintable BswEntryRelationshipSet

*Class* **BswEntryRelationshipSet**

*Class* **BswEntryRelationship**

[Enum](#page-65-8)

*Base ARObject*

«enumeration» BswEntryKindEnum

**Tags:**atp.recommendedPackage=BswEntryRelationshipSets

*Note* Describes a relationship between two BswModuleEntrys and the type of relationship.

«enumeration» BswEntryRelationshipEnum derivedFrom

+bswEntryRelationship

1..\*

<span id="page-64-1"></span>**Figure 5.2: BswEntryRelationshipSet**

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

<span id="page-64-2"></span>**Table 5.1: BswEntryRelationshipSet**

5

65 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[BswEntryRelationship](#page-64-2) 1..\* aggr Relationship between two BswModuleEntrys.

1 attr Denotes the type of the relationship.

**Tags:**xml.sequenceOffset=5

 abstract concrete

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces *Note* Describes a set of relationships between two BswModuleEntrys.

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

[BswEntryRelationship](#page-65-8)

Entry. Please notice that in this case the bswEntry RelationshipType shall be set to drivedFrom.

4

<span id="page-65-6"></span>from [BswModuleEntry](#page-200-0) 1 ref Type of relationship that refers to the abstract BswModule

<span id="page-65-8"></span>**Table 5.2: BswEntryRelationship**

ModuleEntry

<span id="page-65-7"></span>to [BswModuleEntry](#page-200-0) 1 ref Type of relationship that refers to the concrete Bsw

derivedFrom Describes that the BswModuleEntry referenced as "to" needs to have the same signature as the

**Table 5.3: BswEntryRelationshipEnum**

<span id="page-65-4"></span>**[TPS\_STDT\_00063] Blueprinting [BuildActionManifest](#page-202-1)** d[BuildActionMani](#page-202-1)[fest](#page-202-1) can be blueprinted. [\[TPS\\_STDT\\_00065\]](#page-50-0) applies such that blueprints of [Buil](#page-202-2)[dAction](#page-202-2) and [BuildActionEnvironment](#page-202-0)s are aggregated in a blueprint of [Buil-](#page-202-1)

<span id="page-65-3"></span>**[TPS\_STDT\_00015] Blueprinting [CompuMethod](#page-205-0)** d[CompuMethod](#page-205-0) can be

Sometimes it is required to extend a standardized enumeration with vendor specific

For example [SWS\_RamTst\_00192] states: If vendor specific algorithms were defined the enumeration fields of RamTst\_AlgorithmType should be extended accordingly.

<span id="page-65-2"></span>**[TPS\_STDT\_00049] Blueprinting Enumerators** dExtensions of enumerator values shall be expressed in the blueprint of the related [CompuMethod](#page-205-0) by the [Variation-](#page-52-1)

66 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[Point](#page-52-1) at [CompuScale](#page-205-1).c*[\(RS\\_STDT\\_00002,](#page-13-7) [RS\\_STDT\\_00029\)](#page-14-13)*

*Class* **BswEntryRelationship**

*Enumeration* **BswEntryRelationshipEnum**

*Literal Description*

*Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:**atp.EnumerationLiteralIndex=0

<span id="page-65-0"></span>**5.8 Blueprinting BuildActionManifest**

[dActionManifest](#page-202-1).c*[\(RS\\_STDT\\_00033\)](#page-14-5)*

<span id="page-65-1"></span>**5.9 Blueprinting CompuMethod**

blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-14-13)*

elements.

<span id="page-65-5"></span>"abstract" BswModuleEntry referenced as "from".

> -

 

!#\$!!

--- 

-

 -

 !"-

%&'(\$&

CompuScale + mask: PositiveInteger [0..1] + shortLabel: Identifier [0..1] + symbol: CIdentifier [0..1] «atpVariation» + lowerLimit: Limit [0..1] + upperLimit: Limit [0..1]

ARElement

AtpBlueprint AtpBlueprintable Identifiable

«atpVariation» +compuScale 0..\* {ordered}

Compu

CompuContent

+compuContent 0..1

CompuScales

ARElement AtpBlueprint AtpBlueprintable

+compuPhysToInternal

+compuInternalToPhys

0..1

0..1

**Figure 5.3: A [CompuMethod](#page-205-0) and its attributes define data semantics**

<span id="page-66-1"></span>**[TPS\_STDT\_00071] Blueprinting [ConsistencyNeeds](#page-207-0)** d[ConsistencyNeeds](#page-207-0) can be blueprinted. But as it is not derived from [ARElement](#page-188-2), all such blueprints are aggregated by [ConsistencyNeedsBlueprintSet](#page-207-1). This allows to apply

ConsistencyNeedsBlueprintSet

«atpVariation»

+consistencyNeeds 0..\*

ConsistencyNeeds

**Figure 5.4: Blueprinting [ConsistencyNeeds](#page-207-0)**

67 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

ARElement

ARElement

<span id="page-66-0"></span>**5.10 Blueprinting ConsistencyNeeds**

[\[TPS\\_STDT\\_00072\]](#page-38-1).c*[\(RS\\_STDT\\_00034\)](#page-14-15)*

CompuMethod + displayFormat: DisplayFormatString [0..1]

Unit

+unit 0..1

PhysicalDimension + currentExp: Numerical [0..1] + lengthExp: Numerical [0..1] + luminousIntensityExp: Numerical [0..1] + massExp: Numerical [0..1] + molarAmountExp: Numerical [0..1] + temperatureExp: Numerical [0..1] + timeExp: Numerical [0..1]

+ factorSiToUnit: Float [0..1] + offsetSiToUnit: Float [0..1]

+physicalDimension 0..1

> AtpBlueprint AtpBlueprintable Identifiable

«atpVariation,atpSplitable»

AtpStructureElement Identifiable

+dpgDoesNotRequireCoherency 0..\*

AutosarDataPrototype

DataInterface NvDataInterface

DataPrototypeGroup

VariableDataPrototype

+implicitDataAccess 0..\*

+dataElement 0..\* +nvData 0..\*

«instanceRef»

DataInterface SenderReceiverInterface

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

«atpVariation,atpSplitable»

--- 

-

 -

 -

«atpVariation,atpSplitable»

+regRequiresStability 0..\*

«instanceRef»

+runnableEntityGroup 0..\*

information.c*[\(RS\\_STDT\\_00034\)](#page-14-15)*

**[sistencyNeeds](#page-207-0)** d

[ConsistencyNeeds](#page-207-0).c*[\(RS\\_STDT\\_00034\)](#page-14-15)*

 -

RunnableEntityGroup

«instanceRef» +runnableEntity 0..\*

+regDoesNotRequireStability 0..\*

RunnableEntity + canBeInvokedConcurrently: Boolean [0..1]

+ symbol: CIdentifier [0..1]

consistency is not required for unrelated DataPrototypes.

AtpStructureElement Identifiable

«atpVariation,atpSplitable»

AtpStructureElement ExecutableEntity ConsistencyNeeds

 -

+dpgRequiresCoherency 0..\*

«atpVariation,atpSplitable»

--- 

+consistencyNeeds 0..\*

-

«instanceRef»

**Figure 5.5: [ConsistencyNeeds](#page-207-0)**

<span id="page-67-0"></span>**[TPS\_STDT\_00073] Early definition of ConsistencyNeeds** dGrouping of Data shall be possible before the [RunnableEntity](#page-229-0)s with all the details (data access points) are known. In a top down approach the grouping of DataPrototypes can already be used to design the system in a way that consistency properties are guaranteed and that

Therefore the [DataPrototypeGroup](#page-208-1) in a [ConsistencyNeeds](#page-207-0) (Blueprint) can reference [VariableDataPrototype](#page-242-2)s of [PortInterface](#page-226-0)s without any further context

<span id="page-67-1"></span>**[TPS\_STDT\_00074] Categorization of Blueprints of [ConsistencyNeeds](#page-207-0)** dSince a [ConsistencyNeeds](#page-207-0)(Blueprint) can be designed before the software component is known in all details it is required to denote the purpose of the [DataPrototypeGroup](#page-208-1) and the [RunnableEntityGroup](#page-232-0) of a [ConsistencyNeeds](#page-207-0)(Blueprint). Therefore a set of [category](#page-220-1) values is predefined which supports the "abstract" blueprinting of

<span id="page-67-2"></span>**[TPS\_STDT\_00075] Categories for [DataPrototypeGroup](#page-208-1) in a Blueprint of [Con-](#page-207-0)**

68 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+dataPrototypeGroup 0..\*

**ALL\_PROVIDE\_DATA\_OF\_COMPONENT** [DataPrototypeGroup](#page-208-1) of the [Consisten-](#page-207-0)

**ALL\_REQUIRE\_DATA\_OF\_COMPONENT** [DataPrototypeGroup](#page-208-1) of the [Consisten-](#page-207-0)

**ALL\_PROVIDE\_DATA\_OF\_RUNNABLE\_GROUP** [DataPrototypeGroup](#page-208-1) of the [Con](#page-207-0)[sistencyNeeds](#page-207-0) shall contain all [VariableDataPrototype](#page-242-2)s where any [RunnableEntity](#page-229-0) in the attached RunnableEntityGroup has a implicit write ac-

**ALL\_REQUIRE\_DATA\_OF\_RUNNABLE\_GROUP** [DataPrototypeGroup](#page-208-1) of the [Con](#page-207-0)[sistencyNeeds](#page-207-0) shall contain all [VariableDataPrototype](#page-242-2)s where any [RunnableEntity](#page-229-0) in the attached RunnableEntityGroup has a implicit read ac-

**ALL\_PROVIDE\_AND\_REQUIRE\_PORTS\_OF\_RUNNABLE\_GROUP** [DataPrototype-](#page-208-1)

**EXPLICIT\_DATA\_PROTOTYPE\_GROUP** [DataPrototypeGroup](#page-208-1) of the [Consisten-](#page-207-0)

<span id="page-68-0"></span>**[TPS\_STDT\_00076] Categories for [RunnableEntityGroup](#page-232-0) in a Blueprint of [Con-](#page-207-0)**

**ALL\_RUNNABLES\_OF\_COMPONENT** [RunnableEntityGroup](#page-232-0) of the [Consisten](#page-207-0)[cyNeeds](#page-207-0) shall contain all [RunnableEntity](#page-229-0)s of the software component.

**ALL\_RUNNABLES\_READING\_FROM\_DATA\_PROTOTYPE\_GROUP** [RunnableEntity-](#page-232-0)

**ALL\_RUNNABLES\_WRITING\_TO\_OR\_READING\_FROM\_DATA\_PROTOTYPE\_GROUP**

69 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[Group](#page-232-0) of the [ConsistencyNeeds](#page-207-0) shall contain all [RunnableEntity](#page-229-0)s with a implicit write access to any of the [VariableDataPrototype](#page-242-2)s in the attached

[Group](#page-232-0) of the [ConsistencyNeeds](#page-207-0) shall contain all [RunnableEntity](#page-229-0)s with a implicit read access to any of the [VariableDataPrototype](#page-242-2)s in the attached

RunnableEntityGroup of the ConsistencyNeed shall contain all [RunnableEn-](#page-229-0)

**ALL\_RUNNABLES\_WRITING\_TO\_DATA\_PROTOTYP\_GROUP** [RunnableEntity-](#page-232-0)

[Group](#page-208-1) of the [ConsistencyNeeds](#page-207-0) shall contain all [VariableDataProto](#page-242-2)[type](#page-242-2)s where any [RunnableEntity](#page-229-0) in the attached RunnableEntityGroup has

[cyNeeds](#page-207-0) shall contain [VariableDataPrototype](#page-242-2)s according functional re-

**ALL\_PROVIDE\_AND\_REQUIRE\_DATA\_OF\_COMPONENT** [DataPrototypeGroup](#page-208-1)

instantiated in provide and require ports of the software component.

ports of the software component.

ports of the software component.

a implicit write or read access to it.

cess to it.

cess to it.

quirements

c*[\(RS\\_STDT\\_00034\)](#page-14-15)*

**[sistencyNeeds](#page-207-0)** d

[DataPrototypeGroup](#page-208-1).

[DataPrototypeGroup](#page-208-1).

[cyNeeds](#page-207-0) shall contain all [VariableDataPrototype](#page-242-2)s instantiated in provide

[cyNeeds](#page-207-0) shall contain all [VariableDataPrototype](#page-242-2)s instantiated in require

of the [ConsistencyNeeds](#page-207-0) shall contain all [VariableDataPrototype](#page-242-2)s

[tity](#page-229-0)s with a implicit write or read access to any of the [VariableDataProto-](#page-242-2)

[tencyNeeds](#page-207-0) shall contain [RunnableEntity](#page-229-0)s according functional require-

**EXPLICIT\_RUNNABLE\_ENTITY\_GROUP** [RunnableEntityGroup](#page-232-0) of the [Consis-](#page-207-0)

<span id="page-69-5"></span>**[TPS\_STDT\_00016] Blueprinting [DataConstr](#page-208-0)** d[DataConstr](#page-208-0) can be blueprinted.c

<span id="page-69-6"></span>**[TPS\_STDT\_00017] Blueprinting [DataTypeMappingSet](#page-209-0)** d[DataTypeMappingSet](#page-209-0)

<span id="page-69-7"></span>**[TPS\_STDT\_00018] Blueprinting [EcucDefinitionCollection](#page-213-0)** d[EcucDefini-](#page-213-0)

<span id="page-69-8"></span>**[TPS\_STDT\_00019] Blueprinting [EcucModuleDef](#page-215-0)** d[EcucModuleDef](#page-215-0) can be

<span id="page-69-9"></span>**[TPS\_STDT\_00035] Blueprinting [FlatMap](#page-218-0)** d[FlatMap](#page-218-0) can be blueprinted.c*[\(RS\\_-](#page-14-13)*

70 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Note that this is intended for company internal use. Please refer to chapter [4.5.](#page-61-0)

[type](#page-242-2)s in the attached [DataPrototypeGroup](#page-208-1).

ments

c*[\(RS\\_STDT\\_00034\)](#page-14-15)*

*[\(RS\\_STDT\\_00029\)](#page-14-13)*

<span id="page-69-0"></span>**5.11 Blueprinting DataConstr**

can be blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-14-13)*

<span id="page-69-3"></span>**5.14 Blueprinting EcucModuleDef**

Usecase for blueprints of [FlatMap](#page-218-0) is given in [\[11\]](#page-8-10).

blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-14-13)*

<span id="page-69-4"></span>**5.15 Blueprinting FlatMap**

*[STDT\\_00029\)](#page-14-13)*

<span id="page-69-1"></span>**5.12 Blueprinting DataTypeMappingSet**

<span id="page-69-2"></span>**5.13 Blueprinting EcucDefinitionCollection**

[tionCollection](#page-213-0) can be blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-14-13)*

<span id="page-70-0"></span>**5.16 Blueprinting ImplementationDataType**

[tionDataType](#page-220-3) can be blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-14-13)*

<span id="page-70-1"></span>**5.17 Blueprinting KeywordSet**

provide additional [classification](#page-91-3).

<span id="page-70-3"></span>**5.19 Blueprinting ModeDeclarationGroup**

[tionGroup](#page-223-1) can be blueprinted.c*[\(RS\\_STDT\\_00024\)](#page-14-17)*

<span id="page-70-4"></span>**5.20 Blueprinting PortPrototype**

The following derivation rules apply:

c*[\(RS\\_STDT\\_00035\)](#page-14-16)*

**cleStates**

<span id="page-70-7"></span>**[TPS\_STDT\_00020] Blueprinting [ImplementationDataType](#page-220-3)** d[Implementa-](#page-220-3)

<span id="page-70-8"></span>**[TPS\_STDT\_00077] Blueprinting [KeywordSet](#page-90-1)** d[KeywordSet](#page-90-1) can be blueprinted.

• [\[TPS\\_STDT\\_00085\]](#page-48-0) applies except that [longName](#page-224-0) of [Keyword](#page-91-1) shall not be

• The [classification](#page-91-3) of a [Keyword](#page-91-1) shall not be changed but it is allowed to

<span id="page-70-2"></span>**5.18 Blueprinting LifeCycleStateDefinitionGroups and LifeCy-**

<span id="page-70-6"></span>**[TPS\_STDT\_00043] Blueprinting [LifeCycleStateDefinitionGroup](#page-222-3)** d[Life-](#page-222-3)[CycleStateDefinitionGroup](#page-222-3) and [LifeCycleState](#page-222-0) can be blueprinted. [\[TPS\\_STDT\\_00065\]](#page-50-0) applies such that blueprints of [LifeCycleState](#page-222-0) are aggregated

<span id="page-70-5"></span>**[TPS\_STDT\_00031] Blueprinting [ModeDeclarationGroup](#page-223-1)** d[ModeDeclara-](#page-223-1)

One of the major activities of the AUTOSAR initiative is the standardization of application interfaces. That is, in terms of the AUTOSAR meta-model the standardization

71 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

mainly applies to the definition of [PortPrototype](#page-227-0)s for specific purposes.

in a blueprint of [LifeCycleStateDefinitionGroup](#page-222-3).c*[\(RS\\_STDT\\_00025\)](#page-14-3)*

changed, but it is allowed to add representations in further languages.

• No keywords may be removed from or added to the [KeywordSet](#page-90-1)

• The [shortName](#page-228-0) of [Keyword](#page-91-1) shall not be changed or extended

• The [abbrName](#page-91-2) shall not be changed or extended(AbbrName)

Due to the structure of the AUTOSAR meta-model it is not possible to merely express a standardized [PortPrototype](#page-227-0) because for good reasons the latter does not exist

Therefore, in the past the standardization of "application interfaces" involuntarily also involved the creation of [SwComponentType](#page-236-0)s. This unnecessary complexity can be

<span id="page-71-0"></span>**[TPS\_STDT\_00007] Blueprinting [PortPrototype](#page-227-0)** d[PortPrototype](#page-227-0) can be blueprinted by the specific meta class [PortPrototypeBlueprint](#page-74-0).c*[\(RS\\_STDT\\_-](#page-13-11)*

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

72 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

on its own but is always owned by a [SwComponentType](#page-236-0).

overcome by the usage of a [PortPrototypeBlueprint](#page-74-0).

Identifiable

AtpBlueprint

«atpAbstract,atpUriDef»

+/atpBlueprint 1

{redefines atpBlueprint}

+blueprint 1

*[00003\)](#page-13-11)*

is

ARElement AtpBlueprint AtpBlueprintable AtpType

ValueSpecification + shortLabel: Identifier [0..1]

PortInterface

PortPrototypeBlueprintInitValue

+ isService: Boolean [0..1] + serviceKind: ServiceProviderEnum [0..1]

DataPrototype

+dataPrototype 1 +value 1

AutosarDataPrototype

PPortComSpec

RPortComSpec

**Figure 5.7: Blueprinting Port Prototype**

• It is an [ARElement](#page-188-2) and does therefore not require any element other than an [ARPackage](#page-188-1) as context. It is therefore not necessary to involve "auxiliary" model elements into the definition of a standardized "application interface" for the mere

• It acts as a "blueprint" for the creation of [PortPrototype](#page-227-0)s. That is, probably supported by the used authoring tool, the user picks a specific [PortProto](#page-74-0)[typeBlueprint](#page-74-0) and creates a [PortPrototype](#page-227-0) out of it. The structure of the created [PortPrototype](#page-227-0) is indistinguishable from a [PortPrototype](#page-227-0) created without taking a [PortPrototypeBlueprint](#page-74-0) as a blueprint. An [PortProto](#page-74-0)[typeBlueprint](#page-74-0) can be taken as the blueprint for as many [PortPrototype](#page-227-0)s

• It is possible to define additional attributes that are taken over to the created [PortPrototype](#page-227-0). For example, in some cases the definition of an initial value[1](#page-72-0)

• It has a reference to the corresponding [PortInterface](#page-226-0). If the referenced [PortInterface](#page-226-0) is not a blueprint, it can directly be taken over by the [Port-](#page-227-0)[Prototype](#page-227-0) created out of the [PortPrototypeBlueprint](#page-74-0) such that the new [PortPrototype](#page-227-0) references the [PortInterface](#page-226-0). If the referenced [PortIn-](#page-226-0)

<span id="page-72-0"></span><sup>1</sup>AUTOSAR does not standardize init values for application interfaces, but it is supported for vendor

73 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

part of the definition of a standardized "application interface". Therefore, [Port-](#page-74-0)[PrototypeBlueprint](#page-74-0) also supports the definition of an [initValue](#page-74-1), which

+requiredComSpec

A [PortPrototypeBlueprint](#page-74-0) has the following characteristics:

purpose of conforming to the AUTOSAR meta-model.

needs to be moved to the appropriate ComSpecs.

as required.

internal use.

+providedComSpec

+initValue 0..\*

+interface 1

0..\*

0..\*

ARElement AtpBlueprint AtpStructureElement PortPrototypeBlueprint

[terface](#page-226-0) is a blueprint, it is necessary to derive a [PortInterface](#page-226-0) and refer-

• It does not make any assumptions whether the [PortPrototype](#page-227-0) created out of

• It can basically be used for all kinds of [PortInterface](#page-226-0)s, i.e. it is not constrained to e.g. [SenderReceiverInterface](#page-234-2)s although this kind of [PortIn](#page-226-0)[terface](#page-226-0) will most likely get a significant share of the usage of [PortProto-](#page-74-0)

• It can only be used for the standardization of "application interfaces". A [Port-](#page-74-0)[PrototypeBlueprint](#page-74-0) does not play any role in the formal description of any [SwComponentType](#page-236-0) or related model artifacts (see also [\[TPS\\_STDT\\_00044\]](#page-53-0)).

<span id="page-73-0"></span>**[TPS\_STDT\_00061] [PortPrototypeBlueprint](#page-74-0) can own both [RPortComSpec](#page-228-3)s and [PPortComSpec](#page-225-1)s** d[PortPrototypeBlueprint](#page-74-0) can own both [RPortComSpec](#page-228-3)s and [PPortComSpec](#page-225-1)s at the same time. The different ComSpecs are applicable for the derived [PPortPrototype](#page-225-0)s, [RPortPrototype](#page-228-2)s and [PRPortPrototype](#page-225-2)s according the given communication direction. The [constr\_1043] (PortInterface vs. ComSpec) in Software Component Template ([\[1\]](#page-8-0)) is also applicable in this context.c*[\(RS\\_STDT\\_-](#page-13-11)*

<span id="page-73-1"></span>**[TPS\_STDT\_00082] Multiple existence of initValue in the context of a [PortPro](#page-74-0)[totypeBlueprint](#page-74-0)** dIf an initValue exists on the [NonqueuedReceiverComSpec](#page-224-1) or at the [NonqueuedSenderComSpec](#page-225-3) the [initValue](#page-225-4)s at [PortPrototypeBlueprint](#page-74-0)

In this context [TPS\_SWCT\_01219] needs also be respected for a valid blueprint.

**Listing 5.1: PortPrototypeBlueprint with ProvidedComSpecs**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>ALgtOnDoorAtFrntLe</SHORT-NAME>**

**<L-4 L=**"EN"**>Acceleration Longitudinal on Door at Front Left</L-4>**

**<L-2 L=**"EN"**>Longitudinal high**-**g acceleration measured in front left**

**<INTERFACE-REF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/**AUTOSAR**/**AISpecification** /**PortInterfaces\_Blueprint**/**AExtForOccptPedSfty1</INTERFACE-REF>**

> **<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/**AUTOSAR**/**Platform**/ **BaseTypes\_Blueprint**/**uint8</BASE-TYPE-REF>**

74 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/**AUTOSAR**/**Example**/

**CompuMethods\_Blueprint**/**AccelerationOnBus</COMPU-METHOD-REF**

**door of vehicle** (**locking in driving direction**)**</L-2>**

it will be a [PPortPrototype](#page-225-0) or an [RPortPrototype](#page-228-2).

ence this in the [PortPrototype](#page-227-0).

[typeBlueprint](#page-74-0)

shall be ignored.c*[\(RS\\_STDT\\_00003\)](#page-13-11)*

**<PORT-PROTOTYPE-BLUEPRINT>**

**<PROVIDED-COM-SPECS>**

**<NONQUEUED-SENDER-COM-SPEC> <NETWORK-REPRESENTATION>**

**>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

*[00003\)](#page-13-11)*

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<APPLICATION-VALUE-SPECIFICATION> <CATEGORY>VALUE</CATEGORY>**

**</APPLICATION-VALUE-SPECIFICATION>**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Port

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Collectable Element*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

interface [PortInterface](#page-226-0) 1 ref This is the interface for which the blueprint is defined. It

<span id="page-74-2"></span>**Table 5.4: PortPrototypeBlueprint**

*Note* This meta-class represents the ability to express init values in PortPrototypeBlueprints. These init values act as a kind of blueprint from which for example proper ComSpecs can be derived.

dataPrototype AutosarDataPrototype 1 ref This is the data prototype for which the init value applies

5

75 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Port

**Tags:**atp.recommendedPackage=PortPrototypeBlueprints

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by referring to a particular

PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized Port

[PPortComSpec](#page-225-1) \* aggr Provided communication attributes per interface element

interface element.

[RPortComSpec](#page-228-3) \* aggr Required communication attributes, one for each

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

(data element or operation).

**Tags:**xml.sequenceOffset=30

may be a blueprint itself or a standardized PortInterface

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</NETWORK-REPRESENTATION>**

**<SW-VALUE-CONT> <SW-VALUES-PHYS> <V>**42**</V> </SW-VALUES-PHYS> </SW-VALUE-CONT>**

**</NONQUEUED-SENDER-COM-SPEC>**

<span id="page-74-0"></span>ProtoypeBlueprint

*Attribute Type Mult. Kind Note*

Interfaces.

*Class* **PortPrototypeBlueprintInitValue**

ProtoypeBlueprint

*Attribute Type Mult. Kind Note*

<span id="page-74-1"></span>initValue [PortPrototypeBlueprint](#page-74-2) [InitValue](#page-74-2)

providedCom Spec

requiredCom Spec

*Base ARObject*

**<INIT-VALUE>**

**</INIT-VALUE>**

**</PROVIDED-COM-SPECS> </PORT-PROTOTYPE-BLUEPRINT>**

*Class* **PortPrototypeBlueprint**

4

**Table 5.5: PortPrototypeBlueprintInitValue**

As an AUTOSAR model taken for downstream model handling (e.g. generation of an RTE) requires the usage of complete [PortInterface](#page-226-0)s it is necessary to derive an "actual" [PortInterface](#page-226-0) out of a blueprinted [PortInterface](#page-226-0) defined in the stan-

<span id="page-75-0"></span>**[TPS\_STDT\_00008] Compatibility of [PortPrototype](#page-227-0) with Blueprint** d[\[con](#page-75-1)[str\\_2526\]](#page-75-1), [\[constr\\_2527\]](#page-75-2), [\[constr\\_2528\]](#page-75-3) and [\[constr\\_2529\]](#page-75-4) apply for the compatibility

<span id="page-75-1"></span>**[constr\_2526] [PortInterface](#page-226-0) need to be compatible to the blueprints** d[Port-](#page-226-0)[Interface](#page-226-0) shall be compatible to their respective blueprints according to the compat-

<span id="page-75-2"></span>**[constr\_2527] Blueprints shall live in package of a proper category** dAs explained in detail in the [\[7\]](#page-8-6), model artifacts (in this case [PortPrototypeBlueprint](#page-74-0) and incompletely specified [PortInterface](#page-226-0)s) created for the purpose of becoming

<span id="page-75-3"></span>**[constr\_2528] [PortPrototype](#page-227-0)s shall not refer to blueprints of a [PortInter](#page-226-0)[face](#page-226-0)** dA port [PortPrototype](#page-227-0) shall not reference a [PortInterface](#page-226-0) which lives in

<span id="page-75-4"></span>**[constr\_2529] [PortPrototypeBlueprint](#page-74-0)s and derived [PortPrototype](#page-227-0)s shall reference proper [PortInterface](#page-226-0)s** dA [PortPrototypeBlueprint](#page-74-0) may reference a blueprint of [PortInterface](#page-226-0). According to [\[constr\\_2570\]](#page-48-5), a system description shall not contain blueprints. Therefore the reference to the [PortInterface](#page-226-0) may need to

In this case the [PortInterface](#page-226-0) referenced by the derived [PortPrototype](#page-227-0) shall be compatible to the [PortInterface](#page-226-0) (which is a blueprint) referenced by the [PortPro-](#page-74-0)

According to [\[constr\\_2526\]](#page-75-1) this can be ensured if the [PortInterface](#page-226-0) referenced by the [PortPrototypeBlueprint](#page-74-0) is the blueprint of the [PortInterface](#page-226-0) referenced

Note that [\[constr\\_2529\]](#page-75-4) is obviously also fulfilled if the [PortPrototypeBlueprint](#page-74-0) and the derived [PortPrototype](#page-227-0) reference a STANDARD [PortInterface](#page-226-0) (which

76 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

of [PortPrototype](#page-227-0)s and [PortPrototypeBlueprint](#page-74-0)sc*[\(RS\\_STDT\\_00017\)](#page-13-6)*

blueprints shall reside in an [ARPackage](#page-188-1) of category BLUEPRINT.c*()*

be rewritten when a [PortPrototype](#page-227-0) is derived from the blueprint.

**Tags:**xml.sequenceOffset=40

value ValueSpecification 1 aggr This is the init value for the particular data prototype.

*Class* **PortPrototypeBlueprintInitValue**

a package of category BLUEPRINT.c*()*

by the respective [PortPrototype](#page-227-0).c*()*

lives in a [ARPackage](#page-188-1) of [category](#page-220-1) "STANDARD").

dardization process.

ibility rules.c*()*

[totypeBlueprint](#page-74-0).

<span id="page-76-0"></span>**5.21 Blueprinting PortInterface**

Note that [\[constr\\_2500\]](#page-76-4) is a special case of [\[constr\\_2566\]](#page-47-4).

derived from two blueprints (*SMMap* and *RMMap*)

blueprinted.c*[\(RS\\_STDT\\_00026\)](#page-14-18)*

meta class.c*()*

**pingSet**

*RMMap*). From this, it is possible to

<span id="page-76-3"></span>**[TPS\_STDT\_00066] Blueprinting [PortInterface](#page-226-0)** d[PortInterface](#page-226-0) can be

<span id="page-76-4"></span>**[constr\_2500] [PortInterface](#page-226-0)s shall be of same kind** dBoth objects ([PortIn](#page-226-0)[terface](#page-226-0)s) referenced by a blueprint mapping for port interfaces (represented by [BlueprintMapping](#page-194-0)) shall be of the same kind (e.g. both shall be [Sender-](#page-234-2)[ReceiverInterface](#page-234-2)s). In other words both interfaces shall be instances of the same

<span id="page-76-1"></span>**5.22 Blueprinting PortInterfaceMapping and PortInterfaceMap-**

<span id="page-76-2"></span>**[TPS\_STDT\_00009] Blueprinting [PortInterfaceMapping](#page-227-1) and [Port-](#page-227-2)[InterfaceMappingSet](#page-227-2)** d[PortInterfaceMapping](#page-227-1) can be blueprinted. [\[TPS\\_STDT\\_00065\]](#page-50-0) applies such that the blueprints of [PortInterfaceMapping](#page-227-1) are aggregated in a blueprint of [PortInterfaceMappingSet](#page-227-2).c*[\(RS\\_STDT\\_00026\)](#page-14-18)*

The intended use cases for blueprinting [PortInterfaceMapping](#page-227-1) are illustrated by figure [5.8.](#page-77-0) This diagram shows an [PortInterface](#page-226-0)(Blueprint) (*M*), and two ports typed by [PortInterface](#page-226-0) (*S*) respectively by [PortInterface](#page-226-0)(*R*). (*S*) and (*R*) are mapped to the blueprint (*M*) by a [PortInterfaceMapping](#page-227-1)(Blueprint) (*SMMap* and

1. derive [PortInterfaceMapping](#page-227-1) (*SRMap*) between (*S* and *R*) which is then

2. propose connectors between two components using the interfaces (*S* and *R*)

77 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

<span id="page-77-1"></span>The intended derived objects can be determined according to the following steps:

[Interface](#page-226-0)s containing *S* or *R* (in our example it would be *M*)

our example it would be *SMMap* and *RMMap*)

other [PortInterfaceMapping](#page-227-1)(Blueprint)

ing in the final mapping (*S/a* → *R/y*, *S/b* → *R/x*).

mapping (*S/a* → *R/y*, *S/b* → *R/x*).

a "blueprint reference" and a "non blueprint reference".

blueprintMapping blueprintMapping

**Figure 5.8: Deriving PortInterfaceMapping (1)**

1. find all [PortInterface](#page-226-0)(blueprint)s within the [BlueprintMapping](#page-194-0)s of [Port-](#page-226-0)

<span id="page-77-2"></span>2. find all [PortInterfaceMapping](#page-227-1)(Blueprint)s containing one of the [PortIn](#page-226-0)[terface](#page-226-0)(Blueprint)s from step [1](#page-77-1) and one of the [PortInterface](#page-226-0)s *S* and *R* (in

<span id="page-77-3"></span>3. derive a non blueprint [PortInterfaceMapping](#page-227-1) between *S* and R from the ones found in step [2.](#page-77-2) Note that all [PortInterfaceMapping](#page-227-1)s found so far have

Take one of the [PortInterfaceMapping](#page-227-1)(Blueprint)s from step [2](#page-77-2) and replace the "blueprint reference" by the corresponding "non blueprint reference" of the

M/b (blueprint in SMMap) -> S/a <-> M/b (blueprint in RMmap) -> R/y M/a (blueprint in SMMap) -> S/b <-> M/a (blueprint in RMmap) -> R/x

For example *M/b* would be substituted by *R/y* and *M/a* by *R/x* resulting in the final

Same result is achieved if *M/b* would be substituted by *S/a* and *M/a* by *S/b* result-

Implicit mappings (i.e. if data element names between [PortInterface](#page-226-0) and [PortInterface](#page-226-0)(blueprint) are identical then no [PortInterfaceMap-](#page-227-1)

78 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

S R

<span id="page-77-0"></span>S/a -> R/y S/b -> R/x

**Sender**

M/b -> S/a M/a -> S/b

<<PortInterfaceMapping>> SMMap

b a

[ping](#page-227-1)(blueprint) is needed) have to be considered too (for example by creating

4. Create [BlueprintMapping](#page-194-0)s for the created [PortInterfaceMapping](#page-227-1) (*SRMap*) in step [3](#page-77-3) to the involved [PortInterfaceMapping](#page-227-1)(blueprints)

**Listing 5.2: Scenario for Blueprints of PortInterfaceMapping (1)**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>M</SHORT-NAME>**

Listing [5.3](#page-78-1) shows that "LeftCompany" has created the [PortInterface](#page-226-0) named *S* derived from the [PortInterface](#page-226-0)(Blueprint) *M*. Thereby the description **how** this takes place is given in the blueprint of an appropriate [PortInterfaceMapping](#page-227-1) named

**Listing 5.3: Scenario for Blueprints of PortInterfaceMapping (2)**

79 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>a</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>b</SHORT-NAME>**

**<SHORT-NAME>PortInterfaces\_Blueprint</SHORT-NAME>**

"temporary" mappings).

(*SMMap* and *RMMap*).

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-78-1"></span>*SMMap*.

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

The scenario is shown in the now following listings:

• Listing [5.3](#page-78-1) shows the part of LeftCompany

• Listing [5.4](#page-80-0) shows the part of RightCompany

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

• Listing [5.2](#page-78-0) shows the definitions e.g. given by AUTOSAR.

<span id="page-78-0"></span>• Listing [5.5](#page-81-0) shows the part of the integration in a Project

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

**<L-2 L=**"EN"**>This defines <E>how</E> S is derived** (**and**

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE"**>**/**AUTOSAR**/ **PortInterfaces\_Blueprint**/**M</BLUEPRINT-REF>**

**PortInterfaces**/**S</DERIVED-OBJECT-REF>**

**<SHORT-NAME>PortInterfaceMappingSets\_Blueprint</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>BP</SHORT-NAME>**

**therefore mapped to**) **from M</L-2>**

**FIRST-DATA-PROTOTYPE-REF>**

80 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

81 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<L-2 L=**"EN"**>This states <E>that</E> S is derived from M</L**

**<SHORT-NAME>PortInterfaces</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>x</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>y</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-80-0"></span>*RMMap*.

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

Listing [5.4](#page-80-0) shows that "RightCompany" has crated the [PortInterface](#page-226-0) named *R* derived from the [PortInterface](#page-226-0)(Blueprint) *M*. Thereby the description **how** this takes place is given in the blueprint of an appropriate [PortInterfaceMapping](#page-227-1) named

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

Listing [5.5](#page-81-0) shows that "Project" used contributions from "RightCompany" and "Left-Company". Thereby it maps *S* to *R* in [PortInterfaceMapping](#page-227-1) *SRMap*. This is

**Listing 5.5: Scenario for Blueprints of PortInterfaceMapping (4)**

82 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

<span id="page-81-0"></span>derived from two blueprints (*SMMap* and *SRMap*).

**<SHORT-NAME>Project</SHORT-NAME>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

**<AR-PACKAGE>**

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

**<DESC>**

**</DESC>**

**</PORT-INTERFACE-MAPPINGS> </PORT-INTERFACE-MAPPING-SET>**

**DATA-PROTOTYPE-REF>**

**DATA-PROTOTYPE-REF>**

**SECOND-DATA-PROTOTYPE-REF>**

**SECOND-DATA-PROTOTYPE-REF>**

**</VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**SMMap and RMMap simultaneously</L-2>**

83 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

**<PORT-INTERFACE-MAPPING-SET> <SHORT-NAME>Set1</SHORT-NAME> <PORT-INTERFACE-MAPPINGS>**

**<DATA-MAPPINGS>**

**<DESC>**

**</DESC>**

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/

<span id="page-83-5"></span>**[TPS\_STDT\_00022] Blueprinting [SwBaseType](#page-235-0)** d[SwBaseType](#page-235-0) can be blueprinted.c

<span id="page-83-4"></span>**[TPS\_STDT\_00024] Blueprinting [SwComponentType](#page-236-0)** d[SwComponentType](#page-236-0) can be

<span id="page-83-8"></span>**[constr\_2568] [SwComponentType](#page-236-0)s shall be of same kind** dBoth objects ([SwCom](#page-236-0)[ponentType](#page-236-0)s) referenced by a blueprint mapping for port interfaces (represented by [BlueprintMapping](#page-194-0)) shall be of the same kind (e.g. both shall be [AtomicSwCom](#page-192-0)[ponentType](#page-192-0)s). In other words both components shall be instances of the same meta

<span id="page-83-6"></span>**[TPS\_STDT\_00026] Blueprinting [SwAddrMethod](#page-234-0)** d[SwAddrMethod](#page-234-0) can be

<span id="page-83-7"></span>**[TPS\_STDT\_00079] Blueprinting [VfbTiming](#page-242-1)** d[VfbTiming](#page-242-1) can be blueprinted.c

One of the essential purposes of blueprinting VFB Timing is enabling one to specify temporal characteristics of interfaces specified in the AUTOSAR Application Interface

84 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/

**RMMap</BLUEPRINT-REF>**

**OBJECT-REF> </BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-83-0"></span>**5.23 Blueprinting SwBaseType**

<span id="page-83-1"></span>**5.24 Blueprinting SwComponentType**

blueprinted.c*[\(RS\\_STDT\\_00011,](#page-13-17) [RS\\_STDT\\_00012\)](#page-13-18)*

Note that [\[constr\\_2568\]](#page-83-8) is a special case of [\[constr\\_2566\]](#page-47-4).

<span id="page-83-2"></span>**5.25 Blueprinting SwAddrMethods**

blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-14-13)*

*[\(RS\\_STDT\\_00029\)](#page-14-13)*

<span id="page-83-3"></span>**5.26 Blueprinting VfbTiming**

*[\(RS\\_STDT\\_00029\)](#page-14-13)*

class.c*()*

**RightCompany**/**PortInterfaceMappingSets\_Blueprint**/**BP**/

**Project**/**PortInterfaceMappingSets**/**Set1**/**SRMap</DERIVED-**

Table [\[12\]](#page-8-11). In particular, one likes to specify timing constraints imposed on sampling

Figure [5.9](#page-84-1) shows the basic structure of a VFB Timing Blueprint and how the specified timing elements reference other blueprint elements, specifically the elements [PortPrototypeBlueprint](#page-74-0) and port interface elements which are referenced by the element [PortInterface](#page-226-0); like variable data prototypes (data elements), client-server

<span id="page-84-1"></span>**Figure 5.9: VFB Timing Blueprint**

A VFB Timing Blueprint consists of timing descriptions events related to the AUTOSAR VFB view, timing description event chains, and timing constraints as defined in the

A VFB Timing references the software component it is associated with. In case of a VFB Timing Blueprint this reference need not to be set, but in the derived VFB Timing the [VfbTiming](#page-242-1).[component](#page-242-3) shall be set properly. In addition, any reference to [PortPrototypeBlueprint](#page-74-0) shall be replaced by the corresponding reference to the

The following constraints apply to VFB Timing Blueprints and shall be considered when

<span id="page-84-2"></span>**[constr\_2589] In VFB Timing Blueprint [TDEventVfbPort](#page-241-0) shall reference [Port-](#page-74-0)[PrototypeBlueprint](#page-74-0)** dIn a VFB Timing Blueprint [TDEventVfbPort](#page-241-0) shall reference [PortPrototypeBlueprint](#page-74-0). In other words, a VFB Timing Description Event specified in a VFB Timing Blueprint shall always reference a Port Prototype Blueprint.c*()*

In this subsection an example for a VFB Timing Blueprint is given. It is based on contents of the AUTOSAR document "Explanation of Application Interfaces of the Power-

85 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

rate, recurrence, age, latency, etc. for such interfaces.

"AUTOSAR Specification of Timing Extensions" [\[13\]](#page-8-12).

[PortPrototype](#page-227-0).

<span id="page-84-0"></span>**5.26.1 Example**

train Domain" [\[14\]](#page-8-13).

creating such blueprints.

operations, mode declarations, and triggers.

<span id="page-85-0"></span>**Figure 5.10: VFB Timing Blueprint Simple Example**

As sketched in Figure [5.10](#page-85-0) a VFB Timing Blueprint is specified. This blueprint consists of a timing description event called "tde\_Vdpr\_AccrPedlRat" that references the port prototype blueprint called "AccrPedlRat"; and also references the variable data prototype called "AccrPedlRat" of the port interface called "AccrPedlRat1". The latter is referenced by the mentioned port prototype blueprint, too. In addition, a timing constraint, specifically a periodic event triggering constraint, is imposed on the timing description event. In essence, this timing model specifies that the variable data prototype called "AccrPedlRat" shall be received at a rate given by the periodic event

The listing [5.6](#page-85-1) provides the corresponding contents of the ARXML file related to the example shown in Figure [5.10,](#page-85-0) but contains further timing description events and an additional age timing constraint imposed on the receiption of the specific variable data

**Listing 5.6: Example for VFB Timing Blueprint**

**<SHORT-NAME>vfbTiming\_AccrPedlRat</SHORT-NAME>**

**<SHORT-NAME>tde\_Vdps\_AccrPedlRat</SHORT-NAME>**

86 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**>**/**AUTOSAR**/**AISpecification**/

**AccrPedlRat</DATA-ELEMENT-REF>**

**PROTOTYPE-BLUEPRINT-REF>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>VfbTimingBlueprint</SHORT-NAME>**

**<PORT-PROTOTYPE-BLUEPRINT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT"

**PortPrototypeBlueprints\_Blueprint**/**AccrPedlRat</PORT-**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**AUTOSAR**/ **AISpecification**/**PortInterfaces\_Blueprint**/**AccrPedlRat1**/

triggering constraint.

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<VFB-TIMING>**

**<CATEGORY>BLUEPRINT</CATEGORY>**

**<TIMING-DESCRIPTIONS>**

<span id="page-85-1"></span>prototype.

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>tde\_Vdpr\_AccrPedlRat</SHORT-NAME>**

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

**tde\_Vdpr\_AccrPedlRat</SCOPE-REF>**

**<SCOPE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **VfbTimingBlueprint**/**vfbTiming\_AccrPedlRat**/

87 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

**</AGE-CONSTRAINT> </TIMING-REQUIREMENTS>**

**</VFB-TIMING>**

**</ELEMENTS>**

**<AGE-CONSTRAINT>**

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

**</AR-PACKAGE> </AR-PACKAGES>**

software component called "SW-C\_A".

**BlueprintMapping**

Figure [5.11](#page-87-3) shows the VFB Timing Blueprint and the derived VFB Timing for a specific

<span id="page-87-3"></span>**Figure 5.11: Deriving a VFB Timing Blueprint**

<span id="page-87-0"></span>**5.27 Blueprinting ClientServerInterfaceToBswModuleEntry-**

<span id="page-87-1"></span>**[TPS\_STDT\_00083] Blueprinting [ClientServerInterfaceToBswModuleEn](#page-203-0)[tryBlueprintMapping](#page-203-0)** d[ClientServerInterfaceToBswModuleEntry-](#page-203-0)

<span id="page-87-2"></span>**[TPS\_STDT\_00084] [ClientServerOperationBlueprintMapping](#page-88-0) predetermines the implementation of an [ClientServerOperation](#page-203-1)** dA [ClientServer-](#page-88-0)[OperationBlueprintMapping](#page-88-0) expresses the intended implementation of a [ClientServerOperation](#page-203-1) by a specific [BswModuleEntry](#page-200-0) under consideration of

88 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

the expected usage of [PortDefinedArgumentValue](#page-226-2)s.c*[\(RS\\_STDT\\_00029\)](#page-14-13)*

[BlueprintMapping](#page-203-0) can be blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-14-13)*

> ApplicationError + errorCode: Integer [0..1]

Identifiable

AtpStructureElement Identifiable

+possibleError 0..\*

0..\*

ARElement AtpBlueprint AtpBlueprintable

Identifiable

«atpVariation» +argument 0..\* {ordered}

AutosarDataPrototype

ClientServerOperation + diagArgIntegrity: Boolean [0..1]

+possibleError

ArgumentDataPrototype

+argument \* {ordered} «atpVariation»

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

BswModuleEntry + bswEntryKind: BswEntryKindEnum [0..1]

+ swServiceImplPolicy: SwServiceImplPolicyEnum

SwServiceArg + direction: ArgumentDirectionEnum [0..1]

+ executionContext: BswExecutionContext + functionPrototypeEmitter: NameToken [0..1]

+ callType: BswCallType

+ direction: ArgumentDirectionEnum [0..1]

1

+operation 0..\* «atpVariation»

+ isReentrant: Boolean + isSynchronous: Boolean + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

+returnType 0..1

PortInterface ClientServerInterface

+clientServerOperation

+bswModuleEntry 1

**Figure 5.12: Client Server Operation Blueprint Mapping**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::ClientServerInterfaceToBsw

*Note* This class describes a specific mapping between a ClientServerOperation in a ClientServerInterface

<span id="page-88-0"></span>5

89 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

1

+clientServerInterface

ARElement AtpBlueprint

ClientServerOperationBlueprintMapping

+operationMapping 1..\*

«atpVariation»

«atpMixed» DocumentationBlock

+blueprintMappingGuide

AbstractImplementationDataType

blueprint and a BswModuleEntry blueprint.

0..1

+blueprintMappingGuide 0..1

ImplementationDataType + dynamicArraySizeProfile: String [0..1] + isStructWithOptionalElement: Boolean [0..1] + typeEmitter: NameToken [0..1]

*Class* **ClientServerOperationBlueprintMapping**

ModuleEntryMapping

PortDefinedArgumentBlueprint

+valueType 1

0..\* {ordered}

+portDefinedArgumentBlueprint

*Base ARObject*

«atpVariation»

ClientServerInterfaceToBswModuleEntryBlueprintMapping

4

**Table 5.6: ClientServerOperationBlueprintMapping**

The [ClientServerOperationBlueprintMapping](#page-88-0) can be used to ensure and/or track the compatibility of [BswModuleEntry](#page-200-0)s which are supposed to implement [ClientServerOperation](#page-203-1)s. It can already be defined in an early phase of the methodology when interfaces are defined. Thereby the [ClientServerOpera](#page-88-0)[tionBlueprintMapping](#page-88-0) can already be defined without all implementation details of the later required [SwComponentType](#page-236-0), [SwcInternalBehavior](#page-237-0), [BswMod-](#page-198-0)

Please note that the [ClientServerInterfaceToBswModuleEntry-](#page-203-0)[BlueprintMapping](#page-203-0) has no direct impact to the later generated RTE. The setup of the RTE is solely determined by the derived objects of [ClientServerOperation](#page-203-1), [BswModuleEntry](#page-200-0) and the completed software component descriptions and basic

Such a mapping enables the formal check whether the number of arguments and the data types of arguments of the operation + additional [PortDefinedArgument-](#page-226-2)

<span id="page-89-4"></span>**[constr\_2597] [ClientServerOperationBlueprintMapping](#page-88-0) constraints number of arguments** dThe number of arguments of the [BswModuleEntry](#page-200-0) referenced by a [bswModuleEntry](#page-89-2) shall be identical to the number of portDefinedArgumentBlueprints of the owning [ClientServerInterfaceToBswModuleEntry-](#page-203-0)[BlueprintMapping](#page-203-0) plus the number of [ArgumentDataPrototype](#page-192-1)s aggregated in

<span id="page-89-5"></span>**[constr\_2598] [ClientServerOperationBlueprintMapping](#page-88-0) constraints the types of arguments** dThe arguments in the ordered lists [bswModuleEntry](#page-89-2) and the matching arguments in the set union of the ordered lists [portDefinedArgument-](#page-203-2)[Blueprint](#page-203-2) plus [clientServerOperation](#page-89-3) shall result in the identical C data type

<span id="page-89-1"></span>**[TPS\_STDT\_00012] Defining Keywords** dThe meta-class [KeywordSet](#page-90-1) can be used to define sets of [Keyword](#page-91-1)s. The purpose of a [Keyword](#page-91-1) is to contribute parts of

90 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[uleDescription](#page-198-0), [BswInternalBehavior](#page-194-3) and [SwcBswMapping](#page-237-1).

[DocumentationBlock](#page-210-0) 0..1 aggr This attribute offers the possibility to provide additional

[BswModuleEntry](#page-200-0) 1 ref The referenced BswModuleEntry represents the Bsw

[ClientServerOperation](#page-203-1) 1 ref The referenced ClientServerOperation represents the

information with respect to the mapping.

ModuleEntry the mapping is dedicated to.

client server operation the mapping is dedicated to.

*Class* **ClientServerOperationBlueprintMapping**

software module descriptions respectively.

[Value](#page-226-2)s matches the signature of the [BswModuleEntry](#page-200-0).

the role argument of the [clientServerOperation](#page-89-3)c*()*

blueprint MappingGuide

<span id="page-89-2"></span>bswModule Entry

<span id="page-89-3"></span>clientServer Operation

definitions.c*()*

<span id="page-89-0"></span>**6 Keywords**

*Attribute Type Mult. Kind Note*

Identifiable

Keyword + abbrName: NameToken + classification: NameToken [0..\*]

names for AUTOSAR model elements.c*[\(RS\\_STDT\\_00005,](#page-13-16) [RS\\_STDT\\_00008,](#page-13-1) [RS\\_-](#page-15-3)*

As an example, the [shortName](#page-228-0) "CmftMngt" is composed out of two [Keyword](#page-91-1)s with

+keyword 0..\*

**Figure 6.1: Keyword and KeywordSet**

<span id="page-90-0"></span>**[TPS\_STDT\_00069] Attributes of Keyword** dThe meta-class [Keyword](#page-91-1) is derived from [Identifiable](#page-219-0). The attributes of [Identifiable](#page-219-0) shall be applied for [Keyword](#page-91-1)

**[shortName](#page-228-0)** represents the unique name of the keyword. In the example above it

**[longName](#page-224-0)** represents the long form of the keyword, typically its an unabbreviated

**[desc](#page-220-2)** represents the definition of the keyword in terms of a verbal description allow-

**[introduction](#page-220-0)** represents a verbal description of a use case. This can be used for

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

**Table 6.1: KeywordSet**

91 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

keyword [Keyword](#page-91-1) \* aggr This is one particular keyword in the keyword set.

ing to identify whether the keyword applies for a specific case. In the example above the description would be "This keyword is used to express something as

would be "Cmft". Note that this is used only for identifying the keyword. The

Keywords are referenced to be part of name pattern as specified in Chapter [4.4.1.](#page-55-1)

*[STDT\\_00042\)](#page-15-3)*

as follows.

the [abbrName](#page-91-2) "Cmft" and "Mngt".

comfortable or convenient".

c*[\(RS\\_STDT\\_00005,](#page-13-16) [RS\\_STDT\\_00042\)](#page-15-3)*

*Class* **KeywordSet**

additional explanations or examples.

ARElement AtpBlueprint AtpBlueprintable KeywordSet

contributed name part is taken from [abbrName](#page-91-2).

technical term. In the example above it would be "Comfort".

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::Keyword *Note* This meta–class represents the ability to collect a set of predefined keywords.

<span id="page-90-1"></span>**Tags:**atp.recommendedPackage=KeywordSets

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token. E.g. it

Keyword such as MEAN, ACTION, CONDITION, INDEX,

AUTOSAR naming conventions.

may consist of digits only.

PREPOSITION

*Class* **Keyword**

Preposition .

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS>**

**<SHORT-NAME>AUTOSAR</SHORT-NAME>**

**<KEYWORD-SET>**

**<KEYWORDS> <KEYWORD>**

**<LONG-NAME>**

**</LONG-NAME>**

**L-2>**

**<DESC>**

**</DESC>**

**<SHORT-NAME>AISpecification</SHORT-NAME>**

**<SHORT-NAME>KeywordSets</SHORT-NAME>**

<span id="page-91-4"></span>seen in [\[3\]](#page-8-2).

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::Keyword

keywords is not limited to particular names. *Base ARObject*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1) Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to predefine keywords which may subsequently be used to

<span id="page-91-2"></span>abbrName NameToken 1 attr This attribute specifies an abbreviated name of a

<span id="page-91-3"></span>classification NameToken \* attr This attribute allows to attach classification to the

**Table 6.2: Keyword**

<span id="page-91-0"></span>**[TPS\_STDT\_00070] Classification of Keywords** dThe attribute [classification](#page-91-3) depends on the applied naming convention.c*[\(RS\\_STDT\\_00005,](#page-13-16) [RS\\_STDT\\_00042\)](#page-15-3)*

For example, the values could be according to table 2 of [\[15\]](#page-8-14) such as Action-PhysicalType, Condition-Qualifier, Index, Mean-Environment-Device,

Listing [6.1](#page-91-4) illustrates an example how to use [Keyword](#page-91-1). More elaborate usage can be

**Listing 6.1: example for keywords**

**<SHORT-NAME>KeywordListComfort</SHORT-NAME>**

**<L-2 L=**"EN"**>comfort**. **this keyword is used to**

**express something as comfortable or convenient</**

**<SHORT-NAME>Cmft</SHORT-NAME>**

**<L-4 L=**"EN"**>Comfort</L-4>**

**<ABBR-NAME>Cmft</ABBR-NAME>**

92 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-91-1"></span>construct names following a given naming convention, e.g. the AUTOSAR naming conventions. Note that such names is not only shortName. It could be symbol, or even longName. Application of

.

**<CLASSIFICATION>Condition**-**Qualifier</CLASSIFICATION**

**<CLASSIFICATIONS>**

**</CLASSIFICATIONS>**

<span id="page-92-1"></span>**[TPS\_STDT\_00068] Expressing "stem"-Relation of Keywords** dThere are keywords which basically stem from the same root. This relationship is expressed by an [Col](#page-204-0)[lection](#page-204-0) where the [elementRole](#page-205-2) is named DECLINATION\_OF. The root is denoted [sourceElement](#page-205-3). The declinations are denoted in [element](#page-204-1). The root is not a declination of itself, and therefore is not mentioned as an [element](#page-204-1) again.c*[\(RS\\_STDT\\_00005,](#page-13-16)*

As an example for [\[TPS\\_STDT\\_00068\]](#page-92-1) the keywords Drvr, Drvg stem from Drv[1](#page-92-2)

**Listing 6.2: Example for Stem Relation of Keywords**

**<ELEMENT-REF BASE=**"KW" **DEST=**"KEYWORD"**>KeywordList**/**Drvr</ELEMENT-REF> <ELEMENT-REF BASE=**"KW" **DEST=**"KEYWORD"**>KeywordList**/**Drvg</ELEMENT-REF>**

**<SOURCE-ELEMENT-REF BASE=**"KW" **DEST=**"KEYWORD"**>KeywordList**/**Drv</SOURCE-**

<span id="page-92-0"></span>**7 Deriving from AUTOSAR-provided Blueprints**

Model elements provided by AUTOSAR are mainly provided as blueprints. This holds true in particular for the Application Interfaces [\[12\]](#page-8-11) but also for the Software Specifications of the BSW layer. These AUTOSAR delivered model elements follow the package

93 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-92-2"></span><sup>1</sup>Note that Drv is not an [element](#page-204-1) of this [Collection](#page-204-0) since it is not a declination of itself.

**>**

**</KEYWORD> </KEYWORDS> </KEYWORD-SET>**

<span id="page-92-3"></span>This is delivered according to the example in Listing [6.2](#page-92-3)

**<SHORT-NAME>Drv\_declinations</SHORT-NAME>**

**<ELEMENT-ROLE>DECLINATION\_OF</ELEMENT-ROLE>**

**<CATEGORY>RELATION</CATEGORY>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

*[RS\\_STDT\\_00042\)](#page-15-3)*

**<COLLECTION>**

**<ELEMENT-REFS>**

**</ELEMENT-REFS>**

**</COLLECTION>**

**<SOURCE-ELEMENT-REFS>**

**ELEMENT-REF> </SOURCE-ELEMENT-REFS>**

structure specified in [TPS\_GST\_00080].

BSW Types

Figure [7.1](#page-93-1) illustrates the methodology to define data types for BSW module. The BSW Standard Package contains blueprints. In the above scenario, [\[TPS\\_STDT\\_00067\]](#page-93-0) shall be followed but of course also holds true for the data types of other modules.

Basic Software Designer Basic Software Module Developer

«performs»

<span id="page-93-1"></span>Define BSW Types

**Figure 7.1: Define Bsw Types**

<span id="page-93-0"></span>**[TPS\_STDT\_00067] Standardized Path for Standardized Elements** dObjects derived from standardized blueprints, shall follow a package path as specified in [TPS\_- GST\_00083]. That is, providers of Software components can rely that all AUTOSAR defined model elements can be accessed through a predicable path.c*[\(RS\\_STDT\\_-](#page-13-3) [00001,](#page-13-3) [RS\\_STDT\\_00002,](#page-13-7) [RS\\_STDT\\_00014,](#page-13-4) [RS\\_STDT\\_00028,](#page-14-12) [RS\\_STDT\\_00030\)](#page-14-14)*

94 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

0..1 «input» «inoutput»

1

«performs»

0..1

BSW Standard Package

For example the Platformtypes [\[16\]](#page-8-15) blueprinted in

/AUTOSAR\_Platform/ImplementationDatatypes/uint8

/AUTOSAR/Platform/ImplementationDatatypes\_Blueprint/uint8

shall be implemented in (and therefore safely be accessible through)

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

<span id="page-94-3"></span>**Figure 8.1: Overview of Description of Data Exchange Point**

Profiles of Data Exchange Points intend to improve the interoperability between tools by describing which data is expected for a given activity or task in the

95 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-94-2"></span>**[TPS\_STDT\_00100] Motivation of Description of Data Exchange Points** d

methodology.c*[\(RS\\_STDT\\_00102,](#page-15-4) [RS\\_STDT\\_00103\)](#page-15-5)* (see figure [8.1\)](#page-94-3)

*AtpPrototype Identifiable*

+ containerIPduHeaderByteOrder :ByteOrderEnum [0..1] + ecuExtractVersion :RevisionLabelString [0..1] + pncVectorLength :PositiveInteger [0..1] + pncVectorOffset :PositiveInteger [0..1] + systemVersion :RevisionLabelString

*FibexElement*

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

<span id="page-94-0"></span>**8 Description of Data Exchange Points**

<span id="page-94-1"></span>**8.1 Overview**

Profile of Data Exchange Point

Profile of Data Exchange Point (Consuming Tool)

Producing Tool Consuming Tool

<span id="page-95-2"></span>**Figure 8.2: Documentation and Analysis of Data Interface of Tools**

<span id="page-95-0"></span>**[TPS\_STDT\_00115] Analysis of Tool Compatibility** dProfile of Data Exchange Points enable structured documentation of the subset of the AUTOSAR

In other words: the profile describes the data interface of the tool. The availability of profiles enables initial checks of compatibility of tools before actual AUTOSAR models are available (e.g. due to IP issues, new features that are not yet implemented, ...). Commonalities usually show low risk of interoperability issues. Differences or unde-

The formalized description of Data Exchange Points additionally enables tool support for finding locations with high risk of interoperability issues. However, the interpretation of the results requires engineering know how and interaction between tool vendors and

<span id="page-95-1"></span>**[TPS\_STDT\_00116] Limitation of Analysis of Profile of Data Exchange**

The analysis of the compatibility of two or more Profile of Data Exchange Points has the goal to identify potential interoperability issues. The analysis of profiles can help identifying some issues. However, the analysis cannot guarantee the absence of interoperability issues. This analysis does not replace other interoperability check mechanisms such as the creation and processing of example AUTOSAR models that make use of the intended features (reference models).c*[\(RS\\_STDT\\_00117,](#page-16-0)*

96 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

standard that is supported or explicitly not supported by a tool.

fined information show potential high risk of interoperability issues.

users.c*[\(RS\\_STDT\\_00117,](#page-16-0) [RS\\_STDT\\_00118\)](#page-16-1)* (see figure [8.2\)](#page-95-2)

**Points** d

*[RS\\_STDT\\_00118\)](#page-16-1)*

**Analyze Compatibility**

Profile of Data Exchange Point (Producing Tool)

Profile of Data Exchange Point (Consuming Tool)

**Create Agreed Profile of Data Exchange Point**

<span id="page-96-1"></span>Agreed Profile of Data Exchange Point

**Figure 8.3: Creation of an agreed Profile of Data Exchange Point**

The result of the analysis and negotiation of Profile of Data Exchange Points can be documented as an Agreed Profile of Data Exchange Point. Usage

• Validation of the AUTOSAR models that are created by the producing tool with respect to compliance with the agreed contract. This validation can, for instance, be used as a quality gate before the actual AUTOSAR model is passed to the

• A Profile of Data Exchange Point can be used as a specification for intended future functionality. Tool vendors can analyze the Agreed Profile for

Data Exchange in order to identify features that are not yet implemented.

97 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-96-0"></span>**[TPS\_STDT\_00117] Agreed Profile of Data Exchange Point** d

consuming tool.

c*[\(RS\\_STDT\\_00121\)](#page-16-2)* (see figure [8.3\)](#page-96-1)

scenarios for the Agreed Profile for Data Exchange include:

Profile of Data Exchange Point (Producing Tool)

Validate Compliance of AUTOSAR Model against Profile for Data Exchange Point

Producing Tool Consuming Tool

.ARXML

Agreed Profile of Data Exchange Point

<span id="page-97-3"></span>**[TPS\_STDT\_00118] Compliance with Profile of Data Exchange Point** d

**Point**

*[STDT\\_00121\)](#page-16-2)* (see figure [8.4\)](#page-97-4)

<span id="page-97-0"></span>**8.2 General Patterns**

<span id="page-97-1"></span>**8.2.1 Top Level Data Structure**

<span id="page-97-4"></span>**Figure 8.4: Validation of Compliance of AUTOSAR Models with Profile of Data Exchange**

A Profile of Data Exchange Point can tailor the AUTOSAR Data Format for a specific Data Exchange Point. This tailoring of Data Format Elements (Meta-Classes, Attributes, Constraints, Sdg usage) specifies a subset of the meta model that is relevant for this specific Data Exchange Point and defines which AUTOSAR and custom validation rules have to be evaluated. An AUTOSAR Model complies with a Profile of Data Exchange Point if all validation rules evaluate to true.c*[\(RS\\_-](#page-16-2)*

Note: The following patterns, meta classes and attributes focus on the description of self-contained Profile of Data Exchange Points. Support for authoring of profiles such as the composition of a profile out of profile assets is not yet covered.

<span id="page-97-2"></span>**[TPS\_STDT\_00120] Purpose of [DataExchangePoint](#page-99-0)** dFor a given Data Ex-

• The [Baseline](#page-100-0) of the AUTOSAR standard that is referenced by the profile

• Short description of the data exchange point using [longName](#page-224-0), [desc](#page-220-2) and [in-](#page-220-0)

• High-Level specification of the data exchange point by selection of the relevant

98 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

change Point the [DataExchangePoint](#page-99-0) specifies the following aspects:

[troduction](#page-220-0) (inherited from [Identifiable](#page-219-0)).

parts of the AUTOSAR Specifications.

> ARElement Documentation

> > ARElement SdgDef

«enumeration» DataExchangePointKind

 producer consumer agreed

+customSpecification

+customSdgDef 0..\*

0..\*

• Detailed tailoring of the AUTOSAR Data Format (Meta-Classes, Attributes,

The aspects that are described by the [DataExchangePoint](#page-99-0) are located on the Meta Level (M2 as described in [\[7\]](#page-8-6)). On this level we can find the AUTOSAR Meta Model and the AUTOSAR XML Schema. Although a Profile of Data Exchange Point specifies information on M2 level we reuse the approach for the specification of the Profile of Data Exchange Point language that is already used by the AUTOSAR Template specifications. Using this approach, we can store a Profile of Data Exchange Point in a .arxml file and we can reuse existing meta classes such

SpecificationScope

+ standardRevision: String [0..\*]

Baseline

DataFormatTailoring

**Figure 8.5: Overview of Data Exchange Point**

<span id="page-98-0"></span>**[TPS\_STDT\_00121] High-level Overview Description of [DataExchangePoint](#page-99-0)** dThe high-level overview description is provided by means of its attributes [longName](#page-224-0),

<span id="page-98-1"></span>**[TPS\_STDT\_00122] Purpose of [Baseline](#page-100-0)** d[Baseline](#page-100-0) specifies a baseline of the AUTOSAR standard that is used as a reference for all references to AUTOSAR Specification Elements in this [DataExchangePoint](#page-99-0). The baseline is specified by listing the AUTOSAR standards and their revisions. Custom defined functionality and deviations are described using the [Documentation](#page-209-1) M1 Documentation capabilities.c

<span id="page-98-2"></span>**[TPS\_STDT\_00211] Specification of the AUTOSAR Standards that are part of the [Baseline](#page-100-0)** dAUTOSAR is modularised into several standards. A combination of those AUTOSAR standards in a specific version is identified by specifying the [standard-](#page-100-1)

99 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Constraints, Special Data Group Definitions).

as [ARPackage](#page-188-1), [Documentation](#page-209-1), [Identifiable](#page-219-0), etc.

+referencedBaseline

1

+specificationScope

+dataFormatTailoring

0..1

0..1

[desc](#page-220-2) and [introduction](#page-220-0).c*[\(RS\\_STDT\\_00101,](#page-15-6) [RS\\_STDT\\_00104\)](#page-15-7)*

[Revision](#page-100-1) of each included standard.c*[\(RS\\_STDT\\_00105\)](#page-15-8)*

ARElement

DataExchangePoint + kind: DataExchangePointKind

c*[\(RS\\_STDT\\_00101\)](#page-15-6)*

*[\(RS\\_STDT\\_00105\)](#page-15-8)*

For details see sections [8.3](#page-115-0) and [8.4.](#page-118-0)

Note: the identifiers of the standards that have an impact on the XML schema are referenced in section "Covered Standards:" of the readme.txt that is part the

The [standardRevision](#page-100-1) may only contain a single revision per AUTOSAR standard. E.g. it is allowed to combine the AUTOSAR standards "Foundation" in revision 1.0.0 with the "Classic Platform" in revision 4.3.0. However, it is not allowed to reference the

*Note* The Data Exchange Point describes the relationship between a work product and its intended use in the

An informal description is provided by the 'desc' and 'introduction' attributes of the DataExchangePoint. The informal description SHOULD include the subject that is described by this data exchange point. E.g.

[DataFormatTailoring](#page-208-2) 0..1 aggr tailoring to the Autosar Exchange Data Format The

[Baseline](#page-100-0) 1 aggr The baseline of the AUTOSAR standard that is used as a

[SpecificationScope](#page-116-2) 0..1 aggr The speficication of the relevant subset of Autosar

**Table 8.1: DataExchangePoint**

100 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

subset and tailoring of the templates specifications (Meta-Classes, Attributes, Sdgs, Constraints, SpecItems)

**Tags:**xml.sequenceOffset=40

• an agreed profile

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=30

1 attr Specifies the kind of this DataExchangePoint. It provides information if this DataExchangePoint represents • the output of a tool that produce data, • the input of a tool that consumes data or

reference within this Data Exchange Point.

standardized and custom specifications.

revisions 4.2.2 and 4.3.0 of the "Classic Platform" in the same [Baseline](#page-100-0).c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint

• agreed profile between partner A and partner B in project xyz

*Base [ARElement](#page-188-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Packageable](#page-226-1)*

<span id="page-99-0"></span>methodology with a tailoring of the AUTOSAR templates.

**Tags:**atp.recommendedPackage=DataExchangePoints

• producible data of tool A, version x • consumable data of tool B, version y

MMOD\_XMLSchema\_230.

*Class* **DataExchangePoint**

kind [DataExchangePoint](#page-100-2) [Kind](#page-100-2)

*[Element](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

[standardRevision](#page-100-1)[0]="FO 1.4.0", [standardRevision](#page-100-1)[1]="CP 4.4.0", [standardRevision](#page-100-1)[2]="AP 18-10"

<span id="page-99-1"></span>**[constr\_2609] Single revision per AUTOSAR standard** d

E.g.:

dataFormat Tailoring

referenced Baseline

specification Scope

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

*Note* Specifies the kind of a DataExchangePoint.

during data exchange

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=0

**<SHORT-NAME>DataExchangePoints</SHORT-NAME>**

consumer the data exchange point description represents the input of a consuming tool.

producer the data exchange point description represents the output of a producing tool.

**<SHORT-NAME>ECU\_System\_Description</SHORT-NAME>**

custom Specification

<span id="page-100-1"></span>standard Revision

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint *Note* Specification of the baseline of the AUTOSAR standard this Data Exchange Point relates to. The

customSdgDef [SdgDef](#page-233-0) \* ref Reference to custom SdgDefs that extend the data format

<span id="page-100-2"></span>**Table 8.2: Baseline**

agreed the data exchange point description represents the agreed data exchange point that should be used

**Table 8.3: DataExchangePointKind**

**Listing 8.1: Example of Top Level Structure**

101 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<L-4 L=**"EN"**>ECU System Description for Configuration of ComStack for Unsegmented Unmultiplexed Signal**-**Based Communication on**

**<L-2 L=**"EN"**>This profile describes the data that is exchanged in the deliverable** "ECU System Description" **and focuses on data that is required for configuring the behavior of the ECU on**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint

<span id="page-100-0"></span>baseline is specified by listing the AUTOSAR products and their revisions. Custom defined functionality and deviations to the standard can be provided as well. All references to specification elements in this Data Exchange Point refer to specification elements that are part of this specification baseline.

of this baseline,

<span id="page-100-4"></span><span id="page-100-3"></span>[Documentation](#page-209-1) \* ref Reference tof custom specifications that extend this baseline,

String \* attr Specifies a combination of revisions of AUTOSAR

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=10

standards that are used as the specification baseline of this Data Exchange Point. All standard specification elements that are referenced by this Profile of Data Exchange Point have to be part of specifications that belong to the defined AUTOSAR standards.

**the CAN network with respect to unsegmented signal**-**based communication**. **The profile shows the supported input of**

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

**</DATA-EXCHANGE-POINT>**

**<CUSTOM-SPECIFICATION-REFS>**

**</CUSTOM-SPECIFICATION-REFS>**

**<SHORT-NAME>CustomExtensions</SHORT-NAME>**

**<SHORT-NAME>Example\_RFC12345</SHORT-NAME>**

102 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<SHORT-NAME>RFCs</SHORT-NAME>**

<span id="page-102-0"></span>**8.2.2 Referencing Standardized Specification Elements**

Referrable «atpIdentityContribu... + shortName: Identifier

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

<span id="page-102-1"></span>**[TPS\_STDT\_00102] Referencing AUTOSAR Specification Elements via short-Name** dIf the name of the AUTOSAR Specification Element follows the rules of [shortName](#page-228-0)s (see [Identifier](#page-55-3)), then [SpecElementReference](#page-103-2).[shortName](#page-228-0) shall describe the name of the referenced AUTOSAR Specification Element.c*[\(RS\\_-](#page-15-4) [STDT\\_00102,](#page-15-4) [RS\\_STDT\\_00103,](#page-15-5) [RS\\_STDT\\_00106,](#page-15-9) [RS\\_STDT\\_00108,](#page-16-3) [RS\\_STDT\\_-](#page-16-4)*

<span id="page-102-2"></span>**[TPS\_STDT\_00103] Referencing AUTOSAR Specification Elements via alternativeName** dIf the name of the AUTOSAR Specification Element does not follow the rules of [shortName](#page-228-0)s (see [Identifier](#page-55-3)), then [alternativeName](#page-103-3) shall describe the name of the referenced AUTOSAR Specification Element. The [shortName](#page-228-0)

• replace all characters, that are not allowed by the shortName rules (see [Iden-](#page-55-3)

• If the shortName is longer than 128 characters, then the following algorithm ap-

1. get the first 121 characters. This leaves room for a separator and a CRC

3. append a CRC16 checksum in hex format (uppercase) of the original name.

For more information about the CRC16 algorithm see [\[17\]](#page-8-16).

c*[\(RS\\_STDT\\_00102,](#page-15-4) [RS\\_STDT\\_00103,](#page-15-5) [RS\\_STDT\\_00106,](#page-15-9) [RS\\_STDT\\_00108,](#page-16-3) [RS\\_-](#page-16-4)*

103 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

shall contain a simplified name that is created using the following rules:

[tifier](#page-55-3)) by '\_' (underline)

number.

2. append "\_0x"

  - - 

-

 

 

 - 

  - 

 

SpecElementReference + alternativeName: String [0..1]

*[00109\)](#page-16-4)*

plies:

*[STDT\\_00109\)](#page-16-4)*

Identifiable + category: CategoryString [0..1] + uuid: String [0..1]

MultilanguageReferrable

<span id="page-103-5"></span>**[constr\_2610] No alternativeName if matching via shortName** dThe [alterna](#page-103-3)[tiveName](#page-103-3) shall not be set if the referenced AUTOSAR Specification Element matches

<span id="page-103-6"></span>**[constr\_2611] Referenced AUTOSAR Specification Elements shall be part of the AUTOSAR Specification Baseline** dIf the [SpecElementReference](#page-103-2) references an AUTOSAR specification element then the [shortName](#page-228-0) or [alternativeName](#page-103-3) shall match the name of the AUTOSAR specification element in a specification that is part

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Common

**Table 8.4: SpecElementReference**

<span id="page-103-1"></span>**[TPS\_STDT\_00104] Referencing Custom Specification Elements** dIf it is required to define custom specification elements that go beyond the AUTOSAR standardized specification elements, then the Description of Data Exchange Points allows the referencing of those descriptions via AUTOSAR [shortName](#page-228-0) path based references. If a reference to a custom Specification Element is defined, then this reference is used for identification of the Specification element. No matching of AUTOSAR defined Specification Elements via [alternativeName](#page-103-3) or [shortName](#page-228-0) applies.c*[\(RS\\_STDT\\_00102,](#page-15-4)*

<span id="page-103-4"></span>**[constr\_2608] Custom extensions shall be part of the [Documentation](#page-209-1) that is referenced by the [Baseline](#page-100-0)** dIf a [SpecElementReference](#page-103-2) references a custom defined specification element, then this specification element shall be part of a [Docu-](#page-209-1)

104 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*[RS\\_STDT\\_00103,](#page-15-5) [RS\\_STDT\\_00106,](#page-15-9) [RS\\_STDT\\_00108,](#page-16-3) [RS\\_STDT\\_00109\)](#page-16-4)*

[mentation](#page-209-1) that is referenced by the [Baseline](#page-100-0) of this Profile.c*()*

String 0..1 attr Alternative name of a specification element if its name

contains spaces.

doesn't fit into the shortName. E.g. because the name

of the revision of the standard that is specified in [Baseline](#page-100-0).c*()*

*Note* This is a reference to a specification element in the Autosar standard.

*Base ARObject*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1) Subclasses [DataFormatElementReference](#page-112-3)*, *[SpecElementScope](#page-105-2) Attribute Type Mult. Kind Note*

<span id="page-103-0"></span>**8.2.3 Referencing Custom Specification Elements**

the rules of [Identifier](#page-55-3).c*()*

See also example [A.1.](#page-154-2)

<span id="page-103-3"></span>alternative Name

*Class SpecElementReference* (abstract)

<span id="page-103-2"></span>Patterns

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

+sdgConstraint 0..\*

+constraint 0..1

+documentElementScope

**Figure 8.7: Referencing Custom Defined Constraints and Special Data Groups**

+customDocumentation 0..1 0..1

**Figure 8.8: Referencing elements in custom specifications**

105 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

See also example [A.1.](#page-154-2)

MultiLanguageOverviewParagraph

+desc 0..1

+introduction 0..1

**Figure 8.9: Scoping of Specification Elements**

<span id="page-105-1"></span>**[TPS\_STDT\_00124] Purpose of [SpecElementScope](#page-105-2)** dFor all AUTOSAR specification elements and custom functionality a Data Exchange Point describes if a referenced specification element is relevant for the Data Exchange Point. If [inScope](#page-105-3)==true, then the specification element is relevant. (e.g. a requirement needs to be fullfilled, a constraint is enabled, an attribute shall exist, ...). If [inScope](#page-105-3)==false, then the specification element is not relevant. (e.g. a requirement does not apply, a constraint is disabled, it is not relevant if an attribute exists, ...)c*[\(RS\\_STDT\\_00103,](#page-15-5) [RS\\_STDT\\_00106,](#page-15-9) [RS\\_-](#page-16-3)*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Common

*Note* This class defines if a specification element is relevant within the context of this data exchange point.

<span id="page-105-3"></span>inScope Boolean 0..1 attr indicates, if a specification element is relevant for this

**Table 8.5: SpecElementScope**

106 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

data exchange point. It is relevant if inScope==true. It is

not relevant or don't care if inScope=false.

*Base ARObject*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*, *[SpecElementReference](#page-103-2) Subclasses [DataFormatElementScope](#page-112-4)*, [DocumentElementScope,](#page-117-1) [SpecificationDocumentScope](#page-117-2)

«atpMixed» DocumentationBlock

<span id="page-105-0"></span>**8.2.4 Scoping of Specification Elements**

SpecElementScope

SpecElementReference + alternativeName: String [0..1]

MultilanguageReferrable Identifiable + category: CategoryString [0..1] + uuid: String [0..1]

+ inScope: Boolean [0..1]

*[STDT\\_00108,](#page-16-3) [RS\\_STDT\\_00109\)](#page-16-4)*

*Class SpecElementScope* (abstract)

*Attribute Type Mult. Kind Note*

<span id="page-105-2"></span>Patterns

«enumeration» SeverityEnum

RestrictionWithSeverity + severity: SeverityEnum

> «enumeration» FullBindingTimeEnum blueprintDerivationTime systemDesignTime codeGenerationTime preCompileTime linkTime postBuild

«primitive» Limit + intervalType: IntervalTypeEnum [0..1]

«enumerati... IntervalTypeEnum

Attributes + closed + open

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

<span id="page-106-1"></span>**[TPS\_STDT\_00126] Definition: Data Format Elements** dData Format Elements are Meta-Classes, Meta-Attributes, Constraints and Special Data

107 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-106-0"></span>**8.2.5 Tailoring of Data Format Elements**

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

<span id="page-107-1"></span>**[TPS\_STDT\_00186] Scope and Restrictions of Data Format Elements** dA [DataFormatElementScope](#page-112-4) defines if a Data Format Element is relevant for the Data Exchange Point. If [inScope](#page-105-3) == true then restrictions with severity specify

<span id="page-107-3"></span>**[TPS\_STDT\_00172] Purpose of [RestrictionWithSeverity](#page-107-6)** dA [Restriction-](#page-107-6)[WithSeverity](#page-107-6) defines constraints on the model. The severity describes the severity

<span id="page-107-2"></span>**[TPS\_STDT\_00173] Purpose of [ValueRestrictionWithSeverity](#page-108-0)** dA [ValueR](#page-108-0)[estrictionWithSeverity](#page-108-0) defines constraints on the value of a simple attribute

<span id="page-107-0"></span>**[TPS\_STDT\_00174] Purpose of [MultiplicityRestrictionWithSeverity](#page-108-1)** dA [MultiplicityRestrictionWithSeverity](#page-108-1) specifies the valid number of occurrences of an element in the current context.c*[\(RS\\_STDT\\_00106,](#page-15-9) [RS\\_STDT\\_00110\)](#page-16-7)*

<span id="page-107-4"></span>**[TPS\_STDT\_00175] Purpose of [VariationRestrictionWithSeverity](#page-109-0)** dA [VariationRestrictionWithSeverity](#page-109-0) specifies constraints on the usage of vari-

<span id="page-107-5"></span>**[TPS\_STDT\_00176] Context specific Tailoring** dThe tailoring of a Meta Class can

• conditions that depend for instance on attribute values (e.g. the value of

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Common

*Note* A restriction that has a severity. The severity describes the severity level that is reported in case the

*Subclasses* [ConstraintTailoring,](#page-136-5) [MultiplicityRestrictionWithSeverity,](#page-108-1) [SdgTailoring,](#page-138-3) [UnresolvedReferenceRestriction](#page-241-1) [WithSeverity,](#page-241-1) [ValueRestrictionWithSeverity,](#page-108-0) [VariationRestrictionWithSeverity](#page-109-0)

<span id="page-107-7"></span>severity [SeverityEnum](#page-108-2) 1 attr Severity level that is reported in case the restriction is

**Table 8.6: RestrictionWithSeverity**

108 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

violated.

additional constraints and their severity.c*[\(RS\\_STDT\\_00106,](#page-15-9) [RS\\_STDT\\_00114\)](#page-16-5)*

level that is reported in case the restriction is violated.c*[\(RS\\_STDT\\_00114\)](#page-16-5)*

mat.c*[\(RS\\_STDT\\_00106,](#page-15-9) [RS\\_STDT\\_00114\)](#page-16-5)*

(string, integer, float).c*[\(RS\\_STDT\\_00113\)](#page-16-6)*

*Class RestrictionWithSeverity* (abstract)

restriction is violated.

*Attribute Type Mult. Kind Note*

<span id="page-107-6"></span>Patterns

optionally depend on

"category")

*Base ARObject*

c*[\(RS\\_STDT\\_00125\)](#page-16-8)*

ation and on the valid binding times.c*[\(RS\\_STDT\\_00125\)](#page-16-8)*

• the role by which an object is aggregated or referenced and

*Enumeration* **SeverityEnum**

*Literal Description*

*Note* Definition of severity levels.

*Class* **ValueRestrictionWithSeverity**

FormatTailoring

evaluate to true.

*Class AbstractValueRestriction* (abstract)

*Class* **MultiplicityRestrictionWithSeverity**

FormatTailoring

*Base ARObject*

error Something is not right. High risk of interoperability issues. **Tags:**atp.EnumerationLiteralIndex=2

<span id="page-108-2"></span>**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Base ARObject*, *[AbstractValueRestriction](#page-108-3)*, *[RestrictionWithSeverity](#page-107-6)*

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint

warning Something might be wrong depending on the context. Medium risk of interoperability issues.

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* Specifies valid values of primitive data types. A value is valid if all rules defined by this ValueRestriction

<span id="page-108-3"></span>**Table 8.8: ValueRestrictionWithSeverity**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ModelRestrictionTypes *Note* Restricts primitive values. A value is valid if all rules that are defined by this restriction evaluate to true.

<span id="page-108-7"></span><span id="page-108-5"></span>max [Limit](#page-223-2) 0..1 attr Specifies the upper bounds for numeric values. maxLength PositiveInteger 0..1 attr Specifies the maximum number of characters of textual

<span id="page-108-8"></span><span id="page-108-6"></span>min [Limit](#page-223-2) 0..1 attr Specifies the lower bounds for numeric values. minLength PositiveInteger 0..1 attr Specifies the minimal number of characters of textual

<span id="page-108-4"></span>pattern RegularExpression 0..1 attr Defines the exact sequence of characters that are

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* Restriction that specifies the valid number of occurrences of an element in the current context.

*Base ARObject*, *[AbstractMultiplicityRestriction](#page-109-1)*, *[RestrictionWithSeverity](#page-107-6)*

**Table 8.9: AbstractValueRestriction**

5

109 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

values.

values.

<span id="page-108-1"></span>acceptable.

*Subclasses* [PrimitiveAttributeCondition,](#page-124-1) *SdgAbstractPrimitiveAttribute*, [ValueRestrictionWithSeverity](#page-108-0)

<span id="page-108-0"></span>**Table 8.7: SeverityEnum**

info Something was found that is worth mentioning. Low risk of interoperability issues.

occur. If this primitive attribute is not set, then the object

occur. If this primitive attribute is not set, then there is no

restricted. Note: The use of 'upperMultiplicityInfinite' and

limit with respect to the maximum occurrence.

<span id="page-109-0"></span>'upperMultiplicity' is mutual exclusive.

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=10

Point at this location.

4

<span id="page-109-1"></span>**Table 8.10: MultiplicityRestrictionWithSeverity**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ModelRestrictionTypes *Note* Restriction that specifies the valid number of occurrences of an element in the current context.

<span id="page-109-4"></span>lowerMultiplicity PositiveInteger 0..1 attr Specifies the minimal number of times an object shall

upperMultiplicity PositiveInteger 0..1 attr Specifies the maximum number of times an object may

**Table 8.11: AbstractMultiplicityRestriction**

<span id="page-109-2"></span>**Table 8.12: VariationRestrictionWithSeverity**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ModelRestrictionTypes

[FullBindingTimeEnum](#page-110-3) \* attr List of valid binding times.

*Subclasses* SdgAggregationWithVariation, SdgForeignReferenceWithVariation, SdgPrimitiveAttributeWithVariation,

<span id="page-109-6"></span>variation Boolean 0..1 attr Defines if the AUTOSAR model may define a Variation

**Table 8.13: AbstractVariationRestriction**

110 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* Defines constraints on the usage of variation and on the valid binding times.

*Note* Defines constraints on the usage of variation and on the valid binding times.

*Base ARObject*, *[AbstractVariationRestriction](#page-109-2)*, *[RestrictionWithSeverity](#page-107-6)*

*Attribute Type Mult. Kind Note* – – – – –

[VariationRestrictionWithSeverity](#page-109-0) *Attribute Type Mult. Kind Note*

is optional.

<span id="page-109-3"></span>Boolean 0..1 attr This explicitly specifies, that the upper multiplicity is NOT

*Class* **MultiplicityRestrictionWithSeverity**

*Class AbstractMultiplicityRestriction* (abstract)

*Class* **VariationRestrictionWithSeverity**

FormatTailoring

*Class AbstractVariationRestriction* (abstract)

*Base ARObject*

<span id="page-109-7"></span>validBinding Time

*Base ARObject*

<span id="page-109-5"></span>upperMultiplicity Infinite

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Subclasses [AttributeCondition](#page-122-0)*, [MultiplicityRestrictionWithSeverity,](#page-108-1) *SdgAttribute*

*Enumeration* **FullBindingTimeEnum**

code)

systemDesignTime • Designing the VFB.

<span id="page-110-0"></span>**8.2.6 Effective vs. Serialized Profile**

<span id="page-110-1"></span>**[TPS\_STDT\_00105] Serialized Profile** d

<span id="page-110-2"></span>**[TPS\_STDT\_00106] Effective Profile** d

(see section [8.5\)](#page-140-2)

of a Profile that provides

*Literal Description*

blueprintDerivation

codeGeneration

Time

Time

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ModelRestrictionTypes

*Note* This enumeration specifies the BindingTimes that can be used in AUTOSAR models.

<span id="page-110-3"></span>The point in time when an object is created from a blueprint.

• Coding by hand, based on requirements document. • Tool based code generation, e.g. from a model.

• Only code for the selected variant(s) is actually generated.

postBuild PostBuild is the binding time which is bound latest at startup of the ECU. In other words this is everything between creation of the executable program and startup of the ECU.

preCompileTime This is typically the C-Preprocessor. Exclude parts of the code from the compilation process, e.g.,

• SWC Prototypes and the Connections between SWCprototypes.

**Table 8.14: FullBindingTimeEnum**

The Serialized Profile of Data Exchange Point is the ARXML Description of a Profile of Data Exchange Points. This ARXML representation shall explicitly specify the parts of a Profile that deviate from the default values. It may explicitly specify values that do not deviate from the default values.c*[\(RS\\_STDT\\_00120\)](#page-16-9)*

The Effective Profile of Data Exchange Point is a logical representation

111 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

• a scope for all AUTOSAR Specifications and their elements and

• Designing the Communication Matrix and Data Mapping

• Software Component types (PortInterfaces).

• ECUs and interconnecting Networks

linkTime Configure what is included in object code, and what is omitted Based on which variant(s) are selected

E.g. for modules that are delivered as object code (as opposed to those that are delivered as source

because they are not required for the selected variant, because they are incompatible with the selected variant, because they require resources that are not present in the selected variant. Object code is only generated for the selected variant(s). The code that is excluded at this stage code will

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=4

**Tags:**atp.EnumerationLiteralIndex=5

not be available at later stages. **Tags:**atp.EnumerationLiteralIndex=3

• Designing the Topology

**Tags:**atp.EnumerationLiteralIndex=1

• The model may contain variants.

• a tailoring and restrictions for each Meta Class and Attribute,

of a dedicated AUTOSAR revision. It is calculated by applying the default values that are described in section 8.5 whenever the given profile does not explicitly specify a

[desc](#page-220-2) and [introduction](#page-220-0) of the [SpecElementScope](#page-105-2) objects can be used to docu-

A [DocumentElementScope](#page-117-1) can reference multiple [DataFormatElementRefer](#page-112-3)[ence](#page-112-3)s in order to document that it is the rationale for the referenced tailorings.c*[\(RS\\_-](#page-16-10)*

> SpecElementScope DocumentElementScope

> > SpecElementScope

AttributeTailoring RestrictionWithSeverity

SdgTailoring

RestrictionWithSeverity ConstraintTailoring

DataFormatElementScope

**Figure 8.12: Shared Rationale**

112 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

SpecElementReference DataFormatElementReference

+tailoring 0..\*

ClassTailoring

ConcreteClassTailoring + validationRoot: Boolean [0..1]

ClassTailoring AbstractClassTailoring

ment why something is in scope or tailored in a specific way.c*[\(RS\\_STDT\\_00115\)](#page-16-10)*

Constraint, etc.

value.c*[\(RS\\_STDT\\_00120\)](#page-16-9)*

For details see section [8.5.](#page-140-2)

*[STDT\\_00115\)](#page-16-10)*

<span id="page-111-0"></span>**8.2.7 Documentation of Rationales**

<span id="page-111-2"></span>**[TPS\_STDT\_00170] Local documentation of Rationale** d

<span id="page-111-1"></span>**[TPS\_STDT\_00168] Share documentation of Rationale** d

*Class DataFormatElementReference* (abstract)

*Subclasses* [AbstractClassTailoring,](#page-121-0) *[DataFormatElementScope](#page-112-4) Attribute Type Mult. Kind Note* – – – – –

*Class DataFormatElementScope* (abstract)

FormatTailoring

Exchange Point.

<span id="page-112-0"></span>**8.2.8 Validation Semantics**

in [\[7\]](#page-8-6).

[Handling](#page-131-1).

c*[\(RS\\_STDT\\_00111\)](#page-16-11)*

*[ElementReference](#page-103-2)*, *[SpecElementScope](#page-105-2)*

*Attribute Type Mult. Kind Note* – – – – –

AUTOSAR Model with a profile assumes that:

• Variation is bound (temporarily).

*Subclasses [AttributeTailoring](#page-128-3)*, [ConcreteClassTailoring,](#page-123-0) [ConstraintTailoring,](#page-136-5) [SdgTailoring](#page-138-3)

<span id="page-112-3"></span>Patterns

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Common

<span id="page-112-4"></span>**Table 8.15: DataFormatElementReference**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* This class specifies if a Meta Class, Meta Attribute, Constraint or SdgDef is relevant for the Data

*Base ARObject*, *[DataFormatElementReference](#page-112-3)*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*, *[Spec](#page-103-2)*

**Table 8.16: DataFormatElementScope**

<span id="page-112-2"></span>**[TPS\_STDT\_00127] Validation Environment** dThe evaluation of the compliance of an

• The model is loaded and merged according to the splitable rules as defined

• Default values that are standardized by AUTOSAR are applied according to the strategy defined in [PrimitiveAttributeTailoring](#page-131-0).[defaultValue-](#page-131-1)

<span id="page-112-1"></span>**[TPS\_STDT\_00129] Semantics of [DataFormatElementScope](#page-112-4) with [in-](#page-105-3)[Scope](#page-105-3)==true** dIf [inScope](#page-105-3) of [DataFormatElementScope](#page-112-4) is true then all attached restrictions are enabled otherwise they are disabled. E.g. If a meta class is out of scope, then the AUTOSAR model may contain an instance of that meta class. However

this instance is not subject of validation.c*[\(RS\\_STDT\\_00106,](#page-15-9) [RS\\_STDT\\_00121\)](#page-16-2)*

Figure [8.13](#page-113-1) visualizes the semantics of the scope of [DataFormatElementScope](#page-112-4).

113 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Note* Superclass of all references to specification elements that have direct impact on the data exchange

format (Meta-Classes, Meta-Attributes, constraints, SdgDefs) *Base ARObject*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*, *[SpecElementReference](#page-103-2)*

AUTOSAR Model

x

in Scope

x

in Scope out of Scope

<span id="page-113-1"></span>**Figure 8.13: Example of AUTOSAR Model with Scoping.**

<span id="page-113-0"></span>**[TPS\_STDT\_00130] Navigation strategy for validation** dThe evaluation of the restrictions that are enabled or implied by the profile focuses on the subset of the AUTOSAR Model that is reachable from one or more validationRoot objects using the following navigation strategy. In contrast to the scoping based on meta classes and attributes as described in [\[TPS\\_STDT\\_00129\]](#page-112-1) this navigation strategy allows to collect all objects in the current model that are actually used directly or indirectly by the instances of [ConcreteClassTailoring](#page-123-0)s with [inScope](#page-105-3)==true. E.g. It can be used to differentiate interfaces that are used from interfaces that are not used. Interfaces that

are not used may contain errors while interfaces that are used should be valid.

the selection of one or more elements that are subject of validation.

• Start with an instance of a Meta-Class that is specified as a root element for the validation ([ConcreteClassTailoring](#page-123-0).[validationRoot](#page-123-1)==true). If there are more than one validationRoot elements, then the validating tool should support

114 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

x

x

x

instance of Class

reference

aggregation or attribute

• Follow the aggregations if the following preconditions evaluate to true:

1. The aggregation is in scope and the aggregation is not explicitly excluded ([AggregationTailoring](#page-133-3).[inScope](#page-105-3)==true AND [AggregationTailor-](#page-133-3)

[ing](#page-133-3).[multiplicityRestriction](#page-128-4).[upperMultiplicity](#page-109-3)!=0) AND

([ConcreteClassTailoring](#page-123-0).[inScope](#page-105-3)==true AND [Concrete-](#page-123-0)[ClassTailoring](#page-123-0).[multiplicityRestriction](#page-128-4).[upperMultiplic-](#page-109-3)

([ReferenceTailoring](#page-135-4).[inScope](#page-105-3)==true AND [ReferenceTailoring](#page-135-4)[.](#page-128-4)

([ConcreteClassTailoring](#page-123-0).[inScope](#page-105-3)==true AND [Concrete-](#page-123-0)[ClassTailoring](#page-123-0).[multiplicityRestriction](#page-128-4).[upperMultiplic-](#page-109-3)

2. The aggregated object is in scope and it is not explicitly excluded

[multiplicityRestriction](#page-128-4).[upperMultiplicity](#page-109-3)!=0) AND

Figure [8.14](#page-115-3) shows an example of the application of the aforementioned navigation

115 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

2. The referneced object is in scope and and not explicitly excluded

• Follow the references if the following preconditions evaluate to true:

1. The reference is in scope and it is not explicitly excluded

[ity](#page-109-3)!=0)

[ity](#page-109-3)!=0)

c*[\(RS\\_STDT\\_00107\)](#page-15-10)*

strategy.

AUTOSAR Model

validationRoot

0..0 0..0

x

in scope but not reachable

0..0

0..0

**Figure 8.14: Example of AUTOSAR Model with Scoping (Elements that are reachable**

<span id="page-115-1"></span>**[TPS\_STDT\_00156] Purpose of [SpecificationScope](#page-116-2)** dThe [Specification-](#page-116-2)[Scope](#page-116-2) specifies the subset of AUTOSAR Specifications and AUTOSAR specification elements that is relevant for this [DataExchangePoint](#page-99-0).c*[\(RS\\_STDT\\_-](#page-15-4)*

<span id="page-115-2"></span>**[TPS\_STDT\_00188] Purpose of [SpecificationDocumentScope](#page-117-2)** dThe [Speci](#page-117-2)[ficationDocumentScope](#page-117-2) if an AUTOSAR or custom specification is in scope of this [DataExchangePoint](#page-99-0). Autosar specifications are identified by their title. Custom specifications are referenced by [SpecificationDocumentScope](#page-117-2).[customDoc-](#page-117-3)

116 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

in Scope

x

in scope and reachable

x

out of scope

x

x

instance of Class

<span id="page-115-3"></span>reference

**during validation are marked green)**

<span id="page-115-0"></span>**8.3 Scoping of Specifications**

*[00102,](#page-15-4) [RS\\_STDT\\_00103\)](#page-15-5)* (See [8.15\)](#page-116-3)

[umentation](#page-117-3).c*[\(RS\\_STDT\\_00102,](#page-15-4) [RS\\_STDT\\_00103\)](#page-15-5)*

aggregation or attribute

<span id="page-116-1"></span>**[TPS\_STDT\_00187] Purpose of [DocumentElementScope](#page-117-1)** dThe [DocumentEle](#page-117-1)[mentScope](#page-117-1) specifies if an element in an AUTOSAR or custom specification is relevant for this [DataExchangePoint](#page-99-0). Elements of Autosar Specifications are identified by their Id (e.g. TPS\_STDT\_00187) that is composed according to [\[TPS\\_STDT\\_00042\]](#page-24-0) or its name if the specification element is a SPEM Work Definition or SPEM Work Product in the Methodology specification [\[18\]](#page-9-0). Custom elements are referenced by [DocumentElementScope](#page-117-1).[customDocumentElement](#page-117-4).c*[\(RS\\_STDT\\_00102,](#page-15-4) [RS\\_-](#page-15-5)*

<span id="page-116-0"></span>**[TPS\_STDT\_00123] Guidance on how to specify [SpecificationDocu](#page-117-2)[mentScope](#page-117-2) and [DocumentElementScope](#page-117-1)** dWhen specifying the [Specifi](#page-117-2)[cationDocumentScope](#page-117-2)s and [DocumentElementScope](#page-117-1)s of a Data Exchange Point then the author should focus on Autosar Specifcations and Specification Elements that describe the current status of the data and on the description of how the data will be used after data exchange.c*[\(RS\\_STDT\\_00102,](#page-15-4) [RS\\_STDT\\_00103\)](#page-15-5)*

For example, a Profile of Data Exchange Point should refer to the Autosar Specification "Methodology" [\[18\]](#page-9-0) and should refer to a deliverable. Additionally, it should describe which follow-up activities are intended to be performed based

However, the author does not need to describe how the deliverable was produced.

SpecificationDocumentScope

<span id="page-116-2"></span>**Figure 8.15: Overview SpecificationScope**

5

117 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-116-3"></span>0..\*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchange

CommonPatterns::SpecElementScope

+documentElementScope

0..\*

CommonPatterns:: SpecElementReference + alternativeName: String [0..1]

Identifiable

+ inScope: Boolean [0..1]

DocumentElementScope +specificationDocumentScope

*[STDT\\_00103\)](#page-15-5)*

on that deliverable.

SpecificationScope

*Class* **SpecificationScope**

*Base ARObject*

Point::SpecificationScope

*Note* Specification of the relevant subset of Autosar specifications.

\* aggr The Autosar or custom specifications that contain that are considered in this Data Exchange Point.

\* aggr An element with a name or ID that is specified in the

\* ref Data Format Element that is implied by this element in the specification. Used to share one rationale for more

Spcification Document.

definition or activity is in scope of this data exchange point. The DocumentElementScope may reference all specification elements that have a name or ID. The only exception are Meta Classes, Meta Attribute and constraints which are handled in the Data Format Tailoring section of the Profile of Data Exchange

Elements of Autosar specification documents are referenced via their ID (requirement, specification

[Traceable](#page-29-0) 0..1 ref Reference to a custom defined specification element.

tailorings.

4

<span id="page-117-2"></span>**Table 8.17: SpecificationScope**

*Note* Represents a standardized or custom specification document such as Software Component Template,

*Base ARObject*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*, *[SpecElementReference](#page-103-2)*, *[SpecElement](#page-105-2)*

<span id="page-117-3"></span>[Documentation](#page-209-1) 0..1 ref reference to a custom defined specification.

<span id="page-117-1"></span>**Table 8.18: SpecificationDocumentScope**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchange

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchange

items) or name (deliverable, artifact, task definition or activity)

*Note* Specifies if a specification element such as a requirement, specification, deliverable, artifact, task

*Base ARObject*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*, *[SpecElementReference](#page-103-2)*, *[SpecElement](#page-105-2)*

**Table 8.19: DocumentElementScope**

118 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Main Requirements, Specification of Communication, etc. Autosar specifications are referenced via their title.

*Class* **SpecificationScope**

[Scope](#page-117-2)

*Class* **SpecificationDocumentScope**

*[Scope](#page-105-2)*

[Scope](#page-117-1)

*Class* **DocumentElementScope**

Point.

*[Scope](#page-105-2)*

tailoring [DataFormatElement](#page-112-3)

<span id="page-117-0"></span>**8.3.1 Addition Constraints**

[Reference](#page-112-3)

specification Document Scope

custom Documentation

<span id="page-117-4"></span>custom Document Element

None

document ElementScope

*Attribute Type Mult. Kind Note*

[SpecificationDocument](#page-117-2)

Point::SpecificationScope

*Attribute Type Mult. Kind Note*

[DocumentElement](#page-117-1)

Point::SpecificationScope

*Attribute Type Mult. Kind Note*

> DataFormatElementScope AttributeTailoring

DataFormatElementScope RestrictionWithSeverity SdgTailoring

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

0..\*

+constraintTailoring

0..\*

+constraintTailoring

+sdgTailoring 0..\*

+attributeTailoring

0..1

0..1

0..\*

+multiplicityRestriction

+variationRestriction

<span id="page-118-0"></span>**8.4 Tailoring of Data Format Elements**

Scope) of the data exchange point.

• Declaration of completeness

point. This includes:

*[00116\)](#page-16-12)*

DataFormatTailoring

<span id="page-118-1"></span>**[TPS\_STDT\_00157] Purpose of [DataFormatTailoring](#page-208-2)** dThe [DataFormatTai](#page-208-2)[loring](#page-208-2) tailors the AUTOSAR Data Exchange Format for a specific data exchange

• Identification if meta-classes, attributes, constraints, or SDGs are relevant (in-

• Restriction of multiplicities, attribute values and use of variation

• Declaration on how to handle AUTOSAR defined default values

• Definition of the start element and navigation strategy during validation

+variationRestriction

+multiplicityRestriction

c*[\(RS\\_STDT\\_00106,](#page-15-9) [RS\\_STDT\\_00107,](#page-15-10) [RS\\_STDT\\_00108,](#page-16-3) [RS\\_STDT\\_00109,](#page-16-4) [RS\\_-](#page-16-7) [STDT\\_00110,](#page-16-7) [RS\\_STDT\\_00111,](#page-16-11) [RS\\_STDT\\_00113,](#page-16-6) [RS\\_STDT\\_00114,](#page-16-5) [RS\\_STDT\\_-](#page-16-12)*

0..1

0..1

DataFormatElementScope ConcreteClassTailoring + validationRoot: Boolean [0..1]

**Figure 8.16: Overview of DataFormatTailoring**

119 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+classContent 0..\*

Identifiable ClassContentConditional

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

• Specification of severities in case a rule is violated

• Specification of the structure of Special Data Group

ClassTailoring

DataFormatElementReference AbstractClassTailoring

+classTailoring 0..\*

<span id="page-119-0"></span>**8.4.1 Tailoring of Classes**

<span id="page-119-3"></span>**[TPS\_STDT\_00145] Purpose of [ClassTailoring](#page-122-1)** dThe [ClassTailoring](#page-122-1) tailors a Meta-Class with respect to the relevant attributes, applicable constraints, number of

<span id="page-119-2"></span>**[TPS\_STDT\_00109] AUTOSAR Standardized Concrete Meta-Classes** dAUTOSAR standardized concrete meta-classes are specified by concrete UML classes (abstract=false) that are not representing primitive types (no stereotype «primitive», «enumeration») in the AUTOSAR MetaModel [\[19\]](#page-9-1), sub-packages "M2::AUTOSAR DataFor-

The reference is established via the name of the UML classes.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

The reference is established via the name of the UML classes.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

all reachable instances of the class.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

<span id="page-119-5"></span>**[TPS\_STDT\_00177] Global [ClassTailoring](#page-122-1)** d[ClassTailoring](#page-122-1)s that are directly contained by [DataFormatTailoring](#page-208-2) are global [ClassTailoring](#page-122-1)s. If a global [ConcreteClassTailoring](#page-123-0) is [inScope](#page-105-3) then its tailorings and restrictions apply for

<span id="page-119-6"></span>**[TPS\_STDT\_00178] Role Specific [ClassTailoring](#page-122-1)** d[ClassTailoring](#page-122-1)s that are contained by [AggregationTailoring](#page-133-3).[typeTailoring](#page-133-4) or [ReferenceTailor](#page-135-4)[ing](#page-135-4).[typeTailoring](#page-135-5) are context specific [ClassTailoring](#page-122-1)s. Their tailorings and

• the object in the AUTOSAR model is aggregated or referenced by the specified

<span id="page-119-7"></span>**[TPS\_STDT\_00179] Conditional [ClassTailoring](#page-122-1)** dThe content model of a metaclass is tailored via one or more [ClassContentConditional](#page-123-2)s. Multiple [Class-](#page-123-2)

<span id="page-119-8"></span>**[TPS\_STDT\_00180] Invariant Content Model** dIf [condition](#page-123-3) does not exist, then the tailorings and restrictions defined by this [ClassContentConditional](#page-123-2) shall be

120 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[ContentConditional](#page-123-2)s may apply for a single object.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

applied for all instances within the current context.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

<span id="page-119-4"></span>**[TPS\_STDT\_00146] AUTOSAR Standardized Abstract Meta-Classes** dAUTOSAR standardized abstract meta-classes are specified by abstract UML classes (abstract=true) that are not representing primitive types (no stereotype «primitive», «enumeration») in the AUTOSAR Meta Model [\[19\]](#page-9-1), sub-packages "M2::AUTOSAR DataFor-

occurances, use of variation and the extensibility via Sdgs.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

<span id="page-119-1"></span>**8.4.1.1 Description**

mat" or "M2::MSR".

mat" or "M2::MSR".

restrictions are applicable if

role.

c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

• [inScope](#page-105-3) == true AND

See also examples [A.2,](#page-158-1) [A.3](#page-160-1) and [A.4.](#page-162-1)

> Identifiable SdgElementWithGid

> > Identifiable Paginateable Traceable RequirementsTracing:: TraceableText

+constraint 0..1

SpecialDataDef::SdgClass

+sdgClass 0..1

DataFormatElementScope AttributeTailoring

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

DataFormatElementScope RestrictionWithSeverity SdgTailoring

+ extendsMetaClass: MetaClassName [0..1]

+sdgConstraint 0..\*

+ caption: Boolean [0..1]

<span id="page-120-0"></span>**[TPS\_STDT\_00181] Conditional Content Model** dIf [condition](#page-123-3) is defined, then the restrictions defined by this [ClassContentConditional](#page-123-2) shall apply if that condition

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

121 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

AbstractMultiplicityRestriction

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

evaluates to true.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

See also example [A.5.](#page-164-1)

DataFormatElementReference AbstractClassTailoring

DataFormatElementScope ConcreteClassTailoring + validationRoot: Boolean [0..1]

+classContent 0..\*

0..1

0..1

+multiplicityRestriction

+variationRestriction

ClassTailoring

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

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

<span id="page-121-0"></span>**Figure 8.18: Overview of ClassContentConditional**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[ClassTailoring](#page-122-1)*, *[DataFormatElementReference](#page-112-3)*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*,

**Table 8.20: AbstractClassTailoring**

122 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

+attribute 1

AbstractMultiplicityRestriction AttributeCondition

AbstractCondition

*Class* **AbstractClassTailoring**

FormatTailoring

+condition 0..1

+condition 1

> TextualCondition + text: String

InvertCondition AbstractValueRestriction

*Note* Tailoring of abststract classes in the AUTOSAR meta-model

*[Referrable](#page-228-1)*, *[SpecElementReference](#page-103-2) Attribute Type Mult. Kind Note* – – – – –

Identifiable

ClassContentConditional

*Class AbstractCondition* (abstract)

*Class* **AggregationCondition**

FormatTailoring

condition.

*Class AttributeCondition* (abstract)

condition.

*Class ClassTailoring* (abstract)

Sdgs.

<span id="page-122-5"></span>[Conditional](#page-123-2)

*Base ARObject*

classContent [ClassContent](#page-123-2)

FormatTailoring

*Subclasses* [AbstractClassTailoring,](#page-121-0) [ConcreteClassTailoring](#page-123-0) *Attribute Type Mult. Kind Note*

FormatTailoring

*Base ARObject*

<span id="page-122-2"></span>FormatTailoring

*Note* A premise upon which the fulfillment of an agreement depends

*Subclasses [AttributeCondition](#page-122-0)*, [InvertCondition,](#page-124-2) [TextualCondition](#page-124-3) *Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[AbstractCondition](#page-122-2)*, *[AbstractMultiplicityRestriction](#page-109-1)*

*Attribute Type Mult. Kind Note* – – – – –

*Subclasses* [AggregationCondition,](#page-122-3) [PrimitiveAttributeCondition,](#page-124-1) [ReferenceCondition](#page-124-4)

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

<span id="page-122-3"></span>**Table 8.21: AbstractCondition**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

<span id="page-122-4"></span>aggregation [AggregationTailoring](#page-133-3) 1 ref The aggregation that has to be accepted by the

*Base ARObject*, *[AbstractCondition](#page-122-2)*, *[AbstractMultiplicityRestriction](#page-109-1)*, *[AttributeCondition](#page-122-0)*

*Note* The AggregationCondition evaluates to true, if the referenced aggregation is accepted by all rules of this

<span id="page-122-0"></span>**Table 8.22: AggregationCondition**

<span id="page-122-1"></span>**Table 8.23: AttributeCondition**

*Note* The ClassTailoring is an abstract class that allows the tailoring of its attributes, applicable constraints and

5

123 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* The AttributeCondition evaluates to true, if the referenced attribute is accepted by all rules of this

restrictions of this AggregationCondition

\* aggr Specifies the accepted / not accepted content of the

**Tags:**xml.sequenceOffset=30

ContentConditional

class. All rules apply that fullfill the condition of the Class

4

<span id="page-123-2"></span>**Table 8.24: ClassTailoring**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* Specifies the valid content of the class. The content can optionally depend on a condition. (E.g. value of

<span id="page-123-3"></span>condition [AbstractCondition](#page-122-2) 0..1 aggr The rules on the content of this class are enabled if the

<span id="page-123-8"></span>sdgTailoring [SdgTailoring](#page-138-3) \* aggr Specification of the applicable Special Data Group

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[ClassTailoring](#page-122-1)*, *[DataFormatElementReference](#page-112-3)*, *[DataFormatElementScope](#page-112-4)*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*, *[SpecElementReference](#page-103-2)*, *[SpecElementScope](#page-105-2)*

<span id="page-123-1"></span>validationRoot Boolean 0..1 attr Specification if this concrete Meta-Class is a root element

**Table 8.26: ConcreteClassTailoring**

124 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-123-0"></span>**Table 8.25: ClassContentConditional**

context.

[AttributeTailoring](#page-128-3) \* aggr Tailorings of the owned and inherited attributes of this Meta Classes

[ConstraintTailoring](#page-136-5) \* aggr Specification of tailorings of Constraints of that are owned

0..1 aggr Specifies the multiplicity of the class in the current

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=40

for validation. I.e.: The validation starts at an object of this concrete Meta-Class and continues by following all aggregations and references that are in scope of this

condition validates to true. **Tags:**xml.sequenceOffset=10

by this Meta Classes

Data Exchange Point. **Tags:**xml.sequenceOffset=10

0..1 aggr Specifies restrictions on the usage of variant handling. **Tags:**xml.sequenceOffset=20

*Class ClassTailoring* (abstract)

<span id="page-123-4"></span>[Severity](#page-109-0)

*Class* **ClassContentConditional**

*Class* **ConcreteClassTailoring**

FormatTailoring *Note* Tailoring of concrete meta classes.

*Attribute Type Mult. Kind Note*

FormatTailoring

attribute 'category')

*Base ARObject*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1) Attribute Type Mult. Kind Note*

<span id="page-123-5"></span>[MultiplicityRestriction](#page-108-1) [WithSeverity](#page-108-1)

[VariationRestrictionWith](#page-109-0)

multiplicity Restriction

variation Restriction

<span id="page-123-7"></span>attribute Tailoring

<span id="page-123-6"></span>constraint Tailoring

*Class* **InvertCondition**

FormatTailoring *Note* inverts the nested condition *Base ARObject*, *[AbstractCondition](#page-122-2)*

*Class* **PrimitiveAttributeCondition**

[Tailoring](#page-131-0)

FormatTailoring

FormatTailoring

language. *Base ARObject*, *[AbstractCondition](#page-122-2)*

<span id="page-124-0"></span>**8.4.1.2 Additional Constraints**

condition.

<span id="page-124-5"></span>attribute [PrimitiveAttribute](#page-131-0)

*Class* **ReferenceCondition**

*Class* **TextualCondition**

FormatTailoring

rules of this condition.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

condition [AbstractCondition](#page-122-2) 1 aggr The inverted condition

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

<span id="page-124-2"></span><span id="page-124-1"></span>**Table 8.27: InvertCondition**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* The PrimitiveAttributeCondition evaluates to true, if the referenced primitive attribute is accepted by all

*Base ARObject*, *[AbstractCondition](#page-122-2)*, *[AbstractMultiplicityRestriction](#page-109-1)*, *[AbstractValueRestriction](#page-108-3)*, *[AttributeCondition](#page-122-0)*

<span id="page-124-4"></span>**Table 8.28: PrimitiveAttributeCondition**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* The ReferenceCondition evaluates to true, if the referenced reference is accepted by all rules of this

<span id="page-124-6"></span>reference [ReferenceTailoring](#page-135-4) 1 ref The reference that has to be accepted by the restrictions

<span id="page-124-3"></span>**Table 8.29: ReferenceCondition**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

text String 1 attr Human language description of the condition.

*Note* Specifies additional conditions for one or more model elements. The condition is described using human

**Table 8.30: TextualCondition**

<span id="page-124-7"></span>**[constr\_2612] [shortName](#page-228-0) of [ConcreteClassTailoring](#page-123-0) shall match the name [o](#page-123-0)f an AUTOSAR specified concrete meta-class** d[shortName](#page-228-0) of [Concrete-](#page-123-0)

125 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Base ARObject*, *[AbstractCondition](#page-122-2)*, *[AbstractMultiplicityRestriction](#page-109-1)*, *[AttributeCondition](#page-122-0)*

1 ref The primitive attribute that has to be accepted by the restrictions of this PrimitiveAttributeCondition

of this ReferenceCondition

[ClassTailoring](#page-123-0) shall match the name of an AUTOSAR specified concrete meta-

<span id="page-125-0"></span>**[constr\_2613] [shortName](#page-228-0) of [AbstractClassTailoring](#page-121-0) shall match the name of an AUTOSAR specified abstract meta-class** d[shortName](#page-228-0) of [Abstract-](#page-121-0)[ClassTailoring](#page-121-0) shall match the name of an AUTOSAR specified abstract meta-

<span id="page-125-1"></span>**[constr\_2614] [PrimitiveAttributeCondition](#page-124-1).[attribute](#page-124-5) shall reference invariant owned [PrimitiveAttributeTailoring](#page-131-0), only** dThe following conditions

• The referenced [PrimitiveAttributeTailoring](#page-131-0) is owned by an [ClassCon](#page-123-2)[tentConditional](#page-123-2) that has no [condition](#page-123-3) (invariant class content) **AND**

• The [ClassContentConditional](#page-123-2) that owns the referenced [PrimitiveAt](#page-131-0)[tributeTailoring](#page-131-0) and the [ClassContentConditional](#page-123-2) that owns this [PrimitiveAttributeCondition](#page-124-1) are owned by the same [ClassTailoring](#page-122-1).

<span id="page-125-2"></span>**[constr\_2615] [AggregationCondition](#page-122-3).[aggregation](#page-122-4) shall reference invariant owned [AggregationTailoring](#page-133-3), only** dThe following conditions need to evaluate to

• The referenced [AggregationTailoring](#page-133-3) is owned by an [ClassContentCon-](#page-123-2)

• The [ClassContentConditional](#page-123-2) that owns the referenced [Aggregation-](#page-133-3)[Tailoring](#page-133-3) and the [ClassContentConditional](#page-123-2) that owns this [Aggrega-](#page-122-3)

<span id="page-125-3"></span>**[constr\_2616] [ReferenceCondition](#page-124-4).[reference](#page-124-6) shall reference invariant owned [ReferenceTailoring](#page-135-4), only** dThe following conditions need to evaluate to

• The referenced [ReferenceTailoring](#page-135-4) is owned by an [ClassContentCon-](#page-123-2)

• The [ClassContentConditional](#page-123-2) that owns the referenced [ReferenceTai](#page-135-4)[loring](#page-135-4) and the [ClassContentConditional](#page-123-2) that owns this [ReferenceCon-](#page-124-4)

<span id="page-125-4"></span>**[constr\_2617] [ClassTailoring](#page-122-1).[variationRestriction](#page-123-4) only applicable for «atpVariation» classes** dIf the tailored meta class is not marked with stereotype «atpVariation» then [ClassTailoring](#page-122-1).[variationRestriction](#page-123-4) shall not be defined.c

126 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[ditional](#page-123-2) that has no [condition](#page-123-3) (invariant class content) **AND**

[tionCondition](#page-122-3) are owned by the same [ClassTailoring](#page-122-1).

[ditional](#page-123-2) that has no [condition](#page-123-3) (invariant class content) **AND**

[dition](#page-124-4) are owned by the same [ClassTailoring](#page-122-1).

true for [AggregationCondition](#page-122-3).[aggregation](#page-122-4):

true for [ReferenceCondition](#page-124-4).[reference](#page-124-6):

need to evaluate to true for [PrimitiveAttributeCondition](#page-124-1).[attribute](#page-124-5):

class).c*()*

class).c*()*

c*()*

c*()*

c*()*

*()*

<span id="page-126-0"></span>**8.4.1.3 Additional Validation Semantics for Reachable Elements**

specified severity shall be created.c*[\(RS\\_STDT\\_00106,](#page-15-9) [RS\\_STDT\\_00121\)](#page-16-2)*

**[multiplicityRestriction](#page-123-5) with [validationRoot](#page-123-1)==true** d

**<SHORT-NAME>MyExchangePointSystem</SHORT-NAME>**

**<SHORT-NAME>System</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<VALIDATION-ROOT>true</VALIDATION-ROOT>**

**[multiplicityRestriction](#page-123-5) with [validationRoot](#page-123-1)==false** d

for all instances of this class.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

calculated.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

exactly one System.

**<DATA-EXCHANGE-POINT>**

**<DESC>**

**</DESC>**

**</CLASS-TAILORINGS> </DATA-FORMAT-TAILORING>**

**</DATA-EXCHANGE-POINT>**

**<DATA-FORMAT-TAILORING> <CLASS-TAILORINGS>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING>**

**</L-2>**

**element**

**<!-- -->**

<span id="page-126-3"></span>**[TPS\_STDT\_00163] Validation Semantics of [ConcreteClassTailoring](#page-123-0)** dIf [Con](#page-123-0)[creteClassTailoring](#page-123-0).[inScope](#page-105-3) = true then the restrictions that are defined for this class are evaluated. If the restrictions are violated then a validation message with the

<span id="page-126-4"></span>**[TPS\_STDT\_00182] Validation Semantics of [AbstractClassTailoring](#page-121-0)** d[Ab](#page-121-0)[stractClassTailoring](#page-121-0)s may be used in order to define restrictions that shall apply

<span id="page-126-1"></span>**[TPS\_STDT\_00107] Validation Semantics of global [ConcreteClassTailoring](#page-123-0)[.](#page-123-5)**

If the [ConcreteClassTailoring](#page-123-0) is directly aggregated by [DataFormatTailor](#page-208-2)[ing](#page-208-2).[classTailoring](#page-208-3) and [ConcreteClassTailoring](#page-123-0).[validationRoot](#page-123-1)==true then the [MultiplicityRestrictionWithSeverity](#page-108-1) is evaluated for all instances of the concrete meta class in the context of the complete model (not only the reachable elements). This evaluation can happen before the set of reachable elements is

Example [8.2](#page-126-5) specifies a [ConcreteClassTailoring](#page-123-0) of a class that is used as [val](#page-123-1)[idationRoot](#page-123-1) element. The Validation semantics is: the complete model shall contain

<span id="page-126-5"></span>**Listing 8.2: Example of Multiplicity Restriction of class that is used as validation root**

<span id="page-126-2"></span>**[TPS\_STDT\_00108] Validation Semantics of global [ConcreteClassTailoring](#page-123-0)[.](#page-123-5)**

[I](#page-208-2)f the [ConcreteClassTailoring](#page-123-0) is directly aggregated by [DataFormatTailor-](#page-208-2)

127 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<L-2 L=**"EN"**>The complete model shall contain exactly one** 'System'

[ing](#page-208-2).[classTailoring](#page-208-3) and [ConcreteClassTailoring](#page-123-0).[validationRoot](#page-123-1)==false then the [MultiplicityRestrictionWithSeverity](#page-108-1) is evaluated for each instance of a reference and aggregation individually. I.e. for all reachable instances of references and all reachable instances of aggregations that have a type which is identical to the tailored meta class, the number of referenced / contained objects which are an instance of the tailored meta class is determined and evaluated with respect to

Example [8.3](#page-127-1) specifies a [ConcreteClassTailoring](#page-123-0) of a class that is not used as

The validation semantics of the example is: In the set of reachable elements no instances of references to FlexrayFrames are allowed. Additionally, not instances of

Note that FlexrayFrames might exist in parts of the model that are not reachable

<span id="page-127-1"></span>**Listing 8.3: Example of Multiplicity Restriction of class that is not used as validation root**

the [MultiplicityRestrictionWithSeverity](#page-108-1).c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

aggregations that contain FlexrayFrames are allowed.

**<SHORT-NAME>MyExchangePointFlexray</SHORT-NAME>**

**<SHORT-NAME>FlexrayFrame</SHORT-NAME>**

**The set of reachable elements shall not contain**

**Note that FlexrayFrames might exist in parts of the model that are not reachable from the validation root element**. **</L-2>**

> **<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**0**</UPPER-MULTIPLICITY>**

<span id="page-127-0"></span>**[TPS\_STDT\_00113] Validation Semantics of [AbstractClassTailoring](#page-121-0).[multi-](#page-123-5)**

If the [AbstractClassTailoring](#page-121-0) is directly aggregated by [DataFormatTailor](#page-208-2)[ing](#page-208-2).[classTailoring](#page-208-3) then the [MultiplicityRestrictionWithSeverity](#page-108-1) is evaluated for each instance of a reference and aggregation individually. I.e. for all reachable instances of references and all reachable instances of aggregations which

128 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

[validationRoot](#page-123-1) element.

**<DATA-EXCHANGE-POINT>**

**<DESC>**

**any FlexrayFrames**.

**</DESC>**

**</CLASS-TAILORINGS> </DATA-FORMAT-TAILORING>**

**</DATA-EXCHANGE-POINT>**

**[plicityRestriction](#page-123-5)** d

**<DATA-FORMAT-TAILORING> <CLASS-TAILORINGS>**

**element**

**<!-- -->**

from selected validation root elements.

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING>**

**<L-2 L=**"EN"**>**

have a type which is a sub class of the tailored meta class, the number of referenced / contained objects which are an instance of the tailored meta class is determined and evaluated with respect to the [MultiplicityRestrictionWithSeverity](#page-108-1).c

<span id="page-128-2"></span>**[TPS\_STDT\_00144] Purpose of [AttributeTailoring](#page-128-3)** dThe [AttributeTailor](#page-128-3)[ing](#page-128-3) specifies if an owned or inherited AUTOSAR Attribute is in scope and defines

+variationRestriction

+subAttributeTailoring 0..\*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[DataFormatElementReference](#page-112-3)*, *[DataFormatElementScope](#page-112-4)*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0) [Referrable](#page-223-0)*, *[Referrable](#page-228-1)*, *[SpecElementReference](#page-103-2)*, *[SpecElementScope](#page-105-2)*

5

129 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-128-3"></span>**Figure 8.19: Overview of AttributeTailoring**

+multiplicityRestriction

0..1

0..1

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

PrimitiveAttributeTailoring + defaultValueHandling: DefaultValueApplicationStrategyEnum [0..1]

0..1 aggr Multiplicity restriction of the attribute

**Tags:**xml.sequenceOffset=10

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

which restrictions have to be considered.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

Identifiable ClassContentConditional

> DataFormatElementScope AttributeTailoring

+attributeTailoring 0..\*

ReferenceTailoring

*Subclasses* [AggregationTailoring,](#page-133-3) [PrimitiveAttributeTailoring,](#page-131-0) [ReferenceTailoring](#page-135-4)

*Attribute Type Mult. Kind Note*

<span id="page-128-4"></span>[MultiplicityRestriction](#page-108-1) [WithSeverity](#page-108-1)

*[\(RS\\_STDT\\_00106\)](#page-15-9)*

<span id="page-128-1"></span>**8.4.2.1 Description**

<span id="page-128-0"></span>**8.4.2 Tailoring of Attributes**

AggregationTailoring

*Class AttributeTailoring* (abstract)

*Note* Tailoring of Attributes

multiplicity Restriction FormatTailoring

4

**Table 8.31: AttributeTailoring**

<span id="page-129-5"></span>**[constr\_2618] ShortName of AttributeTailoring shall match owned or inherited attributes** dThe [shortName](#page-228-0) shall match the name of an attribute that is owned or inherited by the AUTOSAR meta-class which is identified by the [ClassTailoring](#page-122-1)

<span id="page-129-6"></span>**[constr\_2619] No [AttributeTailoring](#page-128-3) for Derived or Abstract Attributes** dNo [AttributeTailoring](#page-128-3)s are allowed for Attributes that are marked with

See [TPS\_GST\_00022] and [TPS\_GST\_00023] in [\[7\]](#page-8-6) for more details about the stereo-

<span id="page-129-7"></span>**[constr\_2624] [AttributeTailoring](#page-128-3).[variationRestriction](#page-129-4) only applicable for «atpVariation» attributes** dIf the tailored attribute is not marked with stereotype «atpVariation» then [AttributeTailoring](#page-128-3).[variationRestriction](#page-129-4) shall not be

<span id="page-129-3"></span>**[TPS\_STDT\_00159] Semantics of Attribute that is in Scope** dIf [AttributeTai](#page-128-3)[loring](#page-128-3).[inScope](#page-105-3) = true then the restrictions defined for the [AttributeTailoring](#page-128-3)

<span id="page-129-2"></span>**[TPS\_STDT\_00114] [MultiplicityRestrictionWithSeverity](#page-108-1) in the context**

• The [MultiplicityRestrictionWithSeverity](#page-108-1) that is aggregated via [AggregationTailoring](#page-133-3).[multiplicityRestriction](#page-128-4) evaluates the total

• The [MultiplicityRestrictionWithSeverity](#page-108-1) that is aggregated via [Ref](#page-135-4)[erenceTailoring](#page-135-4).[multiplicityRestriction](#page-128-4) evaluates the total number

• The [MultiplicityRestrictionWithSeverity](#page-108-1) that is aggregated via [ClassTailoring](#page-122-1).[multiplicityRestriction](#page-123-5) evaluates the total number of

130 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**of [ClassTailoring](#page-122-1) vs. [AggregationTailoring](#page-133-3)/[ReferenceTailoring](#page-135-4)** d

number of contained elements per instance of the tailored aggregation.

of referenced elements per instance of the tailored reference.

<span id="page-129-1"></span>**8.4.2.3 Additional Validation Semantics for Reachable Elements**

0..1 aggr Restrictions on the usage of variant handling. **Tags:**xml.sequenceOffset=20

*Class AttributeTailoring* (abstract)

<span id="page-129-4"></span>[Severity](#page-109-0)

<span id="page-129-0"></span>**8.4.2.2 Additional Constraints**

that owns this [AttributeTailoring](#page-128-3).c*()*

stereotypes <<atpDerived>> or <<atpAbstract>>.c*()*

types <<atpDerived>> and <<atpAbstract>>.

apply.c*[\(RS\\_STDT\\_00106,](#page-15-9) [RS\\_STDT\\_00121\)](#page-16-2)*

[VariationRestrictionWith](#page-109-0)

variation Restriction

defined.c*()*

aggregated or referenced elements that are an instance of the tailored class per

<span id="page-130-2"></span>**[TPS\_STDT\_00142] Purpose of [PrimitiveAttributeTailoring](#page-131-0)** dThe [Prim](#page-131-0)[itiveAttributeTailoring](#page-131-0) specifies if a owned or inherited Primitive Attribute is in scope. Additionally, it defines the handling of AUTOSAR specified de-

<span id="page-130-3"></span>**[TPS\_STDT\_00143] AUTOSAR Standardized Primitive Attributes of Meta-Class** dWithin the context of a given AUTOSAR meta-class all inherited and owned primitive attributes that are not marked with <<atpDerived>> or <<atpAbstract>> may be tailored. The reference to the primitive attribute is established via the name of the

Note: In the context of this specification a primitive attribute is a UML property that has a type that is marked with a stereotype <<primitive>> or <<enumeration>>.

131 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

instance of aggregation or reference.

<span id="page-130-0"></span>**8.4.3 Tailoring of Primitive Attributes**

fault values.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

primitive attribute.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

See also [\[TPS\\_STDT\\_00108\]](#page-126-2), [\[TPS\\_STDT\\_00112\]](#page-133-2) and example [A.2](#page-158-1)

c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

<span id="page-130-1"></span>**8.4.3.1 Description**

RestrictionWithSeverity

RestrictionWithSeverity

+valueRestriction 0..1

0..1 attr Specification of how to handle AUTOSAR defined default

\* aggr Tailors the attribute of a <<primitive>> data type.

MultiplicityRestrictionWithSeverity

AbstractVariationRestriction + validBindingTime: FullBindingTimeEnum [0..\*]

+ variation: Boolean [0..1]

<span id="page-131-0"></span>**Figure 8.20: Tailoring of Primitive Attributes**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* Tailoring of primitive attributes. Primitive attributes are attributes that have a type which is marked by the

**Table 8.32: PrimitiveAttributeTailoring**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

<span id="page-131-2"></span>5

132 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

values.

0..1 aggr The restriction of the attribute value.

*Base ARObject*, *[AttributeTailoring](#page-128-3)*, *[DataFormatElementReference](#page-112-3)*, *[DataFormatElementScope](#page-112-4)*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*, *[SpecElementReference](#page-103-2)*, *[SpecElementScope](#page-105-2)*

AbstractMultiplicityRestriction + lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

VariationRestrictionWithSeverity

RestrictionWithSeverity ValueRestrictionWithSeverity

AbstractValueRestriction

+ maxLength: PositiveInteger [0..1]

+ minLength: PositiveInteger [0..1] + pattern: RegularExpression [0..1]

+ max: Limit [0..1]

+ min: Limit [0..1]

DataFormatElementScope AttributeTailoring

PrimitiveAttributeTailoring + defaultValueHandling: DefaultValueApplicationStrategyEnum [0..1]

+subAttributeTailoring 0..\*

stereotype <<primitive>> or <<enumeration>>

*Attribute Type Mult. Kind Note*

[DefaultValueApplication](#page-131-2) [StrategyEnum](#page-131-2)

*Enumeration* **DefaultValueApplicationStrategyEnum**

FormatTailoring

<span id="page-131-3"></span>[PrimitiveAttribute](#page-131-0) [Tailoring](#page-131-0)

valueRestriction [ValueRestrictionWith](#page-108-0) [Severity](#page-108-0)

+variationRestriction

+multiplicityRestriction

0..1

0..1

«enumeration» DefaultValueApplicationStrategyEnum

*Class* **PrimitiveAttributeTailoring**

FormatTailoring

 noDefault defaultIfRevisionUpdate defaultIfUndefined

<span id="page-131-1"></span>defaultValue Handling

subAttribute Tailoring

4

*Note* Enumeration that describes how to handle AUTOSAR defined default values. If the strategy requires

defaultIfUndefined If the AUTOSAR model does not explicitly specify a value, then the apply the AUTOSAR defined

**Table 8.33: DefaultValueApplicationStrategyEnum**

<span id="page-132-6"></span>**[constr\_2620] [shortName](#page-228-0) of [PrimitiveAttributeTailoring](#page-131-0) shall be a primitive attribute in the referenced Baseline** dThe [shortName](#page-228-0) of [PrimitiveAt](#page-131-0)[tributeTailoring](#page-131-0) shall match the name of an AUTOSAR specified primitive at-

<span id="page-132-4"></span>**[TPS\_STDT\_00140] Purpose of [AggregationTailoring](#page-133-3)** dThe [Aggregation-](#page-133-3)[Tailoring](#page-133-3) specifies if an owned or inherited Aggregation is in scope.c*[\(RS\\_-](#page-15-9)*

<span id="page-132-5"></span>**[TPS\_STDT\_00141] AUTOSAR Standardized Aggregations of Meta-Class** dWithin the context of a given AUTOSAR meta-class all inherited and owned aggregations that are not marked with <<atpDerived>> or <<atpAbstract>> may be tailored.c*[\(RS\\_-](#page-15-9)*

Note: In the context of this specification an aggregation is a UML property that has a type that is NOT marked with a stereotype «primitive» or «enumeration» and aggrega-

133 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

default value before further validation or processing.

application of the AUTOSAR defined default value, then the value shall be added before further

If the AUTOSAR model is older than the Baseline of the Data Exchange Point and the older version did not yet support the attribute, then the AUTOSAR defined default value SHALL be applied before

*Enumeration* **DefaultValueApplicationStrategyEnum**

*Literal Description*

<span id="page-132-0"></span>**8.4.3.2 Additional Constraints**

No additional validation semantics.

<span id="page-132-2"></span>**8.4.4 Tailoring of Aggregations**

tion=AggegationKind::composite.

<span id="page-132-3"></span>**8.4.4.1 Description**

*[STDT\\_00106\)](#page-15-9)*

*[STDT\\_00106\)](#page-15-9)*

defaultIfRevision Update

validation or processing.

further validation or processing. **Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=0

tribute of the Meta-Class in the referenced Baseline.c*()*

<span id="page-132-1"></span>**8.4.3.3 Additional Validation Semantics for Reachable Elements**

noDefault do not apply the AUTOSAR defined default value

AbstractVariationRestriction RestrictionWithSeverity

AbstractMultiplicityRestriction RestrictionWithSeverity

MultiplicityRestrictionWithSeverity

VariationRestrictionWithSeverity

contained by this aggegation.

DataFormatElementScope

Identifiable ClassContentConditional

+multiplicityRestriction

+variationRestriction

<span id="page-133-3"></span>**Figure 8.21: Tailoring of Aggregations**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[AttributeTailoring](#page-128-3)*, *[DataFormatElementReference](#page-112-3)*, *[DataFormatElementScope](#page-112-4)*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*, *[SpecElementReference](#page-103-2)*, *[SpecElementScope](#page-105-2)*

<span id="page-133-4"></span>typeTailoring [ClassTailoring](#page-122-1) \* aggr Local class tailoring which is applied if the content is

**Table 8.34: AggregationTailoring**

<span id="page-133-5"></span>**[constr\_2621] The [shortName](#page-228-0) of [AggregationTailoring](#page-133-3) shall match the name of an AUTOSAR specified aggregation of the meta-class** dThe [shortName](#page-228-0) of [Ag](#page-133-3)[gregationTailoring](#page-133-3) shall match the name of an AUTOSAR specified aggregation

<span id="page-133-2"></span>**[TPS\_STDT\_00112] Validation Semantics of [ClassTailoring](#page-122-1).[multiplici](#page-123-5)[tyRestriction](#page-123-5) in the context of [AggregationTailoring](#page-133-3).[typeTailoring](#page-133-4)** d If the [ClassTailoring](#page-122-1) is directly aggregated by [AggregationTailoring](#page-133-3).[type-](#page-133-4)[Tailoring](#page-133-4) then the [MultiplicityRestrictionWithSeverity](#page-108-1) is evaluated for each instance the tailored aggregation individually. I.e. for each instance of the

134 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-133-1"></span>**8.4.4.3 Additional Validation Semantics for Reachable Elements**

+variationRestriction 0..1 +attributeTailoring 0..\*

0..1

0..1

+multiplicityRestriction 0..1

AttributeTailoring

ClassTailoring

+classContent 0..\*

+typeTailoring 0..\*

*Class* **AggregationTailoring**

<span id="page-133-0"></span>**8.4.4.2 Additional Constraints**

of the meta-class).c*()*

FormatTailoring

*Note* Tailoring of aggregations in the AUTOSAR meta-model

*Attribute Type Mult. Kind Note*

AggregationTailoring

tailored aggregation, the number of contained objects which are an instance of the tailored meta class is determined and evaluated with respect to the [Multiplici-](#page-108-1)

<span id="page-134-2"></span>**[TPS\_STDT\_00138] Purpose of [ReferenceTailoring](#page-135-4)** dThe [ReferenceTailor](#page-135-4)[ing](#page-135-4) specifies if an owned or inherited Reference is in scope.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

<span id="page-134-3"></span>**[TPS\_STDT\_00139] AUTOSAR Standardized References of Meta-Class** dWithin the context of a given AUTOSAR Meta-Class all inherited and owned references that are not marked with <<atpDerived>> or <<atpAbstract>> may be tailored. The reference to the reference is established via the name of the reference.c*[\(RS\\_STDT\\_-](#page-15-9)*

Note: in the context of this specification a reference is a UML property that has a type that is NOT marked with a stereotype «primitive» or «enumeration» and aggrega-

+multiplicityRestriction

0..1

+multiplicityRestriction 0..1

+variationRestriction

+unresolvedReferenceRestriction

**Figure 8.22: Tailoring of References**

135 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

0..1

+variationRestriction 0..1

0..1

AbstractVariationRestriction RestrictionWithSeverity

RestrictionWithSeverity

AbstractMultiplicityRestriction RestrictionWithSeverity

MultiplicityRestrictionWithSeverity

VariationRestrictionWithSeverity

UnresolvedReferenceRestrictionWithSeverity

DataFormatElementScope

Identifiable ClassContentConditional

AttributeTailoring

ClassTailoring

+classContent 0..\*

+attributeTailoring 0..\*

ReferenceTailoring

[tyRestrictionWithSeverity](#page-108-1).c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

See also example [A.3.](#page-160-1)

<span id="page-134-1"></span>**8.4.5.1 Description**

*[00106\)](#page-15-9)*

<span id="page-134-0"></span>**8.4.5 Tailoring of References**

tion=AggregationKind::none.

+typeTailoring 0..\*

*Class* **ReferenceTailoring**

unresolved Reference Restriction

meta-class).c*()*

*[\(RS\\_STDT\\_00121\)](#page-16-2)*

See also example [A.2.](#page-158-1)

FormatTailoring *Note* Tailoring of Non-Containment References.

*Attribute Type Mult. Kind Note*

<span id="page-135-6"></span><span id="page-135-5"></span>[UnresolvedReference](#page-241-1) [RestrictionWithSeverity](#page-241-1)

<span id="page-135-0"></span>**8.4.5.2 Additional Constraints**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[AttributeTailoring](#page-128-3)*, *[DataFormatElementReference](#page-112-3)*, *[DataFormatElementScope](#page-112-4)*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*, *[SpecElementReference](#page-103-2)*, *[SpecElementScope](#page-105-2)*

typeTailoring [ClassTailoring](#page-122-1) \* aggr Local class tailoring for content that is referenced by this

**Table 8.35: ReferenceTailoring**

<span id="page-135-7"></span>**[constr\_2622] The [shortName](#page-228-0) of [ReferenceTailoring](#page-135-4) shall match the name of an AUTOSAR specified reference of the meta-class** dThe [shortName](#page-228-0) of [Ref](#page-135-4)[erenceTailoring](#page-135-4) shall match the name of an AUTOSAR specified reference of the

<span id="page-135-3"></span>**[TPS\_STDT\_00169] Handling of unresolved references** dIf a reachable object defines an unresolved reference that is referenced by this [ReferenceTailoring](#page-135-4) then the [unresolvedReferenceRestriction](#page-135-6) specifies the severity of this violation.c

<span id="page-135-2"></span>**[TPS\_STDT\_00119] Validation Semantics of [ClassTailoring](#page-122-1).[multiplici](#page-123-5)[tyRestriction](#page-123-5) in the context of [ReferenceTailoring](#page-135-4).[typeTailoring](#page-135-5)** d If the [ClassTailoring](#page-122-1) is directly aggregated by [ReferenceTailoring](#page-135-4).[type-](#page-135-5)[Tailoring](#page-135-5) then the [MultiplicityRestrictionWithSeverity](#page-108-1) is evaluated for each instance of the tailored reference individually. I.e. for each instance of the tailored reference, the number of referenced objects which are an instance of the tailored meta class is determined and evaluated with respect to the [Multiplici-](#page-108-1)

136 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-135-1"></span>**8.4.5.3 Additional Validation Semantics for Reachable Elements**

[tyRestrictionWithSeverity](#page-108-1).c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

reference.

<span id="page-135-4"></span>0..1 aggr Specifies the severity of unresolved references.

> Identifiable Paginateable Traceable

RequirementsTracing:: TraceableText

+constraint

0..1

<span id="page-136-0"></span>**8.4.6 Tailoring of Constraints**

<span id="page-136-4"></span>**[TPS\_STDT\_00147] Purpose of [ConstraintTailoring](#page-136-5)** dThe [ConstraintTai](#page-136-5)[loring](#page-136-5) specifies if the referenced Constraint is enabled for this [DataExchange-](#page-99-0)

<span id="page-136-3"></span>**[TPS\_STDT\_00111] AUTOSAR Standardized Constraints** dConstraints are Specification Elements that have an ID that starts with 'constr\_'. A complete list of constraints is available in document AUTOSARModelConstraints [\[20\]](#page-9-2).c*[\(RS\\_STDT\\_00108,](#page-16-3) [RS\\_-](#page-16-13)*

Identifiable

<span id="page-136-5"></span>**Figure 8.23: Tailoring of Constraints**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[DataFormatElementReference](#page-112-3)*, *[DataFormatElementScope](#page-112-4)*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

constraint [TraceableText](#page-30-0) 0..1 ref Reference to custom specification of constraint.

*Note* Tailoring of constraints. If a constraint is in scope, then the severity defines its Error Severity Level. If it is

**Table 8.36: ConstraintTailoring**

137 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*[Referrable](#page-223-0)*, *[Referrable](#page-228-1)*, *[RestrictionWithSeverity](#page-107-6)*, *[SpecElementReference](#page-103-2)*, *[SpecElementScope](#page-105-2)*

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

ClassContentConditional

+classContent 0..\*

+constraintTailoring 0..\*

<span id="page-136-1"></span>**8.4.6.1 Description**

*[STDT\\_00122\)](#page-16-13)*

[Point](#page-99-0).c*[\(RS\\_STDT\\_00108\)](#page-16-3)*

*Class* **ConstraintTailoring**

<span id="page-136-2"></span>**8.4.6.2 Additional Constraints**

none

FormatTailoring

DataFormatTailoring ClassTailoring

+classTailoring 0..\*

+constraintTailoring

0..\*

not in scope, then the constraint is disabled.

*Attribute Type Mult. Kind Note*

<span id="page-137-0"></span>**8.4.6.3 Additional Validation Semantics for Reachable Elements**

<span id="page-137-3"></span>**[TPS\_STDT\_00125] Trigger for Evaluation of Constraints** d

*[\(RS\\_STDT\\_00108,](#page-16-3) [RS\\_STDT\\_00121\)](#page-16-2)*

*[00108,](#page-16-3) [RS\\_STDT\\_00121\)](#page-16-2)*

evaluation of the constraint:

correct trigger.

<span id="page-137-2"></span>**8.4.7.1 Description**

Class.c*[\(RS\\_STDT\\_00116\)](#page-16-12)*

*[STDT\\_00108,](#page-16-3) [RS\\_STDT\\_00121\)](#page-16-2)*

<span id="page-137-1"></span>**8.4.7 Tailoring of Special Data Groups**

<span id="page-137-4"></span>**[TPS\_STDT\_00164] Semantics of a Constraint that is out of Scope** dIf [Con](#page-136-5)[straintTailoring](#page-136-5).[inScope](#page-105-3) = false then the referenced constraint is disabled.c

<span id="page-137-5"></span>**[TPS\_STDT\_00165] Semantics of Constraint that is in Scope** dIf [Constraint-](#page-136-5)[Tailoring](#page-136-5).[inScope](#page-105-3) = true then the referenced constraint is evaluated.c*[\(RS\\_STDT\\_-](#page-16-3)*

The context in which a [ConstraintTailoring](#page-136-5) is specified defines the trigger for the

stances of the tailored meta class which fullfill the condition.

• If a [ConstraintTailoring](#page-136-5) is aggregated via [ClassContentConditional](#page-123-2)[.](#page-123-6) [constraintTailoring](#page-123-6) then the constraint is only evaluated for reachable in-

• If a [ConstraintTailoring](#page-136-5) is aggregated via [DataFormatTailoring](#page-208-2).[con](#page-208-4)[straintTailoring](#page-208-4) then no explicit hint on instances of classes which trigger the evaluation are provided. It is up to the tool implementer to decide on the

Therefore, the author of a Profile of Data Exchange Point should attach [ConstraintTailoring](#page-136-5)s to [ClassTailoring](#page-122-1)s whenever this is possible.c*[\(RS\\_-](#page-16-3)*

<span id="page-137-6"></span>**[TPS\_STDT\_00132] Purpose of [SdgTailoring](#page-138-3)** d[SdgTailoring](#page-138-3) specifies if a [SdgClass](#page-233-1) (Sdg with a specific gid and structure) may be added to a given Meta-

138 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Identifiable SdgElementWithGid

SdgClass

+ extendsMetaClass: MetaClassName [0..1]

+ caption: Boolean [0..1]

+sdgClass 0..\*

ARElement

+sdgClass 0..1

SdgDef tags atp.recommendedPackage = SdgDefs

<span id="page-138-3"></span>**Figure 8.24: Tailoring of Usage of Special Data Groups**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[DataFormatElementReference](#page-112-3)*, *[DataFormatElementScope](#page-112-4)*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

<span id="page-138-4"></span>sdgClass [SdgClass](#page-233-1) 0..1 ref Specification of the structure of the Special Data Group. **Table 8.37: SdgTailoring**

<span id="page-138-5"></span>**[constr\_2623] Referenced [SdgClass](#page-233-1) shall be part of a [SdgDef](#page-233-0) that is referenced by the [Baseline](#page-100-0)** dReferenced [SdgClass](#page-233-1) shall be part of a [SdgDef](#page-233-0) that is referenced

<span id="page-138-2"></span>**[TPS\_STDT\_00167] Semantics of SdgTailoring that is in scope** dIf [SdgTailor](#page-138-3)[ing](#page-138-3).[inScope](#page-105-3) == true then Sdg structure of instance of the tailored class shall be evaluated against the structure that is specified by the referenced [SdgClass](#page-233-1).c*[\(RS\\_-](#page-16-2)*

139 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

by the [Baseline](#page-100-0) of this Profile of Data Exchange Point.c*()*

<span id="page-138-1"></span>**8.4.7.3 Additional Validation Semantics for Reachable Elements**

*[Referrable](#page-223-0)*, *[Referrable](#page-228-1)*, *[RestrictionWithSeverity](#page-107-6)*, *[SpecElementReference](#page-103-2)*, *[SpecElementScope](#page-105-2)*

DataFormatElementScope RestrictionWithSeverity

*Note* Describes if the referenced Sdg may be attached to the current class.

*Attribute Type Mult. Kind Note*

Identifiable ClassContentConditional

SdgTailoring

ClassTailoring

+classContent 0..\*

+sdgTailoring 0..\*

*Class* **SdgTailoring**

FormatTailoring

<span id="page-138-0"></span>**8.4.7.2 Additional Constraints**

*[STDT\\_00121\)](#page-16-2)*

SdgElementWithGid

SdgAbstractPrimitiveAttribute

AbstractValueRestriction

+ maxLength: PositiveInteger [0..1]

+ minLength: PositiveInteger [0..1] + pattern: RegularExpression [0..1]

+ max: Limit [0..1]

+ min: Limit [0..1]

SdgPrimitiveAttribute

SdgPrimitiveAttributeWithVariation

<span id="page-139-0"></span>**8.4.8 Description of Special Data Group Definitions**

Identifiable SdgElementWithGid

+sdgConstraint 0..\*

Identifiable Paginateable Traceable TraceableText

SdgForeignReference

SdgClass

ARElement SdgDef

+ extendsMetaClass: MetaClassName [0..1]

0..1

SdgReference

SdgAggregationWithVariation

<span id="page-139-1"></span>**8.4.9 Description of Custom Constraints**

<span id="page-139-2"></span>**8.4.9.1 Description**

SdgElementWithGid

+ caption: Boolean [0..1]

+destSdg

+sdgClass 0..\*

+subSdg 0..1

GST\_00422] in [\[7\]](#page-8-6).

The Special Data Group Definition [SdgDef](#page-233-0) specifies the structure of special data group extensions. For a quick overview see figure [8.25.](#page-139-3) More detailed information is described in [TPS\_GST\_00374], [TPS\_GST\_00375], [TPS\_GST\_00421] and [TPS\_-

> Identifiable SdgAttribute

AbstractMultiplicityRestriction + lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

SdgElementWithGid

SdgAbstractForeignReference + destMetaClass: MetaClassName [0..1]

+attribute 0..\* {ordered}

SdgForeignReferenceWithVariation

<span id="page-139-3"></span>+ variation: Boolean [0..1]

**Figure 8.25: Special Data Group Definition**

Custom constraints are documented as [TraceableText](#page-30-0) with category==CONSTRAINT\_ITEM as defined in [\[TPS\\_STDT\\_00059\]](#page-23-0) and [\[constr\\_2540\]](#page-23-2)

140 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

AbstractVariationRestriction + validBindingTime: FullBindingTimeEnum [0..\*]

<span id="page-140-0"></span>**8.4.9.2 Additional Constraints**

<span id="page-140-1"></span>**8.4.9.3 Additional Validation Semantics for Reachable Elements**

<span id="page-140-2"></span>**8.5 Default Values in Profiles of Data Exchange Point**

the default values of the latest AUTOSAR releases.

• [inScope](#page-105-3) (see [\[TPS\\_STDT\\_00190\]](#page-141-2))

• [inScope](#page-105-3) (see [\[TPS\\_STDT\\_00195\]](#page-143-0))

c*[\(RS\\_STDT\\_00105,](#page-15-8) [RS\\_STDT\\_00106\)](#page-15-9)*

contained elements.

<span id="page-140-3"></span>**8.5.1 Default Values in [SpecificationScope](#page-116-2)**

• [validationRoot](#page-123-1) (see [\[TPS\\_STDT\\_00196\]](#page-141-3))

• [multiplicityRestriction](#page-123-5) (see [\[TPS\\_STDT\\_00197\]](#page-141-4))

• [multiplicityRestriction](#page-128-4) (see [\[TPS\\_STDT\\_00198\]](#page-143-1))

• [variationRestriction](#page-129-4) (see [\[TPS\\_STDT\\_00199\]](#page-144-0))

• [defaultValueHandling](#page-131-1) (see [\[TPS\\_STDT\\_00204\]](#page-146-0))

Additionally, it specifies the default values of [AttributeTailoring](#page-128-3)s:

<span id="page-140-4"></span>**[TPS\_STDT\_00192] Default Scope of AUTOSAR Specifications** d

• [variationRestriction](#page-123-4) (see [\[TPS\\_STDT\\_00200\]](#page-142-0))

This chapter describes rules for default values in Profile of Data Exchange Points which apply if a Profile does not explicitly specify that information. In addition to these rules AUTOSAR provides Baseline Profiles which explicity declare

<span id="page-140-5"></span>**[TPS\_STDT\_00191] Purpose of Baseline Profile of Data Exchange**

A Baseline Profile of Data Exchange Point is a Profile of Data Exchange Point that explicitly models the following default values of [ClassTai-](#page-122-1)

The following rules define the default scope of AUTOSAR Specifications and their

If [SpecificationDocumentScope](#page-117-2).[inScope](#page-105-3) is not explicitly specified for an

141 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

none

none

**Point** d

[loring](#page-122-1)s:

AUTOSAR Specification then that AUTOSAR Specification is considered as

Default value of [SpecificationDocumentScope](#page-117-2).[inScope](#page-105-3) is false.c*[\(RS\\_STDT\\_-](#page-15-4)*

Default value of [DocumentElementScope](#page-117-1).[inScope](#page-105-3) is [SpecificationDocu](#page-117-2)[mentScope](#page-117-2).[inScope](#page-105-3) of the AUTOSAR Specification that contains the element.c

The following rules define default scope and restrictions with respect to the Data For-

If [ConcreteClassTailoring](#page-123-0).[inScope](#page-105-3) is not explicitly specified for a Meta Class then instances of that Meta Class are considered as not relevant for the Data Ex-

Default value of [ConcreteClassTailoring](#page-123-0).[inScope](#page-105-3) is false.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

If [ConcreteClassTailoring](#page-123-0).[validationRoot](#page-123-1) is not explicitly specified for a Meta Class then instances of that Meta Class are no root elements for the vali-

Default value of [ConcreteClassTailoring](#page-123-0).[validationRoot](#page-123-1) is false.c*[\(RS\\_-](#page-15-9)*

142 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-141-4"></span>**[TPS\_STDT\_00197] Default [multiplicityRestriction](#page-123-5) of Meta Classes** d If attributes of [ClassTailoring](#page-122-1).[multiplicityRestriction](#page-123-5) are not explicitly specified for a Meta Class then the default values as defined in table [8.38](#page-142-1) apply by default. Note that the default values depend on the life cycle status of the Meta

<span id="page-141-3"></span>**[TPS\_STDT\_00196] Default Validation Root of concrete Meta Classes** d

<span id="page-141-1"></span>**[TPS\_STDT\_00193] Default Scope of AUTOSAR Specification Elements** d If [DocumentElementScope](#page-117-1).[inScope](#page-105-3) is not explicitly specified for an element in an AUTOSAR Specification then that element has the same scope as the AUTOSAR

not relevant for the Data Exchange Point.

*[00102,](#page-15-4) [RS\\_STDT\\_00103\)](#page-15-5)*

change Point by default.

dation by default.

*[STDT\\_00106\)](#page-15-9)*

mat.

Specification that contains it.

*[\(RS\\_STDT\\_00102,](#page-15-4) [RS\\_STDT\\_00103\)](#page-15-5)*

<span id="page-141-0"></span>**8.5.2 Default Values in [DataFormatTailoring](#page-208-2)**

<span id="page-141-2"></span>**[TPS\_STDT\_00190] Default Scope of concrete Meta Classes** d

Class (see also [TPS\_GST\_00051] in [\[7\]](#page-8-6)).c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

<span id="page-142-1"></span>**Life cycle status of concrete Meta** **Default value of [ClassTailoring](#page-122-1). [multiplicityRestric-](#page-123-5)** **Description**

**[tion](#page-123-5)**

**.[lowerMultiplicity](#page-109-4)**

**.[upperMultiplicity](#page-109-3)**

**.[upperMultiplicityInfinite](#page-109-5)**

**.[severity](#page-107-7)**

draft 0 0 n/a info Info Message if draft classes are used

valid 0 n/a true info No restrictions. Any number of this class may occur.

**Table 8.38: Default Multiplicity Restrictions of Meta Classes**

<span id="page-142-0"></span>**[TPS\_STDT\_00200] Default [variationRestriction](#page-123-4) of Meta Classes** d

If a meta class is marked with stereotype <<atpVariation>> (see [TPS\_GST\_- 00189] in [\[7\]](#page-8-6)) and attributes of [ClassTailoring](#page-122-1).[variationRestriction](#page-123-4) are not explicitly specified then the default values as defined in table [8.39](#page-143-2) apply by default.

143 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

obsolete 0 0 n/a warning Warning message if obsolete classes are used preliminary 0 0 n/a info Info Message if preliminary classes are used removed 0 0 n/a error Error Message if removed classes are used

**Class**

[1](#page-143-3)

Note that the default values depend on the vh.latestBindingTime of the Meta

blueprintDerivationTime, systemDesignTime error

blueprintDerivationTime, systemDesignTime, codeGenerationTime

blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime

blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime

blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime,

If [AttributeTailoring](#page-128-3).[inScope](#page-105-3) is not explicitly specified for a Meta Attribute then occurrences of that Attribute are considered as not relevant for the Data Ex-

<span id="page-143-1"></span>**[TPS\_STDT\_00198] Default [multiplicityRestriction](#page-128-4) of Meta Attributes** d If attributes of [AttributeTailoring](#page-128-3).[multiplicityRestriction](#page-128-4) are not explicitly specified for a Meta Attribute then the default values as defined in table [8.40](#page-144-1) apply by default. Note that the default values depend on the life cycle status of the

144 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Default value of [AttributeTailoring](#page-128-3).[inScope](#page-105-3) is false.c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

Meta Attribute (see also [TPS\_GST\_00051] in [\[7\]](#page-8-6)).c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

<span id="page-143-3"></span><sup>1</sup>see [TPS\_XMLSPR\_00036], [TPS\_XMLSPR\_00046], [TPS\_XMLSPR\_00003] in [\[21\]](#page-9-3)

postBuild

**Table 8.39: Default Variation Restriction of Meta Classes**

<span id="page-143-0"></span>**[TPS\_STDT\_00195] Default Scope of Meta Attributes** d

**.[severity](#page-107-7)**

error

error

error

error

Attribute (see also [TPS\_GST\_00182] in [\[7\]](#page-8-6)).c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

**Default value of [ClassTailoring](#page-122-1)[.](#page-123-4) [variationRestriction](#page-123-4)**

**.[validBindingTime](#page-109-7)**

blueprintDerivationTime true blueprintDerivationTime error

<span id="page-143-2"></span>**vh.latestBindingTime**

systemDesignTime true

codeGenerationTime true

preCompileTime true

linkTime true

postBuild true

change Point by default.

**.[variation](#page-109-6)**

**of Meta Class**

<span id="page-144-1"></span>**Life cycle status of Meta Attribute**

**.[lowerMultiplicity](#page-109-4)**

**Default value of [AttributeTailoring](#page-128-3).**

**.[upperMultiplicityInfinite](#page-109-5)**

**.[severity](#page-107-7)**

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

**Table 8.40: Default Multiplicity Restrictions of Meta Attributes**

<span id="page-144-0"></span>**[TPS\_STDT\_00199] Default [variationRestriction](#page-129-4) of Meta Attributes** d If attributes of [AttributeTailoring](#page-128-3).[variationRestriction](#page-129-4) are not explicitly specified for a Meta Attribute then the default values as defined in table [8.41](#page-145-1) apply by default. Note that the default values depend on the vh.latestBindingTime of

the Meta Attribute (see also [TPS\_GST\_00182] in [\[7\]](#page-8-6)).c*[\(RS\\_STDT\\_00106\)](#page-15-9)*

145 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Description**

Multiplicity is not restricted. Same rules apply as in

.[lowerMultiplicity](#page-109-4) = lower multiplicity of attribute

(upper multiplicity of attribute in the meta model is

(attribute is not marked with xml.attribute=true and it is owned by a class that is marked with stereotypes <

.[upperMultiplicity](#page-109-3) = upper multiplicity as defined in meta model **and** .[upperMultiplicityInfinite](#page-109-5) =

'xml.enforceMinMultiplicity=true'

AUTOSAR XSD Schema [\[22\]](#page-9-4):

as defined in the meta model.

<atpMixed>> or <<atpMixed>>)

.[upperMultiplicity](#page-109-3) = n/a **and** [.](#page-109-5) [upperMultiplicityInfinite](#page-109-5) = true

.[lowerMultiplicity](#page-109-4) = 0

attribute is tagged with

**[multiplicityRestriction](#page-128-4)**

**.[upperMultiplicity](#page-109-3)**

valid (lower) (upper) (upperInf) info

<span id="page-145-1"></span>**vh.latestBindingTime of Meta Attribute**

systemDesignTime true

codeGenerationTime true

preCompileTime true

linkTime true

postBuild true

**[tion](#page-131-3)** d

**Default value of [AttributeTailoring](#page-128-3)[.](#page-129-4)**

**.[validBindingTime](#page-109-7)**

{blueprintDerivationTime, systemDesignTime} error

{blueprintDerivationTime, systemDesignTime, codeGenerationTime}

{blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime}

{blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime}

{blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime,

<span id="page-145-0"></span>**[TPS\_STDT\_00203] Default [PrimitiveAttributeTailoring](#page-131-0).[valueRestric-](#page-131-3)**

If attributes of [PrimitiveAttributeTailoring](#page-131-0).[valueRestriction](#page-131-3) are not explicitly specified for a primitive Attribute then the default values as defined in table [8.42](#page-146-2) apply by default. In other words: By default the ValueRestriction of a primitive

146 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

postBuild}

**Table 8.41: Default Variation Restriction of Meta Attributes**

**.[severity](#page-107-7)**

error

error

error

error

**[variationRestriction](#page-129-4)**

blueprintDerivationTime true {blueprintDerivationTime} error

**.[variation](#page-109-6)**

attribute semantically equals the declaration of its primitive type in the AUTOSAR meta

the type of the primitive attribute specifies xml.xsd.pattern

the type of the primitive attribute specifies xml.xsd.maxInclusive

the type of the primitive attribute specifies xml.xsd.maxExclusive

the type of the primitive attribute specifies xml.xsd.minInclusive

the type of the primitive attribute specifies xml.xsd.minExclusive

value of xml.xsd.minInclusive with [intervalType](#page-223-3)=closed

value of xml.xsd.minExclusive with [intervalType](#page-223-3)=open

the type of the primitive attribute specifies xml.xsd.maxLength

the type of the primitive attribute specifies xml.xsd.minLength

<span id="page-146-0"></span>**[TPS\_STDT\_00204] Default [PrimitiveAttributeTailoring](#page-131-0).[defaultValue-](#page-131-1)**

If attribute [PrimitiveAttributeTailoring](#page-131-0).[defaultValueHandling](#page-131-1) is not explicitly specified for a primitive Attribute then the no default values are applied by

Default value of [PrimitiveAttributeTailoring](#page-131-0).[defaultValueHandling](#page-131-1) is

<span id="page-146-1"></span>**[TPS\_STDT\_00207] Default [ReferenceTailoring](#page-135-4).[unresolvedReferenceRe-](#page-135-6)**

147 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

value of xml.xsd.maxInclusive with [intervalType](#page-223-3)=closed

value of xml.xsd.maxExclusive with [intervalType](#page-223-3)=open

model.c*[\(RS\\_STDT\\_00113\)](#page-16-6)*

[pattern](#page-108-4)

[max](#page-108-5)

[min](#page-108-6)

[maxLength](#page-108-7)

[minLength](#page-108-8)

**[Handling](#page-131-1)** d

**[striction](#page-135-6)** d

default.

[severity](#page-107-7) error

noDefault.c*[\(RS\\_STDT\\_00111\)](#page-16-11)*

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

+INF with [intervalType](#page-223-3)=infinite

-INF with [intervalType](#page-223-3)=infinite

value of xml.xsd.maxLength

value of xml.xsd.minLength

**Table 8.42: Default Values of Value Restrictions**

If [ReferenceTailoring](#page-135-4).[unresolvedReferenceRestriction](#page-135-6) or [Referenc](#page-135-4)[eTailoring](#page-135-4).[unresolvedReferenceRestriction](#page-135-6).[severity](#page-107-7) are not defined then the default value of [ReferenceTailoring](#page-135-4).[unresolvedReferenceRestric-](#page-135-6)

This section describes the meaning of compatibility of Profiles of Data Exchange Points and defines generic rules for evaluating the compatibility of profiles. Compatibility is a measure for the level of interoperability risk. When evaluating the compatibility of a producer's and consumer's profile, a workflow is assumed where both, the producer and consumer, validate an artifact against their individual profiles. A compatibility analysis shall answer the question "What interoperability issues might arise if an Autosar Model passes the producer's validation and is imported on the consumer's side?" Problems can occur, for example, if the consumer's profile is more restrictive than the producer's profile. On the other hand, an issue on the producer side may not necessarily result in a problem on the consumer side, for example, if only

• Note, the compatibility of Profiles of Data Exchange Points does not guarantee the absence of any interoperability issues. This compatibility however

• On the other hand, the incompatibility of Profiles of Data Exchange Points does not necessarily imply the presence of interoperability issues. This

Potential interoperability risks are identified using the following iterative approach. The approach focuses on early identification of incompatibilities with a high risk of producing interoperability issues. The following steps refer to the effective representation of

1. Compare the high level descriptions in [DataExchangePoint](#page-99-0).[longName](#page-224-0), [DataExchangePoint](#page-99-0).[desc](#page-220-2) and [DataExchangePoint](#page-99-0).[introduction](#page-220-0) in order to understand if the Profile of Data Exchange Points actually fit to each other with respect to the intended step in the Autosar Methodology. This is a fully manual step. If the profiles relate to completely different steps in the methodology, then an expert discussion about the methodological integration is

2. Compare the [Baseline](#page-100-0)s according to the rules defined in [\[TPS\\_STDT\\_00183\]](#page-149-4). If the [Baseline](#page-100-0)s are compatible then we can continue with the following steps. Otherwise, special caution is required, since specification items, constraints, meta model elements, etc. might have been added, removed or changed in the [Baseline](#page-100-0)s. Thus, in addition to the descriptions in the following steps, it

148 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

incompatibility however is an indicator for a high interoperability risk.

<span id="page-147-1"></span>**[TPS\_STDT\_00110] Identification of Potential Interoperability Issues** d

is an indicator for a low overall interoperability risk.

the profiles as specified in [\[TPS\\_STDT\\_00106\]](#page-110-2).

required.

[tion](#page-135-6).[severity](#page-107-7) is error.c*[\(RS\\_STDT\\_00111\)](#page-16-11)*

<span id="page-147-0"></span>**8.6 Compatibility**

a subset of the data is consumed.

is required to figure out if the changes between the baselines actually affect the

(a) If there is no matching [SpecElementReference](#page-103-2) in the other profile, then expert discussion is needed. This can for instance happen if profiles with incompatible [Baseline](#page-100-0)s are compared or if custom extensions are used.

4. Identify not relevant elements: Elements that are not relevant ([SpecEle](#page-105-2)[mentScope](#page-105-2).[inScope](#page-105-3)==false) in both profiles result in low risk for interoperability

(a) Compare [SpecificationDocumentScope](#page-117-2).[inScope](#page-105-3) as defined in [\[TPS\\_STDT\\_00128\]](#page-149-2) and [\[TPS\\_STDT\\_00160\]](#page-149-3). Experts should discuss the

(a) Compare [ConcreteClassTailoring](#page-123-0).[inScope](#page-105-3) as defined in [\[TPS\\_STDT\\_00101\]](#page-150-1). Experts should discuss the identified incompatibilities. Suspect [ConcreteClassTailoring](#page-123-0)s are analyzed in the next

(b) Compare [ConcreteClassTailoring](#page-123-0).[validationRoot](#page-123-1)s. Expert dis-

(c) Compare [ClassTailoring](#page-122-1).[multiplicityRestriction](#page-123-5) [\[TPS\\_STDT\\_00210\]](#page-152-2) and [ClassTailoring](#page-122-1).[variationRestriction](#page-123-4)s [\[TPS\\_STDT\\_00201\]](#page-152-0). Experts should discuss the identified incompatibilities. Incompatible restrictions with [severity](#page-107-7)==error in the consumer's profile should be handled first, followed by restrictions with [severity](#page-107-7)==warning

(d) Compare [ClassTailoring](#page-122-1).[classContent](#page-122-5) [\[TPS\\_STDT\\_00135\]](#page-150-2). Two [ClassContentConditional](#page-123-2) match if the [condition](#page-123-3) is equal. Experts should discuss if there is no match in the other profile or if incompatibilities

(e) Compare [ClassContentConditional](#page-123-2).[attributeTailoring](#page-123-7)s [\[TPS\\_STDT\\_00131\]](#page-151-0)[\[TPS\\_STDT\\_00133\]](#page-151-1)[\[TPS\\_STDT\\_00134\]](#page-151-2), [Class-](#page-123-2)[ContentConditional](#page-123-2).[constraintTailoring](#page-123-6)s [\[TPS\\_STDT\\_00209\]](#page-151-4) and [ClassContentConditional](#page-123-2).[sdgTailoring](#page-123-8)s [\[TPS\\_STDT\\_00209\]](#page-151-4).

149 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

3. Identify matching [SpecElementReference](#page-103-2) elements. The key for matching of standardized Specification Elements is the relative [shortName](#page-228-0) path that is relative to the [DataExchangePoint](#page-99-0). The key for matching custom Specification Elements is the absolute [shortName](#page-228-0) path of the referenced custom

compared Profile of Data Exchange Points.

(b) Otherwise: continue with next steps.

issues and are ignored in further analysis.

identified incompatibilities.

steps.

are identified.

5. Analyze the [SpecificationScope](#page-116-2) (see also section 8.6.2):

6. Analyze [DataFormatTailoring](#page-208-2) (see also section 8.6.3):

cussion is required if the values are not identical.

and restrictions with [severity](#page-107-7)==info.

element.

[2](#page-149-5) and

Experts should discuss the identified incompatibilities. Incompatible restrictions with [severity](#page-107-7)==error in the consumer's profile should be handled first, followed by restrictions with [severity](#page-107-7)==warning and restrictions with

• [standardRevision](#page-100-1)s specify the same revisions of Autosar standards

• [customSpecification](#page-100-3)s refer to the same set of custom [Documentation](#page-209-1)s

Otherwise the [Baseline](#page-100-0)s are not compatible and discussion by engineers is re-

[SpecificationDocumentScope](#page-117-2)s are incompatible if the attribute [inScope](#page-105-3) has different values. Further analysis of the contained [DocumentElementScope](#page-117-1)s is required if the specification is relevant in both profiles ([inScope](#page-105-3)==true). See also table

> **[SpecificationDocumentScope](#page-117-2).[inScope](#page-105-3) of consumer** x = compatible, - = incompatible, ? = suspect

> > ?

[DocumentElementScope](#page-117-1)s are compatible if the attribute [inScope](#page-105-3) has the same

<span id="page-149-5"></span><sup>2</sup>Different [standardRevision](#page-100-1)s do not automatically result in problems with respect to tool interoperability. Especially, in case the Data Exchange Point relates to parts of the standard that have not

150 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

contained

required => see [\[TPS\\_STDT\\_00160\]](#page-149-3)

suspect, further analysis of

[DocumentElementScope](#page-117-1)s

<span id="page-149-2"></span>**[TPS\_STDT\_00128] Compatibility of [SpecificationDocumentScope](#page-117-2)s** d

**false true**

**Table 8.43: Compatibility of [SpecificationDocumentScope](#page-117-2)**

<span id="page-149-3"></span>**[TPS\_STDT\_00160] Compatibility of [DocumentElementScope](#page-117-1)s** d

value. Otherwise it is incompatible. See also table [8.44.](#page-150-4)c*[\(RS\\_STDT\\_00118\)](#page-16-1)*

[severity](#page-107-7)==info.

<span id="page-149-0"></span>**8.6.1 Compatibility of [Baseline](#page-100-0)**

<span id="page-149-4"></span>**[TPS\_STDT\_00183] Compatibility of [Baseline](#page-100-0)s** d

<span id="page-149-1"></span>**8.6.2 Compatibility of [SpecificationScope](#page-116-2)**

**false** x -

Baselines are compatible if the following criteria are fulfilled

• [customSdgDef](#page-100-4)s refer to the same set of [SdgDef](#page-233-0)s.

c*[\(RS\\_STDT\\_00118\)](#page-16-1)*

and

quired.c*[\(RS\\_STDT\\_00118\)](#page-16-1)*

<span id="page-149-6"></span>[8.43.](#page-149-6)c*[\(RS\\_STDT\\_00118\)](#page-16-1)*

**true** -

changed between the revisions

**[SpecificationDocu](#page-117-2)[mentScope](#page-117-2).[inScope](#page-105-3) of**

**producer**

**[DocumentElementScope](#page-117-1).[inScope](#page-105-3) of consumer** x = compatible, - = incompatible

[ConcreteClassTailoring](#page-123-0)s are compatible if both the consumer and producer consider the related class as not relevant. (i.e. [ConcreteClassTailoring](#page-123-0).[in-](#page-105-3)[Scope](#page-105-3)==false). They are incompatible if the values of [ConcreteClassTailoring](#page-123-0)[.](#page-105-3) [inScope](#page-105-3) are different. Further analysis is required if both the consumer and producer consider the related class as relevant. (i.e. [ConcreteClassTailoring](#page-123-0).[in-](#page-105-3)

> **[ConcreteClassTailoring](#page-123-0).[inScope](#page-105-3) of consumer** x = compatible, - = incompatible, ? = suspect

Otherwise further analysis is required. See also [\[TPS\\_STDT\\_00131\]](#page-151-0), [\[TPS\\_STDT\\_00133\]](#page-151-1), [\[TPS\\_STDT\\_00134\]](#page-151-2), [\[TPS\\_STDT\\_00209\]](#page-151-4) and

• [multiplicityRestriction](#page-128-4) is incompatible [\[TPS\\_STDT\\_00210\]](#page-152-2) **OR**

151 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

• [variationRestriction](#page-129-4) is incompatible [\[TPS\\_STDT\\_00201\]](#page-152-0)

?

Further analysis required

**false true**

**Table 8.44: Compatibility of [DocumentElementScope](#page-117-1)**

<span id="page-150-1"></span>**[TPS\_STDT\_00101] Compatibility of [ConcreteClassTailoring](#page-123-0)s** d

**false true**

**Table 8.45: Compatibility of [ConcreteClassTailoring](#page-123-0)**

• elements in [attributeTailoring](#page-123-7) do not match **OR**

• elements in [constraintTailoring](#page-123-6) do not match **OR**

<span id="page-150-3"></span>**[TPS\_STDT\_00136] Compatibility of [AttributeTailoring](#page-128-3)** d Two [AttributeTailoring](#page-128-3)s are considered to be incompatible if

<span id="page-150-2"></span>**[TPS\_STDT\_00135] Compatibility of [ClassContentConditional](#page-123-2)** d Two [ClassContentConditional](#page-123-2)s are considered to be incompatible if

**false** x **true** - x

<span id="page-150-0"></span>**8.6.3 Compatibility of [DataFormatTailoring](#page-208-2)**

<span id="page-150-5"></span>[Scope](#page-105-3)=true). See also table [8.45.](#page-150-5)c*[\(RS\\_STDT\\_00118\)](#page-16-1)*

**false** x -

• [condition](#page-123-3) is not equivalent **OR**

[\[TPS\\_STDT\\_00208\]](#page-151-3).c*[\(RS\\_STDT\\_00118\)](#page-16-1)*

• elements in [sdgTailoring](#page-123-8) do not match

<span id="page-150-4"></span>**[DocumentElementScope](#page-117-1)[.](#page-105-3) [inScope](#page-105-3) of producer**

**[ConcreteClassTailoring](#page-123-0)[.](#page-105-3) [inScope](#page-105-3) of producer**

**true** -

c*[\(RS\\_STDT\\_00118\)](#page-16-1)*

*[00118\)](#page-16-1)*

*[00118\)](#page-16-1)*

c*[\(RS\\_STDT\\_00118\)](#page-16-1)*

<span id="page-151-0"></span>**[TPS\_STDT\_00131] Compatibility of [AggregationTailoring](#page-133-3)** d

• if they are incompatible according to [\[TPS\\_STDT\\_00136\]](#page-150-3) **OR**

If no incompatibilities were identified then it is considered as compatible.c*[\(RS\\_STDT\\_-](#page-16-1)*

If no incompatibilities were identified then it is considered as compatible.c*[\(RS\\_STDT\\_-](#page-16-1)*

Two [SdgTailoring](#page-138-3)s are considered to be compatible if their [sdgClass](#page-138-4) reference

Note: This definition of compatibility does not cover the case, where two [SdgClass](#page-233-1) definitions exist at different locations, but boil down to the equivalent [SdgClass](#page-233-1)es.

An interoperability risk exists if the severity of a constraint in the producer's profile is less than the severity in the consumer's profile. Another interoperability risk exists, if a custom constraint is referenced and the textual description is not identical in the producer's and consumer's profile. In both cases, expert discussion is needed.c

152 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-151-2"></span>**[TPS\_STDT\_00134] Compatibility of [PrimitiveAttributeTailoring](#page-131-0)** d

• if they are incompatible according to [\[TPS\\_STDT\\_00136\]](#page-150-3) **OR**

• if [valueRestriction](#page-131-3) [\[TPS\\_STDT\\_00205\]](#page-153-0) is incompatible

<span id="page-151-3"></span>**[TPS\_STDT\_00208] Compatibility of [ConstraintTailoring](#page-136-5)s** d

• if the elements in [typeTailoring](#page-133-4) are incompatible.

<span id="page-151-1"></span>**[TPS\_STDT\_00133] Compatibility of [ReferenceTailoring](#page-135-4)** d

• if the elements in [typeTailoring](#page-135-5) are incompatible **OR**

• if [unresolvedReferenceRestriction](#page-135-6) is incompatible

Two [PrimitiveAttributeTailoring](#page-131-0)s are incompatible

• if [defaultValueHandling](#page-131-1) is not the same **OR**

<span id="page-151-4"></span>**[TPS\_STDT\_00209] Compatibility of [SdgTailoring](#page-138-3)s** d

points to the same [SdgClass](#page-233-1).c*[\(RS\\_STDT\\_00118\)](#page-16-1)*

This is accepted for simplicity of validation.

• if they are incompatible according to [\[TPS\\_STDT\\_00136\]](#page-150-3) **OR**

Two [AggregationTailoring](#page-133-3)s are incompatible

Two [ReferenceTailoring](#page-135-4)s are incompatible

<span id="page-152-2"></span>**[TPS\_STDT\_00210] Compatibility of [MultiplicityRestrictionWithSever-](#page-108-1)**

[MultiplicityRestrictionWithSeverity](#page-108-1)s are compatible if the range that is specified by [lowerMultiplicity](#page-109-4) and [upperMultiplicity](#page-109-3)/[upperMultiplic](#page-109-5)[ityInfinite](#page-109-5) of the producer is fully covered by the range that is specified by the

<span id="page-152-0"></span>**[TPS\_STDT\_00201] Compatibility of [VariationRestrictionWithSeverity](#page-109-0)[.](#page-109-6)**

When evaluating the compatibility of [VariationRestrictionWithSeverity](#page-109-0)s the [variation](#page-109-6) attribute at the producer's and the consumer's side are compared in a first step. Table [8.47](#page-152-4) illustrates the outcome of this evaluation w.r.t. compatibility.c*[\(RS\\_-](#page-16-1)*

**Table 8.47: Compatibility of Variation Restrictions**

<span id="page-152-1"></span>**[TPS\_STDT\_00202] Compatibility of [VariationRestrictionWithSeverity](#page-109-0)[.](#page-109-7)**

In case the value of [VariationRestrictionWithSeverity](#page-109-0).[variation](#page-109-6) is true at both the producer's and the consumer's side, further evaluation of the [VariationRe](#page-109-0)[strictionWithSeverity](#page-109-0).[validBindingTime](#page-109-7) attribute is required. The [valid-](#page-109-7)[BindingTime](#page-109-7) attributes at the producer's and the consumer's side are considered compatible if the the set of valid binding times of the producer is a subset of the set of valid binding times of the consumer. Otherwise the [validBindingTime](#page-109-7) attributes

153 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Value of [VariationRestrictionWithSeverity](#page-109-0).[variation](#page-109-6) of the**

further evaluation of the

[VariationRestrictionWith-](#page-109-0)[Severity](#page-109-0).[validBindingTime](#page-109-7) attribute is required. See [\[TPS\\_STDT\\_00202\]](#page-152-1)

**[MultiplicityRestrictionWithSeverity](#page-108-1) of Consumer** x = compatible, - = incompatible

**0..0 0..1 0..\* 1..1 1..\***

<span id="page-152-3"></span>consumer. See also table [8.46.](#page-152-3)c*[\(RS\\_STDT\\_00118\)](#page-16-1)*

**0..0** x x x - - **0..1** - x x - - **0..\*** - - x - - **1..1** - x x x x **1..\*** - - x - x

**Consumer**

**of the Producer false true false** compatible compatible

**Table 8.46: Compatibility of Multiplicity Restrictions**

*[\(RS\\_STDT\\_00118\)](#page-16-1)*

**[ity](#page-108-1)** d

**[Multiplici](#page-108-1)[tyRestriction-](#page-108-1)[WithSeverity](#page-108-1) of Producer**

**[variation](#page-109-6)** d

<span id="page-152-4"></span>*[STDT\\_00118\)](#page-16-1)*

**Value of [VariationRestric](#page-109-0)[tionWithSeverity](#page-109-0).[variation](#page-109-6)**

**[validBindingTime](#page-109-7)** d

**true** incompatible

at the producer's and the consumer's side are considered incompatible.c*[\(RS\\_STDT\\_-](#page-16-1)*

The compatibility of [ValueRestrictionWithSeverity](#page-108-0)s is calculated using the fol-

[ValueRestrictionWithSeverity](#page-108-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-108-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-108-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-108-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-108-0) is incompatible. Stop comparison.

<span id="page-153-1"></span>**[TPS\_STDT\_00206] Compatibility of [UnresolvedReferenceRestriction-](#page-241-1)**

For an existing reference attribute, the [UnresolvedReferenceRestrictionWith-](#page-241-1)[Severity](#page-241-1) defines the [severity](#page-107-7), if the given reference path cannot be resolved. An interoperability problem exists if the [UnresolvedReferenceRestriction-](#page-241-1)[WithSeverity](#page-241-1).[severity](#page-107-7) on the producer side is lower than the [Unresolve](#page-241-1)[dReferenceRestrictionWithSeverity](#page-241-1).[severity](#page-107-7) on the consumer side.c

Note: Unresolved references may happen by mistake or intentionally. For example, unresolved references may be tolerated by the consumer, if the data is not needed for

<span id="page-153-2"></span><sup>3</sup>Note that this basically boils down to computing the intersection to the two languages describe by the two regular expressions and checking whether this intersection in equal to the language described by the regular expression at the producer's side. Since this is a rather complex check it is permissible that a validating tool simply performs a string comparison of the two pattern attributes and treats them

154 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

5. **if** any match to the regular expression defined in the [pattern](#page-108-4) attribute at the producer's side also yields a match to the regular expression defined in the [pat-](#page-108-4)

**then** [pattern](#page-108-4) is compatible. [ValueRestrictionWithSeverity](#page-108-0) is compatible

3. **if** [minLength](#page-108-8) of the producer >= [minLength](#page-108-8) of the consumer **then** [minLength](#page-108-8) is compatible. Continue with next attribute. **else**

4. **if** [maxLength](#page-108-7) of the producer <= [maxLength](#page-108-7) of the consumer **then** [maxLength](#page-108-7) is compatible. Continue with next attribute. **else**

<span id="page-153-0"></span>**[TPS\_STDT\_00205] Compatibility of [ValueRestrictionWithSeverity](#page-108-0)** d

1. **if** [min](#page-108-6) of the producer >= [min](#page-108-6) of the consumer **then** [min](#page-108-6) is compatible. Continue with next attribute. **else**

2. **if** [max](#page-108-5) of the producer <= [max](#page-108-5) of the consumer **then** [max](#page-108-5) is compatible. Continue with next attribute. **else**

[tern](#page-108-4) attribute at the consumer's side[3](#page-153-2)

*[00118\)](#page-16-1)*

lowing algorithm:

**else**

c*[\(RS\\_STDT\\_00118\)](#page-16-1)*

**[WithSeverity](#page-241-1)** d

*[\(RS\\_STDT\\_00118\)](#page-16-1)*

the intended methodology step.

as incompatible if the two strings are not equal

<span id="page-154-0"></span>**A Example Profiles of Data Exchange Points**

**<STANDARD-REVISION>CP R4**.2.2**</STANDARD-REVISION>**

**<CUSTOM-SPECIFICATION-REF DEST=**"DOCUMENTATION"**>**

**<CUSTOM-SPECIFICATION-REF DEST=**"DOCUMENTATION"**>**

**CustomSpecificationOfOS</CUSTOM-SPECIFICATION-REF>**

**CustomDataFormatExtensions</CUSTOM-SPECIFICATION-REF>**

**<SHORT-NAME>ECU\_System\_Description</SHORT-NAME>**

**<L-2 L=**"EN"**>Reference to STANDARDIZED deliverable via**

**<ALTERNATIVE-NAME>ECU System Description</ALTERNATIVE-NAME>**

155 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**alternativeName**. **The name of the deliverable contains spaces and thus it is required to use the alternativeName<**

**<CUSTOM-SDG-DEF-REF DEST=**"SDG-DEF"**>SafetyExtensionSdgDef</CUSTOM-SDG-**

**<L-2 L=**"EN"**>Reference to STANDARDIZED element via shortName</**

Example [A.1](#page-154-2) shows examples of references to standardized and custom specification

**Listing A.1: Referencing Specification Elements**

**<SHORT-NAME>ExampleDataExchangePointWithCustomExtensions</SHORT-NAME>**

<span id="page-154-1"></span>**A.1 Referencing Specification Elements**

<span id="page-154-2"></span>elements.

**<DATA-EXCHANGE-POINT>**

**<REFERENCED-BASELINE>**

**<STANDARD-REVISIONS>**

**</STANDARD-REVISIONS>**

**DEF-REF> </CUSTOM-SDG-DEF-REFS> </REFERENCED-BASELINE> <SPECIFICATION-SCOPE>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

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

156 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<L-2 L=**"EN"**>Reference to STANDARDIZED specItem via shortName<**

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

157 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

158 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

**<GID>ASIL</GID>**

**<GID>STATUS</GID> </SDG-PRIMITIVE-ATTRIBUTE>**

**<SDG-DEF>**

**<DESC>**

**</DESC>**

<span id="page-158-0"></span>**A.2 Class Tailoring With MultiplicityRestrictions and ValueRe-**

• Requires exactly one instance of the meta class System in the complete model.

• This instance of System is a validationRoot element for determining the set of

• The value of the attribute category of that System shall be

• The number of elements that are referenced by System.fibexElement is re-

• Exactly one instance of EcuInstance shall be referenced in the role Sys-

• Exactly one instance of CanCluster shall be referenced in the role Sys-

<span id="page-158-1"></span>**Listing A.2: Example of Class Tailoring With MultiplicityRestrictions and ValueRestric-**

**<L-2 L=**"EN"**>The model shall contain exactly one instance**.**</L-2>**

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

159 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Example [A.2](#page-158-1) specifies a [ClassTailoring](#page-122-1) that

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

160 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-160-0"></span>**A.3 Class Tailoring With Global and Local MultiplicityRestrictions**

• PPortPrototypes and RPortPrototypes are in scope an may be used without restrictions with respect to the multiplicity. Any exception from this rule has to

• In the context of an ParameterSwComponentType an additional restriction ap-

plies which disallows the usage of RPortPrototypes in the role port.

<span id="page-160-1"></span>**Listing A.3: Example of Class Tailoring With Global and Local MultiplicityRestrictions**

**<L-2 L=**"EN"**>No restriction with respect to multiplicity of**

**<UPPER-MULTIPLICITY-INFINITE>true</UPPER-MULTIPLICITY-INFINITE>**

**<L-2 L=**"EN"**>No PRPortPrototypes are allowed in the set of**

**<L-2 L=**"EN"**>No restriction with respect to multiplicity of**

161 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Example [A.3](#page-160-1) specifies [ClassTailoring](#page-122-1)s that express the following semantics:

be defined explicitly by adding further multiplicity restrictions.

• PRPortPrototypes are not allowed.

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>INFO</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING> <CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING> <CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>true</IN-SCOPE>**

**<SHORT-NAME>MyExchangePointPorts</SHORT-NAME>**

**PPortPrototypes</L-2>**

**<SHORT-NAME>PPortPrototype</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**0**</UPPER-MULTIPLICITY>**

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

**<SHORT-NAME>RPortPrototype</SHORT-NAME>**

**RPortPrototypes</L-2>**

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

**<SHORT-NAME>PRPortPrototype</SHORT-NAME>**

**reachable elements</L-2>**

**<DATA-EXCHANGE-POINT>**

**<!-- -->**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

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

**No additional restriction for PPortPrototypes: Globally defined ClassTailoring applies which allows for unrestricted number of PPortPrototypes in the context of all references and aggregations**

**<SHORT-NAME>RPortPrototype</SHORT-NAME>**

162 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**ParameterSwComponentTypes</L-2>**

**</DESC>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<VALIDATION-ROOT>true</VALIDATION-ROOT>**

<span id="page-162-0"></span>**A.4 Class Tailoring That Depends On the Using Role**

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

163 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<SHORT-NAME>Invariant</SHORT-NAME>**

implicitInterRunnableVariable of a SwcInternalBehavior.

**</CLASS-CONTENTS>**

**</CLASS-TAILORINGS> </DATA-FORMAT-TAILORING>**

**</DATA-EXCHANGE-POINT>**

Example [A.4](#page-162-1) specifies:

ReceiverInterface.

<span id="page-162-1"></span>**<CONCRETE-CLASS-TAILORING>**

**<CLASS-CONTENTS>**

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

**<SHORT-NAME>Invariant</SHORT-NAME>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

164 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

<span id="page-164-1"></span>category for ImplementationDataType" in the [\[1\]](#page-8-0).

**<SHORT-NAME>ImplementationDataType</SHORT-NAME>**

**</CLASS-CONTENTS>**

**</CONCRETE-CLASS-TAILORING>**

**<CONCRETE-CLASS-TAILORING>**

**<DESC>**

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

<span id="page-164-0"></span>**A.5 Class Tailoring That Depends On the Value of an Attribute**

Example [A.5](#page-164-1) specifies a [ClassTailoring](#page-122-1) that specifies the content model of an instance of SwDataDefProps if it attached to an ImplementationDataType with category VALUE or DATA\_REFERENCE as described in table "Allowed Attributes vs.

**Listing A.5: Example of Class Tailoring That Depends On the Value of an Attribute**

165 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

166 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<SHORT-NAME>additionalNativeTypeQualifier</SHORT-**

**<VALUE-RESTRICTION>**

**</VALUE-RESTRICTION>**

**<SHORT-NAME>VALUE</SHORT-NAME>**

**</ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL> <CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<TYPE-TAILORINGS>**

**<CONDITION>**

**</CONDITION>**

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

167 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**ExampleClassTailoring**/**ImplementationDataType**/**Invariant**/

**<PRIMITIVE-ATTRIBUTE-TAILORING>**

**</REFERENCE-TAILORING> <REFERENCE-TAILORING>**

**</REFERENCE-TAILORING> <REFERENCE-TAILORING>**

**</REFERENCE-TAILORING>**

**<REFERENCE-TAILORING>**

**</REFERENCE-TAILORING> <AGGREGATION-TAILORING>**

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

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**</ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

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

168 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

**<SHORT-NAME>annotation</SHORT-NAME>**

**<SHORT-NAME>baseType</SHORT-NAME>**

**<SHORT-NAME>compuMethod</SHORT-NAME>**

**<SHORT-NAME>dataConstr</SHORT-NAME>**

**<SHORT-NAME>displayFormat</SHORT-NAME>**

**<SHORT-NAME>invalidValue</SHORT-NAME>**

**<SHORT-NAME>implementationDataType</SHORT-NAME>**

**<AGGREGATION-TAILORING>**

**<SHORT-NAME>additionalNativeTypeQualifier</SHORT-**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**</AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

<span id="page-168-1"></span>is mandatory and its value shall be bigger than 1.

**<SHORT-NAME>NvBlockDescriptor</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>romBlock</SHORT-NAME>**

**<SHORT-NAME>Invariant</SHORT-NAME>**

**<IN-SCOPE>true</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>ERROR</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<SHORT-NAME>UsingRomBlock</SHORT-NAME>**

**</AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL> <CLASS-CONTENT-CONDITIONAL>**

**<AGGREGATION-CONDITION>**

<span id="page-168-0"></span>**A.6 Class Tailoring That Depends on Existence of Attribute**

Example [A.6](#page-168-1) specifies a [ClassTailoring](#page-122-1) that specifies the content model of a class that depends on the existence of an attribute: If there exists an NvBlockDescriptor.romBlock then NvBlockDescriptor.nvBlockNeeds.nRomBlocks

**Listing A.6: Example of Class Tailoring That Depends on Existence of Attribute**

**<L-2 L=**"EN"**>The input may contain a** 'NvBlockDescriptor'.**</L-2>**

**<UPPER-MULTIPLICITY-INFINITE>true</UPPER-MULTIPLICITY-INFINITE>**

**<L-2 L=**"EN"**>The input may contain a** 'romBlock'.**</L-2>**

**<L-2 L=**"EN"**>Content that is required if romBlock is defined</L-2>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

169 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

170 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**<VALIDATION-ROOT>false</VALIDATION-ROOT>**

**<VALUE-RESTRICTION>**

**</VALUE-RESTRICTION>**

**</ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**</CLASS-CONTENTS>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**</CONCRETE-CLASS-TAILORING>**

**<SHORT-NAME>nRomBlocks</SHORT-NAME>**

**<L-2 L=**"EN"**>**'nRomBlocks' **shall be present and greater than** 0 **in case the enclosing NvBlockDescriptor has a romBlock**.**</L-2>**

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

**</CONCRETE-CLASS-TAILORING>**

171 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[23\]](#page-9-5)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

172 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

ates different views (class tables, list of constraints, diagrams, XML Schema etc.)

model represents aspects suitable to the intended use according to the

Strictly speaking, this is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is representable

The AUTOSAR XML description can consist of several files. Each individual file represents an AUTOSAR partial model and shall validate successfully against the

scribing AUTOSAR systems. The AUTOSAR meta-model is an UML representation of the AUTOSAR templates. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes, UML tags and OCL expressions (object constraint language) are used for defining specific semantics

converting information from other AUTOSAR XML files. Example: ECU Flattener

could say that the parameter values are Instances of the definitions. But in the meta model hierarchy of AUTOSAR, definitions are also instances of the meta model and therefore considered as a description. Examples for AUTOSAR definitions are: EcucParameterDef, PostBuildVariantCriterion, SwSys-

AUTOSAR tasks in the methodology. Depending on the supported tasks, an AUTOSAR tool can act as an authoring tool, a converter tool, a processor tool or

At a high level, an artifact is represented as a single conceptual file.

as a combination of those (see separate definitions).

XML Descriptions. Example: System Description Editor.

<span id="page-171-0"></span>**B Glossary**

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

**Pattern in GST** This is an approach to simplify the definition of the meta model by ap-

173 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

plying a model transformation. This transformation creates an enhanced model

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

174 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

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

Properties are made variant by the atpVariation.

**Type** A type provides features that can appear in various roles of this type.

checking the consistency of profiles.

profiles.

instantiated.

E.g. list of referable constraints, meta-classes, meta-attributes or other reusable

of profiles for data exchange points. It e.g. provides support for the creation of profiles from scratch, modification of existing profiles or composition of existing

checking the compatibility of profiles for data exchange. Note that this compatibility check includes manual compatibility checks by engineers and automated

This is implemented by vh.LatestBindingtime at the related properties.

**Variation Definition Time** The variation definition time determines the step in the

**Variation Point** A variation point indicates that a property is subject to variation. Fur-

175 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

system context for the selection / setting of a concrete variant.

<span id="page-175-0"></span>**C Change History**

<span id="page-175-2"></span>**C.1.1 Added Constraints**

<span id="page-175-1"></span>**C.1 Change History R4.0.3**

**Number Heading**

[\[constr\\_2540\]](#page-23-2) Tagged text category

[\[constr\\_2500\]](#page-76-4) PortInterfacess shall be of same kind

[constr\_2543] Specify a name pattern in blueprints

havior

[\[constr\\_2570\]](#page-48-5) No Blueprints in system descriptions [\[constr\\_2571\]](#page-48-4) Outgoing references from Blueprints

[\[TPS\\_STDT\\_00041\]](#page-38-0) Constraints may be Violated in Blueprints

[\[TPS\\_STDT\\_00048\]](#page-50-2) Express Decisions when Deriving Objects

[\[TPS\\_STDT\\_00050\]](#page-28-1) namePattern for AUTOSAR delivered Files

[\[TPS\\_STDT\\_00051\]](#page-49-0) Handling references when deriving objects from blueprints

[\[TPS\\_STDT\\_00044\]](#page-53-0) Transferring VariationPoint [\[TPS\\_STDT\\_00045\]](#page-53-1) Transferring Objects in General [\[TPS\\_STDT\\_00046\]](#page-53-2) Configuration dependent properties

[\[TPS\\_STDT\\_00047\]](#page-50-1) Ignore Blueprint Attributes

[\[TPS\\_STDT\\_00049\]](#page-65-2) Blueprinting Enumerators

[\[TPS\\_STDT\\_00043\]](#page-70-6) Blueprinting LifeCycleDefinitionGroups

[\[constr\\_2565\]](#page-24-2) Trace shall not be nested

<span id="page-175-3"></span>**C.1.2 Added Specification Items**

**Number Heading** [\[TPS\\_STDT\\_00037\]](#page-59-4) Port Direction [\[TPS\\_STDT\\_00038\]](#page-32-0) Life Cycle Support [\[TPS\\_STDT\\_00040\]](#page-58-0) Influence of ECUC

[\[constr\\_2554\]](#page-47-3) Derived objects shall match the blueprints

jects

[\[constr\\_2526\]](#page-75-1) PortInterfaces need to be compatible to the blueprints [\[constr\\_2527\]](#page-75-2) Blueprints shall live in package of a proper category

erence proper PortInterfaces

[\[constr\\_2553\]](#page-48-3) shortName shall follow the pattern defined in the Blueprint

[constr\_2555] Derived objects may have more attributes than the blueprints

[\[constr\\_2564\]](#page-51-0) VariationPoint in Blueprints of PackageableElements

[\[constr\\_2566\]](#page-47-4) Blueprintmapping shall map appropriate elements [\[constr\\_2568\]](#page-83-8) SwComponentTypes shall be of same kind [\[constr\\_2569\]](#page-53-4) Purely Bluprint Motivated VariationPoints

[\[constr\\_2528\]](#page-75-3) PortPrototypes shall not refer to blueprints of a PortInterface [\[constr\\_2529\]](#page-75-4) PortPrototypeBlueprints and derived PortPrototypes shall ref-

[constr\_2542] Compatibility of introduction of blueprint and blueprinted element

[\[constr\\_2546\]](#page-49-3) References from Blueprint to Blueprint need to be replaced in derived ob-

[\[constr\\_2556\]](#page-53-3) No Blueprint Motivated VariationPoints in AUTOSAR Descriptions [\[constr\\_2563\]](#page-63-5) BswModuleDescription blueprints should not have a BswModuleBe-

**Table C.1: Added Constraints in 4.0.3**

[\[TPS\\_STDT\\_00042\]](#page-24-0) namePattern for short names of TraceableText in Template Documents

176 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00052\]](#page-26-0) Characteristics of TraceableText

[\[TPS\\_STDT\\_00054\]](#page-28-0) Organisation of [TraceableText](#page-30-0) [\[TPS\\_STDT\\_00055\]](#page-56-0) General Syntax for Name Patterns

[\[TPS\\_STDT\\_00056\]](#page-25-0) Identifying not applicable requirements [\[TPS\\_STDT\\_00057\]](#page-25-1) Identifying generally fulfilled requirements

[\[TPS\\_STDT\\_00062\]](#page-62-10) Blueprinting Elements of AccessControl [\[TPS\\_STDT\\_00063\]](#page-65-4) Blueprinting [BuildActionManifest](#page-202-1)

[\[TPS\\_STDT\\_00066\]](#page-76-3) Blueprinting [PortInterface](#page-226-0)

[\[TPS\\_STDT\\_00071\]](#page-66-1) Blueprinting [ConsistencyNeeds](#page-207-0)

[\[TPS\\_STDT\\_00073\]](#page-67-0) Early definition of ConsistencyNeeds

[cyNeeds](#page-207-0)

[cyNeeds](#page-207-0)

[\[TPS\\_STDT\\_00077\]](#page-70-8) Blueprinting [KeywordSet](#page-90-1)

<span id="page-176-3"></span>**C.3 Change History R4.1.2**

<span id="page-176-4"></span>**C.3.1 Added Constraints**

[\[TPS\\_STDT\\_00069\]](#page-90-0) Attributes of Keyword [\[TPS\\_STDT\\_00070\]](#page-91-0) Classification of Keywords

[\[TPS\\_STDT\\_00058\]](#page-25-2) Identifying requirements which need more specialization

[\[TPS\\_STDT\\_00065\]](#page-50-0) Nested Blueprint Can be Used as Blueprint of its own

[\[TPS\\_STDT\\_00072\]](#page-38-1) Same Meta Class For Blueprints and Derived Objects

[\[TPS\\_STDT\\_00074\]](#page-67-1) Categorization of Blueprints of [ConsistencyNeeds](#page-207-0)

[\[TPS\\_STDT\\_00078\]](#page-20-0) Representation of requirements in AUTOSAR documents

[\[TPS\\_STDT\\_00067\]](#page-93-0) Standardized Path for Standardized Elements [\[TPS\\_STDT\\_00068\]](#page-92-1) Expressing "stem"-Relation of Keywords

**Table C.2: Added Specification Items in 4.0.3**

**Table C.3: Added Constraints in 4.1.1**

[\[TPS\\_STDT\\_00064\]](#page-32-1) Applied Life Cycle Information Sets on AUTOSAR provided Models (M1)

[\[TPS\\_STDT\\_00075\]](#page-67-2) Categories for [DataPrototypeGroup](#page-208-1) in a Blueprint of [Consisten-](#page-207-0)

[\[TPS\\_STDT\\_00076\]](#page-68-0) Categories for [RunnableEntityGroup](#page-232-0) in a Blueprint of [Consisten-](#page-207-0)

**Table C.4: Added Specification Items in 4.1.1**

177 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00053\]](#page-27-0) Expression of obligation

<span id="page-176-0"></span>**C.2 Change History R4.1.1**

**Number Heading**

<span id="page-176-2"></span>**C.2.2 Added Specification Items**

[\[TPS\\_STDT\\_00059\]](#page-23-0) [TraceableText](#page-30-0) [\[TPS\\_STDT\\_00060\]](#page-24-1) [StructuredReq](#page-30-1)

**Number Heading**

<span id="page-176-1"></span>**C.2.1 Added Constraints**

**Number Heading**

<span id="page-177-0"></span>**C.3.2 Added Specification Items**

<span id="page-177-1"></span>**C.4 Change History R4.1.3**

<span id="page-177-2"></span>**C.4.1 Added Constraints in 4.1.3**

<span id="page-177-3"></span>**C.4.2 Changed Constraints in 4.1.3**

<span id="page-177-4"></span>**C.4.3 Deleted Constraints in 4.1.3**

<span id="page-177-5"></span>**C.4.4 Added Traceables in 4.1.3**

<span id="page-177-6"></span>**C.4.5 Changed Traceables in 4.1.3**

[\[TPS\\_STDT\\_00026\]](#page-83-6) Blueprinting [SwAddrMethod](#page-234-0)

**Id Heading**

none

none

**Number Heading**

[\[TPS\\_STDT\\_00006\]](#page-59-2) Applying expressionPattern

[\[TPS\\_STDT\\_00079\]](#page-83-7) Blueprinting [VfbTiming](#page-242-1)

[\[TPS\\_STDT\\_00010\]](#page-59-3) General Syntax for Expression Patterns [\[TPS\\_STDT\\_00021\]](#page-60-0) Specialization of [BlueprintFormula](#page-193-1)

**Number Heading**

**Table C.5: Added Constraints in 4.1.2**

**Table C.6: Added Specification Items in 4.1.2**

[\[constr\\_2589\]](#page-84-2) In VFB Timing Blueprint [TDEventVfbPort](#page-241-0) shall reference [PortProto-](#page-74-0)

**Table C.7: Added Constraints in 4.1.3**

**Table C.8: Added Traceables in 4.1.3**

178 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00080\]](#page-19-0) Representation of specification items in AUTOSAR documents [\[TPS\\_STDT\\_00081\]](#page-19-1) Representation of constraint items in AUTOSAR documents

[typeBlueprint](#page-74-0)

**Id Heading**

<span id="page-178-0"></span>**C.4.6 Deleted Traceables in 4.1.3**

<span id="page-178-1"></span>**C.5 Change History R4.2.1**

<span id="page-178-2"></span>**C.5.1 Added Constraints in 4.2.1**

[\[constr\\_2592\]](#page-40-5) No BlueprintPolicy

[\[constr\\_2590\]](#page-40-3) One BlueprintPolicy is allowed [\[constr\\_2591\]](#page-40-4) BlueprintPolicyNotModifiable

<span id="page-178-3"></span>**C.5.2 Changed Constraints in 4.2.1**

[\[constr\\_2540\]](#page-23-2) Tagged text category

<span id="page-178-4"></span>**C.5.3 Deleted Constraints in 4.2.1**

<span id="page-178-5"></span>**C.5.4 Added Traceables in 4.2.1**

[\[TPS\\_STDT\\_00032\]](#page-39-1) BlueprintPolicy

**Id Heading**

[\[constr\\_2593\]](#page-40-6) Expression for identifying the attribute a BlueprintPolicy relates to

[\[TPS\\_STDT\\_00029\]](#page-22-0) Representation of test items in AUTOSAR documents

[\[TPS\\_STDT\\_00039\]](#page-40-0) Xpath Expressions for [BlueprintPolicy](#page-45-1)

[ComSpec](#page-225-1)s

[Blueprint](#page-74-0)

**Table C.10: Added Constraints in 4.2.1**

**Table C.11: Changed Constraints in 4.2.1**

[\[TPS\\_STDT\\_00061\]](#page-73-0) [PortPrototypeBlueprint](#page-74-0) can own both [RPortComSpec](#page-228-3)s and [PPort-](#page-225-1)

[\[TPS\\_STDT\\_00082\]](#page-73-1) Multiple existence of initValue in the context of a [PortPrototype-](#page-74-0)

**Table C.12: Added Traceables in 4.2.1**

179 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Id Heading**

**Id Heading**

none

none

[\[TPS\\_STDT\\_00055\]](#page-56-0) General Syntax for Name Patterns [\[TPS\\_STDT\\_00057\]](#page-25-1) Identifying generally fulfilled requirements

**Table C.9: Changed Traceables in 4.1.3**

<span id="page-179-0"></span>**C.5.5 Changed Traceables in 4.2.1**

[\[TPS\\_STDT\\_00004\]](#page-59-1) Abbreviated Name [\[TPS\\_STDT\\_00012\]](#page-89-1) Defining Keywords

[\[TPS\\_STDT\\_00069\]](#page-90-0) Attributes of Keyword [\[TPS\\_STDT\\_00070\]](#page-91-0) Classification of Keywords

<span id="page-179-1"></span>**C.5.6 Deleted Traceables in 4.2.1**

<span id="page-179-2"></span>**C.6 Change History R4.2.2**

<span id="page-179-3"></span>**C.6.1 Added Constraints in 4.2.2**

<span id="page-179-4"></span>**C.6.2 Changed Constraints in 4.2.2**

**Id Heading**

[\[constr\\_2592\]](#page-40-5) No BlueprintPolicy

<span id="page-179-5"></span>**C.6.3 Deleted Constraints in 4.2.2**

<span id="page-179-6"></span>**C.6.4 Added Traceables in 4.2.2**

<span id="page-179-7"></span>**C.6.5 Changed Traceables in 4.2.2**

**Id Heading**

none

none

none

none

[\[TPS\\_STDT\\_00021\]](#page-60-0) Specialization of [BlueprintFormula](#page-193-1) [\[TPS\\_STDT\\_00041\]](#page-38-0) Constraints may be violated in Blueprints [\[TPS\\_STDT\\_00067\]](#page-93-0) Standardized Path for Standardized Elements [\[TPS\\_STDT\\_00068\]](#page-92-1) Expressing "stem"-Relation of Keywords

**Table C.13: Changed Traceables in 4.2.1**

**Table C.14: Changed Constraints in 4.2.2**

180 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Id Heading**

[\[TPS\\_STDT\\_00039\]](#page-40-0) Xpath Expressions for [BlueprintPolicy](#page-45-1)

[\[constr\\_2603\]](#page-21-1) Use of "applies to" in context of the specification level [\[constr\\_2604\]](#page-21-2) Allowed uptraces in context of "applies to" values

[\[TPS\\_STDT\\_00080\]](#page-19-0) Representation of specification items in AUTOSAR documents [\[TPS\\_STDT\\_00081\]](#page-19-1) Representation of constraint items in AUTOSAR documents

**Table C.15: Changed Traceables in 4.2.2**

[\[constr\\_2597\]](#page-89-4) [ClientServerOperationBlueprintMapping](#page-88-0) constraints number of arguments [\[constr\\_2598\]](#page-89-5) [ClientServerOperationBlueprintMapping](#page-88-0) constraints the types of argu-

[\[constr\\_2608\]](#page-103-4) Custom extensions shall be part of the [Documentation](#page-209-1) that is referenced by the

[\[constr\\_2611\]](#page-103-6) Referenced AUTOSAR Specification Elements shall be part of the AUTOSAR Spec-

[\[constr\\_2612\]](#page-124-7) [shortName](#page-228-0) of [ConcreteClassTailoring](#page-123-0) shall match the name of an AUTOSAR

[\[constr\\_2613\]](#page-125-0) [shortName](#page-228-0) of [AbstractClassTailoring](#page-121-0) shall match the name of an AUTOSAR

[\[constr\\_2614\]](#page-125-1) [PrimitiveAttributeCondition](#page-124-1).[attribute](#page-124-5) shall reference invariant owned

[\[constr\\_2615\]](#page-125-2) [AggregationCondition](#page-122-3).[aggregation](#page-122-4) shall reference invariant owned [Aggre-](#page-133-3)

[\[constr\\_2616\]](#page-125-3) [ReferenceCondition](#page-124-4).[reference](#page-124-6) shall reference invariant owned [Referenc-](#page-135-4)

[\[constr\\_2617\]](#page-125-4) [ClassTailoring](#page-122-1).[variationRestriction](#page-123-4) only applicable for «atpVariation»

[\[constr\\_2620\]](#page-132-6) [shortName](#page-228-0) of [PrimitiveAttributeTailoring](#page-131-0) shall be a primitive attribute in

[\[constr\\_2621\]](#page-133-5) The [shortName](#page-228-0) of [AggregationTailoring](#page-133-3) shall match the name of an

[\[constr\\_2622\]](#page-135-7) The [shortName](#page-228-0) of [ReferenceTailoring](#page-135-4) shall match the name of an AUTOSAR

[\[constr\\_2623\]](#page-138-5) Referenced [SdgClass](#page-233-1) shall be part of a [SdgDef](#page-233-0) that is referenced by the [Base-](#page-100-0)

181 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[constr\\_2618\]](#page-129-5) ShortName of AttributeTailoring shall match owned or inherited attributes

AUTOSAR specified aggregation of the meta-class

[\[TPS\\_STDT\\_00077\]](#page-70-8) Blueprinting [KeywordSet](#page-90-1)

<span id="page-180-0"></span>**C.6.6 Deleted Traceables in 4.2.2**

<span id="page-180-1"></span>**C.7 Change History R4.3.0**

<span id="page-180-2"></span>**C.7.1 Added Constraints in 4.3.0**

ments

[Baseline](#page-100-0)

[\[constr\\_2609\]](#page-99-1) Single revision per AUTOSAR standard

ification Baseline

[\[constr\\_2610\]](#page-103-5) No alternativeName if matching via shortName

specified concrete meta-class

specified abstract meta-class

[gationTailoring](#page-133-3), only

the referenced Baseline

[eTailoring](#page-135-4), only

classes

[line](#page-100-0)

[PrimitiveAttributeTailoring](#page-131-0), only

[\[constr\\_2619\]](#page-129-6) No [AttributeTailoring](#page-128-3) for Derived or Abstract Attributes

specified reference of the meta-class

**Id Heading**

[\[constr\\_2624\]](#page-129-7) [AttributeTailoring](#page-128-3).[variationRestriction](#page-129-4) only applicable for «atpVaria-

**Table C.16: Added Constraints in 4.3.0**

**Table C.17: Changed Constraints in 4.3.0**

[constr\_2542] Compatibility of [longName](#page-224-0), [desc](#page-220-2) and [introduction](#page-220-0) of blueprint and blueprinted

**Table C.18: Deleted Constraints in 4.3.0**

[\[TPS\\_STDT\\_00083\]](#page-87-1) Blueprinting [ClientServerInterfaceToBswModuleEntry-](#page-203-0)

[\[TPS\\_STDT\\_00084\]](#page-87-2) [ClientServerOperationBlueprintMapping](#page-88-0) predetermines the implementation of an [ClientServerOperation](#page-203-1) [\[TPS\\_STDT\\_00085\]](#page-48-0) Compatibility of [longName](#page-224-0), [desc](#page-220-2) and [introduction](#page-220-0) of blueprint and

[\[TPS\\_STDT\\_00088\]](#page-20-1) Representation of constraint items in AUTOSAR non template documents [\[TPS\\_STDT\\_00089\]](#page-26-1) Identifying specification items which are constraints in AUTOSAR non tem-

[\[TPS\\_STDT\\_00107\]](#page-126-1) Validation Semantics of global [ConcreteClassTailoring](#page-123-0).[multiplici](#page-123-5)[tyRestriction](#page-123-5) with [validationRoot](#page-123-1)==true [\[TPS\\_STDT\\_00108\]](#page-126-2) Validation Semantics of global [ConcreteClassTailoring](#page-123-0).[multiplici](#page-123-5)[tyRestriction](#page-123-5) with [validationRoot](#page-123-1)==false

182 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

tion» attributes

[\[constr\\_2546\]](#page-49-3) References in derived model elements

[\[constr\\_2553\]](#page-48-3) [shortName](#page-228-0) shall follow the pattern defined in the Blueprint

[constr\_2555] Derived objects may have more attributes than the blueprints

[BlueprintMapping](#page-203-0)

blueprinted element

plate documents [\[TPS\\_STDT\\_00090\]](#page-63-3) Blueprinting [BswEntryRelationshipSet](#page-64-1) [\[TPS\\_STDT\\_00091\]](#page-64-0) Blueprinting [BswEntryRelationshipSet](#page-64-1) [\[TPS\\_STDT\\_00100\]](#page-94-2) Motivation of Description of Data Exchange Points [\[TPS\\_STDT\\_00101\]](#page-150-1) Compatibility of [ConcreteClassTailoring](#page-123-0)s

[\[TPS\\_STDT\\_00104\]](#page-103-1) Referencing Custom Specification Elements

[\[TPS\\_STDT\\_00087\]](#page-48-2) Derived objects may have more attributes than the blueprints

[\[TPS\\_STDT\\_00102\]](#page-102-1) Referencing AUTOSAR Specification Elements via shortName [\[TPS\\_STDT\\_00103\]](#page-102-2) Referencing AUTOSAR Specification Elements via alternativeName

[\[TPS\\_STDT\\_00086\]](#page-48-1) Specify a name pattern in blueprints

<span id="page-181-0"></span>**C.7.2 Changed Constraints in 4.3.0**

<span id="page-181-1"></span>**C.7.3 Deleted Constraints in 4.3.0**

element

<span id="page-181-2"></span>**C.7.4 Added Traceables in 4.3.0**

[\[TPS\\_STDT\\_00105\]](#page-110-1) Serialized Profile [\[TPS\\_STDT\\_00106\]](#page-110-2) Effective Profile

**Id Heading**

[constr\_2543] Specify a name pattern in blueprints

**Id Heading**

**Id Heading**

[\[TPS\\_STDT\\_00109\]](#page-119-2) AUTOSAR Standardized Concrete Meta-Classes [\[TPS\\_STDT\\_00110\]](#page-147-1) Identification of Potential Interoperability Issues

[\[TPS\\_STDT\\_00112\]](#page-133-2) Validation Semantics of [ClassTailoring](#page-122-1).[multiplicityRestriction](#page-123-5)

[\[TPS\\_STDT\\_00113\]](#page-127-0) Validation Semantics of [AbstractClassTailoring](#page-121-0).[multiplicityRe-](#page-123-5)

[\[TPS\\_STDT\\_00114\]](#page-129-2) [MultiplicityRestrictionWithSeverity](#page-108-1) in the context of [ClassTai-](#page-122-1)

[\[TPS\\_STDT\\_00119\]](#page-135-2) Validation Semantics of [ClassTailoring](#page-122-1).[multiplicityRestriction](#page-123-5)

[\[TPS\\_STDT\\_00123\]](#page-116-0) Guidance on how to specify [SpecificationDocumentScope](#page-117-2) and [Docu-](#page-117-1)

in the context of [ReferenceTailoring](#page-135-4).[typeTailoring](#page-135-5)

[\[TPS\\_STDT\\_00116\]](#page-95-1) Limitation of Analysis of Profile of Data Exchange Points

in the context of [AggregationTailoring](#page-133-3).[typeTailoring](#page-133-4)

[loring](#page-122-1) vs. [AggregationTailoring](#page-133-3)/[ReferenceTailoring](#page-135-4)

[\[TPS\\_STDT\\_00111\]](#page-136-3) AUTOSAR Standardized Constraints

[striction](#page-123-5)

[\[TPS\\_STDT\\_00117\]](#page-96-0) Agreed Profile of Data Exchange Point

[\[TPS\\_STDT\\_00120\]](#page-97-2) Purpose of [DataExchangePoint](#page-99-0)

[\[TPS\\_STDT\\_00124\]](#page-105-1) Purpose of [SpecElementScope](#page-105-2) [\[TPS\\_STDT\\_00125\]](#page-137-3) Trigger for Evaluation of Constraints [\[TPS\\_STDT\\_00126\]](#page-106-1) Definition: Data Format Elements

[\[TPS\\_STDT\\_00130\]](#page-113-0) Navigation strategy for validation

[\[TPS\\_STDT\\_00132\]](#page-137-6) Purpose of [SdgTailoring](#page-138-3)

[\[TPS\\_STDT\\_00131\]](#page-151-0) Compatibility of [AggregationTailoring](#page-133-3)

[\[TPS\\_STDT\\_00133\]](#page-151-1) Compatibility of [ReferenceTailoring](#page-135-4)

[\[TPS\\_STDT\\_00140\]](#page-132-4) Purpose of [AggregationTailoring](#page-133-3)

[\[TPS\\_STDT\\_00144\]](#page-128-2) Purpose of [AttributeTailoring](#page-128-3) [\[TPS\\_STDT\\_00145\]](#page-119-3) Purpose of [ClassTailoring](#page-122-1)

[\[TPS\\_STDT\\_00147\]](#page-136-4) Purpose of [ConstraintTailoring](#page-136-5) [\[TPS\\_STDT\\_00156\]](#page-115-1) Purpose of [SpecificationScope](#page-116-2) [\[TPS\\_STDT\\_00157\]](#page-118-1) Purpose of [DataFormatTailoring](#page-208-2) [\[TPS\\_STDT\\_00159\]](#page-129-3) Semantics of Attribute that is in Scope [\[TPS\\_STDT\\_00160\]](#page-149-3) Compatibility of [DocumentElementScope](#page-117-1)s

[\[TPS\\_STDT\\_00168\]](#page-111-1) Share documentation of Rationale [\[TPS\\_STDT\\_00169\]](#page-135-3) Handling of unresolved references

[\[TPS\\_STDT\\_00122\]](#page-98-1) Purpose of [Baseline](#page-100-0)

[\[TPS\\_STDT\\_00127\]](#page-112-2) Validation Environment

[\[TPS\\_STDT\\_00118\]](#page-97-3) Compliance with Profile of Data Exchange Point

[mentElementScope](#page-117-1)

[\[TPS\\_STDT\\_00128\]](#page-149-2) Compatibility of [SpecificationDocumentScope](#page-117-2)s

[\[TPS\\_STDT\\_00134\]](#page-151-2) Compatibility of [PrimitiveAttributeTailoring](#page-131-0) [\[TPS\\_STDT\\_00135\]](#page-150-2) Compatibility of [ClassContentConditional](#page-123-2) [\[TPS\\_STDT\\_00136\]](#page-150-3) Compatibility of [AttributeTailoring](#page-128-3) [\[TPS\\_STDT\\_00138\]](#page-134-2) Purpose of [ReferenceTailoring](#page-135-4)

[\[TPS\\_STDT\\_00139\]](#page-134-3) AUTOSAR Standardized References of Meta-Class

[\[TPS\\_STDT\\_00141\]](#page-132-5) AUTOSAR Standardized Aggregations of Meta-Class [\[TPS\\_STDT\\_00142\]](#page-130-2) Purpose of [PrimitiveAttributeTailoring](#page-131-0)

[\[TPS\\_STDT\\_00146\]](#page-119-4) AUTOSAR Standardized Abstract Meta-Classes

[\[TPS\\_STDT\\_00163\]](#page-126-3) Validation Semantics of [ConcreteClassTailoring](#page-123-0)

183 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00164\]](#page-137-4) Semantics of a Constraint that is out of Scope [\[TPS\\_STDT\\_00165\]](#page-137-5) Semantics of Constraint that is in Scope [\[TPS\\_STDT\\_00167\]](#page-138-2) Semantics of SdgTailoring that is in scope

[\[TPS\\_STDT\\_00143\]](#page-130-3) AUTOSAR Standardized Primitive Attributes of Meta-Class

[\[TPS\\_STDT\\_00129\]](#page-112-1) Semantics of [DataFormatElementScope](#page-112-4) with [inScope](#page-105-3)==true

[\[TPS\\_STDT\\_00121\]](#page-98-0) High-level Overview Description of [DataExchangePoint](#page-99-0)

[\[TPS\\_STDT\\_00115\]](#page-95-0) Analysis of Tool Compatibility

[\[TPS\\_STDT\\_00170\]](#page-111-2) Local documentation of Rationale

[\[TPS\\_STDT\\_00176\]](#page-107-5) Context specific Tailoring [\[TPS\\_STDT\\_00177\]](#page-119-5) Global [ClassTailoring](#page-122-1) [\[TPS\\_STDT\\_00178\]](#page-119-6) Role Specific [ClassTailoring](#page-122-1) [\[TPS\\_STDT\\_00179\]](#page-119-7) Conditional [ClassTailoring](#page-122-1) [\[TPS\\_STDT\\_00180\]](#page-119-8) Invariant Content Model [\[TPS\\_STDT\\_00181\]](#page-120-0) Conditional Content Model

[\[TPS\\_STDT\\_00183\]](#page-149-4) Compatibility of [Baseline](#page-100-0)s

[\[TPS\\_STDT\\_00172\]](#page-107-3) Purpose of [RestrictionWithSeverity](#page-107-6) [\[TPS\\_STDT\\_00173\]](#page-107-2) Purpose of [ValueRestrictionWithSeverity](#page-108-0)

[\[TPS\\_STDT\\_00174\]](#page-107-0) Purpose of [MultiplicityRestrictionWithSeverity](#page-108-1) [\[TPS\\_STDT\\_00175\]](#page-107-4) Purpose of [VariationRestrictionWithSeverity](#page-109-0)

[\[TPS\\_STDT\\_00182\]](#page-126-4) Validation Semantics of [AbstractClassTailoring](#page-121-0)

[\[TPS\\_STDT\\_00191\]](#page-140-5) Purpose of Baseline Profile of Data Exchange Point

[\[TPS\\_STDT\\_00201\]](#page-152-0) Compatibility of [VariationRestrictionWithSeverity](#page-109-0).[variation](#page-109-6) [\[TPS\\_STDT\\_00202\]](#page-152-1) Compatibility of [VariationRestrictionWithSeverity](#page-109-0).[validBind-](#page-109-7)

[\[TPS\\_STDT\\_00206\]](#page-153-1) Compatibility of [UnresolvedReferenceRestrictionWithSeverity](#page-241-1) [\[TPS\\_STDT\\_00207\]](#page-146-1) Default [ReferenceTailoring](#page-135-4).[unresolvedReferenceRestriction](#page-135-6)

**Table C.19: Added Traceables in 4.3.0**

[\[TPS\\_STDT\\_00042\]](#page-24-0) namePattern for [shortName](#page-228-0)s of [TraceableText](#page-30-0) in Standardization Docu-

184 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00203\]](#page-145-0) Default [PrimitiveAttributeTailoring](#page-131-0).[valueRestriction](#page-131-3) [\[TPS\\_STDT\\_00204\]](#page-146-0) Default [PrimitiveAttributeTailoring](#page-131-0).[defaultValueHandling](#page-131-1)

[\[TPS\\_STDT\\_00210\]](#page-152-2) Compatibility of [MultiplicityRestrictionWithSeverity](#page-108-1)

[\[TPS\\_STDT\\_00193\]](#page-141-1) Default Scope of AUTOSAR Specification Elements

[\[TPS\\_STDT\\_00186\]](#page-107-1) Scope and Restrictions of Data Format Elements

[\[TPS\\_STDT\\_00188\]](#page-115-2) Purpose of [SpecificationDocumentScope](#page-117-2) [\[TPS\\_STDT\\_00190\]](#page-141-2) Default Scope of concrete Meta Classes

[\[TPS\\_STDT\\_00192\]](#page-140-4) Default Scope of AUTOSAR Specifications

[\[TPS\\_STDT\\_00196\]](#page-141-3) Default Validation Root of concrete Meta Classes [\[TPS\\_STDT\\_00197\]](#page-141-4) Default [multiplicityRestriction](#page-123-5) of Meta Classes [\[TPS\\_STDT\\_00198\]](#page-143-1) Default [multiplicityRestriction](#page-128-4) of Meta Attributes [\[TPS\\_STDT\\_00199\]](#page-144-0) Default [variationRestriction](#page-129-4) of Meta Attributes [\[TPS\\_STDT\\_00200\]](#page-142-0) Default [variationRestriction](#page-123-4) of Meta Classes

[\[TPS\\_STDT\\_00205\]](#page-153-0) Compatibility of [ValueRestrictionWithSeverity](#page-108-0)

[\[TPS\\_STDT\\_00029\]](#page-22-0) Representation of test items in AUTOSAR documents

[\[TPS\\_STDT\\_00078\]](#page-20-0) Representation of requirements in AUTOSAR documents [\[TPS\\_STDT\\_00080\]](#page-19-0) Representation of specification items in AUTOSAR documents [\[TPS\\_STDT\\_00081\]](#page-19-1) Representation of constraint items in AUTOSAR documents

[\[TPS\\_STDT\\_00208\]](#page-151-3) Compatibility of [ConstraintTailoring](#page-136-5)s

[\[TPS\\_STDT\\_00187\]](#page-116-1) Purpose of [DocumentElementScope](#page-117-1)

[\[TPS\\_STDT\\_00195\]](#page-143-0) Default Scope of Meta Attributes

[ingTime](#page-109-7)

[\[TPS\\_STDT\\_00209\]](#page-151-4) Compatibility of [SdgTailoring](#page-138-3)s

<span id="page-183-0"></span>**C.7.5 Changed Traceables in 4.3.0**

[\[TPS\\_STDT\\_00005\]](#page-47-1) Compliance with Blueprints

ments [\[TPS\\_STDT\\_00044\]](#page-53-0) Transferring [VariationPoint](#page-52-1) [\[TPS\\_STDT\\_00077\]](#page-70-8) Blueprinting [KeywordSet](#page-90-1)

**Id Heading**

**Table C.20: Changed Traceables in 4.3.0**

185 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-184-0"></span>**C.7.6 Deleted Traceables in 4.3.0**

<span id="page-184-1"></span>**C.8 Change History R4.3.1**

<span id="page-184-2"></span>**C.8.1 Added Constraints in 4.3.1**

<span id="page-184-3"></span>**C.8.2 Changed Constraints in 4.3.1**

<span id="page-184-4"></span>**C.8.3 Deleted Constraints in 4.3.1**

<span id="page-184-5"></span>**C.8.4 Added Traceables in 4.3.1**

<span id="page-184-6"></span>**C.8.5 Changed Traceables in 4.3.1**

<span id="page-184-7"></span>**C.8.6 Deleted Traceables in 4.3.1**

none

none

none

none

none

none

<span id="page-185-0"></span>**C.9 Change History R4.4.0**

<span id="page-185-1"></span>**C.9.1 Added Constraints in 4.4.0**

<span id="page-185-2"></span>**C.9.2 Changed Constraints in 4.4.0**

<span id="page-185-3"></span>**C.9.3 Deleted Constraints in 4.4.0**

<span id="page-185-4"></span>**C.9.4 Added Traceables in 4.4.0**

<span id="page-185-5"></span>**C.9.5 Changed Traceables in 4.4.0**

<span id="page-185-6"></span>**C.9.6 Deleted Traceables in 4.4.0**

[\[TPS\\_STDT\\_00006\]](#page-59-2) Applying Expression Pattern

[\[TPS\\_STDT\\_00045\]](#page-53-1) Transferring Objects in General

[\[TPS\\_STDT\\_00021\]](#page-60-0) Specialization of [BlueprintFormula](#page-193-1)

[\[TPS\\_STDT\\_00047\]](#page-50-1) Ignore Blueprint Attributes in Non Blueprints

[\[TPS\\_STDT\\_00086\]](#page-48-1) Specify a name pattern or a blueprint value in blueprints

**Number Heading**

**Number Heading**

[\[constr\\_2625\]](#page-18-3) Allowed uptraces wrt. life cycles

**Table C.21: Added Constraints in 4.4.0**

**Table C.22: Changed Constraints in 4.4.0**

[\[constr\\_2553\]](#page-48-3) [shortName](#page-228-0) shall follow the pattern defined in the Blueprint

[\[TPS\\_STDT\\_00092\]](#page-59-6) Return values of the [BlueprintFormula](#page-193-1).ecuc query

[\[TPS\\_STDT\\_00211\]](#page-98-2) Specification of the AUTOSAR Standards that are part of the [Baseline](#page-100-0)

**Table C.23: Added Traceables in 4.4.0**

**Table C.24: Changed Traceables in 4.4.0**

186 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[constr\\_2554\]](#page-47-3) Derived objects shall match the blueprints [\[constr\\_2569\]](#page-53-4) Purely Blueprint Motivated [VariationPoint](#page-52-1)s

**Number Heading**

**Number Heading**

none

<span id="page-186-0"></span>**C.10 Change History R19-11**

<span id="page-186-1"></span>**C.10.1 Added Constraints in 19-11**

<span id="page-186-2"></span>**C.10.2 Changed Constraints in 19-11**

<span id="page-186-3"></span>**C.10.3 Deleted Constraints in 19-11**

<span id="page-186-4"></span>**C.10.4 Added Traceables in 19-11**

<span id="page-186-5"></span>**C.10.5 Changed Traceables in 19-11**

<span id="page-186-6"></span>**C.10.6 Deleted Traceables in 19-11**

[\[TPS\\_STDT\\_00006\]](#page-59-2) Applying Expression Pattern

[\[TPS\\_STDT\\_00030\]](#page-52-0) Blueprint of [VariationPoint](#page-52-1) [\[TPS\\_STDT\\_00044\]](#page-53-0) Transferring [VariationPoint](#page-52-1) [\[TPS\\_STDT\\_00046\]](#page-53-2) Configuration dependent properties

[\[TPS\\_STDT\\_00021\]](#page-60-0) Specialization of [BlueprintFormula](#page-193-1) [\[TPS\\_STDT\\_00028\]](#page-50-3) Resolving [VariationPoint](#page-52-1) in Blueprints

[\[TPS\\_STDT\\_00048\]](#page-50-2) Express Decisions when Deriving Objects

**Number Heading**

[\[constr\\_2569\]](#page-53-4) Purely Blueprint Motivated [VariationPoint](#page-52-1)s

[\[constr\\_2556\]](#page-53-3) No Blueprint Motivated [VariationPoint](#page-52-1)s in AUTOSAR Descriptions

**Table C.25: Changed Constraints in 19-11**

**Table C.26: Changed Traceables in 19-11**

187 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Number Heading**

none

none

none

<span id="page-187-0"></span>**C.11 Change History R20-11**

<span id="page-187-1"></span>**C.11.1 Added Constraints in R20-11**

<span id="page-187-2"></span>**C.11.2 Changed Constraints in R20-11**

<span id="page-187-3"></span>**C.11.3 Deleted Constraints in R20-11**

<span id="page-187-4"></span>**C.11.4 Added Traceables in R20-11**

<span id="page-187-5"></span>**C.11.5 Changed Traceables in R20-11**

<span id="page-187-6"></span>**C.11.6 Deleted Traceables in R20-11**

**Table C.27: Changed Constraints in R20-11**

188 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[\[constr\\_2540\]](#page-23-2) Tagged text category

**Number Heading**

none

none

none

none

<span id="page-188-0"></span>**D Mentioned Class Tables**

<span id="page-188-2"></span>packages of course).

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Class* **ARPackage**

*[Referrable](#page-228-1)*

*Class ARElement* (abstract)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1) Subclasses* [AclObjectSet,](#page-189-0) [AclOperation,](#page-190-0) [AclPermission,](#page-190-1) [AclRole,](#page-191-0) [AliasNameSet,](#page-191-1) ApplicationPartition, *AutosarData*

<span id="page-188-1"></span>**Table D.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*,

5

189 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

ARPackages are open sets. This means that in a file based description system multiple files can be used

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*Type*, *BaseType*, [BlueprintMappingSet,](#page-47-2) [BswEntryRelationshipSet,](#page-64-1) [BswModuleDescription,](#page-198-0) [BswModule](#page-200-0) [Entry,](#page-200-0) [BuildActionManifest,](#page-202-1) CalibrationParameterValueSet, ClientIdDefinitionSet, [ClientServerInterfaceTo](#page-203-0) [BswModuleEntryBlueprintMapping,](#page-203-0) [Collection,](#page-204-0) [CompuMethod,](#page-205-0) [ConsistencyNeedsBlueprintSet,](#page-207-1) Constant Specification, ConstantSpecificationMappingSet, CpSoftwareCluster, CpSoftwareClusterBinaryManifest Descriptor, CpSoftwareClusterMappingSet, CpSoftwareClusterResourcePool, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, [DataConstr,](#page-208-0) [DataExchangePoint,](#page-99-0) Data TransformationSet, [DataTypeMappingSet,](#page-209-0) *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, [Documentation,](#page-209-1) E2EProfileCompatibilityProps, [EcucDefinitionCollection,](#page-213-0) EcucDestinationUriDefSet, EcucModuleConfigurationValues, [EcucModuleDef,](#page-215-0) EcucValueCollection, End ToEndProtectionSet, EthIpProps, EthTcpIpIcmpProps, EthTcpIpProps, EvaluatedVariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, [FlatMap,](#page-218-0) GeneralPurposeConnection, Hw Category, HwElement, HwType, IPSecConfigProps, IPv6ExtHeaderFilterSet, *IdsCommonElement*, Ids Design, *Implementation*, InterpolationRoutineMappingSet, J1939ControllerApplication, [KeywordSet,](#page-90-1) [Life](#page-222-1) [CycleInfoSet,](#page-222-1) [LifeCycleStateDefinitionGroup,](#page-222-3) McFunction, McGroup, [ModeDeclarationGroup,](#page-223-1) Mode DeclarationMappingSet, PhysicalDimension, PhysicalDimensionMappingSet, *[PortInterface](#page-226-0)*, [PortInterface](#page-227-2) [MappingSet,](#page-227-2) [PortPrototypeBlueprint,](#page-74-0) PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, [SdgDef,](#page-233-0) SignalServiceTranslationPropsSet, SomeipSd ClientEventGroupTimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroup TimingConfig, SomeipSdServerServiceInstanceConfig, [SwAddrMethod,](#page-234-0) SwAxisType, *[SwComponent](#page-236-0) [Type](#page-236-0)*, SwRecordLayout, SwSystemconst, SwSystemconstantValueSet, [SwcBswMapping,](#page-237-1) System, SystemSignal, SystemSignalGroup, TDCpSoftwareClusterMappingSet, TcpOptionFilterSet, *Timing Extension*, TlvDataIdDefinitionSet, TransformationPropsSet, Unit, UnitGroup, ViewMapSet

thus allowing for an unlimited package hierarchy.

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=element.shortName, element.variation

the basis for all relative references within the package. The base needs to be selected according to the base

atp.Splitkey=arPackage.shortName, arPackage.variation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

4

**Tags:**

**Tags:**

**Tags:**

referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

<span id="page-189-0"></span>**Table D.2: ARPackage**

*Note* This meta class represents the ability to denote a set of objects for which roles and rights (access control

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

aclScope AclScopeEnum 1 attr this indicates the scope of the referenced objects. collection [Collection](#page-204-0) 0..1 ref This indicates that the relevant objects are specified via a

5

190 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

lists) shall be defined. It basically can define the objects based on

• the definition of the object (in a definition - value pattern)

• the artifact in which the objects are serialized

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=10

attribute within the references. **Stereotypes:** atpSplitable

atp.Splitkey=referenceBase.shortLabel

\* attr This specifies that the considered objects as instances of

the ones being derived from the associated blueprint.

the denoted meta class.

**Stereotypes:** atpUriDef

collection.

[AtpBlueprint](#page-44-0) \* ref This association indicates that the considered objects are

arPackage [ARPackage](#page-188-1) \* aggr This represents a sub package within an ARPackage,

element [PackageableElement](#page-226-1) \* aggr Elements that are part of this package

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

• individual reference objects **Tags:**atp.recommendedPackage=AclObjectSets

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

• the nature of objects • the involved blueprints

*Class* **ARPackage**

*Class* **AclObjectSet**

aclObjectClass ReferrableSubtypes Enum

derivedFrom Blueprint

\* aggr This indicates an engineering object. The AclPermission relates to all objects in this partial model.

placed in the specified engineering object.

<<atpSplitable>>

control.

parameter.

[AclOperation](#page-190-0) \* ref This indicates that the related operations are also implied.

operation.

stakeholders.

times.

**Stereotypes:** atpUriDef

Def.

This also implies that the other objects in this set shall be

Note that semantic constraints apply with respect to

objects (e.g. a singular package). Main usage is, if one does not want to create a collection specifically for access

right to manipulate the value of a particular ecuc parameter is denoted by reference to the definition of the

Note that this can also be a reference to a Standard Module Definition. Therefore it is stereotyped by atpUri

Therefore the permission is also granted for this

which the AclPemission is applicable. The values are subject to mutual agreement between the involved

For examples the values can be the names of binding

4

object [Referrable](#page-228-1) \* ref This association applies a particular (usually small) set of

objectDefinition AtpDefinition \* ref This denotes an object by its definition. For example the

<span id="page-190-0"></span>**Table D.3: AclObjectSet**

*Note* This meta class represents the ability to denote a particular operation which may be performed on

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

<span id="page-190-1"></span>**Table D.4: AclOperation**

*Note* This meta class represents the ability to represent permissions granted on objects in an AUTOSAR

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

aclContext NameToken \* attr This attribute is intended to specify the context under

5

191 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Class* **AclObjectSet**

*Class* **AclOperation**

*Class* **AclPermission**

model.

implied Operation

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

**Tags:**atp.recommendedPackage=AclOperations

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

**Tags:**atp.recommendedPackage=AclPermissions

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

objects in an AUTOSAR model.

*Attribute Type Mult. Kind Note*

AutosarEngineering

Object

engineering Object

4

aclOperation [AclOperation](#page-190-0) \* ref This denotes an operation which is granted by the given

aclRole [AclRole](#page-191-0) \* ref This denotes the role (individual or even organization) for

aclScope AclScopeEnum 1 attr This indicates the scope of applied permissions: explicit,

**Table D.5: AclPermission**

*Note* This meta class represents the ability to specify a particular role which is used to grant access rights to

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

<span id="page-191-1"></span>**Table D.6: AclRole**

*Note* This meta-class represents a set of AliasNames. The AliasNameSet can for example be an input to the

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

<span id="page-191-2"></span>**Table D.7: AliasNameSet**

5

192 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Tags:**

Point.shortLabel

aliasName AliasNameAssignment 1..\* aggr AliasNames contained in the AliasNameSet.

ldapUrl UriString 0..1 attr This is an URL which allows to represent users or

<span id="page-191-0"></span>AUTOSAR model. The purpose of this meta-class is to support the mutual agreements between the

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

**Tags:**atp.recommendedPackage=AclRoles

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

*Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=AliasNameSets

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

involved parties.

A2L-Generator.

*Class ApplicationDataType* (abstract)

applies.

AclPermission.

descendant, dependent;

which the AclPermission. is granted.

organizations taking the particular role.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=aliasName.shortLabel, aliasName.variation

aclObject [AclObjectSet](#page-189-0) \* ref This denotes an object to which the AclPermission

*Class* **AclPermission**

*Class* **AclRole**

*Class* **AliasNameSet**

4

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *AtpClassifier*, *AtpType*, *AutosarDataType*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

<span id="page-192-1"></span>**Table D.8: ApplicationDataType**

*Note* An argument of an operation, much like a data element, but also carries direction information and is

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

<span id="page-192-0"></span>**Table D.9: ArgumentDataPrototype**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior [SwcInternalBehavior](#page-237-0) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

5

193 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*, *[SwComponentType](#page-236-0) Subclasses* ApplicationSwComponentType, ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

0..1 attr This attribute specifies the direction of the argument

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

primitive arguments and structures.

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

prototype.

*Class ApplicationDataType* (abstract)

Types only.

*Class* **ArgumentDataPrototype**

direction ArgumentDirection Enum

serverArgument ImplPolicy

*[Referrable](#page-223-0)*, *[Referrable](#page-228-1)*

ServerArgumentImpl PolicyEnum

*Class AtomicSwComponentType* (abstract)

*Attribute Type Mult. Kind Note*

whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, ApplicationPrimitiveDataType

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

owned by a particular ClientServerOperation.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

distributed across multiple ECUs.

Type, ServiceSwComponentType *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

4

<span id="page-193-0"></span>**Table D.10: AtomicSwComponentType**

ComponentType.

**Stereotypes:** atpSplitable

**Tags:**atp.Splitkey=symbolProps.shortName

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Note* This enumerator specifies the applicable binding times for the pre build variation points.

• Coding by hand, based on requirements document. • Tool based code generation, e.g. from a model.

• Only code for the selected variant(s) is actually generated.

linkTime Configure what is included in object code, and what is omitted Based on which variant(s) are selected

preCompileTime This is typically the C-Preprocessor. Exclude parts of the code from the compilation process, e.g.,

• SWC Prototypes and the Connections between SWCprototypes.

<span id="page-193-1"></span>**Table D.11: BindingTimeEnum**

*Note* This class express the extension of the Formula Language to provide formalized blueprint-Value resp.

ecuc EcucDefinitionElement 1 ref The EcucDefinitionElement serves as a argument for the

5

194 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

formular.

• Designing the Communication Matrix and Data Mapping

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintFormula

• Software Component types (PortInterfaces).

• ECUs and interconnecting Networks

E.g. for modules that are delivered as object code (as opposed to those that are delivered as source

because they are not required for the selected variant, because they are incompatible with the selected variant, because they require resources that are not present in the selected variant. Object code is only generated for the selected variant(s). The code that is excluded at this stage code will

*Class AtomicSwComponentType* (abstract)

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

not be available at later stages. **Tags:**atp.EnumerationLiteralIndex=2

• Designing the Topology

**Tags:**atp.EnumerationLiteralIndex=3

*Base ARObject*, *FormulaExpression*, *SwSystemconstDependentFormula*

• The model may contain variants.

*Enumeration* **BindingTimeEnum**

code)

systemDesignTime • Designing the VFB.

*Class* <<atpMixedString>> **BlueprintFormula**

blueprintCondition.

*Attribute Type Mult. Kind Note*

*Literal Description*

codeGeneration

Time

verbatim text. Note that the result of this is same as

be available for each instance of the Basic Software Module. The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the Basic Software Module's

implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

selects the options of the Schedule Manager API

atp.Splitkey=bswPerInstanceMemoryPolicy, bswPer InstanceMemoryPolicy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Policy for a arTypedPerInstanceMemory The policy

formula keyword "undefined".

4

<span id="page-194-0"></span>**Table D.12: BlueprintFormula**

verbatim MultiLanguageVerbatim 1 aggr This represents an informal term in the expression as

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Generic

<span id="page-194-2"></span>derivedObject [AtpBlueprintable](#page-44-1) 1 ref This represents the object which was derived from the

*Note* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-219-0)*, *InternalBehavior*, *[Multilanguage](#page-223-0)*

<span id="page-194-3"></span>**Table D.13: BlueprintMapping**

blueprint.

Scheduler. It is possible to have several different BswInternalBehaviors referring to the same BswModule

[VariableDataPrototype](#page-242-2) \* aggr Defines an AUTOSAR typed memory-block that needs to

objects.

**Tags:**

generation.

**Tags:**

5

195 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Note* This meta-class represents the ability to map two an object and its blueprint.

<span id="page-194-1"></span>blueprint [AtpBlueprint](#page-44-0) 1 ref This represents the mapped blueprint.

*Class* <<atpMixedString>> **BlueprintFormula**

*Class* **BlueprintMapping**

*Class* **BswInternalBehavior**

arTypedPer Instance Memory

bswPerInstance MemoryPolicy

Description.

*[Referrable](#page-223-0)*, *[Referrable](#page-228-1)*

BswPerInstance MemoryPolicy

*Attribute Type Mult. Kind Note*

Blueprint

*Base ARObject*, *[AtpBlueprintMapping](#page-44-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

the options of the Schedule Manager API generation.

atp.Splitkey=clientPolicy, clientPolicy.variationPoint.short

atp.Splitkey=entity.shortName, entity.variationPoint.short

atp.Splitkey=event.shortName, event.variationPoint.short

The policy selects the options of the Schedule Manager

atp.Splitkey=internalTriggeringPoint.shortName, internal

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Policy for an ExclusiveArea in this BswInternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

**Tags:**atp.Splitkey=includedDataTypeSet

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

module for its implementation. **Stereotypes:** atpSplitable

xml.sequenceOffset=2

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

enclosing BswModuleEntity can be executed. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=distinguishedPartition.shortName, distinguishedPartition.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Indicates an abstract partition context in which the

xml.sequenceOffset=60

xml.sequenceOffset=5

xml.sequenceOffset=10

API generation.

4

clientPolicy BswClientPolicy \* aggr Policy for a requiredClientServerEntry. The policy selects

entity BswModuleEntity \* aggr A code entity for which the behavior is described

event BswEvent \* aggr An event required by this module behavior.

**Tags:**

Label

**Tags:**

**Tags:**

Label

**Tags:**

Label

**Tags:**

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a basic software

\* aggr An internal triggering point.

**Tags:**

5

196 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Class* **BswInternalBehavior**

BswDistinguished Partition

BswExclusiveArea

BswInternalTriggering

Policy

Point

distinguished Partition

exclusiveArea Policy

includedData TypeSet

internal TriggeringPoint

4

\* aggr Policy for an internalTriggeringPoint in this BswInternal

**Stereotypes:** atpSplitable; atpVariation

\* aggr Implementation policy for the reception of mode switches. **Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

software emulation of calibration data.

\* aggr Data reception policy for inter-partition and/or inter-core

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

to support implementation variants. **Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=45

xml.sequenceOffset=55

communication.

Point.shortLabel

\* aggr Describes a read only memory object containing

atp.Splitkey=modeSenderPolicy, modeSender

Behavior. The policy selects the options of the Schedule

atp.Splitkey=parameterPolicy, parameterPolicy.variation

In contrast to constantMemory, this object is not allocated locally by the module's code, but by the BSW Scheduler and it is accessed from the BSW module via the BSW Scheduler API. The main use case is the support of

The aggregation is subject to variability with the purpose

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=receptionPolicy, receptionPolicy.variation

characteristic value(s) needed by this BswInternal Behavior. The role name perInstanceParameter is chosen in analogy to the similar role in the context of SwcInternal

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=25

xml.sequenceOffset=20

Manager API generation.

Manager API generation.

**Tags:**

**Tags:**

BswModeSenderPolicy \* aggr Implementation policy for providing a mode group.

parameterPolicy BswParameterPolicy \* aggr Policy for a perInstanceParameter in this BswInternal

**Tags:**

**Tags:**

Behavior.

**Tags:**

**Tags:**

5

197 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Point.shortLabel

Behavior.. The policy selects the options of the Schedule

atp.Splitkey=internalTriggeringPointPolicy, internal TriggeringPointPolicy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=modeReceiverPolicy, modeReceiver

*Class* **BswInternalBehavior**

PointPolicy

BswInternalTriggering

BswModeReceiver

ParameterData Prototype

receptionPolicy BswDataReception Policy

Policy

internal TriggeringPoint Policy

modeReceiver Policy

modeSender Policy

perInstance Parameter

4

**Tags:**

**Tags:**

**Tags:**

Label

steps.

**Tags:**

calls.

**Tags:**

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

**Table D.14: BswInternalBehavior**

198 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

particular item.

sendPolicy BswDataSendPolicy \* aggr Policy for a providedData. The policy selects the options

\* aggr Policy for a releasedTrigger. The policy selects the

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

the BswScheduler.

xml.sequenceOffset=50

**Stereotypes:** atpSplitable; atpVariation

\* aggr Optional definition of one or more prefixes to be used for

**Stereotypes:** atpSplitable; atpVariation

NamePrefix.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of the Schedule Manager API generation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies a trigger to be directly implemented via OS

**Stereotypes:** atpSplitable; atpVariation

Implementation.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=40

xml.sequenceOffset=15

**Stereotypes:** atpSplitable

atp.Splitkey=serviceDependency.ident.shortName, serviceDependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=triggerDirectImplementation, triggerDirect

**Tags:**atp.Splitkey=variationPointProxy.shortName

options of the Schedule Manager API generation.

atp.Splitkey=releasedTriggerPolicy, releasedTrigger

atp.Splitkey=schedulerNamePrefix.shortName, scheduler

atp.Splitkey=sendPolicy, sendPolicy.variationPoint.short

The aggregation is subject to variability with the purpose to support the conditional existence of ServiceNeeds. The aggregation is splitable in order to support that ServiceNeeds might be provided in later development

*Class* **BswInternalBehavior**

Policy

Prefix

BswService Dependency

BswTriggerDirect Implementation

BswReleasedTrigger

BswSchedulerName

releasedTrigger Policy

schedulerName

Prefix

service Dependency

triggerDirect Implementation

variationPoint Proxy

*Class* **BswModuleDescription**

bswModule Dependency

bswModule Documentation

<span id="page-198-1"></span>implemented Entry

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

*Attribute Type Mult. Kind Note*

SwComponent Documentation

<span id="page-198-0"></span>**Tags:**atp.recommendedPackage=BswModuleDescriptions

*Note* Root element for the description of a single BSW module or BSW cluster. In case it describes a BSW module, the short name of this element equals the name of the BSW module.

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

<span id="page-198-2"></span>expectedEntry [BswModuleEntry](#page-200-0) \* ref Indicates an entry which is required by this module.

BswModuleDependency \* aggr Describes the dependency to another BSW module.

**Tags:**

**Tags:**

**Tags:**

[BswModuleEntry](#page-200-0) \* ref Specifies an entry provided by this module which can be

**Tags:**

Splitable>>.

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=65

**Tags:**xml.sequenceOffset=5

internalBehavior [BswInternalBehavior](#page-194-3) \* aggr The various BswInternalBehaviors associated with a Bsw

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by the

5

199 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Documentation.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Entry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

providedEntry / expectedCallback. **Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=20

xml.sequenceOffset=6

0..1 aggr This adds a documentation to the BSW module.

atp.Splitkey=bswModuleDependency.shortName, bsw ModuleDependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=bswModuleDocumentation, bswModule

Replacement of outgoingCallback / requiredEntry.

atp.Splitkey=expectedEntry.bswModuleEntry, expected

called by other modules. This includes "main" functions, interrupt routines, and callbacks. Replacement of

atp.Splitkey=implementedEntry.bswModuleEntry, implementedEntry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

ModuleDescription can be distributed over several physical files. Therefore the aggregation is <<atp

AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally chosen.

atp.Splitkey=internalBehavior.shortName

4

providedData [VariableDataPrototype](#page-242-2) \* aggr Specifies a data prototype provided by this module in

Scheduler.

**Tags:**

**Tags:**

\* aggr Specifies that this module provides a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr A set of modes which is owned and provided by this

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module requires a client server entry

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=35

atp.Splitkey=releasedTrigger.shortName, released

which can be implemented on another parition or core.This entry is declared locally to this context and will be connected to the providedClientServerEntry of another or the same module via the configuration of the BSW

5

xml.sequenceOffset=55

ComponentType.

xml.sequenceOffset=25

SwComponentType.

**Tags:**

**Tags:**

Scheduler.

5

200 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

releasedTrigger Trigger \* aggr A Trigger released by this module or cluster. It can be

xml.sequenceOffset=45

which can be called from another parition or core.This entry is declared locally to this context and will be connected to the requiredClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=providedClientServerEntry.shortName, providedClientServerEntry.variationPoint.shortLabel

order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData of another or the same module via the configuration of the BSW Scheduler.

atp.Splitkey=providedData.shortName, provided

module or cluster. It can be connected to the required ModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via ports by an associated ServiceSwComponentType, EcuAbstraction SwComponentType or ComplexDeviceDriverSw

atp.Splitkey=providedModeGroup.shortName, provided

connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated ServiceSwComponentType, Ecu AbstractionSwComponentType or ComplexDeviceDriver

*Class* **BswModuleDescription**

Entry

BswModuleClientServer

ModeDeclarationGroup

BswModuleClientServer

Entry

Prototype

providedClient ServerEntry

providedMode Group

requiredClient ServerEntry

4

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

atp.Splitkey=requiredClientServerEntry.shortName, requiredClientServerEntry.variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module or cluster depends on a certain

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=40

atp.Splitkey=requiredTrigger.shortName, required

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=60

xml.sequenceOffset=30

BswScheduler.

BswScheduler.

**Tags:**

The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules for "infixes" apply, see description of class

**Tags:**

requiredTrigger Trigger \* aggr Specifies that this module or cluster reacts upon an

<span id="page-200-0"></span>**Table D.15: BswModuleDescription**

*Note* This class represents a single API entry (C-function prototype) into the BSW module or cluster.

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

5

201 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

atp.Splitkey=requiredData.shortName, required

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

atp.Splitkey=requiredModeGroup.shortName, required

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

xml.sequenceOffset=50

4

requiredData [VariableDataPrototype](#page-242-2) \* aggr Specifies a data prototype required by this module in oder

**Tags:**

**Tags:**

*Class* **BswModuleDescription**

ModeDeclarationGroup

Prototype

*Class* **BswModuleEntry**

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:**atp.recommendedPackage=BswModuleEntrys

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

BswImplementation.

requiredMode Group

4

bswEntryKind BswEntryKindEnum 0..1 attr This describes whether the entry is concrete or abstract.

callType BswCallType 1 attr The type of call associated with this service.

isReentrant Boolean 1 attr Reentrancy from the viewpoint of function callers:

isSynchronous Boolean 1 attr Synchronicity from the viewpoint of function callers:

returnType [SwServiceArg](#page-236-1) 0..1 aggr The return type belonging to this bswModuleEntry.

serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

role [Identifier](#page-55-3) 0..1 attr Specifies the role of the entry in the given context. It shall

[SwServiceArg](#page-236-1) \* aggr An argument belonging to this BswModuleEntry.

**Tags:**

concrete.

BswExecutionContext 1 attr Specifies the execution context which is required (in case

NameToken 0..1 attr This attribute is used to control the generation of function

**Stereotypes:** atpVariation

xml.sequenceOffset=45

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=25

**Tags:**xml.sequenceOffset=30

vh.latestBindingTime=blueprintDerivationTime

If the attribute is missing the entry is considered as

of entries into this module) or guaranteed (in case of entries called from this module) for this service.

prototypes. If set to "RTE", the RTE generates the function prototypes in the Module Interlink Header File.

before the service has finished.

before is has finished.

**Tags:**xml.sequenceOffset=15

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=35

proprietary identification. **Tags:**xml.sequenceOffset=5

call.

**Table D.16: BswModuleEntry**

202 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Interfaces of AUTOSAR basic software. For

1 attr Denotes the implementation policy as a standard function

• True: Enables the service to be invoked again,

• False: It is prohibited to invoke the service again

• True: This calls a synchronous service, i.e. the service is completed when the call returns. • False: The service (on semantical level) may not

be complete when the call returns.

be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one instance).

non-standardized interfaces, it can optionally be used for

call, inline function or macro. This has to be specified on interface level because it determines the signature of the

*Class* **BswModuleEntry**

argument (ordered)

execution Context

function Prototype Emitter

swServiceImpl Policy

SwServiceImplPolicy

Enum

*Class* **BuildAction**

predecessor Action

required Environment <span id="page-202-2"></span>*[Referrable](#page-228-1)*

*Class* **BuildActionEnvironment**

*Class* **BuildActionManifest**

**Tags:**

xml.globalElement=false

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest *Note* This meta-class represents the ability to specify a build action.

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest

is the processing of ECUC parameter values.

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

atp.recommendedPackage=BuildActionManifests

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to specify a build action environment.

*Base ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

sdg Sdg \* aggr This represents a general data structure intended to

<span id="page-202-1"></span>**Table D.18: BuildActionEnvironment**

*Note* This meta-class represents the ability to specify a manifest for processing artifacts. An example use case

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

buildAction [BuildAction](#page-202-2) \* aggr This represents a particular action in the build chain.

5

203 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *BuildActionEntity*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*,

createdData BuildActionIoElement \* aggr This represents the artifacts which are cated by the

followUpAction [BuildAction](#page-202-2) \* ref This association specifies a set of follow up actions.

inputData BuildActionIoElement \* aggr This represents the artifacts which are read by the

modifiedData BuildActionIoElement \* aggr This denotes the data which are modifed by the action.

<span id="page-202-0"></span>**Table D.17: BuildAction**

processor.

processor.

[BuildAction](#page-202-2) \* ref This association specifies a set of predecessors. These

order.

[BuildActionEnvironment](#page-202-0) 1 ref This represents the environment which is required to use

**Tags:**xml.sequenceOffset=-80

immediately after the given action..

**Tags:**xml.sequenceOffset=-90

the specified Processor.

**Stereotypes:** atpVariation

actions shall be finished before but necessarily

These actions need to be performed in the specified

denote parameters for the BuildActionEnvironment.

**Tags:**vh.latestBindingTime=blueprintDerivationTime

4

dynamicAction [BuildAction](#page-202-2) \* ref This denots an Action which is to be executed as part of

startAction [BuildAction](#page-202-2) \* ref This specifies the list of actions to be performed at the

tearDownAction [BuildAction](#page-202-2) \* ref This specifies the set of action which shall be performed

**Table D.19: BuildActionManifest**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::ClientServerInterfaceToBsw

*Note* This represents a mapping between one ClientServerInterface blueprint and BswModuleEntry blueprint

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*,

in order to express the intended implementation of ClientServerOperations by specific BswModuleEntries under consideration of PortDefinedArguments. Such a mapping enables the formal check whether the number of arguments and the data types of arguments of the operation + additional PortDefined

ClientServerInterface 1 ref The referenced ClientServerInterface represents the

Entry.

**Table D.20: ClientServerInterfaceToBswModuleEntryBlueprintMapping**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*,

5

204 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

ModuleEntry.

*Class* **ClientServerInterfaceToBswModuleEntryBlueprintMapping**

Arguments matches the signature of the BswModuleEntry. **Tags:**atp.recommendedPackage=BlueprintMappingSets

ModuleEntryMapping

*[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1) Attribute Type Mult. Kind Note*

> [ClientServerOperation](#page-88-0) [BlueprintMapping](#page-88-0)

PortDefinedArgument

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

Blueprint

*Class* **ClientServerOperation**

*[Referrable](#page-228-1)*

[BuildActionEnvironment](#page-202-0) \* aggr This represents a build action environment.

**Stereotypes:** atpVariation

the dynamic action set.

beginning of the process. **Tags:**xml.sequenceOffset=-90

<span id="page-203-0"></span>**Tags:**xml.sequenceOffset=-80

**Tags:**vh.latestBindingTime=blueprintDerivationTime

after all other actions in the manifest were performed.

client server interface the mapping is dedicated to.

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

<span id="page-203-1"></span>\* aggr This specifies the PortDefinedArguments used in the

between the ClientServerInterface and the BswModule

mapping between the ClientServerInterface and the Bsw

1..\* aggr This specifies the operations used in the mapping

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

*Class* **BuildActionManifest**

buildAction Environment

clientServer Interface

<span id="page-203-3"></span>operation Mapping

<span id="page-203-2"></span>portDefined Argument Blueprint (ordered)

4

diagArgIntegrity Boolean 0..1 attr This attribute shall only be used in the implementation of

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ElementCollection

*Note* This meta-class specifies a collection of elements. A collection can be utilized to express additional

*Base [ARElement](#page-188-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Packageable](#page-226-1)*

autoCollect AutoCollectEnum 0..1 attr This attribute reflects how far the referenced objects are

<span id="page-204-1"></span>element [Identifiable](#page-219-0) \* ref This is an element in the collection. Note that Collection

5

205 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-204-0"></span>**Table D.21: ClientServerOperation**

[ArgumentDataPrototype](#page-192-1) \* aggr An argument of this ClientServerOperation

**Stereotypes:** atpVariation

shared buffer.

operation.

Note that Collection is an ARElement. Therefore it is applicable e.g. for EvaluatedVariant, even if this is

In this case the collection represents an association from "sourceElement" to "targetElement" in the role

AtpFeature \* iref This instance ref supports the use case that a particular

part of the collection.

**Tags:**xml.sequenceOffset=20

instance is part of the collection. **Tags:**xml.sequenceOffset=60

target end of the relation. **Tags:**xml.sequenceOffset=40

**InstanceRef implemented by:**AnyInstanceRef

itself is collectable. Therefore collections can be nested. In case of category="RELATION" this represents the

Usually the category of a Collection is "SET". On the other hand, a Collection can also express an arbitrary relationship between elements. This is denoted by the category "RELATION" (see also

**Tags:**vh.latestBindingTime=blueprintDerivationTime

diagnostic routines to support the case where input and output arguments are allocated in a shared buffer and might unintentionally overwrite input arguments by tentative write operations to output arguments.

This situation can happen during sliced execution or while output parameters are arrays (call by reference). The value true means that the ClientServerOperation is aware of the usage of a shared buffer and takes precautions to avoid unintentional overwrite of input arguments. If the attribute does not exist or is set to false the Client ServerOperation does not have to consider the usage of a

*Class* **ClientServerOperation**

*Class* **Collection**

collected Instance

aspects for a set of elements.

**Tags:**atp.recommendedPackage=Collections

not obvious.

"role".

[TPS\_GST\_00347]).

*[Element](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

argument (ordered)

collection. Note that the applicable semantics shall be

In particular it denotes the role of element in the context

mutually agreed between the two parties.

**InstanceRef implemented by:**AnyInstanceRef

of sourceElement.

source of a relation.

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=50

source instance of a relation. **Tags:**xml.sequenceOffset=70

4

<span id="page-205-2"></span>elementRole [Identifier](#page-55-3) 0..1 attr This attribute allows to denote a particular role of the

<span id="page-205-3"></span>sourceElement [Identifiable](#page-219-0) \* ref Only if Category = "RELATION". This represents the

sourceInstance AtpFeature \* iref Only if Category = "RELATION". This represents the

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-205-1"></span>**Table D.23: CompuMethod**

*Note* This meta-class represents the ability to specify one segment of a segmented computation method.

5

206 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

formula how the internal value corresponds to its physical pendant.

**Tags:**atp.recommendedPackage=CompuMethods

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

Note that this is still independent of the technical implementation in data types. It only specifies the

Compu 0..1 aggr This specifies the computation from internal values to physical values.

Compu 0..1 aggr This represents the computation from physical values to

the internal values.

calibration tools.

**Tags:**xml.sequenceOffset=80

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=20

the CompuMethod applies. **Tags:**xml.sequenceOffset=30

displayed e.g. in documents or measurement and

<span id="page-205-0"></span>**Table D.22: Collection**

*Class* **Collection**

*Class* **CompuMethod**

compuInternal ToPhys

compuPhysTo Internal

*Class* **CompuScale**

*Base ARObject*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Attribute Type Mult. Kind Note*

4

lowerLimit [Limit](#page-223-2) 0..1 attr This specifies the lower limit of the scale.

CompuConst 0..1 aggr This is the inverse value of the constraint. This supports

CompuScaleContents 0..1 aggr This represents the computation details of the scale. **Tags:**

**Tags:**

mask PositiveInteger 0..1 attr In difference to all the other computational methods every

shortLabel [Identifier](#page-55-3) 0..1 attr This element specifies a short name for the particular

symbol [CIdentifier](#page-56-2) 0..1 attr The symbol, if provided, is used by code generators to get

**Table D.24: CompuScale**

207 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

upperLimit [Limit](#page-223-2) 0..1 attr This specifies the upper limit of a of the scale.

the case that the scale is not reversible per se.

**Tags:**xml.sequenceOffset=60

0..1 aggr <desc> represents a general but brief description of the

vh.latestBindingTime=preCompileTime

COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for this type of COMPU-METHOD,

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to

scale. The name can for example be used to derive a

a C identifier for the CompuScale. The name will be used as is for the code generation, therefore it needs to be

be summed up. The sum is finally transmitted. The processing has to be done in order of the

**Tags:**xml.sequenceOffset=30

**Stereotypes:** atpVariation

xml.sequenceOffset=40

that COMPU-SCALES overlap.

COMPU-SCALE elements. **Tags:**xml.sequenceOffset=35

programming language identifier. **Tags:**xml.sequenceOffset=20

unique within the generation context. **Tags:**xml.sequenceOffset=25

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=50

**Tags:**

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=70 xml.typeElement=false xml.typeWrapperElement=false

object in question.

*Class* **CompuScale**

desc MultiLanguageOverview Paragraph

compuInverse Value

compuScale Contents

*Attribute Type Mult. Kind Note*

coherency with respect to the implicit communication

atp.Splitkey=dpgDoesNotRequireCoherency.shortName, dpgDoesNotRequireCoherency.variationPoint.shortLabel

with respect to the implicit communication behavior, i.e. all read and write access to VariableDataPrototypes in the DataPrototypeGroup by the RunnableEntitys of the RunnableEntityGroup need to be handled in a coherent

atp.Splitkey=dpgRequiresCoherency.shortName, dpg RequiresCoherency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

with respect to the implicit communication behavior.

atp.Splitkey=regDoesNotRequireStability.shortName, reg DoesNotRequireStability.variationPoint.shortLabel

respect to the implicit communication behavior, i.e. all read and write access to VariableDataPrototypes in the DataPrototypeGroup by the RunnableEntitys of the RunnableEntityGroup need to be handled in a stable

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=regRequiresStability.shortName, reg RequiresStability.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Class* **ConsistencyNeeds**

dpgDoesNot Require Coherency

dpgRequires Coherency

regDoesNot RequireStability

regRequires Stability

*Class* **ConsistencyNeedsBlueprintSet**

*[Element](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::ImplicitCommunicationBehavior

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

*Note* This meta-class represents the ability to define requirements on the implicit communication behavior.

<span id="page-207-0"></span>[DataPrototypeGroup](#page-208-1) \* aggr This group of VariableDataPrototypes does not require

behavior.

[DataPrototypeGroup](#page-208-1) \* aggr This group of VariableDataPrototypes requires coherency

manner.

**Tags:**

[RunnableEntityGroup](#page-232-0) \* aggr This group of RunnableEntities does not require stability

**Tags:**

[RunnableEntityGroup](#page-232-0) \* aggr This group of RunnableEntities requires stability with

manner.

**Tags:**

<span id="page-207-1"></span>**Table D.25: ConsistencyNeeds**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::Blueprint

*Note* This meta class represents the ability to specify a set of blueprint for ConsistencyNeeds. **Tags:**atp.recommendedPackage=ConsistencyNeedsBlueprintSets

*Base [ARElement](#page-188-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Packageable](#page-226-1)*

5

208 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Dedicated::ConsistencyNeedsBlueprintSet

**Tags:**

4

<span id="page-208-0"></span>**Table D.26: ConsistencyNeedsBlueprintSet**

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

dataConstrRule DataConstrRule \* aggr This is one particular rule within the data constraints.

<span id="page-208-2"></span>**Table D.27: DataConstr**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* This class collects all rules that tailor the AUTOSAR templates for a specific data exchange point.

classTailoring [ClassTailoring](#page-122-1) \* aggr Specification of tailorings of Meta Classes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::ImplicitCommunicationBehavior

**Tags:**

<span id="page-208-3"></span>[ConstraintTailoring](#page-136-5) \* aggr Specification of tailorings of Constraints that are not

formal definition of implicit communication behavior. The definition of the collection can be nested.

<span id="page-208-1"></span>**Table D.28: DataFormatTailoring**

*Note* This meta-class represents the ability to define a collection of DataPrototypes that are subject to the

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*,

5

209 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

**Tags:**xml.sequenceOffset=10

explicitly owned by any Meta-Class **Tags:**xml.sequenceOffset=20

[ConsistencyNeeds](#page-207-0) \* aggr This represents a particular blueprint of consistency

Needs. Note that it is **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=preCompileTime

*Class* **ConsistencyNeedsBlueprintSet**

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to specify constraints on data. **Tags:**atp.recommendedPackage=DataConstrs

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

<span id="page-208-5"></span>consistency Needs

*Class* **DataConstr**

*Class* **DataFormatTailoring**

*Class* **DataPrototypeGroup**

*[Referrable](#page-228-1)*

*Base ARObject*

<span id="page-208-4"></span>constraint Tailoring

FormatTailoring

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

4

<span id="page-209-0"></span>**Table D.29: DataPrototypeGroup**

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

dataTypeMap DataTypeMap \* aggr This is one particular association between an Application

<span id="page-209-1"></span>**Table D.30: DataTypeMappingSet**

*Note* This meta-class represents the ability to handle a so called standalone documentation. Standalone

*Base [ARElement](#page-188-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Packageable](#page-226-1)*

context DocumentationContext \* aggr This is the context of the particular documentation.

**Table D.31: Documentation**

210 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=DataTypeMappingSets

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::DocumentationOnM1

**Tags:**atp.recommendedPackage=Documentations

*Attribute Type Mult. Kind Note*

[DataPrototypeGroup](#page-208-1) \* iref This represents the ability to define nested groups of

[VariableDataPrototype](#page-242-2) \* iref This represents a collection of VariableDataPrototypes

In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

ModeRequestTypeMap \* aggr This is one particular association between an Mode

Type.

means, that such a documentation is not embedded in another ARElement or identifiable object. The standalone documentation is an entity of its own which denotes its context by reference to other objects

PredefinedChapter 0..1 aggr This is the content of the documentation related to the

specified contexts.

**Tags:**xml.sequenceOffset=200

VariableDataPrototypes. **Stereotypes:** atpVariation

InCompositionInstanceRef

**Stereotypes:** atpVariation

CompositionInstanceRef

**Tags:**vh.latestBindingTime=preCompileTime

that belong to the enclosing DataPrototypeGroup

**Tags:**vh.latestBindingTime=preCompileTime

**InstanceRef implemented by:**InnerDataPrototypeGroup

**InstanceRef implemented by:**VariableDataPrototypeIn

DataType and its AbstractImplementationDataType.

DeclarationGroup and its AbstractImplementationData

*Class* **DataPrototypeGroup**

*Class* **DataTypeMappingSet**

*Class* **Documentation**

and instances.

*[Element](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

dataPrototype Group

implicitData Access

modeRequest TypeMap

documentation Content

*Class* <<atpMixed>> **DocumentationBlock** *Package* M2::MSR::Documentation::BlockElements

*Base ARObject*

p MultiLanguage

Paragraph

displayed in a table cell.

*Attribute Type Mult. Kind Note*

*Note* This class represents a documentation block. It is made of basic text structure elements which can be

defList DefList 0..1 aggr This represents a definition list in the documentation

figure MlFigure 0..1 aggr This represents a figure in the documentation block.

formula MlFormula 0..1 aggr This is a formula in the definition block.

list List 0..1 aggr This represents numbered or unnumbered list.

msrQueryP2 MsrQueryP2 0..1 aggr This represents automatically contributed contents

structuredReq [StructuredReq](#page-30-1) 0..1 aggr This aggregation supports structured requirements

5

211 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

note Note 0..1 aggr This represents a note in the text flow.

labeledList LabeledList 0..1 aggr This represents a labeled list.

<span id="page-210-0"></span>block.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Block.

**Tags:**

**Tags:**

**Tags:**

0..1 aggr This is one particular paragraph.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=100

vh.latestBindingTime=postBuild xml.sequenceOffset=80

vh.latestBindingTime=postBuild xml.sequenceOffset=10

embedded in a documentation block.

vh.latestBindingTime=postBuild xml.sequenceOffset=40

vh.latestBindingTime=postBuild xml.sequenceOffset=70

vh.latestBindingTime=postBuild xml.sequenceOffset=60

vh.latestBindingTime=postBuild xml.sequenceOffset=50

vh.latestBindingTime=postBuild xml.sequenceOffset=30

provided by an msrquery in the context of Documentation

This allows to specify requirements/constraints in any

The kind of the trace is specified in the category.

4

<span id="page-211-0"></span>trace [TraceableText](#page-30-0) 0..1 aggr This represents traceable text in the documentation block.

**Table D.32: DocumentationBlock**

*Note* Abstract class that is used to collect the common properties for StringParamDefs, LinkerSymbolDef,

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-216-0)*,

*Subclasses* EcucFunctionNameDef, EcucLinkerSymbolDef, EcucMultilineStringParamDef, EcucStringParamDef

defaultValue VerbatimString 0..1 attr Default value of the string configuration parameter.

<span id="page-211-1"></span>**Table D.33: EcucAbstractStringParamDef**

RegularExpression 0..1 attr This represents the regular expression which shall be

used to validate the string parameter value.

atpVariation: [RS\_ECUC\_00083] **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=codeGenerationTime

verbatim MultiLanguageVerbatim 0..1 aggr This represents one particular verbatim text.

*Class* <<atpVariation>> *EcucAbstractStringParamDef* (abstract) *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

atpVariation: [RS\_ECUC\_00083]

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:**xml.sequenceOffset=0

*Attribute Type Mult. Kind Note*

*Class* **EcucBooleanParamDef**

regular Expression FunctionNameDef and MultilineStringParamDefs.

**Tags:**vh.latestBindingTime=codeGenerationTime

*[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

maxLength PositiveInteger 0..1 attr Max length allowed for this string. minLength PositiveInteger 0..1 attr Min length allowed for this string.

*Note* Configuration parameter type for Boolean. Allowed values are true and false.

*[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-216-0)*,

defaultValue Boolean 0..1 attr Default value of the boolean configuration parameter.

**Table D.34: EcucBooleanParamDef**

212 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

documentation block.

**Tags:**

**Tags:**

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=90

<span id="page-211-2"></span>vh.latestBindingTime=postBuild xml.sequenceOffset=20

*Class* <<atpMixed>> **DocumentationBlock**

*Class* **EcucChoiceReferenceDef**

*Class EcucContainerDef* (abstract)

EcucMultiplicity ConfigurationClass

*Class* **EcucContainerValue**

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Note* Represents a Container definition in the ECU Configuration Description.

*Base ARObject*, *EcucIndexableValue*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

multiplicity ConfigClass

postBuildVariant Multiplicity

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

<span id="page-212-2"></span>references will actually be used.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Subclasses* EcucChoiceContainerDef, EcucParamConfContainerDef *Attribute Type Mult. Kind Note*

*Note* Base class used to gather common attributes of configuration container definitions.

*Note* Specify alternative references where in the ECU Configuration description only one of the specified

*Base ARObject*, *AtpDefinition*, *EcucAbstractInternalReferenceDef*, *EcucAbstractReferenceDef*, *EcucCommon Attributes*, *EcucDefinitionElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

destination [EcucContainerDef](#page-212-1) \* ref All the possible parameter containers for the reference

<span id="page-212-1"></span>**Table D.35: EcucChoiceReferenceDef**

*Base ARObject*, *AtpDefinition*, *EcucDefinitionElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

destinationUri EcucDestinationUriDef \* ref Several destinationUris can be defined for an Ecuc

requiresIndex Boolean 0..1 attr Used to define whether the value element for this

<span id="page-212-0"></span>**Table D.36: EcucContainerDef**

5

213 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Defs.

**Stereotypes:** atpUriDef

**Tags:**xml.name

Boolean 0..1 attr Indicates if a container may have different number of

\* aggr Specifies which MultiplicityConfigurationClass this

are specified.

**Stereotypes:** atpUriDef

ContainerDef. With such destinationUris an Ecuc ContainerDef is applicable for several EcucUriReference

has the Category STANDARDIZED\_MODULE\_ DEFINITION. If the category attribute of the EcucModule

Def is set to VENDOR\_SPECIFIC\_MODULE\_ DEFINITION and if the upperMultiplicity is greater than the lowerMultiplicity then this aggregation is mandatory.

Plural=MULTIPLICITY-CONFIG-CLASSES

definition shall be provided with an index.

means yes, FALSE means no.

instances in different post-build variants (previously known as post-build selectable configuration sets). TRUE

container is available for which ConfigurationVariant. This aggregation is optional if the surrounding EcucModuleDef

4

definition [EcucContainerDef](#page-212-1) 0..1 ref Reference to the definition of this Container in the ECU

parameterValue [EcucParameterValue](#page-217-0) \* aggr Aggregates all ECU Configuration Values within this

subContainer [EcucContainerValue](#page-212-0) \* aggr Aggregates all sub-containers within this container.

<span id="page-213-0"></span>**Table D.37: EcucContainerValue**

*Note* This represents the anchor point of an ECU Configuration Parameter Definition within the AUTOSAR

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

<span id="page-213-1"></span>**Table D.38: EcucDefinitionCollection**

module [EcucModuleDef](#page-215-0) \* ref References to the module definitions of individual

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-216-0)*,

5

214 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

**Tags:**atp.recommendedPackage=EcucDefinitionCollections

Container.

**Tags:**

**Tags:**

**Tags:**

Configuration Parameter Definition. **Stereotypes:** atpIdentityContributor **Tags:**xml.sequenceOffset=-10

atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpSplitable; atpVariation

Value.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr Aggregates all References with this container. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpSplitable; atpVariation

> Value.variationPoint.shortLabel vh.latestBindingTime=postBuild

atpVariation: [RS\_ECUC\_00078] **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

software modules.

atp.Splitkey=parameterValue.definition, parameter

atp.Splitkey=referenceValue.definition, reference

atp.Splitkey=subContainer.definition, subContainer.short

Name, subContainer.variationPoint.shortLabel

*Class* **EcucContainerValue**

referenceValue EcucAbstractReference Value

*Class* **EcucDefinitionCollection**

*Class* **EcucEnumerationParamDef**

templates structure.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

*Note* Configuration parameter type for Enumeration. **Tags:**xml.sequenceOffset=0

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

This string needs to be one of the literals specified for this

enumeration parameter. This aggregation is optional if the

surrounding EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION then this

4

defaultValue [Identifier](#page-55-3) 0..1 attr Default value of the enumeration configuration parameter.

<span id="page-214-1"></span>**Table D.39: EcucEnumerationParamDef**

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-216-0)*,

defaultValue Float 0..1 attr Default value of the float configuration parameter.

max [Limit](#page-223-2) 0..1 attr Max value allowed for the parameter defined.

min [Limit](#page-223-2) 0..1 attr Min value allowed for the parameter defined.

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-216-0)*,

5

215 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-214-0"></span>**Table D.40: EcucFloatParamDef**

enumeration.

\* aggr Aggregation on the literals used to define this

aggregation is mandatory. **Stereotypes:** atpSplitable **Tags:**atp.Splitkey=literal.shortName

atpVariation: [RS\_ECUC\_00083] **Stereotypes:** atpVariation

atpVariation: [RS\_ECUC\_00084] **Stereotypes:** atpVariation

atpVariation: [RS\_ECUC\_00084] **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=codeGenerationTime

**Tags:**vh.latestBindingTime=codeGenerationTime

**Tags:**vh.latestBindingTime=codeGenerationTime

*Class* **EcucEnumerationParamDef**

literal EcucEnumerationLiteral Def

*Class* **EcucFloatParamDef**

*Class* **EcucIntegerParamDef**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

**Tags:**xml.sequenceOffset=0

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

*Note* Configuration parameter type for Integer. **Tags:**xml.sequenceOffset=0

*Note* Configuration parameter type for Float.

4

atpVariation: [RS\_ECUC\_00083] **Stereotypes:** atpVariation

atpVariation: [RS\_ECUC\_00084] **Stereotypes:** atpVariation

atpVariation: [RS\_ECUC\_00084] **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=codeGenerationTime

**Tags:**vh.latestBindingTime=codeGenerationTime

**Tags:**vh.latestBindingTime=codeGenerationTime

The shortName of the module definition of a Complex Driver is always "Cdd". Therefore for CDD modules the module apiServicePrefix is described with this attribute.

(previously known as post-build selectable configuration

Definition to the Standardized Module Definition it refines.

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this EcucModuleDef has the category VENDOR\_SPECIFIC\_MODULE\_ DEFINITION this reference is mandatory.

sets). TRUE means yes, FALSE means no.

In case this EcucModuleDef has the category

defaultValue UnlimitedInteger 0..1 attr Default value of the integer configuration parameter.

max UnlimitedInteger 0..1 attr Max value allowed for the parameter defined.

min UnlimitedInteger 0..1 attr Min value allowed for the parameter defined.

<span id="page-215-0"></span>**Table D.41: EcucIntegerParamDef**

*Note* Used as the top-level element for configuration definition for Software Modules, including BSW and RTE

*DefinitionElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

Prefix.

**Tags:**

[EcucModuleDef](#page-215-0) 0..1 ref Optional reference from the Vendor Specific Module

5

216 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Boolean 0..1 attr Indicates if a module supports different post-build variants

specific module definition. **Stereotypes:** atpSplitable

**Stereotypes:** atpUriDef

atp.Splitkey=container.shortName xml.sequenceOffset=11

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *AtpDefinition*, *CollectableElement*, *Ecuc*

apiServicePrefix [CIdentifier](#page-56-2) 0..1 attr For CDD modules this attribute holds the apiService

container [EcucContainerDef](#page-212-1) \* aggr Aggregates the top-level container definitions of this

*Class* **EcucIntegerParamDef**

*Class* **EcucModuleDef**

postBuildVariant Support

<span id="page-215-1"></span>refinedModule

Def

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:**atp.recommendedPackage=EcucModuleDefs

as well as ECU Infrastructure.

*Attribute Type Mult. Kind Note*

4

<span id="page-216-1"></span>**Table D.42: EcucModuleDef**

<span id="page-216-0"></span>**Table D.43: EcucNumericalParamValue**

*Note* Abstract class used to define the similarities of all ECU Configuration Parameter types defined as

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

*Subclasses [EcucAbstractStringParamDef](#page-211-2)*, EcucAddInfoParamDef, [EcucBooleanParamDef,](#page-211-1) [EcucEnumerationParam](#page-213-1)

withAuto Boolean 0..1 attr Specifies whether it shall be allowed on the value side to

5

217 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

value Numerical 0..1 attr Value which is subject to variant handling.

\* attr Specifies which ConfigurationVariants are supported by

atpVariation: [RS\_ECUC\_00080] **Stereotypes:** atpVariation

0..1 aggr A derivation of a Configuration Parameter value can be

specify this parameter value as "AUTO".

computational rules.

Boolean 0..1 attr Specifies that this parameter's value is used, together

specified by an informal Calculation Formula or by a formal language that can be used to specify the

with the aggregating container, to derive a symbolic name definition. See chapter "Representation of Symbolic Names" in Ecuc specification for more details.

If withAuto is "true" it shall be possible to set the "isAuto Value" attribute of the respective parameter to "true". This means that the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These implicit updated values might require a

5

**Tags:**vh.latestBindingTime=preCompileTime

this software module. This attribute is optional if the Ecuc ModuleDef has the category STANDARDIZED\_ MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_ MODULE\_DEFINITION then this attribute is mandatory.

*Class* **EcucModuleDef**

EcucConfiguration VariantEnum

*Class* **EcucNumericalParamValue**

*Class EcucParameterDef* (abstract)

subclasses.

Specification

derivation EcucDerivation

symbolicName Value

*[Referrable](#page-223-0)*, *[Referrable](#page-228-1)*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding the value which is subject to variant handling. *Base ARObject*, *EcucIndexableValue*, *[EcucParameterValue](#page-217-0) Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

[Def,](#page-213-1) [EcucFloatParamDef,](#page-214-1) [EcucIntegerParamDef](#page-214-0)

supported ConfigVariant

4 re-generation of other modules which reference these

If withAuto is "false" it shall not be possible to set the "is AutoValue" attribute of the respective parameter to "true".

ECU Configuration Parameter Values. These are not intended as documentation but are mere design notes.

subclasses in the ECU Configuration Parameter

isAutoValue can be set to "true". If isAutoValue is set to "true" the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These implicit updated values might require a re-generation of other modules which reference these

If isAutoValue is not present the default is "false".

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=20

**Stereotypes:** atpIdentityContributor **Tags:**xml.sequenceOffset=-10

Definition.

values.

If withAuto is not present the default is "false".

4

<span id="page-217-0"></span>**Table D.44: EcucParameterDef**

annotation Annotation \* aggr Possibility to provide additional notes while defining the

definition [EcucParameterDef](#page-216-0) 0..1 ref Reference to the definition of this EcucParameterValue

isAutoValue Boolean 0..1 attr If withAuto is set to "true" for this parameter definition the

<span id="page-217-1"></span>**Table D.45: EcucParameterValue**

*Base ARObject*, *AtpDefinition*, *EcucAbstractInternalReferenceDef*, *EcucAbstractReferenceDef*, *EcucCommon Attributes*, *EcucDefinitionElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

destination [EcucContainerDef](#page-212-1) 0..1 ref Exactly one reference to a parameter container is allowed

**Table D.46: EcucReferenceDef**

218 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

as destination.

**Stereotypes:** atpUriDef

*Note* Specify references within the ECU Configuration Description between parameter containers.

values.

*Class EcucParameterDef* (abstract)

*Class EcucParameterValue* (abstract)

*Base ARObject*, *EcucIndexableValue*

*Class* **EcucReferenceDef**

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Common class to all types of configuration values.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Subclasses* EcucAddInfoParamValue, [EcucNumericalParamValue,](#page-216-1) [EcucTextualParamValue](#page-218-1)

<span id="page-218-1"></span>*Class* **EcucTextualParamValue**

*Class* **EcucUriReferenceDef**

*Class* **FlatMap**

Prototype.

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding a value which is not subject to variation. *Base ARObject*, *EcucIndexableValue*, *[EcucParameterValue](#page-217-0) Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

applied to a system, system extract or ECU-extract.

**Tags:**atp.recommendedPackage=FlatMaps

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

concrete definition of the target container.

value VerbatimString 0..1 attr Value of the parameter, not subject to variant handling. **Table D.47: EcucTextualParamValue**

*Note* Definition of reference with a destination that is specified via a destinationUri. With such a reference it is

*Base ARObject*, *AtpDefinition*, *EcucAbstractInternalReferenceDef*, *EcucAbstractReferenceDef*, *EcucCommon Attributes*, *EcucDefinitionElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

<span id="page-218-0"></span>**Table D.48: EcucUriReferenceDef**

*Note* Contains a flat list of references to software objects. This list is used to identify instances and to resolve

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

instance FlatInstanceDescriptor 1..\* aggr A descriptor instance aggregated in the flat map.

name conflicts. The scope is given by the RootSwCompositionPrototype for which it is used, i.e. it can be

An instance of FlatMap may also be used in a preliminary context, e.g. in the scope of a software component before integration into a system. In this case it is not referred by a RootSwComposition

**Tags:**

**Table D.49: FlatMap**

219 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

Point.shortLabel

destinationUri EcucDestinationUriDef 0..1 ref Any EcucContainerDef with a destinationUri that is

<span id="page-218-2"></span>possible to define a reference to a EcucContainerDef in a different module independent from the

defines a valid target. **Stereotypes:** atpUriDef

identical to the destinationUri that is referenced here

The variation point accounts for the fact, that the system in scope can be subject to variability, and thus the existence of some instances is variable.

The aggregation has been made splitable because the content might be contributed by different stakeholders at different times in the workflow. Plus, the overall size might be so big that eventually it becomes more manageable if

atp.Splitkey=instance.shortName, instance.variation

it is distributed over several files. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

*Class Identifiable* (abstract)

*Base ARObject*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

VariableAccess, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

5

220 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

object.

**Tags:**xml.sequenceOffset=-40

are mere design notes. **Tags:**xml.sequenceOffset=-25

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

*Attribute Type Mult. Kind Note*

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* [ARPackage,](#page-188-1) *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-219-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServerCallResult Point, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifestAddressableObject*, BinaryManifestItemDefinition, *Binary ManifestResource*, BinaryManifestResourceDefinition, BlockState, BswInternalTriggeringPoint, Bsw ModuleDependency, *BuildActionEntity*, [BuildActionEnvironment,](#page-202-0) CanTpAddress, CanTpChannel, CanTp Node, Chapter, [ClassContentConditional,](#page-123-2) ClientIdDefinition, [ClientServerOperation,](#page-203-1) Code, *Collectable Element*, ComManagementMapping, *CommConnectorPort*, *CommunicationConnector*, *Communication Controller*, Compiler, [ConsistencyNeeds,](#page-207-0) ConsumedEventGroup, CouplingPort, *CouplingPortStructural Element*, *CpSoftwareClusterResource*, CpSoftwareClusterResourceToApplicationPartitionMapping, Cp SoftwareClusterToEcuInstanceMapping, CpSoftwareClusterToResourceMapping, *CryptoService Mapping*, [DataPrototypeGroup,](#page-208-1) DataTransformation, DependencyOnArtifact, *DiagEventDebounce Algorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibitSource, *DiagnosticRoutineSubfunction*, DltArgument, DltLogChannel, DltMessage, DoIpInterface, DoIpLogic Address, DoIpRoutingActivation, ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, [Ecuc](#page-212-0) [ContainerValue,](#page-212-0) *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumerationLiteralDef, Ecuc Query, EcucValidationCondition, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeature MapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPdu Pool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeader FilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939Shared AddressCluster, J1939TpNode, [Keyword,](#page-91-1) [LifeCycleState,](#page-222-0) LinScheduleTable, LinTpNode, Linker, Mac MulticastGroup, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, Mode SwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *[PackageableElement](#page-226-1)*, ParameterAccess, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, Port ElementToCommunicationResourceMapping, PortGroup, *[PortInterfaceMapping](#page-227-1)*, PossibleErrorReaction, ResourceConsumption, RootSwCompositionPrototype, RptComponent, RptContainer, RptExecutable Entity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, [RunnableEntity](#page-232-0) [Group,](#page-232-0) *SdgAttribute*, [SdgClass,](#page-233-1) SecureCommunicationAuthenticationProps, SecureCommunication FreshnessProps, SecurityEventContextProps, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslation ElementProps, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *[SpecElementReference](#page-103-2)*, *StackUsage*, StaticSocketConnection, [StructuredReq,](#page-30-1) Sw GenericAxisParamType, [SwServiceArg,](#page-236-1) SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TDCpSoftwareClusterMapping, TDCp SoftwareClusterResourceMapping, TcpOptionFilterList, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, Topic1, TpAddress, TraceableTable, [TraceableText,](#page-30-0) *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger,

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

4

<span id="page-220-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

<span id="page-220-0"></span>introduction [DocumentationBlock](#page-210-0) 0..1 aggr This represents more information about how the object in

<span id="page-220-3"></span>**Table D.50: Identifiable**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base [ARElement](#page-188-2)*, *ARObject*, *AbstractImplementationDataType*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *AtpClassifier*,

5

221 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Packageable](#page-226-1)*

String 0..1 attr Specifies the profile which the array will follow in case this

data type is a variable size array.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

<span id="page-220-2"></span>desc MultiLanguageOverview Paragraph

*Class* **ImplementationDataType**

C-code.

dynamicArray SizeProfile

*[Element](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-221-2"></span>**Table D.51: ImplementationDataType**

*Note* LifeCycleInfo describes the life cycle state of an element together with additional information like what to

<span id="page-221-0"></span>lcObject [Referrable](#page-228-1) 1 ref Element(s) have the life cycle as described in lcState. lcState [LifeCycleState](#page-222-0) 0..1 ref This denotes the particular state assigned to the object. If

periodBegin LifeCyclePeriod 0..1 aggr Starting point of period in which the element has the

<span id="page-221-1"></span>useInstead [Referrable](#page-228-1) \* ref Element(s) that should be used instead of the one

**Table D.52: LifeCycleInfo**

222 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

remark [DocumentationBlock](#page-210-0) 0..1 aggr Remark describing for example

periodEnd LifeCyclePeriod 0..1 aggr Expiry date, i.e. end point of period the element does not

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

DataType.

definitions.

type.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

no lcState is given then the default life cycle state of Life

denoted life cycle state lcState. If no periodBegin is given then the default period begin of LifeCycleInfoSet is

have the denoted life cycle state lcState any more. If no periodEnd is given then the default period begin of Life

Only relevant in case of life cycle states lcState unlike "valid". In case there are multiple references the exact semantics shall be individually described in the remark.

• the semantics of useInstead

• why the element was given the specified life cycle

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable

CycleInfoSet is assumed.

CycleInfoSet is assumed.

denoted in referrable.

assumed.

*Class* **ImplementationDataType**

*Class* **LifeCycleInfo**

*Base ARObject*

use instead

ImplementationData TypeElement

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

*Attribute Type Mult. Kind Note*

isStructWith Optional Element

subElement (ordered)

LifeCycleInfo elements within the LifeCycleInfoSet if no life cycle state is stated there explicitly. I.e. the defaultLc State can be overwritten in LifeCycleInfo elements.

lifeCycleInfo apply. Note that the default period can be overridden for each lifeCycleInfo individually.

which all specified lifeCycleInfo apply. Note that the default period can be overridden for each lifeCycleInfo

1 ref This denotes the life cycle states applicable to the current

*Class* **LifeCycleInfoSet**

defaultPeriod Begin

defaultPeriod End

usedLifeCycle StateDefinition Group

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

<span id="page-222-2"></span>*[Element](#page-226-1)*, *[Referrable](#page-228-1)*

[LifeCycleStateDefinition](#page-222-3)

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

*Attribute Type Mult. Kind Note*

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Class* **LifeCycleStateDefinitionGroup**

*Note* This meta class represents one particular state in the LifeCycle.

[Group](#page-222-3)

*Class* **LifeCycleState**

*Attribute Type Mult. Kind Note*

*Note* This meta class represents the ability to attach a life cycle information to a particular set of elements.

*Base [ARElement](#page-188-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Packageable](#page-226-1)*

defaultLcState [LifeCycleState](#page-222-0) 1 ref This denotes the default life cycle state. To be used in all

lifeCycleInfo [LifeCycleInfo](#page-221-2) \* aggr This represents one particular life cycle information.

*Base ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

<span id="page-222-0"></span>**Table D.53: LifeCycleInfoSet**

<span id="page-222-3"></span>**Table D.54: LifeCycleState**

*Note* This meta class represents the ability to define the states and properties of one particular life cycle.

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

lcState [LifeCycleState](#page-222-0) \* aggr Describes a single life cycle state of this life cycle state

**Table D.55: LifeCycleStateDefinitionGroup**

223 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

definition group.

**Tags:**atp.recommendedPackage=LifeCycleStateDefintionGroups

If no period is specified, the life cycle state applies forever. **Tags:**atp.recommendedPackage=LifeCycleInfoSets

<span id="page-222-1"></span>The information can be defined for a particular period. This supports the definition of transition plans.

LifeCyclePeriod 0..1 aggr Default starting point of period in which all the specified

LifeCyclePeriod 0..1 aggr Default expiry date, i.e. default end point of period for

individually.

life cycle info set.

missing the interval shall be considered as "CLOSED".

mode is active before any mode switches occurred.

**Tags:**vh.latestBindingTime=blueprintDerivationTime

mode user side (e.g. terminated mode user).

expected by the mode manager in case of errors on the

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode manager).

the RTE generator for programmatically representing a value used for the transition between two statuses.

**Tags:**xml.attribute=true

*Primitive* **Limit**

**Tags:**

*Class* **ModeDeclarationGroup**

mode Declaration

modeManager ErrorBehavior

modeUserError Behavior

onTransition Value

<span id="page-223-3"></span>xml.xsd.type=string

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

<span id="page-223-2"></span>Point but has the additional attribute intervalType.

xml.xsd.customType=LIMIT-VALUE

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Attribute Type Mult. Kind Note*

*Class MultilanguageReferrable* (abstract)

*Base ARObject*, *[Referrable](#page-228-1)*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:**atp.recommendedPackage=ModeDeclarationGroups

*Note* This class represents the ability to express a numerical limit. Note that this is in fact a NumericalVariation

intervalType IntervalTypeEnum 0..1 attr This specifies the type of the interval. If the attribute is

<span id="page-223-1"></span>**Table D.56: Limit**

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

initialMode ModeDeclaration 0..1 ref The initial mode of the ModeDeclarationGroup. This

modeTransition ModeTransition \* aggr This represents the avaliable ModeTransitions of the

<span id="page-223-0"></span>**Table D.57: ModeDeclarationGroup**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

5

224 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-219-0)*, SdgCaption, *TraceReferrable*, *[Traceable](#page-29-0)*

also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

ModeDeclaration \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

ModeErrorBehavior 0..1 aggr This represents the ability to define the error behavior

ModeErrorBehavior 0..1 aggr This represents the definition of the error behavior

PositiveInteger 0..1 attr The value of this attribute shall be taken into account by

**Stereotypes:** atpVariation

ModeDeclarationGroup

4

**Table D.58: MultilanguageReferrable**

aliveTimeout TimeValue 0..1 attr Specify the amount of time (in seconds) after which the

enableUpdate Boolean 0..1 attr This attribute controls whether application code is entitled

filter DataFilter 0..1 aggr The applicable filter algorithm for filtering the value of the

<span id="page-224-1"></span>0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

software component (via the RTE) needs to be notified if the corresponding data item have not been received according to the specified timing description.

If the aliveTimeout attribute is 0 no timeout monitoring

to check whether the value of the corresponding Variable

exist. If the attribute does not exist or is set to false then the Rte\_IStatus API may still exist in response to the

• If the value of this attribute is set to "true" the flag

• If set to "false", the RTE shall not support the "never received" functionality for the corresponding VariableDataPrototype.

not yet initialized. If the sender also specifies an initial

VariableDataPrototype the "never received" flag is available. If yes, the RTE is supposed to assume that initially the VariableDataPrototype has not been received before. After the first reception of the corresponding

VariableDataPrototype the flag is cleared.

value the receiver's value will be used.

shall be performed.

Boolean 0..1 attr If this attribute is set to true than the Rte\_IStatus API shall

Boolean 0..1 attr This attribute specifies whether for the corresponding

HandleTimeoutEnum 0..1 attr This attribute controls the behavior with respect to the

ValueSpecification 0..1 aggr This attribute represents the substitution value applicable

initValue ValueSpecification 0..1 aggr Initial value to be used in case the sending component is

**Table D.59: NonqueuedReceiverComSpec**

225 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

DataPrototype has been updated.

corresponding dataElement.

existence of further conditions.

is required.

handling of timeouts.

in the case of a timeout.

*Class MultilanguageReferrable* (abstract)

*Class* **NonqueuedReceiverComSpec**

<span id="page-224-0"></span>longName MultilanguageLong Name

handleData Status

handleNever Received

handleTimeout

Type

timeout Substitution Value

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Note* Communication attributes specific to non-queued receiving.

*Base ARObject*, *[RPortComSpec](#page-228-3)*, *ReceiverComSpec Attribute Type Mult. Kind Note*

*Class* **NonqueuedSenderComSpec**

*Class PPortComSpec* (abstract)

ServerComSpec

*Attribute Type Mult. Kind Note* – – – – –

*Note* Component port providing a certain port interface.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Base ARObject*

*Class* **PPortPrototype**

*Class* **PRPortPrototype**

provided Interface

provided Required Interface

*Base ARObject*, *[PPortComSpec](#page-225-1)*, *SenderComSpec Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*[MultilanguageReferrable](#page-223-0)*, *[PortPrototype](#page-227-0)*, *[Referrable](#page-228-1)*

*Note* Communication attributes for non-queued sender/receiver communication (sender side)

dataFilter DataFilter 0..1 aggr The applicable filter algorithm for filtering the value of the

<span id="page-225-4"></span>initValue ValueSpecification 0..1 aggr Initial value to be sent if sender component is not yet fully

<span id="page-225-1"></span>**Table D.60: NonqueuedSenderComSpec**

*Note* Communication attributes of a provided PortPrototype. This class will contain attributes that are valid for

*Subclasses* ModeSwitchSenderComSpec, NvProvideComSpec, ParameterProvideComSpec, *SenderComSpec*,

<span id="page-225-0"></span>**Table D.61: PPortComSpec**

*Base ARObject*, *AbstractProvidedPortPrototype*, *[AtpBlueprintable](#page-44-1)*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-219-0)*,

[PortInterface](#page-226-0) 0..1 tref The interface that this port provides.

<span id="page-225-2"></span>**Table D.62: PPortPrototype**

**Table D.63: PRPortPrototype**

226 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *[AtpBlueprintable](#page-44-1)*, *Atp Feature*, *AtpPrototype*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[PortPrototype](#page-227-0)*, *[Referrable](#page-228-1)*

**Stereotypes:** isOfType

[PortInterface](#page-226-0) 0..1 tref This represents the PortInterface used to type the PRPort Prototype

**Stereotypes:** isOfType

all kinds of provide ports, independent of client-server or sender-receiver communication patterns.

<span id="page-225-3"></span>corresponding dataElement.

initialized, but receiver needs data already.

*Class PackageableElement* (abstract)

*Class* **PortDefinedArgumentValue**

Interface.

valueType [ImplementationData](#page-220-3) [Type](#page-220-3)

*Class PortInterface* (abstract)

*Base ARObject*

*Subclasses [ARElement](#page-188-2)*, EnumerationMappingTable, *FibexElement Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

value ValueSpecification 0..1 aggr Specifies the actual value.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Subclasses* ClientServerInterface, *DataInterface*, ModeSwitchInterface, TriggerInterface

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* This meta-class specifies the ability to be a member of an AUTOSAR package. *Base ARObject*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

<span id="page-226-2"></span><span id="page-226-1"></span>**Table D.64: PackageableElement**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPIOptions

*Note* A PortDefinedArgumentValue is passed to a RunnableEntity dealing with the ClientServerOperations

<span id="page-226-0"></span>**Table D.65: PortDefinedArgumentValue**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

isService Boolean 0..1 attr This flag is set if the PortInterface is to be used for

provided by a given PortPrototype. Note that this is restricted to PPortPrototypes of a ClientServer

0..1 tref The implementation type of this argument value. It should not be composite type or a pointer.

**Stereotypes:** isOfType

communication between an

not set.

the applied service.

serviceKind ServiceProviderEnum 0..1 attr This attribute provides further details about the nature of

**Table D.66: PortInterface**

227 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

• ApplicationSwComponentType or • ServiceProxySwComponentType or • SensorActuatorSwComponentType or • ComplexDeviceDriverSwComponentType

• ServiceSwComponentType • EcuAbstractionSwComponentType

and a ServiceSwComponentType (namely an AUTOSAR Service) located on the same ECU. Otherwise the flag is

*Class PortInterfaceMapping* (abstract)

InterfaceMapping

*Attribute Type Mult. Kind Note* – – – – –

range).

*Class* **PortInterfaceMappingSet**

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

Annotation

IoHwAbstractionServer

portInterface Mapping

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=PortInterfaceMappingSets

*Note* Specifies a set of (one or more) PortInterfaceMappings.

*Attribute Type Mult. Kind Note*

*Note* Specifies one PortInterfaceMapping to support the connection of Ports typed by two different Port

*Subclasses* ClientServerInterfaceMapping, ModeInterfaceMapping, TriggerInterfaceMapping, VariableAndParameter

<span id="page-227-2"></span>**Table D.67: PortInterfaceMapping**

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

<span id="page-227-0"></span>**Table D.68: PortInterfaceMappingSet**

*Base ARObject*, *[AtpBlueprintable](#page-44-1)*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

ModePortAnnotation \* aggr Annotations on this mode port.

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

5

228 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

[PortInterfaceMapping](#page-227-1) \* aggr Specifies one PortInterfaceMapping to support the

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

connection of Ports typed by two different PortInterfaces with PortInterface elements having unequal names and/or

**Tags:**vh.latestBindingTime=blueprintDerivationTime

unequal semantic (resolution or range).

**Stereotypes:** atpVariation

*Base ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

<span id="page-227-1"></span>Interfaces with PortInterface elements having unequal names and/or unequal semantic (resolution or

4

<span id="page-228-3"></span>**Table D.69: PortPrototype**

*Note* Communication attributes of a required PortPrototype. This class will contain attributes that are valid for

*Subclasses* ClientComSpec, ModeSwitchReceiverComSpec, NvRequireComSpec, ParameterRequireComSpec,

<span id="page-228-2"></span>**Table D.70: RPortComSpec**

*Base ARObject*, *AbstractRequiredPortPrototype*, *[AtpBlueprintable](#page-44-1)*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-219-0)*,

[PortInterface](#page-226-0) 0..1 tref The interface that this port requires.

<span id="page-228-1"></span>**Table D.71: RPortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-228-0"></span>shortName [Identifier](#page-55-3) 1 attr This specifies an identifying shortName for the object. It

5

229 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *[MultilanguageReferrable](#page-223-0)*, PduActivationRoutingGroup, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

**Stereotypes:** isOfType

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

all kinds of require-ports, independent of client-server or sender-receiver communication patterns.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*[MultilanguageReferrable](#page-223-0)*, *[PortPrototype](#page-227-0)*, *[Referrable](#page-228-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

\* aggr Collection of annotations of this ports sender/receiver

communication.

*Class PortPrototype* (abstract)

*Class RPortComSpec* (abstract)

*ReceiverComSpec*

*Attribute Type Mult. Kind Note* – – – – –

*Note* Component port requiring a certain port interface.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Base ARObject*

*Class* **RPortPrototype**

*Class Referrable* (abstract)

*Base ARObject*

SenderReceiver Annotation

senderReceiver Annotation

triggerPort Annotation

required Interface

4

<span id="page-229-0"></span>**Table D.72: Referrable**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *ExecutableEntity*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*[Referrable](#page-223-0)*, *[Referrable](#page-228-1)*

AsynchronousServer CallResultPoint

RunnableEntity Argument

*Attribute Type Mult. Kind Note*

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

Point.shortLabel

attribute is set to "false".

**Tags:**

Boolean 0..1 attr If the value of this attribute is set to "true" the enclosing

VariableAccess \* aggr RunnableEntity has implicit read access to dataElement

**Tags:**

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

signature.

5

230 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

PortPrototype.

composed of several shortNameFragments.

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

atp.Splitkey=asynchronousServerCallResultPoint.short Name, asynchronousServerCallResultPoint.variation

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this form of concurrency. Note that the default value of this

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataReadAccess.shortName, dataRead

PortPrototype. The result is passed back to the application by means of an argument in the function

of a sender-receiver PortPrototype or nv data of a nv data

5

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:**xml.sequenceOffset=-90

*Class Referrable* (abstract)

*Class* **RunnableEntity**

shortName Fragment

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

dataRead Access

dataReceive PointBy Argument

4 The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

atp.Splitkey=dataReceivePointByArgument.shortName, dataReceivePointByArgument.variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointBy Value is subject to variability with the purpose to support the conditional existence of sender receiver ports or the

atp.Splitkey=dataReceivePointByValue.shortName, data ReceivePointByValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

atp.Splitkey=dataSendPoint.shortName, dataSend

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataWriteAccess.shortName, dataWrite

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

variant existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

implementation.

**Tags:**

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

PortPrototype.

**Tags:**

**Tags:**

VariableAccess \* aggr RunnableEntity has implicit write access to dataElement

**Tags:**

5

231 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

PortPrototype.

dataSendPoint VariableAccess \* aggr RunnableEntity has explicit write access to dataElement

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

*Class* **RunnableEntity**

dataReceive PointByValue

dataWrite Access

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

atp.Splitkey=externalTriggeringPoint.ident.shortName, externalTriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalTriggeringPoint.shortName, internal

of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode access points in

atp.Splitkey=modeAccessPoint.ident.shortName, mode

of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode switch points in the

atp.Splitkey=modeSwitchPoint.shortName, modeSwitch

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

atp.Splitkey=parameterAccess.shortName, parameter

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

variability with the purpose to support the variant existence of internal triggering points in the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

AccessPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

**Tags:**

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

**Tags:**

ModeAccessPoint \* aggr The runnable has a mode access point. The aggregation

**Tags:**

ModeSwitchPoint \* aggr The runnable has a mode switch point. The aggregation

**Tags:**

ParameterAccess \* aggr The presence of a ParameterAccess implies that a

Prototype.

**Tags:**

5

232 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

implementation.

the implementation.

implementation.

*Class* **RunnableEntity**

external TriggeringPoint

internal TriggeringPoint

modeAccess Point

modeSwitch Point

parameter Access

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=readLocalVariable.shortName, readLocal

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of server

atp.Splitkey=serverCallPoint.shortName, serverCall

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

atp.Splitkey=writtenLocalVariable.shortName, written

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

LocalVariable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

Variable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

required during the RTE contract phase.

4

VariableAccess \* aggr The presence of a readLocalVariable implies that a

**Tags:**

**Tags:**

VariableAccess \* aggr The presence of a writtenLocalVariable implies that a

**Tags:**

<span id="page-232-0"></span>**Table D.73: RunnableEntity**

*Note* This meta-class represents the ability to define a collection of RunnableEntities. The collection can be

5

233 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::ImplicitCommunicationBehavior

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

symbol [CIdentifier](#page-56-2) 0..1 attr The symbol describing this RunnableEntity's entry point.

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

readLocal Variable

writtenLocal Variable

*Class* **RunnableEntityGroup**

nested.

*[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

belong to the enclosing RunnableEntityGroup.

**Tags:**vh.latestBindingTime=preCompileTime **InstanceRef implemented by:**RunnableEntityIn

**Tags:**vh.latestBindingTime=preCompileTime **InstanceRef implemented by:**InnerRunnableEntity

**Stereotypes:** atpVariation

CompositionInstanceRef

**Stereotypes:** atpVariation

GroupInCompositionInstanceRef

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=40

special data group.

MetaClassName 0..1 attr The AUTOSAR Meta-Class that may be extended by this SdgClass.

have a caption can be referenced **Tags:**xml.sequenceOffset=20

RunnableEntitys.

[RunnableEntityGroup](#page-232-0) \* iref This represents the ability to define nested groups of

4

<span id="page-233-1"></span>**Table D.74: RunnableEntityGroup**

*Note* An SdgClass specifies the name and structure of the SDG that may be used to store proprietary data in

SdgAttribute \* aggr Defintion of the structure of the Sdg

caption Boolean 0..1 attr Specifies if a caption is required. Note: only Sdgs that

sdgConstraint [TraceableText](#page-30-0) \* ref Semantic constraints that restrict the structure of the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::SpecialDataDef

*Base [ARElement](#page-188-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Packageable](#page-226-1)*

5

234 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Note* A SdgDef groups several SdgClasses which belong to the same extension. The concept of an SdgDef is similiar to an UML Profile.

<span id="page-233-0"></span>**Tags:**atp.recommendedPackage=SdgDefs

*[Element](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

**Table D.75: SdgClass**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::SpecialDataDef

*Base ARObject*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*, *SdgElementWithGid*

The SdgClass is similar to an UML stereotype.

runnableEntity [RunnableEntity](#page-229-0) \* iref This represents a collection of RunnableEntitys that

*Class* **RunnableEntityGroup**

runnableEntity Group

attribute (ordered)

extendsMeta Class

*Class* **SdgDef**

*Class* **SdgClass**

an AUTOSAR model.

*Attribute Type Mult. Kind Note*

4

sdgClass [SdgClass](#page-233-1) \* aggr The owned sdgClasses which define the structure of the

<span id="page-234-1"></span>**Table D.76: SdgDef**

*Note* SectionInitializationPolicyType describes the intended initialization of MemorySections. The following

(initValue). Note: there might be several resets between power on resets. • **CLEARED**: To be used for data that are initialized by every reset to zero.

<span id="page-234-2"></span>**Table D.77: SectionInitializationPolicyType**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

there might be several resets between power on resets.

xml.xsd.customType=SECTION-INITIALIZATION-POLICY-TYPE

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-242-2) \* aggr The data elements of this SenderReceiverInterface.

values are standardized in AUTOSAR Methodology:

before one has written a value into it.

schema to ensure backward compatibility.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::DataDictionary::AuxillaryObjects

xml.xsd.type=NMTOKEN

Sdgs

• **NO-INIT**: No initialization and no clearing is performed. Such data elements shall not be read

• **INIT**: To be used for data that are initialized by every reset to the specified value (initValue). • **POWER-ON-INIT**: To be used for data that are initialized by "Power On" to the specified value

• **POWER-ON-CLEARED**: To be used for data that are initialized by "Power On" to zero. Note:

Please note that the values are defined similar to the representation of enumeration types in the XML

*DataInterface*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[PortInterface](#page-226-0)*, *[Referrable](#page-228-1)*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

ReceiverInterface

associated with dataElements of the enclosing Sender

InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

<span id="page-234-0"></span>**Table D.78: SenderReceiverInterface**

*Note* Used to assign a common addressing method, e.g. common memory section, to data or code objects.

5

235 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

These objects could actually live in different modules or components.

**Tags:**atp.recommendedPackage=SwAddrMethods

**Tags:**xml.namePlural=SDG-CLASSES

*Class* **SdgDef**

*Primitive* **SectionInitializationPolicyType**

**Tags:**

*Class* **SenderReceiverInterface**

invalidation Policy

Set

metaDataItem

*Class* **SwAddrMethod**

4

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

option [Identifier](#page-55-3) \* attr This attribute introduces the ability to specify further

sectionType MemorySectionType 0..1 attr Defines the type of memory sections which can be

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *BaseType*, *CollectableElement*, *[Identifiable](#page-219-0)*,

<span id="page-235-1"></span>**Table D.80: SwBaseType**

**Table D.81: SwComponentPrototype**

236 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-235-0"></span>**Table D.79: SwAddrMethod**

0..1 attr Enumeration to specify the name pattern of the Memory

related objects shall be placed.

0..1 attr Specifies the expected initialization of the variables

as the attribute value "INIT"

**Stereotypes:** isOfType

associated with this addresssing method.

intended properties of the MemorySection in with the

These properties are handled as to be selected. The

In the Memory Mapping configuration, this option list is used to determine an appropriate MemMapAddressing

(inclusive those which are implementing VariableData Prototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarData Prototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical semantic

intended options are mentioned in the list.

Allocation Keyword.

ModeSet.

mapped.

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

MemoryAllocation KeywordPolicyType

[SectionInitialization](#page-234-1) [PolicyType](#page-234-1)

*Class* **SwAddrMethod**

*Class* **SwBaseType**

*Package* M2::MSR::AsamHdo::BaseTypes

*Class* **SwComponentPrototype**

*Note* This meta-class represents a base type used within ECU software. **Tags:**atp.recommendedPackage=BaseTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

type [SwComponentType](#page-236-0) 0..1 tref Type of the instance.

*Attribute Type Mult. Kind Note* – – – – –

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*[MultilanguageReferrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*

memory Allocation KeywordPolicy

section Initialization Policy

*Class SwComponentType* (abstract)

SwComponent Documentation

*Package* M2::MSR::DataDictionary::ServiceProcessTask

argument has an implementationDataType. *Base ARObject*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1) Attribute Type Mult. Kind Note*

a return value.

*Class* **SwServiceArg**

consistency Needs

swComponent Documentation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1) Subclasses [AtomicSwComponentType](#page-192-0)*, CompositionSwComponentType, ParameterSwComponentType

port [PortPrototype](#page-227-0) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

<span id="page-236-0"></span>[ConsistencyNeeds](#page-207-0) \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

**Tags:**

Label

**Tags:**

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

<span id="page-236-1"></span>**Table D.82: SwComponentType**

*Note* Specifies the properties of a data object exchanged during the call of an SwService, e.g. an argument or

5

237 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

The SwServiceArg can also be used in the argument list of a C-macro. For this purpose the category shall be set to "MACRO". A reference to implementationDataType can optional be added if the actual

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

relevant in the context of referencing SwComponentType.

Type can communicate.

**Stereotypes:** atpVariation

xml.sequenceOffset=-10

PortPrototypes.

atp.Splitkey=consistencyNeeds.shortName, consistency

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

4

swArraysize ValueList 0..1 aggr This turns the argument of the service to an array.

*Note* Maps an SwcInternalBehavior to an BswInternalBehavior. This is required to coordinate the API

*Base [ARElement](#page-188-2)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*

Complex Driver Components by the RTE and the BSW scheduling mechanisms.

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

*Attribute Type Mult. Kind Note*

SwcBswRunnable Mapping

SwcBswSynchronized ModeGroupPrototype

SwcBswSynchronized

Trigger

*Class* **SwcInternalBehavior**

to.

**Tags:**atp.recommendedPackage=SwcBswMappings

bswBehavior [BswInternalBehavior](#page-194-3) 0..1 ref The mapped BswInternalBehavior

swcBehavior [SwcInternalBehavior](#page-237-0) 0..1 ref The mapped SwcInternalBehavior.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

SwDataDefProps 0..1 aggr Data properties of this SwServiceArg.

<span id="page-237-1"></span>**Table D.83: SwServiceArg**

0..1 attr Specifies the direction of the data transfer. The direction

direction of formal arguments in C.

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

\* aggr A mapping between a pair of SWC and BSW runnables.

\* aggr A pair of SWC and BSW mode group prototypes to be synchronized by the scheduler. **Stereotypes:** atpVariation

\* aggr A pair of SWC and BSW Triggers to be synchronized by

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

the scheduler.

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

<span id="page-237-0"></span>**Table D.84: SwcBswMapping**

5

238 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

shall be "in".

generation and the scheduling for AUTOSAR Service Components, ECU Abstraction Components and

shall indicate the direction of the actual information that is being consumed by the caller and/or the callee, not the

The attribute is optional for backwards compatibility reasons. For example, if a pointer is used to pass a memory address for the expected result, the direction shall be "out". If a pointer is used to pass a memory address with content to be read by the callee, its direction

*Class* **SwServiceArg** direction ArgumentDirection Enum

*Class* **SwcBswMapping**

swDataDef Props

runnable Mapping

synchronized ModeGroup

synchronized Trigger

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

atp.Splitkey=event.shortName, event.variationPoint.short

When no SwcExclusiveAreaPolicy is specified for an

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

communication among runnables of the same component. The aggregation of explicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 attr This attribute controls the behavior with respect to

atp.Splitkey=explicitInterRunnableVariable.shortName, explicitInterRunnableVariable.variationPoint.shortLabel

stopping and restarting. The corresponding AtomicSw ComponentType may either not support stop and restart, or support only stop, or support both stop and restart.

4

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-219-0)*, *InternalBehavior*, *[Multilanguage](#page-223-0)*

[VariableDataPrototype](#page-242-2) \* aggr Defines an AUTOSAR typed memory-block that needs to

**Tags:**

InternalBehavior.

algorithms.

**Tags:**

Label

**Tags:**

[VariableDataPrototype](#page-242-2) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

5

239 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

event RTEEvent \* aggr This is a RTEEvent specified for the particular Swc

access via permanent blocks.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Class* **SwcInternalBehavior**

arTypedPer Instance Memory

exclusiveArea Policy

explicitInter Runnable Variable

handle TerminationAnd Restart

*[Referrable](#page-223-0)*, *[Referrable](#page-228-1)*

SwcExclusiveArea

HandleTerminationAnd RestartEnum

Policy

*Attribute Type Mult. Kind Note*

4

[VariableDataPrototype](#page-242-2) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

**Tags:**

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

objects.

**Tags:**

5

240 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

communication among runnables of the same component. The aggregation of implicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=includedDataTypeSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

> software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

number of memory objects.

DefProps.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

atp.Splitkey=implicitInterRunnableVariable.shortName, implicitInterRunnableVariable.variationPoint.shortLabel

**Tags:**atp.Splitkey=includedModeDeclarationGroupSet

SwComponentType some data def properties of individual instantiations can be modified. The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of Port Prototypes and component local memories like "per InstanceParameter" or "arTypedPerInstanceMemory".

atp.Splitkey=instantiationDataDefProps, instantiationData

software component. The aggregation of PerInstance Memory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=perInstanceMemory.shortName, perInstance

5

*Class* **SwcInternalBehavior**

IncludedMode DeclarationGroupSet

Props

InstantiationDataDef

ParameterData Prototype

implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

instantiation DataDefProps

perInstance Memory

perInstance Parameter

4

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of ports.

atp.Splitkey=portAPIOption, portAPIOption.variation

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

atp.Splitkey=runnable.shortName, runnable.variation

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is <<atp

atp.Splitkey=serviceDependency.shortName, service

between SwComponentPrototypes of the same Sw ComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

5

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

Dependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Defines parameter(s) or characteristic value(s) shared

different number of memory objects.

4

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

runnable [RunnableEntity](#page-229-0) \* aggr This is a RunnableEntity specified for the particular Swc

**Tags:**

**Tags:**

**Tags:**

Point.shortLabel

InternalBehavior.

Point.shortLabel

particular item.

ServiceNeeds.

Splitable>>.

**Tags:**

5

241 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Class* **SwcInternalBehavior**

SwcService Dependency

ParameterData Prototype

service Dependency

shared Parameter

4

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

atp.Splitkey=sharedParameter.shortName, shared

**Tags:**atp.Splitkey=variationPointProxy.shortName

<span id="page-241-1"></span>related to hardware I/O, like physical sensors and actuators, at Virtual Functional Bus (VFB) level.

**Stereotypes:** atpSplitable; atpVariation

Parameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

<span id="page-241-0"></span>**Table D.85: SwcInternalBehavior**

*Note* This is the abstract parent class to describe specific timing event types at Virtual Functional Bus (VFB)

*Base ARObject*, *[Identifiable](#page-219-0)*, *[MultilanguageReferrable](#page-223-0)*, *[Referrable](#page-228-1)*, *TDEventVfb*, *TimingDescription*, *Timing*

isExternal Boolean 1 attr This attribute is used to refer to external events that are

**Table D.86: TDEventVfbPort**

**Table D.87: UnresolvedReferenceRestrictionWithSeverity**

242 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

[PortPrototypeBlueprint](#page-74-0) 0..1 ref The PortPrototypeBlueprint is the scope of the timing event.

*Subclasses* TDEventModeDeclaration, TDEventOperation, TDEventTrigger, TDEventVariableDataPrototype

port [PortPrototype](#page-227-0) 0..1 ref The port scope of the timing event.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

**Tags:**

Boolean 0..1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

**Stereotypes:** atpSplitable

*Class* **SwcInternalBehavior**

*Class TDEventVfbPort* (abstract)

level.

Events::TDEventVfb

*DescriptionEvent*

*Attribute Type Mult. Kind Note*

*Class* **UnresolvedReferenceRestrictionWithSeverity**

*Attribute Type Mult. Kind Note* – – – – –

*Note* This restriction defines the severity level of unresolved references.

FormatTailoring

*Base ARObject*, *[RestrictionWithSeverity](#page-107-6)*

supports Multiple Instantiation

variationPoint Proxy

portPrototype Blueprint

*Class* **VariableDataPrototype**

executes.

*Class* **VfbTiming**

[Blueprint](#page-203-2)

*[Referrable](#page-223-0)*, *[Referrable](#page-228-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

derived from the class TDEventVfb.

*Attribute Type Mult. Kind Note*

<span id="page-242-0"></span>**E Variation Points in this Template**

[ClientServerInterfaceToBswModuleEntryBlueprintMapping.](#page-203-0)[portDefinedArgument](#page-203-2)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Note* A model element used to define timing descriptions and constraints at VFB level.

*[Referrable](#page-223-0)*, *[PackageableElement](#page-226-1)*, *[Referrable](#page-228-1)*, *TimingExtension*

**Tags:**atp.recommendedPackage=TimingExtensions

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table D.88: VariableDataPrototype**

*Base [ARElement](#page-188-2)*, *ARObject*, *[AtpBlueprint](#page-44-0)*, *[AtpBlueprintable](#page-44-1)*, *CollectableElement*, *[Identifiable](#page-219-0)*, *[Multilanguage](#page-223-0)*

<span id="page-242-3"></span>component [SwComponentType](#page-236-0) 1 ref This defines the scope of a VfbTiming. All corresponding

**Table D.89: VfbTiming**

*Variation Point Latest Binding Time* [BlueprintPolicyList](#page-45-0)[.maxNumberOfElements](#page-45-3) blueprintDerivationTime [BlueprintPolicyList](#page-45-0)[.minNumberOfElements](#page-45-4) blueprintDerivationTime [ClientServerInterfaceToBswModuleEntryBlueprintMapping.](#page-203-0)[operationMapping](#page-203-3) preCompileTime

[ConsistencyNeedsBlueprintSet.](#page-207-1)[consistencyNeeds](#page-208-5) preCompileTime SwDataDefProps codeGenerationTime SwDataDefProps.swValueBlockSize preCompileTime SwDataDefProps.swValueBlockSizeMult preCompileTime SwTextProps.swMaxTextSize preCompileTime ValueList.vf preCompileTime

**Table E.1: Usage of variation points**

243 of 243 Document ID 535: AUTOSAR\_TPS\_StandardizationTemplate

might lead to a situation where the memory allocation can be avoided.

<span id="page-242-2"></span>VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

<span id="page-242-1"></span>TimingDescriptions aggregated by VfbTiming are restricted to event chains referring to events which are

this scope.

timing descriptions and constraints shall be defined within

preCompileTime