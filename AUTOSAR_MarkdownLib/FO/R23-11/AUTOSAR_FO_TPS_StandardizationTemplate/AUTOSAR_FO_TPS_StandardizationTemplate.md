• Add chapter on AUTOSAR Imposition

• Remove SAFEX traceable item category

• Extension of namePattern for platform

• improve traceability to RS document

• Migration of document to standard FO

• harmonize the use of BlueprintCondition,

• changed Document Status from Final to

• Various editorial changes

<span id="page-0-0"></span>**Document Title** Standardization Template

**Document Change History**

Times

• Advisory item

• Sentence pattern

• editorial changes

• editorial changes

published

5

1 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

• update life cycle states

• introduce advisory markup

FormalBlueprintGenerator

• uptraces wrt. life cycles

• harmonize Blueprint parts

• include ARMQL relevant parts

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 535

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

4

• editorial changes

structure

Exchange Points

• editorial changes

specification items

specification items

AUTOSAR classes

specification items

manifest)

Administration • Initial Release

2 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

• extend Blueprintables

• update specification levels

• introduction of Profiles for Data

• introduction of LifeCycleState for constraint and specification items

• introduction of Blueprint Policy

• include safety extension relevant items

• extension of acceptance test items

• editorial changes including tagged

• update content of specification levels

• editorial changes including tagged

• extension of blueprinting to further

• editorial changes including tagged

• extension of blueprinting to further AUTOSAR classes (e.g. build action

• introduction of life cycle support

• refinement of traceability support

• improvement of document traceability

• convert constraints in specification items

• introduction of platform based document

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-10-0) 11

[2 AUTOSAR Documentation Model](#page-12-0) 13

[3 Life Cycle of AUTOSAR Definitions](#page-27-0) 28

[4 Blueprints](#page-28-0) 29

[4.1 The Principles of Blueprints](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . 29 [4.1.1 Abstract pattern for Blueprints](#page-29-0) . . . . . . . . . . . . . . . . . 30 [4.1.2 Mapping of Blueprints to blueprinted Elements](#page-32-0) . . . . . . . . 33

[4.1.3 General Rules for Compliance of blueprint and blueprinted](#page-34-0)

[4.1.4 Applicable patterns to define attributes when deriving objects](#page-41-0)

[4.2.18 Blueprinting LifeCycleStateDefinitionGroups and LifeCy-](#page-56-0)

4 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[4.2.19 Blueprinting ModeDeclarationGroup](#page-56-1) . . . . . . . . . . . . . . 57 [4.2.20 Blueprinting PortPrototype](#page-56-2) . . . . . . . . . . . . . . . . . . . 57 [4.2.21 Blueprinting PortInterface](#page-60-0) . . . . . . . . . . . . . . . . . . . . 61

[cleStates](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57

[4.1.5 Name Patterns](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [4.1.6 Blueprint Formula](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46 [4.1.7 Ecu Configuration Parameters and Blueprints](#page-47-0) . . . . . . . . . 48 [4.2 Blueprintables defined in AUTOSAR Meta Model](#page-48-0) . . . . . . . . . . . . 49 [4.2.1 Blueprinting AccessControl](#page-48-1) . . . . . . . . . . . . . . . . . . . 49 [4.2.2 Blueprinting AliasNameSet](#page-48-2) . . . . . . . . . . . . . . . . . . . 49 [4.2.3 Blueprinting ApplicationDataType](#page-48-3) . . . . . . . . . . . . . . . 49 [4.2.4 Blueprinting ARPackage](#page-48-4) . . . . . . . . . . . . . . . . . . . . 49 [4.2.5 Blueprinting BswModuleDescription](#page-48-5) . . . . . . . . . . . . . . 49 [4.2.6 Blueprinting BswModuleEntry](#page-49-0) . . . . . . . . . . . . . . . . . . 50 [4.2.7 Blueprinting BswEntryRelationshipSet](#page-50-0) . . . . . . . . . . . . . 51 [4.2.8 Blueprinting BuildActionManifest](#page-51-0) . . . . . . . . . . . . . . . . 52 [4.2.9 Blueprinting CompuMethod](#page-51-1) . . . . . . . . . . . . . . . . . . . 52 [4.2.10 Blueprinting ConsistencyNeeds](#page-52-0) . . . . . . . . . . . . . . . . 53 [4.2.11 Blueprinting DataConstr](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [4.2.12 Blueprinting DataTypeMappingSet](#page-55-1) . . . . . . . . . . . . . . . 56 [4.2.13 Blueprinting EcucDefinitionCollection](#page-55-2) . . . . . . . . . . . . . 56 [4.2.14 Blueprinting EcucModuleDef](#page-55-3) . . . . . . . . . . . . . . . . . . 56 [4.2.15 Blueprinting FlatMap](#page-55-4) . . . . . . . . . . . . . . . . . . . . . . . 56 [4.2.16 Blueprinting ImplementationDataType](#page-55-5) . . . . . . . . . . . . . 56 [4.2.17 Blueprinting KeywordSet](#page-55-6) . . . . . . . . . . . . . . . . . . . . 56

[element](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[from blueprints](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 42

[1.1 Document Conventions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[2.1 Documentation Levels](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2 Documentation Traceable Items](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15 [2.3 Imposition Times](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

**Contents**

[4.2.22 Blueprinting PortInterfaceMapping and PortInterfaceMap-](#page-61-0)

[4.2.27 Blueprinting ClientServerInterfaceToBswModuleEntry-](#page-66-0)

[4.3 Deriving from AUTOSAR-provided Blueprints](#page-69-0) . . . . . . . . . . . . . . 70

[5 Keywords](#page-70-0) 71

[6 Data Exchange Points](#page-72-0) 73

[6.1 Overview](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [6.2 General Patterns](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [6.2.1 Top Level Data Structure](#page-75-1) . . . . . . . . . . . . . . . . . . . . 76 [6.2.2 Referencing Standardized Specification Elements](#page-80-0) . . . . . . 81 [6.2.3 Referencing Custom Specification Elements](#page-81-0) . . . . . . . . . 82 [6.2.4 Scoping of Specification Elements](#page-83-0) . . . . . . . . . . . . . . . 84 [6.2.5 Tailoring of Data Format Elements](#page-84-0) . . . . . . . . . . . . . . . 85 [6.2.6 Effective vs. Serialized Profile](#page-88-0) . . . . . . . . . . . . . . . . . 89 [6.2.7 Documentation of Rationales](#page-89-0) . . . . . . . . . . . . . . . . . . 90 [6.2.8 Validation Semantics](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . 92 [6.3 Scoping of Specifications](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . 95 [6.3.1 Addition Constraints](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . 97 [6.4 Tailoring of Data Format Elements](#page-97-0) . . . . . . . . . . . . . . . . . . . . 98 [6.4.1 Tailoring of Classes](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . 99 [6.4.1.1 Description](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . 99 [6.4.1.2 Additional Constraints](#page-104-0) . . . . . . . . . . . . . . . . . 105

[6.4.1.3 Additional Validation Semantics for Reachable Ele-](#page-105-0)

[6.4.2 Tailoring of Attributes](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . 108 [6.4.2.1 Description](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . 108 [6.4.2.2 Additional Constraints](#page-108-0) . . . . . . . . . . . . . . . . . 109

[6.4.2.3 Additional Validation Semantics for Reachable Ele-](#page-109-0)

[6.4.3 Tailoring of Primitive Attributes](#page-109-1) . . . . . . . . . . . . . . . . . 110 [6.4.3.1 Description](#page-109-2) . . . . . . . . . . . . . . . . . . . . . . . 110 [6.4.3.2 Additional Constraints](#page-111-0) . . . . . . . . . . . . . . . . . 112

[6.4.3.3 Additional Validation Semantics for Reachable Ele-](#page-111-1)

[6.4.4 Tailoring of Aggregations](#page-111-2) . . . . . . . . . . . . . . . . . . . . 112 [6.4.4.1 Description](#page-111-3) . . . . . . . . . . . . . . . . . . . . . . . 112 [6.4.4.2 Additional Constraints](#page-112-0) . . . . . . . . . . . . . . . . . 113

[6.4.4.3 Additional Validation Semantics for Reachable Ele-](#page-113-0)

5 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[ments](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 106

[ments](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 110

[ments](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 112

[ments](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 114

[4.2.23 Blueprinting SwBaseType](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64 [4.2.24 Blueprinting SwComponentType](#page-63-1) . . . . . . . . . . . . . . . . 64 [4.2.25 Blueprinting SwAddrMethods](#page-63-2) . . . . . . . . . . . . . . . . . . 64 [4.2.26 Blueprinting VfbTiming](#page-63-3) . . . . . . . . . . . . . . . . . . . . . 64 [4.2.26.1 Example](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . 65

[pingSet](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62

[BlueprintMapping](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . 67

[6.4.5 Tailoring of References](#page-113-1) . . . . . . . . . . . . . . . . . . . . . 114 [6.4.5.1 Description](#page-113-2) . . . . . . . . . . . . . . . . . . . . . . . 114 [6.4.5.2 Additional Constraints](#page-114-0) . . . . . . . . . . . . . . . . . 115

[6.4.5.3 Additional Validation Semantics for Reachable Ele-](#page-115-0)

[6.4.6 Tailoring of Constraints](#page-115-1) . . . . . . . . . . . . . . . . . . . . . 116 [6.4.6.1 Description](#page-115-2) . . . . . . . . . . . . . . . . . . . . . . . 116 [6.4.6.2 Additional Constraints](#page-116-0) . . . . . . . . . . . . . . . . . 117

[6.4.6.3 Additional Validation Semantics for Reachable Ele-](#page-116-1)

[6.4.7 Tailoring of Special Data Groups](#page-117-0) . . . . . . . . . . . . . . . . 118 [6.4.7.1 Description](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . 118 [6.4.7.2 Additional Constraints](#page-118-0) . . . . . . . . . . . . . . . . . 119

[6.4.7.3 Additional Validation Semantics for Reachable Ele-](#page-118-1)

[6.4.8 Description of Special Data Group Definitions](#page-118-2) . . . . . . . . . 119 [6.4.9 Description of Custom Constraints](#page-119-0) . . . . . . . . . . . . . . . 120 [6.4.9.1 Description](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . 120 [6.4.9.2 Additional Constraints](#page-119-2) . . . . . . . . . . . . . . . . . 120

[6.4.9.3 Additional Validation Semantics for Reachable Ele-](#page-119-3)

[6.5 Default Values in Profiles of Data Exchange Point](#page-119-4) . . . . . . . . . . . . 120 [6.5.1 Default Values in](#page-120-0) SpecificationScope . . . . . . . . . . 121 [6.5.2 Default Values in](#page-120-1) DataFormatTailoring . . . . . . . . . . 121

[6.6 Compatibility](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [6.6.1 Compatibility of](#page-127-0) Baseline . . . . . . . . . . . . . . . . . . . 128 [6.6.2 Compatibility of](#page-127-1) SpecificationScope . . . . . . . . . . . 128 [6.6.3 Compatibility of](#page-128-0) DataFormatTailoring . . . . . . . . . . . 129

[A Reference Material](#page-132-0) 133

[B ARXML Listings](#page-137-0) 138

[A.1 Requirements Tracing](#page-132-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 133

[B.1 LifeCycleStateDefinitionGroup](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . . 138 [B.2 Example Blueprints](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 B.2.1 Blueprints of [PortInterfaceMapping](#page-138-1) . . . . . . . . . . . 139 [B.2.2 Blueprints of](#page-140-0) VfbTiming . . . . . . . . . . . . . . . . . . . . 141

[B.3 Example Keyword ARXMLs](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . 142 [B.3.1 Example ARXML for](#page-141-1) Keywords . . . . . . . . . . . . . . . . 142 [B.3.2 Example ARXML for Stem Relation of Keywords](#page-142-0) . . . . . . . 143 B.3.3 Example for [BlueprintPolicyNotModifiable](#page-142-1) . . . . . . 143 B.3.4 Example for [BlueprintPolicyList](#page-142-2) . . . . . . . . . . . . 143 B.3.5 Example for [BlueprintPolicySingle](#page-143-0) . . . . . . . . . . . 144

[B.4 Example Profiles of Data Exchange Points](#page-144-0) . . . . . . . . . . . . . . . . 145 [B.4.1 Referencing Specification Elements](#page-144-1) . . . . . . . . . . . . . . 145

[B.4.2 Class Tailoring With MultiplicityRestrictions and ValueRe-](#page-146-0)

6 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[strictions](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147

[ments](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 116

[ments](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 117

[ments](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 119

[ments](#page-119-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 120

[B.4.3 Class Tailoring With Global and Local MultiplicityRestrictions](#page-148-0) 149 [B.4.4 Class Tailoring That Depends On the Using Role](#page-149-0) . . . . . . . 150 [B.4.5 Class Tailoring That Depends On the Value of an Attribute](#page-151-0) . 152 [B.4.6 Class Tailoring That Depends on Existence of Attribute](#page-153-0) . . . 154

[C Mentioned Class Tables](#page-155-0) 156

[D Variation Points in this Template](#page-223-0) 224

[E Change History](#page-224-0) 225

[E.6 Change History of this document according to AUTOSAR Release](#page-232-2)

7 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[R19-11](#page-232-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 233

[E.1 Change History of this document according to AUTOSAR Release R4.2.12](#page-224-1)25 [E.1.1 Added Specification Items in 4.2.1](#page-224-2) . . . . . . . . . . . . . . . 225 [E.1.2 Changed Specification Items in 4.2.1](#page-224-3) . . . . . . . . . . . . . 225 [E.1.3 Deleted Specification Items in 4.2.1](#page-224-4) . . . . . . . . . . . . . . 225 [E.1.4 Added Constraints in 4.2.1](#page-224-5) . . . . . . . . . . . . . . . . . . . 225 [E.1.5 Changed Constraints in 4.2.1](#page-225-0) . . . . . . . . . . . . . . . . . . 226 [E.1.6 Deleted Constraints in 4.2.1](#page-225-1) . . . . . . . . . . . . . . . . . . 226 [E.2 Change History of this document according to AUTOSAR Release R4.2.22](#page-225-2)26 [E.2.1 Added Specification Items in 4.2.2](#page-225-3) . . . . . . . . . . . . . . . 226 [E.2.2 Changed Specification Items in 4.2.2](#page-225-4) . . . . . . . . . . . . . 226 [E.2.3 Deleted Specification Items in 4.2.2](#page-225-5) . . . . . . . . . . . . . . 226 [E.2.4 Added Constraints in 4.2.2](#page-225-6) . . . . . . . . . . . . . . . . . . . 226 [E.2.5 Changed Constraints in 4.2.2](#page-226-0) . . . . . . . . . . . . . . . . . . 227 [E.2.6 Deleted Constraints in 4.2.2](#page-226-1) . . . . . . . . . . . . . . . . . . 227 [E.3 Change History of this document according to AUTOSAR Release R4.3.02](#page-226-2)27 [E.3.1 Added Specification Items in 4.3.0](#page-226-3) . . . . . . . . . . . . . . . 227 [E.3.2 Changed Specification Items in 4.3.0](#page-228-0) . . . . . . . . . . . . . 229 [E.3.3 Deleted Specification Items in 4.3.0](#page-229-0) . . . . . . . . . . . . . . 230 [E.3.4 Added Constraints in 4.3.0](#page-229-1) . . . . . . . . . . . . . . . . . . . 230 [E.3.5 Changed Constraints in 4.3.0](#page-229-2) . . . . . . . . . . . . . . . . . . 230 [E.3.6 Deleted Constraints in 4.3.0](#page-230-0) . . . . . . . . . . . . . . . . . . 231 [E.4 Change History of this document according to AUTOSAR Release R4.3.12](#page-230-1)31 [E.4.1 Added Specification Items in 4.3.1](#page-230-2) . . . . . . . . . . . . . . . 231 [E.4.2 Changed Specification Items in 4.3.1](#page-230-3) . . . . . . . . . . . . . 231 [E.4.3 Deleted Specification Items in 4.3.1](#page-230-4) . . . . . . . . . . . . . . 231 [E.4.4 Added Constraints in 4.3.1](#page-230-5) . . . . . . . . . . . . . . . . . . . 231 [E.4.5 Changed Constraints in 4.3.1](#page-230-6) . . . . . . . . . . . . . . . . . . 231 [E.4.6 Deleted Constraints in 4.3.1](#page-230-7) . . . . . . . . . . . . . . . . . . 231 [E.5 Change History of this document according to AUTOSAR Release R4.4.02](#page-231-0)32 [E.5.1 Added Specification Items in 4.4.0](#page-231-1) . . . . . . . . . . . . . . . 232 [E.5.2 Changed Specification Items in 4.4.0](#page-231-2) . . . . . . . . . . . . . 232 [E.5.3 Deleted Specification Items in 4.4.0](#page-231-3) . . . . . . . . . . . . . . 232 [E.5.4 Added Constraints in 4.4.0](#page-231-4) . . . . . . . . . . . . . . . . . . . 232 [E.5.5 Changed Constraints in 4.4.0](#page-232-0) . . . . . . . . . . . . . . . . . . 233 [E.5.6 Deleted Constraints in 4.4.0](#page-232-1) . . . . . . . . . . . . . . . . . . 233

[E.6.1 Added Specification Items in 19-11](#page-232-3) . . . . . . . . . . . . . . 233 [E.6.2 Changed Specification Items in 19-11](#page-232-4) . . . . . . . . . . . . . 233 [E.6.3 Deleted Specification Items in 19-11](#page-232-5) . . . . . . . . . . . . . . 233 [E.6.4 Added Constraints in 19-11](#page-233-0) . . . . . . . . . . . . . . . . . . . 234 [E.6.5 Changed Constraints in 19-11](#page-233-1) . . . . . . . . . . . . . . . . . 234 [E.6.6 Deleted Constraints in 19-11](#page-233-2) . . . . . . . . . . . . . . . . . . 234

[R20-11](#page-233-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 234 [E.7.1 Added Specification Items in R20-11](#page-233-4) . . . . . . . . . . . . . . 234 [E.7.2 Changed Specification Items in R20-11](#page-233-5) . . . . . . . . . . . . 234 [E.7.3 Deleted Specification Items in R20-11](#page-233-6) . . . . . . . . . . . . . 234 [E.7.4 Added Constraints in R20-11](#page-233-7) . . . . . . . . . . . . . . . . . . 234 [E.7.5 Changed Constraints in R20-11](#page-234-0) . . . . . . . . . . . . . . . . 235 [E.7.6 Deleted Constraints in R20-11](#page-234-1) . . . . . . . . . . . . . . . . . 235

[R21-11](#page-234-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 235 [E.8.1 Added Specification Items in R21-11](#page-234-3) . . . . . . . . . . . . . . 235 [E.8.2 Changed Specification Items in R21-11](#page-234-4) . . . . . . . . . . . . 235 [E.8.3 Deleted Specification Items in R21-11](#page-234-5) . . . . . . . . . . . . . 235 [E.8.4 Added Constraints in R21-11](#page-235-0) . . . . . . . . . . . . . . . . . . 236 [E.8.5 Changed Constraints in R21-11](#page-235-1) . . . . . . . . . . . . . . . . 236 [E.8.6 Deleted Constraints in R21-11](#page-235-2) . . . . . . . . . . . . . . . . . 236

[R22-11](#page-235-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 236 [E.9.1 Added Specification Items in R22-11](#page-235-4) . . . . . . . . . . . . . . 236 [E.9.2 Changed Specification Items in R22-11](#page-235-5) . . . . . . . . . . . . 236 [E.9.3 Deleted Specification Items in R22-11](#page-235-6) . . . . . . . . . . . . . 236 [E.9.4 Added Constraints in R22-11](#page-236-0) . . . . . . . . . . . . . . . . . . 237 [E.9.5 Changed Constraints in R22-11](#page-236-1) . . . . . . . . . . . . . . . . 237 [E.9.6 Deleted Constraints in R22-11](#page-236-2) . . . . . . . . . . . . . . . . . 237

[R23-11](#page-236-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 237 [E.10.1 Added Specification Items in R23-11](#page-236-4) . . . . . . . . . . . . . . 237 [E.10.2 Changed Specification Items in R23-11](#page-236-5) . . . . . . . . . . . . 237 [E.10.3 Deleted Specification Items in R23-11](#page-237-0) . . . . . . . . . . . . . 238 [E.10.4 Added Constraints in R23-11](#page-237-1) . . . . . . . . . . . . . . . . . . 238 [E.10.5 Changed Constraints in R23-11](#page-237-2) . . . . . . . . . . . . . . . . 238 [E.10.6 Deleted Constraints in R23-11](#page-237-3) . . . . . . . . . . . . . . . . . 238

[E.7 Change History of this document according to AUTOSAR Release](#page-233-3)

[E.8 Change History of this document according to AUTOSAR Release](#page-234-2)

[E.9 Change History of this document according to AUTOSAR Release](#page-235-3)

[E.10 Change History of this document according to AUTOSAR Release](#page-236-3)

**References**

<span id="page-8-0"></span>[1] Software Component Template

<span id="page-8-2"></span>[3] Predefined Names in AUTOSAR

<span id="page-8-3"></span>[4] List of Basic Software Modules

<span id="page-8-5"></span>[6] Generic Structure Template

<span id="page-8-6"></span>[7] XML Path language (XPath) <http://www.w3.org/TR/xpath/>

<span id="page-8-8"></span><span id="page-8-7"></span>[8] ANTLR parser generator V3

[9] Specification of ECU Configuration

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-8-10"></span>[11] XML Specification of Application Interfaces AUTOSAR\_CP\_MOD\_AISpecification

AUTOSAR\_CP\_TPS\_TimingExtensions

AUTOSAR\_CP\_EXP\_AIPowertrain

AUTOSAR\_CP\_SWS\_PlatformTypes

AUTOSAR\_CP\_SWS\_CRCLibrary

AUTOSAR\_CP\_TR\_Methodology

AUTOSAR\_CP\_TR\_SWCModelingGuide

<span id="page-8-14"></span>[15] SW-C and System Modeling Guide

<span id="page-8-15"></span>[16] Specification of CRC Routines

<span id="page-8-16"></span>[17] Methodology for Classic Platform

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

<span id="page-8-1"></span>[2] Requirements on Standardization Template

AUTOSAR\_FO\_TR\_PredefinedNames

AUTOSAR\_CP\_TR\_BSWModuleList

<span id="page-8-4"></span>[5] List of Adaptive Platform Functional Clusters AUTOSAR\_AP\_TR\_FunctionalClusterList

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

Naming Aspects including Automatic Generation

<span id="page-8-11"></span>[12] Specification of Timing Extensions for Classic Platform

<span id="page-8-13"></span>[14] Specification of Platform Types for Classic Platform

AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

<span id="page-8-12"></span>[13] Explanation of Application Interfaces of the Powertrain Engine Domain

<span id="page-8-9"></span>[10] Unique Names for Documentation, Measurement and Calibration:Modeling and

9 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_FO\_RS\_StandardizationTemplate

<span id="page-9-0"></span>[18] Meta Model

AUTOSAR\_FO\_MMOD\_MetaModel

AUTOSAR\_FO\_MMOD\_XMLSchema

<span id="page-9-2"></span>[20] AUTOSAR XML Schema Production Rules

AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

10 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-9-1"></span>[19] Meta Model-generated XML Schema

<span id="page-10-0"></span>**1 Introduction**

AUTOSAR models are in many cases not created from scratch but existing content is taken as the basis. The existing content could be contributed by the AUTOSAR

This document specifies the Standardization Template. This template is intended to

AUTOSAR 4.0 already specifies the blueprint approach for standardization. This approach is continued and refined by the Standardization Template. It thereby replaces

As an particular example, let us consider the standardization of application interfaces. That is, in terms of the AUTOSAR meta-model the standardization mainly applies to

Due to the structure of the AUTOSAR meta-model it is not possible to merely express a standardized PortPrototype because for good reasons the latter does not exist

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-200-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-200-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

11 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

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

Let [AUTOSAR](#page-156-0) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

12 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

extract shall be applied when the Ecu configuration for the Com stack is created.

be violated because an incomplete model will obviously show inconsistencies.

against misconfiguration.

the following meaning:

field.

ventions of the standard.

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

for implementers of AUTOSAR authoring tools.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

<span id="page-12-0"></span>**2 AUTOSAR Documentation Model**

AUTOSAR has defined four levels of requirements for its standardization work:

4. AUTOSAR Specifications (SWS, TPS, AI, TR, MOD, ATS, EXP etc.)

<span id="page-12-2"></span>**Figure 2.1: Specification levels**

The assignment of platform based documents is realized by the "applies to" relation

13 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

3. AUTOSAR Requirements Specifications (RS, SRS, ATR)

<span id="page-12-1"></span>**2.1 Documentation Levels**

1. AUTOSAR Project Objectives

2. AUTOSAR Main Requirements

The used abbreviations are defined in [\[3\]](#page-8-2).

as illustrated in figure [2.2.](#page-13-0)

<span id="page-13-0"></span>**Figure 2.2: Platform based document structure**

<span id="page-13-1"></span>**[TPS\_STDT\_00001] Support bottom up tracing** dStandardization Template supports bottom up tracing between these levels by the meta-class Traceable. This allows to represent traceable entities and to establish traces between those. These entities reside within a [DocumentationBlock](#page-180-0). One prominent place is [Documen](#page-180-0)[tationBlock](#page-180-0).[trace](#page-182-0) in particular within [Identifiable](#page-190-0).[introduction](#page-191-0).c*[\(RS\\_-](#page-132-2)*

<span id="page-13-2"></span>**[constr\_2625] Permitted [LifeCycleState](#page-195-0) combinations in a requirement up-**

Trace from: [DRAFT](#page-27-1) [VALID](#page-27-2) [OBSOLETE](#page-27-3) [REMOVED](#page-27-4)

[REMOVED](#page-27-4) 1 1 1 1

Legend: 1=Permitted

14 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[1](#page-0-0) 1 [OBSOLETE](#page-27-3) 1 1 1

Trace to: [TraceableText](#page-221-0).[category](#page-191-1)=REQUIREMENT\_ITEM

*[STDT\\_00008,](#page-132-2) [RS\\_STDT\\_00009\)](#page-132-3)*

[VALID](#page-27-2) x

[DRAFT](#page-27-1) 1 1

**trace** d

c*()*

<span id="page-14-0"></span>**2.2 Documentation Traceable Items**

brackets and shall follow [\[TPS\\_STDT\\_00042\]](#page-20-0).

should be stated to improve human readability.

the round brackets shall be written with empty content.

• The constraint Identifier [shortName](#page-201-0) is comprised of:

**–** the leading digit of the numerical suffix shall be ≥ 1

following attributes:

c*[\(RS\\_STDT\\_00037\)](#page-134-0)*

the structure with the following attributes:

**–** a string prefix: "constr\_"

suffix is globally unique.

**–** a numerical suffix: 4-5 digits long

<span id="page-14-1"></span>**[TPS\_STDT\_00080] Representation of specification items in AUTOSAR documents** dAUTOSAR specification items are represented using the structure with the

• The headline consists of an Id ([shortName](#page-201-0)) which shall be written inside squared

• After the Id the [LifeCycleState](#page-195-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051]. If there

• After the [LifeCycleState](#page-195-0) an optional specification item title ([longName](#page-196-0))

• The next line starts with an opening half bracket and the content of the specification item follows. The end of it shall be marked by the closing half bracket.

• After the closing half bracket an opening round bracket indicates the comma separated list of requirements which are fulfilled by this specification item. The end of it shall be marked by the closing round bracket. If no up traces are available

• The specification items shall describe the semantics and syntax of models.

Note: Due to the fact that TPS and TR documents do not contribute to direct implementation, the uptrace to the corresponding requirement (RS document) are optional.

<span id="page-14-2"></span>**[TPS\_STDT\_00081] Representation of constraint items in AUTOSAR template documents** dAUTOSAR constraint items in template documents are represented using

On documentation level, this shall be rendered inside [] brackets. The numerical

• After the Id the [LifeCycleState](#page-195-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051]. If there

• The constraint content shall be written inside the opening and closing half bracket.

15 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

is no [LifeCycleState](#page-195-0) information stated then the state is VALID.

• After the [LifeCycleState](#page-195-0) the constraint title ([longName](#page-196-0)) follows.

is no [LifeCycleState](#page-195-0) information stated then the state is VALID.

• The constraint items shall further restrict the validity of models.

• An optional constraint [ImpositionTime](#page-193-0) ([\[TPS\\_STDT\\_00095\]](#page-26-1))

• The advisory Identifier [shortName](#page-201-0) is comprised of:

**–** the leading digit of the numerical suffix shall be ≥ 1

• After the [LifeCycleState](#page-195-0) the advisory title [longName](#page-196-0) follows.

inside the content to underline the advisory intention of the item.

are represented using the structure with the following attributes:

brackets and shall follow [\[TPS\\_STDT\\_00042\]](#page-20-0).

the content to underline the mandatory intention of the item.

**–** a string prefix: "advisory\_"

suffix is globally unique.

**–** a numerical suffix: 4-5 digits long

<span id="page-15-0"></span>**[TPS\_STDT\_00093] Representation of advisory items in AUTOSAR template documents** dAUTOSAR advisory items in template documents are represented with the

On documentation level, this shall be rendered inside [] brackets. The numerical

• After the Identifier the [LifeCycleState](#page-195-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051].

• The advisory content shall be written inside the opening (ceil) and closing (floor)

In an advisory item according to [\[TPS\\_STDT\\_00093\]](#page-15-0), the term "should" shall be used

<span id="page-15-1"></span>**[TPS\_STDT\_00088] Representation of constraint items in AUTOSAR non template documents** dAUTOSAR constraint items in AUTOSAR non template documents

• The headline consists of an Id ([shortName](#page-201-0)) which shall be written inside squared

• After the Id the [LifeCycleState](#page-195-0) follows in curly brackets. The allowed values are VALID, DRAFT and OBSOLETE and shall follow [TPS\_GST\_00051]. If there

• The constraint content shall be written inside the opening and closing half bracket.

In a constraint according to [\[TPS\\_STDT\\_00088\]](#page-15-1), the term "shall" shall be used inside

16 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

is no [LifeCycleState](#page-195-0) information stated then the state is VALID.

• After the [LifeCycleState](#page-195-0) the constraint title ([longName](#page-196-0)) follows.

If there is no [LifeCycleState](#page-195-0) information stated then the state is VALID.

c*[\(RS\\_STDT\\_00038\)](#page-134-1)*

following format:

symbols.

c*[\(RS\\_STDT\\_00043\)](#page-134-2)*

c*[\(RS\\_STDT\\_00038\)](#page-134-1)*

<span id="page-16-1"></span>**[TPS\_STDT\_00078] Representation of requirements in AUTOSAR documents** dAUTOSAR requirements are represented using the structure of [\[TPS\\_STDT\\_00060\]](#page-20-1)

• The headline shall contain the Id ([shortName](#page-201-0)), the [LifeCycleState](#page-195-0) (type)

• The value of Type shall be one of "valid", "draft" or "obsolete", see

• The description of requirement contains of a complete English sentence using the sentence pattern [\[TPS\\_STDT\\_00094\]](#page-17-0) including one of the keywords from [\[TPS\\_STDT\\_00053\]](#page-23-0). Additional information: needed to understand the require-

• Applies to shall contain a comma separated tag list with one of the following

• Dependencies may contain references to other requirements in this document

• Supporting material can be used for documenting references to other documents

The rendition is illustrated in figure [2.3.](#page-16-0) Please note that the value of Type is shown

<span id="page-16-0"></span>**Figure 2.3: Requirements Table**

17 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

In case no data are available for a dedicated field keep it empty.

and a nominalized unique short text ([longName](#page-196-0)) of the requirement.

• The rationale can be used to justify or rationalize the requirement.

• Use case can be used to describe the use case of the requirement.

or models that support the implementation of this requirement.

where the following attributes are presented as a table:

ment, can be added to the description.

values "CP", "AP", "FO", "TC", "TA".

which this requirement depends on.

[\[TPS\\_STDT\\_00064\]](#page-27-5).

c*[\(RS\\_STDT\\_00036\)](#page-133-0)*

with curly brackets in the headline.

The description of a requirement follows a dedicated sentence pattern.

**Figure 2.4: Sentence Pattern**

• <Condition> (optional): A condition under which the <Requirement Statement> shall be true. The condition starts with either if or when and ends with then. Where when identifies an event. I.e. the point in time when the condition becomes true. In natural language you could use "as soon as" to express the same. If in contrast identifies a static condition which is independent from time. For static conditions you may add else (optionally) after the <Requirement Statement> to express an alternative requirement by appending it as an

• <Subject>: The item that is to fulfill the <Requirement Statement>. Remark: The subject typically represents your subject under development, a property or a part of it. It is highly recommended to maintain an overview of the subjects you are specifying in the introductory section of your specification docu-

• shall: Separates the <Subject> from the <Requirement Statement> and

• <Requirement Statement>: A statement that can either be verified or falsified. If the statement is true, then the <Subject> satisfies the requirement,

<span id="page-17-1"></span>**[constr\_2603] Use of "applies to" in context of the specification level** dOn specification level 1 and 2 only the requirements table including the appliesTo attribute shall be used. On the specification levels 3 and 4 only the requirements table without the appliesTo attribute shall be used. Exception: Documents of the foundation which are

Rational: This avoids unintentional cross references which disturb the structure of trac-

<span id="page-17-2"></span>**[constr\_2604] Allowed uptraces in context of "applies to" values** dTraces to documents of upper specification levels shall be conform to the values assigned to ap-

Note: Patterns of not allowed uptraces are marked with "NOT ALLOWED" in figure [2.5.](#page-18-0)

18 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-17-0"></span>**[TPS\_STDT\_00094] Sentence pattern** dThe sentence pattern is build up by:

additional sentence following the pattern.

identifies (partial) requirements.

otherwise it does not.

handled on specification level 3.c*()*

ment.

c*[\(RS\\_STDT\\_00036\)](#page-133-0)*

ing.

pliesTo.c*()*

<span id="page-18-0"></span>**Figure 2.5: Use of appliesTo**

Note: Optional requirements on level 1 to 4 of the AUTOSAR requirements hierarchy are not allowed. An optional part of an implementation is only optional for the end-user of AUTOSAR. In order to provide this option, the corresponding choice shall be mandatory in the according specification. That means, a feature described as "AUTOSAR should support X" can never be correct, because the underlying requirements layer is always static and would have no chance to decide whether "X" should be part of it or

<span id="page-18-1"></span>**[TPS\_STDT\_00029] Representation of test items in AUTOSAR documents** dAUTOSAR test items are represented using the structure of [\[TPS\\_STDT\\_00060\]](#page-20-1)

• Type, Description, Rationale, Use Case, Dependencies, Supporting Material and

• The value of Type shall be one of "valid", "draft" or "obsolete", see

19 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

not. A correct writing would be e. g. "AUTOSAR shall support optional X".

• Id ([shortName](#page-201-0)) and test item ([longName](#page-196-0)) are shown in the headline.

• The test item ([longName](#page-196-0)) shall be a complete English sentence.

• "implements" represents the uptrace at the end of the table

where the following attributes are presented as a table:

Tested Items are shown as table rows.

[\[TPS\\_STDT\\_00064\]](#page-27-5).

c*[\(RS\\_STDT\\_00039\)](#page-134-3)*

The representation of test items [\[TPS\\_STDT\\_00029\]](#page-18-1) can also be used in level 4 as in

<span id="page-19-0"></span>**Figure 2.6: Test Item Table**

Note: The Unicode codes of the half brackets are for opening half bracket: 0x2308 and

<span id="page-19-4"></span>• **[TPS\_STDT\_00059] [TraceableText](#page-221-0)** dThis represents a paragraph level text which can be referenced in order to establish requirements tracing. It is an abstract class from which particular specializations support specific kinds of tracing

<span id="page-19-5"></span>**[constr\_2540] Tagged text category** dThe [category](#page-191-1) of [TraceableText](#page-221-0) shall

<span id="page-19-1"></span>**–** [ADVISORY\\_ITEM](#page-19-1): The text represents a particular advisory. Such an item is applicable primarily in template specifications. It is similar to a constraint item but represents the characteristic of a WARNING rather than an ERROR.

<span id="page-19-2"></span>**–** [CONSTRAINT\\_ITEM](#page-19-2): The text represents a particular constraint. Such an item is applicable primarily in template specifications. It is similar to a specification item but represents issues that may be validated automatically e.g.

<span id="page-19-3"></span>**–** [IMPLEMENTATION\\_ITEM](#page-19-3): The text represents a short description of an implementation. It is applicable primarily within the [introduction](#page-191-0) of a model

20 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

such as requirements / constraints.c*[\(RS\\_STDT\\_00008\)](#page-132-2)*

level 3, see figure [2.1.](#page-12-2)

The rendition is illustrated in figure [2.6.](#page-19-0)

for closing half bracket: 0x230B.

[Traceable](#page-220-0) is specialized in

be one of:

by a tool.

element.

<span id="page-20-2"></span>**–** [REQUIREMENT\\_ITEM](#page-20-2): The text represents a particular requirement. Such

<span id="page-20-3"></span>**–** [SPECIFICATION\\_ITEM](#page-20-3): The text represents a particular item in the specification. Such an item is a requirement for the implementation of the software

<span id="page-20-5"></span>**–** [TEST\\_ITEM](#page-20-5): The text represents a short description of a test. Such an item

<span id="page-20-1"></span>• **[TPS\_STDT\_00060] [StructuredReq](#page-207-0)** dThis represents a structured requirement as it is used within AUTOSAR RS documents.c*[\(RS\\_STDT\\_00008,](#page-132-2) [RS\\_-](#page-132-3)*

Note: because [TraceableText](#page-221-0) is aggregated in [DocumentationBlock](#page-180-0) it also requires a proper rendition in printed documents. For an example of a proper rendition

**[constr\_2565] Trace shall not be nested** dDue to the intended atomicity of require-

<span id="page-20-0"></span>**[TPS\_STDT\_00042] namePattern for [shortName](#page-201-0)s of [TraceableText](#page-221-0) in Standardization Documents** dThe intended name pattern applicable to [shortName](#page-201-0)s [TraceableText](#page-221-0) (in fact representing e.g. requirement tags) in AUTOSAR standard-

[{platform}\_]{keyword(TraceCategory)}\_{module}\_({special}[\_{index}])|{index}

• keyword(TraceCategory) is defined in [\[3\]](#page-8-2) in keyword set Information-

• module is either module abbreviation in [\[4\]](#page-8-3) or an entry of the keyword set DocumentAbbreviations with classification DocumentAbbreviation in [\[3\]](#page-8-2) or the functional cluster shortname in [\[5\]](#page-8-4). Inside one document only the same module

• special is one of (SPEC, NA, GEN, CONSTR). Note that special may also have an optional index. This allows to provide different special items with more detailed

21 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

ments respectively specification items, [Traceable](#page-220-0) shall not be nested.c*()*

Categories, entries with classification TraceCategory.

• index is a 5 digit numerical index in the range: 00000->99999

c*[\(RS\\_STDT\\_00009,](#page-132-3) [RS\\_STDT\\_00008,](#page-132-2) [RS\\_STDT\\_00001,](#page-132-4) [RS\\_STDT\\_00031\)](#page-133-1)*

an item is applicable primarily in requirement specifications.

<span id="page-20-4"></span>**–** [SRC](#page-20-4): The text represents the source code content.

is applicable primarily in test specifications.

specification.

c*()*

*[STDT\\_00009\)](#page-132-3)*

see [\[TPS\\_STDT\\_00001\]](#page-13-1) above.

ization documents is defined as:

information.

In this pattern, the placeholders are defined as:

abbreviation or keyword shall be used.

• platform is either AP or CP or FO.

Note that some existing specifications historically contain multiple abbreviations inside the document and do therefore not follow this pattern. These are exceptions and shall

<span id="page-21-0"></span>**[TPS\_STDT\_00056] Identifying not applicable requirements** dFor those requirements which are not applicable to a particular specification, [\[TPS\\_STDT\\_00042\]](#page-20-0) allows

In order to apply this, specification item with the [shortName](#page-201-0) e.g ([RS\_STDT\_NA] or even [RS\_STDT\_NA\_00099]) may be created which traces back to the not applicable

By this, not applicable requirements are easily identified in requirements tracing tables. Requirements tracing is complete since it also explicitly expresses the not applicable

<span id="page-21-2"></span>**[TPS\_STDT\_00057] Identifying generally fulfilled requirements** dFor those requirements which are fulfilled by a generic concept, [\[TPS\\_STDT\\_00042\]](#page-20-0) allows the spe-

In order to apply this, specification item with an appropriate [shortName](#page-201-0) (e.g. [RS\_STDT\_GEN] or even [RS\_STDT\_GEN\_00098]) may be created which traces

By this, requirements considered to be fulfilled in general are easily identified in requirements tracing tables. Requirements tracing is complete since it also explicitly

<span id="page-21-1"></span>**[TPS\_STDT\_00058] Identifying requirements which need more specialization** dFor those requirements which are fulfilled by items in a general specification together with items in individual specifications, [\[TPS\\_STDT\\_00042\]](#page-20-0) allows the special to be

In order to apply this, an item with an appropriate [shortName](#page-201-0) (e.g. [RS\_STDT\_SPEC] or even [RS\_STDT\_SPEC\_00092]) may be created which traces back to the require-

By this,it is possible to identify the requirement items in the general specification, which need complementary items in an individual specification. This finally allows to perform

Figure [2.7](#page-22-0) illustrates a requirements tracing table which utilizes the features provided

22 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

ment items which need additional items in the individual specification.

a complete requirements tracing.c*[\(RS\\_STDT\\_00031\)](#page-133-1)*

by [\[TPS\\_STDT\\_00056\]](#page-21-0) and [\[TPS\\_STDT\\_00058\]](#page-21-1):

expresses the generally (or implicitly fulfilled) requirements.c*[\(RS\\_STDT\\_00031\)](#page-133-1)*

not be applied to new documents.

requirements.c*[\(RS\\_STDT\\_00031\)](#page-133-1)*

back to the generally fulfilled requirement items.

the special to be NA.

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

<span id="page-22-0"></span>**Figure 2.7: Example for trace table using NA and SPEC**

<span id="page-22-1"></span>**[TPS\_STDT\_00089] Identifying specification items which are constraints in AUTOSAR ASWS/SWS/PRS documents** dFor those specification items which are constraints, [\[TPS\\_STDT\\_00042\]](#page-20-0) allows the special to be CONSTR. In order to apply this, an item with an appropriate shortName (e.g. [SWS\_Dem\_CONSTR\_06101]) may be created. For this case, the numerical index is mandatory. Constraints as specification items are permitted only in an ASWS/SWS/PRS document.c*[\(RS\\_STDT\\_00031\)](#page-133-1)*

23 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**Requirements traceability to SRS CAN**

[RS\_BSW\_007] Requirement title … [SWS\_CANIF\_0784]

<span id="page-23-2"></span>**[TPS\_STDT\_00052] Characteristics of [TraceableText](#page-221-0)** d[TraceableText](#page-221-0) should[2](#page-23-1)

• **identifiable**: [TraceableText](#page-221-0) shall be identified by a unique [shortName](#page-201-0) (see [\[TPS\\_STDT\\_00042\]](#page-20-0)). This is automatically fulfilled by applying the AUTOSAR

• **specific**: [TraceableText](#page-221-0) should be written such that the content is unambiguous and comprehensive - even if this would not result in an elegant writing style.

• **verifiable**: The content of [TraceableText](#page-221-0) should be written concrete such that it can be verified - not necessarily automatically but at least by human experts.

In particular the requirement levels specified in [\[TPS\\_STDT\\_00053\]](#page-23-0) shall be ap-

<span id="page-23-0"></span>**[TPS\_STDT\_00053] Expression of obligation** dThe following verbal forms for the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood

<span id="page-23-1"></span><sup>2</sup>This usage of the word "should" indicates that this is not always easy to decide. For example

24 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00052\]](#page-23-2) could also have been divided in one [TraceableText](#page-221-0) per item.

• **atomic**: One [TraceableText](#page-221-0) should cover one particular issue.

expression of obligation shall be used to indicate requirements.

an absolute requirement of the specification.

be:

plied.

force of these words.

the specification.

different course.

meta-model and schema.

c*[\(RS\\_STDT\\_00008,](#page-132-2) [RS\\_STDT\\_00009\)](#page-132-3)*

document are to be interpreted as follows.

and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

<span id="page-24-0"></span>**[TPS\_STDT\_00054] Organisation of [TraceableText](#page-221-0)** dA set of [TraceableText](#page-221-0)

• **hierarchical structure:** Multiple [TraceableText](#page-221-0)s shall be structured in several successive levels - this is mostly ensured by the templates for the different kind

• **completeness:** [TraceableText](#page-221-0) at one level shall fully implement all [Trace-](#page-221-0)

• **external consistency:** Multiple [TraceableText](#page-221-0)s shall not contradict each

• **no duplication of information within any level of the hierarchical structure**: The content of one [TraceableText](#page-221-0) shall not be repeated in any other [Trace-](#page-221-0)

• **maintainability:** A set of [TraceableText](#page-221-0) can be modified or extended, e.g. by introduction of new versions of TraceableText or by adding/removing [TraceableText](#page-221-0). The [shortName](#page-201-0) of [TraceableText](#page-221-0) shall not be reused or

<span id="page-24-1"></span>**[TPS\_STDT\_00050] namePattern for AUTOSAR delivered Files** dThe intended

• keyword(DocumentCategory) is defined in [\[3\]](#page-8-2) in keyword set Informa-

25 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

tionCategories, entries with classification DocumentCategory.

[ableText](#page-221-0) within the same level of the hierarchical structure.

The levels mentioned in [\[TPS\\_STDT\\_00054\]](#page-24-0) are illustrated in figure [2.1.](#page-12-2)

[{platform}\_]AUTOSAR\_{keyword(DocumentCategory)}\_{DocumentName}

In this pattern, the placeholders are defined as:

• platform is either AP or CP or FO.

name pattern applied for filenames of AUTOSAR delivered files is defined as

this label.

provides.)c*[\(RS\\_STDT\\_00014\)](#page-132-5)*

other.

changed.

c*[\(RS\\_STDT\\_00008\)](#page-132-2)*

of AUTOSAR specifications.

[ableText](#page-221-0) of the previous level.

another vendor may omit the same item.

within a specification shall have the following properties:

• DocumentName is the [shortName](#page-201-0) of the [Keyword](#page-193-1) according to [\[3\]](#page-8-2), keyword set DocumentAbbreviation entries with classification DocumentAbbreviation

Referrable

Identifiable Paginateable

- - 

 

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+trace 0..1

+structuredReq 0..1

- - 

-

- - 

-

> «invariant» {These elements shall not be nested recursively}

-

-

+text 1

+remark 0..1

+useCase 0..1

+dependencies 0..1

+rationale 0..1

+description 0..1

> +conflicts 0..1

> > 0..1

+supportingMaterial

 

 

 

 

 

 

«atpMixed» DocumentationBlock

Identifiable Paginateable

Identifiable Paginateable

TraceableText

StructuredReq + appliesTo: StandardNameEnum [0..\*]

TraceableTable

*Package* M2::AUTOSARTemplates::GenericStructure::DocumentationOnM1

*Note* This enumeration lists all allowed standard abbreviations. *Aggregated by* AppliedStandard.appliesTo, [StructuredReq.](#page-207-0)[appliesTo](#page-207-1)

<span id="page-25-0"></span>**Figure 2.8: Requirements and Tracing**

5

26 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

+ date: DateTime + importance: String + issuedBy: String + type: String

«enumeration» StandardNameEnum

 AP CP FO TA TC

or the shortName of the module in [\[4\]](#page-8-3)

MultilanguageReferrable

+testedItem 0..\*

c*[\(RS\\_STDT\\_00009\)](#page-132-3)*

Traceable

*Enumeration* **StandardNameEnum**

*Literal Description*

+trace 0..\*

.

4

**Table 2.1: StandardNameEnum**

The timing of when precisely an AUTOSAR tool should enforce a model constraint/advisory is in some cases clear and in other cases conditional. For that reason AUTOSAR constraints/advisories may contain an additional [ImpositionTime](#page-193-0) attribute to stipulate the latest point in time in a workflow when the constraint/advisory shall be applied[3](#page-26-2)

Since AUTOSAR defines separate Methodology workflows for the Classic Platform and Adaptive Platform, the respective [ImpositionTime](#page-193-0)s are in general also platform de-

<span id="page-26-1"></span>**[TPS\_STDT\_00095]**{DRAFT} **Semantics of an [ImpositionTime](#page-193-0)** dAn AUTOSAR model constraint/advisory contains an [ImpositionTime](#page-193-0), which specifies the latest point in the methodology workflow when the respective constraint/advisory shall be

<span id="page-26-3"></span>**[TPS\_STDT\_00096]**{DRAFT} **Application of an [ImpositionTime](#page-193-0)** dA constraint/advisory may be enforced before the [ImpositionTime](#page-193-0) but shall be enforced no later

<span id="page-26-4"></span>**[TPS\_STDT\_00097]**{DRAFT} **Semantics of an unspecified [ImpositionTime](#page-193-0)** dAn AUTOSAR model constraint/advisory with no [ImpositionTime](#page-193-0), implies "at an arbi-

27 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Enumeration* **StandardNameEnum**

<span id="page-26-0"></span>**2.3 Imposition Times**

imposed on a model.c*()*

trary point in the workflow".c*()*

<span id="page-26-2"></span><sup>3</sup>Typically by an authoring/modeling tool

than the respective point in the workflow.c*()*

pendent.

AP This values represents the Adaptive Platform.

CP This Value represents the Classic Platform.

FO This values represents the Foundation.

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2 TA This Values represents the Testing of the Adaptive Platform. **Tags:** atp.EnumerationLiteralIndex=3 TC This values represents the Testing of the Classic Platform. **Tags:** atp.EnumerationLiteralIndex=4

<span id="page-27-0"></span>**3 Life Cycle of AUTOSAR Definitions**

"Life Cycle Support" of Generic Structure Template [\[6\]](#page-8-5).

without backward compatibility management.

mended alternative solution.

of the current model.c*[\(RS\\_STDT\\_00025\)](#page-133-2)*

*[STDT\\_00016\)](#page-132-6)*

model elements:

is the default.

development.

In order to support evolution and backward compatibility of the standardized model elements like port prototype blueprints, port interfaces, keyword abbreviations, SW-Cs (in ASW) or of the API of a BSW module etc., AUTOSAR supports life cycles. The meta-model and the details of the application of this meta-model is specified in chapter

<span id="page-27-6"></span>**[TPS\_STDT\_00038] Life Cycle Support** dSTDT is able to express information about the state of the blueprints by references from within a [LifeCycleInfoSet](#page-194-0).c*[\(RS\\_-](#page-132-6)*

<span id="page-27-5"></span>**[TPS\_STDT\_00064] Applied Life Cycle Information Sets on AUTOSAR provided Models (M1)** dThe following [LifeCycleState](#page-195-0)s are applied for AUTOSAR provided

<span id="page-27-2"></span>• [VALID](#page-27-2): This indicates that the related entity is a valid part of the document. This

<span id="page-27-1"></span>• [DRAFT](#page-27-1): This indicates that the related entity is introduced newly in the model but still experimental. This information is published but is subject to be changed

<span id="page-27-3"></span>• [OBSOLETE](#page-27-3): This indicates that the related entity is obsolete and kept in the model for compatibility reasons. If this tag is set, the note shall express the recom-

<span id="page-27-4"></span>• [REMOVED](#page-27-4): This indicates that the related entity is removed from the model. It shall not be used and should not even appear in documents. An AUTOSAR release does not contain such elements. It is intended for AUTOSAR internal

Even if such removed elements are not included in an .arxml they can still be referenced in a [LifeCycleInfoSet](#page-194-0) by using the atpUriDef attribute of

If an object is not referenced in a [LifeCycleInfoSet](#page-194-0), the related entity is a valid part

Note that according to [\[TPS\\_STDT\\_00064\]](#page-27-5) if there is no life cycle information for an element then it is defined that the element is valid. In other words, in general there is no need to define a [LifeCycleInfoSet](#page-194-0) with [defaultLcState](#page-194-3)=[VALID](#page-27-2). Nevertheless, there might be use cases when it could be useful to explicitly define such a [LifeCycleInfoSet](#page-194-0). For example if element "x" gets [LifeCycleState](#page-195-0)=[OBSOLETE](#page-27-3) and subsequently this is identified as an error and the life cycle returns back to [VALID](#page-27-2).

Listing [B.1](#page-137-2) provides the ARXML representation of the life cycle according to [TPS\_-

28 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

type [Referrable](#page-201-1): [lcObject](#page-194-1), respectively [useInstead](#page-194-2).

This could be documented in such a [LifeCycleInfoSet](#page-194-0).

GST\_00051] respectively [\[TPS\\_STDT\\_00064\]](#page-27-5).

Blueprinted Element Side (derived elements)

0..\*

«input»

VFB Interfaces

<span id="page-28-0"></span>**4 Blueprints**

*[00001\)](#page-132-4)*

<span id="page-28-1"></span>**4.1 The Principles of Blueprints**

Blueprint Side

1

VFB AUTOSAR Standard Package

1 «SPEM\_Aggregation»

> AUTOSAR Specification of Application Interfaces

interfaces (namely [PortInterface](#page-199-0)s).

<span id="page-28-3"></span>**[TPS\_STDT\_00002] The Principles of Blueprints** dThis chapter describes the support of the AUTOSAR meta-model for the pre-definition of model elements taken as the basis for further modeling. These pre-definitions are called blueprints.c*[\(RS\\_STDT\\_-](#page-132-4)*

For example, an authoring tool provides the such predefined [PortInterface](#page-199-0) as a

Derive From Blueprint

«output»

Blueprint Blueprinted Element

BluePrint Validation Report

Define VFB Interfaces

<span id="page-28-2"></span>**Figure 4.1: Blueprint methodology approach**

Figure [4.1](#page-28-2) illustrates the usecase. The blueprint is on one hand used as an input to derive objects (DeriveFromBlueprint) and later also used to validate the derived objects. As an example the figure shows that the application interfaces are used to derive VFB

29 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

«output» 0..1 «input» 1..\*

Validate Blueprinted Element

«output»

kind of toolbox from which the definitions can be copied to a project.

«input»

«input»

<span id="page-29-0"></span>**4.1.1 Abstract pattern for Blueprints**

figure [4.2.](#page-29-1) It is based on three entities:

appropriate ComSpecs.

blueprint mapping is to

the blueprint.

ARElement

AtpBlueprintMapping

+blueprintMap 0..\*

BlueprintMappingSet

for each blueprint individually.

tion) does not refer to the blueprints anymore.

The blueprint approach is represented by the abstract blueprint structure as shown in

ment. Basically it follows the same structure as the derived elements.

• **Blueprint**, represented by [AtpBlueprint](#page-160-0), acts as the predefinition of the ele-

But there might be additional elements to support the fact that it is a blueprint. An example for this is that [PortPrototypeBlueprint](#page-59-0) also specifies [initValue](#page-59-1)s which is not the case for [PortPrototype](#page-200-0) which get their initial values from

• **Blueprinted Element**, represented by [AtpBlueprintable](#page-161-0), acts as the element which was derived from the Blueprint. These elements are derived from blueprints mainly by copy and refine. This "refine" may add further attribute values, update [shortName](#page-201-0) etc. The details of possible refinements are specified

Note that the subsequent processing of blueprinted elements (e.g. RTE genera-

• **Blueprint Mapping**, represented by [AtpBlueprintMapping](#page-160-1), acts as a reference between blueprints and their derived elements. The main purpose of this

**–** provide the ability to validate for each derived element that they conform to

Identifiable

+blueprintPolicy

BlueprintPolicy + attributeName: String

BlueprintPolicyNotModifiable

BlueprintPolicyModifiable

«atpMixed» DocumentationBlock

+blueprintDerivationGuide 0..1

Identifiable

AtpBlueprint

BlueprintPolicyList

+ maxNumberOfElements: PositiveInteger + minNumberOfElements: PositiveInteger

0..\* «atpAbstract,atpUriDef»

**Figure 4.2: Abstract Blueprint Structure**

30 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

«atpVariation»

<span id="page-29-1"></span>1

1

+/atpBlueprint

«atpAbstract» +/atpBlueprintedElement

AtpBlueprintable

**–** reflect the fact that the derived elements are part of a common concept.

BlueprintPolicySingle

Meta-classes for elements eligible for blueprinting are defined as specializations of [AtpBlueprintable](#page-161-0) while meta-classes for blueprints are defined as specializations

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

<span id="page-30-0"></span>**Figure 4.3: Port Blueprints as an example for separate meta-classes for Blueprint and**

<span id="page-30-2"></span>**[TPS\_STDT\_00072] Same Meta Class For Blueprints and Derived Objects** dFor most of the elements eligible for blueprinting, no extra meta-class is required because the same meta-class applies for blueprints and blueprinted elements. The meta-class of such an element inherits from both [AtpBlueprint](#page-160-0) and [AtpBlueprintable](#page-161-0).c

<span id="page-30-1"></span>**[TPS\_STDT\_00041] Constraints may be violated in Blueprints** dFor blueprints using the same meta-class as the derived objects, the constraints defined for these objects

• Referenced objects may not exist. Strictly speaking, references in blueprints can

31 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

of [AtpBlueprint](#page-160-0). An example is given in figure [4.3.](#page-30-0)

Identifiable

*[\(RS\\_STDT\\_00017\)](#page-132-7)* An example is given in figure [4.4.](#page-31-0)

may be violated by the blueprints such as:

• Required attributes may be missing.

all be considered as atpUriDef

c*[\(RS\\_STDT\\_00002,](#page-132-8) [RS\\_STDT\\_00006,](#page-132-9) [RS\\_STDT\\_00007\)](#page-132-10)*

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

«atpVariation» + isService: Boolean [0..1]

AtpBlueprintMapping

PortInterface

<span id="page-31-0"></span>**Figure 4.4: PortInterface Blueprints as an example for using the same meta-class for**

<span id="page-31-1"></span>**[TPS\_STDT\_00033] Recognize Blueprints** dAccording to [\[6\]](#page-8-5) the blueprints reside in a package of [category](#page-191-1) "BLUEPRINT". Downstream AUTOSAR Tools such as RTE-generator shall ignore Elements living in a package of [category](#page-191-1) "BLUEPRINT".c

Blueprints are specializations of [AtpBlueprint](#page-160-0). Introduction of standardization therefore does not introduce compatibility problems to existing templates. Note that since AUTOSAR 4.0.3 AtpBlueprint.shortNamePattern is replaced by [Identifier](#page-41-2).[namePattern](#page-42-0) resp. [CIdentifier](#page-42-1).[namePattern](#page-42-2). In addition since AUTOSAR 4.4.0 [blueprintValue](#page-41-3) exists and is used e.g. in the context of ARMQL

<span id="page-31-2"></span>**[TPS\_STDT\_00032] BlueprintPolicy** dBlueprintable elements shall be characterized

• [BlueprintPolicyNotModifiable](#page-163-0) means, that the related attribute is not

• [BlueprintPolicyList](#page-163-1) means, that the related attribute is modifiable during the blueprinting. It applies only to an attribute with upper multiplicity greater than

• [BlueprintPolicySingle](#page-163-2) means, that the related attribute is modifiable during the blueprinting. It applies only to an attribute with upper multiplicity equal 1 (see

32 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

by BlueprintPolicy to indicate whether they will be modifiable or not modifiable.

modifiable during the blueprinting (see listing [B.9\)](#page-142-3).

+ serviceKind: ServiceProviderEnum [0..1]

BlueprintMapping

AtpBlueprint

+/atpBlueprint 1

{redefines atpBlueprint}

+blueprint 1

**Blueprint and blueprinted Element**

*[\(RS\\_STDT\\_00006,](#page-132-9) [RS\\_STDT\\_00007\)](#page-132-10)*

(AUTOSAR Model Query Language).

1 (see listing [B.10\)](#page-142-4).

listing [B.11\)](#page-143-1).

c*[\(RS\\_STDT\\_00040\)](#page-134-4)*

elements

<span id="page-32-2"></span>**[constr\_2590] One BlueprintPolicy is allowed** dFor each attribute of a blueprint, at

<span id="page-32-3"></span>**[constr\_2591] BlueprintPolicyNotModifiable** dIf [BlueprintPolicyNotModifi](#page-163-0)[able](#page-163-0) is assigned to an attribute, then during blueprinting it is not allowed to modify the

<span id="page-32-4"></span>**[constr\_2592] No BlueprintPolicy** dIf no [BlueprintPolicy](#page-162-0) is assigned to an attribute, then arbitrary modifications are allowed while deriving from the blueprint.c*()*

<span id="page-32-5"></span>**[constr\_2593] Expression for identifying the attribute a BlueprintPolicy relates to** dThe expression language for identifying the related attribute of a [BlueprintPolicy](#page-162-0) is a subset version of xpath, see [\[7\]](#page-8-6). For navigation over the model we use the names

<span id="page-32-1"></span>**[TPS\_STDT\_00039] Permitted XPath Expressions for [BlueprintPolicy](#page-162-0)** d

[n] Selects the n-th element node Only allowed for ordered

The XPath expression [n] in [\[TPS\\_STDT\\_00039\]](#page-32-1) starts with [1] due to [\[7\]](#page-8-6). One

In listing [B.9](#page-142-3) the root node is selected by the nodename (COMPU-INTERNAL-TO-PHYS). In listing [B.10](#page-142-4) the root node is selected by nodename/nodename/\* (COMPU-

In many cases it will be necessary to identify the relationship of a blueprinted element (e.g. [PortPrototype](#page-200-0)) to the corresponding blueprint (e.g. [PortPrototype-](#page-59-0)[Blueprint](#page-59-0)) after the blueprinted element has been created according to the blueprint.

For this purpose it would theoretically be possible to establish a reference from [Atp-](#page-161-0)[Blueprintable](#page-161-0) to [AtpBlueprint](#page-160-0) that identifies the pair of related model artifacts. However, this kind of information is relevant only in a narrow scope and does - as

33 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

XPath Expression Description Notes

owning the [BlueprintPolicy](#page-162-0))

/ Selects from the root node (the root node is the blueprint

@<attribute>='<value>' Selects an element node, which has the <attribute> set to <value> text()='<value>' Selects an element node, which contains the text <value>

nodename Selects all nodes with the name "nodename"

[BlueprintPolicy](#page-162-0) can refine more than one attribute.

<span id="page-32-0"></span>**4.1.2 Mapping of Blueprints to blueprinted Elements**

mentioned before - not impact the downstream model handling.

most one [BlueprintPolicy](#page-162-0) is allowed.c*()*

as they are used in XML.c*()*

c*[\(RS\\_STDT\\_00040\)](#page-134-4)*

@ Selects attributes

\* Matches any element node

INTERNAL-TO-PHYS/COMPU-SCALES/\*).

value of the attribute and all its contained content.c*()*

Therefore, a [AtpBlueprintMapping](#page-160-1) is introduced which refers to both [Atp-](#page-161-0)[Blueprintable](#page-161-0) and [AtpBlueprint](#page-160-0) (see figure [4.2\)](#page-29-1). The [AtpBlueprintMap](#page-160-1)[ping](#page-160-1) is in turn aggregated at a container for the creation of blueprint mappings, the

In previous AUTOSAR Releases a specialization of [AtpBlueprintMapping](#page-160-1) was created for each particular meta class eligible for blueprinting. This has been replaced by

ARElement

Identifiable

{redefines atpBlueprint}

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintMapping

**Tags:** atp.recommendedPackage=BlueprintMappingSets

*Note* This represents a container of mappings between "actual" model elements and the "blueprint" that has

*Base [ARElement](#page-155-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *Packageable*

blueprintMap [AtpBlueprintMapping](#page-160-1) \* aggr This represents a particular blueprint map in the set. **Table 4.1: BlueprintMappingSet**

PortInterfaceBlueprintMapping and PortPrototypeBlueprintMapping are removed.

<span id="page-33-1"></span><sup>1</sup>For compatibility reasons, the abstract pattern was not changed. The previous specializations

34 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

BlueprintMapping

**Figure 4.5: Mapping of Derived Objects and their Blueprints**

<span id="page-33-2"></span>**[constr\_2566] Blueprintmapping shall map appropriate elements** [d](#page-162-1) [BlueprintMapping](#page-162-1) shall map elements which represent a valid pair of blueprint / derived object. In most of the cases this means that [blueprint](#page-162-2) and [derivedObject](#page-162-3)

AtpBlueprintMapping

+blueprintMap 0..\*

BlueprintMappingSet

AtpBlueprint

«atpAbstract,atpUriDef»

+blueprint 1

shall refer to objects of the same meta-class.c*()*

<span id="page-33-0"></span>been taken for their creation.

*Attribute Type Mult. Kind Note*

<span id="page-33-3"></span>*Element*, *[Referrable](#page-201-1)*

*Class* **BlueprintMappingSet**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

+/atpBlueprint 1

[1](#page-33-1) .

Identifiable

{redefines atpBlueprintedElement}

AtpBlueprintable

«atpAbstract»

+/atpBlueprintedElement 1

+derivedObject 1

[BlueprintMappingSet](#page-33-0).

one particular specialization ([BlueprintMapping](#page-162-1))

<span id="page-34-0"></span>**4.1.3 General Rules for Compliance of blueprint and blueprinted element**

itly otherwise, the attributes of the blueprint shall appear in the derived objects.

As an exception [namePattern](#page-42-0) and [blueprintValue](#page-41-3) may **not** be copied.c*()*

objects.c*[\(RS\\_STDT\\_00017\)](#page-132-7)*

greater than 1

• change [longName](#page-196-0)

• change [introduction](#page-191-0)

the blueprint. See [\[TPS\\_STDT\\_00048\]](#page-36-0) for details.

objects ([\[constr\\_2553\]](#page-34-4)).c*[\(RS\\_STDT\\_00017\)](#page-132-7)*

• change [desc](#page-191-2)

c*[\(RS\\_STDT\\_00017\)](#page-132-7)*

[\[TPS\\_STDT\\_00086\]](#page-34-5)c*()*

c*[\(RS\\_STDT\\_00017\)](#page-132-7)*

to

the blueprints. Such attributes can be

<span id="page-34-7"></span>**[TPS\_STDT\_00005] Compliance with Blueprints** dConstraints [\[constr\\_2554\]](#page-34-1) and [\[TPS\\_STDT\\_00087\]](#page-34-2) apply in general for the compliance of blueprints with the derived

<span id="page-34-1"></span>**[constr\_2554] Derived objects shall match the blueprints** dUnless specified explic-

<span id="page-34-2"></span>**[TPS\_STDT\_00087] Derived objects may have more attributes than the blueprints** dUnless specified explicitly otherwise, derived objects may have more attributes than

• additional values if the upper multiplicity of the attribute in the meta-model is

• those specified by the related templates but not specified in the blueprint

<span id="page-34-3"></span>**[TPS\_STDT\_00085] Compatibility of [longName](#page-196-0), [desc](#page-191-2) and [introduction](#page-191-0) of blueprint and blueprinted element** dElements derived from blueprints are allowed

Note that [\[TPS\\_STDT\\_00085\]](#page-34-3) includes the ability to add text in a further language.

Note that [introduction](#page-191-0) should not be used to describe the derivation of objects from

<span id="page-34-5"></span>**[TPS\_STDT\_00086] Specify a name pattern or a blueprint value in blueprints** dFor each blueprint, a [namePattern](#page-42-0) or a [blueprintValue](#page-41-3) shall be specified if the [shortName](#page-201-0) respectively a symbol is not fixed but intended to be defined when objects are derived from a blueprint. This is used to verify the appropriate naming of the derived

<span id="page-34-4"></span>**[constr\_2553] [shortName](#page-201-0) shall follow the pattern defined in the Blueprint** dThe [shortName](#page-201-0) respectively symbol of the derived objects shall follow the pattern defined in [namePattern](#page-42-0) or [blueprintValue](#page-41-3) of the blueprint according to

<span id="page-34-6"></span>**[constr\_2570] No Blueprints in system descriptions** dThere shall be no blueprints in system descriptions. In consequence of this blueprint elements shall be referenced

<<Standard>> y

(2)

(2)

<<derived>> obj2

<<Blueprint>> bp2

only from blueprints and [AtpBlueprintMapping](#page-160-1)s. Due to atpUriDef, the references from [AtpBlueprintMapping](#page-160-1) do not need to be resolved in system descrip-

<span id="page-35-0"></span>**[constr\_2571] Outgoing references from Blueprints** dNote that outgoing references from Blueprints are basically not limited. Practically, references to objects living in a

Reason for [\[constr\\_2571\]](#page-35-0) is the fact that these examples then also shall exist in the target system description but not as example. In such a case the example would take

Figure [4.6](#page-35-1) illustrates a scenario with standardized objects, blueprints and project re-

(3)

(3)

**Figure 4.6: Relations between Blueprints, "Derived Objects" and "Standardized Objects"**

<span id="page-35-2"></span>**[TPS\_STDT\_00051] Handling references when deriving objects from blueprints** d

• Blueprints may reference standardized objects. These references also exist in

• Blueprints may reference other blueprints (3). These references need to be replaced in order to meet [\[constr\\_2546\]](#page-36-1). Therefore a reference from a derived

36 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

This diagram in particular illustrates how references in blueprints shall be handled:

<<derived from> <<derived from>

 )

forbidden

(

(4) obj\_x

package of category EXAMPLE should not occur.c*()*

<<Blueprint>> bp1

<span id="page-35-1"></span>obj\_x

(4)

the derived objects (1), (2).

object to a blueprint is not allowed.

tions.c*()*

the role of a blueprint.

<<Standard>> x

(1)

<<derived>> obj1

lated objects.

(1)

• Blueprints may contain references to arbitrary objects (4). According to [\[TPS\\_STDT\\_00041\]](#page-30-1) it is allowed that these objects even do not exist. Nevertheless to meet [\[constr\\_2554\]](#page-34-1) such references shall be copied to the derived objects

and the referenced objects shall exist in the target system description.

<span id="page-36-4"></span>**[TPS\_STDT\_00034] Integrity of Blueprints** dThe integrity of blueprints can be established by applying references to blueprints of related objects. For example, a blueprint of a [BswModuleDescription](#page-167-0) may refer to a blueprint of [BswModuleEntry](#page-170-0).c*[\(RS\\_-](#page-133-3)*

<span id="page-36-1"></span>**[constr\_2546] References in derived model elements** dModel elements derived from

Note: A blueprint may refer to another blueprint. When deriving objects such a reference shall be replaced such that the new reference target is an object derived from the

<span id="page-36-2"></span>**[TPS\_STDT\_00065] Nested Blueprint Can be Used as Blueprint of its own** dIf specialization of [AtpBlueprint](#page-160-0) aggregates specialization of [AtpBlueprint](#page-160-0), then the such aggregated specialization of [AtpBlueprint](#page-160-0) acts as a blueprint on its own and can be derived beyond the context of objects derived from the aggregating specialization of [AtpBlueprint](#page-160-0). This definition allows to create blueprints which are not

In other words, If a blueprint contains blueprints, the "inner" blueprints can be derived independent from derived objects of the "outer" blueprint.c*[\(RS\\_STDT\\_00001,](#page-132-4) [RS\\_-](#page-133-4)*

<span id="page-36-3"></span>**[TPS\_STDT\_00047] Ignore Blueprint Attributes in Non Blueprints** dAUTOSAR Tools which do not process blueprints such as RTE-generator shall ignore [Identi](#page-41-2)[fier](#page-41-2).[namePattern](#page-42-0) resp. [CIdentifier](#page-42-1).[namePattern](#page-42-2) and [blueprintValue](#page-41-3).

The attributes [Identifier](#page-41-2).[namePattern](#page-42-0) resp. [CIdentifier](#page-42-1).[namePattern](#page-42-2) and [blueprintValue](#page-41-3) should be removed when deriving objects from blueprints.c*[\(RS\\_-](#page-132-12)*

<span id="page-36-0"></span>**[TPS\_STDT\_00048] Express Decisions when Deriving Objects** dApplying [VariationPoint](#page-38-0) is a suitable way to express intended decisions to be made when deriving objects from blueprints. In this case the value of the UML tag vh.latestBindingTime is blueprintDerivationTime and [VariationPoint](#page-38-0)[.](#page-38-1) [blueprintCondition](#page-38-1), [VariationPoint](#page-38-0).[formalBlueprintGenerator](#page-38-2) respectively [AttributeValueVariationPoint](#page-40-0).[blueprintValue](#page-41-3) shall be used to express the intended derivation.c*[\(RS\\_STDT\\_00008,](#page-132-2) [RS\\_STDT\\_00018,](#page-133-5) [RS\\_STDT\\_-](#page-133-6)*

37 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*[STDT\\_00003,](#page-132-12) [RS\\_STDT\\_00004,](#page-132-13) [RS\\_STDT\\_00006,](#page-132-9) [RS\\_STDT\\_00007\)](#page-132-10)*

blueprints shall never refer to model elements that are blueprints.c*()*

c*[\(RS\\_STDT\\_00013,](#page-132-11) [RS\\_STDT\\_00017\)](#page-132-7)*

corresponding reference target in the blueprint.

See chapter [4.2.8](#page-51-0) for an use case of [\[TPS\\_STDT\\_00065\]](#page-36-2).

specializations of [ARElement](#page-155-1).

*[STDT\\_00027\)](#page-133-3)*

*[STDT\\_00033\)](#page-133-4)*

*[00019\)](#page-133-6)*

> «enumeration» BindingTimeEnum systemDesignTime codeGenerationTime preCompileTime linkTime

«enumeration» AdditionalBindingTimeEnum blueprintDerivationTime

MultiLanguageOverviewParagraph

Sdg

<span id="page-37-0"></span>**[TPS\_STDT\_00028] Resolving [VariationPoint](#page-38-0) in Blueprints** dIf a [Variation-](#page-38-0)[Point](#page-38-0) has only [blueprintValue](#page-41-3) respectively [blueprintCondition](#page-38-1), [formal-](#page-38-2)[BlueprintGenerator](#page-38-2) but not [swSyscond](#page-38-3) nor [postBuildVariantCondition](#page-38-4) it shall be resolved when deriving elements.c*[\(RS\\_STDT\\_00014,](#page-132-5) [RS\\_STDT\\_00015,](#page-132-14)*

• Even if [BindingTimeEnum](#page-161-1) does not contain the value blueprintDerivationTime, there are still [VariationPoint](#page-38-0)s which shall be bound on blueprint derivation. This is specified as blueprintDerivationTime in the UML tag

• See [constr\_2557]: System configurations shall not contain [VariationPoint](#page-38-0)s

• [constr\_2558]: If vh.latestBindingTime is blueprintDerivationTime then there shall only be [blueprintCondition](#page-38-1), [formalBlueprintGener-](#page-38-2)

• See [constr\_2559]: [VariationPoint](#page-38-0)s shall not be nested. In particular this means that there shall not exist a [VariationPoint](#page-38-0) within the [Documenta-](#page-180-0)

> ARElement AtpDefinition

+desc 0..1

> +sdg 0..1

postBuild

+ gid: NameToken

PostBuildVariantCriterion

SwSystemconstDependentFormula «atpMixedString» BlueprintFormula

**Figure 4.7: Variation Point**

38 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

PostBuildVariantCondition

«atpVariation» + value: Integer

+postBuildVariantCondition 0..\*

+matchingCriterion 1

- 

[tionBlock](#page-180-0) in the role [blueprintCondition](#page-38-1) in a [VariationPoint](#page-38-0).

• See [constr\_2567]: Attribute Value Blueprints should contain undefined.

Please refer to Generic Structure Template [\[6\]](#page-8-5) for the following aspects:

vh.latestBindingTime at the variation point in the meta-model.

with vh.latestBindingTime set to blueprintDerivationTime.

*[RS\\_STDT\\_00019,](#page-133-6) [RS\\_STDT\\_00020\)](#page-133-7)*

See chapter [4.2](#page-48-0) for such elements.

[ator](#page-38-2) respectively [blueprintValue](#page-41-3).

«atpIdentityContributor» + shortLabel: Identifier [0..1]

+swSyscond 0..1

SwSystemconstDependentFormula ConditionByFormula + bindingTime: BindingTimeEnum

> «atpMixed» DocumentationBlock

> > +introduction 0..1

BlueprintGenerator + expression: VerbatimString [0..1]

+blueprintCondition 0..1

+formalBlueprintGenerator 0..1

VariationPoint

variation point shall be resolved when deriving objects

variation point shall be resolved when deriving objects

Note that variationPoints are not allowed within a formal

shall be fulfilled in order to (postbuild) bind the variation

variation point. These data can be used by external software systems to attach application specific data. For example, a variant management system might add an

support the RTE generator. It is necessary for supporting splitable aggregations and if binding time is later than codeGenerationTime, as well as some RTE conditions. It needs to be unique with in the enclosing Identifiables with

Point. Note that the multiplicity is 0..1 in order to support

Note that variationPoints are not allowed within a

*Class* **VariationPoint**

*Base ARObject*

desc MultiLanguageOverview Paragraph

> PostBuildVariant Condition

<span id="page-38-1"></span>blueprint Condition

<span id="page-38-2"></span>formalBlueprint Generator

<span id="page-38-4"></span>postBuildVariant Condition

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

*Attribute Type Mult. Kind Note*

Criterion is fulfilled.

*Note* This meta-class represents the ability to express a "structural variation point". The container of the

<span id="page-38-0"></span>variation point is part of the selected variant if swSyscond evaluates to true and each postBuildVariant

[DocumentationBlock](#page-180-0) 0..1 aggr This represents a description that documents how the

from the blueprint.

blueprintCondition.

variation point.

BlueprintGenerator.

atp.Status=draft xml.sequenceOffset=30

BlueprintGenerator 0..1 aggr This represents a description that documents how the

**Tags:**

point.

sdg Sdg 0..1 aggr An optional special data group is attached to every

<span id="page-38-5"></span>shortLabel [Identifier](#page-41-2) 0..1 attr This provides a name to the particular variation point to

<span id="page-38-3"></span>swSyscond ConditionByFormula 0..1 aggr This condition acts as Binding Function for the Variation

**Table 4.2: VariationPoint**

<span id="page-38-6"></span>**[TPS\_STDT\_00030] Blueprint of [VariationPoint](#page-38-0)** dA blueprint may contain [Vari](#page-38-0)[ationPoint](#page-38-0) with vh.latestBindingTime set to blueprintDerivationTime. These are considered as kind of blueprint of variation points which shall be handled when deriving objects. The following options apply for the container of the [Varia-](#page-38-0)

39 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[tionPoint](#page-38-0) according to chosen approach for blueprint derivation:

1. If [blueprintCondition](#page-38-1) is specified: resolved manually

**Tags:** xml.sequenceOffset=28

0..1 aggr This allows to describe shortly the purpose of the

**Tags:** xml.sequenceOffset=20

from the blueprint by using ARMQL.

\* aggr This is the set of post build variant conditions which all

identifier, an URL or a specific classifier.

**Stereotypes:** atpIdentityContributor **Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=50

the same ShortName.

pure postBuild variants. **Tags:** xml.sequenceOffset=30

2. If [formalBlueprintGenerator](#page-38-2) is specified: resolved by a module generator. The resolver approach is formalized using ARMQL. Note that in this case it is

After resolving the [VariationPoint](#page-38-0) by one of these conditions the remaining varia-

<span id="page-39-1"></span>**[TPS\_STDT\_00044] Transferring [VariationPoint](#page-38-0)** dUnless specified explicitly otherwise, [VariationPoint](#page-38-0)s with vh.latestBindingTime **not** set to BlueprintDerivationTime should be transferred to the derived objects (see also [\[TPS\\_STDT\\_00087\]](#page-34-2)). Thereby the [shortLabel](#page-38-5) of the [VariationPoint](#page-38-0) may be adapted according to the specification in the [blueprintCondition](#page-38-1) and [formal-](#page-38-2)

<span id="page-39-4"></span>**[constr\_2556] No Blueprint Motivated [VariationPoint](#page-38-0)s in AUTOSAR Descriptions** dAUTOSAR descriptions which are not blueprints shall not have [blueprint-](#page-38-1)

<span id="page-39-3"></span>**[constr\_2569] Purely Blueprint Motivated [VariationPoint](#page-38-0)s** d[Variation-](#page-38-0)[Point](#page-38-0)s with vh.latestBindingTime set to blueprintDerivationTime shall have only [blueprintCondition](#page-38-1) or [formalBlueprintGenerator](#page-38-2) respectively

<span id="page-39-2"></span>**[TPS\_STDT\_00045] Transferring Objects in General** dObjects resp. references without [VariationPoint](#page-38-0) shall be transferred to the derived objects. Thereby the [namePattern](#page-42-0)s and the [blueprintValue](#page-41-3)s of the referenced Blueprints also apply

For more details about [VariationPoint](#page-38-0) refer to [\[6\]](#page-8-5), as all constraints are summa-

<span id="page-39-0"></span>**[TPS\_STDT\_00046] Configuration dependent properties** dSome data types specify configuration-dependent properties like limits, base types etc. This is supported by an additional attribute [blueprintValue](#page-41-3) in the [AttributeValueVariationPoint](#page-40-0).c

40 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

also likely that multiple objects are created by the module generator.

tion is converted to a subsequent [VariationPoint](#page-38-0).c*[\(RS\\_STDT\\_00020\)](#page-133-7)*

[Condition](#page-38-1), [formalBlueprintGenerator](#page-38-2) nor [blueprintValue](#page-41-3).c*()*

for rewriting the shortName path in the reference.c*[\(RS\\_STDT\\_00020\)](#page-133-7)*

NvM\_BlockIdType Range: 0..2\^(16- NvMDatasetSelectionBits)-1

[BlueprintGenerator](#page-38-2).c*[\(RS\\_STDT\\_00020\)](#page-133-7)*

[blueprintValue](#page-41-3).c*()*

rized there.

*[\(RS\\_STDT\\_00020\)](#page-133-7)*

An example for [\[TPS\\_STDT\\_00046\]](#page-39-0) is:

Dem\_RatioIdType Type: uint8, uint16

AtpDefinition

SwSystemconst

ConditionByFormula + bindingTime: BindingTimeEnum

SwSystemconstDependentFormula ARElement

0..1

+syscString 0..1

+sysc

FloatValueVariationPoint

+ base: Identifier [0..1] + enumTable: Ref [0..1]

{subsets atpStringReference}

{subsets atpReference}

AttributeValueVariationPoint AbstractEnumerationValueVariationPoint

BooleanValueVariationPoint

AbstractNumericalVariationPoint

<span id="page-40-0"></span>LimitValueVariationPoint + intervalType: IntervalTypeEnum [0..1]

NumericalValueVariationPoint

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling::AttributeValueVariationPoints *Note* This class represents the ability to derive the value of the Attribute from a system constant (by Sw

SystemconstDependentFormula). It also provides a bindingTime.

**Figure 4.8: Attribute Value Variation Point**

*Subclasses AbstractEnumerationValueVariationPoint*, *AbstractNumericalVariationPoint*, BooleanValueVariationPoint,

5

41 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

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

*Aggregated by* VariationPointProxy.valueAccess

ValueVariationPoint, UnlimitedIntegerValueVariationPoint

If this attribute is missing, the attribute is not a variation point. In particular this means that It needs to be a single value according to the type specified in the pure model. It

value shall be defined when deriving objects from the

Attribute value variation points with variant management systems. The usage is subject of agreement between the

intended to allow RTE support for CompileTime Variation

4

<span id="page-41-5"></span>bindingTime [BindingTimeEnum](#page-161-1) 0..1 attr This is the binding time in which the attribute value needs

<span id="page-41-3"></span>blueprintValue String 0..1 attr This represents a description that documents how the

sd String 0..1 attr This special data is provided to allow synchronization of

shortLabel PrimitiveIdentifier 0..1 attr This allows to identify the variation point. It is also

**Table 4.3: AttributeValueVariationPoint**

<span id="page-41-0"></span>**4.1.4 Applicable patterns to define attributes when deriving objects from**

<span id="page-41-4"></span>**[TPS\_STDT\_00003] Applying [namePattern](#page-42-0)** dWhen deriving an element from a blueprint it is often the case that a particular pattern shall be used to determine the [shortName](#page-201-0) respectively the symbol of the object. This use case is supported by the attribute [namePattern](#page-42-0) in [Identifier](#page-41-2) resp. [CIdentifier](#page-42-1).c*[\(RS\\_STDT\\_00004,](#page-132-13)*

*Note* An Identifier is a string with a number of constraints on its appearance, satisfying the requirements typical

5

42 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*[RS\\_STDT\\_00008,](#page-132-2) [RS\\_STDT\\_00019,](#page-133-6) [RS\\_STDT\\_00021\)](#page-133-8)*

xml.xsd.customType=IDENTIFIER xml.xsd.maxLength=128

*Attribute Type Mult. Kind Note*

xml.xsd.pattern=[a-zA-Z][a-zA-Z0-9\_]\*

<span id="page-41-2"></span>programming languages define for their Identifiers.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

This datatype represents a string, that can be used as a c-Identifier. It shall start with a letter, may consist of letters, digits and underscores.

to be bound.

blueprint.

points.

is an error if it is still a formula. **Tags:** xml.attribute=true

**Tags:** xml.attribute=true

**Tags:** xml.attribute=true

involved parties. **Tags:** xml.attribute=true

*Class* <<atpMixedString>> *AttributeValueVariationPoint* (abstract)

*Attribute Type Mult. Kind Note*

**blueprints**

<span id="page-41-1"></span>**4.1.5 Name Patterns**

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

blueprint. **Tags:**

atp.Status=draft xml.attribute=true

is part of a blueprint.

**Tags:** xml.attribute=true

blueprintValue String 0..1 attr This represents a description that documents how the

<span id="page-42-0"></span>namePattern String 0..1 attr This attribute represents a pattern which shall be used to

**Table 4.4: Identifier**

blueprintValue String 1 attr This represents a description that documents how the

<span id="page-42-2"></span>namePattern String 0..1 attr This attribute represents a pattern which shall be used to

**Table 4.5: CIdentifier**

<span id="page-42-4"></span>**[TPS\_STDT\_00055] General Syntax for Name Patterns** dThe name pattern uses the syntax described in Listing [4.1](#page-42-3) defined according to ANTLR [\[8\]](#page-8-7).c*[\(RS\\_STDT\\_00004\)](#page-132-13)*

: '(' (**fixedName** | **placeholder** | **separator** )+ ')' ('?' | '\*' | '+')? ;

43 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

: (**fixedName** | **placeholder** | **separator**)+ ;

('anyName' | 'anyNamePart' | 'blueprintName' | blueprint. **Tags:**

atp.Status=draft xml.attribute=true

question is part of a blueprint.

**Tags:** xml.attribute=true

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Note* This datatype represents a string, that follows the rules of C-identifiers.

xml.xsd.customType=C-IDENTIFIER xml.xsd.pattern=[a-zA-Z\_][a-zA-Z0-9\_]\*

*Attribute Type Mult. Kind Note*

*Primitive* **Identifier**

*Primitive* **CIdentifier**

<span id="page-42-3"></span>**grammar NamePattern**;

**namePattern**

**subPattern**

**placeholder** : '{'

**options** { **language** = **Ruby**;

**output** = **AST**;}

<span id="page-42-1"></span>**Tags:**

xml.xsd.type=string

'capitalizedCallbackName' |

'keyword' '(' **kwClass** ')' |

'capitalizedMip' | 'codePeriode' | 'componentName' | 'componentTypeName' | 'componentPrototypeName' | 'ecucValue' '(' **ecucName** ')' |

'index' | 'initPolicy' |

'Mip' | 'modeName' | 'nameSpace' | 'portDir' | 'typeId' | **subPattern**

) '}' ;

: **PathSeparator** ;

**ecucName**: ( **anyNamePart** | **pathSeparator**)+;

**anyNamePart** : **MyName** (**separator MyName**)\*;

--> example for a match: R\_EngN\_Max\_Dem\_3

**MyName** : ( 'a'..'z' | ('A'..'Z') | ('0'..'9') | '-' )\*;

**Listing 4.1: Grammar for name pattern**

Example [4.1](#page-43-0) illustrates valid name patterns. Note that {blueprintName} etc. de-

{portDir}\_{blueprintName}\_{keyword(Qualifier)}\_{componentName}\_{index}

44 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

h\_b\_{(a\_{index}\_b\_{componentName}\_{(x\_{ecucValue(hugo)})\*})\*}

**fixedName** : **MyName**;

**kwClass** : **MyName**;

: **Separator** ;

**Separator** : '\_' ;

<span id="page-43-0"></span>notes a placeholder.

{blueprintName}\_{anyName}

{componentName}\_{ecucValue(item1)}

**Example 4.1**

**PathSeparator** : '/' ;

**separator**

**pathSeparator**

The semantics of the placeholder is defined as follows:

[shortName](#page-201-0) pattern to avoid invalid [shortName](#page-201-0)s.

module prefix, but written in upper case.

[fier](#page-41-2)

[Name](#page-201-0).

plied blueprint

ules.c*[\(RS\\_STDT\\_00021\)](#page-133-8)*

<span id="page-44-0"></span>[SwComponentPrototype](#page-209-1).

reference.c*[\(RS\\_STDT\\_00002,](#page-132-8) [RS\\_STDT\\_00010\)](#page-132-15)*

**index** This represents a numerical index applicable for example to arrays.

[nentType](#page-209-0).

**anyName** This represents a string which is valid [shortName](#page-201-0) according to [Identi-](#page-41-2)

**anyNamePart** This represents a string [a-zA-Z0-9\_]\* which is valid part of a [short-](#page-201-0)

**blueprintName** This represents the [shortName](#page-201-0) / shortLabel / symbol of the ap-

**capitalizedCallbackName** This represents the name of the callback function including

**capitalizedMip** This represents the capitalized module implementation prefix according to [SWS\_BSW\_00102]. All characters are converted to uppercase.

**codePeriode** This represents the period time value and unit. Units are: US micro seconds, MS milli-seconds, S second. For example: 100US, 10MS, 1S.

**componentName** This represents the [shortName](#page-201-0) of the BSW module resp.

**componentTypeName** This represents the [shortName](#page-201-0) of the dedicated [SwCompo-](#page-209-0)

**componentPrototypeName** This represents the [shortName](#page-201-0) of the dedicated

**ecucValue [TPS\_STDT\_00040] Influence of ECUC** dThis indicates an influence of

**initPolicy** This represents the initialization policy of variables according to [Section-](#page-206-0)

45 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[InitializationPolicyType](#page-206-0) where the dashes are replaced by underscores, e.g. NO\_INIT, CLEARED, POWER\_ON\_CLEARED, INIT, POWER\_ON\_INIT.

the ECU configuration. This placeholder takes an argument which is intended as a keyword reflecting the kind of influence. More details shall be specified in the [blueprintCondition](#page-38-1) where the argument mentioned before can be taken for

ject. "Related" mainly could be both, aggregating or referencing.

ASW SwComponentType / ASW component prototype related to the derived ob-

<span id="page-44-1"></span>**[TPS\_STDT\_00036] Placeholder for Module / Component** dThe placeholder componentName in particular supports multiple derivation of a [PortProto](#page-59-0)[typeBlueprint](#page-59-0) in the context of different software component types resp. mod-

Hint: The place holder "anyNamePart" shall not be used at the beginning of a

**keyword [TPS\_STDT\_00004] Abbreviated Name** dThis represents the [abbrName](#page-193-2)

**Mip** This represents the module implementation prefix according to [SWS\_BSW\_-

**modeName** This represents the shortName of the mode e.g.

<span id="page-45-2"></span>**[TPS\_STDT\_00006] Applying Expression Pattern** dWhen deriving an element from a blueprint it is often the case that a particular pattern shall be used to determine the value and or the condition of the object. This use case is supported by the attribute

<span id="page-45-3"></span>**[TPS\_STDT\_00010] General Syntax for Expression Patterns** dThe expression pattern uses the syntax of the Formula Language as defined in [TPS\_GST\_00012].c*[\(RS\\_-](#page-133-6)*

46 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**typeId** This represents an indicator based on the type of the object.

<span id="page-45-4"></span>**[TPS\_STDT\_00037] Port Direction** dThe placeholder portDir in particular supports the case that the same blueprint is used for P-Port as well as for an R-Port. The values represented by this placeholder is P for P-Port respectively R for R-

*[RS\\_STDT\\_00042\)](#page-134-5)*

Dcm\_{modeName}ModeEntry

Port.c*[\(RS\\_STDT\\_00021\)](#page-133-8)*

[blueprintValue](#page-41-3).c*[\(RS\\_STDT\\_00019\)](#page-133-6)*

<span id="page-45-0"></span>**4.1.6 Blueprint Formula**

*[STDT\\_00019\)](#page-133-6)*

**portDir** This represents the direction of a port.

00102].

<span id="page-45-1"></span>of a keyword acting as a name part of the short name. The eligible keywords can be classified (using the argument kwClass). This classification shall match with one of the [classification](#page-193-3) of the applied keyword.c*[\(RS\\_STDT\\_00005,](#page-132-16)*

<span id="page-46-0"></span>**[TPS\_STDT\_00092] Return values of the [BlueprintFormula](#page-162-4).[ecuc](#page-162-5) query** d

[EcucReferenceDef](#page-188-0) Ecuc returns the referenced container object qualified by the destination attribute [EcucChoiceReferenceDef](#page-183-1) Ecuc returns the referenced container objects (list) qualified by the destination

If several [EcucContainerValue](#page-184-0)(s) or [EcucParameterValue](#page-188-1)(s) are assigned to the

<span id="page-46-1"></span>**[TPS\_STDT\_00021] Specialization of [BlueprintFormula](#page-162-4)** dThese specialization(s) express the extension of the Formula Language to provide formalized [blueprint-](#page-41-3)

• ecuc: queries to the values described for ECUC-DEFINITION-ELEMENT. Depending on the ECUC-DEFINITION-ELEMENT a value or a string or an object is

• syscString: indicates that the referenced system constant shall be evaluated as

• ->: Reference Operator; a -> b the value of object 'b' as specified in

47 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[EcucUriReferenceDef](#page-189-1) Ecuc returns the referenced container objects (list) qualified by the destinationUri attribute

[EcucContainerDef](#page-183-0) / [EcucParameterDef](#page-187-1) the return value is undefined.

• sysc: queries to the values assigned to SW-SYSTEMCONST

• <VERBATIM>: defines the ability to specify non formula parts

attributes

the result, see [\[TPS\\_STDT\\_00092\]](#page-46-0)

a string according to [TPS\_SWCT\_01431]

[\[TPS\\_STDT\\_00092\]](#page-46-0) which is pointed to by 'a'

Ecuc returns the assigned value of the [EcucTextualParamValue](#page-189-0)

[EcucContainerDef](#page-183-0) Ecuc returns the value of the shortName of the [EcucContainerValue](#page-184-0) [EcucBooleanParamDef](#page-182-1) Ecuc returns the assigned value of the [EcucNumericalParamValue](#page-187-0) [EcucIntegerParamDef](#page-186-0) Ecuc returns the assigned value of the [EcucNumericalParamValue](#page-187-0) [EcucFloatParamDef](#page-185-0) Ecuc returns the assigned value of the [EcucNumericalParamValue](#page-187-0) [EcucEnumerationParamDef](#page-185-1) Ecuc returns the assigned value of the [EcucTextualParamValue](#page-189-0)

Return values Description

[EcucAbstractString-](#page-182-2)

c*[\(RS\\_STDT\\_00040\)](#page-134-4)*

c*[\(RS\\_STDT\\_00019\)](#page-133-6)*

[ParamDef](#page-182-2)

[Value](#page-41-3):

SwSystemconstDependentFormula

EcucDefinitionElement + scope: EcucScopeEnum [0..1]

+ lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

«atpVariation»

**Figure 4.9: Blueprint Formula**

Listing [4.2](#page-47-1) illustrates valid expression patterns. Note that [blueprintValue](#page-41-3) denotes

NvMCommon/NvMApiConfigClass**</ECUC-REF>**== "NVM\_API\_CONFIG\_CLASS\_2")

NvMCommon/NvMApiConfigClass**</ECUC-REF>**== "NVM\_API\_CONFIG\_CLASS\_3")

**<L-5 L=**"EN" **xml:space=**"preserve"**>**only permanent RAM block or explicit

**Listing 4.2: Use of Logical Expression**

In listing [4.3](#page-47-2) the use of the Reference Operator is illustrated. The Reference Operator

(**<ECUC-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Dcm/DcmConfigSet/ DcmDsp/DcmDspData/DcmDspDataInfoRef**</ECUC-REF>**->**<ECUC-REF DEST=**" ECUC-BOOLEAN-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Dcm/DcmConfigSet/DcmDsp/

**Listing 4.3: Use of Reference Operator**

<span id="page-47-3"></span>**[TPS\_STDT\_00025] Deriving VSMD from STMD Uses its own Mechanism** dBasically the Standard Module Definitions (STMD) specified by AUTOSAR according to [\[9\]](#page-8-8) could also be considered as blueprints. On the other hand, the relationship

48 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

(**<ECUC-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Dcm/ DcmConfigSet/DcmDsp/DcmDspData/DcmDspDataUsePort**</ECUC-REF>** ==

DcmDspDataInfo/DcmDspDataFixedLength**</ECUC-REF>** == false)

(**<ECUC-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/NvM/

(**<ECUC-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/NvM/

AtpDefinition Identifiable

«atpMixedString» BlueprintFormula

Paginateable

+verbatim 1 +ecuc 1

MultiLanguageVerbatim + allowBreak: NameToken [0..1] + float: FloatEnum [0..1] + helpEntry: String [0..1] + pgwide: PgwideEnum [0..1]

a placeholder.

**<VERBATIM>**

**</VERBATIM>**

||

<span id="page-47-1"></span>**<FORMAL-BLUEPRINT-CONDITION>**

**</FORMAL-BLUEPRINT-CONDITION>**

is inserted as a XML entity.

<span id="page-47-2"></span>**<FORMAL-BLUEPRINT-CONDITION>**

**</FORMAL-BLUEPRINT-CONDITION>**

synchronization is used**</L-5>**

USE\_DATA\_SYNCH\_CLIENT\_SERVER) &&

<span id="page-47-0"></span>**4.1.7 Ecu Configuration Parameters and Blueprints**

between vendor specific module definitions (VSMD) is a very strict one and was there before the general concept of Blueprints was introduced. Therefore for sake of com-

Nevertheless for company specific applications there is some support for ECU config-

The following sub chapters specify the particular model elements for which blueprints

<span id="page-48-10"></span>**[TPS\_STDT\_00062] Blueprinting Elements of AccessControl** d[AclObjectSet](#page-157-0), [AclOperation](#page-158-0), [AclPermission](#page-158-1), [AclRole](#page-158-2) can be blueprinted.c*[\(RS\\_STDT\\_00032\)](#page-133-10)*

<span id="page-48-8"></span>**[TPS\_STDT\_00011] Blueprinting [AliasNameSet](#page-159-0)** d[AliasNameSet](#page-159-0) can be

<span id="page-48-9"></span>**[TPS\_STDT\_00023] Blueprinting [ApplicationDataType](#page-159-1)** d[Application-](#page-159-1)

<span id="page-48-7"></span>**[TPS\_STDT\_00013] Blueprinting [ARPackage](#page-155-2)** d[ARPackage](#page-155-2) can be blueprinted. Main use case is to support predefined package structures, e.g. those specified in [\[6\]](#page-8-5).c*[\(RS\\_-](#page-132-11)*

<span id="page-48-6"></span>**[TPS\_STDT\_00027] Blueprinting [BswModuleDescription](#page-167-0)** d[BswMod-](#page-167-0)

49 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[uleDescription](#page-167-0) can be blueprinted.c*[\(RS\\_STDT\\_00001,](#page-132-4) [RS\\_STDT\\_00041\)](#page-134-6)*

[DataType](#page-159-1) can be blueprinted.c*[\(RS\\_STDT\\_00028,](#page-133-12) [RS\\_STDT\\_00029\)](#page-133-13)*

patibility this relationship is still maintained using [refinedModuleDef](#page-186-1).

<span id="page-48-0"></span>**4.2 Blueprintables defined in AUTOSAR Meta Model**

See chapter [4.2.13](#page-55-2) resp. chapter [4.2.14](#page-55-3) for more details.

are supported.

<span id="page-48-1"></span>**4.2.1 Blueprinting AccessControl**

<span id="page-48-2"></span>**4.2.2 Blueprinting AliasNameSet**

<span id="page-48-3"></span>**4.2.3 Blueprinting ApplicationDataType**

blueprinted.c*[\(RS\\_STDT\\_00023\)](#page-133-11)*

<span id="page-48-4"></span>**4.2.4 Blueprinting ARPackage**

*[STDT\\_00013,](#page-132-11) [RS\\_STDT\\_00030\)](#page-133-14)*

<span id="page-48-5"></span>**4.2.5 Blueprinting BswModuleDescription**

uration in Standardization Template.c*[\(RS\\_STDT\\_00022,](#page-133-9) [RS\\_STDT\\_00010\)](#page-132-15)*

Blueprints for [BswModuleDescription](#page-167-0) are used in particular to describe dependencies to other modules. Note that in this case all references to other modules and module entries are targeting blueprints of the intended module. These references need to be replaced when deriving objects from the blueprint of [BswModuleDescription](#page-167-0).

A blueprint of [BswModuleDescription](#page-167-0) shall specify the references to the standard-

Nevertheless, it is allowed that derived [BswModuleDescription](#page-167-0) adds further ones

Furthermore, optional elements like callbacks often come in 0..\* multiplicity. In this case, the blueprint should specify one callback reference (to one blueprint BswModuleEntry) and express the open multiplicity in its [namePattern](#page-42-0) respectively in the [VariationPoint](#page-38-0).[blueprintCondition](#page-38-1) or [VariationPoint](#page-38-0).[for-](#page-38-2)

<span id="page-49-1"></span>**Figure 4.10: Multiply derived Objects**

**[constr\_2563] [BswModuleDescription](#page-167-0) blueprints should not have a [BswInter](#page-164-0)[nalBehavior](#page-164-0)** dA [BswModuleDescription](#page-167-0) blueprint should not have a [BswInter](#page-164-0)[nalBehavior](#page-164-0) since this is a matter of implementation and not subject to standardiza-

<span id="page-49-2"></span>**[TPS\_STDT\_00014] Blueprinting [BswModuleEntry](#page-170-0)** d[BswModuleEntry](#page-170-0) can be blueprinted.c*[\(RS\\_STDT\\_00002,](#page-132-8) [RS\\_STDT\\_00018,](#page-133-5) [RS\\_STDT\\_00029,](#page-133-13) [RS\\_STDT\\_-](#page-134-6)*

The meta-class [BswModuleEntry](#page-170-0) and its composites ([SwServiceArg](#page-214-0)) contain optional as well as mandatory elements which are never or only sometimes standardized, e.g. executionContext, swServiceImplPolicy, parts of SwServiceArg.swDataDefProps. Nevertheless Standardization Template does not explicitly

50 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

or blueprint- API elements, in particular

of these references.

• [BswModuleDescription](#page-167-0).[implementedEntry](#page-168-0)

• [BswModuleDescription](#page-167-0).[expectedEntry](#page-168-1)

[malBlueprintGenerator](#page-38-2) as illustrated in Figure [4.10.](#page-49-1)

tion. Exceptions might exist in vendor internal applications.c*()*

<span id="page-49-0"></span>**4.2.6 Blueprinting BswModuleEntry**

*[00041\)](#page-134-6)*

> ARElement AtpBlueprint AtpBlueprintable

+to 0..1

BswModuleEntry

BswEntryRelationship + bswEntryRelationshipType: BswEntryRelationshipEnum [0..1]

+ bswEntryKind: BswEntryKindEnum [0..1] + callType: BswCallType [0..1]

+ isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1] + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

+from 0..1

+ executionContext: BswExecutionContext [0..1] + functionPrototypeEmitter: NameToken [0..1]

+ swServiceImplPolicy: SwServiceImplPolicyEnum [0..1]

specify constraint which attributes shall, may or shall not be defined in the blueprint

<span id="page-50-3"></span>**[TPS\_STDT\_00090] Blueprinting [BswEntryRelationshipSet](#page-50-1)** d[BswEntryRe](#page-50-1)[lationshipSet](#page-50-1) can be blueprinted.c*[\(RS\\_STDT\\_00002,](#page-132-8) [RS\\_STDT\\_00018,](#page-133-5) [RS\\_-](#page-133-13)*

<span id="page-50-4"></span>**[TPS\_STDT\_00091] Blueprinting [BswEntryRelationshipSet](#page-50-1)** dThe [BswEn](#page-50-1)[tryRelationshipSet](#page-50-1) describes a collection of [BswEntryRelationship](#page-51-2)s. A [BswEntryRelationship](#page-51-2) describes a relationship between two [BswModuleEntry](#page-170-0)s and the type of relationship. This is typically used to express that a concrete [BswModuleEntry](#page-170-0) is derived from an abstract [BswModuleEntry](#page-170-0). In this case the [bswEntryRelationshipType](#page-51-3) is set to [derivedFrom](#page-51-4), the [BswEntryRelation](#page-51-2)[ship](#page-51-2).[from](#page-51-5) references the abstract [BswModuleEntry](#page-170-0) and the [BswEntryRela](#page-51-2)[tionship](#page-51-2).[to](#page-51-6) references the concrete [BswModuleEntry](#page-170-0).c*[\(RS\\_STDT\\_00002,](#page-132-8) [RS\\_-](#page-133-5)*

(see also [\[TPS\\_STDT\\_00049\]](#page-52-1)).

*[STDT\\_00029,](#page-133-13) [RS\\_STDT\\_00041\)](#page-134-6)*

*[STDT\\_00018,](#page-133-5) [RS\\_STDT\\_00041\)](#page-134-6)*

*Class* **BswEntryRelationshipSet**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

bswEntry Relationship

ARElement AtpBlueprint AtpBlueprintable BswEntryRelationshipSet

> «enumeration» BswEntryKindEnum

**Tags:** atp.recommendedPackage=BswEntryRelationshipSets

«enumeration» BswEntryRelationshipEnum derivedFrom

+bswEntryRelationship

0..\*

<span id="page-50-1"></span>**Figure 4.11: BswEntryRelationshipSet**

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

<span id="page-50-2"></span>[BswEntryRelationship](#page-51-2) \* aggr Relationship between two BswModuleEntrys.

**Table 4.6: BswEntryRelationshipSet**

51 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

 abstract concrete

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces *Note* Describes a set of relationships between two BswModuleEntrys.

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

<span id="page-50-0"></span>**4.2.7 Blueprinting BswEntryRelationshipSet**

*Class* **BswEntryRelationship**

[Enum](#page-51-7)

*Enumeration* **BswEntryRelationshipEnum**

<span id="page-51-0"></span>**4.2.8 Blueprinting BuildActionManifest**

[dActionManifest](#page-172-0).c*[\(RS\\_STDT\\_00033\)](#page-133-4)*

<span id="page-51-1"></span>**4.2.9 Blueprinting CompuMethod**

blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-133-13)*

elements.

ingly.

*Literal Description*

*Base ARObject*

<span id="page-51-3"></span>bswEntry Relationship Type

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces *Note* Define the type of relationship between two BswModuleEntrys.

**Tags:** atp.EnumerationLiteralIndex=0

<span id="page-51-4"></span>"abstract" BswModuleEntry referenced as "from".

*Aggregated by* [BswEntryRelationship.](#page-51-2)[bswEntryRelationshipType](#page-51-3)

*Aggregated by* [BswEntryRelationshipSet](#page-50-1)[.bswEntryRelationship](#page-50-2) *Attribute Type Mult. Kind Note*

[BswEntryRelationship](#page-51-7)

*Note* Describes a relationship between two BswModuleEntrys and the type of relationship.

<span id="page-51-5"></span>from [BswModuleEntry](#page-170-0) 0..1 ref Type of relationship that refers to the abstract BswModule

<span id="page-51-7"></span>**Table 4.7: BswEntryRelationship**

<span id="page-51-6"></span>to [BswModuleEntry](#page-170-0) 0..1 ref Type of relationship that refers to the concrete Bsw

derivedFrom Describes that the BswModuleEntry referenced as "to" needs to have the same signature as the

**Table 4.8: BswEntryRelationshipEnum**

<span id="page-51-9"></span>**[TPS\_STDT\_00063] Blueprinting [BuildActionManifest](#page-172-0)** d[BuildActionMani](#page-172-0)[fest](#page-172-0) can be blueprinted. [\[TPS\\_STDT\\_00065\]](#page-36-2) applies such that blueprints of [Buil](#page-171-0)[dAction](#page-171-0) and [BuildActionEnvironment](#page-172-1)s are aggregated in a blueprint of [Buil-](#page-172-0)

<span id="page-51-8"></span>**[TPS\_STDT\_00015] Blueprinting [CompuMethod](#page-175-0)** d[CompuMethod](#page-175-0) can be

Sometimes it is required to extend a standardized enumeration with vendor specific

For example [SWS\_RamTst\_00192] states: If vendor specific algorithms were defined the enumeration fields of RamTst\_AlgorithmType should be extended accord-

52 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-51-2"></span>0..1 attr Denotes the type of the relationship.

ModuleEntry

**Tags:** xml.sequenceOffset=5

Entry. Please notice that in this case the bswEntry RelationshipType shall be set to drivedFrom.

> CompuScale + a2lDisplayText: String [0..1] + mask: PositiveUnlimitedInteger

CompuScales

«atpVariation,atpSplitable» +compuScale 0..\* {ordered}

+ shortLabel: Identifier [0..1] + symbol: CIdentifier [0..1] «atpVariation» + lowerLimit: Limit [0..1] + upperLimit: Limit [0..1]

[0..1]

Compu CompuContent

«atpSplitable» +compuContent 0..1

> -

 

!#\$!!

<span id="page-52-1"></span>**[TPS\_STDT\_00049] Blueprinting Enumerators** dExtensions of enumerator values shall be expressed in the blueprint of the related [CompuMethod](#page-175-0) by the [Variation-](#page-38-0)

0..1

0..1

**Figure 4.12: A [CompuMethod](#page-175-0) and its attributes define data semantics**

<span id="page-52-2"></span>**[TPS\_STDT\_00071] Blueprinting [ConsistencyNeeds](#page-177-0)** d[ConsistencyNeeds](#page-177-0) can be blueprinted. But as it is not derived from [ARElement](#page-155-1), all such blueprints are aggregated by [ConsistencyNeedsBlueprintSet](#page-178-0). This allows to apply

ConsistencyNeedsBlueprintSet

«atpVariation,atpSplitable»

+consistencyNeeds 0..\*

ConsistencyNeeds

**Figure 4.13: Blueprinting [ConsistencyNeeds](#page-177-0)**

53 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

ARElement

--- 

-

 -

ARElement

AtpBlueprint AtpBlueprintable Identifiable

 !"-

%&'(\$&

PhysicalDimension + currentExp: Numerical [0..1] + lengthExp: Numerical [0..1] + luminousIntensityExp: Numerical

+ massExp: Numerical [0..1] + molarAmountExp: Numerical [0..1] + temperatureExp: Numerical [0..1] + timeExp: Numerical [0..1]

[0..1]

[Point](#page-38-0) at [CompuScale](#page-176-0).c*[\(RS\\_STDT\\_00002,](#page-132-8) [RS\\_STDT\\_00029\)](#page-133-13)*

«atpSplitable» +compuPhysToInternal

«atpSplitable» +compuInternalToPhys

ARElement AtpBlueprint AtpBlueprintable

+physicalDimension

0..1

CompuMethod + displayFormat: DisplayFormatString [0..1]

ARElement

<span id="page-52-0"></span>**4.2.10 Blueprinting ConsistencyNeeds**

[\[TPS\\_STDT\\_00072\]](#page-30-2).c*[\(RS\\_STDT\\_00034\)](#page-133-15)*

Unit + factorSiToUnit: Float [0..1] + offsetSiToUnit: Float [0..1]

+unit 0..1

> AtpBlueprint AtpBlueprintable Identifiable

AtpStructureElement Identifiable

«atpVariation,atpSplitable» +dpgDoesNotRequireCoherency 0..\*

AutosarDataPrototype

+nvData 0..\*

DataInterface NvDataInterface

DataPrototypeGroup

VariableDataPrototype

+implicitDataAccess 0..\*

«instanceRef,atpVariation,atpSplitable»

DataInterface SenderReceiverInterface

«atpVariation,atpSplitable»

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

«atpVariation,atpSplitable»

+consistencyNeeds 0..\*

--- 

 -

«instanceRef,atpVariation,atpSplitable» +runnableEntityGroup 0..\*

information.c*[\(RS\\_STDT\\_00034\)](#page-133-15)*

**[sistencyNeeds](#page-177-0)** d

[ConsistencyNeeds](#page-177-0).c*[\(RS\\_STDT\\_00034\)](#page-133-15)*

ports of the software component.

ports of the software component.

--- 

-

-

 -

 -

«atpVariation,atpSplitable»

+regRequiresStability 0..\*

 -

RunnableEntityGroup

+regDoesNotRequireStability 0..\*

RunnableEntity + canBeInvokedConcurrently: Boolean [0..1]

+ symbol: CIdentifier [0..1]

consistency is not required for unrelated DataPrototypes.

«instanceRef,atpVariation,atpSplitable» +runnableEntity 0..\*

AtpStructureElement Identifiable

«atpVariation,atpSplitable»

AtpStructureElement ExecutableEntity

**Figure 4.14: [ConsistencyNeeds](#page-177-0)**

<span id="page-53-0"></span>**[TPS\_STDT\_00073] Early definition of ConsistencyNeeds** dGrouping of Data shall be possible before the [RunnableEntity](#page-202-0)s with all the details (data access points) are known. In a top down approach the grouping of DataPrototypes can already be used to design the system in a way that consistency properties are guaranteed and that

Therefore the [DataPrototypeGroup](#page-179-0) in a [ConsistencyNeeds](#page-177-0) (Blueprint) can reference [VariableDataPrototype](#page-222-0)s of [PortInterface](#page-199-0)s without any further context

<span id="page-53-1"></span>**[TPS\_STDT\_00074] Categorization of Blueprints of [ConsistencyNeeds](#page-177-0)** dSince a [ConsistencyNeeds](#page-177-0)(Blueprint) can be designed before the software component is known in all details it is required to denote the purpose of the [DataPrototypeGroup](#page-179-0) and the [RunnableEntityGroup](#page-205-0) of a [ConsistencyNeeds](#page-177-0)(Blueprint). Therefore a set of [category](#page-191-1) values is predefined which supports the "abstract" blueprinting of

<span id="page-53-2"></span>**[TPS\_STDT\_00075] Categories for [DataPrototypeGroup](#page-179-0) in a Blueprint of [Con-](#page-177-0)**

**ALL\_PROVIDE\_DATA\_OF\_COMPONENT** [DataPrototypeGroup](#page-179-0) of the [Consisten-](#page-177-0)

**ALL\_REQUIRE\_DATA\_OF\_COMPONENT** [DataPrototypeGroup](#page-179-0) of the [Consisten-](#page-177-0)

54 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[cyNeeds](#page-177-0) shall contain all [VariableDataPrototype](#page-222-0)s instantiated in provide

[cyNeeds](#page-177-0) shall contain all [VariableDataPrototype](#page-222-0)s instantiated in require

ConsistencyNeeds

+dataPrototypeGroup 0..\*

+dpgRequiresCoherency 0..\*

«instanceRef,atpVariation,atpSplitable»

+dataElement 0..\*

**ALL\_PROVIDE\_AND\_REQUIRE\_DATA\_OF\_COMPONENT** [DataPrototypeGroup](#page-179-0)

instantiated in provide and require ports of the software component.

cess to it.

cess to it.

quirements

c*[\(RS\\_STDT\\_00034\)](#page-133-15)*

**[sistencyNeeds](#page-177-0)** d

ments

c*[\(RS\\_STDT\\_00034\)](#page-133-15)*

[DataPrototypeGroup](#page-179-0).

[DataPrototypeGroup](#page-179-0).

a implicit write or read access to it.

of the [ConsistencyNeeds](#page-177-0) shall contain all [VariableDataPrototype](#page-222-0)s

**ALL\_PROVIDE\_DATA\_OF\_RUNNABLE\_GROUP** [DataPrototypeGroup](#page-179-0) of the [Con](#page-177-0)[sistencyNeeds](#page-177-0) shall contain all [VariableDataPrototype](#page-222-0)s where any [RunnableEntity](#page-202-0) in the attached RunnableEntityGroup has a implicit write ac-

**ALL\_REQUIRE\_DATA\_OF\_RUNNABLE\_GROUP** [DataPrototypeGroup](#page-179-0) of the [Con](#page-177-0)[sistencyNeeds](#page-177-0) shall contain all [VariableDataPrototype](#page-222-0)s where any [RunnableEntity](#page-202-0) in the attached RunnableEntityGroup has a implicit read ac-

**ALL\_PROVIDE\_AND\_REQUIRE\_PORTS\_OF\_RUNNABLE\_GROUP** [DataPrototype-](#page-179-0)

**EXPLICIT\_DATA\_PROTOTYPE\_GROUP** [DataPrototypeGroup](#page-179-0) of the [Consisten-](#page-177-0)

<span id="page-54-0"></span>**[TPS\_STDT\_00076] Categories for [RunnableEntityGroup](#page-205-0) in a Blueprint of [Con-](#page-177-0)**

**ALL\_RUNNABLES\_OF\_COMPONENT** [RunnableEntityGroup](#page-205-0) of the [Consisten](#page-177-0)[cyNeeds](#page-177-0) shall contain all [RunnableEntity](#page-202-0)s of the software component.

**ALL\_RUNNABLES\_READING\_FROM\_DATA\_PROTOTYPE\_GROUP** [RunnableEntity-](#page-205-0)

**ALL\_RUNNABLES\_WRITING\_TO\_OR\_READING\_FROM\_DATA\_PROTOTYPE\_GROUP**

**EXPLICIT\_RUNNABLE\_ENTITY\_GROUP** [RunnableEntityGroup](#page-205-0) of the [Consis-](#page-177-0)

55 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[type](#page-222-0)s in the attached [DataPrototypeGroup](#page-179-0).

[Group](#page-205-0) of the [ConsistencyNeeds](#page-177-0) shall contain all [RunnableEntity](#page-202-0)s with a implicit write access to any of the [VariableDataPrototype](#page-222-0)s in the attached

[Group](#page-205-0) of the [ConsistencyNeeds](#page-177-0) shall contain all [RunnableEntity](#page-202-0)s with a implicit read access to any of the [VariableDataPrototype](#page-222-0)s in the attached

RunnableEntityGroup of the ConsistencyNeed shall contain all [RunnableEn](#page-202-0)[tity](#page-202-0)s with a implicit write or read access to any of the [VariableDataProto-](#page-222-0)

[tencyNeeds](#page-177-0) shall contain [RunnableEntity](#page-202-0)s according functional require-

**ALL\_RUNNABLES\_WRITING\_TO\_DATA\_PROTOTYP\_GROUP** [RunnableEntity-](#page-205-0)

[Group](#page-179-0) of the [ConsistencyNeeds](#page-177-0) shall contain all [VariableDataProto](#page-222-0)[type](#page-222-0)s where any [RunnableEntity](#page-202-0) in the attached RunnableEntityGroup has

[cyNeeds](#page-177-0) shall contain [VariableDataPrototype](#page-222-0)s according functional re-

<span id="page-55-0"></span>**4.2.11 Blueprinting DataConstr**

<span id="page-55-1"></span>**4.2.12 Blueprinting DataTypeMappingSet**

<span id="page-55-2"></span>**4.2.13 Blueprinting EcucDefinitionCollection**

Usecase for blueprints of [FlatMap](#page-189-2) is given in [\[10\]](#page-8-9).

<span id="page-55-5"></span>**4.2.16 Blueprinting ImplementationDataType**

[tionDataType](#page-192-0) can be blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-133-13)*

[tionCollection](#page-184-1) can be blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-133-13)*

can be blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-133-13)*

<span id="page-55-3"></span>**4.2.14 Blueprinting EcucModuleDef**

blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-133-13)*

<span id="page-55-4"></span>**4.2.15 Blueprinting FlatMap**

<span id="page-55-6"></span>**4.2.17 Blueprinting KeywordSet**

The following derivation rules apply:

*[STDT\\_00029\)](#page-133-13)*

*[\(RS\\_STDT\\_00029\)](#page-133-13)*

<span id="page-55-7"></span>**[TPS\_STDT\_00016] Blueprinting [DataConstr](#page-178-1)** d[DataConstr](#page-178-1) can be blueprinted.c

<span id="page-55-8"></span>**[TPS\_STDT\_00017] Blueprinting [DataTypeMappingSet](#page-179-1)** d[DataTypeMappingSet](#page-179-1)

<span id="page-55-9"></span>**[TPS\_STDT\_00018] Blueprinting [EcucDefinitionCollection](#page-184-1)** d[EcucDefini-](#page-184-1)

<span id="page-55-10"></span>**[TPS\_STDT\_00019] Blueprinting [EcucModuleDef](#page-186-2)** d[EcucModuleDef](#page-186-2) can be

<span id="page-55-12"></span>**[TPS\_STDT\_00035] Blueprinting [FlatMap](#page-189-2)** d[FlatMap](#page-189-2) can be blueprinted.c*[\(RS\\_-](#page-133-13)*

<span id="page-55-11"></span>**[TPS\_STDT\_00020] Blueprinting [ImplementationDataType](#page-192-0)** d[Implementa-](#page-192-0)

<span id="page-55-13"></span>**[TPS\_STDT\_00077] Blueprinting [KeywordSet](#page-193-4)** d[KeywordSet](#page-193-4) can be blueprinted.

56 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

• No keywords may be removed from or added to the [KeywordSet](#page-193-4)

Note that this is intended for company internal use. Please refer to chapter [4.1.7.](#page-47-0)

• The [shortName](#page-201-0) of [Keyword](#page-193-1) shall not be changed or extended

• The [abbrName](#page-193-2) shall not be changed or extended(AbbrName)

provide additional [classification](#page-193-3).

<span id="page-56-1"></span>**4.2.19 Blueprinting ModeDeclarationGroup**

<span id="page-56-2"></span>**4.2.20 Blueprinting PortPrototype**

*[00003\)](#page-132-12)*

[tionGroup](#page-196-2) can be blueprinted.c*[\(RS\\_STDT\\_00024\)](#page-133-17)*

on its own but is always owned by a [SwComponentType](#page-209-0).

overcome by the usage of a [PortPrototypeBlueprint](#page-59-0).

For the mapping of [PortPrototypeBlueprint](#page-59-0)s see figure [4.3.](#page-30-0)

c*[\(RS\\_STDT\\_00035\)](#page-133-16)*

• [\[TPS\\_STDT\\_00085\]](#page-34-3) applies except that [longName](#page-196-0) of [Keyword](#page-193-1) shall not be

• The [classification](#page-193-3) of a [Keyword](#page-193-1) shall not be changed but it is allowed to

changed, but it is allowed to add representations in further languages.

<span id="page-56-0"></span>**4.2.18 Blueprinting LifeCycleStateDefinitionGroups and LifeCycleStates**

in a blueprint of [LifeCycleStateDefinitionGroup](#page-195-1).c*[\(RS\\_STDT\\_00025\)](#page-133-2)*

<span id="page-56-5"></span>**[TPS\_STDT\_00043] Blueprinting [LifeCycleStateDefinitionGroup](#page-195-1)** d[Life-](#page-195-1)[CycleStateDefinitionGroup](#page-195-1) and [LifeCycleState](#page-195-0) can be blueprinted. [\[TPS\\_STDT\\_00065\]](#page-36-2) applies such that blueprints of [LifeCycleState](#page-195-0) are aggregated

<span id="page-56-4"></span>**[TPS\_STDT\_00031] Blueprinting [ModeDeclarationGroup](#page-196-2)** d[ModeDeclara-](#page-196-2)

One of the major activities of the AUTOSAR initiative is the standardization of application interfaces. That is, in terms of the AUTOSAR meta-model the standardization

Due to the structure of the AUTOSAR meta-model it is not possible to merely express a standardized [PortPrototype](#page-200-0) because for good reasons the latter does not exist

Therefore, in the past the standardization of "application interfaces" involuntarily also involved the creation of [SwComponentType](#page-209-0)s. This unnecessary complexity can be

<span id="page-56-3"></span>**[TPS\_STDT\_00007] Blueprinting [PortPrototype](#page-200-0)** d[PortPrototype](#page-200-0) can be blueprinted by the specific meta class [PortPrototypeBlueprint](#page-59-0).c*[\(RS\\_STDT\\_-](#page-132-12)*

57 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

mainly applies to the definition of [PortPrototype](#page-200-0)s for specific purposes.

is

ARElement AtpBlueprint AtpBlueprintable AtpType

ValueSpecification + shortLabel: Identifier [0..1]

+value 1

PortInterface

PortPrototypeBlueprintInitValue

+ serviceKind: ServiceProviderEnum [0..1]

DataPrototype

AutosarDataPrototype

PPortComSpec

+providedComSpec

+interface 1

+initValue 0..\*

+requiredComSpec

A [PortPrototypeBlueprint](#page-59-0) has the following characteristics:

purpose of conforming to the AUTOSAR meta-model.

needs to be moved to the appropriate ComSpecs.

ence this in the [PortPrototype](#page-200-0).

as required.

internal use.

0..\*

0..\*

RPortComSpec

«atpVariation» + isService: Boolean [0..1]

+dataPrototype 1

**Figure 4.15: Blueprinting Port Prototype**

• It is an [ARElement](#page-155-1) and does therefore not require any element other than an [ARPackage](#page-155-2) as context. It is therefore not necessary to involve "auxiliary" model elements into the definition of a standardized "application interface" for the mere

• It acts as a "blueprint" for the creation of [PortPrototype](#page-200-0)s. That is, probably supported by the used authoring tool, the user picks a specific [PortProto](#page-59-0)[typeBlueprint](#page-59-0) and creates a [PortPrototype](#page-200-0) out of it. The structure of the created [PortPrototype](#page-200-0) is indistinguishable from a [PortPrototype](#page-200-0) created without taking a [PortPrototypeBlueprint](#page-59-0) as a blueprint. An [PortProto](#page-59-0)[typeBlueprint](#page-59-0) can be taken as the blueprint for as many [PortPrototype](#page-200-0)s

• It is possible to define additional attributes that are taken over to the created [PortPrototype](#page-200-0). For example, in some cases the definition of an initial value[2](#page-57-0)

• It has a reference to the corresponding [PortInterface](#page-199-0). If the referenced [PortInterface](#page-199-0) is not a blueprint, it can directly be taken over by the [Port-](#page-200-0)[Prototype](#page-200-0) created out of the [PortPrototypeBlueprint](#page-59-0) such that the new [PortPrototype](#page-200-0) references the [PortInterface](#page-199-0). If the referenced [PortIn](#page-199-0)[terface](#page-199-0) is a blueprint, it is necessary to derive a [PortInterface](#page-199-0) and refer-

<span id="page-57-0"></span><sup>2</sup>AUTOSAR does not standardize init values for application interfaces, but it is supported for vendor

58 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

part of the definition of a standardized "application interface". Therefore, [Port-](#page-59-0)[PrototypeBlueprint](#page-59-0) also supports the definition of an [initValue](#page-59-1), which

ARElement AtpBlueprint AtpStructureElement PortPrototypeBlueprint

• It does not make any assumptions whether the [PortPrototype](#page-200-0) created out of

• It can basically be used for all kinds of [PortInterface](#page-199-0)s, i.e. it is not constrained to e.g. [SenderReceiverInterface](#page-207-2)s although this kind of [PortIn](#page-199-0)[terface](#page-199-0) will most likely get a significant share of the usage of [PortProto-](#page-59-0)

• It can only be used for the standardization of "application interfaces". A [Port-](#page-59-0)[PrototypeBlueprint](#page-59-0) does not play any role in the formal description of any [SwComponentType](#page-209-0) or related model artifacts (see also [\[TPS\\_STDT\\_00044\]](#page-39-1)).

<span id="page-58-0"></span>**[TPS\_STDT\_00061] [PortPrototypeBlueprint](#page-59-0) can own both [RPortComSpec](#page-201-3)s and [PPortComSpec](#page-198-1)s** d[PortPrototypeBlueprint](#page-59-0) can own both [RPortComSpec](#page-201-3)s and [PPortComSpec](#page-198-1)s at the same time. The different ComSpecs are applicable for the derived [PPortPrototype](#page-198-0)s, [RPortPrototype](#page-201-2)s and [PRPortPrototype](#page-198-2)s according the given communication direction. The [constr\_1043] (PortInterface vs. ComSpec) in Software Component Template ([\[1\]](#page-8-0)) is also applicable in this context.c*[\(RS\\_STDT\\_-](#page-132-12)*

<span id="page-58-1"></span>**[TPS\_STDT\_00082] Multiple existence of initValue in the context of a [PortPro](#page-59-0)[totypeBlueprint](#page-59-0)** dIf an initValue exists on the [NonqueuedReceiverComSpec](#page-197-0) or at the [NonqueuedSenderComSpec](#page-197-1) the [initValue](#page-197-2)s at [PortPrototypeBlueprint](#page-59-0)

In this context [TPS\_SWCT\_01219] needs also be respected for a valid blueprint.

door of vehicle (locking in driving direction)**</L-2>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**ALgtOnDoorAtFrntLe**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Acceleration Longitudinal on Door at Front Left**</L-4>**

**<L-2 L=**"EN"**>**Longitudinal high-g acceleration measured in front left

**<INTERFACE-REF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/AISpecification /PortInterfaces\_Blueprint/AExtForOccptPedSfty1**</INTERFACE-REF>**

> **<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR/Platform/ BaseTypes\_Blueprint/uint8**</BASE-TYPE-REF>**

59 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/Example/

CompuMethods\_Blueprint/AccelerationOnBus**</COMPU-METHOD-REF**

it will be a [PPortPrototype](#page-198-0) or an [RPortPrototype](#page-201-2).

[typeBlueprint](#page-59-0)

shall be ignored.c*[\(RS\\_STDT\\_00003\)](#page-132-12)*

**<PORT-PROTOTYPE-BLUEPRINT>**

**<PROVIDED-COM-SPECS>**

**<INIT-VALUE>**

**<NONQUEUED-SENDER-COM-SPEC> <NETWORK-REPRESENTATION>**

**>**

**</NETWORK-REPRESENTATION>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<APPLICATION-VALUE-SPECIFICATION> <CATEGORY>**VALUE**</CATEGORY>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

*[00003\)](#page-132-12)*

**<SW-VALUE-CONT> <SW-VALUES-PHYS> <V>**42**</V> </SW-VALUES-PHYS> </SW-VALUE-CONT>**

**</NONQUEUED-SENDER-COM-SPEC>**

**</INIT-VALUE>**

**</PROVIDED-COM-SPECS> </PORT-PROTOTYPE-BLUEPRINT>**

*Class* **PortPrototypeBlueprint**

<span id="page-59-0"></span>ProtoypeBlueprint

*Aggregated by* [ARPackage](#page-155-2)[.element,](#page-156-1) *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

Interfaces.

<span id="page-59-1"></span>initValue [PortPrototypeBlueprint](#page-59-2) [InitValue](#page-59-2)

*Class* **PortPrototypeBlueprintInitValue**

*Aggregated by* [PortPrototypeBlueprint.](#page-59-0)[initValue](#page-59-1)

ProtoypeBlueprint

*Attribute Type Mult. Kind Note*

<span id="page-59-4"></span>providedCom Spec

<span id="page-59-3"></span>requiredCom Spec

*Base ARObject*

**</APPLICATION-VALUE-SPECIFICATION>**

**Listing 4.4: PortPrototypeBlueprint with ProvidedComSpecs**

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by referring to a particular

PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized Port

[PPortComSpec](#page-198-1) \* aggr Provided communication attributes per interface element

interface element.

[RPortComSpec](#page-201-3) \* aggr Required communication attributes, one for each

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

(data element or operation).

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

may be a blueprint itself or a standardized PortInterface

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Port

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Collectable Element*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

interface [PortInterface](#page-199-0) 1 ref This is the interface for which the blueprint is defined. It

<span id="page-59-2"></span>**Table 4.9: PortPrototypeBlueprint**

*Note* This meta-class represents the ability to express init values in PortPrototypeBlueprints. These init values act as a kind of blueprint from which for example proper ComSpecs can be derived.

dataPrototype AutosarDataPrototype 1 ref This is the data prototype for which the init value applies

**Table 4.10: PortPrototypeBlueprintInitValue**

60 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

value ValueSpecification 1 aggr This is the init value for the particular data prototype.

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Port

**Tags:** atp.recommendedPackage=PortPrototypeBlueprints

As an AUTOSAR model taken for downstream model handling (e.g. generation of an RTE) requires the usage of complete [PortInterface](#page-199-0)s it is necessary to derive an "actual" [PortInterface](#page-199-0) out of a blueprinted [PortInterface](#page-199-0) defined in the stan-

<span id="page-60-6"></span>**[TPS\_STDT\_00008] Compatibility of [PortPrototype](#page-200-0) with Blueprint** d[\[con](#page-60-1)[str\\_2526\]](#page-60-1), [\[constr\\_2527\]](#page-60-2), [\[constr\\_2528\]](#page-60-3) and [\[constr\\_2529\]](#page-60-4) apply for the compatibility

<span id="page-60-1"></span>**[constr\_2526] [PortInterface](#page-199-0) need to be compatible to the blueprints** d[Port-](#page-199-0)[Interface](#page-199-0) shall be compatible to their respective blueprints according to the compat-

<span id="page-60-2"></span>**[constr\_2527] Blueprints shall live in package of a proper category** dAs explained in detail in the [\[6\]](#page-8-5), model artifacts (in this case [PortPrototypeBlueprint](#page-59-0) and incompletely specified [PortInterface](#page-199-0)s) created for the purpose of becoming

<span id="page-60-3"></span>**[constr\_2528] [PortPrototype](#page-200-0)s shall not refer to blueprints of a [PortInter](#page-199-0)[face](#page-199-0)** dA port [PortPrototype](#page-200-0) shall not reference a [PortInterface](#page-199-0) which lives in

<span id="page-60-4"></span>**[constr\_2529] [PortPrototypeBlueprint](#page-59-0)s and derived [PortPrototype](#page-200-0)s shall reference proper [PortInterface](#page-199-0)s** dA [PortPrototypeBlueprint](#page-59-0) may reference a blueprint of [PortInterface](#page-199-0). According to [\[constr\\_2570\]](#page-34-6), a system description shall not contain blueprints. Therefore the reference to the [PortInterface](#page-199-0) may need to

In this case the [PortInterface](#page-199-0) referenced by the derived [PortPrototype](#page-200-0) shall be compatible to the [PortInterface](#page-199-0) (which is a blueprint) referenced by the [PortPro-](#page-59-0)

According to [\[constr\\_2526\]](#page-60-1) this can be ensured if the [PortInterface](#page-199-0) referenced by the [PortPrototypeBlueprint](#page-59-0) is the blueprint of the [PortInterface](#page-199-0) referenced

Note that [\[constr\\_2529\]](#page-60-4) is obviously also fulfilled if the [PortPrototypeBlueprint](#page-59-0) and the derived [PortPrototype](#page-200-0) reference a STANDARD [PortInterface](#page-199-0) (which

<span id="page-60-7"></span>**[TPS\_STDT\_00066] Blueprinting [PortInterface](#page-199-0)** d[PortInterface](#page-199-0) can be

<span id="page-60-5"></span>**[constr\_2500] [PortInterface](#page-199-0)s shall be of same kind** dBoth objects ([Port-](#page-199-0)[Interface](#page-199-0)s) referenced by a blueprint mapping for port interfaces (represented

61 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

of [PortPrototype](#page-200-0)s and [PortPrototypeBlueprint](#page-59-0)sc*[\(RS\\_STDT\\_00017\)](#page-132-7)*

blueprints shall reside in an [ARPackage](#page-155-2) of category BLUEPRINT.c*()*

be rewritten when a [PortPrototype](#page-200-0) is derived from the blueprint.

a package of category BLUEPRINT.c*()*

by the respective [PortPrototype](#page-200-0).c*()*

<span id="page-60-0"></span>**4.2.21 Blueprinting PortInterface**

blueprinted.c*[\(RS\\_STDT\\_00026\)](#page-133-18)*

lives in a [ARPackage](#page-155-2) of [category](#page-191-1) "STANDARD").

dardization process.

ibility rules.c*()*

[totypeBlueprint](#page-59-0).

**Receiver**

blueprint

x y

<<PortInterfaceMapping>> RMMap

derivedFrom

M/a -> R/x M/b -> R/y

by [BlueprintMapping](#page-162-1)) shall be of the same kind (e.g. both shall be [Sender-](#page-207-2)[ReceiverInterface](#page-207-2)s). In other words both interfaces shall be instances of the same

<span id="page-61-3"></span>**[TPS\_STDT\_00009] Blueprinting [PortInterfaceMapping](#page-199-1) and [Port-](#page-200-1)[InterfaceMappingSet](#page-200-1)** d[PortInterfaceMapping](#page-199-1) can be blueprinted. [\[TPS\\_STDT\\_00065\]](#page-36-2) applies such that the blueprints of [PortInterfaceMapping](#page-199-1) are aggregated in a blueprint of [PortInterfaceMappingSet](#page-200-1).c*[\(RS\\_STDT\\_00026\)](#page-133-18)*

The intended use cases for blueprinting [PortInterfaceMapping](#page-199-1) are illustrated by figure [4.16.](#page-61-1) This diagram shows an [PortInterface](#page-199-0)(Blueprint) (*M*), and two ports typed by [PortInterface](#page-199-0) (*S*) respectively by [PortInterface](#page-199-0)(*R*). (*S*) and (*R*) are mapped to the blueprint (*M*) by a [PortInterfaceMapping](#page-199-1)(Blueprint) (*SMMap* and

1. derive [PortInterfaceMapping](#page-199-1) (*SRMap*) between (*S* and *R*) which is then

M PortInterface blueprint

2. propose connectors between two components using the interfaces (*S* and *R*)

a b

blueprintMapping

<<PortInterfaceMapping>> SRMap

<span id="page-61-2"></span>The intended derived objects can be determined according to the following steps:

blueprintMapping blueprintMapping

**Figure 4.16: Deriving PortInterfaceMapping (1)**

62 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

S R

<span id="page-61-1"></span>S/a -> R/y S/b -> R/x

<span id="page-61-0"></span>**4.2.22 Blueprinting PortInterfaceMapping and PortInterfaceMappingSet**

Note that [\[constr\\_2500\]](#page-60-5) is a special case of [\[constr\\_2566\]](#page-33-2).

derived from two blueprints (*SMMap* and *RMMap*)

*RMMap*). From this, it is possible to

**Sender**

M/b -> S/a M/a -> S/b

<<PortInterfaceMapping>> SMMap

b a

meta class.c*()*

1. find all [PortInterface](#page-199-0)(blueprint)s within the [BlueprintMapping](#page-162-1)s of [Port-](#page-199-0)

<span id="page-62-0"></span>2. find all [PortInterfaceMapping](#page-199-1)(Blueprint)s containing one of the [PortIn](#page-199-0)[terface](#page-199-0)(Blueprint)s from step [1](#page-61-2) and one of the [PortInterface](#page-199-0)s *S* and *R* (in

<span id="page-62-1"></span>3. derive a non blueprint [PortInterfaceMapping](#page-199-1) between *S* and R from the ones found in step [2.](#page-62-0) Note that all [PortInterfaceMapping](#page-199-1)s found so far have

Take one of the [PortInterfaceMapping](#page-199-1)(Blueprint)s from step [2](#page-62-0) and replace the "blueprint reference" by the corresponding "non blueprint reference" of the

M/b (blueprint in SMMap) -> S/a <-> M/b (blueprint in RMmap) -> R/y M/a (blueprint in SMMap) -> S/b <-> M/a (blueprint in RMmap) -> R/x

For example *M/b* would be substituted by *R/y* and *M/a* by *R/x* resulting in the final

Same result is achieved if *M/b* would be substituted by *S/a* and *M/a* by *S/b* result-

Implicit mappings (i.e. if data element names between [PortInterface](#page-199-0) and [PortInterface](#page-199-0)(blueprint) are identical then no [PortInterfaceMap](#page-199-1)[ping](#page-199-1)(blueprint) is needed) have to be considered too (for example by creating

4. Create [BlueprintMapping](#page-162-1)s for the created [PortInterfaceMapping](#page-199-1) (*SRMap*) in step [3](#page-62-1) to the involved [PortInterfaceMapping](#page-199-1)(blueprints)

Listing [B.3](#page-138-3) shows that "LeftCompany" has created the [PortInterface](#page-199-0) named *S* derived from the [PortInterface](#page-199-0)(Blueprint) *M*. Thereby the description **how** this takes place is given in the blueprint of an appropriate [PortInterfaceMapping](#page-199-1) named

Listing [B.4](#page-139-0) shows that "RightCompany" has crated the [PortInterface](#page-199-0) named *R* derived from the [PortInterface](#page-199-0)(Blueprint) *M*. Thereby the description **how** this takes place is given in the blueprint of an appropriate [PortInterfaceMapping](#page-199-1) named

63 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[Interface](#page-199-0)s containing *S* or *R* (in our example it would be *M*)

our example it would be *SMMap* and *RMMap*)

other [PortInterfaceMapping](#page-199-1)(Blueprint)

ing in the final mapping (*S/a* → *R/y*, *S/b* → *R/x*).

• Listing [B.2](#page-138-2) shows the definitions e.g. given by AUTOSAR.

• Listing [B.5](#page-140-1) shows the part of the integration in a Project

mapping (*S/a* → *R/y*, *S/b* → *R/x*).

"temporary" mappings).

(*SMMap* and *RMMap*).

*SMMap*.

*RMMap*.

The scenario is shown in these listings:

• Listing [B.3](#page-138-3) shows the part of LeftCompany

• Listing [B.4](#page-139-0) shows the part of RightCompany

a "blueprint reference" and a "non blueprint reference".

Listing [B.5](#page-140-1) shows that "Project" used contributions from "RightCompany" and "Left-Company". Thereby it maps *S* to *R* in [PortInterfaceMapping](#page-199-1) *SRMap*. This is

<span id="page-63-6"></span>**[TPS\_STDT\_00022] Blueprinting [SwBaseType](#page-209-2)** d[SwBaseType](#page-209-2) can be blueprinted.c

<span id="page-63-5"></span>**[TPS\_STDT\_00024] Blueprinting [SwComponentType](#page-209-0)** d[SwComponentType](#page-209-0) can be

<span id="page-63-4"></span>**[constr\_2568] [SwComponentType](#page-209-0)s shall be of same kind** dBoth objects ([SwCom](#page-209-0)[ponentType](#page-209-0)s) referenced by a blueprint mapping for port interfaces (represented by [BlueprintMapping](#page-162-1)) shall be of the same kind (e.g. both shall be [AtomicSwCom](#page-160-2)[ponentType](#page-160-2)s). In other words both components shall be instances of the same meta

<span id="page-63-7"></span>**[TPS\_STDT\_00026] Blueprinting [SwAddrMethod](#page-208-0)** d[SwAddrMethod](#page-208-0) can be

<span id="page-63-8"></span>**[TPS\_STDT\_00079] Blueprinting [VfbTiming](#page-222-1)** d[VfbTiming](#page-222-1) can be blueprinted.c

One of the essential purposes of blueprinting VFB Timing is enabling one to specify temporal characteristics of interfaces specified in the AUTOSAR Application Interface Table [\[11\]](#page-8-10). In particular, one likes to specify timing constraints imposed on sampling

Figure [4.17](#page-64-1) shows the basic structure of a VFB Timing Blueprint and how the specified timing elements reference other blueprint elements, specifically the elements [PortPrototypeBlueprint](#page-59-0) and port interface elements which are referenced by the element [PortInterface](#page-199-0); like variable data prototypes (data elements), client-server

64 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

derived from two blueprints (*SMMap* and *SRMap*).

<span id="page-63-0"></span>**4.2.23 Blueprinting SwBaseType**

<span id="page-63-1"></span>**4.2.24 Blueprinting SwComponentType**

<span id="page-63-2"></span>**4.2.25 Blueprinting SwAddrMethods**

blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-133-13)*

<span id="page-63-3"></span>**4.2.26 Blueprinting VfbTiming**

*[\(RS\\_STDT\\_00029\)](#page-133-13)*

blueprinted.c*[\(RS\\_STDT\\_00011,](#page-132-17) [RS\\_STDT\\_00012\)](#page-132-18)*

Note that [\[constr\\_2568\]](#page-63-4) is a special case of [\[constr\\_2566\]](#page-33-2).

rate, recurrence, age, latency, etc. for such interfaces.

operations, mode declarations, and triggers.

*[\(RS\\_STDT\\_00029\)](#page-133-13)*

class.c*()*

<span id="page-64-1"></span>**Figure 4.17: VFB Timing Blueprint**

A VFB Timing Blueprint consists of timing descriptions events related to the AUTOSAR VFB view, timing description event chains, and timing constraints as defined in the

A VFB Timing references the software component it is associated with. In case of a VFB Timing Blueprint this reference need not to be set, but in the derived VFB Timing the [VfbTiming](#page-222-1).[component](#page-222-2) shall be set properly. In addition, any reference to [PortPrototypeBlueprint](#page-59-0) shall be replaced by the corresponding reference to the

The following constraints apply to VFB Timing Blueprints and shall be considered when

**[constr\_2589] In VFB Timing Blueprint [TDEventVfbPort](#page-220-1) shall reference [Port-](#page-59-0)[PrototypeBlueprint](#page-59-0)** dIn a VFB Timing Blueprint [TDEventVfbPort](#page-220-1) shall reference [PortPrototypeBlueprint](#page-59-0). In other words, a VFB Timing Description Event specified in a VFB Timing Blueprint shall always reference a Port Prototype Blueprint.c*()*

65 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

"AUTOSAR Specification of Timing Extensions" [\[12\]](#page-8-11).

An example for a VFB Timing Blueprint is shown based on [\[13\]](#page-8-12).

[PortPrototype](#page-200-0).

<span id="page-64-0"></span>**4.2.26.1 Example**

creating such blueprints.

<span id="page-65-0"></span>**Figure 4.18: VFB Timing Blueprint Simple Example**

As sketched in Figure [4.18](#page-65-0) a VFB Timing Blueprint is specified. This blueprint consists of a timing description event called "tde\_Vdpr\_AccrPedlRat" that references the port prototype blueprint called "AccrPedlRat"; and also references the variable data prototype called "AccrPedlRat" of the port interface called "AccrPedlRat1". The latter is referenced by the mentioned port prototype blueprint, too. In addition, a timing constraint, specifically a periodic event triggering constraint, is imposed on the timing description event. In essence, this timing model specifies that the variable data prototype called "AccrPedlRat" shall be received at a rate given by the periodic event

The listing [B.6](#page-140-2) provides the corresponding contents of the ARXML file related to the example shown in Figure [4.18,](#page-65-0) but contains further timing description events and an additional age timing constraint imposed on the reception of the specific variable data

Figure [4.19](#page-66-1) shows the VFB Timing Blueprint and the derived VFB Timing for a specific

66 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

triggering constraint.

software component called "SW-C\_A".

prototype.

<span id="page-66-1"></span>**Figure 4.19: Deriving a VFB Timing Blueprint**

<span id="page-66-0"></span>**4.2.27 Blueprinting ClientServerInterfaceToBswModuleEntryBlueprintMapping**

<span id="page-66-2"></span>**[TPS\_STDT\_00083] Blueprinting [ClientServerInterfaceToBswModuleEn](#page-173-0)[tryBlueprintMapping](#page-173-0)** d[ClientServerInterfaceToBswModuleEntry-](#page-173-0)

<span id="page-66-3"></span>**[TPS\_STDT\_00084] [ClientServerOperationBlueprintMapping](#page-67-0) predetermines the implementation of an [ClientServerOperation](#page-173-1)** dA [ClientServer-](#page-67-0)[OperationBlueprintMapping](#page-67-0) expresses the intended implementation of a [ClientServerOperation](#page-173-1) by a specific [BswModuleEntry](#page-170-0) under consideration of

67 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

the expected usage of [PortDefinedArgumentValue](#page-198-3)s.c*[\(RS\\_STDT\\_00029\)](#page-133-13)*

[BlueprintMapping](#page-173-0) can be blueprinted.c*[\(RS\\_STDT\\_00029\)](#page-133-13)*

> ApplicationError + errorCode: Integer [0..1]

Identifiable

AtpStructureElement Identifiable

+possibleError 0..\*

ARElement AtpBlueprint AtpBlueprintable

AutosarDataPrototype

ClientServerOperation + diagArgIntegrity: Boolean [0..1]

+possibleError 0..\*

ArgumentDataPrototype

«atpVariation,atpSplitable» +argument 0..\* {ordered}

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

BswModuleEntry

+ swServiceImplPolicy: SwServiceImplPolicyEnum [0..1]

SwServiceArg + direction: ArgumentDirectionEnum [0..1]

Identifiable

«atpVariation,atpSplitable» +argument 0..\* {ordered}

+ bswEntryKind: BswEntryKindEnum [0..1] + callType: BswCallType [0..1]

+ isReentrant: Boolean [0..1] + isSynchronous: Boolean [0..1] + role: Identifier [0..1] + serviceId: PositiveInteger [0..1]

+returnType 0..1

+ direction: ArgumentDirectionEnum [0..1]

1

+ executionContext: BswExecutionContext [0..1] + functionPrototypeEmitter: NameToken [0..1]

PortInterface ClientServerInterface

> «atpVariation,atpSplitable» +operation 0..\*

+clientServerOperation

1

+clientServerInterface

+bswModuleEntry 1

ARElement AtpBlueprint

ClientServerOperationBlueprintMapping

+operationMapping 1..\*

«atpVariation,atpSplitable»

«atpMixed» DocumentationBlock

+blueprintMappingGuide

**Figure 4.20: Client Server Operation Blueprint Mapping**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::ClientServerInterfaceToBsw

*Note* This class describes a specific mapping between a ClientServerOperation in a ClientServerInterface

<span id="page-67-0"></span>5

68 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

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

«atpVariation,atpSplitable»

ClientServerInterfaceToBswModuleEntryBlueprintMapping

4

**Table 4.11: ClientServerOperationBlueprintMapping**

The [ClientServerOperationBlueprintMapping](#page-67-0) can be used to ensure and/or track the compatibility of [BswModuleEntry](#page-170-0)s which are supposed to implement [ClientServerOperation](#page-173-1)s. It can already be defined in an early phase of the methodology when interfaces are defined. Thereby the [ClientServerOpera](#page-67-0)[tionBlueprintMapping](#page-67-0) can already be defined without all implementation details of the later required [SwComponentType](#page-209-0), [SwcInternalBehavior](#page-216-0), [BswMod-](#page-167-0)

Please note that the [ClientServerInterfaceToBswModuleEntry-](#page-173-0)[BlueprintMapping](#page-173-0) has no direct impact to the later generated RTE. The setup of the RTE is solely determined by the derived objects of [ClientServerOperation](#page-173-1), [BswModuleEntry](#page-170-0) and the completed software component descriptions and basic

Such a mapping enables the formal check whether the number of arguments and the data types of arguments of the operation + additional [PortDefinedArgument-](#page-198-3)

<span id="page-68-3"></span>**[constr\_2597] [ClientServerOperationBlueprintMapping](#page-67-0) constrains number of arguments** dThe number of arguments of the [BswModuleEntry](#page-170-0) referenced by a [bswModuleEntry](#page-68-0) shall be identical to the number of [portDefinedArgu](#page-173-3)[mentBlueprint](#page-173-3)s of the owning [ClientServerInterfaceToBswModuleEntry-](#page-173-0)[BlueprintMapping](#page-173-0) plus the number of [ArgumentDataPrototype](#page-159-2)s aggregated in

<span id="page-68-4"></span>**[constr\_2598] [ClientServerOperationBlueprintMapping](#page-67-0) constrains the types of arguments** dThe arguments in the ordered lists [bswModuleEntry](#page-68-0) and the matching arguments in the set union of the ordered lists [portDefinedArgument-](#page-173-3)[Blueprint](#page-173-3) plus [clientServerOperation](#page-68-1) shall result in the identical C data type

69 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-68-2"></span>[DocumentationBlock](#page-180-0) 0..1 aggr This attribute offers the possibility to provide additional

[BswModuleEntry](#page-170-0) 1 ref The referenced BswModuleEntry represents the Bsw

[ClientServerOperation](#page-173-1) 1 ref The referenced ClientServerOperation represents the

information with respect to the mapping.

ModuleEntry the mapping is dedicated to.

client server operation the mapping is dedicated to.

*Aggregated by* [ClientServerInterfaceToBswModuleEntryBlueprintMapping.](#page-173-0)[operationMapping](#page-173-2)

[uleDescription](#page-167-0), [BswInternalBehavior](#page-164-0) and [SwcBswMapping](#page-216-1).

*Class* **ClientServerOperationBlueprintMapping**

software module descriptions respectively.

[Value](#page-198-3)s matches the signature of the [BswModuleEntry](#page-170-0).

the role argument of the [clientServerOperation](#page-68-1)c*()*

blueprint MappingGuide

<span id="page-68-0"></span>bswModule Entry

<span id="page-68-1"></span>clientServer Operation

definitions.c*()*

*Attribute Type Mult. Kind Note*

BSW Types

<span id="page-69-0"></span>**4.3 Deriving from AUTOSAR-provided Blueprints**

structure specified in [TPS\_GST\_00080].

BSW Standard Package

0..1 «input»

For example the Platform types [\[14\]](#page-8-13) blueprinted in

/AUTOSAR\_Platform/ImplementationDatatypes/uint8

/AUTOSAR/Platform/ImplementationDatatypes\_Blueprint/uint8

shall be implemented in (and therefore safely be accessible through)

Model elements provided by AUTOSAR are mainly provided as blueprints. This holds true in particular for the Application Interfaces [\[11\]](#page-8-10) but also for the Software Specifications of the BSW layer. These AUTOSAR delivered model elements follow the package

Figure [4.21](#page-69-1) illustrates the methodology to define data types for BSW module. The BSW Standard Package contains blueprints. In the above scenario, [\[TPS\\_STDT\\_00067\]](#page-69-2) shall be followed but of course also holds true for the data types of other modules.

Basic Software Designer Basic Software Module Developer

«performs»

«inoutput»

<span id="page-69-1"></span>Define BSW Types

**Figure 4.21: Define Bsw Types**

<span id="page-69-2"></span>**[TPS\_STDT\_00067] Standardized Path for Standardized Elements** dObjects derived from standardized blueprints, shall follow a package path as specified in [TPS\_- GST\_00083]. That is, providers of Software components can rely that all AUTOSAR defined model elements can be accessed through a predicable path.c*[\(RS\\_STDT\\_-](#page-132-4) [00001,](#page-132-4) [RS\\_STDT\\_00002,](#page-132-8) [RS\\_STDT\\_00014,](#page-132-5) [RS\\_STDT\\_00028,](#page-133-12) [RS\\_STDT\\_00030\)](#page-133-14)*

70 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

1

«performs»

0..1

Identifiable

Keyword + abbrName: NameToken + classification: NameToken [0..\*]

<span id="page-70-2"></span>**[TPS\_STDT\_00012] Defining Keywords** dThe meta-class [KeywordSet](#page-193-4) can be used to define sets of [Keyword](#page-193-1)s. The purpose of a [Keyword](#page-193-1) is to contribute parts of names for AUTOSAR model elements.c*[\(RS\\_STDT\\_00005,](#page-132-16) [RS\\_STDT\\_00008,](#page-132-2) [RS\\_-](#page-134-5)*

Keywords are referenced to be part of name pattern as specified in Chapter [4.1.5.](#page-41-1)

As an example, the [shortName](#page-201-0) "CmftMngt" is composed out of two [Keyword](#page-193-1)s with

+keyword 0..\*

**Figure 5.1: Keyword and KeywordSet**

<span id="page-70-3"></span>**[TPS\_STDT\_00069] Attributes of Keyword** dThe meta-class [Keyword](#page-193-1) is derived from [Identifiable](#page-190-0). The attributes of [Identifiable](#page-190-0) shall be applied for [Keyword](#page-193-1) as

**[shortName](#page-201-0)** represents the unique name of the keyword. In the example above it

**[longName](#page-196-0)** represents the long form of the keyword, typically its an unabbreviated

**[desc](#page-191-2)** represents the definition of the keyword in terms of a verbal description allow-

**[introduction](#page-191-0)** represents a verbal description of a use case. This can be used for

<span id="page-70-4"></span>**[TPS\_STDT\_00070] Classification of Keywords** dThe attribute [classification](#page-193-3) depends on the applied naming convention.c*[\(RS\\_STDT\\_00005,](#page-132-16) [RS\\_STDT\\_00042\)](#page-134-5)*

For example, the values could be according to table 2 of [\[15\]](#page-8-14) such as Action-PhysicalType, Condition-Qualifier, Index, Mean-Environment-Device,

Listing [B.7](#page-141-2) illustrates an example how to use [Keyword](#page-193-1). More elaborate usage can be

<span id="page-70-1"></span>**[TPS\_STDT\_00068] Expressing "stem"-Relation of Keywords** dThere are keywords which basically stem from the same root. This relationship is expressed by an [Col](#page-174-0)[lection](#page-174-0) where the [elementRole](#page-175-1) is named DECLINATION\_OF. The root is denoted

71 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

ing to identify whether the keyword applies for a specific case. In the example above the description would be "This keyword is used to express something as

would be "Cmft". Note that this is used only for identifying the keyword. The

<span id="page-70-0"></span>**5 Keywords**

the [abbrName](#page-193-2) "Cmft" and "Mngt".

comfortable or convenient".

c*[\(RS\\_STDT\\_00005,](#page-132-16) [RS\\_STDT\\_00042\)](#page-134-5)*

Preposition.

seen in [\[3\]](#page-8-2).

additional explanations or examples.

ARElement AtpBlueprint AtpBlueprintable KeywordSet

contributed name part is taken from [abbrName](#page-193-2).

technical term. In the example above it would be "Comfort".

*[STDT\\_00042\)](#page-134-5)*

follows.

.

[sourceElement](#page-175-2). The declinations are denoted in [element](#page-175-3). The root is not a declination of itself, and therefore is not mentioned as an [element](#page-175-3) again.c*[\(RS\\_STDT\\_00005,](#page-132-16)*

As an example for [\[TPS\\_STDT\\_00068\]](#page-70-1) the keywords Drvr, Drvg stem from Drv[1](#page-71-0)

<span id="page-71-0"></span><sup>1</sup>Note that Drv is not an [element](#page-175-3) of this [Collection](#page-174-0) since it is not a declination of itself.

72 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

This is delivered according to the example in Listing [B.8](#page-142-5)

*[RS\\_STDT\\_00042\)](#page-134-5)*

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

<span id="page-72-2"></span>**Figure 6.1: Overview of Description of Data Exchange Point**

<span id="page-72-3"></span>**[TPS\_STDT\_00100] Motivation of Description of Data Exchange Points** dProfiles of Data Exchange Points intend to improve the interoperability between tools by describing which data is expected for a given activity or task in the methodol-

73 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

ogy.c*[\(RS\\_STDT\\_00102,](#page-134-7) [RS\\_STDT\\_00103\)](#page-134-8)* (see figure [6.1\)](#page-72-2)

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

<span id="page-72-0"></span>**6 Data Exchange Points**

Profile of Data Exchange Point

<span id="page-72-1"></span>**6.1 Overview**

Profile of Data Exchange Point (Consuming Tool)

Producing Tool Consuming Tool

<span id="page-73-0"></span>**Figure 6.2: Documentation and Analysis of Data Interface of Tools**

<span id="page-73-1"></span>**[TPS\_STDT\_00115] Analysis of Tool Compatibility** dProfile of Data Exchange Points enable structured documentation of the subset of the AUTOSAR standard that is supported or explicitly not supported by a tool. In other words: the profile describes the data interface of the tool. The availability of profiles enables initial checks of compatibility of tools before actual AUTOSAR models are available (e.g. due to IP issues, new features that are not yet implemented, ...). Commonalities usually show low risk of interoperability issues. Differences or undefined information show potential high risk of interoperability issues. The formalized description of Data Exchange Points additionally enables tool support for finding locations with high risk of interoperability issues. However, the interpretation of the results requires engineering know how and interaction between tool vendors and users.c*[\(RS\\_STDT\\_00117,](#page-135-0) [RS\\_STDT\\_-](#page-135-1)*

<span id="page-73-2"></span>**[TPS\_STDT\_00116] Limitation of Analysis of Profile of Data Exchange Points** dThe analysis of the compatibility of two or more Profile of Data Exchange Points has the goal to identify potential interoperability issues. The analysis of profiles can help identifying some issues. However, the analysis cannot guarantee the absence of interoperability issues. This analysis does not replace other interoperability check mechanisms such as the creation and processing of example AUTOSAR models that make use of the intended features (reference models).c*[\(RS\\_STDT\\_00117,](#page-135-0)*

74 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**Analyze Compatibility**

Profile of Data Exchange Point (Producing Tool)

*[00118,](#page-135-1) [RS\\_STDT\\_00119\)](#page-135-2)* (see figure [6.2\)](#page-73-0)

*[RS\\_STDT\\_00118\)](#page-135-1)*

Profile of Data Exchange Point (Consuming Tool)

**Create Agreed Profile of Data Exchange Point**

<span id="page-74-0"></span>Agreed Profile of Data Exchange Point

**Figure 6.3: Creation of an agreed Profile of Data Exchange Point**

<span id="page-74-1"></span>**[TPS\_STDT\_00117] Agreed Profile of Data Exchange Point** dThe result of the analysis and negotiation of Profile of Data Exchange Points can be documented as an Agreed Profile of Data Exchange Point. Usage scenarios for

• Validation of the AUTOSAR models that are created by the producing tool with respect to compliance with the agreed contract. This validation can, for instance, be used as a quality gate before the actual AUTOSAR model is passed to the

• A Profile of Data Exchange Point can be used as a specification for intended future functionality. Tool vendors can analyze the Agreed Profile for

Data Exchange in order to identify features that are not yet implemented.

75 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

Profile of Data Exchange Point (Producing Tool)

the Agreed Profile for Data Exchange include:

consuming tool.

c*[\(RS\\_STDT\\_00121\)](#page-135-3)* (see figure [6.3\)](#page-74-0)

Validate Compliance of AUTOSAR Model against Profile for Data Exchange Point

Producing Tool Consuming Tool

.ARXML

Agreed Profile of Data Exchange Point

**Point**

[6.4\)](#page-75-2)

<span id="page-75-0"></span>**6.2 General Patterns**

<span id="page-75-1"></span>**6.2.1 Top Level Data Structure**

<span id="page-75-2"></span>**Figure 6.4: Validation of Compliance of AUTOSAR Models with Profile of Data Exchange**

<span id="page-75-4"></span>**[TPS\_STDT\_00118] Compliance with Profile of Data Exchange Point** dA Profile of Data Exchange Point can tailor the AUTOSAR Data Format for a specific Data Exchange Point. This tailoring of Data Format Elements (Meta-Classes, Attributes, Constraints, Sdg usage) specifies a subset of the meta-model that is relevant for this specific Data Exchange Point and defines which AUTOSAR and custom validation rules have to be evaluated. An AUTOSAR Model complies with a Profile of Data Exchange Point if all validation rules evaluate to true.c*[\(RS\\_STDT\\_00121\)](#page-135-3)* (see figure

Note: The following patterns, meta classes and attributes focus on the description of self-contained Profile of Data Exchange Points. Support for authoring of profiles such as the composition of a profile out of profile assets is not yet covered.

<span id="page-75-3"></span>**[TPS\_STDT\_00120] Purpose of [DataExchangePoint](#page-77-0)** dFor a given Data Ex-

• The [Baseline](#page-78-0) of the AUTOSAR standard that is referenced by the profile

• Short description of the data exchange point using [longName](#page-196-0), [desc](#page-191-2) and [in-](#page-191-0)

• High-Level specification of the data exchange point by selection of the relevant

76 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

change Point the [DataExchangePoint](#page-77-0) specifies the following aspects:

[troduction](#page-191-0) (inherited from [Identifiable](#page-190-0)).

parts of the AUTOSAR Specifications.

> ARElement UploadableDesignElem Documentation

> > ARElement SdgDef

«enumeration» DataExchangePointKind

 producer consumer agreed

+customSpecification

+customSdgDef 0..\*

0..\*

• Detailed tailoring of the AUTOSAR Data Format (Meta-Classes, Attributes,

The aspects that are described by the [DataExchangePoint](#page-77-0) are located on the Meta Level (M2 as described in [\[6\]](#page-8-5)). On this level we can find the AUTOSAR Meta Model and the AUTOSAR XML Schema. Although a Profile of Data Exchange Point specifies information on M2 level we reuse the approach for the specification of the Profile of Data Exchange Point language that is already used by the AUTOSAR Template specifications. Using this approach, we can store a Profile of Data Exchange Point in a .arxml file and we can reuse existing meta classes such

SpecificationScope

+ standardRevision: String [0..\*]

Baseline

DataFormatTailoring

**Figure 6.5: Overview of Data Exchange Point**

<span id="page-76-0"></span>**[TPS\_STDT\_00121] High-level Overview Description of [DataExchangePoint](#page-77-0)** dThe high-level overview description is provided by means of its attributes [longName](#page-196-0),

<span id="page-76-1"></span>**[TPS\_STDT\_00122] Purpose of [Baseline](#page-78-0)** d[Baseline](#page-78-0) specifies a baseline of the AUTOSAR standard that is used as a reference for all references to AUTOSAR Specification Elements in this [DataExchangePoint](#page-77-0). The baseline is specified by listing the AUTOSAR standards and their revisions. Custom defined functionality and deviations are described using the [Documentation](#page-180-1) M1 Documentation capabilities.c

<span id="page-76-2"></span>**[TPS\_STDT\_00211] Specification of the AUTOSAR Standards that are part of the [Baseline](#page-78-0)** dAUTOSAR is modularized into several standards. A combination of those AUTOSAR standards in a specific version is identified by specifying the [standard-](#page-78-1)

77 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

Constraints, Special Data Group Definitions).

as [ARPackage](#page-155-2), [Documentation](#page-180-1), [Identifiable](#page-190-0), etc.

+referencedBaseline

+specificationScope

+dataFormatTailoring

[Revision](#page-78-1) of each included standard.c*[\(RS\\_STDT\\_00105\)](#page-134-11)*

1

0..1

0..1

[desc](#page-191-2) and [introduction](#page-191-0).c*[\(RS\\_STDT\\_00101,](#page-134-9) [RS\\_STDT\\_00104\)](#page-134-10)*

ARElement

DataExchangePoint + kind: DataExchangePointKind

*[\(RS\\_STDT\\_00105\)](#page-134-11)*

c*[\(RS\\_STDT\\_00101\)](#page-134-9)*

For details see sections [6.3](#page-94-0) and [6.4.](#page-97-0)

Note: the identifiers of the standards that have an impact on the XML schema are referenced in section "Covered Standards:" of the readme.txt that is part the

The [standardRevision](#page-78-1) may only contain a single revision per AUTOSAR standard. E.g. it is allowed to combine the AUTOSAR standards "Foundation" in revision 1.0.0 with the "Classic Platform" in revision 4.3.0. However, it is not allowed to reference the

*Note* The Data Exchange Point describes the relationship between a work product and its intended use in the

An informal description is provided by the 'desc' and 'introduction' attributes of the DataExchangePoint. The informal description SHOULD include the subject that is described by this data exchange point. E.g.

[DataFormatTailoring](#page-179-2) 0..1 aggr tailoring to the Autosar Exchange Data Format The

subset and tailoring of the templates specifications (Meta-Classes, Attributes, Sdgs, Constraints, SpecItems)

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=30

• an agreed profile

[Baseline](#page-78-0) 1 aggr The baseline of the AUTOSAR standard that is used as a

[SpecificationScope](#page-95-0) 0..1 aggr The speficication of the relevant subset of Autosar

**Table 6.1: DataExchangePoint**

78 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

1 attr Specifies the kind of this DataExchangePoint. It provides information if this DataExchangePoint represents

> • the output of a tool that produce data, • the input of a tool that consumes data or

reference within this Data Exchange Point.

standardized and custom specifications.

revisions 4.2.2 and 4.3.0 of the "Classic Platform" in the same [Baseline](#page-78-0).c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint

<span id="page-77-0"></span>methodology with a tailoring of the AUTOSAR templates.

**Tags:** atp.recommendedPackage=DataExchangePoints

• agreed profile between partner A and partner B in project xyz

*Base [ARElement](#page-155-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *Packageable*

• producible data of tool A, version x • consumable data of tool B, version y

*Element*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

MMOD\_XMLSchema\_230.

*Class* **DataExchangePoint**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

<span id="page-77-2"></span>kind [DataExchangePoint](#page-78-2) [Kind](#page-78-2)

<span id="page-77-4"></span>dataFormat Tailoring

<span id="page-77-1"></span>referenced Baseline

<span id="page-77-3"></span>specification Scope

[standardRevision](#page-78-1)[0]="FO 1.4.0", [standardRevision](#page-78-1)[1]="CP 4.4.0", [standardRevision](#page-78-1)[2]="AP 18-10"

<span id="page-77-5"></span>**[constr\_2609] Single revision per AUTOSAR standard** d

E.g.:

*Class* **Baseline**

*Base ARObject*

custom Specification

<span id="page-78-1"></span>standard Revision

*Aggregated by* [DataExchangePoint.](#page-77-0)[referencedBaseline](#page-77-1)

*Enumeration* **DataExchangePointKind**

*Aggregated by* [DataExchangePoint](#page-77-0)[.kind](#page-77-2)

*Literal Description*

**<AR-PACKAGE>**

**<ELEMENTS>**

**<DATA-EXCHANGE-POINT>**

CAN**</L-4>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

*Note* Specifies the kind of a DataExchangePoint.

during data exchange

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=0

**<SHORT-NAME>**DataExchangePoints**</SHORT-NAME>**

consumer the data exchange point description represents the input of a consuming tool.

producer the data exchange point description represents the output of a producing tool.

**<SHORT-NAME>**ECU\_System\_Description**</SHORT-NAME>**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint *Note* Specification of the baseline of the AUTOSAR standard this Data Exchange Point relates to. The

customSdgDef [SdgDef](#page-206-1) \* ref Reference to custom SdgDefs that extend the data format

<span id="page-78-2"></span>**Table 6.2: Baseline**

agreed the data exchange point description represents the agreed data exchange point that should be used

**Table 6.3: DataExchangePointKind**

79 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**<L-4 L=**"EN"**>**ECU System Description for Configuration of ComStack for Unsegmented Unmultiplexed Signal-Based Communication on

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint

<span id="page-78-0"></span>baseline is specified by listing the AUTOSAR products and their revisions. Custom defined functionality and deviations to the standard can be provided as well. All references to specification elements in this Data Exchange Point refer to specification elements that are part of this specification baseline.

of this baseline,

<span id="page-78-4"></span><span id="page-78-3"></span>[Documentation](#page-180-1) \* ref Reference to custom specifications that extend this baseline,

String \* attr Specifies a combination of revisions of AUTOSAR

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

standards that are used as the specification baseline of this Data Exchange Point. All standard specification elements that are referenced by this Profile of Data Exchange Point have to be part of specifications that belong to the defined AUTOSAR standards.

**<L-2 L=**"EN"**>**This profile describes the data that is exchanged in the deliverable "ECU System Description" and focuses on data that is required for configuring the behavior of the ECU on the CAN network with respect to unsegmented signal-based communication. The profile shows the supported input of

**<L-1 L=**"EN"**>**Consumer, Tool: FancyCanStackConfigurator version

**<CUSTOM-SPECIFICATION-REF DEST=**"DOCUMENTATION"**>**/VendorName/

DataExchangePoints/CustomExtensions**</CUSTOM-SPECIFICATION-**

**<L-1 L=**"EN"**>**Description of the change request**</L-1>**

FancyCanStackConfigurator version 1.2.2**</L-2>**

1.2.2, invoked using "fancy -buildCar"**</L-1>**

**<STANDARD-REVISION>**CP R4.3.0**</STANDARD-REVISION> <STANDARD-REVISION>**FO R1.0.0**</STANDARD-REVISION>**

**</DESC>**

**<P>**

**</P>**

**<INTRODUCTION>**

**</INTRODUCTION>**

**<KIND>**CONSUMER**</KIND> <REFERENCED-BASELINE> <STANDARD-REVISIONS>**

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

**</STANDARD-REVISIONS>**

**<CUSTOM-SPECIFICATION-REFS>**

**</CUSTOM-SPECIFICATION-REFS>**

**<SHORT-NAME>**CustomExtensions**</SHORT-NAME>**

**<SHORT-NAME>**Example\_RFC12345**</SHORT-NAME>**

**Listing 6.1: Example of Top Level Structure**

80 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**<SHORT-NAME>**RFCs**</SHORT-NAME>**

<span id="page-80-0"></span>**6.2.2 Referencing Standardized Specification Elements**

Referrable «atpIdentityContribu... + shortName: Identifier

-

 --

-

 

 -

 
 -

-

 -

-

-

**Figure 6.6: Referencing Specification Elements**

<span id="page-80-1"></span>**[TPS\_STDT\_00102] Referencing AUTOSAR Specification Elements via short-Name** dIf the name of the AUTOSAR Specification Element follows the rules of [shortName](#page-201-0)s (see [Identifier](#page-41-2)), then [SpecElementReference](#page-81-1).[shortName](#page-201-0) shall describe the name of the referenced AUTOSAR Specification Element.c*[\(RS\\_-](#page-134-7) [STDT\\_00102,](#page-134-7) [RS\\_STDT\\_00103,](#page-134-8) [RS\\_STDT\\_00106,](#page-134-12) [RS\\_STDT\\_00108,](#page-135-4) [RS\\_STDT\\_-](#page-135-5)*

<span id="page-80-2"></span>**[TPS\_STDT\_00103] Referencing AUTOSAR Specification Elements via alternativeName** dIf the name of the AUTOSAR Specification Element does not follow the rules of [shortName](#page-201-0)s (see [Identifier](#page-41-2)), then [alternativeName](#page-81-2) shall describe the name of the referenced AUTOSAR Specification Element. The [shortName](#page-201-0)

• replace all characters, that are not allowed by the shortName rules (see [Iden-](#page-41-2)

• If the shortName is longer than 128 characters, then the following algorithm ap-

1. get the first 121 characters. This leaves room for a separator and a CRC

3. append a CRC16 checksum in hex format (uppercase) of the original name.

For more information about the CRC16 algorithm see [\[16\]](#page-8-15).

c*[\(RS\\_STDT\\_00102,](#page-134-7) [RS\\_STDT\\_00103,](#page-134-8) [RS\\_STDT\\_00106,](#page-134-12) [RS\\_STDT\\_00108,](#page-135-4) [RS\\_-](#page-135-5)*

81 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

shall contain a simplified name that is created using the following rules:

[tifier](#page-41-2)) by '\_' (underline)

number.

2. append "\_0x"

-

 

  

 -

 

 - 

  - 

 

  - - 

-

 

 

SpecElementReference + alternativeName: String [0..1]

*[00109\)](#page-135-5)*

plies:

*[STDT\\_00109\)](#page-135-5)*

Identifiable + category: CategoryString [0..1] + uuid: String [0..1]

MultilanguageReferrable

<span id="page-81-5"></span>**[constr\_2610] No alternativeName if matching via shortName** dThe [alterna](#page-81-2)[tiveName](#page-81-2) shall not be set if the referenced AUTOSAR Specification Element matches

<span id="page-81-6"></span>**[constr\_2611] Referenced AUTOSAR Specification Elements shall be part of the AUTOSAR Specification Baseline** dIf the [SpecElementReference](#page-81-1) references an AUTOSAR specification element then the [shortName](#page-201-0) or [alternativeName](#page-81-2) shall match the name of the AUTOSAR specification element in a specification that is part

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Common

**Table 6.4: SpecElementReference**

<span id="page-81-3"></span>**[TPS\_STDT\_00104] Referencing Custom Specification Elements** dIf it is required to define custom specification elements that go beyond the AUTOSAR standardized specification elements, then the Description of Data Exchange Points allows the referencing of those descriptions via AUTOSAR [shortName](#page-201-0) path based references. If a reference to a custom Specification Element is defined, then this reference is used for identification of the Specification element. No matching of AUTOSAR defined Specification Elements via [alternativeName](#page-81-2) or [shortName](#page-201-0) applies.c*[\(RS\\_STDT\\_00102,](#page-134-7)*

<span id="page-81-4"></span>**[constr\_2608] Custom extensions shall be part of the [Documentation](#page-180-1) that is referenced by the [Baseline](#page-78-0)** dIf a [SpecElementReference](#page-81-1) references a custom defined specification element, then this specification element shall be part of a [Docu-](#page-180-1)

82 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*[RS\\_STDT\\_00103,](#page-134-8) [RS\\_STDT\\_00106,](#page-134-12) [RS\\_STDT\\_00108,](#page-135-4) [RS\\_STDT\\_00109\)](#page-135-5)*

[mentation](#page-180-1) that is referenced by the [Baseline](#page-78-0) of this Profile.c*()*

String 0..1 attr Alternative name of a specification element if its name

contains spaces.

doesn't fit into the shortName. E.g. because the name

of the revision of the standard that is specified in [Baseline](#page-78-0).c*()*

*Note* This is a reference to a specification element in the Autosar standard.

*Base ARObject*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1) Subclasses [DataFormatElementReference](#page-90-0)*, *[SpecElementScope](#page-83-1) Attribute Type Mult. Kind Note*

<span id="page-81-0"></span>**6.2.3 Referencing Custom Specification Elements**

the rules of [Identifier](#page-41-2).c*()*

See also example [B.16.](#page-144-2)

<span id="page-81-2"></span>alternative Name

*Class SpecElementReference* (abstract)

<span id="page-81-1"></span>Patterns

> Identifiable SdgElementWithGid

> > Identifiable Paginateable Traceable

> > > Identifiable Paginateable

StructuredReq + appliesTo: StandardNameEnum [0..\*]

+ date: DateTime + importance: String + issuedBy: String + type: String

Identifiable Paginateable TraceableText

SdgClass

+ extendsMetaClass: MetaClassName [0..1]

TraceableText

SpecElementScope DocumentElementScope

MultilanguageReferrable Traceable

0..1

+sdgConstraint 0..\*

+ caption: Boolean [0..1]

+constraint 0..1

**Figure 6.7: Referencing Custom Defined Constraints and Special Data Groups**

+documentElementScope

0..\*

+customDocumentElement

ARElement

**Figure 6.8: Referencing elements in custom specifications**

83 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

UploadableDesignElement Documentation

+customDocumentation 0..1

SpecificationDocumentScope

+sdgClass 0..1

DataFormatElementScope RestrictionWithSeverity

DataFormatElementScope RestrictionWithSeverity

SdgTailoring

ConstraintTailoring

SpecificationScope SpecElementScope

0..\*

+specificationDocumentScope

See also example [B.16.](#page-144-2)

MultiLanguageOverviewParagraph

«atpMixed» DocumentationBlock

<span id="page-83-0"></span>**6.2.4 Scoping of Specification Elements**

SpecElementScope

SpecElementReference + alternativeName: String [0..1]

MultilanguageReferrable Identifiable + category: CategoryString [0..1] + uuid: String [0..1]

> +introduction 0..1

**Figure 6.9: Scoping of Specification Elements**

<span id="page-83-3"></span>**[TPS\_STDT\_00124] Purpose of [SpecElementScope](#page-83-1)** dFor all AUTOSAR specification elements and custom functionality a Data Exchange Point describes if a referenced specification element is relevant for the Data Exchange Point. If [inScope](#page-83-2)==true, then the specification element is relevant. (e.g. a requirement needs to be fulfilled, a constraint is enabled, an attribute shall exist, ...). If [inScope](#page-83-2)==false, then the specification element is not relevant. (e.g. a requirement does not apply, a constraint is disabled, it is not relevant if an attribute exists, ...)c*[\(RS\\_STDT\\_00103,](#page-134-8) [RS\\_STDT\\_00106,](#page-134-12) [RS\\_-](#page-135-4)*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Common

*Note* This class defines if a specification element is relevant within the context of this data exchange point.

<span id="page-83-2"></span>inScope Boolean 0..1 attr indicates, if a specification element is relevant for this

**Table 6.5: SpecElementScope**

84 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

data exchange point. It is relevant if inScope==true. It is

not relevant or don't care if inScope=false.

*Base ARObject*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*, *[SpecElementReference](#page-81-1) Subclasses [DataFormatElementScope](#page-90-1)*, [DocumentElementScope,](#page-96-1) [SpecificationDocumentScope](#page-96-2)

+desc 0..1

+ inScope: Boolean [0..1]

*[STDT\\_00108,](#page-135-4) [RS\\_STDT\\_00109\)](#page-135-5)*

*Class SpecElementScope* (abstract)

*Attribute Type Mult. Kind Note*

<span id="page-83-1"></span>Patterns

«enumeration» SeverityEnum

RestrictionWithSeverity + severity: SeverityEnum

> «enumeration» FullBindingTimeEnum blueprintDerivationTime systemDesignTime codeGenerationTime preCompileTime linkTime postBuild

«primitive» Limit + intervalType: IntervalTypeEnum [0..1]

«enumerati... IntervalTypeEnum

Attributes + closed + open

 info warning error

0..\*

**Figure 6.10: Tailoring of Data Format Elements**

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

**Figure 6.11: Restrictions with Severity**

85 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-84-0"></span>**6.2.5 Tailoring of Data Format Elements**

SpecElementScope

DataFormatElementReference

SpecElementReference + alternativeName: String [0..1]

Identifiable

DataFormatElementScope +restriction

+ variation: Boolean [0..1]

+ inScope: Boolean [0..1]

RestrictionWithSeverity + severity: SeverityEnum

> «enumerati... SeverityEnum info warning error

<span id="page-85-2"></span>**[TPS\_STDT\_00126] Definition: Data Format Elements** dData Format Elements are Meta-Classes, Meta-Attributes, Constraints and Special Data Group Definitions that have direct impact on the AUTOSAR data exchange for-

<span id="page-85-4"></span>**[TPS\_STDT\_00186] Scope and Restrictions of Data Format Elements** dA [DataFormatElementScope](#page-90-1) defines if a Data Format Element is relevant for the Data Exchange Point. If [inScope](#page-83-2) == true then restrictions with severity specify

<span id="page-85-6"></span>**[TPS\_STDT\_00172] Purpose of [RestrictionWithSeverity](#page-85-0)** dA [Restriction-](#page-85-0)[WithSeverity](#page-85-0) defines constraints on the model. The severity describes the severity

<span id="page-85-5"></span>**[TPS\_STDT\_00173] Purpose of [ValueRestrictionWithSeverity](#page-86-0)** dA [ValueR](#page-86-0)[estrictionWithSeverity](#page-86-0) defines constraints on the value of a simple attribute

<span id="page-85-3"></span>**[TPS\_STDT\_00174] Purpose of [MultiplicityRestrictionWithSeverity](#page-86-1)** dA [MultiplicityRestrictionWithSeverity](#page-86-1) specifies the valid number of occurrences of an element in the current context.c*[\(RS\\_STDT\\_00106,](#page-134-12) [RS\\_STDT\\_00110\)](#page-135-8)*

<span id="page-85-7"></span>**[TPS\_STDT\_00175] Purpose of [VariationRestrictionWithSeverity](#page-87-0)** dA [VariationRestrictionWithSeverity](#page-87-0) specifies constraints on the usage of vari-

<span id="page-85-8"></span>**[TPS\_STDT\_00176] Context specific Tailoring** dThe tailoring of a Meta Class can

• conditions that depend for instance on attribute values (e.g. the value of

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Common

*Note* A restriction that has a severity. The severity describes the severity level that is reported in case the

*Subclasses* [ConstraintTailoring,](#page-116-2) [MultiplicityRestrictionWithSeverity,](#page-86-1) [SdgTailoring,](#page-117-2) [UnresolvedReferenceRestriction](#page-221-1) [WithSeverity,](#page-221-1) [ValueRestrictionWithSeverity,](#page-86-0) [VariationRestrictionWithSeverity](#page-87-0)

<span id="page-85-1"></span>severity [SeverityEnum](#page-86-2) 1 attr Severity level that is reported in case the restriction is

**Table 6.6: RestrictionWithSeverity**

86 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

violated.

additional constraints and their severity.c*[\(RS\\_STDT\\_00106,](#page-134-12) [RS\\_STDT\\_00114\)](#page-135-6)*

level that is reported in case the restriction is violated.c*[\(RS\\_STDT\\_00114\)](#page-135-6)*

mat.c*[\(RS\\_STDT\\_00106,](#page-134-12) [RS\\_STDT\\_00114\)](#page-135-6)*

(string, integer, float).c*[\(RS\\_STDT\\_00113\)](#page-135-7)*

*Class RestrictionWithSeverity* (abstract)

restriction is violated.

*Attribute Type Mult. Kind Note*

<span id="page-85-0"></span>Patterns

optionally depend on

"category")

*Base ARObject*

c*[\(RS\\_STDT\\_00125\)](#page-136-0)*

ation and on the valid binding times.c*[\(RS\\_STDT\\_00125\)](#page-136-0)*

• the role by which an object is aggregated or referenced and

*Enumeration* **SeverityEnum**

*Literal Description*

*Note* Definition of severity levels. *Aggregated by [RestrictionWithSeverity](#page-85-0)*[.severity](#page-85-1)

*Class* **ValueRestrictionWithSeverity**

FormatTailoring

evaluate to true.

*Class AbstractValueRestriction* (abstract)

*Class* **MultiplicityRestrictionWithSeverity**

FormatTailoring

*Base ARObject*

*Aggregated by* [PrimitiveAttributeTailoring](#page-110-0)[.valueRestriction](#page-110-1)

error Something is not right. High risk of interoperability issues. **Tags:** atp.EnumerationLiteralIndex=2

<span id="page-86-2"></span>**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

*Base ARObject*, *[AbstractValueRestriction](#page-86-3)*, *[RestrictionWithSeverity](#page-85-0)*

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint

warning Something might be wrong depending on the context. Medium risk of interoperability issues.

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* Specifies valid values of primitive data types. A value is valid if all rules defined by this ValueRestriction

<span id="page-86-3"></span>**Table 6.8: ValueRestrictionWithSeverity**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ModelRestrictionTypes *Note* Restricts primitive values. A value is valid if all rules that are defined by this restriction evaluate to true.

<span id="page-86-7"></span><span id="page-86-5"></span>max [Limit](#page-195-2) 0..1 attr Specifies the upper bounds for numeric values. maxLength PositiveInteger 0..1 attr Specifies the maximum number of characters of textual

<span id="page-86-8"></span><span id="page-86-6"></span>min [Limit](#page-195-2) 0..1 attr Specifies the lower bounds for numeric values. minLength PositiveInteger 0..1 attr Specifies the minimal number of characters of textual

<span id="page-86-4"></span>pattern RegularExpression 0..1 attr Defines the exact sequence of characters that are

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* Restriction that specifies the valid number of occurrences of an element in the current context.

*Base ARObject*, *[AbstractMultiplicityRestriction](#page-87-1)*, *[RestrictionWithSeverity](#page-85-0)*

**Table 6.9: AbstractValueRestriction**

5

87 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

values.

values.

<span id="page-86-1"></span>acceptable.

*Subclasses* [PrimitiveAttributeCondition,](#page-103-0) *SdgAbstractPrimitiveAttribute*, [ValueRestrictionWithSeverity](#page-86-0)

<span id="page-86-0"></span>**Table 6.7: SeverityEnum**

info Something was found that is worth mentioning. Low risk of interoperability issues.

occur. If this primitive attribute is not set, then the object

occur. If this primitive attribute is not set, then there is no

restricted. Note: The use of 'upperMultiplicityInfinite' and

limit with respect to the maximum occurrence.

<span id="page-87-0"></span>'upperMultiplicity' is mutual exclusive.

**Tags:** xml.sequenceOffset=20

4

<span id="page-87-1"></span>**Table 6.10: MultiplicityRestrictionWithSeverity**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ModelRestrictionTypes *Note* Restriction that specifies the valid number of occurrences of an element in the current context.

<span id="page-87-5"></span>lowerMultiplicity PositiveInteger 0..1 attr Specifies the minimal number of times an object shall

upperMultiplicity PositiveInteger 0..1 attr Specifies the maximum number of times an object may

**Table 6.11: AbstractMultiplicityRestriction**

<span id="page-87-2"></span>**Table 6.12: VariationRestrictionWithSeverity**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ModelRestrictionTypes

[FullBindingTimeEnum](#page-88-1) \* attr List of valid binding times.

*Subclasses* SdgAggregationWithVariation, SdgForeignReferenceWithVariation, SdgPrimitiveAttributeWithVariation,

5

88 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* Defines constraints on the usage of variation and on the valid binding times.

*Note* Defines constraints on the usage of variation and on the valid binding times.

*Aggregated by [AttributeTailoring](#page-108-1)*[.variationRestriction,](#page-108-3) *[ClassTailoring](#page-101-0)*[.variationRestriction](#page-102-1)

*Base ARObject*, *[AbstractVariationRestriction](#page-87-2)*, *[RestrictionWithSeverity](#page-85-0)*

*Attribute Type Mult. Kind Note* – – – – –

[VariationRestrictionWithSeverity](#page-87-0) *Attribute Type Mult. Kind Note*

*Class AbstractVariationRestriction* (abstract)

*Base ARObject*

<span id="page-87-3"></span>validBinding Time

is optional.

<span id="page-87-4"></span>Boolean 0..1 attr This explicitly specifies, that the upper multiplicity is NOT

*Aggregated by [AttributeTailoring](#page-108-1)*[.multiplicityRestriction,](#page-108-2) *[ClassTailoring](#page-101-0)*[.multiplicityRestriction](#page-102-0)

*Subclasses [AttributeCondition](#page-101-1)*, [MultiplicityRestrictionWithSeverity,](#page-86-1) *SdgAttribute*

*Class* **MultiplicityRestrictionWithSeverity**

*Class AbstractMultiplicityRestriction* (abstract)

*Class* **VariationRestrictionWithSeverity**

FormatTailoring

*Base ARObject*

<span id="page-87-6"></span>upperMultiplicity Infinite

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

4

<span id="page-88-1"></span>**Table 6.13: AbstractVariationRestriction**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ModelRestrictionTypes

*Note* This enumeration specifies the BindingTimes that can be used in AUTOSAR models.

The point in time when an object is created from a blueprint.

• Only code for the selected variant(s) is actually generated.

linkTime Configure what is included in object code, and what is omitted Based on which variant(s) are selected

postBuild PostBuild is the binding time which is bound latest at startup of the ECU. In other words this is everything between creation of the executable program and startup of the ECU.

preCompileTime This is typically the C-Preprocessor. Exclude parts of the code from the compilation process, e.g.,

• SWC Prototypes and the Connections between SWCprototypes.

**Table 6.14: FullBindingTimeEnum**

The Serialized Profile of Data Exchange Point is the ARXML Description of a Profile of Data Exchange Points. This ARXML representation

89 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

• Designing the Communication Matrix and Data Mapping

E.g. for modules that are delivered as object code (as opposed to those that are delivered as source

because they are not required for the selected variant, because they are incompatible with the selected variant, because they require resources that are not present in the selected variant. Object code is only generated for the selected variant(s). The code that is excluded at this stage code will

• Coding by hand, based on requirements document. • Tool based code generation, e.g. from a model.

Point at this location.

**Tags:** xml.sequenceOffset=10

<span id="page-88-2"></span>variation Boolean 0..1 attr Defines if the AUTOSAR model may define a Variation

*Class AbstractVariationRestriction* (abstract)

*Aggregated by [AbstractVariationRestriction](#page-87-2)*[.validBindingTime](#page-87-3)

**Tags:** atp.EnumerationLiteralIndex=0

• The model may contain variants.

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=4

**Tags:** atp.EnumerationLiteralIndex=5

• Software Component types (PortInterfaces).

• ECUs and interconnecting Networks

**Tags:** atp.EnumerationLiteralIndex=1

not be available at later stages. **Tags:** atp.EnumerationLiteralIndex=3

• Designing the Topology

*Enumeration* **FullBindingTimeEnum**

code)

systemDesignTime • Designing the VFB.

<span id="page-88-0"></span>**6.2.6 Effective vs. Serialized Profile**

<span id="page-88-3"></span>**[TPS\_STDT\_00105] Serialized Profile** d

*Literal Description*

blueprintDerivation

codeGeneration

Time

Time

shall explicitly specify the parts of a Profile that deviate from the default values. It may explicitly specify values that do not deviate from the default values.c*[\(RS\\_STDT\\_00120\)](#page-135-9)*

The Effective Profile of Data Exchange Point is a logical representation

• a tailoring and restrictions for each Meta Class and Attribute,

of a dedicated AUTOSAR revision. It is calculated by applying the default values that are described in section 8.5 whenever the given profile does not explicitly specify a

[desc](#page-191-2) and [introduction](#page-191-0) of the [SpecElementScope](#page-83-1) objects can be used to docu-

A [DocumentElementScope](#page-96-1) can reference multiple [DataFormatElementRefer](#page-90-0)[ence](#page-90-0)s in order to document that it is the rationale for the referenced tailorings.c*[\(RS\\_-](#page-135-10)*

90 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

ment why something is in scope or tailored in a specific way.c*[\(RS\\_STDT\\_00115\)](#page-135-10)*

• a scope for all AUTOSAR Specifications and their elements and

(see section [6.5\)](#page-119-4)

of a Profile that provides

Constraint, etc.

value.c*[\(RS\\_STDT\\_00120\)](#page-135-9)*

For details see section [6.5.](#page-119-4)

*[STDT\\_00115\)](#page-135-10)*

<span id="page-89-0"></span>**6.2.7 Documentation of Rationales**

<span id="page-89-3"></span>**[TPS\_STDT\_00170] Local documentation of Rationale** d

<span id="page-89-2"></span>**[TPS\_STDT\_00168] Share documentation of Rationale** d

<span id="page-89-1"></span>**[TPS\_STDT\_00106] Effective Profile** d

> RestrictionWithSeverity ConstraintTailoring

SpecElementScope

AttributeTailoring RestrictionWithSeverity

SdgTailoring

DataFormatElementScope

<span id="page-90-0"></span>**Figure 6.12: Shared Rationale**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Common

<span id="page-90-1"></span>**Table 6.15: DataFormatElementReference**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* This class specifies if a Meta Class, Meta Attribute, Constraint or SdgDef is relevant for the Data

*Base ARObject*, *[DataFormatElementReference](#page-90-0)*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*, *[Spec](#page-81-1)*

**Table 6.16: DataFormatElementScope**

91 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Note* Superclass of all references to specification elements that have direct impact on the data exchange

format (Meta-Classes, Meta-Attributes, constraints, SdgDefs) *Base ARObject*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*, *[SpecElementReference](#page-81-1)*

SpecElementReference DataFormatElementReference

+tailoring 0..\*

SpecElementScope DocumentElementScope

ClassTailoring

ConcreteClassTailoring + validationRoot: Boolean [0..1]

ClassTailoring AbstractClassTailoring

Patterns

*Class DataFormatElementReference* (abstract)

*Subclasses* [AbstractClassTailoring,](#page-100-0) *[DataFormatElementScope](#page-90-1) Attribute Type Mult. Kind Note* – – – – –

*Class DataFormatElementScope* (abstract)

FormatTailoring

Exchange Point.

*[ElementReference](#page-81-1)*, *[SpecElementScope](#page-83-1)*

*Attribute Type Mult. Kind Note* – – – – –

*Subclasses [AttributeTailoring](#page-108-1)*, [ConcreteClassTailoring,](#page-102-2) [ConstraintTailoring,](#page-116-2) [SdgTailoring](#page-117-2)

<span id="page-91-0"></span>**6.2.8 Validation Semantics**

in [\[6\]](#page-8-5).

[Handling](#page-110-2).

c*[\(RS\\_STDT\\_00111\)](#page-135-11)*

AUTOSAR Model with a profile assumes that:

• Variation is bound (temporarily).

<span id="page-91-2"></span>**[TPS\_STDT\_00127] Validation Environment** dThe evaluation of the compliance of an

• The model is loaded and merged according to the splitable rules as defined

• Default values that are standardized by AUTOSAR are applied according to the strategy defined in [PrimitiveAttributeTailoring](#page-110-0).[defaultValue-](#page-110-2)

<span id="page-91-1"></span>**[TPS\_STDT\_00129] Semantics of [DataFormatElementScope](#page-90-1) with [in-](#page-83-2)[Scope](#page-83-2)==true** dIf [inScope](#page-83-2) of [DataFormatElementScope](#page-90-1) is true then all attached restrictions are enabled otherwise they are disabled. E.g. If a meta class is out of scope, then the AUTOSAR model may contain an instance of that meta class. However this instance is not subject of validation.c*[\(RS\\_STDT\\_00106,](#page-134-12) [RS\\_STDT\\_00121\)](#page-135-3)*

Figure [6.13](#page-92-0) visualizes the semantics of the scope of [DataFormatElementScope](#page-90-1).

AUTOSAR Model

x

in Scope

x

in Scope out of Scope

<span id="page-92-0"></span>**Figure 6.13: Example of AUTOSAR Model with Scoping.**

<span id="page-92-1"></span>**[TPS\_STDT\_00130] Navigation strategy for validation** dThe evaluation of the restrictions that are enabled or implied by the profile focuses on the subset of the AUTOSAR Model that is reachable from one or more validationRoot objects using the following navigation strategy. In contrast to the scoping based on meta classes and attributes as described in [\[TPS\\_STDT\\_00129\]](#page-91-1) this navigation strategy allows to collect all objects in the current model that are actually used directly or indirectly by the instances of [Con](#page-102-2)[creteClassTailoring](#page-102-2)s with [inScope](#page-83-2)==true. E.g. It can be used to differentiate interfaces that are used from interfaces that are not used. Interfaces that are not used

• Start with an instance of a Meta-Class that is specified as a root element for the validation ([ConcreteClassTailoring](#page-102-2).[validationRoot](#page-103-1)==true). If there are more than one validationRoot elements, then the validating tool should support

93 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

the selection of one or more elements that are subject of validation.

may contain errors while interfaces that are used should be valid.

x

x

x

instance of Class

reference

aggregation or attribute

• Follow the aggregations if the following preconditions evaluate to true:

1. The aggregation is in scope and the aggregation is not explicitly excluded ([AggregationTailoring](#page-112-1).[inScope](#page-83-2)==true AND [AggregationTailor-](#page-112-1)

[ing](#page-112-1).[multiplicityRestriction](#page-108-2).[upperMultiplicity](#page-87-4)!=0) AND

([ConcreteClassTailoring](#page-102-2).[inScope](#page-83-2)==true AND [Concrete-](#page-102-2)[ClassTailoring](#page-102-2).[multiplicityRestriction](#page-108-2).[upperMultiplic-](#page-87-4)

([ReferenceTailoring](#page-114-1).[inScope](#page-83-2)==true AND [ReferenceTailoring](#page-114-1)[.](#page-108-2)

([ConcreteClassTailoring](#page-102-2).[inScope](#page-83-2)==true AND [Concrete-](#page-102-2)[ClassTailoring](#page-102-2).[multiplicityRestriction](#page-108-2).[upperMultiplic-](#page-87-4)

2. The aggregated object is in scope and it is not explicitly excluded

[multiplicityRestriction](#page-108-2).[upperMultiplicity](#page-87-4)!=0) AND

Figure [6.14](#page-94-1) shows an example of the application of the aforementioned navigation

94 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

2. The referneced object is in scope and and not explicitly excluded

• Follow the references if the following preconditions evaluate to true:

1. The reference is in scope and it is not explicitly excluded

[ity](#page-87-4)!=0)

[ity](#page-87-4)!=0)

c*[\(RS\\_STDT\\_00107\)](#page-135-12)*

strategy.

AUTOSAR Model

validationRoot

0..0 0..0

x

in scope but not reachable

0..0

0..0

**Figure 6.14: Example of AUTOSAR Model with Scoping (Elements that are reachable**

<span id="page-94-2"></span>**[TPS\_STDT\_00156] Purpose of [SpecificationScope](#page-95-0)** dThe [Specification-](#page-95-0)[Scope](#page-95-0) specifies the subset of AUTOSAR Specifications and AUTOSAR specification elements that is relevant for this [DataExchangePoint](#page-77-0).c*[\(RS\\_STDT\\_-](#page-134-7)*

<span id="page-94-3"></span>**[TPS\_STDT\_00188] Purpose of [SpecificationDocumentScope](#page-96-2)** dThe [Speci](#page-96-2)[ficationDocumentScope](#page-96-2) if an AUTOSAR or custom specification is in scope of this [DataExchangePoint](#page-77-0). Autosar specifications are identified by their title. Custom specifications are referenced by [SpecificationDocumentScope](#page-96-2).[customDoc-](#page-96-3)

95 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

in Scope

x

in scope and reachable

x

out of scope

x

x

instance of Class

<span id="page-94-1"></span>reference

**during validation are marked green)**

<span id="page-94-0"></span>**6.3 Scoping of Specifications**

*[00102,](#page-134-7) [RS\\_STDT\\_00103\)](#page-134-8)* (See [6.15\)](#page-95-1)

[umentation](#page-96-3).c*[\(RS\\_STDT\\_00102,](#page-134-7) [RS\\_STDT\\_00103\)](#page-134-8)*

aggregation or attribute

<span id="page-95-3"></span>**[TPS\_STDT\_00187] Purpose of [DocumentElementScope](#page-96-1)** dThe [DocumentEle](#page-96-1)[mentScope](#page-96-1) specifies if an element in an AUTOSAR or custom specification is relevant for this [DataExchangePoint](#page-77-0). Elements of Autosar Specifications are identified by their Id (e.g. TPS\_STDT\_00187) that is composed according to [\[TPS\\_STDT\\_00042\]](#page-20-0) or its name if the specification element is a SPEM Work Definition or SPEM Work Product in the Methodology specification [\[17\]](#page-8-16). Custom elements are referenced by [DocumentElementScope](#page-96-1).[customDocumentElement](#page-96-4).c*[\(RS\\_STDT\\_00102,](#page-134-7) [RS\\_-](#page-134-8)*

<span id="page-95-2"></span>**[TPS\_STDT\_00123] Guidance on how to specify [SpecificationDocu](#page-96-2)[mentScope](#page-96-2) and [DocumentElementScope](#page-96-1)** dWhen specifying the [Specifi](#page-96-2)[cationDocumentScope](#page-96-2)s and [DocumentElementScope](#page-96-1)s of a Data Exchange Point then the author should focus on Autosar Specifcations and Specification Elements that describe the current status of the data and on the description of how the data will be used after data exchange.c*[\(RS\\_STDT\\_00102,](#page-134-7) [RS\\_STDT\\_00103\)](#page-134-8)*

For example, a Profile of Data Exchange Point should refer to the Autosar Specification "Methodology" [\[17\]](#page-8-16) and should refer to a deliverable. Additionally, it should describe which follow-up activities are intended to be performed based

However, the author does not need to describe how the deliverable was produced.

SpecificationDocumentScope

<span id="page-95-0"></span>**Figure 6.15: Overview SpecificationScope**

5

96 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-95-1"></span>0..\*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchange

CommonPatterns::SpecElementScope

+documentElementScope

0..\*

CommonPatterns:: SpecElementReference + alternativeName: String [0..1]

Identifiable

+ inScope: Boolean [0..1]

DocumentElementScope +specificationDocumentScope

*[STDT\\_00103\)](#page-134-8)*

on that deliverable.

SpecificationScope

*Class* **SpecificationScope**

*Base ARObject*

Point::SpecificationScope

*Aggregated by* [DataExchangePoint.](#page-77-0)[specificationScope](#page-77-3)

*Note* Specification of the relevant subset of Autosar specifications.

\* aggr The Autosar or custom specifications that contain that are considered in this Data Exchange Point.

\* aggr An element with a name or ID that is specified in the

\* ref Data Format Element that is implied by this element in the specification. Used to share one rationale for more

Specification Document.

definition or activity is in scope of this data exchange point. The DocumentElementScope may reference all specification elements that have a name or ID. The only exception are Meta Classes, Meta Attribute and constraints which are handled in the Data Format Tailoring section of the Profile of Data Exchange

Elements of Autosar specification documents are referenced via their ID (requirement, specification

[Traceable](#page-220-0) 0..1 ref Reference to a custom defined specification element.

tailorings.

4

<span id="page-96-2"></span>**Table 6.17: SpecificationScope**

*Note* Represents a standardized or custom specification document such as Software Component Template,

*Base ARObject*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*, *[SpecElementReference](#page-81-1)*, *[SpecElement](#page-83-1)*

<span id="page-96-3"></span>[Documentation](#page-180-1) 0..1 ref reference to a custom defined specification.

<span id="page-96-1"></span>**Table 6.18: SpecificationDocumentScope**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchange

items) or name (deliverable, artifact, task definition or activity)

*Note* Specifies if a specification element such as a requirement, specification, deliverable, artifact, task

*Base ARObject*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*, *[SpecElementReference](#page-81-1)*, *[SpecElement](#page-83-1)*

**Table 6.19: DocumentElementScope**

97 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchange

Main Requirements, Specification of Communication, etc. Autosar specifications are referenced via their title.

*Class* **SpecificationScope**

[Scope](#page-96-2)

*Class* **SpecificationDocumentScope**

*[Scope](#page-83-1)*

<span id="page-96-6"></span>[Scope](#page-96-1)

*Class* **DocumentElementScope**

Point.

*[Scope](#page-83-1)*

tailoring [DataFormatElement](#page-90-0)

<span id="page-96-0"></span>**6.3.1 Addition Constraints**

[Reference](#page-90-0)

<span id="page-96-5"></span>specification Document Scope

custom Documentation

<span id="page-96-4"></span>custom Document Element

None

document ElementScope

*Attribute Type Mult. Kind Note*

[SpecificationDocument](#page-96-2)

Point::SpecificationScope

*Aggregated by* [SpecificationScope](#page-95-0)[.specificationDocumentScope](#page-96-5) *Attribute Type Mult. Kind Note*

[DocumentElement](#page-96-1)

Point::SpecificationScope

*Aggregated by* [SpecificationDocumentScope.](#page-96-2)[documentElementScope](#page-96-6) *Attribute Type Mult. Kind Note*

> DataFormatElementScope AttributeTailoring

DataFormatElementScope RestrictionWithSeverity SdgTailoring

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

0..\*

+constraintTailoring

0..\*

+multiplicityRestriction

+variationRestriction

+sdgTailoring 0..\*

+constraintTailoring

0..1

+attributeTailoring

0..\*

0..1

<span id="page-97-0"></span>**6.4 Tailoring of Data Format Elements**

Scope) of the data exchange point.

• Declaration of completeness

*[00116,](#page-135-13) [RS\\_STDT\\_00123\)](#page-136-1)*

DataFormatTailoring

point. This includes:

<span id="page-97-1"></span>**[TPS\_STDT\_00157] Purpose of [DataFormatTailoring](#page-179-2)** dThe [DataFormatTai](#page-179-2)[loring](#page-179-2) tailors the AUTOSAR Data Exchange Format for a specific data exchange

• Identification if meta-classes, attributes, constraints, or SDGs are relevant (in-

• Restriction of multiplicities, attribute values and use of variation

• Declaration on how to handle AUTOSAR defined default values

• Definition of the start element and navigation strategy during validation

+variationRestriction

+multiplicityRestriction

c*[\(RS\\_STDT\\_00106,](#page-134-12) [RS\\_STDT\\_00107,](#page-135-12) [RS\\_STDT\\_00108,](#page-135-4) [RS\\_STDT\\_00109,](#page-135-5) [RS\\_-](#page-135-8) [STDT\\_00110,](#page-135-8) [RS\\_STDT\\_00111,](#page-135-11) [RS\\_STDT\\_00113,](#page-135-7) [RS\\_STDT\\_00114,](#page-135-6) [RS\\_STDT\\_-](#page-135-13)*

0..1

0..1

+classContent 0..\*

DataFormatElementScope ConcreteClassTailoring + validationRoot: Boolean [0..1]

**Figure 6.16: Overview of DataFormatTailoring**

98 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

Identifiable ClassContentConditional

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

• Specification of severities in case a rule is violated

• Specification of the structure of Special Data Group

ClassTailoring

DataFormatElementReference AbstractClassTailoring

+classTailoring 0..\*

<span id="page-98-0"></span>**6.4.1 Tailoring of Classes**

<span id="page-98-3"></span>**[TPS\_STDT\_00145] Purpose of [ClassTailoring](#page-101-0)** dThe [ClassTailoring](#page-101-0) tailors a Meta-Class with respect to the relevant attributes, applicable constraints, number of

<span id="page-98-2"></span>**[TPS\_STDT\_00109] AUTOSAR Standardized Concrete Meta-Classes** dAUTOSAR standardized concrete meta-classes are specified by concrete UML classes (abstract=false) that are not representing primitive types (no stereotype «primitive», «enumeration») in the AUTOSAR MetaModel [\[18\]](#page-9-0), sub-packages "M2::AUTOSAR DataFor-

The reference is established via the name of the UML classes.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

The reference is established via the name of the UML classes.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

all reachable instances of the class.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

<span id="page-98-5"></span>**[TPS\_STDT\_00177] Global [ClassTailoring](#page-101-0)** d[ClassTailoring](#page-101-0)s that are directly contained by [DataFormatTailoring](#page-179-2) are global [ClassTailoring](#page-101-0)s. If a global [ConcreteClassTailoring](#page-102-2) is [inScope](#page-83-2) then its tailorings and restrictions apply for

<span id="page-98-6"></span>**[TPS\_STDT\_00178] Role Specific [ClassTailoring](#page-101-0)** d[ClassTailoring](#page-101-0)s that are contained by [AggregationTailoring](#page-112-1).[typeTailoring](#page-112-2) or [ReferenceTailor](#page-114-1)[ing](#page-114-1).[typeTailoring](#page-114-2) are context specific [ClassTailoring](#page-101-0)s. Their tailorings and

• the object in the AUTOSAR model is aggregated or referenced by the specified

<span id="page-98-7"></span>**[TPS\_STDT\_00179] Conditional [ClassTailoring](#page-101-0)** dThe content model of a metaclass is tailored via one or more [ClassContentConditional](#page-102-3)s. Multiple [Class-](#page-102-3)

<span id="page-98-8"></span>**[TPS\_STDT\_00180] Invariant Content Model** dIf [condition](#page-102-4) does not exist, then the tailorings and restrictions defined by this [ClassContentConditional](#page-102-3) shall be

99 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[ContentConditional](#page-102-3)s may apply for a single object.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

applied for all instances within the current context.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

<span id="page-98-4"></span>**[TPS\_STDT\_00146] AUTOSAR Standardized Abstract Meta-Classes** dAUTOSAR standardized abstract meta-classes are specified by abstract UML classes (abstract=true) that are not representing primitive types (no stereotype «primitive», «enumeration») in the AUTOSAR Meta Model [\[18\]](#page-9-0), sub-packages "M2::AUTOSAR DataFor-

occurances, use of variation and the extensibility via Sdgs.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

<span id="page-98-1"></span>**6.4.1.1 Description**

mat" or "M2::MSR".

mat" or "M2::MSR".

restrictions are applicable if

role.

c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

• [inScope](#page-83-2) == true AND

See also examples [B.17,](#page-147-0) [B.18](#page-148-1) and [B.19.](#page-149-1)

> Identifiable SdgElementWithGid

> > Identifiable Paginateable Traceable RequirementsTracing:: TraceableText

+constraint 0..1

SpecialDataDef::SdgClass

+sdgClass 0..1

DataFormatElementScope AttributeTailoring

+multiplicityRestriction

+variationRestriction

0..1

0..1

+attributeTailoring

+constraintTailoring

+sdgTailoring 0..\*

0..\*

0..\*

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

DataFormatElementScope RestrictionWithSeverity SdgTailoring

+ extendsMetaClass: MetaClassName [0..1]

+sdgConstraint 0..\*

+ caption: Boolean [0..1]

<span id="page-99-0"></span>**[TPS\_STDT\_00181] Conditional Content Model** dIf [condition](#page-102-4) is defined, then the restrictions defined by this [ClassContentConditional](#page-102-3) shall apply if that condition

> Identifiable ClassContentConditional

> > AbstractCondition

+condition 0..1

AttributeCondition TextualCondition

+ text: String

**Figure 6.17: Overview of ClassTailoring**

100 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

AbstractMultiplicityRestriction

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

evaluates to true.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

DataFormatElementScope ConcreteClassTailoring + validationRoot: Boolean [0..1]

+multiplicityRestriction

+variationRestriction

0..1

0..1

+classContent 0..\*

See also example [B.20.](#page-151-1)

DataFormatElementReference AbstractClassTailoring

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

+multiplicityRestriction

+variationRestriction

+subAttributeTailoring 0..\*

0..1

0..1

+reference 1

PrimitiveAttributeTailoring + defaultValueHandling: DefaultValueApplicationStrategyEnum [0..1]

PrimitiveAttributeCondition

<span id="page-100-0"></span>**Figure 6.18: Overview of ClassContentConditional**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[ClassTailoring](#page-101-0)*, *[DataFormatElementReference](#page-90-0)*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*,

*Aggregated by* [AggregationTailoring.](#page-112-1)[typeTailoring,](#page-112-2) [DataFormatTailoring](#page-179-2)[.classTailoring,](#page-179-3) [ReferenceTailoring](#page-114-1)[.typeTailoring](#page-114-2)

**Table 6.20: AbstractClassTailoring**

101 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

+attribute 1

AbstractMultiplicityRestriction AttributeCondition

AbstractCondition

+condition 0..1

+condition 1

> TextualCondition + text: String

*Class* **AbstractClassTailoring**

FormatTailoring

*Note* Tailoring of abstract classes in the AUTOSAR meta-model

*[Referrable](#page-201-1)*, *[SpecElementReference](#page-81-1)*

*Attribute Type Mult. Kind Note* – – – – –

InvertCondition AbstractValueRestriction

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

*Base ARObject*

FormatTailoring

*Subclasses* [AbstractClassTailoring,](#page-100-0) [ConcreteClassTailoring](#page-102-2)

*Attribute Type Mult. Kind Note*

FormatTailoring

*Base ARObject*

<span id="page-101-2"></span>FormatTailoring

*Note* A premise upon which the fulfillment of an agreement depends

*Subclasses [AttributeCondition](#page-101-1)*, [InvertCondition,](#page-103-2) [TextualCondition](#page-104-1) *Aggregated by* [ClassContentConditional.](#page-102-3)[condition,](#page-102-4) [InvertCondition](#page-103-2)[.condition](#page-103-3)

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

<span id="page-101-3"></span>**Table 6.21: AbstractCondition**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

<span id="page-101-4"></span>aggregation [AggregationTailoring](#page-112-1) 1 ref The aggregation that has to be accepted by the

*Base ARObject*, *[AbstractCondition](#page-101-2)*, *[AbstractMultiplicityRestriction](#page-87-1)*, *[AttributeCondition](#page-101-1)*

*Aggregated by* [ClassContentConditional.](#page-102-3)[condition,](#page-102-4) [InvertCondition](#page-103-2)[.condition](#page-103-3)

*Base ARObject*, *[AbstractCondition](#page-101-2)*, *[AbstractMultiplicityRestriction](#page-87-1)*

*Aggregated by* [ClassContentConditional.](#page-102-3)[condition,](#page-102-4) [InvertCondition](#page-103-2)[.condition](#page-103-3)

*Attribute Type Mult. Kind Note* – – – – –

*Subclasses* [AggregationCondition,](#page-101-3) [PrimitiveAttributeCondition,](#page-103-0) [ReferenceCondition](#page-103-4)

*Attribute Type Mult. Kind Note*

*Note* The AggregationCondition evaluates to true, if the referenced aggregation is accepted by all rules of this

<span id="page-101-1"></span>**Table 6.22: AggregationCondition**

<span id="page-101-0"></span>**Table 6.23: AttributeCondition**

*Note* The ClassTailoring is an abstract class that allows the tailoring of its attributes, applicable constraints and

*Aggregated by* [AggregationTailoring.](#page-112-1)[typeTailoring,](#page-112-2) [DataFormatTailoring](#page-179-2)[.classTailoring,](#page-179-3) [ReferenceTailoring](#page-114-1)[.typeTailoring](#page-114-2)

5

102 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* The AttributeCondition evaluates to true, if the referenced attribute is accepted by all rules of this

restrictions of this AggregationCondition

4

<span id="page-102-3"></span>**Table 6.24: ClassTailoring**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* Specifies the valid content of the class. The content can optionally depend on a condition. (E.g. value of

<span id="page-102-4"></span>condition [AbstractCondition](#page-101-2) 0..1 aggr The rules on the content of this class are enabled if the

<span id="page-102-8"></span>sdgTailoring [SdgTailoring](#page-117-2) \* aggr Specification of the applicable Special Data Group

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[ClassTailoring](#page-101-0)*, *[DataFormatElementReference](#page-90-0)*, *[DataFormatElementScope](#page-90-1)*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*, *[SpecElementReference](#page-81-1)*, *[SpecElementScope](#page-83-1) Aggregated by* [AggregationTailoring.](#page-112-1)[typeTailoring,](#page-112-2) [DataFormatTailoring](#page-179-2)[.classTailoring,](#page-179-3) [ReferenceTailoring](#page-114-1)[.typeTailoring](#page-114-2)

5

103 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-102-2"></span>**Table 6.25: ClassContentConditional**

\* aggr Specifies the accepted / not accepted content of the

**Tags:** xml.sequenceOffset=30

0..1 aggr Specifies the multiplicity of the class in the current

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

condition validates to true. **Tags:** xml.sequenceOffset=10

by this Meta Classes

0..1 aggr Specifies restrictions on the usage of variant handling. **Tags:** xml.sequenceOffset=20

ContentConditional

context.

[AttributeTailoring](#page-108-1) \* aggr Tailorings of the owned and inherited attributes of this Meta Classes

[ConstraintTailoring](#page-116-2) \* aggr Specification of tailorings of Constraints of that are owned

class. All rules apply that fullfill the condition of the Class

*Class ClassTailoring* (abstract)

<span id="page-102-5"></span>[Conditional](#page-102-3)

<span id="page-102-1"></span>[Severity](#page-87-0)

*Class* **ClassContentConditional**

*Aggregated by [ClassTailoring](#page-101-0)*[.classContent](#page-102-5)

*Class* **ConcreteClassTailoring**

FormatTailoring *Note* Tailoring of concrete meta classes.

*Attribute Type Mult. Kind Note*

FormatTailoring

attribute 'category')

*Base ARObject*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

<span id="page-102-0"></span>[MultiplicityRestriction](#page-86-1) [WithSeverity](#page-86-1)

[VariationRestrictionWith](#page-87-0)

classContent [ClassContent](#page-102-3)

multiplicity Restriction

variation Restriction

<span id="page-102-6"></span>attribute Tailoring

<span id="page-102-7"></span>constraint Tailoring

for validation. I.e.: The validation starts at an object of this concrete Meta-Class and continues by following all aggregations and references that are in scope of this

4

<span id="page-103-1"></span>validationRoot Boolean 0..1 attr Specification if this concrete Meta-Class is a root element

<span id="page-103-2"></span>**Table 6.26: ConcreteClassTailoring**

<span id="page-103-0"></span>**Table 6.27: InvertCondition**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* The PrimitiveAttributeCondition evaluates to true, if the referenced primitive attribute is accepted by all

*Base ARObject*, *[AbstractCondition](#page-101-2)*, *[AbstractMultiplicityRestriction](#page-87-1)*, *[AbstractValueRestriction](#page-86-3)*, *[AttributeCondition](#page-101-1)*

<span id="page-103-4"></span>**Table 6.28: PrimitiveAttributeCondition**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* The ReferenceCondition evaluates to true, if the referenced reference is accepted by all rules of this

<span id="page-103-6"></span>reference [ReferenceTailoring](#page-114-1) 1 ref The reference that has to be accepted by the restrictions

**Table 6.29: ReferenceCondition**

104 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Base ARObject*, *[AbstractCondition](#page-101-2)*, *[AbstractMultiplicityRestriction](#page-87-1)*, *[AttributeCondition](#page-101-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

Data Exchange Point.

**Tags:** xml.sequenceOffset=10

1 ref The primitive attribute that has to be accepted by the restrictions of this PrimitiveAttributeCondition

of this ReferenceCondition

*Class* **ConcreteClassTailoring**

*Class* **InvertCondition**

FormatTailoring *Note* inverts the nested condition *Base ARObject*, *[AbstractCondition](#page-101-2)*

*Class* **PrimitiveAttributeCondition**

<span id="page-103-5"></span>attribute [PrimitiveAttribute](#page-110-0)

*Class* **ReferenceCondition**

[Tailoring](#page-110-0)

FormatTailoring

condition.

FormatTailoring

rules of this condition.

*Aggregated by* [ClassContentConditional.](#page-102-3)[condition,](#page-102-4) [InvertCondition](#page-103-2)[.condition](#page-103-3)

*Aggregated by* [ClassContentConditional.](#page-102-3)[condition,](#page-102-4) [InvertCondition](#page-103-2)[.condition](#page-103-3)

*Aggregated by* [ClassContentConditional.](#page-102-3)[condition,](#page-102-4) [InvertCondition](#page-103-2)[.condition](#page-103-3)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

<span id="page-103-3"></span>condition [AbstractCondition](#page-101-2) 1 aggr The inverted condition

*Attribute Type Mult. Kind Note*

*Class* **TextualCondition**

<span id="page-104-1"></span>FormatTailoring

*Aggregated by* [ClassContentConditional.](#page-102-3)[condition,](#page-102-4) [InvertCondition](#page-103-2)[.condition](#page-103-3)

*Attribute Type Mult. Kind Note*

true for [AggregationCondition](#page-101-3).[aggregation](#page-101-4):

language. *Base ARObject*, *[AbstractCondition](#page-101-2)*

<span id="page-104-0"></span>**6.4.1.2 Additional Constraints**

class).c*()*

c*()*

c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

text String 1 attr Human language description of the condition.

*Note* Specifies additional conditions for one or more model elements. The condition is described using human

**Table 6.30: TextualCondition**

<span id="page-104-2"></span>**[constr\_2612] [shortName](#page-201-0) of [ConcreteClassTailoring](#page-102-2) shall match the name of an AUTOSAR specified concrete meta-class** d[shortName](#page-201-0) of [Concrete-](#page-102-2)[ClassTailoring](#page-102-2) shall match the name of an AUTOSAR specified concrete meta-

<span id="page-104-3"></span>**[constr\_2613][shortName](#page-201-0) of [AbstractClassTailoring](#page-100-0) shall match the name of an AUTOSAR specified abstract meta-class** d[shortName](#page-201-0) of [AbstractClassTai](#page-100-0)[loring](#page-100-0) shall match the name of an AUTOSAR specified abstract meta-class).c*()*

<span id="page-104-4"></span>**[constr\_2614] [PrimitiveAttributeCondition](#page-103-0).[attribute](#page-103-5) shall reference invariant owned [PrimitiveAttributeTailoring](#page-110-0), only** dThe following conditions

• The referenced [PrimitiveAttributeTailoring](#page-110-0) is owned by an [ClassCon](#page-102-3)[tentConditional](#page-102-3) that has no [condition](#page-102-4) (invariant class content) **AND**

• The [ClassContentConditional](#page-102-3) that owns the referenced [PrimitiveAt](#page-110-0)[tributeTailoring](#page-110-0) and the [ClassContentConditional](#page-102-3) that owns this [PrimitiveAttributeCondition](#page-103-0) are owned by the same [ClassTailoring](#page-101-0).

<span id="page-104-5"></span>**[constr\_2615] [AggregationCondition](#page-101-3).[aggregation](#page-101-4) shall reference invariant owned [AggregationTailoring](#page-112-1), only** dThe following conditions need to evaluate to

• The referenced [AggregationTailoring](#page-112-1) is owned by an [ClassContentCon-](#page-102-3)

• The [ClassContentConditional](#page-102-3) that owns the referenced [Aggregation-](#page-112-1)[Tailoring](#page-112-1) and the [ClassContentConditional](#page-102-3) that owns this [Aggrega-](#page-101-3)

105 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[ditional](#page-102-3) that has no [condition](#page-102-4) (invariant class content) **AND**

[tionCondition](#page-101-3) are owned by the same [ClassTailoring](#page-101-0).

need to evaluate to true for [PrimitiveAttributeCondition](#page-103-0).[attribute](#page-103-5):

<span id="page-105-5"></span>**[constr\_2616] [ReferenceCondition](#page-103-4).[reference](#page-103-6) shall reference invariant owned [ReferenceTailoring](#page-114-1), only** dThe following conditions need to evaluate to

• The referenced [ReferenceTailoring](#page-114-1) is owned by an [ClassContentCon-](#page-102-3)

• The [ClassContentConditional](#page-102-3) that owns the referenced [ReferenceTai](#page-114-1)[loring](#page-114-1) and the [ClassContentConditional](#page-102-3) that owns this [ReferenceCon-](#page-103-4)

<span id="page-105-6"></span>**[constr\_2617] [ClassTailoring](#page-101-0).[variationRestriction](#page-102-1) only applicable for «atpVariation» classes** dIf the tailored meta class is not marked with stereotype «atpVariation» then [ClassTailoring](#page-101-0).[variationRestriction](#page-102-1) shall not be defined.c

<span id="page-105-3"></span>**[TPS\_STDT\_00163] Validation Semantics of [ConcreteClassTailoring](#page-102-2)** dIf [Con](#page-102-2)[creteClassTailoring](#page-102-2).[inScope](#page-83-2) = true then the restrictions that are defined for this class are evaluated. If the restrictions are violated then a validation message with the

<span id="page-105-4"></span>**[TPS\_STDT\_00182] Validation Semantics of [AbstractClassTailoring](#page-100-0)** d[Ab](#page-100-0)[stractClassTailoring](#page-100-0)s may be used in order to define restrictions that shall apply

<span id="page-105-2"></span>**[TPS\_STDT\_00107] Validation Semantics of global [ConcreteClassTailoring](#page-102-2)[.](#page-102-0)**

If the [ConcreteClassTailoring](#page-102-2) is directly aggregated by [DataFormatTailor](#page-179-2)[ing](#page-179-2).[classTailoring](#page-179-3) and [ConcreteClassTailoring](#page-102-2).[validationRoot](#page-103-1)==true then the [MultiplicityRestrictionWithSeverity](#page-86-1) is evaluated for all instances of the concrete meta class in the context of the complete model (not only the reachable elements). This evaluation can happen before the set of reachable elements is

Example [6.2](#page-105-1) specifies a [ConcreteClassTailoring](#page-102-2) of a class that is used as [val](#page-103-1)[idationRoot](#page-103-1) element. The Validation semantics is: the complete model shall contain

106 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[ditional](#page-102-3) that has no [condition](#page-102-4) (invariant class content) **AND**

[dition](#page-103-4) are owned by the same [ClassTailoring](#page-101-0).

<span id="page-105-0"></span>**6.4.1.3 Additional Validation Semantics for Reachable Elements**

specified severity shall be created.c*[\(RS\\_STDT\\_00106,](#page-134-12) [RS\\_STDT\\_00121\)](#page-135-3)*

**[multiplicityRestriction](#page-102-0) with [validationRoot](#page-103-1)==true** d

for all instances of this class.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

calculated.c*[\(RS\\_STDT\\_00106,](#page-134-12) [RS\\_STDT\\_00123\)](#page-136-1)*

**<SHORT-NAME>**MyExchangePointSystem**</SHORT-NAME>**

**<SHORT-NAME>**System**</SHORT-NAME>**

exactly one System.

**<!-- -->**

<span id="page-105-1"></span>**<DATA-EXCHANGE-POINT>**

**<DESC>**

**<DATA-FORMAT-TAILORING> <CLASS-TAILORINGS>**

**<CONCRETE-CLASS-TAILORING>**

true for [ReferenceCondition](#page-103-4).[reference](#page-103-6):

c*()*

*()*

**<L-2 L=**"EN"**>**The complete model shall contain exactly one 'System'

**</L-2>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**Listing 6.2: Example of Multiplicity Restriction of class that is used as validation root**

<span id="page-106-1"></span>**[TPS\_STDT\_00108] Validation Semantics of global [ConcreteClassTailoring](#page-102-2)[.](#page-102-0)**

If the [ConcreteClassTailoring](#page-102-2) is directly aggregated by [DataFormatTailor](#page-179-2)[ing](#page-179-2).[classTailoring](#page-179-3) and [ConcreteClassTailoring](#page-102-2).[validationRoot](#page-103-1)==false then the [MultiplicityRestrictionWithSeverity](#page-86-1) is evaluated for each instance of a reference and aggregation individually. I.e. for all reachable instances of references and all reachable instances of aggregations that have a type which is identical to the tailored meta class, the number of referenced / contained objects which are an instance of the tailored meta class is determined and evaluated with respect to

Example [6.3](#page-106-0) specifies a [ConcreteClassTailoring](#page-102-2) of a class that is not used as

The validation semantics of the example is: In the set of reachable elements no instances of references to FlexrayFrames are allowed. Additionally, not instances of

Note that FlexrayFrames might exist in parts of the model that are not reachable

**<VALIDATION-ROOT>**true**</VALIDATION-ROOT>**

**[multiplicityRestriction](#page-102-0) with [validationRoot](#page-103-1)==false** d

the [MultiplicityRestrictionWithSeverity](#page-86-1).c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

aggregations that contain FlexrayFrames are allowed.

**<SHORT-NAME>**MyExchangePointFlexray**</SHORT-NAME>**

**<SHORT-NAME>**FlexrayFrame**</SHORT-NAME>**

The set of reachable elements shall not contain

Note that FlexrayFrames might exist in parts of the model that are not reachable from the validation root element. **</L-2>**

107 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**</DESC>**

**</CLASS-TAILORINGS> </DATA-FORMAT-TAILORING>**

**</DATA-EXCHANGE-POINT>**

[validationRoot](#page-103-1) element.

<span id="page-106-0"></span>**<DATA-EXCHANGE-POINT>**

**<DESC>**

any FlexrayFrames.

**</DESC>**

**<DATA-FORMAT-TAILORING> <CLASS-TAILORINGS>**

**<!-- -->**

from selected validation root elements.

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE>**

**<L-2 L=**"EN"**>**

**element**

**<MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING>**

**</CLASS-TAILORINGS> </DATA-FORMAT-TAILORING>**

[WithSeverity](#page-86-1).c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

<span id="page-107-0"></span>**6.4.2 Tailoring of Attributes**

<span id="page-107-1"></span>**6.4.2.1 Description**

**</DATA-EXCHANGE-POINT>**

**element**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**0**</UPPER-MULTIPLICITY>**

**Listing 6.3: Example of Multiplicity Restriction of class that is not used as validation root**

<span id="page-107-2"></span>**[TPS\_STDT\_00113] Validation Semantics of [AbstractClassTailoring](#page-100-0).[multi](#page-102-0)[plicityRestriction](#page-102-0)** dIf the [AbstractClassTailoring](#page-100-0) is directly aggregated by [DataFormatTailoring](#page-179-2).[classTailoring](#page-179-3) then the [MultiplicityRestric](#page-86-1)[tionWithSeverity](#page-86-1) is evaluated for each instance of a reference and aggregation individually. I.e. for all reachable instances of references and all reachable instances of aggregations which have a type which is a sub class of the tailored meta class, the number of referenced / contained objects which are an instance of the tailored meta class is determined and evaluated with respect to the [MultiplicityRestriction-](#page-86-1)

<span id="page-107-3"></span>**[TPS\_STDT\_00144] Purpose of [AttributeTailoring](#page-108-1)** dThe [AttributeTailor](#page-108-1)[ing](#page-108-1) specifies if an owned or inherited AUTOSAR Attribute is in scope and defines

108 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

which restrictions have to be considered.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

**<VALIDATION-ROOT>**false**</VALIDATION-ROOT>**

AbstractVariationRestriction RestrictionWithSeverity VariationRestrictionWithSeverity

PrimitiveAttributeTailoring + defaultValueHandling: DefaultValueApplicationStrategyEnum [0..1]

0..1 aggr Multiplicity restriction of the attribute

**Tags:** xml.sequenceOffset=10

0..1 aggr Restrictions on the usage of variant handling. **Tags:** xml.sequenceOffset=20

AbstractMultiplicityRestriction RestrictionWithSeverity MultiplicityRestrictionWithSeverity

DataFormatElementScope AttributeTailoring

+attributeTailoring 0..\*

+multiplicityRestriction

+variationRestriction

+subAttributeTailoring 0..\*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[DataFormatElementReference](#page-90-0)*, *[DataFormatElementScope](#page-90-1)*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1) [Referrable](#page-196-1)*, *[Referrable](#page-201-1)*, *[SpecElementReference](#page-81-1)*, *[SpecElementScope](#page-83-1)*

**Table 6.31: AttributeTailoring**

<span id="page-108-4"></span>**[constr\_2618] ShortName of AttributeTailoring shall match owned or inherited attributes** dThe [shortName](#page-201-0) shall match the name of an attribute that is owned or inherited by the AUTOSAR meta-class which is identified by the [ClassTailoring](#page-101-0)

<span id="page-108-5"></span>**[constr\_2619] No [AttributeTailoring](#page-108-1) for Derived or Abstract Attributes** dNo [AttributeTailoring](#page-108-1)s are allowed for Attributes that are marked with

109 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-108-1"></span>**Figure 6.19: Overview of AttributeTailoring**

0..1

0..1

Identifiable ClassContentConditional

ReferenceTailoring

*Subclasses* [AggregationTailoring,](#page-112-1) [PrimitiveAttributeTailoring,](#page-110-0) [ReferenceTailoring](#page-114-1)

AggregationTailoring

*Class AttributeTailoring* (abstract)

*Note* Tailoring of Attributes

multiplicity Restriction

variation Restriction FormatTailoring

*Aggregated by* [ClassContentConditional.](#page-102-3)[attributeTailoring](#page-102-6)

<span id="page-108-2"></span>[MultiplicityRestriction](#page-86-1) [WithSeverity](#page-86-1)

[VariationRestrictionWith](#page-87-0)

<span id="page-108-3"></span>[Severity](#page-87-0)

<span id="page-108-0"></span>**6.4.2.2 Additional Constraints**

that owns this [AttributeTailoring](#page-108-1).c*()*

stereotypes <<atpDerived>> or <<atpAbstract>>.c*()*

*Attribute Type Mult. Kind Note*

See [TPS\_GST\_00022] and [TPS\_GST\_00023] in [\[6\]](#page-8-5) for more details about the stereo-

<span id="page-109-7"></span>**[constr\_2624] [AttributeTailoring](#page-108-1).[variationRestriction](#page-108-3) only applicable for «atpVariation» attributes** dIf the tailored attribute is not marked with stereotype «atpVariation» then [AttributeTailoring](#page-108-1).[variationRestriction](#page-108-3) shall not be

<span id="page-109-6"></span>**[TPS\_STDT\_00159] Semantics of Attribute that is in Scope** dIf [AttributeTai](#page-108-1)[loring](#page-108-1).[inScope](#page-83-2) = true then the restrictions defined for the [AttributeTailoring](#page-108-1)

<span id="page-109-3"></span>**[TPS\_STDT\_00114] [MultiplicityRestrictionWithSeverity](#page-86-1) in the context**

• The [MultiplicityRestrictionWithSeverity](#page-86-1) that is aggregated via [AggregationTailoring](#page-112-1).[multiplicityRestriction](#page-108-2) evaluates the total

• The [MultiplicityRestrictionWithSeverity](#page-86-1) that is aggregated via [Ref](#page-114-1)[erenceTailoring](#page-114-1).[multiplicityRestriction](#page-108-2) evaluates the total number

• The [MultiplicityRestrictionWithSeverity](#page-86-1) that is aggregated via [ClassTailoring](#page-101-0).[multiplicityRestriction](#page-102-0) evaluates the total number of aggregated or referenced elements that are an instance of the tailored class per

<span id="page-109-4"></span>**[TPS\_STDT\_00142] Purpose of [PrimitiveAttributeTailoring](#page-110-0)** dThe [Prim](#page-110-0)[itiveAttributeTailoring](#page-110-0) specifies if a owned or inherited Primitive Attribute is in scope. Additionally, it defines the handling of AUTOSAR specified de-

<span id="page-109-5"></span>**[TPS\_STDT\_00143] AUTOSAR Standardized Primitive Attributes of Meta-Class** dWithin the context of a given AUTOSAR meta-class all inherited and owned primitive

110 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**of [ClassTailoring](#page-101-0) vs. [AggregationTailoring](#page-112-1)/[ReferenceTailoring](#page-114-1)** d

number of contained elements per instance of the tailored aggregation.

of referenced elements per instance of the tailored reference.

See also [\[TPS\\_STDT\\_00108\]](#page-106-1), [\[TPS\\_STDT\\_00112\]](#page-113-3) and example [B.17](#page-147-0)

<span id="page-109-0"></span>**6.4.2.3 Additional Validation Semantics for Reachable Elements**

types <<atpDerived>> and <<atpAbstract>>.

apply.c*[\(RS\\_STDT\\_00106,](#page-134-12) [RS\\_STDT\\_00121\)](#page-135-3)*

instance of aggregation or reference.

<span id="page-109-1"></span>**6.4.3 Tailoring of Primitive Attributes**

fault values.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

<span id="page-109-2"></span>**6.4.3.1 Description**

defined.c*()*

> RestrictionWithSeverity ValueRestrictionWithSeverity

AbstractValueRestriction

+ maxLength: PositiveInteger [0..1]

+ minLength: PositiveInteger [0..1] + pattern: RegularExpression [0..1]

+ max: Limit [0..1]

+ min: Limit [0..1]

attributes that are not marked with <<atpDerived>> or <<atpAbstract>> may be tailored. The reference to the primitive attribute is established via the name of the

Note: In the context of this specification a primitive attribute is a UML property that has a type that is marked with a stereotype <<primitive>> or <<enumeration>>.

RestrictionWithSeverity

RestrictionWithSeverity

+valueRestriction 0..1

0..1 attr Specification of how to handle AUTOSAR defined default

\* aggr Tailors the attribute of a <<primitive>> data type.

MultiplicityRestrictionWithSeverity

AbstractVariationRestriction + validBindingTime: FullBindingTimeEnum [0..\*]

+ variation: Boolean [0..1]

<span id="page-110-0"></span>**Figure 6.20: Tailoring of Primitive Attributes**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* Tailoring of primitive attributes. Primitive attributes are attributes that have a type which is marked by the

**Table 6.32: PrimitiveAttributeTailoring**

111 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

values.

0..1 aggr The restriction of the attribute value.

*Base ARObject*, *[AttributeTailoring](#page-108-1)*, *[DataFormatElementReference](#page-90-0)*, *[DataFormatElementScope](#page-90-1)*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*, *[SpecElementReference](#page-81-1)*, *[SpecElementScope](#page-83-1)*

*Aggregated by* [ClassContentConditional.](#page-102-3)[attributeTailoring,](#page-102-6) [PrimitiveAttributeTailoring.](#page-110-0)[subAttributeTailoring](#page-110-3)

AbstractMultiplicityRestriction + lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

VariationRestrictionWithSeverity

primitive attribute.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

PrimitiveAttributeTailoring + defaultValueHandling: DefaultValueApplicationStrategyEnum [0..1]

+subAttributeTailoring 0..\*

stereotype <<primitive>> or <<enumeration>>

*Attribute Type Mult. Kind Note*

[DefaultValueApplication](#page-111-4) [StrategyEnum](#page-111-4)

<span id="page-110-1"></span>[PrimitiveAttribute](#page-110-0) [Tailoring](#page-110-0)

valueRestriction [ValueRestrictionWith](#page-86-0) [Severity](#page-86-0)

+variationRestriction

+multiplicityRestriction

0..1

0..1

«enumeration» DefaultValueApplicationStrategyEnum

*Class* **PrimitiveAttributeTailoring**

FormatTailoring

 noDefault defaultIfRevisionUpdate defaultIfUndefined

<span id="page-110-2"></span>defaultValue Handling

<span id="page-110-3"></span>subAttribute Tailoring

DataFormatElementScope AttributeTailoring

*Enumeration* **DefaultValueApplicationStrategyEnum**

<span id="page-111-4"></span>FormatTailoring

*Literal Description*

<span id="page-111-0"></span>**6.4.3.2 Additional Constraints**

No additional validation semantics.

<span id="page-111-2"></span>**6.4.4 Tailoring of Aggregations**

<span id="page-111-3"></span>**6.4.4.1 Description**

*[STDT\\_00106\)](#page-134-12)*

*[STDT\\_00106\)](#page-134-12)*

defaultIfRevision Update

validation or processing. *Aggregated by* [PrimitiveAttributeTailoring](#page-110-0)[.defaultValueHandling](#page-110-2)

> further validation or processing. **Tags:** atp.EnumerationLiteralIndex=1

> **Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=0

tribute of the Meta-Class in the referenced Baseline.c*()*

<span id="page-111-1"></span>**6.4.3.3 Additional Validation Semantics for Reachable Elements**

noDefault do not apply the AUTOSAR defined default value

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* Enumeration that describes how to handle AUTOSAR defined default values. If the strategy requires

defaultIfUndefined If the AUTOSAR model does not explicitly specify a value, then the apply the AUTOSAR defined

**Table 6.33: DefaultValueApplicationStrategyEnum**

<span id="page-111-7"></span>**[constr\_2620] [shortName](#page-201-0) of [PrimitiveAttributeTailoring](#page-110-0) shall be a primitive attribute in the referenced Baseline** dThe [shortName](#page-201-0) of [PrimitiveAt](#page-110-0)[tributeTailoring](#page-110-0) shall match the name of an AUTOSAR specified primitive at-

<span id="page-111-5"></span>**[TPS\_STDT\_00140] Purpose of [AggregationTailoring](#page-112-1)** dThe [Aggregation-](#page-112-1)[Tailoring](#page-112-1) specifies if an owned or inherited Aggregation is in scope.c*[\(RS\\_-](#page-134-12)*

<span id="page-111-6"></span>**[TPS\_STDT\_00141] AUTOSAR Standardized Aggregations of Meta-Class** dWithin the context of a given AUTOSAR meta-class all inherited and owned aggregations that are not marked with <<atpDerived>> or <<atpAbstract>> may be tailored.c*[\(RS\\_-](#page-134-12)*

112 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

default value before further validation or processing.

application of the AUTOSAR defined default value, then the value shall be added before further

If the AUTOSAR model is older than the Baseline of the Data Exchange Point and the older version did not yet support the attribute, then the AUTOSAR defined default value SHALL be applied before

AbstractVariationRestriction RestrictionWithSeverity

AbstractMultiplicityRestriction RestrictionWithSeverity

MultiplicityRestrictionWithSeverity

VariationRestrictionWithSeverity

+variationRestriction 0..1

contained by this aggregation.

+variationRestriction

<span id="page-112-1"></span>**Figure 6.21: Tailoring of Aggregations**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[AttributeTailoring](#page-108-1)*, *[DataFormatElementReference](#page-90-0)*, *[DataFormatElementScope](#page-90-1)*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*, *[SpecElementReference](#page-81-1)*, *[SpecElementScope](#page-83-1)*

<span id="page-112-2"></span>typeTailoring [ClassTailoring](#page-101-0) \* aggr Local class tailoring which is applied if the content is

**Table 6.34: AggregationTailoring**

<span id="page-112-3"></span>**[constr\_2621] The [shortName](#page-201-0) of [AggregationTailoring](#page-112-1) shall match the name of an AUTOSAR specified aggregation of the meta-class** dThe [shortName](#page-201-0) of [Ag](#page-112-1)[gregationTailoring](#page-112-1) shall match the name of an AUTOSAR specified aggregation

113 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

0..1

+multiplicityRestriction 0..1

0..1

Note: In the context of this specification an aggregation is a UML property that has a type that is NOT marked with a stereotype «primitive» or «enumeration» and aggrega-

+multiplicityRestriction

DataFormatElementScope

Identifiable ClassContentConditional

AttributeTailoring

ClassTailoring

+classContent 0..\*

+attributeTailoring 0..\*

AggregationTailoring

*Note* Tailoring of aggregations in the AUTOSAR meta-model

*Attribute Type Mult. Kind Note*

tion=AggegationKind::composite.

*Class* **AggregationTailoring**

<span id="page-112-0"></span>**6.4.4.2 Additional Constraints**

of the meta-class).c*()*

FormatTailoring

*Aggregated by* [ClassContentConditional.](#page-102-3)[attributeTailoring](#page-102-6)

+typeTailoring 0..\*

<span id="page-113-0"></span>**6.4.4.3 Additional Validation Semantics for Reachable Elements**

[tyRestrictionWithSeverity](#page-86-1).c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

See also example [B.18.](#page-148-1)

<span id="page-113-2"></span>**6.4.5.1 Description**

<span id="page-113-1"></span>**6.4.5 Tailoring of References**

tion=AggregationKind::none.

<span id="page-113-3"></span>**[TPS\_STDT\_00112] Validation Semantics of [ClassTailoring](#page-101-0).[multiplici](#page-102-0)[tyRestriction](#page-102-0) in the context of [AggregationTailoring](#page-112-1).[typeTailoring](#page-112-2)** d If the [ClassTailoring](#page-101-0) is directly aggregated by [AggregationTailoring](#page-112-1).[type-](#page-112-2)[Tailoring](#page-112-2) then the [MultiplicityRestrictionWithSeverity](#page-86-1) is evaluated for each instance the tailored aggregation individually. I.e. for each instance of the tailored aggregation, the number of contained objects which are an instance of the tailored meta class is determined and evaluated with respect to the [Multiplici-](#page-86-1)

<span id="page-113-4"></span>**[TPS\_STDT\_00138] Purpose of [ReferenceTailoring](#page-114-1)** dThe [ReferenceTailor](#page-114-1)[ing](#page-114-1) specifies if an owned or inherited Reference is in scope.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

<span id="page-113-5"></span>**[TPS\_STDT\_00139] AUTOSAR Standardized References of Meta-Class** dWithin the context of a given AUTOSAR Meta-Class all inherited and owned references that are not marked with <<atpDerived>> or <<atpAbstract>> may be tailored. The reference to the reference is established via the name of the reference.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

Note: in the context of this specification a reference is a UML property that has a type that is NOT marked with a stereotype «primitive» or «enumeration» and aggrega-

AbstractVariationRestriction RestrictionWithSeverity

RestrictionWithSeverity

AbstractMultiplicityRestriction RestrictionWithSeverity

MultiplicityRestrictionWithSeverity

VariationRestrictionWithSeverity

+variationRestriction 0..1

+multiplicityRestriction 0..1

0..1

+multiplicityRestriction

+unresolvedReferenceRestriction

<span id="page-114-1"></span>**Figure 6.22: Tailoring of References**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[AttributeTailoring](#page-108-1)*, *[DataFormatElementReference](#page-90-0)*, *[DataFormatElementScope](#page-90-1)*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*, *[SpecElementReference](#page-81-1)*, *[SpecElementScope](#page-83-1)*

typeTailoring [ClassTailoring](#page-101-0) \* aggr Local class tailoring for content that is referenced by this

**Table 6.35: ReferenceTailoring**

<span id="page-114-4"></span>**[constr\_2622] The [shortName](#page-201-0) of [ReferenceTailoring](#page-114-1) shall match the name of an AUTOSAR specified reference of the meta-class** dThe [shortName](#page-201-0) of [Ref](#page-114-1)[erenceTailoring](#page-114-1) shall match the name of an AUTOSAR specified reference of the

115 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

reference.

0..1 aggr Specifies the severity of unresolved references.

+variationRestriction

0..1

0..1

UnresolvedReferenceRestrictionWithSeverity

DataFormatElementScope

Identifiable ClassContentConditional

AttributeTailoring

+attributeTailoring 0..\*

+classContent 0..\*

ClassTailoring

+typeTailoring 0..\*

*Class* **ReferenceTailoring**

unresolved Reference Restriction

meta-class).c*()*

FormatTailoring *Note* Tailoring of Non-Containment References.

*Aggregated by* [ClassContentConditional.](#page-102-3)[attributeTailoring](#page-102-6)

<span id="page-114-3"></span><span id="page-114-2"></span>[UnresolvedReference](#page-221-1) [RestrictionWithSeverity](#page-221-1)

<span id="page-114-0"></span>**6.4.5.2 Additional Constraints**

*Attribute Type Mult. Kind Note*

ReferenceTailoring

> Identifiable Paginateable Traceable

RequirementsTracing:: TraceableText

+constraint

0..1

<span id="page-115-0"></span>**6.4.5.3 Additional Validation Semantics for Reachable Elements**

[tyRestrictionWithSeverity](#page-86-1).c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

DataFormatTailoring ClassTailoring

+classTailoring 0..\*

+constraintTailoring

0..\*

*[\(RS\\_STDT\\_00121\)](#page-135-3)*

See also example [B.17.](#page-147-0)

<span id="page-115-2"></span>**6.4.6.1 Description**

[Point](#page-77-0).c*[\(RS\\_STDT\\_00108\)](#page-135-4)*

<span id="page-115-1"></span>**6.4.6 Tailoring of Constraints**

<span id="page-115-5"></span>**[TPS\_STDT\_00169] Handling of unresolved references** dIf a reachable object defines an unresolved reference that is referenced by this [ReferenceTailoring](#page-114-1) then the [unresolvedReferenceRestriction](#page-114-3) specifies the severity of this violation.c

<span id="page-115-3"></span>**[TPS\_STDT\_00119] Validation Semantics of [ClassTailoring](#page-101-0).[multiplici](#page-102-0)[tyRestriction](#page-102-0) in the context of [ReferenceTailoring](#page-114-1).[typeTailoring](#page-114-2)** d If the [ClassTailoring](#page-101-0) is directly aggregated by [ReferenceTailoring](#page-114-1).[type-](#page-114-2)[Tailoring](#page-114-2) then the [MultiplicityRestrictionWithSeverity](#page-86-1) is evaluated for each instance of the tailored reference individually. I.e. for each instance of the tailored reference, the number of referenced objects which are an instance of the tailored meta class is determined and evaluated with respect to the [Multiplici-](#page-86-1)

<span id="page-115-4"></span>**[TPS\_STDT\_00147] Purpose of [ConstraintTailoring](#page-116-2)** dThe [ConstraintTai](#page-116-2)[loring](#page-116-2) specifies if the referenced Constraint is enabled for this [DataExchange-](#page-77-0)

Identifiable

**Figure 6.23: Tailoring of Constraints**

116 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

DataFormatElementScope RestrictionWithSeverity ConstraintTailoring

ClassContentConditional

+classContent 0..\*

+constraintTailoring 0..\*

*Class* **ConstraintTailoring**

<span id="page-116-0"></span>**6.4.6.2 Additional Constraints**

*[\(RS\\_STDT\\_00108,](#page-135-4) [RS\\_STDT\\_00121\)](#page-135-3)*

*[00108,](#page-135-4) [RS\\_STDT\\_00121\)](#page-135-3)*

evaluation of the constraint:

correct trigger.

*[STDT\\_00108,](#page-135-4) [RS\\_STDT\\_00121\)](#page-135-3)*

none

<span id="page-116-2"></span>FormatTailoring

not in scope, then the constraint is disabled.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[DataFormatElementReference](#page-90-0)*, *[DataFormatElementScope](#page-90-1)*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

constraint [TraceableText](#page-221-0) 0..1 ref Reference to custom specification of constraint.

*Aggregated by* [ClassContentConditional.](#page-102-3)[constraintTailoring,](#page-102-7) [DataFormatTailoring](#page-179-2)[.constraintTailoring](#page-179-4)

<span id="page-116-1"></span>**6.4.6.3 Additional Validation Semantics for Reachable Elements**

<span id="page-116-3"></span>**[TPS\_STDT\_00125] Trigger for Evaluation of Constraints** d

*Note* Tailoring of constraints. If a constraint is in scope, then the severity defines its Error Severity Level. If it is

**Table 6.36: ConstraintTailoring**

<span id="page-116-4"></span>**[TPS\_STDT\_00164] Semantics of a Constraint that is out of Scope** dIf [Con](#page-116-2)[straintTailoring](#page-116-2).[inScope](#page-83-2) = false then the referenced constraint is disabled.c

<span id="page-116-5"></span>**[TPS\_STDT\_00165] Semantics of Constraint that is in Scope** dIf [Constraint-](#page-116-2)[Tailoring](#page-116-2).[inScope](#page-83-2) = true then the referenced constraint is evaluated.c*[\(RS\\_STDT\\_-](#page-135-4)*

The context in which a [ConstraintTailoring](#page-116-2) is specified defines the trigger for the

stances of the tailored meta class which fullfill the condition.

• If a [ConstraintTailoring](#page-116-2) is aggregated via [ClassContentConditional](#page-102-3)[.](#page-102-7) [constraintTailoring](#page-102-7) then the constraint is only evaluated for reachable in-

• If a [ConstraintTailoring](#page-116-2) is aggregated via [DataFormatTailoring](#page-179-2).[con](#page-179-4)[straintTailoring](#page-179-4) then no explicit hint on instances of classes which trigger the evaluation are provided. It is up to the tool implementer to decide on the

Therefore, the author of a Profile of Data Exchange Point should attach [ConstraintTailoring](#page-116-2)s to [ClassTailoring](#page-101-0)s whenever this is possible.c*[\(RS\\_-](#page-135-4)*

117 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*[Referrable](#page-196-1)*, *[Referrable](#page-201-1)*, *[RestrictionWithSeverity](#page-85-0)*, *[SpecElementReference](#page-81-1)*, *[SpecElementScope](#page-83-1)*

Identifiable SdgElementWithGid

SdgClass

+ extendsMetaClass: MetaClassName [0..1]

+ caption: Boolean [0..1]

+sdgClass 0..\*

ARElement

+sdgClass 0..1

SdgDef tags atp.recommendedPackage = SdgDefs

<span id="page-117-2"></span>**Figure 6.24: Tailoring of Usage of Special Data Groups**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Base ARObject*, *[DataFormatElementReference](#page-90-0)*, *[DataFormatElementScope](#page-90-1)*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

<span id="page-117-3"></span>sdgClass [SdgClass](#page-206-2) 0..1 ref Specification of the structure of the Special Data Group. **Table 6.37: SdgTailoring**

118 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*[Referrable](#page-196-1)*, *[Referrable](#page-201-1)*, *[RestrictionWithSeverity](#page-85-0)*, *[SpecElementReference](#page-81-1)*, *[SpecElementScope](#page-83-1)*

<span id="page-117-0"></span>**6.4.7 Tailoring of Special Data Groups**

<span id="page-117-4"></span>**[TPS\_STDT\_00132] Purpose of [SdgTailoring](#page-117-2)** d[SdgTailoring](#page-117-2) specifies if a [Sdg-](#page-206-2)[Class](#page-206-2) (Sdg with a specific gid and structure) may be added to a given MetaClass.c

> DataFormatElementScope RestrictionWithSeverity

*Note* Describes if the referenced Sdg may be attached to the current class.

Identifiable ClassContentConditional

SdgTailoring

+sdgTailoring 0..\*

+classContent 0..\*

ClassTailoring

<span id="page-117-1"></span>**6.4.7.1 Description**

*[\(RS\\_STDT\\_00116\)](#page-135-13)*

*Class* **SdgTailoring**

FormatTailoring

*Aggregated by* [ClassContentConditional.](#page-102-3)[sdgTailoring](#page-102-8)

*Attribute Type Mult. Kind Note*

SdgElementWithGid

SdgAbstractPrimitiveAttribute

AbstractValueRestriction

+ maxLength: PositiveInteger [0..1]

+ minLength: PositiveInteger [0..1] + pattern: RegularExpression [0..1]

+ max: Limit [0..1]

+ min: Limit [0..1]

SdgPrimitiveAttribute

SdgPrimitiveAttributeWithVariation

<span id="page-118-0"></span>**6.4.7.2 Additional Constraints**

*[STDT\\_00121\)](#page-135-3)*

GST\_00422] in [\[6\]](#page-8-5).

+subSdg 0..1

<span id="page-118-5"></span>**[constr\_2623] Referenced [SdgClass](#page-206-2) shall be part of a [SdgDef](#page-206-1) that is referenced by the [Baseline](#page-78-0)** dReferenced [SdgClass](#page-206-2) shall be part of a [SdgDef](#page-206-1) that is referenced

<span id="page-118-4"></span>**[TPS\_STDT\_00167] Semantics of SdgTailoring that is in scope** dIf [SdgTailor](#page-117-2)[ing](#page-117-2).[inScope](#page-83-2) == true then Sdg structure of instance of the tailored class shall be evaluated against the structure that is specified by the referenced [SdgClass](#page-206-2).c*[\(RS\\_-](#page-135-3)*

The Special Data Group Definition [SdgDef](#page-206-1) specifies the structure of special data group extensions. For a quick overview see figure [6.25.](#page-118-3) More detailed information is described in [TPS\_GST\_00374], [TPS\_GST\_00375], [TPS\_GST\_00421] and [TPS\_-

> Identifiable SdgAttribute

AbstractMultiplicityRestriction + lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityInfinite: Boolean [0..1]

SdgElementWithGid

by the [Baseline](#page-78-0) of this Profile of Data Exchange Point.c*()*

<span id="page-118-1"></span>**6.4.7.3 Additional Validation Semantics for Reachable Elements**

<span id="page-118-2"></span>**6.4.8 Description of Special Data Group Definitions**

Identifiable SdgElementWithGid

Identifiable Paginateable Traceable TraceableText +sdgConstraint 0..\*

SdgForeignReference

SdgAbstractForeignReference + destMetaClass: MetaClassName [0..1]

+attribute 0..\* {ordered}

SdgForeignReferenceWithVariation

<span id="page-118-3"></span>+ variation: Boolean [0..1]

**Figure 6.25: Special Data Group Definition**

119 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

AbstractVariationRestriction + validBindingTime: FullBindingTimeEnum [0..\*]

SdgClass

ARElement SdgDef

+ extendsMetaClass: MetaClassName [0..1]

0..1

SdgReference

SdgAggregationWithVariation

SdgElementWithGid

+ caption: Boolean [0..1]

+destSdg

+sdgClass 0..\*

<span id="page-119-0"></span>**6.4.9 Description of Custom Constraints**

Custom constraints are documented as [TraceableText](#page-221-0) with category==CON-

STRAINT\_ITEM as defined in [\[TPS\\_STDT\\_00059\]](#page-19-4) and [\[constr\\_2540\]](#page-19-5)

<span id="page-119-3"></span>**6.4.9.3 Additional Validation Semantics for Reachable Elements**

<span id="page-119-4"></span>**6.5 Default Values in Profiles of Data Exchange Point**

the default values of the latest AUTOSAR releases.

• [inScope](#page-83-2) (see [\[TPS\\_STDT\\_00190\]](#page-120-2))

• [inScope](#page-83-2) (see [\[TPS\\_STDT\\_00195\]](#page-121-2))

c*[\(RS\\_STDT\\_00105,](#page-134-11) [RS\\_STDT\\_00106\)](#page-134-12)*

• [validationRoot](#page-103-1) (see [\[TPS\\_STDT\\_00196\]](#page-120-3))

• [multiplicityRestriction](#page-102-0) (see [\[TPS\\_STDT\\_00197\]](#page-121-0))

• [multiplicityRestriction](#page-108-2) (see [\[TPS\\_STDT\\_00198\]](#page-122-0))

• [variationRestriction](#page-108-3) (see [\[TPS\\_STDT\\_00199\]](#page-123-0))

• [defaultValueHandling](#page-110-2) (see [\[TPS\\_STDT\\_00204\]](#page-124-0))

Additionally, it specifies the default values of [AttributeTailoring](#page-108-1)s:

• [variationRestriction](#page-102-1) (see [\[TPS\\_STDT\\_00200\]](#page-121-1))

This chapter describes rules for default values in Profile of Data Exchange Points which apply if a Profile does not explicitly specify that information. In addition to these rules AUTOSAR provides Baseline Profiles which explicity declare

<span id="page-119-5"></span>**[TPS\_STDT\_00191] Purpose of Baseline Profile of Data Exchange**

A Baseline Profile of Data Exchange Point is a Profile of Data Exchange Point that explicitly models the following default values of [ClassTailor-](#page-101-0)

120 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-119-1"></span>**6.4.9.1 Description**

none

none

**Point** d

[ing](#page-101-0)s:

<span id="page-119-2"></span>**6.4.9.2 Additional Constraints**

<span id="page-120-0"></span>**6.5.1 Default Values in [SpecificationScope](#page-95-0)**

not relevant for the Data Exchange Point.

contained elements.

*[00102,](#page-134-7) [RS\\_STDT\\_00103\)](#page-134-8)*

change Point by default.

dation by default.

*[STDT\\_00106\)](#page-134-12)*

mat.

Specification that contains it.

*[\(RS\\_STDT\\_00102,](#page-134-7) [RS\\_STDT\\_00103\)](#page-134-8)*

<span id="page-120-1"></span>**6.5.2 Default Values in [DataFormatTailoring](#page-179-2)**

<span id="page-120-2"></span>**[TPS\_STDT\_00190] Default Scope of concrete Meta Classes** d

The following rules define the default scope of AUTOSAR Specifications and their

If [SpecificationDocumentScope](#page-96-2).[inScope](#page-83-2) is not explicitly specified for an AUTOSAR Specification then that AUTOSAR Specification is considered as

Default value of [SpecificationDocumentScope](#page-96-2).[inScope](#page-83-2) is false.c*[\(RS\\_STDT\\_-](#page-134-7)*

Default value of [DocumentElementScope](#page-96-1).[inScope](#page-83-2) is [SpecificationDocu](#page-96-2)[mentScope](#page-96-2).[inScope](#page-83-2) of the AUTOSAR Specification that contains the element.c

The following rules define default scope and restrictions with respect to the Data For-

If [ConcreteClassTailoring](#page-102-2).[inScope](#page-83-2) is not explicitly specified for a Meta Class then instances of that Meta Class are considered as not relevant for the Data Ex-

Default value of [ConcreteClassTailoring](#page-102-2).[inScope](#page-83-2) is false.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

If [ConcreteClassTailoring](#page-102-2).[validationRoot](#page-103-1) is not explicitly specified for a Meta Class then instances of that Meta Class are no root elements for the vali-

Default value of [ConcreteClassTailoring](#page-102-2).[validationRoot](#page-103-1) is false.c*[\(RS\\_-](#page-134-12)*

121 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-120-3"></span>**[TPS\_STDT\_00196] Default Validation Root of concrete Meta Classes** d

<span id="page-120-5"></span>**[TPS\_STDT\_00193] Default Scope of AUTOSAR Specification Elements** d If [DocumentElementScope](#page-96-1).[inScope](#page-83-2) is not explicitly specified for an element in an AUTOSAR Specification then that element has the same scope as the AUTOSAR

<span id="page-120-4"></span>**[TPS\_STDT\_00192] Default Scope of AUTOSAR Specifications** d

**.[severity](#page-85-1)**

error

<span id="page-121-0"></span>**[TPS\_STDT\_00197] Default [multiplicityRestriction](#page-102-0) of Meta-Classes**

Description

**(when not explicitly specified)** d

.[lowerMultiplicity](#page-87-5)

c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

vh.latestBindingTime

preCompileTime true

linkTime true

postBuild true

c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

of Meta-Class ([TPS\_GST\_00182]) **.[upperMultiplicity](#page-87-4)**

Default value of [ClassTailoring](#page-101-0)[.](#page-102-0)

[multiplicityRestriction](#page-102-0)

**.[upperMultiplicityInfinite](#page-87-6)**

**atpVariation (when not explicitly specified)** d

**.[variation](#page-88-2)**

**.[severity](#page-85-1)**

[DRAFT](#page-27-1) 0 0 n/a info Info Message if [DRAFT](#page-27-1) classes are used

[VALID](#page-27-2) 0 n/a true info No restrictions. Any number of this class may occur.

[OBSOLETE](#page-27-3) 0 0 n/a warning Warning message if [OBSOLETE](#page-27-3) classes are used [REMOVED](#page-27-4) 0 0 n/a error Error Message if [REMOVED](#page-27-4) classes are used

**.[validBindingTime](#page-87-3)**

codeGenerationTime true blueprintDerivationTime, systemDesignTime,

<span id="page-121-2"></span>**[TPS\_STDT\_00195] Default Scope of Meta Attributes** d

blueprintDerivationTime true blueprintDerivationTime error systemDesignTime true blueprintDerivationTime, systemDesignTime error

postBuild

If [AttributeTailoring](#page-108-1).[inScope](#page-83-2) is not explicitly specified for a Meta Attribute

122 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-121-1"></span>**[TPS\_STDT\_00200] Default [variationRestriction](#page-102-1) of Meta-Classes with**

Default value of [ClassTailoring](#page-101-0).[variationRestriction](#page-102-1) (when not explicitly specified)

codeGenerationTime error

codeGenerationTime, preCompileTime error

codeGenerationTime, preCompileTime, linkTime error

blueprintDerivationTime, systemDesignTime,

blueprintDerivationTime, systemDesignTime,

blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime,

[LifeCycleState](#page-195-0) of concrete Meta-Class ([TPS\_GST\_- 00051])

Multiplicity is not restricted. Same rules apply as

'xml.enforceMinMultiplicity=true'

.[lowerMultiplicity](#page-87-5) = lower multiplicity of attribute as defined in the meta-model.

(upper multiplicity of attribute in the meta-model

xml.attribute=true and it is owned by a class that is marked with stereotypes <<atpMixed>>

.[upperMultiplicity](#page-87-4) = upper multiplicity as

[upperMultiplicityInfinite](#page-87-6) = n/a.

in AUTOSAR XSD Schema [\[19\]](#page-9-1):

attribute is tagged with

.[lowerMultiplicity](#page-87-5) = 0

(attribute is not marked with

defined in meta-model **and** [.](#page-87-6)

.[upperMultiplicity](#page-87-4) = n/a **and** [.](#page-87-6) [upperMultiplicityInfinite](#page-87-6) = true

or <<atpMixed>>)

**if**

**then**

**else**

**if**

**then**

**else**

is infinite) **or**

then occurrences of that Attribute are considered as not relevant for the Data Ex-

<span id="page-122-0"></span>**[TPS\_STDT\_00198] Default [multiplicityRestriction](#page-108-2) of Meta-Attributes**

.[severity](#page-85-1)

[DRAFT](#page-27-1) 0 0 n/a info Info Message if [DRAFT](#page-27-1) attribute is used

<span id="page-122-1"></span><sup>1</sup>see [TPS\_XMLSPR\_00036], [TPS\_XMLSPR\_00046], [TPS\_XMLSPR\_00003] in [\[20\]](#page-9-2)

123 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[OBSOLETE](#page-27-3) 0 0 n/a warning Warning message if [OBSOLETE](#page-27-3) attribute is used [REMOVED](#page-27-4) 0 0 n/a error Error Message if [REMOVED](#page-27-4) attribute is used

Description

Default value of [AttributeTailoring](#page-108-1).[inScope](#page-83-2) is false.c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

change Point by default.

[LifeCy](#page-195-0)[cleState](#page-195-0) of Meta-Attribute ([TPS\_GST\_- 00051])

**(when not explicitly specified)** d

.[lowerMultiplicity](#page-87-5)

c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

Default value of [AttributeTailoring](#page-108-1)[.](#page-108-2)

.[upperMultiplicityInfinite](#page-87-6)

[multiplicityRestriction](#page-108-2)

.[upperMultiplicity](#page-87-4)

[VALID](#page-27-2) (lower) (upper) (upperInf) info

[1](#page-122-1)

**.[severity](#page-85-1)**

error

<span id="page-123-0"></span>**[TPS\_STDT\_00199] Default [variationRestriction](#page-108-3) of Meta-Attributes**

**.[validBindingTime](#page-87-3)**

blueprintDerivationTime true {blueprintDerivationTime} error systemDesignTime true {blueprintDerivationTime, systemDesignTime} error

postBuild}

124 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

Default value of [AttributeTailoring](#page-108-1).[variationRestriction](#page-108-3) (when not explicitly

{blueprintDerivationTime, systemDesignTime,

{blueprintDerivationTime, systemDesignTime,

{blueprintDerivationTime, systemDesignTime,

{blueprintDerivationTime, systemDesignTime, codeGenerationTime, preCompileTime, linkTime,

codeGenerationTime} error

codeGenerationTime, preCompileTime} error

codeGenerationTime, preCompileTime, linkTime} error

**(when not explicitly specified)** d

specified)

**.[variation](#page-88-2)**

vh.latestBindingTime of Meta-Attribute ([TPS\_GST\_00182])

codeGenerationTime true

preCompileTime true

linkTime true

postBuild true

c*[\(RS\\_STDT\\_00106\)](#page-134-12)*

<span id="page-124-2"></span>**[TPS\_STDT\_00203] Default [PrimitiveAttributeTailoring](#page-110-0).[valueRestric-](#page-110-1)**

the type of the primitive attribute specifies xml.xsd.pattern

value of xml.xsd.maxInclusive with [intervalType](#page-196-3)=closed

value of xml.xsd.maxExclusive with [intervalType](#page-196-3)=open

value of xml.xsd.minInclusive with [intervalType](#page-196-3)=closed

value of xml.xsd.minExclusive with [intervalType](#page-196-3)=open

the type of the primitive attribute specifies xml.xsd.maxLength

the type of the primitive attribute specifies xml.xsd.minLength

By default the [valueRestriction](#page-110-1) of a primitive attribute semantically equals the declaration

<span id="page-124-0"></span>**[TPS\_STDT\_00204] Default [PrimitiveAttributeTailoring](#page-110-0).[defaultValue-](#page-110-2)**

If attribute [PrimitiveAttributeTailoring](#page-110-0).[defaultValueHandling](#page-110-2) is not explicitly specified for a primitive Attribute then the no default values are applied by

Default value of [PrimitiveAttributeTailoring](#page-110-0).[defaultValueHandling](#page-110-2) is

<span id="page-124-1"></span>**[TPS\_STDT\_00207] Default [ReferenceTailoring](#page-114-1).[unresolvedReferenceRe-](#page-114-3)**

125 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

the type of the primitive attribute specifies xml.xsd.maxInclusive that is not +INF

the type of the primitive attribute specifies xml.xsd.maxExclusive that is not +INF

the type of the primitive attribute specifies xml.xsd.minInclusive that is not -INF

the type of the primitive attribute specifies xml.xsd.minExclusive that is not -INF

**[tion](#page-110-1) (when not explicitly specified)** d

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

**if**

value of xml.xsd.pattern

+INF with [intervalType](#page-196-3)=infinite

-INF with [intervalType](#page-196-3)=infinite

value of xml.xsd.maxLength

value of xml.xsd.minLength

Attribute Default Value

[pattern](#page-86-4)

[max](#page-86-5)

[min](#page-86-6)

[maxLength](#page-86-7)

[minLength](#page-86-8)

[severity](#page-85-1) error

c*[\(RS\\_STDT\\_00113\)](#page-135-7)*

**[Handling](#page-110-2)** d

**[striction](#page-114-3)** d

default.

of its primitive type in the meta-model.

noDefault.c*[\(RS\\_STDT\\_00111\)](#page-135-11)*

If [ReferenceTailoring](#page-114-1).[unresolvedReferenceRestriction](#page-114-3) or [Referenc](#page-114-1)[eTailoring](#page-114-1).[unresolvedReferenceRestriction](#page-114-3).[severity](#page-85-1) are not defined then the default value of [ReferenceTailoring](#page-114-1).[unresolvedReferenceRestric-](#page-114-3)

This section describes the meaning of compatibility of Profiles of Data Exchange Points and defines generic rules for evaluating the compatibility of profiles. Compatibility is a measure for the level of interoperability risk. When evaluating the compatibility of a producer's and consumer's profile, a workflow is assumed where both, the producer and consumer, validate an artifact against their individual profiles. A compatibility analysis shall answer the question "What interoperability issues might arise if an Autosar Model passes the producer's validation and is imported on the consumer's side?" Problems can occur, for example, if the consumer's profile is more restrictive than the producer's profile. On the other hand, an issue on the producer side may not necessarily result in a problem on the consumer side, for example, if only

• Note, the compatibility of Profiles of Data Exchange Points does not guarantee the absence of any interoperability issues. This compatibility however

• On the other hand, the incompatibility of Profiles of Data Exchange Points does not necessarily imply the presence of interoperability issues. This

Potential interoperability risks are identified using the following iterative approach. The approach focuses on early identification of incompatibilities with a high risk of producing interoperability issues. The following steps refer to the effective representation of

1. Compare the high level descriptions in [DataExchangePoint](#page-77-0).[longName](#page-196-0), [DataExchangePoint](#page-77-0).[desc](#page-191-2) and [DataExchangePoint](#page-77-0).[introduction](#page-191-0) in order to understand if the Profile of Data Exchange Points actually fit to each other with respect to the intended step in the Autosar Methodology. This is a fully manual step. If the profiles relate to completely different steps in the methodology, then an expert discussion about the methodological integration is

2. Compare the [Baseline](#page-78-0)s according to the rules defined in [\[TPS\\_STDT\\_00183\]](#page-127-2). If the [Baseline](#page-78-0)s are compatible then we can continue with the following steps. Otherwise, special caution is required, since specification items, constraints, meta-model elements, etc. might have been added, removed or changed in the [Baseline](#page-78-0)s. Thus, in addition to the descriptions in the following steps, it

126 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

incompatibility however is an indicator for a high interoperability risk.

<span id="page-125-1"></span>**[TPS\_STDT\_00110] Identification of Potential Interoperability Issues** d

is an indicator for a low overall interoperability risk.

the profiles as specified in [\[TPS\\_STDT\\_00106\]](#page-89-1).

required.

[tion](#page-114-3).[severity](#page-85-1) is error.c*[\(RS\\_STDT\\_00111\)](#page-135-11)*

<span id="page-125-0"></span>**6.6 Compatibility**

a subset of the data is consumed.

is required to figure out if the changes between the baselines actually affect the

(a) If there is no matching [SpecElementReference](#page-81-1) in the other profile, then expert discussion is needed. This can for instance happen if profiles with incompatible [Baseline](#page-78-0)s are compared or if custom extensions are used.

4. Identify not relevant elements: Elements that are not relevant ([SpecEle](#page-83-1)[mentScope](#page-83-1).[inScope](#page-83-2)==false) in both profiles result in low risk for interoperability

(a) Compare [SpecificationDocumentScope](#page-96-2).[inScope](#page-83-2) as defined in [\[TPS\\_STDT\\_00128\]](#page-127-3) and [\[TPS\\_STDT\\_00160\]](#page-128-1). Experts should discuss the

(a) Compare [ConcreteClassTailoring](#page-102-2).[inScope](#page-83-2) as defined in [\[TPS\\_STDT\\_00101\]](#page-128-2). Experts should discuss the identified incompatibilities. Suspect [ConcreteClassTailoring](#page-102-2)s are analyzed in the next

(b) Compare [ConcreteClassTailoring](#page-102-2).[validationRoot](#page-103-1)s. Expert dis-

(c) Compare [ClassTailoring](#page-101-0).[multiplicityRestriction](#page-102-0) [\[TPS\\_STDT\\_00210\]](#page-130-0) and [ClassTailoring](#page-101-0).[variationRestriction](#page-102-1)s [\[TPS\\_STDT\\_00201\]](#page-130-1). Experts should discuss the identified incompatibilities. Incompatible restrictions with [severity](#page-85-1)==error in the consumer's profile should be handled first, followed by restrictions with [severity](#page-85-1)==warning

(d) Compare [ClassTailoring](#page-101-0).[classContent](#page-102-5) [\[TPS\\_STDT\\_00135\]](#page-128-3). Two [ClassContentConditional](#page-102-3) match if the [condition](#page-102-4) is equal. Experts should discuss if there is no match in the other profile or if incompatibilities

(e) Compare [ClassContentConditional](#page-102-3).[attributeTailoring](#page-102-6)s [\[TPS\\_STDT\\_00131\]](#page-129-0)[\[TPS\\_STDT\\_00133\]](#page-129-1)[\[TPS\\_STDT\\_00134\]](#page-129-2), [Class-](#page-102-3)[ContentConditional](#page-102-3).[constraintTailoring](#page-102-7)s [\[TPS\\_STDT\\_00209\]](#page-129-3) and [ClassContentConditional](#page-102-3).[sdgTailoring](#page-102-8)s [\[TPS\\_STDT\\_00209\]](#page-129-3).

127 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

3. Identify matching [SpecElementReference](#page-81-1) elements. The key for matching of standardized Specification Elements is the relative [shortName](#page-201-0) path that is relative to the [DataExchangePoint](#page-77-0). The key for matching custom Specification Elements is the absolute [shortName](#page-201-0) path of the referenced custom

compared Profile of Data Exchange Points.

(b) Otherwise: continue with next steps.

issues and are ignored in further analysis.

identified incompatibilities.

steps.

are identified.

5. Analyze the [SpecificationScope](#page-95-0) (see also section 8.6.2):

6. Analyze [DataFormatTailoring](#page-179-2) (see also section 8.6.3):

cussion is required if the values are not identical.

and restrictions with [severity](#page-85-1)==info.

element.

[2](#page-127-4) and

Experts should discuss the identified incompatibilities. Incompatible restrictions with [severity](#page-85-1)==error in the consumer's profile should be handled first, followed by restrictions with [severity](#page-85-1)==warning and restrictions with

• [standardRevision](#page-78-1)s specify the same revisions of Autosar standards

• [customSpecification](#page-78-3)s refer to the same set of custom [Documentation](#page-180-1)s

Otherwise the [Baseline](#page-78-0)s are not compatible and discussion by engineers is re-

**[SpecificationDocumentScope](#page-96-2).[inScope](#page-83-2) of consumer** x = COMPATIBLE ([inScope](#page-83-2) equivocal), - = INCOMPATIBLE ([inScope](#page-83-2) NOT equivocal), ? = SUSPECT

?

<span id="page-127-4"></span><sup>2</sup>Different [standardRevision](#page-78-1)s do not automatically result in problems with respect to tool interoperability. Especially, in case the Data Exchange Point relates to parts of the standard that have not

128 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

contained

required => see [\[TPS\\_STDT\\_00160\]](#page-128-1)

suspect, further analysis of

[DocumentElementScope](#page-96-1)s

<span id="page-127-3"></span>**[TPS\_STDT\_00128] Compatibility of [SpecificationDocumentScope](#page-96-2)s** d

**false true**

[severity](#page-85-1)==info.

<span id="page-127-0"></span>**6.6.1 Compatibility of [Baseline](#page-78-0)**

<span id="page-127-2"></span>**[TPS\_STDT\_00183] Compatibility of [Baseline](#page-78-0)s** d

<span id="page-127-1"></span>**6.6.2 Compatibility of [SpecificationScope](#page-95-0)**

**false** x -

Baselines are compatible if the following criteria are fulfilled

• [customSdgDef](#page-78-4)s refer to the same set of [SdgDef](#page-206-1)s.

c*[\(RS\\_STDT\\_00118\)](#page-135-1)*

and

**[SpecificationDocu](#page-96-2)[mentScope](#page-96-2).[inScope](#page-83-2) of**

**true** -

changed between the revisions

c*[\(RS\\_STDT\\_00118\)](#page-135-1)*

**producer**

quired.c*[\(RS\\_STDT\\_00118\)](#page-135-1)*

<span id="page-128-1"></span>**[TPS\_STDT\_00160] Compatibility of [DocumentElementScope](#page-96-1)s** d

**false** x **true** - x

<span id="page-128-0"></span>**6.6.3 Compatibility of [DataFormatTailoring](#page-179-2)**

**false true**

<span id="page-128-2"></span>**[TPS\_STDT\_00101] Compatibility of [ConcreteClassTailoring](#page-102-2)s** d

<span id="page-128-3"></span>**[TPS\_STDT\_00135] Compatibility of [ClassContentConditional](#page-102-3)** d Two [ClassContentConditional](#page-102-3)s are considered to be incompatible if

**false** x -

• elements in [attributeTailoring](#page-102-6) do not match **OR**

• elements in [constraintTailoring](#page-102-7) do not match **OR**

<span id="page-128-4"></span>**[TPS\_STDT\_00136] Compatibility of [AttributeTailoring](#page-108-1)** d Two [AttributeTailoring](#page-108-1)s are considered to be incompatible if

**[DocumentElementScope](#page-96-1)[.](#page-83-2) [inScope](#page-83-2) of producer**

c*[\(RS\\_STDT\\_00118\)](#page-135-1)*

**[ConcreteClassTailoring](#page-102-2)[.](#page-83-2) [inScope](#page-83-2) of producer**

c*[\(RS\\_STDT\\_00118\)](#page-135-1)*

**true** -

• [condition](#page-102-4) is not equivalent **OR**

[\[TPS\\_STDT\\_00208\]](#page-129-4).c*[\(RS\\_STDT\\_00118\)](#page-135-1)*

• elements in [sdgTailoring](#page-102-8) do not match

**[DocumentElementScope](#page-96-1).[inScope](#page-83-2) of consumer** x = COMPATIBLE ([inScope](#page-83-2) equivocal), - = INCOMPATIBLE ([inScope](#page-83-2) NOT equivocal)

**[ConcreteClassTailoring](#page-102-2).[inScope](#page-83-2) of consumer**

[inScope](#page-83-2)==false)),

**false true**

Otherwise further analysis is required. See also [\[TPS\\_STDT\\_00131\]](#page-129-0), [\[TPS\\_STDT\\_00133\]](#page-129-1), [\[TPS\\_STDT\\_00134\]](#page-129-2), [\[TPS\\_STDT\\_00209\]](#page-129-3) and

• [multiplicityRestriction](#page-108-2) is incompatible [\[TPS\\_STDT\\_00210\]](#page-130-0) **OR**

129 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

• [variationRestriction](#page-108-3) is incompatible [\[TPS\\_STDT\\_00201\]](#page-130-1)

x = COMPATIBLE (consumer/producer consider the related class as NOT relevant [\(](#page-83-2)

?

Further analysis required

- = INCOMPATIBLE (i.e. [ConcreteClassTailoring](#page-102-2).[inScope](#page-83-2) are different), ? = suspect (consumer/producer consider the related class as relevant ([inScope](#page-83-2)==true))

c*[\(RS\\_STDT\\_00118\)](#page-135-1)*

*[00118\)](#page-135-1)*

*[00118\)](#page-135-1)*

c*[\(RS\\_STDT\\_00118\)](#page-135-1)*

<span id="page-129-0"></span>**[TPS\_STDT\_00131] Compatibility of [AggregationTailoring](#page-112-1)** d

• if they are incompatible according to [\[TPS\\_STDT\\_00136\]](#page-128-4) **OR**

If no incompatibilities were identified then it is considered as compatible.c*[\(RS\\_STDT\\_-](#page-135-1)*

If no incompatibilities were identified then it is considered as compatible.c*[\(RS\\_STDT\\_-](#page-135-1)*

Two [SdgTailoring](#page-117-2)s are considered to be compatible if their [sdgClass](#page-117-3) reference

Note: This definition of compatibility does not cover the case, where two [SdgClass](#page-206-2) definitions exist at different locations, but boil down to the equivalent [SdgClass](#page-206-2)es.

An interoperability risk exists if the severity of a constraint in the producer's profile is less than the severity in the consumer's profile. Another interoperability risk exists, if a custom constraint is referenced and the textual description is not identical in the producer's and consumer's profile. In both cases, expert discussion is needed.c

130 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-129-2"></span>**[TPS\_STDT\_00134] Compatibility of [PrimitiveAttributeTailoring](#page-110-0)** d

• if they are incompatible according to [\[TPS\\_STDT\\_00136\]](#page-128-4) **OR**

• if [valueRestriction](#page-110-1) [\[TPS\\_STDT\\_00205\]](#page-130-2) is incompatible

<span id="page-129-4"></span>**[TPS\_STDT\_00208] Compatibility of [ConstraintTailoring](#page-116-2)s** d

• if the elements in [typeTailoring](#page-112-2) are incompatible.

<span id="page-129-1"></span>**[TPS\_STDT\_00133] Compatibility of [ReferenceTailoring](#page-114-1)** d

• if the elements in [typeTailoring](#page-114-2) are incompatible **OR**

• if [unresolvedReferenceRestriction](#page-114-3) is incompatible

Two [PrimitiveAttributeTailoring](#page-110-0)s are incompatible

• if [defaultValueHandling](#page-110-2) is not the same **OR**

<span id="page-129-3"></span>**[TPS\_STDT\_00209] Compatibility of [SdgTailoring](#page-117-2)s** d

points to the same [SdgClass](#page-206-2).c*[\(RS\\_STDT\\_00118\)](#page-135-1)*

This is accepted for simplicity of validation.

• if they are incompatible according to [\[TPS\\_STDT\\_00136\]](#page-128-4) **OR**

Two [AggregationTailoring](#page-112-1)s are incompatible

Two [ReferenceTailoring](#page-114-1)s are incompatible

<span id="page-130-0"></span>**[TPS\_STDT\_00210] Compatibility of [MultiplicityRestrictionWithSever-](#page-86-1)**

consumer),

<span id="page-130-1"></span>**[TPS\_STDT\_00201] Compatibility of [VariationRestrictionWithSeverity](#page-87-0)[.](#page-88-2)**

<span id="page-130-3"></span>**[TPS\_STDT\_00202] Compatibility of [VariationRestrictionWithSeverity](#page-87-0)[.](#page-87-3)**

In case the value of [VariationRestrictionWithSeverity](#page-87-0).[variation](#page-88-2) is true at both the producer's and the consumer's side, further evaluation of the [VariationRe](#page-87-0)[strictionWithSeverity](#page-87-0).[validBindingTime](#page-87-3) attribute is required. The [valid-](#page-87-3)[BindingTime](#page-87-3) attributes at the producer's and the consumer's side are considered compatible if the the set of valid binding times of the producer is a subset of the set of valid binding times of the consumer. Otherwise the [validBindingTime](#page-87-3) attributes at the producer's and the consumer's side are considered incompatible.c*[\(RS\\_STDT\\_-](#page-135-1)*

<span id="page-130-2"></span>**[TPS\_STDT\_00205] Compatibility of [ValueRestrictionWithSeverity](#page-86-0)** d

The compatibility of [ValueRestrictionWithSeverity](#page-86-0)s is calculated using the fol-

131 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**0..0 0..1 0..\* 1..1 1..\***

**0..0** x x x - - **0..1** - x x - - **0..\*** - - x - - **1..1** - x x x x **1..\*** - - x - x

**of the Producer false true false** compatible compatible

**[MultiplicityRestrictionWithSeverity](#page-86-1) of Consumer**:

x = COMPATIBLE ([lowerMultiplicity](#page-87-5) and [upperMultiplicity](#page-87-4)[/](#page-87-6) [upperMultiplicityInfinite](#page-87-6) range of the producer, is fully covered by the range of the

- = INCOMPATIBLE

**Value of [VariationRestrictionWithSeverity](#page-87-0).[variation](#page-88-2) of the Consumer**

further evaluation of the

See [\[TPS\\_STDT\\_00202\]](#page-130-3)

[VariationRestrictionWithSeverity](#page-87-0)[.](#page-87-3) [validBindingTime](#page-87-3) attribute is required.

*[\(RS\\_STDT\\_00118\)](#page-135-1)*

**[MultiplicityRestric](#page-86-1)[tionWithSeverity](#page-86-1) of**

c*[\(RS\\_STDT\\_00118\)](#page-135-1)*

**Value of [VariationRestric](#page-87-0)[tionWithSeverity](#page-87-0).[variation](#page-88-2)**

c*[\(RS\\_STDT\\_00118\)](#page-135-1)*

*[00118\)](#page-135-1)*

lowing algorithm:

**[validBindingTime](#page-87-3)** d

**true** incompatible

**[variation](#page-88-2)** d

**[ity](#page-86-1)** d

**Producer**

1. **if** [min](#page-86-6) of the producer >= [min](#page-86-6) of the consumer **then** [min](#page-86-6) is compatible. Continue with next attribute. **else**

2. **if** [max](#page-86-5) of the producer <= [max](#page-86-5) of the consumer **then** [max](#page-86-5) is compatible. Continue with next attribute. **else**

[tern](#page-86-4) attribute at the consumer's side[3](#page-131-0)

**else**

c*[\(RS\\_STDT\\_00118\)](#page-135-1)*

**[WithSeverity](#page-221-1)** d

*[\(RS\\_STDT\\_00118\)](#page-135-1)*

the intended methodology step.

as incompatible if the two strings are not equal

[ValueRestrictionWithSeverity](#page-86-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-86-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-86-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-86-0) is incompatible. Stop comparison.

[ValueRestrictionWithSeverity](#page-86-0) is incompatible. Stop comparison.

<span id="page-131-1"></span>**[TPS\_STDT\_00206] Compatibility of [UnresolvedReferenceRestriction-](#page-221-1)**

For an existing reference attribute, the [UnresolvedReferenceRestrictionWith-](#page-221-1)[Severity](#page-221-1) defines the [severity](#page-85-1), if the given reference path cannot be resolved. An interoperability problem exists if the [UnresolvedReferenceRestriction-](#page-221-1)[WithSeverity](#page-221-1).[severity](#page-85-1) on the producer side is lower than the [Unresolve](#page-221-1)[dReferenceRestrictionWithSeverity](#page-221-1).[severity](#page-85-1) on the consumer side.c

Note: Unresolved references may happen by mistake or intentionally. For example, unresolved references may be tolerated by the consumer, if the data is not needed for

<span id="page-131-0"></span><sup>3</sup>Note that this basically boils down to computing the intersection to the two languages describe by the two regular expressions and checking whether this intersection in equal to the language described by the regular expression at the producer's side. Since this is a rather complex check it is permissible that a validating tool simply performs a string comparison of the two pattern attributes and treats them

132 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

5. **if** any match to the regular expression defined in the [pattern](#page-86-4) attribute at the producer's side also yields a match to the regular expression defined in the [pat-](#page-86-4)

**then** [pattern](#page-86-4) is compatible. [ValueRestrictionWithSeverity](#page-86-0) is compatible

3. **if** [minLength](#page-86-8) of the producer >= [minLength](#page-86-8) of the consumer **then** [minLength](#page-86-8) is compatible. Continue with next attribute. **else**

4. **if** [maxLength](#page-86-7) of the producer <= [maxLength](#page-86-7) of the consumer **then** [maxLength](#page-86-7) is compatible. Continue with next attribute. **else**

[\[TPS\\_STDT\\_00002\]](#page-28-3) [\[TPS\\_STDT\\_00027\]](#page-48-6) [\[TPS\\_STDT\\_00042\]](#page-20-0) [\[TPS\\_STDT\\_00065\]](#page-36-2)

[\[TPS\\_STDT\\_00041\]](#page-30-1) [\[TPS\\_STDT\\_00049\]](#page-52-1) [\[TPS\\_STDT\\_00067\]](#page-69-2) [\[TPS\\_STDT\\_00090\]](#page-50-3)

[\[TPS\\_STDT\\_00007\]](#page-56-3) [\[TPS\\_STDT\\_00047\]](#page-36-3) [\[TPS\\_STDT\\_00061\]](#page-58-0) [\[TPS\\_STDT\\_00082\]](#page-58-1)

[\[TPS\\_STDT\\_00003\]](#page-41-4) [\[TPS\\_STDT\\_00047\]](#page-36-3)

[\[TPS\\_STDT\\_00004\]](#page-45-1) [\[TPS\\_STDT\\_00012\]](#page-70-2) [\[TPS\\_STDT\\_00068\]](#page-70-1) [\[TPS\\_STDT\\_00069\]](#page-70-3)

[\[TPS\\_STDT\\_00033\]](#page-31-1) [\[TPS\\_STDT\\_00041\]](#page-30-1)

[\[TPS\\_STDT\\_00033\]](#page-31-1) [\[TPS\\_STDT\\_00041\]](#page-30-1)

[\[TPS\\_STDT\\_00001\]](#page-13-1) [\[TPS\\_STDT\\_00003\]](#page-41-4) [\[TPS\\_STDT\\_00012\]](#page-70-2) [\[TPS\\_STDT\\_00042\]](#page-20-0) [\[TPS\\_STDT\\_00048\]](#page-36-0) [\[TPS\\_STDT\\_00052\]](#page-23-2) [\[TPS\\_STDT\\_00054\]](#page-24-0) [\[TPS\\_STDT\\_00059\]](#page-19-4)

[\[TPS\\_STDT\\_00001\]](#page-13-1) [\[TPS\\_STDT\\_00042\]](#page-20-0) [\[TPS\\_STDT\\_00050\]](#page-24-1) [\[TPS\\_STDT\\_00052\]](#page-23-2)

[\[TPS\\_STDT\\_00025\]](#page-47-3) [\[TPS\\_STDT\\_00040\]](#page-44-0)

[\[TPS\\_STDT\\_00013\]](#page-48-7) [\[TPS\\_STDT\\_00051\]](#page-35-2)

[\[TPS\\_STDT\\_00028\]](#page-37-0) [\[TPS\\_STDT\\_00053\]](#page-23-0)

[\[TPS\\_STDT\\_00005\]](#page-34-7) [\[TPS\\_STDT\\_00008\]](#page-60-6) [\[TPS\\_STDT\\_00051\]](#page-35-2) [\[TPS\\_STDT\\_00072\]](#page-30-2) [\[TPS\\_STDT\\_00085\]](#page-34-3) [\[TPS\\_STDT\\_00086\]](#page-34-5)

[\[TPS\\_STDT\\_00067\]](#page-69-2)

[\[TPS\\_STDT\\_00091\]](#page-50-4)

[\[TPS\\_STDT\\_00055\]](#page-42-4)

[\[TPS\\_STDT\\_00070\]](#page-70-4)

[\[TPS\\_STDT\\_00047\]](#page-36-3)

[\[TPS\\_STDT\\_00047\]](#page-36-3)

[\[TPS\\_STDT\\_00060\]](#page-20-1)

[\[TPS\\_STDT\\_00060\]](#page-20-1)

[\[TPS\\_STDT\\_00024\]](#page-63-5)

[\[TPS\\_STDT\\_00024\]](#page-63-5)

[\[TPS\\_STDT\\_00067\]](#page-69-2)

[\[TPS\\_STDT\\_00028\]](#page-37-0)

[\[TPS\\_STDT\\_00038\]](#page-27-6)

[\[TPS\\_STDT\\_00087\]](#page-34-2)

<span id="page-132-0"></span>**A Reference Material**

<span id="page-132-1"></span>**A.1 Requirements Tracing**

**Requirement Description Satisfied by**

compatibility problems to existing

analyzing the conformity of implementations with the AUTOSAR

requirements stated in SWS

reference paths resp. package

to derive from Blueprints

about the state of model elements

5

133 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

blueprints and derived objects

<span id="page-132-4"></span>**[RS\_STDT\_00001]** Shall support and explain Blueprints in general

<span id="page-132-12"></span>**[RS\_STDT\_00003]** Shall allow to represent port

<span id="page-132-9"></span>**[RS\_STDT\_00006]** Shall be implemented without

blueprints

<span id="page-132-13"></span>**[RS\_STDT\_00004]** Shall allow to represent shortName patterns

<span id="page-132-16"></span>**[RS\_STDT\_00005]** Shall support keywords and keyword abbreviations

template

standards

components

architecture

hierarchies

<span id="page-132-10"></span>**[RS\_STDT\_00007]** Shall be based on the AUTOSAR XML schema

<span id="page-132-2"></span>**[RS\_STDT\_00008]** Shall provide means to support

<span id="page-132-3"></span>**[RS\_STDT\_00009]** Shall be able to represent

<span id="page-132-15"></span>**[RS\_STDT\_00010]** Shall refer to ECUC parameter definition

<span id="page-132-17"></span>**[RS\_STDT\_00011]** Shall be able to standardize

<span id="page-132-18"></span>**[RS\_STDT\_00012]** Shall be able to standardize

<span id="page-132-11"></span>**[RS\_STDT\_00013]** Shall be able to express parts of

<span id="page-132-5"></span>**[RS\_STDT\_00014]** Shall be able to express levels of obligation

<span id="page-132-14"></span>**[RS\_STDT\_00015]** Shall support different Approaches

<span id="page-132-6"></span>**[RS\_STDT\_00016]** Shall be able to express information

<span id="page-132-7"></span>**[RS\_STDT\_00017]** Shall cover the compatibility of

ments of these.

The following table references the requirements specified in [\[2\]](#page-8-1) and links to the fulfill-

<span id="page-132-8"></span>**[RS\_STDT\_00002]** Formalized description of BSW SWS [\[TPS\\_STDT\\_00014\]](#page-49-2) [\[TPS\\_STDT\\_00040\]](#page-44-0)

[\[TPS\\_STDT\\_00014\]](#page-49-2) [\[TPS\\_STDT\\_00048\]](#page-36-0) [\[TPS\\_STDT\\_00090\]](#page-50-3) [\[TPS\\_STDT\\_00091\]](#page-50-4)

[\[TPS\\_STDT\\_00003\]](#page-41-4) [\[TPS\\_STDT\\_00006\]](#page-45-2) [\[TPS\\_STDT\\_00010\]](#page-45-3) [\[TPS\\_STDT\\_00021\]](#page-46-1) [\[TPS\\_STDT\\_00028\]](#page-37-0) [\[TPS\\_STDT\\_00048\]](#page-36-0)

[\[TPS\\_STDT\\_00028\]](#page-37-0) [\[TPS\\_STDT\\_00030\]](#page-38-6) [\[TPS\\_STDT\\_00044\]](#page-39-1) [\[TPS\\_STDT\\_00045\]](#page-39-2)

[\[TPS\\_STDT\\_00003\]](#page-41-4) [\[TPS\\_STDT\\_00036\]](#page-44-1)

[\[TPS\\_STDT\\_00043\]](#page-56-5) [\[TPS\\_STDT\\_00064\]](#page-27-5)

[\[TPS\\_STDT\\_00009\]](#page-61-3) [\[TPS\\_STDT\\_00066\]](#page-60-7)

[\[TPS\\_STDT\\_00023\]](#page-48-9) [\[TPS\\_STDT\\_00067\]](#page-69-2)

[\[TPS\\_STDT\\_00014\]](#page-49-2) [\[TPS\\_STDT\\_00015\]](#page-51-8) [\[TPS\\_STDT\\_00016\]](#page-55-7) [\[TPS\\_STDT\\_00017\]](#page-55-8) [\[TPS\\_STDT\\_00018\]](#page-55-9) [\[TPS\\_STDT\\_00019\]](#page-55-10) [\[TPS\\_STDT\\_00020\]](#page-55-11) [\[TPS\\_STDT\\_00022\]](#page-63-6) [\[TPS\\_STDT\\_00023\]](#page-48-9) [\[TPS\\_STDT\\_00026\]](#page-63-7) [\[TPS\\_STDT\\_00035\]](#page-55-12) [\[TPS\\_STDT\\_00049\]](#page-52-1) [\[TPS\\_STDT\\_00079\]](#page-63-8) [\[TPS\\_STDT\\_00083\]](#page-66-2) [\[TPS\\_STDT\\_00084\]](#page-66-3) [\[TPS\\_STDT\\_00090\]](#page-50-3)

[\[TPS\\_STDT\\_00013\]](#page-48-7) [\[TPS\\_STDT\\_00067\]](#page-69-2)

[\[TPS\\_STDT\\_00042\]](#page-20-0) [\[TPS\\_STDT\\_00056\]](#page-21-0) [\[TPS\\_STDT\\_00057\]](#page-21-2) [\[TPS\\_STDT\\_00058\]](#page-21-1)

[\[TPS\\_STDT\\_00063\]](#page-51-9) [\[TPS\\_STDT\\_00065\]](#page-36-2)

[\[TPS\\_STDT\\_00071\]](#page-52-2) [\[TPS\\_STDT\\_00073\]](#page-53-0) [\[TPS\\_STDT\\_00074\]](#page-53-1) [\[TPS\\_STDT\\_00075\]](#page-53-2)

[\[TPS\\_STDT\\_00078\]](#page-16-1) [\[TPS\\_STDT\\_00094\]](#page-17-0)

[\[TPS\\_STDT\\_00046\]](#page-39-0)

[\[TPS\\_STDT\\_00037\]](#page-45-4)

[\[TPS\\_STDT\\_00025\]](#page-47-3)

[\[TPS\\_STDT\\_00011\]](#page-48-8)

[\[TPS\\_STDT\\_00031\]](#page-56-4)

[\[TPS\\_STDT\\_00034\]](#page-36-4)

[\[TPS\\_STDT\\_00089\]](#page-22-1)

[\[TPS\\_STDT\\_00062\]](#page-48-10)

[\[TPS\\_STDT\\_00076\]](#page-54-0)

[\[TPS\\_STDT\\_00077\]](#page-55-13)

4

**Requirement Description Satisfied by**

dependencies of APIs (e.g. invocation and callback/polling

semantics for a Blueprint

for an example SWC with Port

stakeholders for blueprints

Names and Display Names

"Standard AUTOSAR Interface" description from model

interface blueprints

<span id="page-133-5"></span>**[RS\_STDT\_00018]** Shall allow to describe the

<span id="page-133-6"></span>**[RS\_STDT\_00019]** Shall define the mandatory

interfaces)

<span id="page-133-7"></span>**[RS\_STDT\_00020]** Shall support variants of a Variable Dataprototype

<span id="page-133-8"></span>**[RS\_STDT\_00021]** Shall support multiple instantiation

Blueprint

<span id="page-133-9"></span>**[RS\_STDT\_00022]** Means of exchange format between

<span id="page-133-11"></span>**[RS\_STDT\_00023]** Shall be able to standardize Alias Names

<span id="page-133-17"></span>**[RS\_STDT\_00024]** Shall be able to standardize Unique

<span id="page-133-2"></span>**[RS\_STDT\_00025]** Shall be able to standardize life cycle states

<span id="page-133-3"></span>**[RS\_STDT\_00027]** Shall allow to evaluate the integrity of Blueprints

<span id="page-133-13"></span>**[RS\_STDT\_00029]** Shall be able to represent further Blueprints

<span id="page-133-14"></span>**[RS\_STDT\_00030]** Shall allow to standardize package structures

<span id="page-133-1"></span>**[RS\_STDT\_00031]** Shall support general specification items

<span id="page-133-10"></span>**[RS\_STDT\_00032]** Shall be able to provide Blueprints

<span id="page-133-4"></span>**[RS\_STDT\_00033]** Shall be able to provide Blueprints

<span id="page-133-15"></span>**[RS\_STDT\_00034]** Blueprinting of Implicit

<span id="page-133-16"></span>**[RS\_STDT\_00035]** Shall support blueprinting of

<span id="page-133-0"></span>**[RS\_STDT\_00036]** StandardizationTemplate shall

keywords

documents

for Roles and Rights

for Build Action Manifest

Communication Behavior

specify the representation of requirements in AUTOSAR

5

134 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-133-18"></span>**[RS\_STDT\_00026]** Shall allow to represent port

<span id="page-133-12"></span>**[RS\_STDT\_00028]** Shall allow to generate BSW

4

[\[TPS\\_STDT\\_00080\]](#page-14-1)

[\[TPS\\_STDT\\_00029\]](#page-18-1)

[\[TPS\\_STDT\\_00092\]](#page-46-0)

[\[TPS\\_STDT\\_00070\]](#page-70-4)

[\[TPS\\_STDT\\_00093\]](#page-15-0)

[\[TPS\\_STDT\\_00193\]](#page-120-5)

[\[TPS\\_STDT\\_00121\]](#page-76-0)

[\[TPS\\_STDT\\_00211\]](#page-76-2)

[\[TPS\\_STDT\\_00081\]](#page-14-2) [\[TPS\\_STDT\\_00088\]](#page-15-1)

[\[TPS\\_STDT\\_00032\]](#page-31-2) [\[TPS\\_STDT\\_00039\]](#page-32-1)

[\[TPS\\_STDT\\_00014\]](#page-49-2) [\[TPS\\_STDT\\_00027\]](#page-48-6) [\[TPS\\_STDT\\_00090\]](#page-50-3) [\[TPS\\_STDT\\_00091\]](#page-50-4)

[\[TPS\\_STDT\\_00004\]](#page-45-1) [\[TPS\\_STDT\\_00012\]](#page-70-2) [\[TPS\\_STDT\\_00068\]](#page-70-1) [\[TPS\\_STDT\\_00069\]](#page-70-3)

[\[TPS\\_STDT\\_00120\]](#page-75-3) [\[TPS\\_STDT\\_00121\]](#page-76-0)

[\[TPS\\_STDT\\_00100\]](#page-72-3) [\[TPS\\_STDT\\_00102\]](#page-80-1) [\[TPS\\_STDT\\_00103\]](#page-80-2) [\[TPS\\_STDT\\_00104\]](#page-81-3) [\[TPS\\_STDT\\_00123\]](#page-95-2) [\[TPS\\_STDT\\_00156\]](#page-94-2) [\[TPS\\_STDT\\_00187\]](#page-95-3) [\[TPS\\_STDT\\_00188\]](#page-94-3) [\[TPS\\_STDT\\_00192\]](#page-120-4) [\[TPS\\_STDT\\_00193\]](#page-120-5)

[\[TPS\\_STDT\\_00100\]](#page-72-3) [\[TPS\\_STDT\\_00102\]](#page-80-1) [\[TPS\\_STDT\\_00103\]](#page-80-2) [\[TPS\\_STDT\\_00104\]](#page-81-3) [\[TPS\\_STDT\\_00123\]](#page-95-2) [\[TPS\\_STDT\\_00124\]](#page-83-3) [\[TPS\\_STDT\\_00156\]](#page-94-2) [\[TPS\\_STDT\\_00187\]](#page-95-3) [\[TPS\\_STDT\\_00188\]](#page-94-3) [\[TPS\\_STDT\\_00192\]](#page-120-4)

[\[TPS\\_STDT\\_00122\]](#page-76-1) [\[TPS\\_STDT\\_00191\]](#page-119-5)

[\[TPS\\_STDT\\_00102\]](#page-80-1) [\[TPS\\_STDT\\_00103\]](#page-80-2) [\[TPS\\_STDT\\_00104\]](#page-81-3) [\[TPS\\_STDT\\_00107\]](#page-105-2) [\[TPS\\_STDT\\_00108\]](#page-106-1) [\[TPS\\_STDT\\_00109\]](#page-98-2) [\[TPS\\_STDT\\_00112\]](#page-113-3) [\[TPS\\_STDT\\_00113\]](#page-107-2) [\[TPS\\_STDT\\_00114\]](#page-109-3) [\[TPS\\_STDT\\_00119\]](#page-115-3) [\[TPS\\_STDT\\_00124\]](#page-83-3) [\[TPS\\_STDT\\_00126\]](#page-85-2) [\[TPS\\_STDT\\_00129\]](#page-91-1) [\[TPS\\_STDT\\_00138\]](#page-113-4) [\[TPS\\_STDT\\_00139\]](#page-113-5) [\[TPS\\_STDT\\_00140\]](#page-111-5) [\[TPS\\_STDT\\_00141\]](#page-111-6) [\[TPS\\_STDT\\_00142\]](#page-109-4) [\[TPS\\_STDT\\_00143\]](#page-109-5) [\[TPS\\_STDT\\_00144\]](#page-107-3) [\[TPS\\_STDT\\_00145\]](#page-98-3) [\[TPS\\_STDT\\_00146\]](#page-98-4) [\[TPS\\_STDT\\_00157\]](#page-97-1) [\[TPS\\_STDT\\_00159\]](#page-109-6) [\[TPS\\_STDT\\_00163\]](#page-105-3) [\[TPS\\_STDT\\_00174\]](#page-85-3) [\[TPS\\_STDT\\_00177\]](#page-98-5) [\[TPS\\_STDT\\_00178\]](#page-98-6) [\[TPS\\_STDT\\_00179\]](#page-98-7) [\[TPS\\_STDT\\_00180\]](#page-98-8) [\[TPS\\_STDT\\_00181\]](#page-99-0) [\[TPS\\_STDT\\_00182\]](#page-105-4) [\[TPS\\_STDT\\_00186\]](#page-85-4) [\[TPS\\_STDT\\_00190\]](#page-120-2)

5

**Requirement Description Satisfied by**

specify the representation of specification items in AUTOSAR

specify the representation of constraint items in AUTOSAR

specify the representation of test items in AUTOSAR documents

naming conventions for public

specify the representation of advisory items in AUTOSAR template documents

High-Level Overview

Shall Provide a Human Readable

Shall Describe Work Product in

Shall Describe Intended Use

Shall Describe Tool and

Subset of the AUTOSAR

Shall Describe AUTOSAR Revision

Shall Describe Relevant or Excluded

5

135 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-134-0"></span>**[RS\_STDT\_00037]** StandardizationTemplate shall

<span id="page-134-1"></span>**[RS\_STDT\_00038]** StandardizationTemplate shall

<span id="page-134-3"></span>**[RS\_STDT\_00039]** StandardizationTemplate shall

<span id="page-134-4"></span>**[RS\_STDT\_00040]** Multiplicity of elements in derived objects

<span id="page-134-6"></span>**[RS\_STDT\_00041]** Formalized description of BSW

<span id="page-134-5"></span>**[RS\_STDT\_00042]** Shall provide the ability to define

<span id="page-134-2"></span>**[RS\_STDT\_00043]** StandardizationTemplate shall

symbols

<span id="page-134-9"></span>**[RS\_STDT\_00101]** Description of Data Exchange Point

<span id="page-134-7"></span>**[RS\_STDT\_00102]** Description of Data Exchange Point

<span id="page-134-8"></span>**[RS\_STDT\_00103]** Description of Data Exchange Point

<span id="page-134-10"></span>**[RS\_STDT\_00104]** Description of Data Exchange Point

<span id="page-134-11"></span>**[RS\_STDT\_00105]** Description of Data Exchange Point

<span id="page-134-12"></span>**[RS\_STDT\_00106]** Description of Data Exchange Point

Organization

Meta-Model

Methodology

documents

documents

Abstract SWS

4

[\[TPS\\_STDT\\_00191\]](#page-119-5) [\[TPS\\_STDT\\_00195\]](#page-121-2) [\[TPS\\_STDT\\_00196\]](#page-120-3) [\[TPS\\_STDT\\_00197\]](#page-121-0) [\[TPS\\_STDT\\_00198\]](#page-122-0) [\[TPS\\_STDT\\_00199\]](#page-123-0)

[\[TPS\\_STDT\\_00130\]](#page-92-1) [\[TPS\\_STDT\\_00157\]](#page-97-1)

[\[TPS\\_STDT\\_00102\]](#page-80-1) [\[TPS\\_STDT\\_00103\]](#page-80-2) [\[TPS\\_STDT\\_00104\]](#page-81-3) [\[TPS\\_STDT\\_00124\]](#page-83-3) [\[TPS\\_STDT\\_00125\]](#page-116-3) [\[TPS\\_STDT\\_00147\]](#page-115-4) [\[TPS\\_STDT\\_00157\]](#page-97-1) [\[TPS\\_STDT\\_00164\]](#page-116-4)

[\[TPS\\_STDT\\_00102\]](#page-80-1) [\[TPS\\_STDT\\_00103\]](#page-80-2) [\[TPS\\_STDT\\_00104\]](#page-81-3) [\[TPS\\_STDT\\_00124\]](#page-83-3)

[\[TPS\\_STDT\\_00157\]](#page-97-1) [\[TPS\\_STDT\\_00174\]](#page-85-3)

[\[TPS\\_STDT\\_00127\]](#page-91-2) [\[TPS\\_STDT\\_00157\]](#page-97-1) [\[TPS\\_STDT\\_00204\]](#page-124-0) [\[TPS\\_STDT\\_00207\]](#page-124-1)

[\[TPS\\_STDT\\_00157\]](#page-97-1) [\[TPS\\_STDT\\_00173\]](#page-85-5)

[\[TPS\\_STDT\\_00126\]](#page-85-2) [\[TPS\\_STDT\\_00157\]](#page-97-1) [\[TPS\\_STDT\\_00172\]](#page-85-6) [\[TPS\\_STDT\\_00186\]](#page-85-4)

[\[TPS\\_STDT\\_00168\]](#page-89-2) [\[TPS\\_STDT\\_00170\]](#page-89-3)

[\[TPS\\_STDT\\_00132\]](#page-117-4) [\[TPS\\_STDT\\_00157\]](#page-97-1)

[\[TPS\\_STDT\\_00115\]](#page-73-1) [\[TPS\\_STDT\\_00116\]](#page-73-2)

[\[TPS\\_STDT\\_00101\]](#page-128-2) [\[TPS\\_STDT\\_00110\]](#page-125-1) [\[TPS\\_STDT\\_00115\]](#page-73-1) [\[TPS\\_STDT\\_00116\]](#page-73-2) [\[TPS\\_STDT\\_00128\]](#page-127-3) [\[TPS\\_STDT\\_00131\]](#page-129-0) [\[TPS\\_STDT\\_00133\]](#page-129-1) [\[TPS\\_STDT\\_00134\]](#page-129-2) [\[TPS\\_STDT\\_00135\]](#page-128-3) [\[TPS\\_STDT\\_00136\]](#page-128-4) [\[TPS\\_STDT\\_00160\]](#page-128-1) [\[TPS\\_STDT\\_00183\]](#page-127-2) [\[TPS\\_STDT\\_00201\]](#page-130-1) [\[TPS\\_STDT\\_00202\]](#page-130-3) [\[TPS\\_STDT\\_00205\]](#page-130-2) [\[TPS\\_STDT\\_00206\]](#page-131-1) [\[TPS\\_STDT\\_00208\]](#page-129-4) [\[TPS\\_STDT\\_00209\]](#page-129-3)

[\[TPS\\_STDT\\_00105\]](#page-88-3) [\[TPS\\_STDT\\_00106\]](#page-89-1)

[\[TPS\\_STDT\\_00117\]](#page-74-1) [\[TPS\\_STDT\\_00118\]](#page-75-4) [\[TPS\\_STDT\\_00125\]](#page-116-3) [\[TPS\\_STDT\\_00129\]](#page-91-1) [\[TPS\\_STDT\\_00159\]](#page-109-6) [\[TPS\\_STDT\\_00163\]](#page-105-3) [\[TPS\\_STDT\\_00164\]](#page-116-4) [\[TPS\\_STDT\\_00165\]](#page-116-5) [\[TPS\\_STDT\\_00167\]](#page-118-4) [\[TPS\\_STDT\\_00169\]](#page-115-5)

[\[TPS\\_STDT\\_00200\]](#page-121-1)

[\[TPS\\_STDT\\_00165\]](#page-116-5)

[\[TPS\\_STDT\\_00157\]](#page-97-1)

[\[TPS\\_STDT\\_00203\]](#page-124-2)

[\[TPS\\_STDT\\_00210\]](#page-130-0)

[\[TPS\\_STDT\\_00115\]](#page-73-1)

4

**Requirement Description Satisfied by**

Shall Describe Relevant or Excluded

Shall Describe Relevant Constraints

Shall Describe Relevant Spec Items

Shall Describe Model Completeness

Shall Describe Limitation of Values

Shall Support Severity Levels for Compliance with Individual Rules of

Shall Describe Rationales of

Extension Mechanisms

Exchange Points

Exchange Points

Exchange Points

Data Exchange Points

for Checking Compliance of AUTOSAR Model Against Profiles for Data Exchange Points

Shall Describe Usage of AUTOSAR

for Comparison of Profiles for Data

for Compatibility of Profiles for Data

Composition of Profiles for Data

Handling of Incomplete Profiles for

5

136 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

Shall Describe Applicability of

<span id="page-135-12"></span>**[RS\_STDT\_00107]** Description of Data Exchange Point

<span id="page-135-4"></span>**[RS\_STDT\_00108]** Description of Data Exchange Point

<span id="page-135-5"></span>**[RS\_STDT\_00109]** Description of Data Exchange Point

<span id="page-135-8"></span>**[RS\_STDT\_00110]** Description of Data Exchange Point

<span id="page-135-11"></span>**[RS\_STDT\_00111]** Description of Data Exchange Point

<span id="page-135-7"></span>**[RS\_STDT\_00113]** Description of Data Exchange Point

<span id="page-135-6"></span>**[RS\_STDT\_00114]** Description of Data Exchange Point

<span id="page-135-10"></span>**[RS\_STDT\_00115]** Description of Data Exchange Point

<span id="page-135-13"></span>**[RS\_STDT\_00116]** Description of Data Exchange Point

<span id="page-135-0"></span>**[RS\_STDT\_00117]** AUTOSAR Shall Provide Guidelines

<span id="page-135-1"></span>**[RS\_STDT\_00118]** AUTOSAR Shall Provide Guidelines

<span id="page-135-2"></span>**[RS\_STDT\_00119]** AUTOSAR Shall provide Rules for

<span id="page-135-9"></span>**[RS\_STDT\_00120]** AUTOSAR Shall Provide Support for

<span id="page-135-3"></span>**[RS\_STDT\_00121]** AUTOSAR Shall Provide Guidance

the Profile

Decisions

Default Values

of Primitive Attributes

Subset of Model

[\[TPS\\_STDT\\_00107\]](#page-105-2) [\[TPS\\_STDT\\_00157\]](#page-97-1)

[\[TPS\\_STDT\\_00175\]](#page-85-7) [\[TPS\\_STDT\\_00176\]](#page-85-8)

4

**Table A.1: RequirementsTracing**

137 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**Requirement Description Satisfied by**

Exchange Points

Modeling Patterns

for Consistency of Profiles for Data

<span id="page-136-1"></span>**[RS\_STDT\_00123]** AUTOSAR Shall Provide Guidance

<span id="page-136-0"></span>**[RS\_STDT\_00125]** Support of AUTOSAR Specific

<span id="page-137-0"></span>**B ARXML Listings**

<span id="page-137-2"></span>[cleState](#page-195-0)s in AUTOSAR.

**<SHORT-NAME>**AutosarLifeCycleStates**</SHORT-NAME>**

respectively [TPS\_GST\_00064].**</L-2>**

**<LIFE-CYCLE-STATE-DEFINITION-GROUP>**

**<!-- LifeCycleState: valid -->**

**<L-4 L=**"EN"**>**VALID**</L-4>**

**<!-- LifeCycleState: draft -->**

**<L-4 L=**"EN"**>**DRAFT**</L-4>**

**<SHORT-NAME>**draft**</SHORT-NAME>**

**<!-- LifeCycleState: candidate -->**

**<L-4 L=**"EN"**>**CANDIDATE**</L-4>**

**<!-- LifeCycleState: obsolete -->**

**<L-4 L=**"EN"**>**OBSOLETE**</L-4>**

**<!-- LifeCycleState: removed -->**

**<L-4 L=**"EN"**>**REMOVED**</L-4>**

**<SHORT-NAME>**removed**</SHORT-NAME>**

**<SHORT-NAME>**obsolete**</SHORT-NAME>**

**<L-1 L=**"EN"**>**If this life cycle state is set, the

should not even appear in documents. **</L-2>**

**<TT TYPE=**"ARMetaClass"**>**Referrable**</TT>**:

**<TT TYPE=**"ARStereotype"**>**atpUriDef**</TT>** attributes of type

**<TT TYPE=**"ARMetaClassRole"**>**LifeCycleInfo.lcObject**</TT>**, respectively **<TT TYPE=**"ARMetaClassRole"**>**LifeCycleInfo.useInstead**</TT>**.**</L-1>**

**<SHORT-NAME>**candidate**</SHORT-NAME>**

**<SHORT-NAME>**valid**</SHORT-NAME>**

**<LIFE-CYCLE-STATE>**

**<LONG-NAME>**

**</LONG-NAME> <DESC>**

**<LIFE-CYCLE-STATE>**

**<LONG-NAME>**

**</LONG-NAME> <DESC>**

**<LIFE-CYCLE-STATE>**

**<LONG-NAME>**

**</LONG-NAME> <DESC>**

**<LIFE-CYCLE-STATE>**

**<LONG-NAME>**

**</LONG-NAME> <DESC>**

**</DESC> <INTRODUCTION> <P>**

**</P> </INTRODUCTION> </LIFE-CYCLE-STATE>**

**<LIFE-CYCLE-STATE>**

**<LONG-NAME>**

**</LONG-NAME> <DESC>**

**</DESC> <INTRODUCTION> <P>**

**</P> </INTRODUCTION> </LIFE-CYCLE-STATE>**

**</LC-STATES>**

**</DESC> </LIFE-CYCLE-STATE>**

**</DESC> </LIFE-CYCLE-STATE>**

**</DESC> </LIFE-CYCLE-STATE>**

**<LONG-NAME>**

**</LONG-NAME> <DESC>**

**</DESC> <LC-STATES>**

**<!-- LifeCycleStateDefinitionGroup: AutosarLifeCycleStates -->**

**<L-4 L=**"EN"**>**Life Cycle Definitions used in AUTOSAR Standards**</L-4>**

<span id="page-137-1"></span>**B.1 LifeCycleStateDefinitionGroup**

ARXML representation of the [LifeCycleStateDefinitionGroup](#page-195-1) and [LifeCy-](#page-195-0)

**<L-2 L=**"EN"**>**This set represents the life cycle definitions used by AUTOSAR on M1 and M2 level. See also [TPS\_GST\_00051]

**<L-2 L=**"EN"**>**This indicates that the related entity is a valid part of the document. This is the default.**</L-2>**

**<L-2 L=**"EN"**>**This indicates that the related entity is introduced newly in the (meta) model but still experimental. This information is published but is subject to be changed without backward compatibility management.**</L-2>**

**<L-2 L=**"EN"**>**This indicates that the entity was introduced by a concept result and is still not validated.**</L-2>**

**<TT TYPE=**"ARMetaClassRole"**>**LifeCycleInfo.remark**</TT>** shall express the recommended alternative solution.**</L-1>**

**<L-2 L=**"EN"**>**This indicates that the related entity is obsolete and kept in the (meta) model for compatibility reasons. **</L-2>**

**<L-2 L=**"EN"**>**This indicates that the related entity is still in the (meta) model for whatever reason. It shall not be used and

138 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**<L-1 L=**"EN"**>**An AUTOSAR release does not contain such elements. It is intended for AUTOSAR internal development. **<BR/>** Removed elements are not included in an .arxml delivery but can be referenced in a LifeCycleInformationSet by using the

**Listing B.1: AUTOSAR Standard [LifeCycleStateDefinitionGroup](#page-195-1)**

**Listing B.2: Scenario for Blueprints of PortInterfaceMapping (1)**

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE"**>**/AUTOSAR/PortInterfaces\_Blueprint/M**</BLUEPRINT-REF> <DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE"**>**/LeftCompany/PortInterfaces/S**</DERIVED-OBJECT-REF>**

**<L-2 L=**"EN"**>**This defines **<E>**how**</E>** S is derived (and therefore mapped to) from M**</L-2>**

139 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**</LIFE-CYCLE-STATE-DEFINITION-GROUP>**

<span id="page-138-2"></span>**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-138-3"></span>**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC> <BLUEPRINT-MAPS> <BLUEPRINT-MAPPING>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**<DESC>**

<span id="page-138-0"></span>**B.2 Example Blueprints**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS> </SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>**LeftCompany**</SHORT-NAME>**

**<SENDER-RECEIVER-INTERFACE> <SHORT-NAME>**S**</SHORT-NAME>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS> </SENDER-RECEIVER-INTERFACE>**

**<BLUEPRINT-MAPPING-SET>**

**</BLUEPRINT-MAPPING> </BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<L-2 L=**"EN"**></L-2>**

**<PORT-INTERFACE-MAPPINGS>**

**<PORT-INTERFACE-MAPPING-SET>**

**<SHORT-NAME>**PortInterfaces**</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**b**</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**a**</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**BlueprintMappingSets**</SHORT-NAME>**

**<SHORT-NAME>**S\_isDerivedFrom\_M**</SHORT-NAME>**

**<SHORT-NAME>**PortInterfaceMappingSets\_Blueprint**</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**BP**</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**SMMap**</SHORT-NAME>**

**<VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**<L-2 L=**"EN"**>**This states **<E>**that**</E>** S is derived from M**</L-2>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

<span id="page-138-1"></span>**B.2.1 Blueprints of [PortInterfaceMapping](#page-199-1)**

**<SHORT-NAME>**PortInterfaces\_Blueprint**</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**M**</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**a**</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**b**</SHORT-NAME>**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/PortInterfaces\_Blueprint/M/a**</FIRST-**

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/LeftCompany/PortInterfaces/S/b**</SECOND-DATA-**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/PortInterfaces\_Blueprint/M/b**</FIRST-**

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/LeftCompany/PortInterfaces/S/a**</SECOND-DATA-**

**Listing B.3: Scenario for Blueprints of PortInterfaceMapping (2)**

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE"**>**/AUTOSAR/PortInterfaces\_Blueprint/M**</BLUEPRINT-REF> <DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE"**>**/RightCompany/PortInterfaces/R**</DERIVED-OBJECT-REF>**

**<L-2 L=**"EN"**>**This defines **<E>**how**</E>** R is derived (and therefore mapped to) from M**</L-2>**

140 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/PortInterfaces\_Blueprint/M/a**</FIRST-**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/PortInterfaces\_Blueprint/M/b**</FIRST-**

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/RightCompany/PortInterfaces/R/y**</SECOND-DATA-**

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/RightCompany/PortInterfaces/R/x**</SECOND-DATA-**

**</DESC> <DATA-MAPPINGS>**

**<DATA-PROTOTYPE-MAPPING>**

**PROTOTYPE-REF> </DATA-PROTOTYPE-MAPPING> <DATA-PROTOTYPE-MAPPING>**

**PROTOTYPE-REF> </DATA-PROTOTYPE-MAPPING>**

**</DATA-MAPPINGS>**

**<SHORT-NAME>**RightCompany**</SHORT-NAME>**

**<SENDER-RECEIVER-INTERFACE> <SHORT-NAME>**R**</SHORT-NAME>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS> </SENDER-RECEIVER-INTERFACE>**

**<BLUEPRINT-MAPPING-SET>**

**</BLUEPRINT-MAPPING> </BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<PORT-INTERFACE-MAPPING-SET>**

**<PORT-INTERFACE-MAPPINGS>**

**<DESC>**

**</DESC> <DATA-MAPPINGS>**

**<SHORT-NAME>**PortInterfaces**</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**x**</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**y**</SHORT-NAME> </VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**BlueprintMappingSets**</SHORT-NAME>**

**<SHORT-NAME>**R\_isDerivedFrom\_M**</SHORT-NAME>**

**<SHORT-NAME>**PortInterfaceMappingSets\_Blueprint**</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**BP**</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**RMMap**</SHORT-NAME>**

**<VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**<DATA-PROTOTYPE-MAPPING>**

**PROTOTYPE-REF> </DATA-PROTOTYPE-MAPPING> <DATA-PROTOTYPE-MAPPING>**

**PROTOTYPE-REF> </DATA-PROTOTYPE-MAPPING>**

**</DATA-MAPPINGS>**

**</PORT-INTERFACE-MAPPINGS> </PORT-INTERFACE-MAPPING-SET>**

**DATA-PROTOTYPE-REF>**

**DATA-PROTOTYPE-REF>**

**</VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**<L-2 L=**"EN"**>**This states **<E>**that**</E>** S is derived from M**</L-2>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-139-0"></span>**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC> <BLUEPRINT-MAPS> <BLUEPRINT-MAPPING>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

**</PORT-INTERFACE-MAPPINGS> </PORT-INTERFACE-MAPPING-SET>**

**DATA-PROTOTYPE-REF>**

**DATA-PROTOTYPE-REF>**

**</VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**Listing B.4: Scenario for Blueprints of PortInterfaceMapping (3)**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/LeftCompany/PortInterfaces/S/b**</FIRST-DATA-**

**<FIRST-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/LeftCompany/PortInterfaces/S/a**</FIRST-DATA-**

**<L-2 L=**"EN"**>**This states **<E>**that**</E>** SRMap is derived from SMMap and RMMap simultaneously**</L-2>**

**Listing B.5: Scenario for Blueprints of PortInterfaceMapping (4)**

**<PORT-PROTOTYPE-BLUEPRINT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT"**>**/AUTOSAR/AISpecification/ PortPrototypeBlueprints\_Blueprint/AccrPedlRat**</PORT-PROTOTYPE-BLUEPRINT-REF>**

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/LeftCompany/PortInterfaceMappingSets\_Blueprint/BP/SMMap**</**

**<DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/Project/PortInterfaceMappingSets/Set1/SRMap**</DERIVED-**

**<BLUEPRINT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/RightCompany/PortInterfaceMappingSets\_Blueprint/BP/RMMap**</**

**<DERIVED-OBJECT-REF DEST=**"PORT-INTERFACE-MAPPING"**>**/Project/PortInterfaceMappingSets/Set1/SRMap**</DERIVED-**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/AISpecification/PortInterfaces\_Blueprint/AccrPedlRat1/

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-SENT**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

141 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/RightCompany/PortInterfaces/R/y**</SECOND-DATA-**

**<SECOND-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/RightCompany/PortInterfaces/R/x**</SECOND-DATA-**

**</AR-PACKAGE>**

<span id="page-140-1"></span>**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC> <BLUEPRINT-MAPS> <BLUEPRINT-MAPPING>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-140-2"></span>**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS> <VFB-TIMING>**

**<SHORT-NAME>**Project**</SHORT-NAME>**

**<DESC>**

**</DESC> <DATA-MAPPINGS>**

**<PORT-INTERFACE-MAPPING-SET> <SHORT-NAME>**Set1**</SHORT-NAME> <PORT-INTERFACE-MAPPINGS>**

**<SHORT-NAME>**PortInterfaceMappingSets**</SHORT-NAME>**

**<DATA-PROTOTYPE-MAPPING>**

**PROTOTYPE-REF>**

**PROTOTYPE-REF> </DATA-PROTOTYPE-MAPPING> <DATA-PROTOTYPE-MAPPING>**

**PROTOTYPE-REF>**

**PROTOTYPE-REF> </DATA-PROTOTYPE-MAPPING>**

**<SHORT-NAME>**BlueprintMappingSets**</SHORT-NAME>**

**<SHORT-NAME>**ProjectMap1**</SHORT-NAME>**

**BLUEPRINT-REF>**

**BLUEPRINT-REF>**

**OBJECT-REF> </BLUEPRINT-MAPPING> </BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

<span id="page-140-0"></span>**B.2.2 Blueprints of [VfbTiming](#page-222-1)**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<TIMING-DESCRIPTIONS>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**VfbTimingBlueprint**</SHORT-NAME>**

**<SHORT-NAME>**vfbTiming\_AccrPedlRat**</SHORT-NAME>**

AccrPedlRat**</DATA-ELEMENT-REF>**

**<SHORT-NAME>**tde\_Vdps\_AccrPedlRat**</SHORT-NAME>**

**<SHORT-NAME>**tde\_Vdpr\_AccrPedlRat**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**OBJECT-REF> </BLUEPRINT-MAPPING> <BLUEPRINT-MAPPING>**

**</VARIABLE-AND-PARAMETER-INTERFACE-MAPPING>**

**</DATA-MAPPINGS>**

**<BLUEPRINT-MAPPING-SET>**

**</PORT-INTERFACE-MAPPINGS> </PORT-INTERFACE-MAPPING-SET>**

**<VARIABLE-AND-PARAMETER-INTERFACE-MAPPING> <SHORT-NAME>**SRMap**</SHORT-NAME>**

**<L-2 L=**"EN"**>**This defines **<E>**how**</E>** S is mapped R**</L-2>**

**<PORT-PROTOTYPE-BLUEPRINT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT"**>**/AUTOSAR/AISpecification/ PortPrototypeBlueprints\_Blueprint/AccrPedlRat**</PORT-PROTOTYPE-BLUEPRINT-REF>**

**<PORT-PROTOTYPE-BLUEPRINT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT"**>**/AUTOSAR/AISpecification/ PortPrototypeBlueprints\_Blueprint/AccrPedlRat**</PORT-PROTOTYPE-BLUEPRINT-REF>**

**<SCOPE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/VfbTimingBlueprint/vfbTiming\_AccrPedlRat/

**Listing B.6: Example for VFB Timing Blueprint**

**<L-2 L=**"EN"**>**comfort. this keyword is used to express something as comfortable or convenient**</L-2>**

**Listing B.7: example for keywords**

142 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

AccrPedlRat**</DATA-ELEMENT-REF>**

AccrPedlRat**</DATA-ELEMENT-REF> </TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**pet\_AccrPedlRat**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-NAME>**ac\_AccrPedlRat**</SHORT-NAME>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

tde\_Vdpr\_AccrPedlRat**</SCOPE-REF>**

<span id="page-141-0"></span>**B.3 Example Keyword ARXMLs**

<span id="page-141-1"></span>**B.3.1 Example ARXML for [Keyword](#page-193-1)s**

**<SHORT-NAME>**AISpecification**</SHORT-NAME>**

**<SHORT-NAME>**KeywordSets**</SHORT-NAME>**

**<SHORT-NAME>**KeywordListComfort**</SHORT-NAME>**

**<CLASSIFICATION>**Condition-Qualifier**</CLASSIFICATION>**

**<SHORT-NAME>**Cmft**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Comfort**</L-4>**

**<ABBR-NAME>**Cmft**</ABBR-NAME> <CLASSIFICATIONS>**

**</CLASSIFICATIONS>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<KEYWORDS> <KEYWORD>**

**<LONG-NAME>**

**</LONG-NAME> <DESC>**

**</DESC>**

**</KEYWORD> </KEYWORDS> </KEYWORD-SET> </ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

**<SHORT-NAME>**tde\_Vdp\_AccrPedlRat**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>**false**</IS-EXTERNAL>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS> <PERIODIC-EVENT-TRIGGERING>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<MAXIMUM>**

**</MAXIMUM>**

**</VFB-TIMING> </ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-141-2"></span>**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS> <KEYWORD-SET>**

**</AGE-CONSTRAINT> </TIMING-REQUIREMENTS>**

**<AGE-CONSTRAINT>**

**</EVENT-REF>**

**<CSE-CODE>**0**</CSE-CODE>**

**<CSE-CODE>**0**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING>**

**<CSE-CODE>**0**</CSE-CODE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/AISpecification/PortInterfaces\_Blueprint/AccrPedlRat1/

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**VARIABLE-DATA-PROTOTYPE-RECEIVED**</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/AISpecification/PortInterfaces\_Blueprint/AccrPedlRat1/

**<EVENT-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/VfbTimingBlueprint/vfbTiming\_AccrPedlRat/tde\_Vdp\_AccrPedlRat

<span id="page-142-5"></span><span id="page-142-0"></span>**B.3.2 Example ARXML for Stem Relation of Keywords**

<span id="page-142-1"></span>**B.3.3 Example for [BlueprintPolicyNotModifiable](#page-163-0)**

**Listing B.8: Example for Stem Relation of Keywords**

<span id="page-142-3"></span>**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/Platform/ImplementationDataTypes\_Blueprint/uint8**</**

**<ARRAY-SIZE BLUEPRINT-VALUE=**"{ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/CsmEncryptResultMaxLength}"**>**undefined**</ARRAY-SIZE>**

**Listing B.9: Example for BlueprintPolicyNotModifiable**

**Listing B.10: Example for BlueprintPolicyList**

143 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

Line 100 --> **<AR-PACKAGE>**

> **<ELEMENTS> <COLLECTION>**

> > **<ELEMENT-REFS>**

**</SW-DATA-DEF-PROPS>**

**<CATEGORY>**ARRAY**</CATEGORY> <BLUEPRINT-POLICYS> <BLUEPRINT-POLICY-SINGLE>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE>**

**<COMPU-CONST>**

**</COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE>**

**<TYPE-EMITTER>**RTE**</TYPE-EMITTER> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE> </BLUEPRINT-POLICY-SINGLE> </BLUEPRINT-POLICYS> <SUB-ELEMENTS>**

**<IMPLEMENTATION-DATA-TYPE-ELEMENT>**

**<CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**</SUB-ELEMENTS>**

**<P>**

**</P>**

**</IMPLEMENTATION-DATA-TYPE-ELEMENT>**

**<SHORT-NAME>**Collections**</SHORT-NAME>**

**<CATEGORY>**RELATION**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**IMPLEMENTATION-DATA-TYPE-REF> </SW-DATA-DEF-PROPS-CONDITIONAL> </SW-DATA-DEF-PROPS-VARIANTS>**

**<ATTRIBUTE-NAME>**SHORT-NAME**</ATTRIBUTE-NAME>**

**<SHORT-NAME>**Csm\_EncryptResultType**</SHORT-NAME>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x22**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x22**</UPPER-LIMIT>**

**<VT>**CNV2XMSG\_TIMECONFIDENCE\_000\_000\_000\_000\_5**</VT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x23**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x23**</UPPER-LIMIT>**

**<VT>**CNV2XMSG\_TIMECONFIDENCE\_000\_000\_000\_000\_2**</VT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x24**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x24**</UPPER-LIMIT>**

**<VT>**CNV2XMSG\_TIMECONFIDENCE\_000\_000\_000\_000\_1**</VT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x25**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x25**</UPPER-LIMIT>**

**<VT>**CNV2XMSG\_TIMECONFIDENCE\_000\_000\_000\_000\_05**</VT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x26**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0x26**</UPPER-LIMIT>**

**<SHORT-NAME>**Drv\_declinations**</SHORT-NAME>**

**<COLLECTION-SEMANTICS>**DECLINATION\_OF**</COLLECTION-SEMANTICS>**

**<ELEMENT-REF BASE=**"KW" **DEST=**"KEYWORD"**>**KeywordList/Drvr**</ELEMENT-REF>**

**<SHORT-NAME NAME-PATTERN=**"Csm\_EncryptResultType\_{Crypto}"**>**Csm\_EncryptResultType**</SHORT-NAME>**

<span id="page-142-4"></span><span id="page-142-2"></span>**B.3.4 Example for [BlueprintPolicyList](#page-163-1)**

**<L-1 L=**"EN"**>**Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}**</L-1>**

<span id="page-143-0"></span>**B.3.5 Example for [BlueprintPolicySingle](#page-163-2)**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**AFbForCmft**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Acceleration Feedback for Comfort**</L-4>**

**<ATTRIBUTE-NAME>**INTERFACE-REF**</ATTRIBUTE-NAME>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE> </BLUEPRINT-POLICY-SINGLE> </BLUEPRINT-POLICYS>**

<span id="page-143-2"></span>**<BLUEPRINT-POLICY-SINGLE>**

**<P>**

**</P>**

<span id="page-143-3"></span>**<P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE> </BLUEPRINT-POLICY-SINGLE>**

**PROVIDED-INTERFACE-TREF>**

NAME/text()="Data"]).

**<BLUEPRINT-DERIVATION-GUIDE>**

**</BLUEPRINT-DERIVATION-GUIDE> </BLUEPRINT-POLICY-SINGLE>**

/text()="Data"]**</ATTRIBUTE-NAME>**

<span id="page-143-4"></span>**<BLUEPRINT-POLICY-SINGLE>**

**<P>**

**</P>**

**<PORT-PROTOTYPE-BLUEPRINT>**

**<BLUEPRINT-POLICYS> <BLUEPRINT-POLICY-SINGLE>**

**<P>**

**</P>**

**</PORT-PROTOTYPE-BLUEPRINT>**

**<LONG-NAME>**

**</LONG-NAME> <DESC>**

**</DESC>**

<span id="page-143-1"></span>The listing [B.11](#page-143-1) illustrates the use of [BlueprintPolicySingle](#page-163-2).

VLC) to Adaptive Cruise Control (ACC). This information is used for comfort reasons.**</L-2>**

**<L-1 L=**"EN"**>**Shall only refer to an interface of vendor xyz with the same shortname.**</L-1>**

NAME[@NAME-PATTERN='{Name}\_AsymDecrypt']).

**<SHORT-NAME NAME-PATTERN=**"{Name}\_AsymDecrypt"**>**AsymDecrypt**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Cluster of information regarding acceleration and acceleration saturation feedbacks from Vehicle Longitudinal Control (

**<INTERFACE-REF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/AISpecification/PortInterfaces\_Blueprint/AFbForCmft1**</INTERFACE-REF>**

**<ATTRIBUTE-NAME>**PORTS/P-PORT-PROTOTYPE/SHORT-NAME[@NAME-PATTERN='{Name}\_AsymDecrypt']**</ATTRIBUTE-NAME>**

This results in the selection of the element node illustrated in listing [B.13.](#page-143-3)

**<L-1 L=**"EN"**>**Name = {ecuc(Csm/CsmAsymDecrypt/CsmAsymDecryptConfig.SHORT-NAME)}**</L-1>**

**<L-1 L=**"EN"**>**Data = {ecuc(Dem/DemGeneral/DemDataElementClass.SHORT-NAME)}**</L-1>**

**Listing B.11: Example for BlueprintPolicySingle**

In listing [B.12](#page-143-2) the [BlueprintPolicySingle](#page-163-2) selects an element node with attribute which equals a defined string (PORTS/P-PORT-PROTOTYPE/SHORT-

**Listing B.12: Example for BlueprintPolicySingle with attribute name pattern**

**<PROVIDED-INTERFACE-TREF DEST=**"CLIENT-SERVER-INTERFACE"**>**/AUTOSAR/Csm/ClientServerInterfaces\_Blueprint/CsmAsymDecrypt**</**

**Listing B.13: Selected element node <SHORT-NAME>**

In listing [B.14](#page-143-4) the [BlueprintPolicySingle](#page-163-2) selects an element node which contains a defined text pattern (OPERATIONS/CLIENT-SERVER-OPERATION[SHORT-NAME/text()="ReadData"]/ARGUMENTS/ARGUMENT-DATA-PROTOTYPE[SHORT-

**<ATTRIBUTE-NAME>**OPERATIONS/CLIENT-SERVER-OPERATION[SHORT-NAME/text()="ReadData"]/ARGUMENTS/ARGUMENT-DATA-PROTOTYPE[SHORT-NAME

**Listing B.14: Example for BlueprintPolicySingle with text pattern**

This results in the selection of the element node (ARGUMENTS/ARGUMENT-DATA-PROTOTYPE/SHORT-NAME) with SHORT-NAME equal to 'Data' in case (CLIENT-

144 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

SERVER-OPERATION/SHORT-NAME) is equal to 'ReadData', see listing [B.15.](#page-144-3)

**<L-1 L=**"EN"**>**The server is not allowed to return E\_NOT\_OK, but shall always provide a valid data value (e.g. a default/ replacement value in an error-case) to Dcm/Dem nevertheless the signature of the operation includes E\_NOT\_OK to ensure compatibility between server runnable and RTE Call API, since the RTE may return negative Std\_Return values

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/Dem/ImplementationDataTypes\_Blueprint/DataArrayType**</TYPE-TREF>**

**<POSSIBLE-ERROR-REF DEST=**"APPLICATION-ERROR"**>**/AUTOSAR/Dem/ClientServerInterfaces\_Blueprint/DataServices/E\_OK**</POSSIBLE-**

**Listing B.15: Example for BlueprintPolicySingle with text pattern**

Example [B.16](#page-144-2) shows examples of references to standardized and custom specification

**<L-2 L=**"EN"**>**Reference to STANDARDIZED deliverable via alternativeName. The name of the deliverable contains spaces and

**<L-2 L=**"EN"**>**Reference to STANDARDIZED Specification via alternative name that represents the title of the specification**</L-2**

145 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**<POSSIBLE-ERROR-REF DEST=**"APPLICATION-ERROR"**>**/AUTOSAR/Dem/ClientServerInterfaces\_Blueprint/DataServices/E\_NOT\_OK**</POSSIBLE**

**<OPERATIONS>**

<span id="page-144-3"></span>**<CLIENT-SERVER-OPERATION>**

**<INTRODUCTION> <P>**

**</P> </INTRODUCTION> <ARGUMENTS>**

**</ARGUMENTS> <POSSIBLE-ERROR-REFS>**

<span id="page-144-2"></span>elements.

**<DATA-EXCHANGE-POINT>**

**<REFERENCED-BASELINE>**

**<STANDARD-REVISIONS>**

**</STANDARD-REVISIONS> <CUSTOM-SPECIFICATION-REFS>**

**</CUSTOM-SDG-DEF-REFS> </REFERENCED-BASELINE> <SPECIFICATION-SCOPE>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<DESC>**

**> </DESC>**

**</CUSTOM-SPECIFICATION-REFS> <CUSTOM-SDG-DEF-REFS>**

**<SPECIFICATION-DOCUMENT-SCOPES> <SPECIFICATION-DOCUMENT-SCOPE> <SHORT-NAME>**Methodology**</SHORT-NAME>**

> **<IN-SCOPE>**true**</IN-SCOPE> <DOCUMENT-ELEMENT-SCOPES> <DOCUMENT-ELEMENT-SCOPE>**

**</OPERATIONS>**

**ERROR-REF>**

**-ERROR-REF> </POSSIBLE-ERROR-REFS> </CLIENT-SERVER-OPERATION>**

**<SHORT-NAME>**ReadData**</SHORT-NAME>**

**<ARGUMENT-DATA-PROTOTYPE> <SHORT-NAME>**Data**</SHORT-NAME>**

**<DIRECTION>**OUT**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE>**

in certain cases (e.g. partition of server stopped)**</L-1>**

<span id="page-144-0"></span>**B.4 Example Profiles of Data Exchange Points**

**<CUSTOM-SPECIFICATION-REF DEST=**"DOCUMENTATION"**>**CustomSpecificationOfOS**</CUSTOM-SPECIFICATION-REF> <CUSTOM-SPECIFICATION-REF DEST=**"DOCUMENTATION"**>**CustomDataFormatExtensions**</CUSTOM-SPECIFICATION-REF>**

<span id="page-144-1"></span>**B.4.1 Referencing Specification Elements**

**<CUSTOM-SDG-DEF-REF DEST=**"SDG-DEF"**>**SafetyExtensionSdgDef**</CUSTOM-SDG-DEF-REF>**

**<L-2 L=**"EN"**>**Reference to STANDARDIZED element via shortName**</L-2>**

thus it is required to use the alternativeName**</L-2>**

**<ALTERNATIVE-NAME>**Specification of Operating System**</ALTERNATIVE-NAME>**

**<ALTERNATIVE-NAME>**ECU System Description**</ALTERNATIVE-NAME>**

**<SHORT-NAME>**ExampleDataExchangePointWithCustomExtensions**</SHORT-NAME>**

**<STANDARD-REVISION>**CP R4.2.2**</STANDARD-REVISION>**

**<SHORT-NAME>**Topology**</SHORT-NAME>**

**<SHORT-NAME>**ECU\_System\_Description**</SHORT-NAME>**

**<SHORT-NAME>**Specification\_of\_Operating\_System**</SHORT-NAME>**

**<IN-SCOPE>**true**</IN-SCOPE> </DOCUMENT-ELEMENT-SCOPE> <DOCUMENT-ELEMENT-SCOPE>**

**<IN-SCOPE>**true**</IN-SCOPE> </DOCUMENT-ELEMENT-SCOPE> </DOCUMENT-ELEMENT-SCOPES> </SPECIFICATION-DOCUMENT-SCOPE> <SPECIFICATION-DOCUMENT-SCOPE>**

**<IN-SCOPE>**true**</IN-SCOPE> <DOCUMENT-ELEMENT-SCOPES> <DOCUMENT-ELEMENT-SCOPE>**

**<IN-SCOPE>**true**</IN-SCOPE>**

**<DOCUMENT-ELEMENT-SCOPES> <DOCUMENT-ELEMENT-SCOPE>**

**<IN-SCOPE>**true**</IN-SCOPE> </DOCUMENT-ELEMENT-SCOPE> </DOCUMENT-ELEMENT-SCOPES> </SPECIFICATION-DOCUMENT-SCOPE> <SPECIFICATION-DOCUMENT-SCOPE>**

**<IN-SCOPE>**true**</IN-SCOPE>**

**<IN-SCOPE>**true**</IN-SCOPE> </DOCUMENT-ELEMENT-SCOPE> </DOCUMENT-ELEMENT-SCOPES> </SPECIFICATION-DOCUMENT-SCOPE> </SPECIFICATION-DOCUMENT-SCOPES>**

**<SHORT-NAME>**StructuredReq**</SHORT-NAME>**

**<SHORT-NAME>**Invariant**</SHORT-NAME>**

**<SEVERITY>**WARNING**</SEVERITY>**

**<SHORT-NAME>**SafetyExtension**</SHORT-NAME>**

**<SHORT-NAME>**CUSTOM\_constr\_0001Tailoring**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Reference to STANDARDIZED constraint via shortName**</L-2>**

**<L-2 L=**"EN"**>**Reference to CUSTOM constraint via shortName path**</L-2>**

**<L-1 L=**"EN"**>**The description of the custom requirement**</L-1>**

**</DOCUMENT-ELEMENT-SCOPE> </DOCUMENT-ELEMENT-SCOPES> </SPECIFICATION-DOCUMENT-SCOPE> <SPECIFICATION-DOCUMENT-SCOPE>**

**<DOCUMENT-ELEMENT-SCOPES> <DOCUMENT-ELEMENT-SCOPE>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <CLASS-CONTENTS>**

> **<SDG-TAILORINGS> <SDG-TAILORING>**

**</CLASS-CONTENTS> </CONCRETE-CLASS-TAILORING>**

**</CLASS-TAILORINGS> <CONSTRAINT-TAILORINGS> <CONSTRAINT-TAILORING>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<DOCUMENTATION-CONTENT> <CHAPTER>**

**<STRUCTURED-REQ>**

**<DESCRIPTION> <P>**

**</P> </DESCRIPTION> <RATIONALE> <P>**

**</SDG-TAILORING> </SDG-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<IN-SCOPE>**true**</IN-SCOPE> </CONSTRAINT-TAILORING> <CONSTRAINT-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <SEVERITY>**ERROR**</SEVERITY>**

**</CONSTRAINT-TAILORING> </CONSTRAINT-TAILORINGS> </DATA-FORMAT-TAILORING> </DATA-EXCHANGE-POINT> <DOCUMENTATION>**

**<SHORT-NAME>**constr\_2508**</SHORT-NAME>**

**<SHORT-NAME>**CustomSpecificationOfOS**</SHORT-NAME>**

**<SHORT-NAME>**FunctionalExtensions**</SHORT-NAME>**

**<SHORT-NAME>**Custom\_SRS\_Os\_00001**</SHORT-NAME>**

**<CLASS-CONTENT-CONDITIONAL>**

**CUSTOM-DOCUMENT-ELEMENT-REF>**

**<SHORT-NAME>**Software\_Component\_Template**</SHORT-NAME>**

**<SHORT-NAME>**TPS\_SWCT\_01251**</SHORT-NAME>**

**<ALTERNATIVE-NAME>**Software Component Template**</ALTERNATIVE-NAME>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**</SPECIFICATION-SCOPE> <DATA-FORMAT-TAILORING> <CLASS-TAILORINGS>**

**<SHORT-NAME>**SRS\_Os\_11005**</SHORT-NAME>**

**<SHORT-NAME>**CustomSpecificationOfOsScope**</SHORT-NAME>**

**<SHORT-NAME>**Custom\_SRS\_Os\_00001\_Scope**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Reference to STANDARDIZED requirement via shortName**</L-2>**

**<L-2 L=**"EN"**>**Reference to CUSTOM requirement via shortName path**</L-2>**

**<L-2 L=**"EN"**>**Reference to STANDARDIZED specItem via shortName**</L-2>**

**<CUSTOM-DOCUMENTATION-REF DEST=**"DOCUMENTATION"**>**CustomSpecificationOfOS**</CUSTOM-DOCUMENTATION-REF>**

**<SDG-CLASS-REF DEST=**"SDG-CLASS"**>**SafetyExtensionSdgDef/SafetyRequirement**</SDG-CLASS-REF>**

**<CONSTRAINT-REF DEST=**"TRACEABLE-TEXT"**>**CustomDataFormatExtensions/CustomConstraints/CUSTOM\_constr\_0001**</CONSTRAINT-REF>**

146 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**<CUSTOM-DOCUMENT-ELEMENT-REF DEST=**"STRUCTURED-REQ"**>**CustomSpecificationOfOS/FunctionalExtensions/Custom\_SRS\_Os\_00001**</**

**<L-1 L=**"EN"**>**The rationale of the custom requirement**</L-1>**

**<SHORT-NAME>**CustomDataFormatExtensions**</SHORT-NAME>**

**<SHORT-NAME>**CustomConstraints**</SHORT-NAME>**

**<SHORT-NAME>**SafetyExtensionSdgDef**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Sdgs used for safety extensions**</L-2>**

**<SHORT-NAME>**SafetyRequirement**</SHORT-NAME>**

**<L-2 L=**"EN"**>**[TPS\_SAFEX\_00104] Status attribute**</L-2>**

**<EXTENDS-META-CLASS>**StructuredReq**</EXTENDS-META-CLASS>**

**<L-2 L=**"EN"**>**[TPS\_SAFEX\_00104] Status attribute**</L-2>**

Example [B.17](#page-147-0) specifies a [ClassTailoring](#page-101-0) that

"ECU\_SYSTEM\_DESCRIPTION"

reachable elements.

stricted to 100.

fibexElement

**<L-2 L=**"EN"**>**[TPS\_SAFEX\_00201] ASIL attribute of safety requirements**</L-2>**

**<PATTERN>**QM|A|B|C|D|QM(A)|QM(B)|QM(C)|QM(D)|A(B)|A\(C\)|A(D)|B(B)|B(C)|B(D)|C(C)|C(D)|D(D)**</PATTERN>**

**Listing B.16: Referencing Specification Elements**

• Requires exactly one instance of the meta class System in the complete model.

• This instance of System is a validationRoot element for determining the set of

• The value of the attribute category of that System shall be

• The number of elements that are referenced by System.fibexElement is re-

• Exactly one instance of EcuInstance shall be referenced in the role System.

147 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-146-0"></span>**B.4.2 Class Tailoring With MultiplicityRestrictions and ValueRestrictions**

**<SHORT-NAME>**CUSTOM\_constr\_0001**</SHORT-NAME> <CATEGORY>**CONSTRAINT\_ITEM**</CATEGORY>**

**<L-1 L=**"EN"**>**Description of the custom constraint**</L-1>**

**</P> </RATIONALE> </STRUCTURED-REQ>**

**<DOCUMENTATION-CONTENT> <CHAPTER>**

**</CHAPTER> </DOCUMENTATION-CONTENT>**

**<TRACE>**

**<P>**

**</P> </TRACE> </CHAPTER> </DOCUMENTATION-CONTENT>**

**</DOCUMENTATION> <SDG-DEF>**

**<DESC>**

**</DESC> <GID>**SAFEX**</GID>**

**<ATTRIBUTES>**

**<DESC>**

**</DESC> <GID>**ASIL**</GID>**

**<DESC>**

**</DESC> <GID>**STATUS**</GID> </SDG-PRIMITIVE-ATTRIBUTE>**

**</ATTRIBUTES> </SDG-CLASS>**

**<SDG-PRIMITIVE-ATTRIBUTE> <SHORT-NAME>**asil**</SHORT-NAME>**

**</SDG-PRIMITIVE-ATTRIBUTE> <SDG-PRIMITIVE-ATTRIBUTE> <SHORT-NAME>**status**</SHORT-NAME>**

**<DESC>**

**</DESC> <SDG-CLASSES> <SDG-CLASS>**

**</DOCUMENTATION> <DOCUMENTATION>**

• Exactly one instance of CanCluster shall be referenced in the role System.

**Listing B.17: Example of Class Tailoring With MultiplicityRestrictions and**

148 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

fibexElement

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**Invariant**</SHORT-NAME>**

**<PRIMITIVE-ATTRIBUTE-TAILORING> <SHORT-NAME>**category**</SHORT-NAME> <IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> <VALUE-RESTRICTION>**

**</VALUE-RESTRICTION> </PRIMITIVE-ATTRIBUTE-TAILORING>**

**<REFERENCE-TAILORING>**

**<DESC> <L-2 L=**"EN"**>**

**</L-2> </DESC>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**</TYPE-TAILORINGS>**

**</REFERENCE-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<VALIDATION-ROOT>**true**</VALIDATION-ROOT>**

**ValueRestriction**

**</CLASS-CONTENTS>**

**</CONCRETE-CLASS-TAILORING>**

**<SEVERITY>**ERROR**</SEVERITY>**

and at most 100 elements.

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> <TYPE-TAILORINGS>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> </CONCRETE-CLASS-TAILORING> <CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> </CONCRETE-CLASS-TAILORING>**

**<UNRESOLVED-REFERENCE-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY> </UNRESOLVED-REFERENCE-RESTRICTION>**

**<SHORT-NAME>**fibexElement**</SHORT-NAME>**

<span id="page-147-0"></span>**<L-2 L=**"EN"**>**The model shall contain exactly one instance.**</L-2>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<PATTERN>**ECU\_SYSTEM\_DESCRIPTION**</PATTERN>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**100**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**ECUInstance**</SHORT-NAME>**

**<SHORT-NAME>**CanCluster**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

This reference is a collection of all elements that belong to the System. We expect at least one element

**<L-2 L=**"EN"**>**exactly one ECU instance is required**</L-2>**

**<L-2 L=**"EN"**>**exactly one CanCluster is required**</L-2>**

**<L-2 L=**"EN"**>**The category shall be set to ECU\_SYSTEM\_DESCRIPTION**</L-2>**

**<CONCRETE-CLASS-TAILORING> <SHORT-NAME>**System**</SHORT-NAME>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS>**

**<CLASS-CONTENTS>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

<span id="page-148-0"></span>**B.4.3 Class Tailoring With Global and Local MultiplicityRestrictions**

be defined explicitly by adding further multiplicity restrictions.

• PRPortPrototypes are not allowed.

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<L-2 L=**"EN"**>**No restriction with respect to the number of PortPrototypes**</L-2>**

149 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

**<L-2 L=**"EN"**>**No restriction with respect to multiplicity of PPortPrototypes**</L-2>**

**<L-2 L=**"EN"**>**No PRPortPrototypes are allowed in the set of reachable elements**</L-2>**

**<L-2 L=**"EN"**>**No restriction with respect to multiplicity of RPortPrototypes**</L-2>**

**<DATA-EXCHANGE-POINT>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<DESC> <L-2 L=**"EN"**>**

**</DESC>**

**<DATA-FORMAT-TAILORING> <CLASS-TAILORINGS> <!-- -->**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**INFO**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING> <CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING> <CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**INFO**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**</CONCRETE-CLASS-TAILORING> <CONCRETE-CLASS-TAILORING>**

ParameterSwComponentTypes.

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**INFO**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING> <SHORT-NAME>**port**</SHORT-NAME>**

**<DESC>**

**</DESC>**

**<CLASS-CONTENTS>**

**<!-- -->**

<span id="page-148-1"></span>**<SHORT-NAME>**MyExchangePointPorts**</SHORT-NAME>**

**<SHORT-NAME>**PPortPrototype**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**0**</UPPER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>**ParameterSwComponentType**</SHORT-NAME>**

No restriction with respect to the number of used

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>**invariant**</SHORT-NAME>**

**<MULTIPLICITY-RESTRICTION> <SEVERITY>**INFO**</SEVERITY>**

In the context of the ParameterSwComponentType only PPortPrototypes are allowed. (constr\_1092)**</L-2>**

**<VALIDATION-ROOT>**false**</VALIDATION-ROOT>**

**<VALIDATION-ROOT>**false**</VALIDATION-ROOT>**

**<SHORT-NAME>**PRPortPrototype**</SHORT-NAME>**

**<VALIDATION-ROOT>**false**</VALIDATION-ROOT>**

**<SHORT-NAME>**RPortPrototype**</SHORT-NAME>**

Example [B.18](#page-148-1) specifies [ClassTailoring](#page-101-0)s that express the following semantics:

• PPortPrototypes and RPortPrototypes are in scope an may be used without restrictions with respect to the multiplicity. Any exception from this rule has to

• In the context of an ParameterSwComponentType an additional restriction ap-

plies which disallows the usage of RPortPrototypes in the role port.

**</MULTIPLICITY-RESTRICTION> <TYPE-TAILORINGS> <!--**

**<CONCRETE-CLASS-TAILORING>**

**<MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> </CONCRETE-CLASS-TAILORING>**

**--> <!--**

**-->**

**</CLASS-CONTENTS>**

**</CLASS-TAILORINGS> </DATA-FORMAT-TAILORING> </DATA-EXCHANGE-POINT>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <CLASS-CONTENTS>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**</CONCRETE-CLASS-TAILORING>**

**<DESC>**

**</DESC>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<VALIDATION-ROOT>**true**</VALIDATION-ROOT>**

Example [B.19](#page-149-1) specifies:

<span id="page-149-1"></span>**<SHORT-NAME>**SwcInternalBehavior**</SHORT-NAME>**

**<SHORT-NAME>**Invariant**</SHORT-NAME>**

**<IN-SCOPE>**true**</IN-SCOPE> <TYPE-TAILORINGS>**

**<CONCRETE-CLASS-TAILORING>**

**<DESC>**

**<IN-SCOPE>**true**</IN-SCOPE> <CLASS-CONTENTS>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

> **-2> </DESC>**

ReceiverInterface.

**<SHORT-NAME>**explicitInterRunnableVariable**</SHORT-NAME>**

**<SHORT-NAME>**VariableDataPrototype**</SHORT-NAME>**

**<SHORT-NAME>**initValue**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**Invariant**</SHORT-NAME>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> </AGGREGATION-TAILORING>**

**No additional restriction for PRPortPrototypes: Globally defined ClassTailoring applies which does not allow the use of PRPortPrototypes in the context of all references and aggregations**

**No additional restriction for PPortPrototypes: Globally defined ClassTailoring applies which allows for unrestricted number of PPortPrototypes in the context of all references and aggregations**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**0**</UPPER-MULTIPLICITY>**

<span id="page-149-0"></span>**B.4.4 Class Tailoring That Depends On the Using Role**

**<L-2 L=**"EN"**>**No RPortPrototypes are allowed at ParameterSwComponentTypes**</L-2>**

**Listing B.18: Example of Class Tailoring With Global and Local MultiplicityRestrictions**

• The initValue of a VariableDataPrototype is optional if the Variable-DataPrototype is used in the roles implicitInterRunnableVariable or

• The initValue of a VariableDataPrototype shall not exist if the VariableDataPrototype is used in the role dataElement of a Sender-

**<L-2 L=**"EN"**>**[TPS\_SWCT\_01268] Definition of initValue for a VariableDataPrototype or a ParameterDataPrototype**</L**

150 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

implicitInterRunnableVariable of a SwcInternalBehavior.

**<SHORT-NAME>**RPortPrototype**</SHORT-NAME>**

**</ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<VALIDATION-ROOT>**false**</VALIDATION-ROOT>**

**<SHORT-NAME>**implicitInterRunnableVariable**</SHORT-NAME>**

**<SHORT-NAME>**VariableDataPrototype**</SHORT-NAME>**

**<SHORT-NAME>**initValue**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<L-2 L=**"EN"**>**[TPS\_SWCT\_01268] Definition of initValue for a VariableDataPrototype or a ParameterDataPrototype**</L**

**<L-2 L=**"EN"**>**[TPS\_SWCT\_01269] In PortInterfaces, initial values defined for DataPrototypes are ignored**</L-2>**

**Listing B.19: Example of Class Tailoring That Depends On the Using Role**

151 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**<SHORT-NAME>**Invariant**</SHORT-NAME>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<VALIDATION-ROOT>**false**</VALIDATION-ROOT>**

**</CLASS-CONTENTS>**

**<IN-SCOPE>**true**</IN-SCOPE> <TYPE-TAILORINGS>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> <AGGREGATION-TAILORING>**

**</CONCRETE-CLASS-TAILORING>**

**<CONCRETE-CLASS-TAILORING>**

**<DESC>**

**</CLASS-CONTENTS>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**</CLASS-CONTENTS> </CONCRETE-CLASS-TAILORING> <CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <CLASS-CONTENTS>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**</CONCRETE-CLASS-TAILORING>**

**<SHORT-NAME>**SenderReceiverInterface**</SHORT-NAME>**

**<SHORT-NAME>**dataElement**</SHORT-NAME>**

**<SHORT-NAME>**VariableDataPrototype**</SHORT-NAME>**

**<SHORT-NAME>**initValue**</SHORT-NAME>**

**<UPPER-MULTIPLICITY>**0**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**Invariant**</SHORT-NAME>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION>**

**</MULTIPLICITY-RESTRICTION> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<SHORT-NAME>**Invariant**</SHORT-NAME>**

**<IN-SCOPE>**true**</IN-SCOPE> <TYPE-TAILORINGS>**

**<CONCRETE-CLASS-TAILORING>**

**<DESC>**

**</DESC>**

**</CLASS-CONTENTS> </CONCRETE-CLASS-TAILORING>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**</CLASS-CONTENTS> </CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <CLASS-CONTENTS>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <CLASS-CONTENTS>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

> **-2> </DESC>**

<span id="page-151-0"></span>**B.4.5 Class Tailoring That Depends On the Value of an Attribute**

<span id="page-151-1"></span>category for ImplementationDataType" in the [\[1\]](#page-8-0).

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <CLASS-CONTENTS>**

**<DESC>**

**</DESC>**

**<CONDITION>**

**</CONDITION> <ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS>**

**<DESC>**

**</DESC>**

**<SHORT-NAME>**ImplementationDataType**</SHORT-NAME>**

ImplementationDataTypes.**</L-2>**

**<SHORT-NAME>**Invariant**</SHORT-NAME>**

**<PRIMITIVE-ATTRIBUTE-TAILORING> <SHORT-NAME>**category**</SHORT-NAME>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION>**

**</MULTIPLICITY-RESTRICTION>**

**<PRIMITIVE-ATTRIBUTE-CONDITION> <PATTERN>**VALUE**</PATTERN>**

**</PRIMITIVE-ATTRIBUTE-CONDITION>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> <TYPE-TAILORINGS>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <CLASS-CONTENTS>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS>**

**<SHORT-NAME>**swDataDefProps**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>**SwDataDefProps**</SHORT-NAME>**

**<SHORT-NAME>**Invariant**</SHORT-NAME>**

**<PRIMITIVE-ATTRIBUTE-TAILORING>**

**<SHORT-NAME>**annotation**</SHORT-NAME> <IN-SCOPE>**true**</IN-SCOPE> </AGGREGATION-TAILORING> <REFERENCE-TAILORING>**

**<SHORT-NAME>**baseType**</SHORT-NAME> <IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**<SHORT-NAME>**compuMethod**</SHORT-NAME>**

**<SHORT-NAME>**dataConstr**</SHORT-NAME> <IN-SCOPE>**true**</IN-SCOPE> </REFERENCE-TAILORING> <PRIMITIVE-ATTRIBUTE-TAILORING>**

**<SHORT-NAME>**displayFormat**</SHORT-NAME>**

**<SHORT-NAME>**implementationDataType**</SHORT-NAME>**

**</MULTIPLICITY-RESTRICTION> </REFERENCE-TAILORING> <REFERENCE-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> </REFERENCE-TAILORING> <REFERENCE-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> </PRIMITIVE-ATTRIBUTE-TAILORING>**

**<IN-SCOPE>**false**</IN-SCOPE>**

**<REFERENCE-TAILORING>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<IN-SCOPE>**true**</IN-SCOPE> </PRIMITIVE-ATTRIBUTE-TAILORING> <AGGREGATION-TAILORING>**

**<SHORT-NAME>**additionalNativeTypeQualifier**</SHORT-NAME>**

**<VALUE-RESTRICTION>**

**</VALUE-RESTRICTION> </PRIMITIVE-ATTRIBUTE-TAILORING>**

**</ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL> <CLASS-CONTENT-CONDITIONAL> <SHORT-NAME>**VALUE**</SHORT-NAME>**

**-REF>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<DEFAULT-VALUE-HANDLING>**NO-DEFAULT**</DEFAULT-VALUE-HANDLING>**

Example [B.20](#page-151-1) specifies a [ClassTailoring](#page-101-0) that specifies the content model of an instance of SwDataDefProps if it attached to an ImplementationDataType with category VALUE or DATA\_REFERENCE as described in table "Allowed Attributes vs.

**<L-2 L=**"EN"**>**Example that demonstates how to express complex constraints as defined in [constr\_1009] SwDataDefProps applicable to

**<L-2 L=**"EN"**>**[TPS\_SWCT\_01251] Limited set of values for category are applicable for ImplementationDataType.**</L-2>**

**<ATTRIBUTE-REF DEST=**"PRIMITIVE-ATTRIBUTE-TAILORING"**>**ExampleClassTailoring/ImplementationDataType/Invariant/category**</ATTRIBUTE**

152 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**<PATTERN>**VALUE|DATA\_REFERENCE|FUNCTION\_REFERENCE|TYPE\_REFERENCE|STRUCTURE|UNION|ARRAY**</PATTERN>**

**</REFERENCE-TAILORING> <AGGREGATION-TAILORING>**

**<!-- ... --> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<SHORT-NAME>**DATA\_REFERENCE**</SHORT-NAME>**

**<PRIMITIVE-ATTRIBUTE-CONDITION> <PATTERN>**DATA\_REFERENCE**</PATTERN>**

**</PRIMITIVE-ATTRIBUTE-CONDITION>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> <TYPE-TAILORINGS>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <CLASS-CONTENTS>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS>**

**<SHORT-NAME>**swDataDefProps**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>**SwDataDefProps**</SHORT-NAME>**

**<SHORT-NAME>**Invariant**</SHORT-NAME>**

**<PRIMITIVE-ATTRIBUTE-TAILORING>**

**<SHORT-NAME>**annotation**</SHORT-NAME> <IN-SCOPE>**true**</IN-SCOPE> </AGGREGATION-TAILORING> <REFERENCE-TAILORING>**

**<SHORT-NAME>**baseType**</SHORT-NAME> <IN-SCOPE>**false**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**<SHORT-NAME>**compuMethod**</SHORT-NAME> <IN-SCOPE>**false**</IN-SCOPE> </REFERENCE-TAILORING> <REFERENCE-TAILORING>**

**<SHORT-NAME>**dataConstr**</SHORT-NAME> <IN-SCOPE>**false**</IN-SCOPE> </REFERENCE-TAILORING> <PRIMITIVE-ATTRIBUTE-TAILORING>**

**<SHORT-NAME>**displayFormat**</SHORT-NAME>**

**<SHORT-NAME>**invalidValue**</SHORT-NAME>**

**<SHORT-NAME>**implementationDataType**</SHORT-NAME>**

**</MULTIPLICITY-RESTRICTION> </REFERENCE-TAILORING> <REFERENCE-TAILORING>**

**<IN-SCOPE>**false**</IN-SCOPE> </PRIMITIVE-ATTRIBUTE-TAILORING>**

**<IN-SCOPE>**false**</IN-SCOPE> </REFERENCE-TAILORING> <AGGREGATION-TAILORING>**

**<IN-SCOPE>**false**</IN-SCOPE> </AGGREGATION-TAILORING>**

**<REFERENCE-TAILORING>**

**<!-- ... --> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**</CLASS-CONTENTS> </CONCRETE-CLASS-TAILORING>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**</CLASS-CONTENTS> </CONCRETE-CLASS-TAILORING>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<IN-SCOPE>**true**</IN-SCOPE> </PRIMITIVE-ATTRIBUTE-TAILORING> <AGGREGATION-TAILORING>**

**<SHORT-NAME>**additionalNativeTypeQualifier**</SHORT-NAME>**

**</CLASS-CONTENTS> </CONCRETE-CLASS-TAILORING>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL> <CLASS-CONTENT-CONDITIONAL>**

**<CONDITION>**

**</CONDITION> <ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**-REF>**

**<IN-SCOPE>**true**</IN-SCOPE> </AGGREGATION-TAILORING>**

**<SHORT-NAME>**invalidValue**</SHORT-NAME>**

**<ATTRIBUTE-REF DEST=**"PRIMITIVE-ATTRIBUTE-TAILORING"**>**ExampleClassTailoring/ImplementationDataType/Invariant/category**</ATTRIBUTE**

**Listing B.20: Example of Class Tailoring That Depends On the Value of an Attribute**

<span id="page-153-0"></span>**B.4.6 Class Tailoring That Depends on Existence of Attribute**

<span id="page-153-1"></span>nRomBlocks is mandatory and its value shall be bigger than 1.

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**INFO**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<DESC>**

**</DESC>**

**<CLASS-CONTENTS>**

**<DESC>**

**</DESC> <CONDITION>**

**</CONDITION> <ATTRIBUTE-TAILORINGS> <AGGREGATION-TAILORING>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<SHORT-NAME>**NvBlockDescriptor**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY>**

**<SHORT-NAME>**romBlock**</SHORT-NAME>**

**<SHORT-NAME>**Invariant**</SHORT-NAME>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL> <CLASS-CONTENT-CONDITIONAL>**

**<SHORT-NAME>**UsingRomBlock**</SHORT-NAME>**

**<AGGREGATION-CONDITION>**

**</AGGREGATION-CONDITION>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> <TYPE-TAILORINGS>**

**<CLASS-CONTENTS>**

**<CONCRETE-CLASS-TAILORING>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION>**

**<CLASS-CONTENT-CONDITIONAL>**

**<ATTRIBUTE-TAILORINGS>**

**<DESC>**

**</DESC>**

**<L-2 L=**"EN"**>**The input may contain a 'NvBlockDescriptor'.**</L-2>**

**<UPPER-MULTIPLICITY-INFINITE>**true**</UPPER-MULTIPLICITY-INFINITE>**

**<L-2 L=**"EN"**>**The input may contain a 'romBlock'.**</L-2>**

**<L-2 L=**"EN"**>**Content that is required if romBlock is defined**</L-2>**

**<L-2 L=**"EN"**>**The input may contain 'nvBlockNeeds'.**</L-2>**

**<LOWER-MULTIPLICITY>**0**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**NvBlockNeeds**</SHORT-NAME>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<SHORT-NAME>**Invariant**</SHORT-NAME>**

**<PRIMITIVE-ATTRIBUTE-TAILORING> <SHORT-NAME>**nRomBlocks**</SHORT-NAME>**

romBlock.**</L-2>**

**<IN-SCOPE>**true**</IN-SCOPE> <MULTIPLICITY-RESTRICTION> <SEVERITY>**ERROR**</SEVERITY>**

**</MULTIPLICITY-RESTRICTION> <VALUE-RESTRICTION>**

**</VALUE-RESTRICTION> </PRIMITIVE-ATTRIBUTE-TAILORING>**

**</ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**<LOWER-MULTIPLICITY>**1**</LOWER-MULTIPLICITY> <UPPER-MULTIPLICITY>**1**</UPPER-MULTIPLICITY>**

**<MIN INTERVAL-TYPE=**"CLOSED"**>**1**</MIN>**

**<SHORT-NAME>**nvBlockNeeds**</SHORT-NAME>**

Example [B.21](#page-153-1) specifies a [ClassTailoring](#page-101-0) that specifies the content model of a class that depends on the existence of an attribute: If there exists an NvBlockDescriptor.romBlock then NvBlockDescriptor.nvBlockNeeds.-

**<AGGREGATION-REF DEST=**"AGGREGATION-TAILORING"**>**ExampleClassTailoring/NvBlockDescriptor/Invariant/romBlock**</AGGREGATION-REF>**

**<L-2 L=**"EN"**>**'nRomBlocks' shall be present and greater than 0 in case the enclosing NvBlockDescriptor has a

**</CLASS-CONTENTS>**

**</TYPE-TAILORINGS> </AGGREGATION-TAILORING> </ATTRIBUTE-TAILORINGS> </CLASS-CONTENT-CONDITIONAL>**

**</CLASS-CONTENTS> </CONCRETE-CLASS-TAILORING>**

**</CONCRETE-CLASS-TAILORING>**

**<VALIDATION-ROOT>**false**</VALIDATION-ROOT>**

**Listing B.21: Example of Class Tailoring That Depends on Existence of Attribute**

<span id="page-155-0"></span>**C Mentioned Class Tables**

<span id="page-155-1"></span>packages of course).

*Class ARElement* (abstract)

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Class* **ARPackage**

*[Referrable](#page-201-1)*

*Aggregated by* [ARPackage](#page-155-2)[.arPackage,](#page-156-2) [AUTOSAR](#page-156-0)[.arPackage](#page-156-3) *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

Set, Unit, UnitGroup, *UploadablePackageElement*, ViewMapSet

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

<span id="page-155-2"></span>**Table C.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*,

5

156 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

ARPackages are open sets. This means that in a file based description system multiple files can be used

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1) Subclasses* [AclObjectSet,](#page-157-0) [AclOperation,](#page-158-0) [AclPermission,](#page-158-1) [AclRole,](#page-158-2) [AliasNameSet,](#page-159-0) ApplicabilityInfoSet, Application

> Partition, *AutosarDataType*, *BaseType*, [BlueprintMappingSet,](#page-33-0) [BswEntryRelationshipSet,](#page-50-1) [BswModule](#page-167-0) [Description,](#page-167-0) [BswModuleEntry,](#page-170-0) [BuildActionManifest,](#page-172-0) CalibrationParameterValueSet, ClientIdDefinitionSet, [ClientServerInterfaceToBswModuleEntryBlueprintMapping,](#page-173-0) [Collection,](#page-174-0) [CompuMethod,](#page-175-0) [Consistency](#page-178-0) [NeedsBlueprintSet,](#page-178-0) ConstantSpecification, ConstantSpecificationMappingSet, CpSoftwareCluster, Cp SoftwareClusterBinaryManifestDescriptor, CpSoftwareClusterMappingSet, CpSoftwareClusterResource Pool, CryptoEllipticCurveProps, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, CryptoSignatureScheme, [DataConstr,](#page-178-1) [DataExchangePoint,](#page-77-0) DataTransformation Set, [DataTypeMappingSet,](#page-179-1) DdsCpConfig, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, [Documentation,](#page-180-1) E2EProfileCompatibilityProps, [Ecuc](#page-184-1) [DefinitionCollection,](#page-184-1) EcucDestinationUriDefSet, EcucModuleConfigurationValues, [EcucModuleDef,](#page-186-2) Ecuc ValueCollection, EndToEndProtectionSet, EthIpProps, EthTcpIpIcmpProps, EthTcpIpProps, Evaluated VariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, FirewallRule, [Flat](#page-189-2) [Map,](#page-189-2) GeneralPurposeConnection, HwCategory, HwElement, HwType, *IEEE1722TpConnection*, IPSec ConfigProps, IPv6ExtHeaderFilterSet, *IdsCommonElement*, IdsDesign, *Implementation*, ImpositionTime DefinitionGroup, InterpolationRoutineMappingSet, J1939ControllerApplication, [KeywordSet,](#page-193-4) [LifeCycle](#page-194-0) [InfoSet,](#page-194-0) [LifeCycleStateDefinitionGroup,](#page-195-1) LogAndTraceMessageCollectionSet, MacSecGlobalKayProps, MacSecParticipantSet, McFunction, McGroup, [ModeDeclarationGroup,](#page-196-2) ModeDeclarationMappingSet, Os TaskProxy, PhysicalDimension, PhysicalDimensionMappingSet, *[PortInterface](#page-199-0)*, [PortInterfaceMappingSet,](#page-200-1) [PortPrototypeBlueprint,](#page-59-0) PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, [SdgDef,](#page-206-1) SignalServiceTranslationPropsSet, SomeipSdClientEventGroup TimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroupTimingConfig, SomeipSdServerServiceInstanceConfig, [SwAddrMethod,](#page-208-0) SwAxisType, SwComponentMapping Constraints, *[SwComponentType](#page-209-0)*, SwRecordLayout, SwSystemconst, SwSystemconstantValueSet, [Swc](#page-216-1) [BswMapping,](#page-216-1) System, SystemSignal, SystemSignalGroup, TDCpSoftwareClusterMappingSet, Tcp OptionFilterSet, *TimingExtension*, TlsConnectionGroup, TlvDataIdDefinitionSet, TransformationProps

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

**Table C.2: ARPackage**

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

<span id="page-156-3"></span>arPackage [ARPackage](#page-155-2) \* aggr This is the top level package in an AUTOSAR model.

**Tags:**

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

5

157 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

Point.shortLabel

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=10

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

atp.Splitkey=adminData xml.sequenceOffset=10

attribute within the references. **Stereotypes:** atpSplitable

atp.Splitkey=referenceBase.shortLabel

<span id="page-156-2"></span>arPackage [ARPackage](#page-155-2) \* aggr This represents a sub package within an ARPackage,

<span id="page-156-1"></span>element PackageableElement \* aggr Elements that are part of this package

*Class* **ARPackage**

*Class* **AUTOSAR**

*Base ARObject*

fileInfo Comment

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-156-0"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

intended for example to represent disclaimers and legal

4

<span id="page-157-1"></span>introduction [DocumentationBlock](#page-180-0) 0..1 aggr This represents an introduction on the Autosar file. It is

<span id="page-157-0"></span>**Table C.3: AUTOSAR**

*Note* This meta class represents the ability to denote a set of objects for which roles and rights (access control

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

aclScope AclScopeEnum 1 attr this indicates the scope of the referenced objects. collection [Collection](#page-174-0) 0..1 ref This indicates that the relevant objects are specified via a

object [Referrable](#page-201-1) \* ref This association applies a particular (usually small) set of

objectDefinition AtpDefinition \* ref This denotes an object by its definition. For example the

**Table C.4: AclObjectSet**

158 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

lists) shall be defined. It basically can define the objects based on

• the definition of the object (in a definition - value pattern)

notes.

**Tags:** xml.sequenceOffset=20

\* attr This specifies that the considered objects as instances of

\* aggr This indicates an engineering object. The AclPermission relates to all objects in this partial model.

placed in the specified engineering object.

the ones being derived from the associated blueprint.

This also implies that the other objects in this set shall be

Note that semantic constraints apply with respect to

objects (e.g. a singular package). Main usage is, if one does not want to create a collection specifically for access

right to manipulate the value of a particular ecuc parameter is denoted by reference to the definition of the

Note that this can also be a reference to a Standard Module Definition. Therefore it is stereotyped by atpUri

the denoted meta class.

**Stereotypes:** atpUriDef

<<atpSplitable>>

control.

parameter.

**Stereotypes:** atpUriDef

Def.

collection.

[AtpBlueprint](#page-160-0) \* ref This association indicates that the considered objects are

*Class* **AUTOSAR**

*Class* **AclObjectSet**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

aclObjectClass ReferrableSubtypes Enum

derivedFrom Blueprint

engineering Object

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

• the artifact in which the objects are serialized

**Tags:** atp.recommendedPackage=AclObjectSets

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

• the nature of objects • the involved blueprints

• individual reference objects

*Attribute Type Mult. Kind Note*

AutosarEngineering

Object

*Class* **AclOperation**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Class* **AclPermission**

model.

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Class* **AclRole**

implied Operation

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

**Tags:** atp.recommendedPackage=AclOperations

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

**Tags:** atp.recommendedPackage=AclPermissions

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::RolesAndRights

**Tags:** atp.recommendedPackage=AclRoles

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

involved parties.

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Attribute Type Mult. Kind Note*

<span id="page-158-0"></span>objects in an AUTOSAR model.

*Attribute Type Mult. Kind Note*

*Note* This meta class represents the ability to denote a particular operation which may be performed on

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

<span id="page-158-1"></span>**Table C.5: AclOperation**

*Note* This meta class represents the ability to represent permissions granted on objects in an AUTOSAR

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

aclContext NameToken \* attr This attribute is intended to specify the context under

aclObject [AclObjectSet](#page-157-0) \* ref This denotes an object to which the AclPermission

aclOperation [AclOperation](#page-158-0) \* ref This denotes an operation which is granted by the given

aclRole [AclRole](#page-158-2) \* ref This denotes the role (individual or even organization) for

aclScope AclScopeEnum 1 attr This indicates the scope of applied permissions: explicit,

**Table C.6: AclPermission**

*Note* This meta class represents the ability to specify a particular role which is used to grant access rights to

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

**Table C.7: AclRole**

159 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

ldapUrl UriString 0..1 attr This is an URL which allows to represent users or

<span id="page-158-2"></span>AUTOSAR model. The purpose of this meta-class is to support the mutual agreements between the

[AclOperation](#page-158-0) \* ref This indicates that the related operations are also implied.

operation.

stakeholders.

AclPermission.

descendant, dependent;

which the AclPermission. is granted.

organizations taking the particular role.

times.

applies.

Therefore the permission is also granted for this

which the AclPemission is applicable. The values are subject to mutual agreement between the involved

For examples the values can be the names of binding

*Class* **AliasNameSet**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=AliasNameSets

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, ApplicationPrimitiveDataType

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

owned by a particular ClientServerOperation.

*Aggregated by AtpClassifier*.atpFeature, [ClientServerOperation](#page-173-1)[.argument](#page-174-1) *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

<span id="page-159-0"></span>A2L-Generator.

*Class ApplicationDataType* (abstract)

Types only.

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Class* **ArgumentDataPrototype**

direction ArgumentDirection Enum

serverArgument ImplPolicy

*[Referrable](#page-196-1)*, *[Referrable](#page-201-1)*

ServerArgumentImpl PolicyEnum

*Note* This meta-class represents a set of AliasNames. The AliasNameSet can for example be an input to the

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

<span id="page-159-1"></span>**Table C.8: AliasNameSet**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *AtpClassifier*, *AtpType*, *AutosarDataType*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

<span id="page-159-2"></span>**Table C.9: ApplicationDataType**

*Note* An argument of an operation, much like a data element, but also carries direction information and is

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

**Table C.10: ArgumentDataPrototype**

160 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**Tags:**

Point.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 attr This attribute specifies the direction of the argument

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

primitive arguments and structures.

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for

prototype.

atp.Splitkey=aliasName.shortLabel, aliasName.variation

aliasName AliasNameAssignment \* aggr AliasNames contained in the AliasNameSet.

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:** atp.Splitkey=symbolProps.shortName

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Class AtomicSwComponentType* (abstract)

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Class AtpBlueprint* (abstract)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-160-2"></span>distributed across multiple ECUs.

<span id="page-160-4"></span>Type, ServiceSwComponentType

*Attribute Type Mult. Kind Note*

blueprint meta-classes inherit from this one. *Base ARObject*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

element derived from this blueprint.

*Class AtpBlueprintMapping* (abstract)

*Aggregated by* [BlueprintMappingSet.](#page-33-0)[blueprintMap](#page-33-3)

*Base ARObject Subclasses* [BlueprintMapping](#page-162-1)

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior [SwcInternalBehavior](#page-216-0) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to act as a Blueprint. As this class is an abstract one, particular

*Subclasses* [ARPackage,](#page-155-2) *AbstractImplementationDataType*, [AclObjectSet,](#page-157-0) [AclOperation,](#page-158-0) [AclPermission,](#page-158-1) [AclRole,](#page-158-2)

blueprintPolicy [BlueprintPolicy](#page-162-0) \* aggr This role indicates whether the blueprintable element will

<span id="page-160-1"></span>**Table C.12: AtpBlueprint**

5

161 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to express a particular mapping between a blueprint and an

Particular mappings are defined by specializations of this meta-class.

<span id="page-160-3"></span>[Blueprint,](#page-59-0) [SwAddrMethod,](#page-208-0) [SwBaseType,](#page-209-2) *[SwComponentType](#page-209-0)*, [VfbTiming](#page-222-1)

[AliasNameSet,](#page-159-0) *[ApplicationDataType](#page-159-1)*, [BswEntryRelationshipSet,](#page-50-1) [BswModuleDescription,](#page-167-0) [BswModule](#page-170-0) [Entry,](#page-170-0) *BuildActionEntity*, [BuildActionEnvironment,](#page-172-1) [BuildActionManifest,](#page-172-0) [ClientServerInterfaceToBsw](#page-173-0) [ModuleEntryBlueprintMapping,](#page-173-0) [CompuMethod,](#page-175-0) [ConsistencyNeeds,](#page-177-0) [DataConstr,](#page-178-1) [DataTypeMappingSet,](#page-179-1) [EcucDefinitionCollection,](#page-184-1) EcucDestinationUriDefSet, [EcucModuleDef,](#page-186-2) [FlatMap,](#page-189-2) [ImpositionTime,](#page-193-0) ImpositionTimeDefinitionGroup, [KeywordSet,](#page-193-4) [LifeCycleState,](#page-195-0) [LifeCycleStateDefinitionGroup,](#page-195-1) [Mode](#page-196-2) [DeclarationGroup,](#page-196-2) *[PortInterface](#page-199-0)*, *[PortInterfaceMapping](#page-199-1)*, [PortInterfaceMappingSet,](#page-200-1) [PortPrototype](#page-59-0)

<span id="page-160-0"></span>**Table C.11: AtomicSwComponentType**

*[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*, *[SwComponentType](#page-209-0) Subclasses* ApplicationSwComponentType, ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

ComponentType.

**Stereotypes:** atpSplitable

be modifiable or not modifiable.

4

<span id="page-161-0"></span>**Table C.13: AtpBlueprintMapping**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to be derived from a Blueprint. As this class is an abstract one,

*Subclasses* [ARPackage,](#page-155-2) *AbstractImplementationDataType*, [AclObjectSet,](#page-157-0) [AclOperation,](#page-158-0) [AclPermission,](#page-158-1) [AclRole,](#page-158-2)

[AtpBlueprintable](#page-161-0) 1 ref This represents the bluprinted elements which shall be

[AliasNameSet,](#page-159-0) *[ApplicationDataType](#page-159-1)*, [BswEntryRelationshipSet,](#page-50-1) [BswModuleDescription,](#page-167-0) [BswModule](#page-170-0) [Entry,](#page-170-0) *BuildActionEntity*, [BuildActionEnvironment,](#page-172-1) [BuildActionManifest,](#page-172-0) [CompuMethod,](#page-175-0) [Consistency](#page-177-0) [Needs,](#page-177-0) [DataConstr,](#page-178-1) [DataTypeMappingSet,](#page-179-1) [EcucDefinitionCollection,](#page-184-1) EcucDestinationUriDefSet, [Ecuc](#page-186-2) [ModuleDef,](#page-186-2) [FlatMap,](#page-189-2) [ImpositionTime,](#page-193-0) ImpositionTimeDefinitionGroup, [KeywordSet,](#page-193-4) [LifeCycleState,](#page-195-0) [Life](#page-195-1) [CycleStateDefinitionGroup,](#page-195-1) [ModeDeclarationGroup,](#page-196-2) *[PortInterface](#page-199-0)*, *[PortInterfaceMapping](#page-199-1)*, [PortInterface](#page-200-1)

[MappingSet,](#page-200-1) *[PortPrototype](#page-200-0)*, [SwAddrMethod,](#page-208-0) [SwBaseType,](#page-209-2) *[SwComponentType](#page-209-0)*, [VfbTiming](#page-222-1)

<span id="page-161-1"></span>**Table C.14: AtpBlueprintable**

*Aggregated by [AttributeValueVariationPoint](#page-40-0)*[.bindingTime,](#page-41-5) ConditionByFormula.bindingTime, FMFeature.maximum

SelectedBindingTime, FMFeatureSelection.minimumSelectedBindingTime

linkTime Configure what is included in object code, and what is omitted Based on which variant(s) are selected

5

162 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

IntendedBindingTime, FMFeature.minimumIntendedBindingTime, FMFeatureSelection.maximum

E.g. for modules that are delivered as object code (as opposed to those that are delivered as source

*Note* This enumerator specifies the applicable binding times for the pre build variation points.

• Coding by hand, based on requirements document. • Tool based code generation, e.g. from a model.

• Only code for the selected variant(s) is actually generated.

**Stereotypes:** atpAbstract; atpUriDef **Tags:** xml.sequenceOffset=50

mapped to the blueprint. **Stereotypes:** atpAbstract **Tags:** xml.sequenceOffset=60

*Class AtpBlueprintMapping* (abstract)

*Class AtpBlueprintable* (abstract)

*Enumeration* **BindingTimeEnum**

*Literal Description*

code)

codeGeneration

Time

atpBlueprinted Element

*Attribute Type Mult. Kind Note*

atpBlueprint [AtpBlueprint](#page-160-0) 1 ref This represents the blueprint.

particular blueprintable meta-classes inherit from this one.

*Base ARObject*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

• The model may contain variants.

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

4

because they are not required for the selected variant, because they are incompatible with the selected variant, because they require resources that are not present in the selected variant. Object code is only generated for the selected variant(s). The code that is excluded at this stage code will

preCompileTime This is typically the C-Preprocessor. Exclude parts of the code from the compilation process, e.g.,

• SWC Prototypes and the Connections between SWCprototypes.

<span id="page-162-4"></span>**Table C.15: BindingTimeEnum**

*Note* This class express the extension of the Formula Language to provide formalized blueprint-Value resp.

<span id="page-162-5"></span>ecuc EcucDefinitionElement 1 ref The EcucDefinitionElement serves as a argument for the

<span id="page-162-1"></span>**Table C.16: BlueprintFormula**

verbatim MultiLanguageVerbatim 1 aggr This represents an informal term in the expression as

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Generic

<span id="page-162-3"></span>derivedObject [AtpBlueprintable](#page-161-0) 1 ref This represents the object which was derived from the

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* This meta-class represents the ability to indicate whether blueprintable elements will be modifiable or not

<span id="page-162-0"></span>**Table C.17: BlueprintMapping**

5

163 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

formular.

blueprint.

verbatim text. Note that the result of this is same as

formula keyword "undefined".

• Designing the Communication Matrix and Data Mapping

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintFormula

*Enumeration* **BindingTimeEnum**

systemDesignTime • Designing the VFB.

not be available at later stages. **Tags:** atp.EnumerationLiteralIndex=2

• Designing the Topology

*Class* <<atpMixedString>> **BlueprintFormula**

blueprintCondition.

*Class* **BlueprintMapping**

Blueprint

*Class BlueprintPolicy* (abstract)

modifiable.

*Base ARObject*, *[AtpBlueprintMapping](#page-160-1) Aggregated by* [BlueprintMappingSet.](#page-33-0)[blueprintMap](#page-33-3)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

• Software Component types (PortInterfaces).

• ECUs and interconnecting Networks

**Tags:** atp.EnumerationLiteralIndex=3

*Base ARObject*, *FormulaExpression*, *SwSystemconstDependentFormula*

*Note* This meta-class represents the ability to map two an object and its blueprint.

<span id="page-162-2"></span>blueprint [AtpBlueprint](#page-160-0) 1 ref This represents the mapped blueprint.

For navigation over the model a subset of xpath

number is not constraint it shall be set to "undefined".

**Tags:** vh.latestBindingTime=blueprintDerivationTime

number is not constraint it shall be set to "undefined".

**Tags:** vh.latestBindingTime=blueprintDerivationTime

expressions is used.

4

attributeName String 1 attr This identifies the related attribute of a BlueprintPolicy.

<span id="page-163-1"></span>**Table C.18: BlueprintPolicy**

PositiveInteger 1 attr Maximum number of elements in list. If the maximum

PositiveInteger 1 attr Minimum number of elements in the list. If the minimum

<span id="page-163-0"></span>**Table C.19: BlueprintPolicyList**

<span id="page-163-2"></span>**Table C.20: BlueprintPolicyNotModifiable**

**Table C.21: BlueprintPolicySingle**

164 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* The class represents that the related attribute is modifiable during the blueprinting. It applies only to

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure

*Note* The class represents that the related attribute is not modifiable during the blueprinting.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::AbstractBlueprintStructure *Note* The class represents that the related attribute is modifiable during the blueprinting. It applies only to

*Class BlueprintPolicy* (abstract)

*Aggregated by [AtpBlueprint](#page-160-0)*[.blueprintPolicy](#page-160-3)

*Class* **BlueprintPolicyList**

*Aggregated by [AtpBlueprint](#page-160-0)*[.blueprintPolicy](#page-160-3)

*Class* **BlueprintPolicyNotModifiable**

*Base ARObject*, *[BlueprintPolicy](#page-162-0) Aggregated by [AtpBlueprint](#page-160-0)*[.blueprintPolicy](#page-160-3)

*Class* **BlueprintPolicySingle**

*Aggregated by [AtpBlueprint](#page-160-0)*[.blueprintPolicy](#page-160-3)

<span id="page-163-3"></span>maxNumberOf Elements

<span id="page-163-4"></span>minNumberOf Elements

*Subclasses BlueprintPolicyModifiable*, [BlueprintPolicyNotModifiable](#page-163-0)

*Attribute Type Mult. Kind Note*

attribute with upper multiplicity greater than 1.

*Base ARObject*, *[BlueprintPolicy](#page-162-0)*, *BlueprintPolicyModifiable*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

attribute with upper multiplicity equal 1. *Base ARObject*, *[BlueprintPolicy](#page-162-0)*, *BlueprintPolicyModifiable*

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*

*Class* **BswInternalBehavior**

<span id="page-164-1"></span>arTypedPer Instance Memory

bswPerInstance MemoryPolicy

distinguished Partition

Description.

*[Referrable](#page-196-1)*, *[Referrable](#page-201-1)*

BswPerInstance MemoryPolicy

BswDistinguished Partition

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Aggregated by AtpClassifier*.atpFeature, [BswModuleDescription](#page-167-0)[.internalBehavior](#page-168-2)

*Note* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-190-0)*, *InternalBehavior*, *[Multilanguage](#page-196-1)*

<span id="page-164-0"></span>Scheduler. It is possible to have several different BswInternalBehaviors referring to the same BswModule

[VariableDataPrototype](#page-222-0) \* aggr Defines an AUTOSAR typed memory-block that needs to

objects.

**Tags:**

generation.

**Tags:**

**Tags:**

Label

**Tags:**

**Tags:**

Label

**Tags:**

Label

5

165 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

clientPolicy BswClientPolicy \* aggr Policy for a requiredClientServerEntry. The policy selects

entity BswModuleEntity \* aggr A code entity for which the behavior is described

event BswEvent \* aggr An event required by this module behavior.

be available for each instance of the Basic Software Module. The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the Basic Software Module's

implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

selects the options of the Schedule Manager API

atp.Splitkey=bswPerInstanceMemoryPolicy, bswPer InstanceMemoryPolicy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

the options of the Schedule Manager API generation.

atp.Splitkey=clientPolicy, clientPolicy.variationPoint.short

atp.Splitkey=entity.shortName, entity.variationPoint.short

atp.Splitkey=event.shortName, event.variationPoint.short

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

enclosing BswModuleEntity can be executed. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=distinguishedPartition.shortName, distinguishedPartition.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Indicates an abstract partition context in which the

xml.sequenceOffset=60

xml.sequenceOffset=5

xml.sequenceOffset=10

\* aggr Policy for a arTypedPerInstanceMemory The policy

\* aggr Policy for an ExclusiveArea in this BswInternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=includedDataTypeSet

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Policy for an internalTriggeringPoint in this BswInternal

**Stereotypes:** atpSplitable; atpVariation

\* aggr Implementation policy for the reception of mode switches. **Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=modeSenderPolicy, modeSender

Behavior. The policy selects the options of the Schedule

atp.Splitkey=parameterPolicy, parameterPolicy.variation

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=25

xml.sequenceOffset=20

Manager API generation.

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

module for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

xml.sequenceOffset=2

Manager API generation.

\* aggr An internal triggering point.

**Tags:**

**Tags:**

**Tags:**

BswModeSenderPolicy \* aggr Implementation policy for providing a mode group.

parameterPolicy BswParameterPolicy \* aggr Policy for a perInstanceParameter in this BswInternal

5

166 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**Tags:**

**Tags:**

Point.shortLabel

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

API generation.

**Tags:**

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a basic software

The policy selects the options of the Schedule Manager

**Tags:** atp.Splitkey=includedModeDeclarationGroupSet

atp.Splitkey=internalTriggeringPoint.shortName, internal

Behavior.. The policy selects the options of the Schedule

atp.Splitkey=internalTriggeringPointPolicy, internal TriggeringPointPolicy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=modeReceiverPolicy, modeReceiver

4

*Class* **BswInternalBehavior**

Policy

BswExclusiveArea

IncludedMode DeclarationGroupSet

Point

BswInternalTriggering

BswInternalTriggering

BswModeReceiver

Policy

PointPolicy

exclusiveArea Policy

includedData TypeSet

includedMode Declaration GroupSet

internal TriggeringPoint

internal TriggeringPoint Policy

modeReceiver Policy

modeSender Policy

4

Behavior.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Label

sendPolicy BswDataSendPolicy \* aggr Policy for a providedData. The policy selects the options

5

167 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

\* aggr Describes a read only memory object containing

software emulation of calibration data.

\* aggr Data reception policy for inter-partition and/or inter-core

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Optional definition of one or more prefixes to be used for

**Stereotypes:** atpSplitable; atpVariation

NamePrefix.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of the Schedule Manager API generation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Policy for a releasedTrigger. The policy selects the

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

to support implementation variants. **Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=45

xml.sequenceOffset=55

communication.

Point.shortLabel

the BswScheduler.

xml.sequenceOffset=50

characteristic value(s) needed by this BswInternal Behavior. The role name perInstanceParameter is chosen in analogy to the similar role in the context of SwcInternal

In contrast to constantMemory, this object is not allocated locally by the module's code, but by the BSW Scheduler and it is accessed from the BSW module via the BSW Scheduler API. The main use case is the support of

The aggregation is subject to variability with the purpose

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=receptionPolicy, receptionPolicy.variation

options of the Schedule Manager API generation.

atp.Splitkey=releasedTriggerPolicy, releasedTrigger

atp.Splitkey=schedulerNamePrefix.shortName, scheduler

atp.Splitkey=sendPolicy, sendPolicy.variationPoint.short

*Class* **BswInternalBehavior**

receptionPolicy BswDataReception Policy

BswReleasedTrigger

BswSchedulerName

Policy

Prefix

releasedTrigger Policy

schedulerName

Prefix

ParameterData Prototype

perInstance Parameter

4

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies a trigger to be directly implemented via OS

**Stereotypes:** atpSplitable; atpVariation

Implementation.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Documentation.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=20

xml.sequenceOffset=6

0..1 aggr This adds a documentation to the BSW module.

atp.Splitkey=bswModuleDependency.shortName, bsw ModuleDependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=bswModuleDocumentation, bswModule

xml.sequenceOffset=40

xml.sequenceOffset=15

**Stereotypes:** atpSplitable

atp.Splitkey=serviceDependency.ident.shortName, serviceDependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=triggerDirectImplementation, triggerDirect

**Tags:** atp.Splitkey=variationPointProxy.shortName

The aggregation is subject to variability with the purpose to support the conditional existence of ServiceNeeds. The aggregation is splitable in order to support that ServiceNeeds might be provided in later development

particular item.

steps.

**Tags:**

calls.

**Tags:**

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

<span id="page-167-0"></span>**Table C.22: BswInternalBehavior**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it describes a BSW module, the short name of this element equals the name of the BSW module.

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

BswModuleDependency \* aggr Describes the dependency to another BSW module.

**Tags:**

**Tags:**

5

168 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Class* **BswInternalBehavior**

BswService Dependency

BswTriggerDirect Implementation

*Class* **BswModuleDescription**

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

*Aggregated by* [ARPackage](#page-155-2)[.element,](#page-156-1) *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> SwComponent Documentation

**Tags:** atp.recommendedPackage=BswModuleDescriptions

service Dependency

triggerDirect Implementation

variationPoint Proxy

bswModule Dependency

bswModule Documentation

Replacement of outgoingCallback / requiredEntry.

atp.Splitkey=expectedEntry.bswModuleEntry, expected

called by other modules. This includes "main" functions, interrupt routines, and callbacks. Replacement of

atp.Splitkey=implementedEntry.bswModuleEntry, implementedEntry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

ModuleDescription can be distributed over several physical files. Therefore the aggregation is <<atp

AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally chosen.

which can be called from another partition or core.This entry is declared locally to this context and will be connected to the requiredClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=providedClientServerEntry.shortName, providedClientServerEntry.variationPoint.shortLabel

order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData of another or the same module via the configuration of the BSW Scheduler.

atp.Splitkey=providedData.shortName, provided

atp.Splitkey=internalBehavior.shortName

\* aggr Specifies that this module provides a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=55

xml.sequenceOffset=45

**Stereotypes:** atpSplitable; atpVariation

Entry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

providedEntry / expectedCallback. **Stereotypes:** atpSplitable; atpVariation

4

**Tags:**

[BswModuleEntry](#page-170-0) \* ref Specifies an entry provided by this module which can be

**Tags:**

Splitable>>.

Scheduler.

**Tags:**

**Tags:**

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=65

**Tags:** xml.sequenceOffset=5

<span id="page-168-2"></span>internalBehavior [BswInternalBehavior](#page-164-0) \* aggr The various BswInternalBehaviors associated with a Bsw

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by the

<span id="page-168-3"></span>providedData [VariableDataPrototype](#page-222-0) \* aggr Specifies a data prototype provided by this module in

5

169 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-168-1"></span>expectedEntry [BswModuleEntry](#page-170-0) \* ref Indicates an entry which is required by this module.

*Class* **BswModuleDescription**

<span id="page-168-0"></span>implemented Entry

providedClient ServerEntry

BswModuleClientServer

Entry

4

releasedTrigger Trigger \* aggr A Trigger released by this module or cluster. It can be

\* aggr A set of modes which is owned and provided by this

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module requires a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=60

atp.Splitkey=requiredData.shortName, required

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=35

xml.sequenceOffset=50

atp.Splitkey=releasedTrigger.shortName, released

which can be implemented on another partition or core.This entry is declared locally to this context and will be connected to the providedClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=requiredClientServerEntry.shortName, requiredClientServerEntry.variationPoint.shortLabel

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

ComponentType.

xml.sequenceOffset=25

SwComponentType.

**Tags:**

**Tags:**

Scheduler.

**Tags:**

**Tags:**

<span id="page-169-0"></span>requiredData [VariableDataPrototype](#page-222-0) \* aggr Specifies a data prototype required by this module in oder

5

170 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

module or cluster. It can be connected to the required ModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via ports by an associated ServiceSwComponentType, EcuAbstraction SwComponentType or ComplexDeviceDriverSw

atp.Splitkey=providedModeGroup.shortName, provided

connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated ServiceSwComponentType, Ecu AbstractionSwComponentType or ComplexDeviceDriver

*Class* **BswModuleDescription**

Prototype

ModeDeclarationGroup

BswModuleClientServer

Entry

providedMode Group

requiredClient ServerEntry

\* aggr Specifies that this module or cluster depends on a certain

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

vh.latestBindingTime=blueprintDerivationTime

If the attribute is missing the entry is considered as

of entries into this module) or guaranteed (in case of entries called from this module) for this service.

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=40

atp.Splitkey=requiredTrigger.shortName, required

xml.sequenceOffset=30

BswScheduler.

BswScheduler.

**Tags:**

The name of the C-function is equal to the short name of this element with one exception: In case of multiple instances of a module on the same CPU, special rules for "infixes" apply, see description of class

[SwServiceArg](#page-214-0) \* aggr An argument belonging to this BswModuleEntry.

**Tags:**

concrete.

BswExecutionContext 0..1 attr Specifies the execution context which is required (in case

Point.shortLabel

xml.sequenceOffset=45

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=30

**Tags:**

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

atp.Splitkey=requiredModeGroup.shortName, required

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

4

requiredTrigger Trigger \* aggr Specifies that this module or cluster reacts upon an

<span id="page-170-0"></span>**Table C.23: BswModuleDescription**

*Note* This class represents a single API entry (C-function prototype) into the BSW module or cluster.

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

bswEntryKind BswEntryKindEnum 0..1 attr This describes whether the entry is concrete or abstract.

5

171 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

callType BswCallType 0..1 attr The type of call associated with this service.

*Class* **BswModuleDescription**

*Class* **BswModuleEntry**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

<span id="page-170-1"></span>argument (ordered)

execution Context

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswInterfaces

**Tags:** atp.recommendedPackage=BswModuleEntrys

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

BswImplementation.

Prototype

ModeDeclarationGroup

requiredMode Group

4

isReentrant Boolean 0..1 attr Reentrancy from the viewpoint of function callers:

isSynchronous Boolean 0..1 attr Synchronicity from the viewpoint of function callers:

<span id="page-171-1"></span>returnType [SwServiceArg](#page-214-0) 0..1 aggr The return type belonging to this bswModuleEntry.

serviceId PositiveInteger 0..1 attr Refers to the service identifier of the Standardized

role [Identifier](#page-41-2) 0..1 attr Specifies the role of the entry in the given context. It shall

NameToken 0..1 attr This attribute is used to control the generation of function

the service has finished.

**Tags:** xml.sequenceOffset=15

is completed when the call returns.

complete when the call returns. **Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=35

**Tags:** xml.sequenceOffset=-80

proprietary identification. **Tags:** xml.sequenceOffset=5

call.

<span id="page-171-0"></span>**Table C.24: BswModuleEntry**

*Base ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *BuildActionEntity*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*,

createdData BuildActionIoElement \* aggr This represents the artifacts which are created by the

followUpAction [BuildAction](#page-171-0) \* ref This association specifies a set of follow up actions.

inputData BuildActionIoElement \* aggr This represents the artifacts which are read by the

5

172 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

processor.

processor.

Interfaces of AUTOSAR basic software. For

0..1 attr Denotes the implementation policy as a standard function

is has finished.

prototypes. If set to "RTE", the RTE generates the function prototypes in the Module Interlink Header File.

• true: Enables the service to be invoked again, before

• false: It is prohibited to invoke the service again before

• true: This calls a synchronous service, i.e. the service

• false: The service (on semantical level) may not be

be equal to the standardized name of the service call, especially in cases where no ServiceIdentifier is specified, e.g. for callbacks. Note that the ShortName is not always sufficient because it maybe vendor specific (e.g. for callbacks which can have more than one instance).

non-standardized interfaces, it can optionally be used for

call, inline function or macro. This has to be specified on interface level because it determines the signature of the

*Class* **BswModuleEntry**

function Prototype Emitter

swServiceImpl Policy

SwServiceImplPolicy

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest *Note* This meta-class represents the ability to specify a build action.

*Attribute Type Mult. Kind Note*

Enum

*[Referrable](#page-201-1) Aggregated by* [BuildActionManifest.](#page-172-0)[buildAction](#page-172-2)

*Class* **BuildAction**

4

modifiedData BuildActionIoElement \* aggr This denotes the data which are modified by the action.

<span id="page-172-1"></span>**Table C.25: BuildAction**

[BuildAction](#page-171-0) \* ref This association specifies a set of predecessors. These

order.

[BuildActionEnvironment](#page-172-1) 1 ref This represents the environment which is required to use

actions shall be finished before but necessarily

These actions need to be performed in the specified

denote parameters for the BuildActionEnvironment.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=buildAction.shortName, buildAction.variation

atp.Splitkey=buildActionEnvironment.shortName, build ActionEnvironment.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

immediately after the given action..

**Tags:** xml.sequenceOffset=-90

the specified Processor.

*Class* **BuildAction**

*Class* **BuildActionEnvironment**

*Class* **BuildActionManifest**

**Tags:**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

buildAction Environment

*Aggregated by* [BuildActionManifest.](#page-172-0)[buildActionEnvironment](#page-172-3) *Attribute Type Mult. Kind Note*

xml.globalElement=false

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest

*Package* M2::AUTOSARTemplates::GenericStructure::BuildActionManifest

is the processing of ECUC parameter values.

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

atp.recommendedPackage=BuildActionManifests

*Note* This meta-class represents the ability to specify a build action environment.

*Base ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

sdg Sdg \* aggr This represents a general data structure intended to

<span id="page-172-0"></span>**Table C.26: BuildActionEnvironment**

*Note* This meta-class represents the ability to specify a manifest for processing artifacts. An example use case

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

<span id="page-172-2"></span>buildAction [BuildAction](#page-171-0) \* aggr This represents a particular action in the build chain.

**Tags:**

**Tags:**

<span id="page-172-3"></span>[BuildActionEnvironment](#page-172-1) \* aggr This represents a build action environment.

dynamicAction [BuildAction](#page-171-0) \* ref This denotes an Action which is to be executed as part of

5

173 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

Point.shortLabel

the dynamic action set.

predecessor Action

required Environment

4

beginning of the process. **Tags:** xml.sequenceOffset=-90

<span id="page-173-0"></span>**Tags:** xml.sequenceOffset=-80

after all other actions in the manifest were performed.

client server interface the mapping is dedicated to.

between the ClientServerInterface and the BswModule

mapping between the ClientServerInterface and the Bsw

atp.Splitkey=portDefinedArgumentBlueprint, portDefined

1..\* aggr This specifies the operations used in the mapping

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=operationMapping, operation Mapping.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr This specifies the PortDefinedArguments used in the

**Stereotypes:** atpSplitable; atpVariation

ArgumentBlueprint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

startAction [BuildAction](#page-171-0) \* ref This specifies the list of actions to be performed at the

tearDownAction [BuildAction](#page-171-0) \* ref This specifies the set of action which shall be performed

**Table C.27: BuildActionManifest**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::ClientServerInterfaceToBsw

*Note* This represents a mapping between one ClientServerInterface blueprint and BswModuleEntry blueprint

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*,

in order to express the intended implementation of ClientServerOperations by specific BswModuleEntries under consideration of PortDefinedArguments. Such a mapping enables the formal check whether the number of arguments and the data types of arguments of the operation + additional PortDefined

ClientServerInterface 1 ref The referenced ClientServerInterface represents the

Entry.

**Tags:**

**Tags:**

**Table C.28: ClientServerInterfaceToBswModuleEntryBlueprintMapping**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*,

<span id="page-173-1"></span>5

174 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

ModuleEntry.

*Class* **ClientServerInterfaceToBswModuleEntryBlueprintMapping**

Arguments matches the signature of the BswModuleEntry. **Tags:** atp.recommendedPackage=BlueprintMappingSets

ModuleEntryMapping

*PackageableElement*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

[ClientServerOperation](#page-67-0) [BlueprintMapping](#page-67-0)

PortDefinedArgument

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

Blueprint

*Class* **ClientServerOperation**

*[Referrable](#page-201-1)*

*Class* **BuildActionManifest**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

clientServer Interface

<span id="page-173-2"></span>operation Mapping

<span id="page-173-3"></span>portDefined Argument Blueprint (ordered)

4

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

**Tags:**

Point.shortLabel

shared buffer.

operation.

Note that Collection is an ARElement. Therefore it is applicable e.g. for EvaluatedVariant, even if this is

In this case the collection represents an association from "sourceElement" to "targetElement" in the role

AtpFeature \* iref This instance ref supports the use case that a particular

part of the collection.

**Tags:** xml.sequenceOffset=20

instance is part of the collection. **Tags:** xml.sequenceOffset=60

**InstanceRef implemented by:** AnyInstanceRef

Usually the category of a Collection is "SET". On the other hand, a Collection can also express an arbitrary relationship between elements. This is denoted by the category "RELATION" (see also

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

diagnostic routines to support the case where input and output arguments are allocated in a shared buffer and might unintentionally overwrite input arguments by tentative write operations to output arguments.

This situation can happen during sliced execution or while output parameters are arrays (call by reference). The value true means that the ClientServerOperation is aware of the usage of a shared buffer and takes precautions to avoid unintentional overwrite of input arguments. If the attribute does not exist or is set to false the Client ServerOperation does not have to consider the usage of a

vh.latestBindingTime=blueprintDerivationTime

*Aggregated by* ApplicationInterface.command, *AtpClassifier*.atpFeature, ClientServerInterface.operation, Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, ServiceInterface.method

[ArgumentDataPrototype](#page-159-2) \* aggr An argument of this ClientServerOperation

diagArgIntegrity Boolean 0..1 attr This attribute shall only be used in the implementation of

possibleError ApplicationError \* ref Possible errors that may by raised by the referring

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ElementCollection

*Note* This meta-class specifies a collection of elements. A collection can be utilized to express additional

*Base [ARElement](#page-155-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *Packageable*

autoCollect AutoCollectEnum 0..1 attr This attribute reflects how far the referenced objects are

5

175 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-174-0"></span>**Table C.29: ClientServerOperation**

*Class* **ClientServerOperation**

*Class* **Collection**

<span id="page-174-1"></span>argument (ordered)

*Attribute Type Mult. Kind Note*

aspects for a set of elements.

**Tags:** atp.recommendedPackage=Collections

not obvious.

"role".

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

collected Instance

[TPS\_GST\_00347]).

*Element*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

Collection depending on the intended use case. The collectionSemantics is specified as a NameToken which

itself is collectable. Therefore collections can be nested. In case of category="RELATION" this represents the

collection. Note that the applicable semantics shall be

In particular it denotes the role of element in the context

**InstanceRef implemented by:** AnyInstanceRef

mutually agreed between the two parties.

must be agreed by all stakeholders. **Tags:** xml.sequenceOffset=25

target end of the relation. **Tags:** xml.sequenceOffset=40

of sourceElement.

source of a relation.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=50

source instance of a relation. **Tags:** xml.sequenceOffset=70

4

<span id="page-175-3"></span>element [Identifiable](#page-190-0) \* ref This is an element in the collection. Note that Collection

<span id="page-175-1"></span>elementRole [Identifier](#page-41-2) 0..1 attr This attribute allows to denote a particular role of the

<span id="page-175-2"></span>sourceElement [Identifiable](#page-190-0) \* ref Only if Category = "RELATION". This represents the

sourceInstance AtpFeature \* iref Only if Category = "RELATION". This represents the

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

Note that this is still independent of the technical implementation in data types. It only specifies the

Compu 0..1 aggr This specifies the computation from internal values to physical values.

**Tags:**

Compu 0..1 aggr This represents the computation from physical values to

**Tags:**

5

176 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**Stereotypes:** atpSplitable

xml.sequenceOffset=80

xml.sequenceOffset=90

the internal values. **Stereotypes:** atpSplitable

atp.Splitkey=compuInternalToPhys

atp.Splitkey=compuPhysToInternal

<span id="page-175-0"></span>**Table C.30: Collection**

NameToken 0..1 attr Provides the ability to express the semantics of a

*Class* **Collection**

*Class* **CompuMethod**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

compuInternal ToPhys

compuPhysTo Internal

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Attribute Type Mult. Kind Note*

collection Semantics

displayed e.g. in documents or measurement and

one display text (specifically the OutVal) within the equivalent of the enclosing [CompuMethod](#page-175-0) in A2L.

the case that the scale is not reversible per se.

**Tags:** xml.sequenceOffset=60

0..1 aggr <desc> represents a general but brief description of the

vh.latestBindingTime=preCompileTime

COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for this type of COMPU-METHOD,

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to

scale. The name can for example be used to derive a

be summed up. The sum is finally transmitted. The processing has to be done in order of the

**Tags:** xml.sequenceOffset=30

that COMPU-SCALES overlap.

COMPU-SCALE elements. **Tags:** xml.sequenceOffset=35

programming language identifier. **Tags:** xml.sequenceOffset=20

**Stereotypes:** atpVariation

xml.sequenceOffset=40

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=70 xml.typeElement=false xml.typeWrapperElement=false

object in question.

4

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-176-0"></span>**Table C.31: CompuMethod**

*Note* This meta-class represents the ability to specify one segment of a segmented computation method.

a2lDisplayText String 0..1 attr The value of this attribute shall be taken for generating

lowerLimit [Limit](#page-195-2) 0..1 attr This specifies the lower limit of the scale.

CompuConst 0..1 aggr This is the inverse value of the constraint. This supports

CompuScaleContents 0..1 aggr This represents the computation details of the scale. **Tags:**

**Tags:**

mask PositiveUnlimitedInteger 0..1 attr In difference to all the other computational methods every

shortLabel [Identifier](#page-41-2) 0..1 attr This element specifies a short name for the particular

5

177 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

calibration tools.

**Tags:** xml.sequenceOffset=20

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

*Class* **CompuMethod**

*Class* **CompuScale**

*Base ARObject*

compuInverse Value

compuScale Contents

*Aggregated by* CompuScales.compuScale

desc MultiLanguageOverview Paragraph

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note*

a C identifier for the CompuScale. The name will be used as is for the code generation, therefore it needs to be

coherency with respect to the implicit communication

atp.Splitkey=dpgDoesNotRequireCoherency.shortName, dpgDoesNotRequireCoherency.variationPoint.shortLabel

with respect to the implicit communication behavior, i.e. all read and write access to VariableDataPrototypes in the DataPrototypeGroup by the RunnableEntitys of the RunnableEntityGroup need to be handled in a coherent

atp.Splitkey=dpgRequiresCoherency.shortName, dpg RequiresCoherency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

with respect to the implicit communication behavior.

atp.Splitkey=regDoesNotRequireStability.shortName, reg DoesNotRequireStability.variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

unique within the generation context. **Tags:** xml.sequenceOffset=25

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=50

**Tags:**

<span id="page-177-1"></span>[DataPrototypeGroup](#page-179-0) \* aggr This group of VariableDataPrototypes does not require

behavior.

<span id="page-177-2"></span>[DataPrototypeGroup](#page-179-0) \* aggr This group of VariableDataPrototypes requires coherency

manner.

**Tags:**

<span id="page-177-3"></span>[RunnableEntityGroup](#page-205-0) \* aggr This group of RunnableEntities does not require stability

**Tags:**

5

178 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**Tags:**

4

symbol [CIdentifier](#page-42-1) 0..1 attr The symbol, if provided, is used by code generators to get

<span id="page-177-0"></span>**Table C.32: CompuScale**

*Note* This meta-class represents the ability to define requirements on the implicit communication behavior.

upperLimit [Limit](#page-195-2) 0..1 attr This specifies the upper limit of a of the scale.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::ImplicitCommunicationBehavior

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1) Aggregated by* [ConsistencyNeedsBlueprintSet.](#page-178-0)[consistencyNeeds,](#page-178-2) *[SwComponentType](#page-209-0)*[.consistencyNeeds](#page-210-0)

*Class* **CompuScale**

*Class* **ConsistencyNeeds**

dpgDoesNot Require Coherency

dpgRequires Coherency

regDoesNot RequireStability

respect to the implicit communication behavior, i.e. all read and write access to VariableDataPrototypes in the DataPrototypeGroup by the RunnableEntitys of the RunnableEntityGroup need to be handled in a stable

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=regRequiresStability.shortName, reg RequiresStability.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

<span id="page-178-0"></span>**Table C.33: ConsistencyNeeds**

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::Blueprint

*Note* This meta class represents the ability to specify a set of blueprint for ConsistencyNeeds. **Tags:** atp.recommendedPackage=ConsistencyNeedsBlueprintSets

*Base [ARElement](#page-155-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *Packageable*

Dedicated::ConsistencyNeedsBlueprintSet

[RunnableEntityGroup](#page-205-0) \* aggr This group of RunnableEntities requires stability with

manner.

**Tags:**

[ConsistencyNeeds](#page-177-0) \* aggr This represents a particular blueprint of consistency

**Tags:**

<span id="page-178-1"></span>**Table C.34: ConsistencyNeedsBlueprintSet**

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

dataConstrRule DataConstrRule \* aggr This is one particular rule within the data constraints.

**Table C.35: DataConstr**

179 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

Needs. Note that it is

**Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=consistencyNeeds.shortName, consistency

*Class* **ConsistencyNeeds**

*Class* **ConsistencyNeedsBlueprintSet**

*Element*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to specify constraints on data. **Tags:** atp.recommendedPackage=DataConstrs

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Class* **DataConstr**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

<span id="page-178-3"></span>regRequires Stability

<span id="page-178-2"></span>consistency Needs

*Class* **DataFormatTailoring**

*Class* **DataPrototypeGroup**

*[Referrable](#page-201-1)*

*Class* **DataTypeMappingSet**

[RequiresCoherency](#page-177-2)

*Attribute Type Mult. Kind Note*

*Base ARObject*

<span id="page-179-4"></span>constraint Tailoring

dataPrototype Group

implicitData Access

<span id="page-179-2"></span>FormatTailoring

*Aggregated by* [DataExchangePoint.](#page-77-0)[dataFormatTailoring](#page-77-4)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

*Note* This class collects all rules that tailor the AUTOSAR templates for a specific data exchange point.

**Tags:** xml.sequenceOffset=10

explicitly owned by any Meta-Class **Tags:** xml.sequenceOffset=20

<span id="page-179-3"></span>[ConstraintTailoring](#page-116-2) \* aggr Specification of tailorings of Constraints that are not

formal definition of implicit communication behavior. The definition of the collection can be nested.

[DataPrototypeGroup](#page-179-0) \* iref This represents the ability to define nested groups of

**Tags:**

[VariableDataPrototype](#page-222-0) \* iref This represents a collection of VariableDataPrototypes

**Tags:**

In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

<span id="page-179-1"></span>**Table C.37: DataPrototypeGroup**

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

5

180 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=DataTypeMappingSets

VariableDataPrototypes.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

DataAccess.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

CompositionInstanceRef

GroupInCompositionInstanceRef

atp.Splitkey=dataPrototypeGroup.contextSwComponent Prototype, dataPrototypeGroup.targetDataPrototype Group, dataPrototypeGroup.variationPoint.shortLabel

**InstanceRef implemented by:** InnerDataPrototype

that belong to the enclosing DataPrototypeGroup

atp.Splitkey=implicitDataAccess.contextSwComponent Prototype, implicitDataAccess.contextPortPrototype, implicitDataAccess.targetVariableDataPrototype, implicit

**InstanceRef implemented by:** VariableDataPrototypeIn

<span id="page-179-0"></span>**Table C.36: DataFormatTailoring**

*Note* This meta-class represents the ability to define a collection of DataPrototypes that are subject to the

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*,

*Aggregated by AtpClassifier*.atpFeature, [ConsistencyNeeds.](#page-177-0)[dpgDoesNotRequireCoherency,](#page-177-1) [ConsistencyNeeds](#page-177-0)[.dpg](#page-177-2)

classTailoring [ClassTailoring](#page-101-0) \* aggr Specification of tailorings of Meta Classes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::ImplicitCommunicationBehavior

DataType and its AbstractImplementationDataType.

DeclarationGroup and its AbstractImplementationData

4

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

dataTypeMap DataTypeMap \* aggr This is one particular association between an Application

<span id="page-180-1"></span>**Table C.38: DataTypeMappingSet**

*Note* This meta-class represents the ability to handle a so called standalone documentation. Standalone

*Base [ARElement](#page-155-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *Packageable Element*, *[Referrable](#page-201-1)*, *UploadableDesignElement*, *UploadablePackageElement*

context DocumentationContext \* aggr This is the context of the particular documentation.

**Table C.39: Documentation**

*Note* This class represents a documentation block. It is made of basic text structure elements which can be

5

181 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Aggregated by* ApplicabilityInfo.remark, [AUTOSAR](#page-156-0)[.introduction,](#page-157-1) BlueprintGenerator.introduction, *BlueprintPolicy*

ModeRequestTypeMap \* aggr This is one particular association between an Mode

Type.

means, that such a documentation is not embedded in another ARElement or identifiable object. The standalone documentation is an entity of its own which denotes its context by reference to other objects

PredefinedChapter 0..1 aggr This is the content of the documentation related to the

*Modifiable*.blueprintDerivationGuide, [ClientServerOperationBlueprintMapping](#page-67-0)[.blueprintMappingGuide,](#page-68-2) *DataMapping*.introduction, DefItem.def, *Describable*.introduction, EcucAddInfoParamValue.value, Ecu ResourceEstimation.introduction, Entry.entryContents, FrameMapping.introduction, *GeneralAnnotation*. annotationText, *[Identifiable](#page-190-0)*[.introduction,](#page-191-0) IPduMapping.introduction, ISignalMapping.introduction, Item. itemContents, LabeledItem.itemContents, [LifeCycleInfo.](#page-194-4)[remark,](#page-194-5) *MappingConstraint*.introduction, Msr QueryP2.msrQueryResultP2, Note.noteText, PortDefinedArgumentBlueprint.blueprintMappingGuide, PrmChar.cond, PrmChar.remark, *ScheduleTableEntry*.introduction, *SignalPathConstraint*.introduction, [StructuredReq](#page-207-0)[.conflicts,](#page-207-3) [StructuredReq](#page-207-0)[.dependencies,](#page-207-4) [StructuredReq.](#page-207-0)[description,](#page-207-5) [StructuredReq.](#page-207-0) [rationale,](#page-208-1) [StructuredReq](#page-207-0)[.remark,](#page-208-2) [StructuredReq](#page-207-0)[.supportingMaterial,](#page-208-3) [StructuredReq.](#page-207-0)[useCase,](#page-208-4) SwAxis Type.swGenericAxisDesc, TopicContent.blockLevelContent, [TraceableText](#page-221-0)[.text,](#page-221-2) [VariationPoint.](#page-38-0)[blueprint](#page-38-1)

specified contexts.

<span id="page-180-0"></span>**Tags:** xml.sequenceOffset=200

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Package* M2::AUTOSARTemplates::GenericStructure::DocumentationOnM1

**Tags:** atp.recommendedPackage=Documentations

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Class* **DataTypeMappingSet**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Class* **Documentation**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

and instances.

*Class* <<atpMixed>> **DocumentationBlock** *Package* M2::MSR::Documentation::BlockElements

[Condition](#page-38-1)

*Attribute Type Mult. Kind Note*

displayed in a table cell.

modeRequest TypeMap

documentation Content

*Base ARObject*

4

block.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Label

**Tags:**

Block.

**Tags:**

**Tags:**

**Tags:**

0..1 aggr This is one particular paragraph.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=p, p.variationPoint.shortLabel

atp.Splitkey=structuredReq.shortName, structured

atp.Splitkey=note, note.variationPoint.shortLabel

atp.Splitkey=list, list.variationPoint.shortLabel

vh.latestBindingTime=postBuild xml.sequenceOffset=40

vh.latestBindingTime=postBuild xml.sequenceOffset=70

vh.latestBindingTime=postBuild xml.sequenceOffset=60

vh.latestBindingTime=postBuild xml.sequenceOffset=50

vh.latestBindingTime=postBuild xml.sequenceOffset=30

vh.latestBindingTime=postBuild xml.sequenceOffset=80

vh.latestBindingTime=postBuild xml.sequenceOffset=10

Req.variationPoint.shortLabel vh.latestBindingTime=postBuild xml.sequenceOffset=100

embedded in a documentation block. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=defList, defList.variationPoint.shortLabel

atp.Splitkey=figure, figure.variationPoint.shortLabel

atp.Splitkey=formula, formula.variationPoint.shortLabel

atp.Splitkey=labeledList, labeledList.variationPoint.short

provided by an msrquery in the context of Documentation

defList DefList 0..1 aggr This represents a definition list in the documentation

figure MlFigure 0..1 aggr This represents a figure in the documentation block.

formula MlFormula 0..1 aggr This is a formula in the definition block.

list List 0..1 aggr This represents numbered or unnumbered list.

msrQueryP2 MsrQueryP2 0..1 aggr This represents automatically contributed contents

<span id="page-181-0"></span>structuredReq [StructuredReq](#page-207-0) 0..1 aggr This aggregation supports structured requirements

5

182 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

note Note 0..1 aggr This represents a note in the text flow.

labeledList LabeledList 0..1 aggr This represents a labeled list.

*Class* <<atpMixed>> **DocumentationBlock**

p MultiLanguage

Paragraph

This allows to specify requirements/constraints in any

atp.Splitkey=trace.shortName, trace.variationPoint.short

atp.Splitkey=verbatim, verbatim.variationPoint.shortLabel

The kind of the trace is specified in the category.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

used to validate the string parameter value.

vh.latestBindingTime=postBuild xml.sequenceOffset=90

<span id="page-182-2"></span>vh.latestBindingTime=postBuild xml.sequenceOffset=20

4

<span id="page-182-0"></span>trace [TraceableText](#page-221-0) 0..1 aggr This represents traceable text in the documentation block.

verbatim MultiLanguageVerbatim 0..1 aggr This represents one particular verbatim text.

*Class* <<atpVariation>> *EcucAbstractStringParamDef* (abstract) *Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

atpVariation: [RS\_ECUC\_00083]

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Class* **EcucBooleanParamDef**

regular Expression FunctionNameDef and MultilineStringParamDefs.

**Tags:** vh.latestBindingTime=codeGenerationTime

*[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Aggregated by* EcucDestinationUriPolicy.parameter, EcucParamConfContainerDef.parameter

maxLength PositiveInteger 0..1 attr Max length allowed for this string. minLength PositiveInteger 0..1 attr Min length allowed for this string.

*Note* Configuration parameter type for Boolean. Allowed values are true and false.

*Aggregated by* EcucDestinationUriPolicy.parameter, EcucParamConfContainerDef.parameter

*[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-187-1)*,

documentation block.

**Tags:**

Label

**Tags:**

**Table C.40: DocumentationBlock**

*Note* Abstract class that is used to collect the common properties for StringParamDefs, LinkerSymbolDef,

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-187-1)*,

*Subclasses* EcucFunctionNameDef, EcucLinkerSymbolDef, EcucMultilineStringParamDef, EcucStringParamDef

defaultValue VerbatimString 0..1 attr Default value of the string configuration parameter.

<span id="page-182-1"></span>**Table C.41: EcucAbstractStringParamDef**

5

183 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

RegularExpression 0..1 attr This represents the regular expression which shall be

*Class* <<atpMixed>> **DocumentationBlock**

4

<span id="page-183-1"></span>**Table C.42: EcucBooleanParamDef**

*Note* Specify alternative references where in the ECU Configuration description only one of the specified

*Base ARObject*, *AtpDefinition*, *EcucAbstractInternalReferenceDef*, *EcucAbstractReferenceDef*, *EcucCommon Attributes*, *EcucDefinitionElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

destination [EcucContainerDef](#page-183-0) \* ref All the possible parameter containers for the reference

<span id="page-183-0"></span>**Table C.43: EcucChoiceReferenceDef**

*Base ARObject*, *AtpDefinition*, *EcucDefinitionElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Aggregated by* EcucDestinationUriPolicy.container, [EcucModuleDef](#page-186-2)[.container,](#page-186-3) EcucParamConfContainerDef.sub

destinationUri EcucDestinationUriDef \* ref Several destinationUris can be defined for an Ecuc

origin String 0..1 attr This attribute specifies whether this configuration

5

184 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

Defs.

**Stereotypes:** atpUriDef

**Tags:** xml.name

whether it is vendor-specific.

\* aggr Specifies which MultiplicityConfigurationClass this

are specified.

**Stereotypes:** atpUriDef

atpVariation: [RS\_ECUC\_00083] **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=codeGenerationTime

ContainerDef. With such destinationUris an Ecuc ContainerDef is applicable for several EcucUriReference

has the Category STANDARDIZED\_MODULE\_ DEFINITION. If the category attribute of the EcucModule

Def is set to VENDOR\_SPECIFIC\_MODULE\_ DEFINITION and if the upperMultiplicity is greater than the lowerMultiplicity then this aggregation is mandatory.

Plural=MULTIPLICITY-CONFIG-CLASSES

container is an AUTOSAR standardized container or

container is available for which ConfigurationVariant. This aggregation is optional if the surrounding EcucModuleDef

defaultValue Boolean 0..1 attr Default value of the boolean configuration parameter.

*Class* **EcucBooleanParamDef**

*Class* **EcucChoiceReferenceDef**

*Class EcucContainerDef* (abstract)

Container

EcucMultiplicity ConfigurationClass

multiplicity ConfigClass

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Aggregated by* EcucDestinationUriPolicy.reference, EcucParamConfContainerDef.reference

*Note* Base class used to gather common attributes of configuration container definitions.

references will actually be used.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Subclasses* EcucChoiceContainerDef, EcucParamConfContainerDef

*Attribute Type Mult. Kind Note*

instances in different post-build variants (previously known as post-build selectable configuration sets). TRUE

means yes, FALSE means no.

definition shall be provided with an index.

Configuration Parameter Definition. **Tags:** xml.sequenceOffset=-10

atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

atpVariation: [RS\_ECUC\_00078] **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subContainer.shortName, sub Container.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr Aggregates all References with this container. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=parameterValue, parameterValue.variation

atp.Splitkey=referenceValue, referenceValue.variation

4

<span id="page-184-0"></span>**Table C.44: EcucContainerDef**

definition [EcucContainerDef](#page-183-0) 0..1 ref Reference to the definition of this Container in the ECU

<span id="page-184-3"></span>parameterValue [EcucParameterValue](#page-188-1) \* aggr Aggregates all ECU Configuration Values within this

<span id="page-184-2"></span>subContainer [EcucContainerValue](#page-184-0) \* aggr Aggregates all sub-containers within this container.

<span id="page-184-1"></span>**Table C.45: EcucContainerValue**

*Note* This represents the anchor point of an ECU Configuration Parameter Definition within the AUTOSAR

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

5

185 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**Tags:** atp.recommendedPackage=EcucDefinitionCollections

Container.

Point.shortLabel

Point.shortLabel

**Tags:**

**Tags:**

**Tags:**

requiresIndex Boolean 0..1 attr Used to define whether the value element for this

Boolean 0..1 attr Indicates if a container may have different number of

*Class EcucContainerDef* (abstract)

*Class* **EcucContainerValue**

referenceValue EcucAbstractReference Value

*Class* **EcucDefinitionCollection**

templates structure.

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Note* Represents a Container definition in the ECU Configuration Description.

*Base ARObject*, *EcucIndexableValue*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1) Aggregated by* [EcucContainerValue.](#page-184-0)[subContainer,](#page-184-2) EcucModuleConfigurationValues.container

postBuildVariant Multiplicity

This string needs to be one of the literals specified for this

enumeration parameter. This aggregation is optional if the

surrounding EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION then this

4

<span id="page-185-1"></span>**Table C.46: EcucDefinitionCollection**

defaultValue [Identifier](#page-41-2) 0..1 attr Default value of the enumeration configuration parameter.

<span id="page-185-0"></span>**Table C.47: EcucEnumerationParamDef**

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-187-1)*,

defaultValue Float 0..1 attr Default value of the float configuration parameter.

max [Limit](#page-195-2) 0..1 attr Max value allowed for the parameter defined.

min [Limit](#page-195-2) 0..1 attr Min value allowed for the parameter defined.

**Table C.48: EcucFloatParamDef**

186 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

software modules.

enumeration.

\* aggr Aggregation on the literals used to define this

aggregation is mandatory. **Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=literal.shortName

atpVariation: [RS\_ECUC\_00083] **Stereotypes:** atpVariation

atpVariation: [RS\_ECUC\_00084] **Stereotypes:** atpVariation

atpVariation: [RS\_ECUC\_00084] **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

module [EcucModuleDef](#page-186-2) \* ref References to the module definitions of individual

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-187-1)*,

*Class* **EcucDefinitionCollection** *Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Class* **EcucEnumerationParamDef**

literal EcucEnumerationLiteral Def

*Class* **EcucFloatParamDef**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Aggregated by* EcucDestinationUriPolicy.parameter, EcucParamConfContainerDef.parameter

*Note* Configuration parameter type for Enumeration.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Aggregated by* EcucDestinationUriPolicy.parameter, EcucParamConfContainerDef.parameter

*Note* Configuration parameter type for Float.

*Class* **EcucIntegerParamDef**

*Class* **EcucModuleDef**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

postBuildVariant Support

refinedModule

<span id="page-186-1"></span>Def

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:** atp.recommendedPackage=EcucModuleDefs

as well as ECU Infrastructure.

*Attribute Type Mult. Kind Note*

<span id="page-186-0"></span>*[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Aggregated by* EcucDestinationUriPolicy.parameter, EcucParamConfContainerDef.parameter

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[EcucParameterDef](#page-187-1)*,

defaultValue UnlimitedInteger 0..1 attr Default value of the integer configuration parameter.

max UnlimitedInteger 0..1 attr Max value allowed for the parameter defined.

min UnlimitedInteger 0..1 attr Min value allowed for the parameter defined.

<span id="page-186-2"></span>**Table C.49: EcucIntegerParamDef**

*Note* Used as the top-level element for configuration definition for Software Modules, including BSW and RTE

apiServicePrefix [CIdentifier](#page-42-1) 0..1 attr For modules where several instances of the VSMD can

<span id="page-186-3"></span>container [EcucContainerDef](#page-183-0) \* aggr Aggregates the top-level container definitions of this

*DefinitionElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *AtpDefinition*, *CollectableElement*, *Ecuc*

atpVariation: [RS\_ECUC\_00083] **Stereotypes:** atpVariation

atpVariation: [RS\_ECUC\_00084] **Stereotypes:** atpVariation

atpVariation: [RS\_ECUC\_00084] **Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** vh.latestBindingTime=codeGenerationTime

be defined the apiServicePrefix defines the API namespace of the derived instances, e.g. Cdd, Xfrm

(previously known as post-build selectable configuration

Definition to the Standardized Module Definition it refines.

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this EcucModuleDef has the category VENDOR\_SPECIFIC\_MODULE\_ DEFINITION this reference is mandatory.

sets). TRUE means yes, FALSE means no.

In case this EcucModuleDef has the category

(ComXf, SomeIpXf, E2EXf).

specific module definition. **Stereotypes:** atpSplitable

**Stereotypes:** atpUriDef

atp.Splitkey=container.shortName xml.sequenceOffset=11

**Tags:**

[EcucModuleDef](#page-186-2) 0..1 ref Optional reference from the Vendor Specific Module

5

187 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

Boolean 0..1 attr Indicates if a module supports different post-build variants

*Note* Configuration parameter type for Integer.

4

<span id="page-187-0"></span>**Table C.50: EcucModuleDef**

<span id="page-187-1"></span>**Table C.51: EcucNumericalParamValue**

*Note* Abstract class used to define the similarities of all ECU Configuration Parameter types defined as

*Base ARObject*, *AtpDefinition*, *EcucCommonAttributes*, *EcucDefinitionElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

*Subclasses [EcucAbstractStringParamDef](#page-182-2)*, EcucAddInfoParamDef, [EcucBooleanParamDef,](#page-182-1) [EcucEnumerationParam](#page-185-1)

5

188 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

value Numerical 0..1 attr Value which is subject to variant handling.

\* attr Specifies which ConfigurationVariants are supported by

atpVariation: [RS\_ECUC\_00080] **Stereotypes:** atpVariation

0..1 aggr A derivation of a Configuration Parameter value can be

computational rules.

Boolean 0..1 attr Specifies that this parameter's value is used, together

specified by an informal Calculation Formula or by a formal language that can be used to specify the

with the aggregating container, to derive a symbolic name definition. See chapter "Representation of Symbolic Names" in Ecuc specification for more details.

**Tags:** vh.latestBindingTime=preCompileTime

this software module. This attribute is optional if the Ecuc ModuleDef has the category STANDARDIZED\_ MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_ MODULE\_DEFINITION then this attribute is mandatory.

*Class* **EcucModuleDef**

EcucConfiguration VariantEnum

*Class* **EcucNumericalParamValue**

*Aggregated by* [EcucContainerValue.](#page-184-0)[parameterValue](#page-184-3)

*Class EcucParameterDef* (abstract)

subclasses.

Specification

derivation EcucDerivation

symbolicName Value

*[Referrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding the value which is subject to variant handling. *Base ARObject*, *EcucIndexableValue*, *[EcucParameterValue](#page-188-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

[Def,](#page-185-1) [EcucFloatParamDef,](#page-185-0) [EcucIntegerParamDef](#page-186-0)

*Aggregated by* EcucDestinationUriPolicy.parameter, EcucParamConfContainerDef.parameter

supported ConfigVariant

specify this parameter value as "AUTO".

If withAuto is "true" it shall be possible to set the "isAuto Value" attribute of the respective parameter to "true". This means that the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These implicit updated values might require a re-generation of other modules which reference these

If withAuto is "false" it shall not be possible to set the "is AutoValue" attribute of the respective parameter to "true".

ECU Configuration Parameter Values. These are not intended as documentation but are mere design notes.

subclasses in the ECU Configuration Parameter

isAutoValue can be set to "true". If isAutoValue is set to "true" the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored in the value attribute afterwards. These implicit updated values might require a re-generation of other modules which reference these

If isAutoValue is not present the default is "false".

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=-10

**Tags:** xml.sequenceOffset=20

Definition.

values.

If withAuto is not present the default is "false".

4

withAuto Boolean 0..1 attr Specifies whether it shall be allowed on the value side to

<span id="page-188-1"></span>**Table C.52: EcucParameterDef**

annotation Annotation \* aggr Possibility to provide additional notes while defining the

definition [EcucParameterDef](#page-187-1) 0..1 ref Reference to the definition of this EcucParameterValue

isAutoValue Boolean 0..1 attr If withAuto is set to "true" for this parameter definition the

<span id="page-188-0"></span>**Table C.53: EcucParameterValue**

*Base ARObject*, *AtpDefinition*, *EcucAbstractInternalReferenceDef*, *EcucAbstractReferenceDef*, *EcucCommon Attributes*, *EcucDefinitionElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

5

189 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Note* Specify references within the ECU Configuration Description between parameter containers.

*Aggregated by* EcucDestinationUriPolicy.reference, EcucParamConfContainerDef.reference

values.

*Class EcucParameterDef* (abstract)

*Class EcucParameterValue* (abstract)

*Base ARObject*, *EcucIndexableValue*

*Class* **EcucReferenceDef**

*Aggregated by* [EcucContainerValue.](#page-184-0)[parameterValue](#page-184-3)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Common class to all types of configuration values.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Subclasses* EcucAddInfoParamValue, [EcucNumericalParamValue,](#page-187-0) [EcucTextualParamValue](#page-189-0)

4

destination [EcucContainerDef](#page-183-0) 0..1 ref Exactly one reference to a parameter container is allowed

<span id="page-189-0"></span>**Table C.54: EcucReferenceDef**

value VerbatimString 0..1 attr Value of the parameter, not subject to variant handling. **Table C.55: EcucTextualParamValue**

*Note* Definition of reference with a destination that is specified via a destinationUri. With such a reference it is

*Base ARObject*, *AtpDefinition*, *EcucAbstractInternalReferenceDef*, *EcucAbstractReferenceDef*, *EcucCommon Attributes*, *EcucDefinitionElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

<span id="page-189-2"></span>**Table C.56: EcucUriReferenceDef**

*Note* Contains a flat list of references to software objects. This list is used to identify instances and to resolve

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

5

190 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

name conflicts. The scope is given by the RootSwCompositionPrototype for which it is used, i.e. it can be

An instance of FlatMap may also be used in a preliminary context, e.g. in the scope of a software component before integration into a system. In this case it is not referred by a RootSwComposition

destinationUri EcucDestinationUriDef 0..1 ref Any EcucContainerDef with a destinationUri that is

<span id="page-189-1"></span>possible to define a reference to a EcucContainerDef in a different module independent from the

defines a valid target. **Stereotypes:** atpUriDef

identical to the destinationUri that is referenced here

as destination.

**Stereotypes:** atpUriDef

*Class* **EcucReferenceDef**

*Class* **EcucTextualParamValue**

*Class* **EcucUriReferenceDef**

*Class* **FlatMap**

Prototype.

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Aggregated by* [EcucContainerValue.](#page-184-0)[parameterValue](#page-184-3)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate *Note* Holding a value which is not subject to variation. *Base ARObject*, *EcucIndexableValue*, *[EcucParameterValue](#page-188-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

applied to a system, system extract or ECU-extract.

**Tags:** atp.recommendedPackage=FlatMaps

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

concrete definition of the target container.

*Aggregated by* EcucDestinationUriPolicy.reference, EcucParamConfContainerDef.reference

The variation point accounts for the fact, that the system in scope can be subject to variability, and thus the existence of some instances is variable.

The aggregation has been made splitable because the content might be contributed by different stakeholders at different times in the workflow. Plus, the overall size might be so big that eventually it becomes more manageable if

atp.Splitkey=instance.shortName, instance.variation

it is distributed over several files. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

**Tags:**

**Table C.57: FlatMap**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* [ARPackage,](#page-155-2) *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-190-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, AppOsTask ProxyToEcuTaskProxyMapping, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartition Mapping, AppliedStandard, AsynchronousServerCallResultPoint, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifest AddressableObject*, BinaryManifestItemDefinition, *BinaryManifestResource*, BinaryManifestResource Definition, BlockState, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, [Build](#page-172-1) [ActionEnvironment,](#page-172-1) CanTpAddress, CanTpChannel, CanTpNode, Chapter, [ClassContentConditional,](#page-102-3) ClientIdDefinition, [ClientServerOperation,](#page-173-1) Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, [ConsistencyNeeds,](#page-177-0) ConsumedEventGroup, *CouplingElementAbstractDetails*, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, *CpSoftwareClusterResource*, CpSoftwareClusterResourceToApplication PartitionMapping, CpSoftwareClusterToApplicationPartitionMapping, CpSoftwareClusterToEcuInstance Mapping, CpSoftwareClusterToResourceMapping, *CryptoServiceMapping*, [DataPrototypeGroup,](#page-179-0) Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnected Indicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibit Source, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, Dlt LogChannel, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, ECUMapping, *EOC*

*ExecutableEntityRefAbstract*, EcuPartition, [EcucContainerValue,](#page-184-0) *EcucDefinitionElement*, Ecuc DestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, EndToEnd Protection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttribute Def, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBusPart*, IPSec Rule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, [ImpositionTime,](#page-193-0) InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, [Keyword,](#page-193-1) [LifeCycleState,](#page-195-0) Lin ScheduleTable, LinTpNode, Linker, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *Nm Cluster*, NmEcu, *NmNode*, NvBlockDescriptor, *PackageableElement*, ParameterAccess, PduActivation RoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, Port ElementToCommunicationResourceMapping, PortGroup, *[PortInterfaceMapping](#page-199-1)*, PossibleErrorReaction, ResourceConsumption, RootSwCompositionPrototype, RptComponent, RptContainer, RptExecutable 5

5

191 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

Point.shortLabel

4

instance FlatInstanceDescriptor \* aggr A descriptor instance aggregated in the flat map.

*Class* **FlatMap**

*Class Identifiable* (abstract)

*Base ARObject*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-191-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

<span id="page-191-0"></span>introduction [DocumentationBlock](#page-180-0) 0..1 aggr This represents more information about how the object in

5

192 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

0..1 aggr This represents a general but brief (one paragraph)

4 Entity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RteEventIn CompositionSeparation, RteEventInCompositionToOsTaskProxyMapping, RteEventInSystemSeparation, RteEventInSystemToOsTaskProxyMapping, [RunnableEntityGroup,](#page-205-0) *SdgAttribute*, [SdgClass,](#page-206-2) Secure CommunicationAuthenticationProps, SecureCommunicationFreshnessProps, SecurityEventContext Props, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslationElementProps, SignalServiceTranslation

*[Reference](#page-81-1)*, *StackUsage*, StaticSocketConnection, [StructuredReq,](#page-207-0) SwGenericAxisParamType, [SwService](#page-214-0) [Arg,](#page-214-0) SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImpl Mapping, SwitchAsynchronousTrafficShaperGroupEntry, SwitchFlowMeteringEntry, SwitchStreamFilter ActionDestPortModification, SwitchStreamFilterEntry, SwitchStreamFilterRule, SwitchStreamGateEntry, SwitchStreamIdentification, SystemMapping, SystemSignalGroupToCommunicationResourceMapping, SystemSignalToCommunicationResourceMapping, TDCpSoftwareClusterMapping, TDCpSoftware ClusterResourceMapping, TcpOptionFilterList, *TimingClock*, TimingClockSyncAccuracy, Timing Condition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Tls CryptoCipherSuite, TlsCryptoCipherSuiteProps, Topic1, TpAddress, TraceableTable, [TraceableText,](#page-221-0) *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, VariableAccess, VariationPoint

EventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *[SpecElement](#page-81-1)*

*Class Identifiable* (abstract)

<span id="page-191-2"></span>desc MultiLanguageOverview Paragraph

Proxy, ViewMap, VlanConfig, WaitPoint *Attribute Type Mult. Kind Note*

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

4

<span id="page-192-0"></span>**Table C.58: Identifiable**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base [ARElement](#page-155-1)*, *ARObject*, *AbstractImplementationDataType*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

5

193 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

*Class* **ImplementationDataType**

C-code.

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Element*, *[Referrable](#page-201-1)*

ImplementationData TypeElement

*Attribute Type Mult. Kind Note*

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-193-0"></span>**Table C.59: ImplementationDataType**

**Table C.60: ImpositionTime**

<span id="page-193-1"></span>construct names following a given naming convention, e.g. the AUTOSAR naming conventions. Note that such names is not only shortName. It could be symbol, or even longName. Application of

*Note* This meta-class represents the ability to predefine keywords which may subsequently be used to

<span id="page-193-2"></span>abbrName NameToken 1 attr This attribute specifies an abbreviated name of a

<span id="page-193-3"></span>classification NameToken \* attr This attribute allows to attach classification to the

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::Keyword *Note* This meta–class represents the ability to collect a set of predefined keywords.

**Tags:** atp.recommendedPackage=KeywordSets

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

<span id="page-193-4"></span>**Table C.61: Keyword**

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

5

194 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Base ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::Keyword

*Package* M2::AUTOSARTemplates::GenericStructure::ImpositionTimes *Note* This meta class represents one particular imposition time.

keywords is not limited to particular names. *Base ARObject*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

*Aggregated by* ImpositionTimeDefinitionGroup.impositionTime *Attribute Type Mult. Kind Note* – – – – –

DataType.

definitions.

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

keyword. This abbreviation may e.g. be used for constructing valid shortNames according to the

Unlike shortName, it may contain any name token. E.g. it

Keyword such as MEAN, ACTION, CONDITION, INDEX,

AUTOSAR naming conventions.

may consist of digits only.

PREPOSITION

*Class* **ImplementationDataType**

*Class* **ImpositionTime**

*Class* **Keyword**

*Aggregated by* [KeywordSet](#page-193-4)[.keyword](#page-194-6)

*Class* **KeywordSet**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

no lcState is given then the default life cycle state of Life

denoted life cycle state lcState. If no periodBegin is given then the default period begin of LifeCycleInfoSet is

have the denoted life cycle state lcState any more. If no periodEnd is given then the default period begin of Life

• why the element was given the specified life cycle

Only relevant in case of life cycle states lcState unlike "valid". In case there are multiple references the exact semantics shall be individually described in the remark.

LifeCycleInfo elements within the LifeCycleInfoSet if no life cycle state is stated there explicitly. I.e. the defaultLc State can be overwritten in LifeCycleInfo elements.

CycleInfoSet is assumed.

CycleInfoSet is assumed.

denoted in referrable.

• the semantics of useInstead

assumed.

4

<span id="page-194-4"></span>**Table C.62: KeywordSet**

*Note* LifeCycleInfo describes the life cycle state of an element together with additional information like what to

<span id="page-194-1"></span>lcObject [Referrable](#page-201-1) 1 ref Element(s) have the life cycle as described in lcState. lcState [LifeCycleState](#page-195-0) 0..1 ref This denotes the particular state assigned to the object. If

periodBegin LifeCyclePeriod 0..1 aggr Starting point of period in which the element has the

<span id="page-194-2"></span>useInstead [Referrable](#page-201-1) \* ref Element(s) that should be used instead of the one

<span id="page-194-0"></span>**Table C.63: LifeCycleInfo**

*Note* This meta class represents the ability to attach a life cycle information to a particular set of elements.

*Base [ARElement](#page-155-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *Packageable*

defaultLcState [LifeCycleState](#page-195-0) 1 ref This denotes the default life cycle state. To be used in all

5

195 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

The information can be defined for a particular period. This supports the definition of transition plans.

<span id="page-194-5"></span>remark [DocumentationBlock](#page-180-0) 0..1 aggr Remark describing for example

If no period is specified, the life cycle state applies forever. **Tags:** atp.recommendedPackage=LifeCycleInfoSets

periodEnd LifeCyclePeriod 0..1 aggr Expiry date, i.e. end point of period the element does not

<span id="page-194-6"></span>keyword [Keyword](#page-193-1) \* aggr This is one particular keyword in the keyword set.

*Class* **KeywordSet**

*Class* **LifeCycleInfo**

*Base ARObject*

*Class* **LifeCycleInfoSet**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

use instead

*Aggregated by* [LifeCycleInfoSet.](#page-194-0)[lifeCycleInfo](#page-195-3)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

<span id="page-194-3"></span>*Element*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

lifeCycleInfo apply. Note that the default period can be overridden for each lifeCycleInfo individually.

which all specified lifeCycleInfo apply. Note that the default period can be overridden for each lifeCycleInfo

1 ref This denotes the life cycle states applicable to the current

4

lifeCycleInfo [LifeCycleInfo](#page-194-4) \* aggr This represents one particular life cycle information.

*Base ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

<span id="page-195-0"></span>**Table C.64: LifeCycleInfoSet**

<span id="page-195-1"></span>**Table C.65: LifeCycleState**

*Note* This meta class represents the ability to define the states and properties of one particular life cycle.

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

<span id="page-195-4"></span>lcState [LifeCycleState](#page-195-0) \* aggr Describes a single life cycle state of this life cycle state

<span id="page-195-2"></span>**Table C.66: LifeCycleStateDefinitionGroup**

*Note* This class represents the ability to express a numerical limit. Note that this is in fact a NumericalVariation

5

196 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

definition group.

**Tags:** atp.recommendedPackage=LifeCycleStateDefintionGroups

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

Point but has the additional attribute intervalType.

xml.xsd.customType=LIMIT-VALUE

*Attribute Type Mult. Kind Note*

LifeCyclePeriod 0..1 aggr Default starting point of period in which all the specified

LifeCyclePeriod 0..1 aggr Default expiry date, i.e. default end point of period for

individually.

life cycle info set.

*Class* **LifeCycleInfoSet**

<span id="page-195-3"></span>[LifeCycleStateDefinition](#page-195-1)

*Aggregated by* [LifeCycleStateDefinitionGroup](#page-195-1)[.lcState](#page-195-4)

*Class* **LifeCycleStateDefinitionGroup**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

**Tags:**

xml.xsd.type=string

*Primitive* **Limit**

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::GenericStructure::LifeCycles

*Attribute Type Mult. Kind Note*

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Note* This meta class represents one particular state in the LifeCycle.

[Group](#page-195-1)

*Class* **LifeCycleState**

defaultPeriod Begin

defaultPeriod End

usedLifeCycle StateDefinition Group

missing the interval shall be considered as "CLOSED".

mode is active before any mode switches occurred.

atp.Splitkey=modeDeclaration.shortName, mode

mode user side (e.g. terminated mode user).

0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

expected by the mode manager in case of errors on the

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode manager).

the RTE generator for programmatically representing a value used for the transition between two statuses.

**Stereotypes:** atpSplitable; atpVariation

Declaration.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

ModeDeclarationGroup

**Tags:** xml.attribute=true

4

<span id="page-196-2"></span>**Table C.67: Limit**

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *AtpClassifier*, *AtpType*, *CollectableElement*,

initialMode ModeDeclaration 0..1 ref The initial mode of the ModeDeclarationGroup. This

modeTransition ModeTransition \* aggr This represents the avaliable ModeTransitions of the

<span id="page-196-1"></span>**Table C.68: ModeDeclarationGroup**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

**Table C.69: MultilanguageReferrable**

197 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-190-0)*, SdgCaption, *TraceReferrable*, *[Traceable](#page-220-0)*

also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*, *UploadableDesignElement*,

ModeDeclaration \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

**Tags:**

ModeErrorBehavior 0..1 aggr This represents the ability to define the error behavior

ModeErrorBehavior 0..1 aggr This represents the definition of the error behavior

PositiveInteger 0..1 attr The value of this attribute shall be taken into account by

<span id="page-196-3"></span>intervalType IntervalTypeEnum 0..1 attr This specifies the type of the interval. If the attribute is

*Primitive* **Limit**

*Class* **ModeDeclarationGroup**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

mode Declaration

modeManager ErrorBehavior

modeUserError Behavior

onTransition Value

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*UploadablePackageElement*

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Referrable](#page-201-1)*

<span id="page-196-0"></span>longName MultilanguageLong Name

*Attribute Type Mult. Kind Note*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:** atp.recommendedPackage=ModeDeclarationGroups

<span id="page-197-0"></span>software component (via the RTE) needs to be notified if the corresponding data item have not been received according to the specified timing description.

If the aliveTimeout attribute is 0 no timeout monitoring

to check whether the value of the corresponding Variable

shall exist. If the attribute does not exist or is set to false, then the Rte\_IStatus API may still exist in response to the

VariableDataPrototype the "never received" flag is available. If yes, the RTE is supposed to assume that initially the VariableDataPrototype has not been received before. After the first reception of the corresponding

• If the value of this attribute is set to "true" the flag is

• If set to "false", the RTE shall not support the "never received" functionality for the corresponding Variable

not yet initialized. If the sender also specifies an initial value, then the receiver's value will be used.

VariableDataPrototype the flag is cleared.

shall be performed.

DataPrototype has been updated.

corresponding dataElement.

existence of further conditions.

*Class* **NonqueuedReceiverComSpec**

handleData Status

handleNever Received

handleTimeout

*Class* **NonqueuedSenderComSpec**

*Base ARObject*, *[PPortComSpec](#page-198-1)*, *SenderComSpec*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Note* Communication attributes for non-queued sender/receiver communication (sender side)

*Aggregated by AbstractProvidedPortPrototype*.providedComSpec, [PortPrototypeBlueprint](#page-59-0)[.providedComSpec](#page-59-4)

dataFilter DataFilter 0..1 aggr The applicable filter algorithm for filtering the value of the

<span id="page-197-2"></span>initValue ValueSpecification 0..1 aggr Initial value to be sent if sender component is not yet fully

**Table C.71: NonqueuedSenderComSpec**

198 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

Type

timeout Substitution Value

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Aggregated by AbstractRequiredPortPrototype*.requiredComSpec, [PortPrototypeBlueprint](#page-59-0)[.requiredComSpec](#page-59-3)

aliveTimeout TimeValue 0..1 attr Specify the amount of time (in seconds) after which the

enableUpdate Boolean 0..1 attr This attribute controls whether application code is entitled

filter DataFilter 0..1 aggr The applicable filter algorithm for filtering the value of the

Boolean 0..1 attr If this attribute is set to true, then the Rte\_IStatus API

Boolean 0..1 attr This attribute specifies whether for the corresponding

required.

HandleTimeoutEnum 0..1 attr This attribute controls the behavior with respect to the

ValueSpecification 0..1 aggr This attribute represents the substitution value applicable

initValue ValueSpecification 0..1 aggr Initial value to be used in case the sending component is

<span id="page-197-1"></span>**Table C.70: NonqueuedReceiverComSpec**

DataPrototype.

handling of timeouts.

in the case of a timeout.

corresponding dataElement.

initialized, but receiver needs data already.

*Note* Communication attributes specific to non-queued receiving.

*Base ARObject*, *[RPortComSpec](#page-201-3)*, *ReceiverComSpec*

*Attribute Type Mult. Kind Note*

*Class PPortComSpec* (abstract)

ServerComSpec

*Attribute Type Mult. Kind Note* – – – – –

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-209-0)*[.port](#page-210-1) *Attribute Type Mult. Kind Note*

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-209-0)*[.port](#page-210-1) *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

value ValueSpecification 0..1 aggr Specifies the actual value.

*Base ARObject*

*Class* **PPortPrototype**

*Class* **PRPortPrototype**

*Class* **PortDefinedArgumentValue**

Interface.

*Aggregated by* PortAPIOption.portArgValue

*Base ARObject*

provided Interface

provided Required Interface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*[MultilanguageReferrable](#page-196-1)*, *[PortPrototype](#page-200-0)*, *[Referrable](#page-201-1)*

*Note* Communication attributes of a provided PortPrototype. This class will contain attributes that are valid for

*Subclasses* ModeSwitchSenderComSpec, NvProvideComSpec, ParameterProvideComSpec, *SenderComSpec*,

<span id="page-198-0"></span>**Table C.72: PPortComSpec**

*Base ARObject*, *AbstractProvidedPortPrototype*, *[AtpBlueprintable](#page-161-0)*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-190-0)*,

[PortInterface](#page-199-0) 0..1 tref The interface that this port provides.

<span id="page-198-2"></span>**Table C.73: PPortPrototype**

<span id="page-198-3"></span>**Table C.74: PRPortPrototype**

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *[AtpBlueprintable](#page-161-0)*, *Atp Feature*, *AtpPrototype*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[PortPrototype](#page-200-0)*, *[Referrable](#page-201-1)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPIOptions

*Note* A PortDefinedArgumentValue is passed to a RunnableEntity dealing with the ClientServerOperations

5

199 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

provided by a given PortPrototype. Note that this is restricted to PPortPrototypes of a ClientServer

**Stereotypes:** isOfType

[PortInterface](#page-199-0) 0..1 tref This represents the PortInterface used to type the PRPort Prototype

**Stereotypes:** isOfType

*Aggregated by AbstractProvidedPortPrototype*.providedComSpec, [PortPrototypeBlueprint](#page-59-0)[.providedComSpec](#page-59-4)

<span id="page-198-1"></span>all kinds of provide ports, independent of client-server or sender-receiver communication patterns.

0..1 tref The implementation type of this argument value. It should not be composite type or a pointer.

**Stereotypes:** isOfType

communication between an

• ServiceSwComponentType • EcuAbstractionSwComponentType

**Stereotypes:** atpVariation

the applied service.

not set.

Interfaces with PortInterface elements having unequal names and/or unequal semantic (resolution or

serviceKind ServiceProviderEnum 0..1 attr This attribute provides further details about the nature of

<span id="page-199-1"></span>**Table C.76: PortInterface**

*Note* Specifies one PortInterfaceMapping to support the connection of Ports typed by two different Port

*Subclasses* ClientServerInterfaceMapping, ModeInterfaceMapping, TriggerInterfaceMapping, VariableAndParameter

**Table C.77: PortInterfaceMapping**

200 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Base ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

and a ServiceSwComponentType (namely an AUTOSAR Service) located on the same ECU. Otherwise the flag is

**Tags:** vh.latestBindingTime=blueprintDerivationTime

• ApplicationSwComponentType or • ServiceProxySwComponentType or • SensorActuatorSwComponentType or • ComplexDeviceDriverSwComponentType

4

<span id="page-199-0"></span>**Table C.75: PortDefinedArgumentValue**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

isService Boolean 0..1 attr This flag is set if the PortInterface is to be used for

*Class* **PortDefinedArgumentValue**

valueType [ImplementationData](#page-192-0) [Type](#page-192-0)

*Class PortInterface* (abstract)

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Class PortInterfaceMapping* (abstract)

InterfaceMapping

*Aggregated by* [PortInterfaceMappingSet.](#page-200-1)[portInterfaceMapping](#page-200-2) *Attribute Type Mult. Kind Note* – – – – –

range).

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Subclasses* ClientServerInterface, *DataInterface*, ModeSwitchInterface, TriggerInterface

connection of Ports typed by two different PortInterfaces with PortInterface elements having unequal names and/or

atp.Splitkey=portInterfaceMapping.shortName, port InterfaceMapping.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

unequal semantic (resolution or range). **Stereotypes:** atpSplitable; atpVariation

*Class* **PortInterfaceMappingSet**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

Annotation

IoHwAbstractionServer

<span id="page-200-2"></span>portInterface Mapping

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-209-0)*[.port](#page-210-1) *Attribute Type Mult. Kind Note*

<span id="page-200-1"></span>**Tags:** atp.recommendedPackage=PortInterfaceMappingSets

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

<span id="page-200-0"></span>**Table C.78: PortInterfaceMappingSet**

*Base ARObject*, *[AtpBlueprintable](#page-161-0)*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

**Table C.79: PortPrototype**

201 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

[PortInterfaceMapping](#page-199-1) \* aggr Specifies one PortInterfaceMapping to support the

**Tags:**

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

*Note* Specifies a set of (one or more) PortInterfaceMappings.

*Attribute Type Mult. Kind Note*

*Class RPortComSpec* (abstract)

*ReceiverComSpec*

*Attribute Type Mult. Kind Note* – – – – –

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-209-0)*[.port](#page-210-1) *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Base ARObject*

*Class* **RPortPrototype**

*Class Referrable* (abstract)

*Base ARObject*

mayBe Unconnected

required Interface

shortName Fragment

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*[MultilanguageReferrable](#page-196-1)*, *[PortPrototype](#page-200-0)*, *[Referrable](#page-201-1)*

*Note* Communication attributes of a required PortPrototype. This class will contain attributes that are valid for

*Subclasses* ClientComSpec, ModeSwitchReceiverComSpec, NvRequireComSpec, ParameterRequireComSpec,

<span id="page-201-2"></span>**Table C.80: RPortComSpec**

*Base ARObject*, *AbstractRequiredPortPrototype*, *[AtpBlueprintable](#page-161-0)*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-190-0)*,

[PortInterface](#page-199-0) 0..1 tref The interface that this port requires.

<span id="page-201-1"></span>**Table C.81: RPortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

Boolean 0..1 attr If set to true, this attribute indicates that the enclosing

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *[MultilanguageReferrable](#page-196-1)*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table C.82: Referrable**

202 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-201-0"></span>shortName [Identifier](#page-41-2) 1 attr This specifies an identifying shortName for the object. It

RPortPrototype may be left unconnected and that this

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

aspect has explicitly been considered in the

software-component's design.

**Stereotypes:** isOfType

*Aggregated by AbstractRequiredPortPrototype*.requiredComSpec, [PortPrototypeBlueprint](#page-59-0)[.requiredComSpec](#page-59-3)

<span id="page-201-3"></span>all kinds of require-ports, independent of client-server or sender-receiver communication patterns.

*Class* **RunnableEntity**

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

dataRead Access

dataReceive PointBy Argument

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*[Referrable](#page-196-1)*, *[Referrable](#page-201-1)*

RunnableEntity Argument

AsynchronousServer CallResultPoint

*Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-216-0)[runnable](#page-219-0) *Attribute Type Mult. Kind Note*

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *ExecutableEntity*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

<span id="page-202-0"></span>Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

Point.shortLabel

form of concurrency.

**Tags:**

Boolean 0..1 attr If the value of this attribute is set to "true" the enclosing

VariableAccess \* aggr RunnableEntity has implicit read access to dataElement

**Tags:**

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

signature.

**Tags:**

5

203 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

implementation.

PortPrototype.

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

atp.Splitkey=asynchronousServerCallResultPoint.short Name, asynchronousServerCallResultPoint.variation

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataReadAccess.shortName, dataRead

PortPrototype. The result is passed back to the application by means of an argument in the function

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

atp.Splitkey=dataReceivePointByArgument.shortName, dataReceivePointByArgument.variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointBy Value is subject to variability with the purpose to support the conditional existence of sender receiver ports or the

atp.Splitkey=dataReceivePointByValue.shortName, data ReceivePointByValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

atp.Splitkey=dataSendPoint.shortName, dataSend

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataWriteAccess.shortName, dataWrite

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

atp.Splitkey=externalTriggeringPoint.ident.shortName, externalTriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalTriggeringPoint.shortName, internal

variability with the purpose to support the variant existence of internal triggering points in the

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

variant existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

PortPrototype.

**Tags:**

**Tags:**

VariableAccess \* aggr RunnableEntity has implicit write access to dataElement

**Tags:**

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

**Tags:**

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

**Tags:**

5

204 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

implementation.

PortPrototype.

dataSendPoint VariableAccess \* aggr RunnableEntity has explicit write access to dataElement

*Class* **RunnableEntity**

dataReceive PointByValue

dataWrite Access

external TriggeringPoint

internal TriggeringPoint

of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode access points in

atp.Splitkey=modeAccessPoint.ident.shortName, mode

of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode switch points in the

atp.Splitkey=modeSwitchPoint.shortName, modeSwitch

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

atp.Splitkey=parameterAccess.shortName, parameter

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=readLocalVariable.shortName, readLocal

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of server

atp.Splitkey=serverCallPoint.shortName, serverCall

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

Variable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

AccessPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

ModeAccessPoint \* aggr The runnable has a mode access point. The aggregation

**Tags:**

ModeSwitchPoint \* aggr The runnable has a mode switch point. The aggregation

**Tags:**

ParameterAccess \* aggr The presence of a ParameterAccess implies that a

Prototype.

**Tags:**

VariableAccess \* aggr The presence of a readLocalVariable implies that a

**Tags:**

**Tags:**

5

205 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

implementation.

the implementation.

*Class* **RunnableEntity**

modeAccess Point

modeSwitch Point

parameter Access

readLocal Variable

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

atp.Splitkey=writtenLocalVariable.shortName, written

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

belong to the enclosing RunnableEntityGroup. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=runnableEntity.contextSwComponent Prototype, runnableEntity.targetRunnableEntity, runnable

**InstanceRef implemented by:** RunnableEntityIn

atp.Splitkey=runnableEntityGroup.contextSwComponent Prototype, runnableEntityGroup.targetRunnableEntity Group, runnableEntityGroup.variationPoint.shortLabel

**InstanceRef implemented by:** InnerRunnableEntity

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

GroupInCompositionInstanceRef

Entity.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

CompositionInstanceRef

RunnableEntitys.

LocalVariable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

required during the RTE contract phase.

explicitInterRunnableVariable.

4

symbol [CIdentifier](#page-42-1) 0..1 attr The symbol describing this RunnableEntity's entry point.

VariableAccess \* aggr The presence of a writtenLocalVariable implies that a

**Tags:**

<span id="page-205-0"></span>**Table C.83: RunnableEntity**

*Note* This meta-class represents the ability to define a collection of RunnableEntities. The collection can be

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*,

*Aggregated by AtpClassifier*.atpFeature, [ConsistencyNeeds.](#page-177-0)[regDoesNotRequireStability,](#page-177-3) [ConsistencyNeeds](#page-177-0)[.reg](#page-178-3)

runnableEntity [RunnableEntity](#page-202-0) \* iref This represents a collection of RunnableEntitys that

**Tags:**

[RunnableEntityGroup](#page-205-0) \* iref This represents the ability to define nested groups of

**Tags:**

**Table C.84: RunnableEntityGroup**

206 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::SWComponentTemplate::ImplicitCommunicationBehavior

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

*Class* **RunnableEntityGroup**

nested.

*[Referrable](#page-201-1)*

[RequiresStability](#page-178-3)

*Attribute Type Mult. Kind Note*

writtenLocal Variable

runnableEntity Group

*Class* **SdgClass**

*Aggregated by* [SdgDef](#page-206-1)[.sdgClass](#page-206-3)

attribute (ordered)

extendsMeta Class

*Class* **SdgDef**

<span id="page-206-2"></span>an AUTOSAR model.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::SpecialDataDef

*Base ARObject*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*, *SdgElementWithGid*

The SdgClass is similar to an UML stereotype.

*Note* An SdgClass specifies the name and structure of the SDG that may be used to store proprietary data in

SdgAttribute \* aggr Defintion of the structure of the Sdg

caption Boolean 0..1 attr Specifies if a caption is required. Note: only Sdgs that

sdgConstraint [TraceableText](#page-221-0) \* ref Semantic constraints that restrict the structure of the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::SpecialDataDef

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

• **INIT**: To be used for (explicitly or not explicitly) initialized variables. • **CLEARED**: To be used for not explicitly initialized variables.

normal start-up. Instead these are cleared only after power on reset.

xml.xsd.customType=SECTION-INITIALIZATION-POLICY-TYPE

values are standardized in AUTOSAR Methodology:

schema to ensure backward compatibility.

xml.xsd.type=NMTOKEN

*Base [ARElement](#page-155-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *Packageable*

<span id="page-206-3"></span>sdgClass [SdgClass](#page-206-2) \* aggr The owned sdgClasses which define the structure of the

<span id="page-206-0"></span>**Table C.86: SdgDef**

*Note* SectionInitializationPolicyType describes the intended initialization of MemorySections. The following

**Table C.87: SectionInitializationPolicyType**

207 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

Sdgs

• **POWER-ON-CLEARED**: To be used for variables that are not explicitly initialized (cleared) during

Please note that the values are defined similar to the representation of enumeration types in the XML

*Note* A SdgDef groups several SdgClasses which belong to the same extension. The concept of an SdgDef is similiar to an UML Profile.

<span id="page-206-1"></span>**Tags:** atp.recommendedPackage=SdgDefs

*Element*, *[Referrable](#page-201-1)*

*Primitive* **SectionInitializationPolicyType**

**Tags:**

*Attribute Type Mult. Kind Note*

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

**Table C.85: SdgClass**

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=40

**Tags:** xml.namePlural=SDG-CLASSES

special data group.

MetaClassName 0..1 attr The AUTOSAR Meta-Class that may be extended by this SdgClass.

have a caption can be referenced **Tags:** xml.sequenceOffset=20

*Class* **SenderReceiverInterface**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Class* **StructuredReq**

invalidation Policy

Set

metaDataItem

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

Note that this can be rendered as a labeled list.

features are collected.

*Attribute Type Mult. Kind Note*

*[Traceable](#page-220-0) Aggregated by* [DocumentationBlock.](#page-180-0)[structuredReq](#page-181-0)

*Attribute Type Mult. Kind Note*

<span id="page-207-2"></span>**Tags:** atp.recommendedPackage=PortInterfaces

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-222-0) \* aggr The data elements of this SenderReceiverInterface.

*DataInterface*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *PackageableElement*, *[PortInterface](#page-199-0)*, *[Referrable](#page-201-1)*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

ReceiverInterface

associated with dataElements of the enclosing Sender

xml.namePlural=APPLIES-TO-DEPENDENCIES

dependencies. Note that upstream tracing should be formalized in the property trace provided by the

<span id="page-207-6"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

<span id="page-207-0"></span>**Table C.88: SenderReceiverInterface**

*Note* This represents a structured requirement. This is intended for a case where specific requirements for

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *Paginateable*, *[Referrable](#page-201-1)*,

<span id="page-207-1"></span>appliesTo [StandardNameEnum](#page-25-0) \* attr This attribute represents the platform the requirement is

<span id="page-207-3"></span>conflicts [DocumentationBlock](#page-180-0) 0..1 aggr This represents an informal specification of conflicts.

date DateTime 1 attr This represents the date when the requirement was

<span id="page-207-4"></span>dependencies [DocumentationBlock](#page-180-0) 0..1 aggr This represents an informal specification of

<span id="page-207-5"></span>description [DocumentationBlock](#page-180-0) 0..1 aggr This represents the general description of the

importance String 1 attr This allows to represent the importance of the

issuedBy String 1 attr This represents the person, organization or authority

5

208 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

assigned to. **Tags:**

initiated.

xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=5

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=8

which issued the requirement. **Tags:** xml.sequenceOffset=6

superclass Traceable.

requirement.

requirement.

4

<span id="page-208-2"></span>remark [DocumentationBlock](#page-180-0) 0..1 aggr This represents an informal remark. Note that this is not

testedItem [Traceable](#page-220-0) \* ref This association represents the ability to trace on the

type String 1 attr This attribute allows to denote the type of requirement to

<span id="page-208-4"></span>useCase [DocumentationBlock](#page-180-0) 0..1 aggr This describes the relevant use cases. Note that formal

<span id="page-208-0"></span>**Table C.89: StructuredReq**

*Note* Used to assign a common addressing method, e.g. common memory section, to data or code objects.

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

option [Identifier](#page-41-2) \* attr This attribute introduces the ability to specify further

5

209 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

These objects could actually live in different modules or components.

**Tags:** atp.recommendedPackage=SwAddrMethods

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

MemoryAllocation KeywordPolicyType

[DocumentationBlock](#page-180-0) 0..1 aggr This represents an informal specification of the

etc.

relation.

**Tags:** xml.sequenceOffset=20

essential part of the requirement. **Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=7

**Tags:** xml.sequenceOffset=35

0..1 attr Enumeration to specify the name pattern of the Memory

related objects shall be placed.

intended properties of the MemorySection in with the

These properties are handled as to be selected. The

In the Memory Mapping configuration, this option list is used to determine an appropriate MemMapAddressing

intended options are mentioned in the list.

Allocation Keyword.

ModeSet.

supporting material.

acceptance tests.

modeled as annotation, since these remark is still

same specification level. This supports for example the of

denote for example is it an "enhancement", "new feature"

references to use cases should be done in the trace

<span id="page-208-1"></span>rationale [DocumentationBlock](#page-180-0) 0..1 aggr This represents the rationale of the requirement.

*Class* **StructuredReq**

*Class* **SwAddrMethod**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

memory Allocation KeywordPolicy

*Package* M2::MSR::DataDictionary::AuxillaryObjects

<span id="page-208-3"></span>supporting Material

4

sectionType MemorySectionType 0..1 attr Defines the type of memory sections which can be

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *BaseType*, *CollectableElement*, *[Identifiable](#page-190-0)*,

<span id="page-209-1"></span>**Table C.91: SwBaseType**

<span id="page-209-0"></span>**Table C.92: SwComponentPrototype**

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1) Subclasses [AtomicSwComponentType](#page-160-2)*, CompositionSwComponentType, ParameterSwComponentType

5

210 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-209-2"></span>**Table C.90: SwAddrMethod**

mapped.

0..1 attr Specifies the expected initialization of the variables

as the attribute value "INIT"

**Stereotypes:** isOfType

associated with this addressing method.

(inclusive those which are implementing VariableData Prototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarData Prototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical semantic

*Class* **SwAddrMethod**

*Class* **SwBaseType**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Package* M2::MSR::AsamHdo::BaseTypes

*Note* This meta-class represents a base type used within ECU software. **Tags:** atp.recommendedPackage=BaseTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, CompositionSwComponentType.component

type [SwComponentType](#page-209-0) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Attribute Type Mult. Kind Note* – – – – –

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

*[MultilanguageReferrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

[SectionInitialization](#page-206-0) [PolicyType](#page-206-0)

section Initialization Policy

4

<span id="page-210-1"></span>port [PortPrototype](#page-200-0) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

[ConsistencyNeeds](#page-177-0) \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

**Tags:**

Label

**Tags:**

**Tags:**

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, swAddr Method, swPointerTagetProps, baseType, implementationDataType and additionalNativeTypeQualifier

5

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

**Table C.93: SwComponentType**

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

5

211 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

objects of all classes in which SwDataDefProps is aggregated.

Point.shortLabel

ComponentType.

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref Reference to constraints that are valid for this Sw

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=-10

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

<span id="page-210-2"></span>relevant in the context of referencing SwComponentType.

Type can communicate.

PortPrototypes.

atp.Splitkey=consistencyNeeds.shortName, consistency

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

atp.Splitkey=portGroup.shortName, portGroup.variation

*Class SwComponentType* (abstract)

SwComponentMapping

Constraints

SwComponent Documentation

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

and swCalprmAxisSet

SwDataDefProps covers various aspects:

<span id="page-210-0"></span>consistency Needs

swcMapping Constraint

swComponent Documentation

4

*Aggregated by AutosarDataType*.swDataDefProps, CompositeNetworkRepresentation.networkRepresentation, *Data*

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType [SwBaseType](#page-209-2) 0..1 ref Base type associated with the containing data object.

compuMethod [CompuMethod](#page-175-0) 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

5

212 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

dataConstr [DataConstr](#page-178-1) 0..1 ref Data constraint for this data object.

*Prototype*.swDataDefProps, DataPrototypeTransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, DiagnosticEnvDataElementCondition.swDataDefProps, Dlt Argument.networkRepresentation, FlatInstanceDescriptor.swDataDefProps, ImplementationDataType Element.swDataDefProps, InstantiationDataDefProps.swDataDefProps, ISignal.networkRepresentation Props, McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.sw DataDefProps, *ReceiverComSpec*.networkRepresentation, *SenderComSpec*.networkRepresentation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTargetProps.swDataDef Props, [SwServiceArg](#page-214-0)[.swDataDefProps,](#page-215-0) SwSystemconst.swDataDefProps, SystemSignal.physicalProps

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

**Tags:** xml.sequenceOffset=235

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

e.g. in documents or in a measurement and calibration

...) related to the current data object.

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

• Code generation policy provided by swRecordLayout **Tags:** vh.latestBindingTime=codeGenerationTime

4 • Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr, invalid

*Class* <<atpVariation>> **SwDataDefProps**

*Attribute Type Mult. Kind Note*

DisplayPresentation

Enum

Value

*Base ARObject*

additionalNative TypeQualifier

display Presentation

4

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod [SwAddrMethod](#page-208-0) 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended typical alignment of

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

type directly

element.

section itself.

AddrMethod.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

5

213 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

MCD system).

a base type directly **Tags:** xml.sequenceOffset=215

**Tags:** xml.sequenceOffset=255

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=200

xml.sequenceOffset=170 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• the data type of an SwServiceArg, if it does not refer to

added to or subtracted from the value of a DataPrototype

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to a base

*Class* <<atpVariation>> **SwDataDefProps**

DataType

AbstractImplementation

implementation DataType

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency SwCalibrationAccess

Enum

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

Note: This atpSplitable property has no atp.Splitkey due

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

4

objects. **Tags:**

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

[Identifier](#page-41-2) 0..1 attr This is a keyword identifying the mathematical method to

invoked.

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

<span id="page-213-0"></span>swTextProps [SwTextProps](#page-215-1) 0..1 aggr the specific properties if the data object is a text object.

5

214 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

xml.sequenceOffset=220 xml.typeElement=false

**Tags:** xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:** xml.sequenceOffset=240

**Tags:** xml.sequenceOffset=250

have a swDataDependency . **Tags:** xml.sequenceOffset=260

to atpVariation (PropertySetPattern).

another data object.

**Stereotypes:** atpSplitable **Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

swIntendedResolution.

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

*Class* <<atpVariation>> **SwDataDefProps**

swIntended Resolution

swInterpolation Method

swPointerTarget

Props

swRecord Layout

swRefresh Timing

4

Numerical 0..1 attr This represents the size of a Value Block

**Tags:**

on.

unit Unit 0..1 ref Physical unit associated with the semantics of this data

<span id="page-214-0"></span>**Table C.94: SwDataDefProps**

*Note* Specifies the properties of a data object exchanged during the call of an SwService, e.g. an argument or

<span id="page-214-1"></span>swArraysize [ValueList](#page-221-3) 0..1 aggr This turns the argument of the service to an array.

5

215 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

The SwServiceArg can also be used in the argument list of a C-macro. For this purpose the category shall be set to "MACRO". A reference to implementationDataType can optional be added if the actual

shall be "in".

Numerical \* attr This attribute is used to specify the dimensions of a value

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:** vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:** xml.sequenceOffset=355

0..1 attr Specifies the direction of the data transfer. The direction

direction of formal arguments in C.

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

shall indicate the direction of the actual information that is being consumed by the caller and/or the callee, not the

The attribute is optional for backwards compatibility reasons. For example, if a pointer is used to pass a memory address for the expected result, the direction shall be "out". If a pointer is used to pass a memory address with content to be read by the callee, its direction

**Tags:** xml.sequenceOffset=350

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

*Class* <<atpVariation>> **SwDataDefProps**

ApplicationPrimitive

*Package* M2::MSR::DataDictionary::ServiceProcessTask

argument has an implementationDataType. *Base ARObject*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1) Aggregated by* [BswModuleEntry](#page-170-0)[.argument,](#page-170-1) [BswModuleEntry.](#page-170-0)[returnType](#page-171-1) *Attribute Type Mult. Kind Note*

a return value.

DataType

*Class* **SwServiceArg**

direction ArgumentDirection Enum

<span id="page-214-2"></span>swValueBlock Size

<span id="page-214-3"></span>swValueBlock SizeMult (ordered)

valueAxisData Type

4

[SwDataDefProps](#page-210-2) 0..1 aggr Data properties of this SwServiceArg.

<span id="page-215-1"></span>**Table C.95: SwServiceArg**

*Note* This meta-class expresses particular properties applicable to strings in variables or calibration

baseType [SwBaseType](#page-209-2) 0..1 ref This is the base type of one character in the string. In

swFillCharacter Integer 0..1 attr Filler character for text parameter to pad up to the

<span id="page-215-2"></span>swMaxTextSize Integer 0..1 attr Specifies the maximum text size in characters. Note the

**Table C.96: SwTextProps**

216 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**Tags:**

DataType.

SAE J1939.

filler character.

Semantics.

**Tags:**

Type.

**Stereotypes:** atpSplitable

atp.Splitkey=swDataDefProps xml.sequenceOffset=30

0..1 attr This attribute controls the semantics of the arraysize for

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

corresponding baseType. **Stereotypes:** atpVariation

xml.sequenceOffset=20

size in bytes depends on the encoding in the

vh.latestBindingTime=preCompileTime

maximum length swMaxTextSize.

the array representing the string in an Implementation

particular this baseType denotes the intended encoding of the characters in the string on level of ApplicationData

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as

The usage of the fill character depends on the arraySize

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for Support of

*Class* **SwServiceArg**

*Class* **SwTextProps**

*Base ARObject*

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mult. Kind Note*

parameters.

*Aggregated by* [SwDataDefProps.](#page-210-2)[swTextProps](#page-213-0)

Enum

ArraySizeSemantics

<span id="page-215-0"></span>swDataDef Props

arraySize Semantics

*Class* **SwcBswMapping**

runnable Mapping

synchronized ModeGroup

synchronized Trigger

*Package* M2::AUTOSARTemplates::CommonStructure::SwcBswMapping

*Aggregated by* [ARPackage](#page-155-2)[.element,](#page-156-1) *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> SwcBswRunnable Mapping

SwcBswSynchronized ModeGroupPrototype

SwcBswSynchronized

*[Referrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

Trigger

*Class* **SwcInternalBehavior**

to.

**Tags:** atp.recommendedPackage=SwcBswMappings

bswBehavior [BswInternalBehavior](#page-164-0) 0..1 ref The mapped BswInternalBehavior

swcBehavior [SwcInternalBehavior](#page-216-0) 0..1 ref The mapped SwcInternalBehavior.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

*Aggregated by [AtomicSwComponentType](#page-160-2)*[.internalBehavior,](#page-160-4) *AtpClassifier*.atpFeature

*Note* Maps an SwcInternalBehavior to an BswInternalBehavior. This is required to coordinate the API

*Base [ARElement](#page-155-1)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*

Complex Driver Components by the RTE and the BSW scheduling mechanisms.

<span id="page-216-1"></span>generation and the scheduling for AUTOSAR Service Components, ECU Abstraction Components and

**Tags:**

**Tags:**

**Tags:**

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

<span id="page-216-0"></span>**Table C.97: SwcBswMapping**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-190-0)*, *InternalBehavior*, *[Multilanguage](#page-196-1)*

5

217 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

the scheduler.

\* aggr A mapping between a pair of SWC and BSW runnables. **Stereotypes:** atpSplitable; atpVariation

> atp.Splitkey=runnableMapping, runnable Mapping.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr A pair of SWC and BSW mode group prototypes to be synchronized by the scheduler.

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr A pair of SWC and BSW Triggers to be synchronized by

**Stereotypes:** atpSplitable; atpVariation

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=synchronizedTrigger, synchronized

atp.Splitkey=synchronizedModeGroup, synchronized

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

atp.Splitkey=explicitInterRunnableVariable.shortName, explicitInterRunnableVariable.variationPoint.shortLabel

4

[VariableDataPrototype](#page-222-0) \* aggr Defines an AUTOSAR typed memory-block that needs to

**Tags:**

InternalBehavior.

algorithms.

**Tags:**

Label

**Tags:**

[VariableDataPrototype](#page-222-0) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

5

218 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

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

<span id="page-217-0"></span>arTypedPer Instance Memory

exclusiveArea Policy

<span id="page-217-1"></span>explicitInter Runnable Variable

SwcExclusiveArea

Policy

4

[VariableDataPrototype](#page-222-0) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

**Tags:**

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

objects.

**Tags:**

5

219 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

communication among runnables of the same component. The aggregation of implicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

DefProps.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

atp.Splitkey=implicitInterRunnableVariable.shortName, implicitInterRunnableVariable.variationPoint.shortLabel

**Tags:** atp.Splitkey=includedModeDeclarationGroupSet

SwComponentType some data def properties of individual instantiations can be modified. The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of Port Prototypes and component local memories like "per InstanceParameter" or "arTypedPerInstanceMemory".

atp.Splitkey=instantiationDataDefProps, instantiationData

software component. The aggregation of PerInstance Memory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=perInstanceMemory.shortName, perInstance

*Class* **SwcInternalBehavior**

IncludedMode DeclarationGroupSet

Props

InstantiationDataDef

<span id="page-218-0"></span>implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

instantiation DataDefProps

perInstance Memory

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

Dependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

number of memory objects.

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

220 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of ports.

atp.Splitkey=portAPIOption, portAPIOption.variation

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

atp.Splitkey=runnable.shortName, runnable.variation

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is <<atp

atp.Splitkey=serviceDependency.shortName, service

4

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

<span id="page-219-0"></span>runnable [RunnableEntity](#page-202-0) \* aggr This is a RunnableEntity specified for the particular Swc

*Class* **SwcInternalBehavior**

ParameterData Prototype

perInstance Parameter

service Dependency SwcService Dependency

4

**Tags:**

Boolean 0..1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

<span id="page-220-1"></span>**Table C.98: SwcInternalBehavior**

*Note* This is the abstract parent class to describe specific timing event types at Virtual Functional Bus (VFB)

*Base ARObject*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*, *TDEventVfb*, *TimingDescription*, *Timing*

isExternal Boolean 0..1 attr This attribute is used to refer to external events that are

<span id="page-220-0"></span>**Table C.99: TDEventVfbPort**

Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

5

221 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[PortPrototypeBlueprint](#page-59-0) 0..1 ref port on which the TimingEvent shall apply (in the context

of an AUTOSAR blueprint)

*Subclasses* TDEventModeDeclaration, TDEventOperation, TDEventTrigger, TDEventVariableDataPrototype

port [PortPrototype](#page-200-0) 0..1 ref port on which the TimingEvent shall apply

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

**Stereotypes:** atpSplitable

\* aggr Defines parameter(s) or characteristic value(s) shared

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

Parameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

between SwComponentPrototypes of the same Sw ComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

atp.Splitkey=sharedParameter.shortName, shared

**Tags:** atp.Splitkey=variationPointProxy.shortName

related to hardware I/O, like physical sensors and actuators, at Virtual Functional Bus (VFB) level.

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

*Class* **SwcInternalBehavior**

*Class TDEventVfbPort* (abstract)

level.

*Class Traceable* (abstract)

Events::TDEventVfb

*DescriptionEvent*

*Aggregated by TimingExtension*.timingDescription

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Subclasses* [StructuredReq,](#page-207-0) *TimingConstraint*, TraceableTable, [TraceableText](#page-221-0)

reference target for all Traceables. *Base ARObject*, *[MultilanguageReferrable](#page-196-1)*, *[Referrable](#page-201-1)*

*Attribute Type Mult. Kind Note*

ParameterData Prototype

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

portPrototype Blueprint

upstream requirements / constraints. This supports for

ProjectObjectives <- MainRequirements <- Features <-

example the bottom up tracing

RequirementSpecs <- BSW/AI **Tags:** xml.sequenceOffset=20

4

<span id="page-221-0"></span>**Table C.100: Traceable**

trace [Traceable](#page-220-0) \* ref This association represents the ability to trace to

*Note* This meta-class represents the ability to denote a traceable text item such as requirements etc.

• **category** represents the kind of the tagged text (see [\[constr\\_2540\]](#page-19-5))

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-190-0)*, *[MultilanguageReferrable](#page-196-1)*, *Paginateable*, *[Referrable](#page-201-1)*,

**Table C.101: TraceableText**

<span id="page-221-3"></span>**Table C.102: UnresolvedReferenceRestrictionWithSeverity**

*Aggregated by* RuleBasedAxisCont.swArraysize, RuleBasedValueCont.swArraysize, SwAxisCont.swArraysize, [Sw](#page-214-0)

5

222 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::DataExchangePoint::Data

**Tags:**

<span id="page-221-1"></span>xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

<span id="page-221-2"></span>text [DocumentationBlock](#page-180-0) 1 aggr This represents the text to which the tag applies.

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

• **shortName** represents the tag for tracing • **longName** represents the head line

The following approach applies:

*Attribute Type Mult. Kind Note*

*Class* **UnresolvedReferenceRestrictionWithSeverity**

*Aggregated by* [ReferenceTailoring](#page-114-1)[.unresolvedReferenceRestriction](#page-114-3) *Attribute Type Mult. Kind Note* – – – – –

*Package* M2::MSR::DataDictionary::DataDefProperties *Note* This is a generic list of numerical values.

*Note* This restriction defines the severity level of unresolved references.

[ServiceArg.](#page-214-0)[swArraysize,](#page-214-1) SwValueCont.swArraysize

FormatTailoring

*Base ARObject*, *[RestrictionWithSeverity](#page-85-0)*

*Class* <<atpMixed>> **ValueList**

*Base ARObject*

*Class Traceable* (abstract)

*Class* **TraceableText**

*[Traceable](#page-220-0) Aggregated by* [DocumentationBlock.](#page-180-0)[trace](#page-182-0)

4

<span id="page-222-0"></span>**Table C.103: ValueList**

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

*Aggregated by* ApplicationInterface.indication, *AtpClassifier*.atpFeature, [BswInternalBehavior](#page-164-0)[.arTypedPerInstance](#page-164-1)

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table C.104: VariableDataPrototype**

*Base [ARElement](#page-155-1)*, *ARObject*, *[AtpBlueprint](#page-160-0)*, *[AtpBlueprintable](#page-161-0)*, *CollectableElement*, *[Identifiable](#page-190-0)*, *[Multilanguage](#page-196-1)*

<span id="page-222-2"></span>component [SwComponentType](#page-209-0) 0..1 ref This defines the scope of a VfbTiming. All corresponding

**Table C.105: VfbTiming**

223 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

gives the otherwise generic VariableDataPrototype a dedicated semantics.

**Tags:** xml.sequenceOffset=30

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.roleElement=true xml.roleWrapperElement=false xml.typeElement=false xml.typeWrapperElement=false

**Tags:**

the application software layer. VariableDataPrototype is used in various contexts and the specific context

[Memory,](#page-164-1) [BswModuleDescription](#page-167-0)[.providedData,](#page-168-3) [BswModuleDescription](#page-167-0)[.requiredData,](#page-169-0) BulkNvData Descriptor.bulkNvBlock, *InternalBehavior*.staticMemory, NvBlockDescriptor.ramBlock, NvDataInterface. nvData, [SenderReceiverInterface](#page-207-2)[.dataElement,](#page-207-6) ServiceInterface.event, [SwcInternalBehavior](#page-216-0)[.arTypedPer](#page-217-0) [InstanceMemory,](#page-217-0) [SwcInternalBehavior.](#page-216-0)[explicitInterRunnableVariable,](#page-217-1) [SwcInternalBehavior.](#page-216-0)[implicitInter](#page-218-0)

<span id="page-222-1"></span>TimingDescriptions aggregated by VfbTiming are restricted to event chains referring to events which are

this scope.

timing descriptions and constraints shall be defined within

v Numerical 0..1 attr This is a particular numerical value without variation.

<span id="page-222-3"></span>vf (ordered) Numerical \* attr This is one entry in the list of numerical values

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Class* <<atpMixed>> **ValueList**

*Class* **VariableDataPrototype**

*[Referrable](#page-196-1)*, *[Referrable](#page-201-1)*

[RunnableVariable](#page-218-0)

*Class* **VfbTiming**

*Aggregated by* [ARPackage](#page-155-2)[.element](#page-156-1)

*Attribute Type Mult. Kind Note*

derived from the class TDEventVfb.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:** atp.recommendedPackage=TimingExtensions

*Note* A model element used to define timing descriptions and constraints at VFB level.

*[Referrable](#page-196-1)*, *PackageableElement*, *[Referrable](#page-201-1)*, *TimingExtension*

*Attribute Type Mult. Kind Note*

preCompileTime

<span id="page-223-0"></span>**D Variation Points in this Template**

[ClientServerInterfaceToBswModuleEntryBlueprintMapping.](#page-173-0)[portDefinedArgument](#page-173-3)

applicable value of the tagged value vh.latestBindingTime.

in the meta-model.

[Blueprint](#page-173-3)

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the table consists of the identification of the model element itself and the

**Table D.1: Usage of variation points**

224 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

*Variation Point Latest Binding Time* [BlueprintPolicyList](#page-163-1)[.maxNumberOfElements](#page-163-3) blueprintDerivationTime [BlueprintPolicyList](#page-163-1)[.minNumberOfElements](#page-163-4) blueprintDerivationTime [ClientServerInterfaceToBswModuleEntryBlueprintMapping.](#page-173-0)[operationMapping](#page-173-2) preCompileTime

[ConsistencyNeedsBlueprintSet.](#page-178-0)[consistencyNeeds](#page-178-2) preCompileTime [SwDataDefProps](#page-210-2) codeGenerationTime [SwDataDefProps](#page-210-2)[.swValueBlockSize](#page-214-2) preCompileTime [SwDataDefProps](#page-210-2)[.swValueBlockSizeMult](#page-214-3) preCompileTime [SwTextProps.](#page-215-1)[swMaxTextSize](#page-215-2) preCompileTime [ValueList.](#page-221-3)[vf](#page-222-3) preCompileTime

<span id="page-224-0"></span>**E Change History**

**lease R4.2.1**

**Id Heading**

**Id Heading**

none

[\[TPS\\_STDT\\_00004\]](#page-45-1) Abbreviated Name [\[TPS\\_STDT\\_00012\]](#page-70-2) Defining Keywords

[\[TPS\\_STDT\\_00069\]](#page-70-3) Attributes of Keyword [\[TPS\\_STDT\\_00070\]](#page-70-4) Classification of Keywords

<span id="page-224-4"></span>**E.1.3 Deleted Specification Items in 4.2.1**

<span id="page-224-5"></span>**E.1.4 Added Constraints in 4.2.1**

[\[constr\\_2590\]](#page-32-2) One BlueprintPolicy is allowed [\[constr\\_2591\]](#page-32-3) BlueprintPolicyNotModifiable

**Id Heading**

[\[TPS\\_STDT\\_00032\]](#page-31-2) BlueprintPolicy

<span id="page-224-2"></span>**E.1.1 Added Specification Items in 4.2.1**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-224-1"></span>**E.1 Change History of this document according to AUTOSAR Re-**

[\[TPS\\_STDT\\_00061\]](#page-58-0) [PortPrototypeBlueprint](#page-59-0) can own both [RPortComSpec](#page-201-3)s and [PPort-](#page-198-1)

[\[TPS\\_STDT\\_00082\]](#page-58-1) Multiple existence of initValue in the context of a [PortPrototype-](#page-59-0)

**Table E.1: Added Traceables in 4.2.1**

**Table E.2: Changed Traceables in 4.2.1**

225 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

specification items do not appear as hyperlinks in the document.

[\[TPS\\_STDT\\_00029\]](#page-18-1) Representation of test items in AUTOSAR documents

[\[TPS\\_STDT\\_00039\]](#page-32-1) Xpath Expressions for [BlueprintPolicy](#page-162-0)

[ComSpec](#page-198-1)s

[Blueprint](#page-59-0)

[\[TPS\\_STDT\\_00021\]](#page-46-1) Specialization of [BlueprintFormula](#page-162-4) [\[TPS\\_STDT\\_00041\]](#page-30-1) Constraints may be violated in Blueprints [\[TPS\\_STDT\\_00067\]](#page-69-2) Standardized Path for Standardized Elements [\[TPS\\_STDT\\_00068\]](#page-70-1) Expressing "stem"-Relation of Keywords

<span id="page-224-3"></span>**E.1.2 Changed Specification Items in 4.2.1**

[\[constr\\_2592\]](#page-32-4) No BlueprintPolicy

**Id Heading**

none

none

none

none

<span id="page-225-0"></span>**E.1.5 Changed Constraints in 4.2.1**

[\[constr\\_2540\]](#page-19-5) Tagged text category

<span id="page-225-1"></span>**E.1.6 Deleted Constraints in 4.2.1**

<span id="page-225-3"></span>**E.2.1 Added Specification Items in 4.2.2**

<span id="page-225-4"></span>**E.2.2 Changed Specification Items in 4.2.2**

[\[TPS\\_STDT\\_00077\]](#page-55-13) Blueprinting [KeywordSet](#page-193-4)

<span id="page-225-5"></span>**E.2.3 Deleted Specification Items in 4.2.2**

<span id="page-225-6"></span>**E.2.4 Added Constraints in 4.2.2**

[\[TPS\\_STDT\\_00039\]](#page-32-1) Xpath Expressions for [BlueprintPolicy](#page-162-0)

[\[TPS\\_STDT\\_00080\]](#page-14-1) Representation of specification items in AUTOSAR documents [\[TPS\\_STDT\\_00081\]](#page-14-2) Representation of constraint items in AUTOSAR documents

**Table E.5: Changed Traceables in 4.2.2**

226 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**lease R4.2.2**

**Id Heading**

[\[constr\\_2593\]](#page-32-5) Expression for identifying the attribute a BlueprintPolicy relates to

**Table E.3: Added Constraints in 4.2.1**

**Table E.4: Changed Constraints in 4.2.1**

<span id="page-225-2"></span>**E.2 Change History of this document according to AUTOSAR Re-**

<span id="page-226-0"></span>**E.2.5 Changed Constraints in 4.2.2**

**Table E.6: Changed Constraints in 4.2.2**

<span id="page-226-2"></span>**E.3 Change History of this document according to AUTOSAR Re-**

[\[TPS\\_STDT\\_00083\]](#page-66-2) Blueprinting [ClientServerInterfaceToBswModuleEntry-](#page-173-0)

[\[TPS\\_STDT\\_00084\]](#page-66-3) [ClientServerOperationBlueprintMapping](#page-67-0) predetermines the implementation of an [ClientServerOperation](#page-173-1) [\[TPS\\_STDT\\_00085\]](#page-34-3) Compatibility of [longName](#page-196-0), [desc](#page-191-2) and [introduction](#page-191-0) of blueprint and

[\[TPS\\_STDT\\_00088\]](#page-15-1) Representation of constraint items in AUTOSAR non template documents [\[TPS\\_STDT\\_00089\]](#page-22-1) Identifying specification items which are constraints in AUTOSAR non tem-

[\[TPS\\_STDT\\_00107\]](#page-105-2) Validation Semantics of global [ConcreteClassTailoring](#page-102-2).[multiplici](#page-102-0)[tyRestriction](#page-102-0) with [validationRoot](#page-103-1)==true [\[TPS\\_STDT\\_00108\]](#page-106-1) Validation Semantics of global [ConcreteClassTailoring](#page-102-2).[multiplici](#page-102-0)[tyRestriction](#page-102-0) with [validationRoot](#page-103-1)==false

[\[TPS\\_STDT\\_00112\]](#page-113-3) Validation Semantics of [ClassTailoring](#page-101-0).[multiplicityRestriction](#page-102-0)

[\[TPS\\_STDT\\_00113\]](#page-107-2) Validation Semantics of [AbstractClassTailoring](#page-100-0).[multiplicityRe-](#page-102-0)

[\[TPS\\_STDT\\_00114\]](#page-109-3) [MultiplicityRestrictionWithSeverity](#page-86-1) in the context of [ClassTai-](#page-101-0)

227 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

in the context of [AggregationTailoring](#page-112-1).[typeTailoring](#page-112-2)

[loring](#page-101-0) vs. [AggregationTailoring](#page-112-1)/[ReferenceTailoring](#page-114-1)

**Id Heading**

none

[\[constr\\_2592\]](#page-32-4) No BlueprintPolicy

**lease R4.3.0**

**Id Heading**

<span id="page-226-1"></span>**E.2.6 Deleted Constraints in 4.2.2**

<span id="page-226-3"></span>**E.3.1 Added Specification Items in 4.3.0**

[BlueprintMapping](#page-173-0)

blueprinted element

plate documents [\[TPS\\_STDT\\_00090\]](#page-50-3) Blueprinting [BswEntryRelationshipSet](#page-50-1) [\[TPS\\_STDT\\_00091\]](#page-50-4) Blueprinting [BswEntryRelationshipSet](#page-50-1) [\[TPS\\_STDT\\_00100\]](#page-72-3) Motivation of Description of Data Exchange Points [\[TPS\\_STDT\\_00101\]](#page-128-2) Compatibility of [ConcreteClassTailoring](#page-102-2)s

[\[TPS\\_STDT\\_00104\]](#page-81-3) Referencing Custom Specification Elements

[\[TPS\\_STDT\\_00109\]](#page-98-2) AUTOSAR Standardized Concrete Meta-Classes [\[TPS\\_STDT\\_00110\]](#page-125-1) Identification of Potential Interoperability Issues

[TPS\_STDT\_00111] AUTOSAR Standardized Constraints

[striction](#page-102-0)

[\[TPS\\_STDT\\_00105\]](#page-88-3) Serialized Profile [\[TPS\\_STDT\\_00106\]](#page-89-1) Effective Profile

[\[TPS\\_STDT\\_00087\]](#page-34-2) Derived objects may have more attributes than the blueprints

[\[TPS\\_STDT\\_00102\]](#page-80-1) Referencing AUTOSAR Specification Elements via shortName [\[TPS\\_STDT\\_00103\]](#page-80-2) Referencing AUTOSAR Specification Elements via alternativeName

[\[TPS\\_STDT\\_00086\]](#page-34-5) Specify a name pattern in blueprints

[\[TPS\\_STDT\\_00115\]](#page-73-1) Analysis of Tool Compatibility

[\[TPS\\_STDT\\_00117\]](#page-74-1) Agreed Profile of Data Exchange Point

[\[TPS\\_STDT\\_00120\]](#page-75-3) Purpose of [DataExchangePoint](#page-77-0)

[\[TPS\\_STDT\\_00124\]](#page-83-3) Purpose of [SpecElementScope](#page-83-1) [\[TPS\\_STDT\\_00125\]](#page-116-3) Trigger for Evaluation of Constraints [\[TPS\\_STDT\\_00126\]](#page-85-2) Definition: Data Format Elements

[\[TPS\\_STDT\\_00130\]](#page-92-1) Navigation strategy for validation

[\[TPS\\_STDT\\_00132\]](#page-117-4) Purpose of [SdgTailoring](#page-117-2)

[\[TPS\\_STDT\\_00131\]](#page-129-0) Compatibility of [AggregationTailoring](#page-112-1)

[\[TPS\\_STDT\\_00133\]](#page-129-1) Compatibility of [ReferenceTailoring](#page-114-1)

[\[TPS\\_STDT\\_00140\]](#page-111-5) Purpose of [AggregationTailoring](#page-112-1)

[\[TPS\\_STDT\\_00144\]](#page-107-3) Purpose of [AttributeTailoring](#page-108-1) [\[TPS\\_STDT\\_00145\]](#page-98-3) Purpose of [ClassTailoring](#page-101-0)

[\[TPS\\_STDT\\_00147\]](#page-115-4) Purpose of [ConstraintTailoring](#page-116-2) [\[TPS\\_STDT\\_00156\]](#page-94-2) Purpose of [SpecificationScope](#page-95-0) [\[TPS\\_STDT\\_00157\]](#page-97-1) Purpose of [DataFormatTailoring](#page-179-2) [\[TPS\\_STDT\\_00159\]](#page-109-6) Semantics of Attribute that is in Scope [\[TPS\\_STDT\\_00160\]](#page-128-1) Compatibility of [DocumentElementScope](#page-96-1)s

[\[TPS\\_STDT\\_00168\]](#page-89-2) Share documentation of Rationale [\[TPS\\_STDT\\_00169\]](#page-115-5) Handling of unresolved references [\[TPS\\_STDT\\_00170\]](#page-89-3) Local documentation of Rationale

[\[TPS\\_STDT\\_00176\]](#page-85-8) Context specific Tailoring [\[TPS\\_STDT\\_00177\]](#page-98-5) Global [ClassTailoring](#page-101-0) [\[TPS\\_STDT\\_00178\]](#page-98-6) Role Specific [ClassTailoring](#page-101-0) [\[TPS\\_STDT\\_00179\]](#page-98-7) Conditional [ClassTailoring](#page-101-0)

[\[TPS\\_STDT\\_00122\]](#page-76-1) Purpose of [Baseline](#page-78-0)

[\[TPS\\_STDT\\_00127\]](#page-91-2) Validation Environment

[\[TPS\\_STDT\\_00118\]](#page-75-4) Compliance with Profile of Data Exchange Point

[mentElementScope](#page-96-1)

[\[TPS\\_STDT\\_00128\]](#page-127-3) Compatibility of [SpecificationDocumentScope](#page-96-2)s

[\[TPS\\_STDT\\_00134\]](#page-129-2) Compatibility of [PrimitiveAttributeTailoring](#page-110-0) [\[TPS\\_STDT\\_00135\]](#page-128-3) Compatibility of [ClassContentConditional](#page-102-3) [\[TPS\\_STDT\\_00136\]](#page-128-4) Compatibility of [AttributeTailoring](#page-108-1) [\[TPS\\_STDT\\_00138\]](#page-113-4) Purpose of [ReferenceTailoring](#page-114-1)

[\[TPS\\_STDT\\_00139\]](#page-113-5) AUTOSAR Standardized References of Meta-Class

[\[TPS\\_STDT\\_00141\]](#page-111-6) AUTOSAR Standardized Aggregations of Meta-Class [\[TPS\\_STDT\\_00142\]](#page-109-4) Purpose of [PrimitiveAttributeTailoring](#page-110-0)

[\[TPS\\_STDT\\_00146\]](#page-98-4) AUTOSAR Standardized Abstract Meta-Classes

[\[TPS\\_STDT\\_00163\]](#page-105-3) Validation Semantics of [ConcreteClassTailoring](#page-102-2)

[\[TPS\\_STDT\\_00174\]](#page-85-3) Purpose of [MultiplicityRestrictionWithSeverity](#page-86-1) [\[TPS\\_STDT\\_00175\]](#page-85-7) Purpose of [VariationRestrictionWithSeverity](#page-87-0)

228 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00164\]](#page-116-4) Semantics of a Constraint that is out of Scope [\[TPS\\_STDT\\_00165\]](#page-116-5) Semantics of Constraint that is in Scope [\[TPS\\_STDT\\_00167\]](#page-118-4) Semantics of SdgTailoring that is in scope

[\[TPS\\_STDT\\_00172\]](#page-85-6) Purpose of [RestrictionWithSeverity](#page-85-0) [\[TPS\\_STDT\\_00173\]](#page-85-5) Purpose of [ValueRestrictionWithSeverity](#page-86-0)

[\[TPS\\_STDT\\_00143\]](#page-109-5) AUTOSAR Standardized Primitive Attributes of Meta-Class

[\[TPS\\_STDT\\_00129\]](#page-91-1) Semantics of [DataFormatElementScope](#page-90-1) with [inScope](#page-83-2)==true

[\[TPS\\_STDT\\_00121\]](#page-76-0) High-level Overview Description of [DataExchangePoint](#page-77-0)

[\[TPS\\_STDT\\_00116\]](#page-73-2) Limitation of Analysis of Profile of Data Exchange Points

[\[TPS\\_STDT\\_00119\]](#page-115-3) Validation Semantics of [ClassTailoring](#page-101-0).[multiplicityRestriction](#page-102-0)

[\[TPS\\_STDT\\_00123\]](#page-95-2) Guidance on how to specify [SpecificationDocumentScope](#page-96-2) and [Docu-](#page-96-1)

in the context of [ReferenceTailoring](#page-114-1).[typeTailoring](#page-114-2)

[\[TPS\\_STDT\\_00180\]](#page-98-8) Invariant Content Model [\[TPS\\_STDT\\_00181\]](#page-99-0) Conditional Content Model

[\[TPS\\_STDT\\_00183\]](#page-127-2) Compatibility of [Baseline](#page-78-0)s

[\[TPS\\_STDT\\_00182\]](#page-105-4) Validation Semantics of [AbstractClassTailoring](#page-100-0)

[\[TPS\\_STDT\\_00191\]](#page-119-5) Purpose of Baseline Profile of Data Exchange Point

[\[TPS\\_STDT\\_00201\]](#page-130-1) Compatibility of [VariationRestrictionWithSeverity](#page-87-0).[variation](#page-88-2) [\[TPS\\_STDT\\_00202\]](#page-130-3) Compatibility of [VariationRestrictionWithSeverity](#page-87-0).[validBind-](#page-87-3)

[\[TPS\\_STDT\\_00206\]](#page-131-1) Compatibility of [UnresolvedReferenceRestrictionWithSeverity](#page-221-1) [\[TPS\\_STDT\\_00207\]](#page-124-1) Default [ReferenceTailoring](#page-114-1).[unresolvedReferenceRestriction](#page-114-3)

**Table E.7: Added Traceables in 4.3.0**

[\[TPS\\_STDT\\_00042\]](#page-20-0) namePattern for [shortName](#page-201-0)s of [TraceableText](#page-221-0) in Standardization Docu-

**Table E.8: Changed Traceables in 4.3.0**

229 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00203\]](#page-124-2) Default [PrimitiveAttributeTailoring](#page-110-0).[valueRestriction](#page-110-1) [\[TPS\\_STDT\\_00204\]](#page-124-0) Default [PrimitiveAttributeTailoring](#page-110-0).[defaultValueHandling](#page-110-2)

[\[TPS\\_STDT\\_00210\]](#page-130-0) Compatibility of [MultiplicityRestrictionWithSeverity](#page-86-1)

[\[TPS\\_STDT\\_00193\]](#page-120-5) Default Scope of AUTOSAR Specification Elements

[\[TPS\\_STDT\\_00186\]](#page-85-4) Scope and Restrictions of Data Format Elements

[\[TPS\\_STDT\\_00188\]](#page-94-3) Purpose of [SpecificationDocumentScope](#page-96-2) [\[TPS\\_STDT\\_00190\]](#page-120-2) Default Scope of concrete Meta Classes

[\[TPS\\_STDT\\_00192\]](#page-120-4) Default Scope of AUTOSAR Specifications

[\[TPS\\_STDT\\_00196\]](#page-120-3) Default Validation Root of concrete Meta Classes [\[TPS\\_STDT\\_00197\]](#page-121-0) Default [multiplicityRestriction](#page-102-0) of Meta Classes [\[TPS\\_STDT\\_00198\]](#page-122-0) Default [multiplicityRestriction](#page-108-2) of Meta Attributes [\[TPS\\_STDT\\_00199\]](#page-123-0) Default [variationRestriction](#page-108-3) of Meta Attributes [\[TPS\\_STDT\\_00200\]](#page-121-1) Default [variationRestriction](#page-102-1) of Meta Classes

[\[TPS\\_STDT\\_00205\]](#page-130-2) Compatibility of [ValueRestrictionWithSeverity](#page-86-0)

[\[TPS\\_STDT\\_00029\]](#page-18-1) Representation of test items in AUTOSAR documents

[\[TPS\\_STDT\\_00078\]](#page-16-1) Representation of requirements in AUTOSAR documents [\[TPS\\_STDT\\_00080\]](#page-14-1) Representation of specification items in AUTOSAR documents [\[TPS\\_STDT\\_00081\]](#page-14-2) Representation of constraint items in AUTOSAR template documents

[\[TPS\\_STDT\\_00208\]](#page-129-4) Compatibility of [ConstraintTailoring](#page-116-2)s

[\[TPS\\_STDT\\_00187\]](#page-95-3) Purpose of [DocumentElementScope](#page-96-1)

[\[TPS\\_STDT\\_00195\]](#page-121-2) Default Scope of Meta Attributes

[ingTime](#page-87-3)

[\[TPS\\_STDT\\_00209\]](#page-129-3) Compatibility of [SdgTailoring](#page-117-2)s

<span id="page-228-0"></span>**E.3.2 Changed Specification Items in 4.3.0**

[\[TPS\\_STDT\\_00003\]](#page-41-4) Applying [namePattern](#page-42-0) [\[TPS\\_STDT\\_00005\]](#page-34-7) Compliance with Blueprints

[\[TPS\\_STDT\\_00069\]](#page-70-3) Attributes of Keyword [\[TPS\\_STDT\\_00077\]](#page-55-13) Blueprinting [KeywordSet](#page-193-4)

ments [\[TPS\\_STDT\\_00044\]](#page-39-1) Transferring [VariationPoint](#page-38-0)

[\[TPS\\_STDT\\_00055\]](#page-42-4) General Syntax for Name Patterns

[\[TPS\\_STDT\\_00050\]](#page-24-1) namePattern for AUTOSAR delivered Files

**Id Heading**

<span id="page-229-0"></span>**E.3.3 Deleted Specification Items in 4.3.0**

[\[constr\\_2597\]](#page-68-3) [ClientServerOperationBlueprintMapping](#page-67-0) constrains number of arguments [\[constr\\_2598\]](#page-68-4) [ClientServerOperationBlueprintMapping](#page-67-0) constrains the types of argu-

[\[constr\\_2608\]](#page-81-4) Custom extensions shall be part of the [Documentation](#page-180-1) that is referenced by the

[\[constr\\_2611\]](#page-81-6) Referenced AUTOSAR Specification Elements shall be part of the AUTOSAR Spec-

[\[constr\\_2612\]](#page-104-2) [shortName](#page-201-0) of [ConcreteClassTailoring](#page-102-2) shall match the name of an AUTOSAR

[\[constr\\_2613\]](#page-104-3) [shortName](#page-201-0) of [AbstractClassTailoring](#page-100-0) shall match the name of an AUTOSAR

[\[constr\\_2614\]](#page-104-4) [PrimitiveAttributeCondition](#page-103-0).[attribute](#page-103-5) shall reference invariant owned

[\[constr\\_2615\]](#page-104-5) [AggregationCondition](#page-101-3).[aggregation](#page-101-4) shall reference invariant owned [Aggre-](#page-112-1)

[\[constr\\_2616\]](#page-105-5) [ReferenceCondition](#page-103-4).[reference](#page-103-6) shall reference invariant owned [Referenc-](#page-114-1)

[\[constr\\_2617\]](#page-105-6) [ClassTailoring](#page-101-0).[variationRestriction](#page-102-1) only applicable for «atpVariation»

[\[constr\\_2620\]](#page-111-7) [shortName](#page-201-0) of [PrimitiveAttributeTailoring](#page-110-0) shall be a primitive attribute in

[\[constr\\_2621\]](#page-112-3) The [shortName](#page-201-0) of [AggregationTailoring](#page-112-1) shall match the name of an

[\[constr\\_2622\]](#page-114-4) The [shortName](#page-201-0) of [ReferenceTailoring](#page-114-1) shall match the name of an AUTOSAR

[\[constr\\_2623\]](#page-118-5) Referenced [SdgClass](#page-206-2) shall be part of a [SdgDef](#page-206-1) that is referenced by the [Base-](#page-78-0)

[\[constr\\_2624\]](#page-109-7) [AttributeTailoring](#page-108-1).[variationRestriction](#page-108-3) only applicable for «atpVaria-

**Table E.9: Added Constraints in 4.3.0**

**Table E.10: Changed Constraints in 4.3.0**

230 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[\[constr\\_2618\]](#page-108-4) ShortName of AttributeTailoring shall match owned or inherited attributes

AUTOSAR specified aggregation of the meta-class

<span id="page-229-1"></span>**E.3.4 Added Constraints in 4.3.0**

ments

[Baseline](#page-78-0)

[\[constr\\_2609\]](#page-77-5) Single revision per AUTOSAR standard

ification Baseline

[\[constr\\_2610\]](#page-81-5) No alternativeName if matching via shortName

specified concrete meta-class

specified abstract meta-class

[gationTailoring](#page-112-1), only

the referenced Baseline

[eTailoring](#page-114-1), only

classes

[line](#page-78-0)

<span id="page-229-2"></span>**E.3.5 Changed Constraints in 4.3.0**

**Id Heading**

tion» attributes

[\[constr\\_2546\]](#page-36-1) References in derived model elements

[PrimitiveAttributeTailoring](#page-110-0), only

[\[constr\\_2619\]](#page-108-5) No [AttributeTailoring](#page-108-1) for Derived or Abstract Attributes

specified reference of the meta-class

[\[constr\\_2553\]](#page-34-4) [shortName](#page-201-0) shall follow the pattern defined in the Blueprint

[\[constr\\_2603\]](#page-17-1) Use of "applies to" in context of the specification level [\[constr\\_2604\]](#page-17-2) Allowed uptraces in context of "applies to" values

**Id Heading**

<span id="page-230-0"></span>**E.3.6 Deleted Constraints in 4.3.0**

element

[constr\_2543] Specify a name pattern in blueprints

<span id="page-230-2"></span>**E.4.1 Added Specification Items in 4.3.1**

<span id="page-230-3"></span>**E.4.2 Changed Specification Items in 4.3.1**

<span id="page-230-4"></span>**E.4.3 Deleted Specification Items in 4.3.1**

<span id="page-230-5"></span>**E.4.4 Added Constraints in 4.3.1**

<span id="page-230-6"></span>**E.4.5 Changed Constraints in 4.3.1**

<span id="page-230-7"></span>**E.4.6 Deleted Constraints in 4.3.1**

[constr\_2555] Derived objects may have more attributes than the blueprints

[constr\_2542] Compatibility of longName, [desc](#page-191-2) and [introduction](#page-191-0) of blueprint and blueprinted

**Table E.11: Deleted Constraints in 4.3.0**

<span id="page-230-1"></span>**E.4 Change History of this document according to AUTOSAR Re-**

231 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

**Id Heading**

**lease R4.3.1**

none

none

none

none

none

<span id="page-231-0"></span>**E.5 Change History of this document according to AUTOSAR Re-**

[\[TPS\\_STDT\\_00211\]](#page-76-2) Specification of the AUTOSAR Standards that are part of the [Baseline](#page-78-0)

**Table E.12: Added Specification Items in 4.4.0**

**Table E.13: Changed Specification Items in 4.4.0**

**Table E.14: Added Constraints in 4.4.0**

232 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[\[TPS\\_STDT\\_00092\]](#page-46-0) Return values of the [BlueprintFormula](#page-162-4).ecuc query

**lease R4.4.0**

**Number Heading**

**Number Heading**

none

<span id="page-231-1"></span>**E.5.1 Added Specification Items in 4.4.0**

<span id="page-231-2"></span>**E.5.2 Changed Specification Items in 4.4.0**

[\[TPS\\_STDT\\_00006\]](#page-45-2) Applying Expression Pattern

[\[TPS\\_STDT\\_00045\]](#page-39-2) Transferring Objects in General

<span id="page-231-3"></span>**E.5.3 Deleted Specification Items in 4.4.0**

[\[constr\\_2625\]](#page-13-2) Allowed uptraces wrt. life cycles

<span id="page-231-4"></span>**E.5.4 Added Constraints in 4.4.0**

**Number Heading**

[\[TPS\\_STDT\\_00021\]](#page-46-1) Specialization of [BlueprintFormula](#page-162-4)

[\[TPS\\_STDT\\_00047\]](#page-36-3) Ignore Blueprint Attributes in Non Blueprints

[\[TPS\\_STDT\\_00086\]](#page-34-5) Specify a name pattern or a blueprint value in blueprints

<span id="page-232-0"></span>**E.5.5 Changed Constraints in 4.4.0**

<span id="page-232-1"></span>**E.5.6 Deleted Constraints in 4.4.0**

**lease R19-11**

**Number Heading**

<span id="page-232-3"></span>**E.6.1 Added Specification Items in 19-11**

<span id="page-232-4"></span>**E.6.2 Changed Specification Items in 19-11**

[\[TPS\\_STDT\\_00006\]](#page-45-2) Applying Expression Pattern

[\[TPS\\_STDT\\_00030\]](#page-38-6) Blueprint of [VariationPoint](#page-38-0) [\[TPS\\_STDT\\_00044\]](#page-39-1) Transferring [VariationPoint](#page-38-0) [\[TPS\\_STDT\\_00046\]](#page-39-0) Configuration dependent properties

<span id="page-232-5"></span>**E.6.3 Deleted Specification Items in 19-11**

[\[TPS\\_STDT\\_00021\]](#page-46-1) Specialization of [BlueprintFormula](#page-162-4) [\[TPS\\_STDT\\_00028\]](#page-37-0) Resolving [VariationPoint](#page-38-0) in Blueprints

[\[TPS\\_STDT\\_00048\]](#page-36-0) Express Decisions when Deriving Objects

[\[constr\\_2553\]](#page-34-4) [shortName](#page-201-0) shall follow the pattern defined in the Blueprint

**Table E.15: Changed Constraints in 4.4.0**

<span id="page-232-2"></span>**E.6 Change History of this document according to AUTOSAR Re-**

**Table E.16: Changed Specification Items in 19-11**

233 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[\[constr\\_2554\]](#page-34-1) Derived objects shall match the blueprints [\[constr\\_2569\]](#page-39-3) Purely Blueprint Motivated [VariationPoint](#page-38-0)s

**Number Heading**

none

none

<span id="page-233-0"></span>**E.6.4 Added Constraints in 19-11**

<span id="page-233-1"></span>**E.6.5 Changed Constraints in 19-11**

<span id="page-233-2"></span>**E.6.6 Deleted Constraints in 19-11**

<span id="page-233-4"></span>**E.7.1 Added Specification Items in R20-11**

<span id="page-233-5"></span>**E.7.2 Changed Specification Items in R20-11**

<span id="page-233-6"></span>**E.7.3 Deleted Specification Items in R20-11**

<span id="page-233-7"></span>**E.7.4 Added Constraints in R20-11**

**lease R20-11**

[\[constr\\_2556\]](#page-39-4) No Blueprint Motivated [VariationPoint](#page-38-0)s in AUTOSAR Descriptions

**Table E.17: Changed Constraints in 19-11**

<span id="page-233-3"></span>**E.7 Change History of this document according to AUTOSAR Re-**

234 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[\[constr\\_2569\]](#page-39-3) Purely Blueprint Motivated [VariationPoint](#page-38-0)s

**Number Heading**

none

none

none

none

none

<span id="page-234-0"></span>**E.7.5 Changed Constraints in R20-11**

**Table E.18: Changed Constraints in R20-11**

<span id="page-234-2"></span>**E.8 Change History of this document according to AUTOSAR Re-**

[\[TPS\\_STDT\\_00064\]](#page-27-5) Applied Life Cycle Information Sets on AUTOSAR provided Models (M1) [\[TPS\\_STDT\\_00081\]](#page-14-2) Representation of constraint items in AUTOSAR template documents

> Validation Semantics of global [ConcreteClassTailoring](#page-102-2)[.](#page-102-0) [multiplicityRestriction](#page-102-0) with [validationRoot](#page-103-1)==true

**Table E.19: Changed Specification Items in R21-11**

235 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[\[constr\\_2540\]](#page-19-5) Tagged text category

<span id="page-234-1"></span>**E.7.6 Deleted Constraints in R20-11**

<span id="page-234-3"></span>**E.8.1 Added Specification Items in R21-11**

<span id="page-234-4"></span>**E.8.2 Changed Specification Items in R21-11**

[\[TPS\\_STDT\\_00014\]](#page-49-2) Blueprinting [BswModuleEntry](#page-170-0)

[\[TPS\\_STDT\\_00115\]](#page-73-1) Analysis of Tool Compatibility

<span id="page-234-5"></span>**E.8.3 Deleted Specification Items in R21-11**

[\[TPS\\_STDT\\_00157\]](#page-97-1) Purpose of [DataFormatTailoring](#page-179-2)

[\[TPS\\_STDT\\_00027\]](#page-48-6) Blueprinting [BswModuleDescription](#page-167-0)

[\[TPS\\_STDT\\_00090\]](#page-50-3) Blueprinting [BswEntryRelationshipSet](#page-50-1) [\[TPS\\_STDT\\_00091\]](#page-50-4) Blueprinting [BswEntryRelationshipSet](#page-50-1)

[\[TPS\\_STDT\\_00092\]](#page-46-0) Return values of the [BlueprintFormula](#page-162-4).ecuc query

**lease R21-11**

**Number Heading**

[\[TPS\\_STDT\\_00107\]](#page-105-2)

none

**Number Heading**

none

<span id="page-235-0"></span>**E.8.4 Added Constraints in R21-11**

<span id="page-235-1"></span>**E.8.5 Changed Constraints in R21-11**

<span id="page-235-2"></span>**E.8.6 Deleted Constraints in R21-11**

<span id="page-235-4"></span>**E.9.1 Added Specification Items in R22-11**

<span id="page-235-5"></span>**E.9.2 Changed Specification Items in R22-11**

<span id="page-235-6"></span>**E.9.3 Deleted Specification Items in R22-11**

Documents [\[TPS\\_STDT\\_00050\]](#page-24-1) namePattern for AUTOSAR delivered Files

[\[TPS\\_STDT\\_00078\]](#page-16-1) Representation of requirements in AUTOSAR documents

**lease R22-11**

**Number Heading**

**Number Heading**

[\[TPS\\_STDT\\_00042\]](#page-20-0)

none

[\[TPS\\_STDT\\_00094\]](#page-17-0) Sentence pattern

<span id="page-235-3"></span>**E.9 Change History of this document according to AUTOSAR Re-**

[\[TPS\\_STDT\\_00093\]](#page-15-0) Representation of advisory items in AUTOSAR template documents

**Table E.20: Added Specification Items in R22-11**

**Table E.21: Changed Specification Items in R22-11**

236 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

namePattern for [shortName](#page-201-0)s of [TraceableText](#page-221-0) in Standardization

none

none

<span id="page-236-0"></span>**E.9.4 Added Constraints in R22-11**

<span id="page-236-1"></span>**E.9.5 Changed Constraints in R22-11**

<span id="page-236-2"></span>**E.9.6 Deleted Constraints in R22-11**

**lease R23-11**

**Number Heading**

**Number Heading**

[\[TPS\\_STDT\\_00042\]](#page-20-0)

[\[TPS\\_STDT\\_00089\]](#page-22-1)

[\[TPS\\_STDT\\_00198\]](#page-122-0)

[\[TPS\\_STDT\\_00203\]](#page-124-2)

<span id="page-236-4"></span>**E.10.1 Added Specification Items in R23-11**

[\[TPS\\_STDT\\_00095\]](#page-26-1) Semantics of an [ImpositionTime](#page-193-0) [\[TPS\\_STDT\\_00096\]](#page-26-3) Application of an [ImpositionTime](#page-193-0)

<span id="page-236-5"></span>**E.10.2 Changed Specification Items in R23-11**

[\[TPS\\_STDT\\_00021\]](#page-46-1) Specialization of [BlueprintFormula](#page-162-4)

Documents

[\[TPS\\_STDT\\_00097\]](#page-26-4) Semantics of an unspecified [ImpositionTime](#page-193-0)

<span id="page-236-3"></span>**E.10 Change History of this document according to AUTOSAR Re-**

**Table E.22: Added Specification Items in R23-11**

[\[TPS\\_STDT\\_00081\]](#page-14-2) Representation of constraint items in AUTOSAR template documents

**Table E.23: Changed Specification Items in R23-11**

237 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

ASWS/SWS/PRS documents [\[TPS\\_STDT\\_00092\]](#page-46-0) Return values of the [BlueprintFormula](#page-162-4).[ecuc](#page-162-5) query

explicitly specified)

not explicitly specified)

namePattern for [shortName](#page-201-0)s of [TraceableText](#page-221-0) in Standardization

Default [multiplicityRestriction](#page-108-2) of Meta-Attributes (when not

Default [PrimitiveAttributeTailoring](#page-110-0).[valueRestriction](#page-110-1) (when

Identifying specification items which are constraints in AUTOSAR

none

none

<span id="page-237-0"></span>**E.10.3 Deleted Specification Items in R23-11**

[TPS\_STDT\_00111] AUTOSAR Standardized Constraints

**Table E.24: Deleted Specification Items in R23-11**

**Table E.25: Changed Constraints in R23-11**

**Table E.26: Deleted Constraints in R23-11**

238 of 238 Document ID 535: AUTOSAR\_FO\_TPS\_StandardizationTemplate

[constr\_2564] [VariationPoint](#page-38-0) in Blueprints of PackageableElement

**Number Heading**

none

<span id="page-237-1"></span>**E.10.4 Added Constraints in R23-11**

<span id="page-237-2"></span>**E.10.5 Changed Constraints in R23-11**

<span id="page-237-3"></span>**E.10.6 Deleted Constraints in R23-11**

[\[constr\\_2540\]](#page-19-5) Tagged text category

**Number Heading**

**Number Heading**