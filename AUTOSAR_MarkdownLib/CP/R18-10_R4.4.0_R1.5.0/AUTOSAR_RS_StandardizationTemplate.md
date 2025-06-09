**Document Title** Requirements on Standardization Template

**Document Change History**

• editorial changes

• editorial changes

• restructure chapters • editorial changes

• editorial changes

• editorial changes

• editorial changes

• editorial changes

traceability

traceability

Administration Initial Release

— AUTOSAR CONFIDENTIAL —

• improvement of document

• improvement of document

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

artefacts

• Profiles for Data Exchange Points

• extend traceability to new document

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

AUTOSAR Release Management

Administration

**Document Identification No** 536

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

1 of 55

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 55

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 55

writing from the publisher.

[1 Introduction](#page-8-0) 9

[2 Use Cases](#page-14-0) 15

[\[UC\\_STDT\\_00007\] Support Verification if an implementation adheres to de-](#page-15-4)

[\[UC\\_STDT\\_00010\] Perform Standardization on Levels beyond the AUTOSAR](#page-16-2)

[\[UC\\_STDT\\_00011\] Derive Objects from Blueprints by manually changing](#page-16-3)

[\[UC\\_STDT\\_00012\] Derive Objects from Blueprints in a completely standard-](#page-16-4)

[\[UC\\_STDT\\_00014\] Generate BSW "Standard AUTOSAR Interface" descrip-](#page-17-0)

[fined Standard](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[Scope](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[properties](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[ized Way](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[tion from model](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[\[UC\\_STDT\\_00013\] Integrate compile test](#page-16-5) . . . . . . . . . . . . . . . . . . . . 17

[\[UC\\_STDT\\_00015\] Handle General Specification Items](#page-17-1) . . . . . . . . . . . . 18 [\[UC\\_STDT\\_00016\] Manage requirements in AUTOSAR](#page-17-2) . . . . . . . . . . . . 18 [\[UC\\_STDT\\_00017\] Manage specification items in AUTOSAR](#page-17-3) . . . . . . . . . 18 [\[UC\\_STDT\\_00018\] Manage constraint items in AUTOSAR](#page-17-4) . . . . . . . . . . 18 [\[UC\\_STDT\\_00019\] Manage test items in AUTOSAR](#page-17-5) . . . . . . . . . . . . . . 18

[3 Requirements](#page-18-0) 19

[3.1 Blueprints](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [\[RS\\_STDT\\_00001\] Shall support and explain Blueprints in general](#page-18-2) . . . 19 [\[RS\\_STDT\\_00002\] Formalized description of BSW SWS](#page-18-3) . . . . . . . . 19 [\[RS\\_STDT\\_00003\] Shall allow to represent port blueprints](#page-19-0) . . . . . . . . 20 [\[RS\\_STDT\\_00004\] Shall allow to represent](#page-19-1) shortName patterns . . . . 20 [\[RS\\_STDT\\_00010\] Shall refer to ECUC parameter definition](#page-20-0) . . . . . . 21 [\[RS\\_STDT\\_00011\] Shall be able to standardize components](#page-20-1) . . . . . . 21 [\[RS\\_STDT\\_00012\] Shall be able to standardize architecture](#page-20-2) . . . . . . . 21

[\[RS\\_STDT\\_00013\] Shall be able to express parts of reference paths](#page-21-0)

— AUTOSAR CONFIDENTIAL —

[\[RS\\_STDT\\_00014\] Shall be able to express levels of obligation](#page-21-1) . . . . . 22

[resp. package hierarchies](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

[\[UC\\_STDT\\_00008\] Support reusable Documentation](#page-16-0) . . . . . . . . . . . . . 17 [\[UC\\_STDT\\_00009\] Define name conventions](#page-16-1) . . . . . . . . . . . . . . . . . . 17

[\[UC\\_STDT\\_00001\] Support Application Interfaces](#page-14-1) . . . . . . . . . . . . . . . 15 [\[UC\\_STDT\\_00002\] Express Parts of SWS](#page-14-2) . . . . . . . . . . . . . . . . . . . . 15 [\[UC\\_STDT\\_00003\] Standardize ECUCParamdefs](#page-15-0) . . . . . . . . . . . . . . . 16 [\[UC\\_STDT\\_00004\] Express predefined Paths](#page-15-1) . . . . . . . . . . . . . . . . . . 16 [\[UC\\_STDT\\_00005\] Express PlatformTypes](#page-15-2) . . . . . . . . . . . . . . . . . . . 16 [\[UC\\_STDT\\_00006\] Express Examples of applied Standards](#page-15-3) . . . . . . . . . 16

[1.1 Document Conventions](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.2 Guidelines](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.3 Use Case Tracing](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.4 Requirements Tracing](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Table of Contents**

4 of 55

[\[RS\\_STDT\\_00015\] Shall support different Approaches to derive from](#page-21-2)

[\[RS\\_STDT\\_00017\] Shall cover the compatibility of blueprints and de-](#page-22-0)

[\[RS\\_STDT\\_00018\] Shall allow to describe the dependencies of APIs](#page-22-1)

[\[RS\\_STDT\\_00021\] Shall support multiple instantiation for an example](#page-23-2)

[\[RS\\_STDT\\_00022\] Means of exchange format between stakeholders for](#page-24-0)

[\[RS\\_STDT\\_00033\] Shall be able to provide Blueprints for Build Action](#page-26-2)

[\[RS\\_STDT\\_00034\] Blueprinting of Implicit Communication Behavior](#page-27-0) . . 28 [\[RS\\_STDT\\_00035\] Shall support blueprinting of keywords](#page-27-1) . . . . . . . . 28 [\[RS\\_STDT\\_00040\] Multiplicity of elements in derived objects](#page-27-2) . . . . . . 28 [3.2 Keywords](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [\[RS\\_STDT\\_00005\] Shall support keywords and keyword abbreviations](#page-28-1) . 29 [3.3 AUTOSAR Integration and Lifecycle](#page-28-2) . . . . . . . . . . . . . . . . . . . 29 [\[RS\\_STDT\\_00006\] Shall be implemented without compatibility problems](#page-28-3)

[\[RS\\_STDT\\_00007\] Shall be based on the AUTOSAR XML schema](#page-29-0) . . . 30

[\[RS\\_STDT\\_00125\] Support of AUTOSAR Specific Modeling Patterns](#page-29-2) . 30 [3.4 Traceability](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [\[RS\\_STDT\\_00008\] Shall provide means to support analyzing the con-](#page-30-1)

[\[RS\\_STDT\\_00016\] Shall be able to express information about the state](#page-29-1)

[3.5 Documentation of Specification Elements](#page-30-2) . . . . . . . . . . . . . . . . 31 [\[RS\\_STDT\\_00009\] Shall be able to represent requirements stated in SWS](#page-30-3) 31

[\[RS\\_STDT\\_00024\] Shall be able to standardize Unique Names and Dis-](#page-31-0)

[\[RS\\_STDT\\_00028\] Shall allow to generate BSW "Standard AUTOSAR](#page-32-0)

[\[RS\\_STDT\\_00036\] StandardizationTemplate shall specify the represen-](#page-32-2)

— AUTOSAR CONFIDENTIAL —

5 of 55

[\[RS\\_STDT\\_00025\] Shall be able to standardize life cycle states](#page-31-1) . . . . . 32

[\[RS\\_STDT\\_00031\] Shall support general specification items](#page-32-1) . . . . . . 33

[\[RS\\_STDT\\_00019\] Shall define the mandatory semantics for a Blueprint](#page-23-0) 24 [\[RS\\_STDT\\_00020\] Shall support variants of a VariableDataprototype](#page-23-1) . 24

[\[RS\\_STDT\\_00023\] Shall be able to standardize Alias Names](#page-24-1) . . . . . . 25 [\[RS\\_STDT\\_00026\] Shall allow to represent port interface blueprints](#page-24-2) . . 25 [\[RS\\_STDT\\_00027\] Shall allow to evaluate the integrity of Blueprints](#page-25-0) . . 26 [\[RS\\_STDT\\_00029\] Shall be able to represent further Blueprints](#page-25-1) . . . . . 26 [\[RS\\_STDT\\_00030\] Shall allow to standardize package structures](#page-26-0) . . . . 27 [\[RS\\_STDT\\_00032\] Shall be able to provide Blueprints for Roles and Rights](#page-26-1) 27

[Blueprints](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[rived objects](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[\(e.g. invocation and callback/polling interfaces\)](#page-22-1) . . . . . . . 23

[SWC with PortBlueprint](#page-23-2) . . . . . . . . . . . . . . . . . . . . . 24

[blueprints](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[Manifest](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[to existing template](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . 29

[of model elements](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30

[formity of implementations with the AUTOSAR standards](#page-30-1) . . 31

[play Names](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[Interface" description from model](#page-32-0) . . . . . . . . . . . . . . . . 33

[tation of requirements in AUTOSAR documents](#page-32-2) . . . . . . . 33

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

[\[RS\\_STDT\\_00037\] StandardizationTemplate shall specify the represen-](#page-33-0)

[\[RS\\_STDT\\_00038\] StandardizationTemplate shall specify the represen-](#page-33-1)

[\[RS\\_STDT\\_00039\] StandardizationTemplate shall specify the represen-](#page-33-2)

[\[RS\\_STDT\\_00042\] Shall provide the ability to define naming conven-](#page-34-1)

[3.6 Profiles for Data Exchange Points](#page-35-0) . . . . . . . . . . . . . . . . . . . . . 36 [\[RS\\_STDT\\_00101\] Description of Data Exchange Point Shall Provide a](#page-35-1)

[\[RS\\_STDT\\_00102\] Description of Data Exchange Point Shall Describe](#page-35-2)

[\[RS\\_STDT\\_00103\] Description of Data Exchange Point Shall Describe](#page-35-3)

[\[RS\\_STDT\\_00104\] Description of Data Exchange Point Shall Describe](#page-36-0)

[\[RS\\_STDT\\_00105\] Description of Data Exchange Point Shall Describe](#page-36-1)

[\[RS\\_STDT\\_00106\] Description of Data Exchange Point Shall Describe](#page-36-2)

[\[RS\\_STDT\\_00107\] Description of Data Exchange Point Shall Describe](#page-37-0)

[\[RS\\_STDT\\_00108\] Description of Data Exchange Point Shall Describe](#page-38-0)

[\[RS\\_STDT\\_00109\] Description of Data Exchange Point Shall Describe](#page-38-1)

[\[RS\\_STDT\\_00110\] Description of Data Exchange Point Shall Describe](#page-38-2)

[\[RS\\_STDT\\_00111\] Description of Data Exchange Point Shall Describe](#page-39-0)

[\[RS\\_STDT\\_00113\] Description of Data Exchange Point Shall Describe](#page-39-1)

[\[RS\\_STDT\\_00114\] Description of Data Exchange Point Shall Support](#page-40-0)

[\[RS\\_STDT\\_00115\] Description of Data Exchange Point Shall Describe](#page-40-1)

[\[RS\\_STDT\\_00116\] Description of Data Exchange Point Shall Describe](#page-40-2)

[\[RS\\_STDT\\_00117\] AUTOSAR Shall Provide Guidelines for Comparison](#page-41-0)

[\[RS\\_STDT\\_00118\] AUTOSAR Shall Provide Guidelines for Compatibil-](#page-41-1)

— AUTOSAR CONFIDENTIAL —

6 of 55

[\[RS\\_STDT\\_00041\] Formalized description of BSW Abstract SWS](#page-34-0) . . . 35

[tation of specification items in AUTOSAR documents](#page-33-0) . . . . 34

[tation of constraint items in AUTOSAR documents](#page-33-1) . . . . . . 34

[tation of test items in AUTOSAR documents](#page-33-2) . . . . . . . . . 34

[tions for public symbols](#page-34-1) . . . . . . . . . . . . . . . . . . . . . 35

[Human Readable High-Level Overview](#page-35-1) . . . . . . . . . . . . 36

[Work Product in Methodology](#page-35-2) . . . . . . . . . . . . . . . . . 36

[Intended Use](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[Tool and Organization](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37

[AUTOSAR Revision](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37

[Relevant or Excluded Subset of the AUTOSAR Meta-Model](#page-36-2) . 37

[Relevant or Excluded Subset of Model](#page-37-0) . . . . . . . . . . . . . 38

[Relevant Constraints](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39

[Relevant Spec Items](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . 39

[Model Completeness](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . 39

[Applicability of Default Values](#page-39-0) . . . . . . . . . . . . . . . . . 40

[Limitation of Values of Primitive Attributes](#page-39-1) . . . . . . . . . . . 40

[Profile](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[Rationales of Decisions](#page-40-1) . . . . . . . . . . . . . . . . . . . . . 41

[Usage of AUTOSAR Extension Mechanisms](#page-40-2) . . . . . . . . . 41

[of Profiles for Data Exchange Points](#page-41-0) . . . . . . . . . . . . . . 42

[ity of Profiles for Data Exchange Points](#page-41-1) . . . . . . . . . . . . 42

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

[Severity Levels for Compliance with Individual Rules of the](#page-40-0)

[\[RS\\_STDT\\_00120\] AUTOSAR Shall Provide Support for Handling of In-](#page-42-0)

[\[RS\\_STDT\\_00121\] AUTOSAR Shall Provide Guidance for Checking](#page-42-1)

[\[RS\\_STDT\\_00119\] AUTOSAR Shall provide Rules for Composition of](#page-43-0)

[\[RS\\_STDT\\_00122\] AUTOSAR Shall Provide Guidance for Identification](#page-43-1)

[\[RS\\_STDT\\_00123\] AUTOSAR Shall Provide Guidance for Consistency](#page-43-2)

[A.1 Change History R4.0.3](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [A.1.1 Added Use Cases](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . 46 [A.1.2 Added Requirements](#page-45-3) . . . . . . . . . . . . . . . . . . . . . . 46 [A.2 Change History R4.1.1](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [A.2.1 Added Use Cases](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . 47 [A.2.2 Added Requirements](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . 47 [A.3 Change History R4.1.2](#page-46-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [A.3.1 Added Use Cases](#page-46-4) . . . . . . . . . . . . . . . . . . . . . . . . 47 [A.3.2 Added Requirements](#page-46-5) . . . . . . . . . . . . . . . . . . . . . . 47 [A.4 Change History R4.1.3](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [A.4.1 Added Use Cases](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . 48 [A.4.2 Added Requirements](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . 48 [A.5 Change History R4.2.1](#page-47-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [A.5.1 Added Traceables in 4.2.1](#page-47-4) . . . . . . . . . . . . . . . . . . . . 48 [A.5.2 Changed Traceables in 4.2.1](#page-47-5) . . . . . . . . . . . . . . . . . . 48 [A.5.3 Deleted Traceables in 4.2.1](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [A.6 Change History R4.2.2](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [A.6.1 Added Traceables in 4.2.2](#page-48-2) . . . . . . . . . . . . . . . . . . . . 49 [A.6.2 Changed Traceables in 4.2.2](#page-49-0) . . . . . . . . . . . . . . . . . . 50 [A.6.3 Deleted Traceables in 4.2.2](#page-49-1) . . . . . . . . . . . . . . . . . . . 50 [A.7 Change History R4.3.0](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [A.7.1 Added Traceables in 4.3.0](#page-49-3) . . . . . . . . . . . . . . . . . . . . 50 [A.7.2 Changed Traceables in 4.3.0](#page-50-0) . . . . . . . . . . . . . . . . . . 51 [A.7.3 Deleted Traceables in 4.3.0](#page-50-1) . . . . . . . . . . . . . . . . . . . 51 [A.8 Change History R4.3.1](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [A.8.1 Added Traceables in 4.3.1](#page-50-3) . . . . . . . . . . . . . . . . . . . . 51 [A.8.2 Changed Traceables in 4.3.1](#page-50-4) . . . . . . . . . . . . . . . . . . 51 [A.8.3 Deleted Traceables in 4.3.1](#page-50-5) . . . . . . . . . . . . . . . . . . . 51

[A Change History](#page-45-0) 46

[B Mentioned Class Tables](#page-51-0) 52

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

7 of 55

[complete Profiles for Data Exchange Points](#page-42-0) . . . . . . . . . . 43

[Exchange Points](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . 43

[Profiles for Data Exchange Points](#page-43-0) . . . . . . . . . . . . . . . 44

[change Points](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[of Profiles for Data Exchange Points](#page-43-2) . . . . . . . . . . . . . . 44

[Compliance of AUTOSAR Model Against Profiles for Data](#page-42-1)

[of Not Yet Described Aspects within Profiles for Data Ex-](#page-43-1)

**References**

<span id="page-7-0"></span>[1] Software Component Template

<span id="page-7-1"></span>[2] Standardization Template

AUTOSAR\_RS\_Features

<span id="page-7-3"></span>[4] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-7-2"></span>[3] Requirements on AUTOSAR Features

<span id="page-7-4"></span>[5] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration

AUTOSAR\_SWS\_PlatformTypes

AUTOSAR\_MOD\_AISpecification

AUTOSAR\_TR\_SWCModelingGuide

<span id="page-7-8"></span>[9] SW-C and System Modeling Guide

AUTOSAR\_TPS\_GenericStructureTemplate

<span id="page-7-9"></span>[10] Requirements on Interoperability of AUTOSAR Tools AUTOSAR\_RS\_InteroperabilityOfAutosarTools

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

<span id="page-7-7"></span>[8] XML Specification of Application Interfaces

<span id="page-7-5"></span>[6] Specification of Platform Types

<span id="page-7-6"></span>[7] Generic Structure Template

8 of 55

AUTOSAR models are in many cases not created from scratch but existing content is taken as the basis. The existing content could be contributed by the AUTOSAR

This document specifies the requirements for the Standardization Template. This template is intended to support the delivery of standardized model elements by AUTOSAR.

AUTOSAR 4.0 already specifies the blueprint approach for standardization. This approach is continued and refined by the Standardization Template. It thereby will replace

As an particular example, let us consider the standardization of application interfaces. That is, in terms of the AUTOSAR meta-model the standardization mainly applies to

Due to the structure of the AUTOSAR meta-model it is not possible to merely express a standardized PortPrototype because for good reasons the latter does not exist

The referenced deliverable AUTOSAR\_RS\_InteroperabilityOfAutosarTools is set to sta-

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

The Standardization Template specifies the approach to overcome this situation.

initiative itself in form of standardized model elements.

Appendix A in Software Component Template [\[1\]](#page-7-0).

the definition of PortPrototypes for specific purposes.

on its own but is always owned by a SwComponentType.

<span id="page-8-0"></span>**1 Introduction**

tus obsolete in release 4.4.0

([\[2\]](#page-7-1)).

9 of 55

Traceability ([\[2\]](#page-7-1)).

<span id="page-8-1"></span>**1.1 Document Conventions**

Existing specifications shall be referenced (in form of a single requirement). Differences to these specifications are specified as additional requirements. All Require-

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Used technical

Each Requirement shall only contain one requirement. A Requirement is atomic

<span id="page-9-0"></span>**1.2 Guidelines**

• Redundancy

ments.

• Clearness

• Atomicity

• Testability

• Traceability

10 of 55

ments shall have the following properties:

terms that are not in the glossary must be defined.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

if it cannot be split up in further requirements.

Following table references the use cases specified and links to the related require-

**Use Case Description Satisfied by** [\[UC\\_STDT\\_00001\]](#page-14-1) Support of Application Interfaces [\[RS\\_STDT\\_00001\]](#page-18-2)

[\[UC\\_STDT\\_00002\]](#page-14-2) Express parts of SWS [\[RS\\_STDT\\_00001\]](#page-18-2)

[\[UC\\_STDT\\_00003\]](#page-15-0) Standardize ECUC Parameters [\[RS\\_STDT\\_00001\]](#page-18-2)

[\[UC\\_STDT\\_00004\]](#page-15-1) Express predefined Paths [\[RS\\_STDT\\_00001\]](#page-18-2)

[\[UC\\_STDT\\_00005\]](#page-15-2) Express Platform Types [\[RS\\_STDT\\_00001\]](#page-18-2) [\[UC\\_STDT\\_00006\]](#page-15-3) Express Examples of applied Standards [\[RS\\_STDT\\_00001\]](#page-18-2)

[\[UC\\_STDT\\_00008\]](#page-16-0) Support reusable Documentation [\[RS\\_STDT\\_00001\]](#page-18-2)

[\[UC\\_STDT\\_00009\]](#page-16-1) Define name Conventions [\[RS\\_STDT\\_00001\]](#page-18-2)

— AUTOSAR CONFIDENTIAL —

[\[UC\\_STDT\\_00007\]](#page-15-4) Support Verification if an Implementation adheres

[\[UC\\_STDT\\_00010\]](#page-16-2) STDT shall be applicable beyond the Scope of

AUTOSAR

11 of 55

to defined Standard

<span id="page-10-0"></span>**1.3 Use Case Tracing**

ments.

AUTOSAR CP Release 4.4.0

[\[RS\\_STDT\\_00003\]](#page-19-0) [\[RS\\_STDT\\_00005\]](#page-28-1) [\[RS\\_STDT\\_00006\]](#page-28-3) [\[RS\\_STDT\\_00007\]](#page-29-0) [\[RS\\_STDT\\_00016\]](#page-29-1) [\[RS\\_STDT\\_00019\]](#page-23-0) [\[RS\\_STDT\\_00020\]](#page-23-1) [\[RS\\_STDT\\_00021\]](#page-23-2) [\[RS\\_STDT\\_00022\]](#page-24-0) [\[RS\\_STDT\\_00026\]](#page-24-2) [\[RS\\_STDT\\_00035\]](#page-27-1)

[\[RS\\_STDT\\_00002\]](#page-18-3) [\[RS\\_STDT\\_00018\]](#page-22-1) [\[RS\\_STDT\\_00041\]](#page-34-0)

[\[RS\\_STDT\\_00010\]](#page-20-0) [\[RS\\_STDT\\_00029\]](#page-25-1)

[\[RS\\_STDT\\_00013\]](#page-21-0) [\[RS\\_STDT\\_00030\]](#page-26-0)

[\[RS\\_STDT\\_00001\]](#page-18-2) [\[RS\\_STDT\\_00008\]](#page-30-1) [\[RS\\_STDT\\_00009\]](#page-30-3) [\[RS\\_STDT\\_00015\]](#page-21-2) [\[RS\\_STDT\\_00017\]](#page-22-0)

[\[RS\\_STDT\\_00002\]](#page-18-3) [\[RS\\_STDT\\_00003\]](#page-19-0) [\[RS\\_STDT\\_00023\]](#page-24-1) [\[RS\\_STDT\\_00026\]](#page-24-2) [\[RS\\_STDT\\_00041\]](#page-34-0)

[\[RS\\_STDT\\_00004\]](#page-19-1) [\[RS\\_STDT\\_00014\]](#page-21-1) [\[RS\\_STDT\\_00023\]](#page-24-1) [\[RS\\_STDT\\_00024\]](#page-31-0) [\[RS\\_STDT\\_00025\]](#page-31-1) [\[RS\\_STDT\\_00042\]](#page-34-1)

[\[RS\\_STDT\\_00011\]](#page-20-1) [\[RS\\_STDT\\_00012\]](#page-20-2) [\[RS\\_STDT\\_00024\]](#page-31-0) [\[RS\\_STDT\\_00025\]](#page-31-1) [\[RS\\_STDT\\_00032\]](#page-26-1) [\[RS\\_STDT\\_00033\]](#page-26-2)

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

**Use Case Description Satisfied by**

[\[UC\\_STDT\\_00013\]](#page-16-5) Integrate compile test [\[RS\\_STDT\\_00027\]](#page-25-0)

[\[UC\\_STDT\\_00015\]](#page-17-1) Handle General Specification Items [\[RS\\_STDT\\_00031\]](#page-32-1)

[\[UC\\_STDT\\_00016\]](#page-17-2) Manage requirements in AUTOSAR [\[RS\\_STDT\\_00036\]](#page-32-2) [\[UC\\_STDT\\_00017\]](#page-17-3) Manage specification items in AUTOSAR [\[RS\\_STDT\\_00037\]](#page-33-0) [\[UC\\_STDT\\_00018\]](#page-17-4) Manage constraint items in AUTOSAR [\[RS\\_STDT\\_00038\]](#page-33-1) [\[UC\\_STDT\\_00019\]](#page-17-5) Manage test items in AUTOSAR [\[RS\\_STDT\\_00039\]](#page-33-2)

**Table 1.1: Use Case Tracing**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

[\[UC\\_STDT\\_00011\]](#page-16-3) Derive objects from Blueprints by adding missing

[\[UC\\_STDT\\_00012\]](#page-16-4) Derive Objects from Blueprints in a completely standardized Way

[\[UC\\_STDT\\_00014\]](#page-17-0) Generate BSW "Standard AUTOSAR Interface" description from model

Information

12 of 55

AUTOSAR CP Release 4.4.0

[\[RS\\_STDT\\_00015\]](#page-21-2) [\[RS\\_STDT\\_00029\]](#page-25-1) [\[RS\\_STDT\\_00040\]](#page-27-2)

[\[RS\\_STDT\\_00015\]](#page-21-2) [\[RS\\_STDT\\_00029\]](#page-25-1) [\[RS\\_STDT\\_00040\]](#page-27-2)

[\[RS\\_STDT\\_00028\]](#page-32-0)

[\[RS\\_STDT\\_00041\]](#page-34-0)

The following table references the requirements specified in [\[3\]](#page-7-2), [\[4\]](#page-7-3) and links to the

**Requirement Description Satisfied by**

<span id="page-12-7"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public

<span id="page-12-4"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide callback functions in

order to access upper layer modules

consistency and quality assurance

symbols

<span id="page-12-6"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall provide standardized interfaces

<span id="page-12-3"></span>**[RS\_BRF\_04000]** AUTOSAR documentation shall support traceability

<span id="page-12-5"></span>**[RS\_BRF\_04008]** AUTOSAR documentation shall support

<span id="page-12-2"></span>**[RS\_BRF\_04016]** AUTOSAR shall support modeling and

documentation guidelines

<span id="page-12-1"></span>**[RS\_BRF\_04024]** AUTOSAR shall support guidance for applying the

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

specifications

<span id="page-12-0"></span>**1.4 Requirements Tracing**

fulfillment of these.

13 of 55

AUTOSAR CP Release 4.4.0

[\[RS\\_STDT\\_00042\]](#page-34-1)

[\[RS\\_STDT\\_00028\]](#page-32-0)

[\[RS\\_STDT\\_00018\]](#page-22-1)

[\[RS\\_STDT\\_00013\]](#page-21-0) [\[RS\\_STDT\\_00030\]](#page-26-0) [\[RS\\_STDT\\_00041\]](#page-34-0)

[\[RS\\_STDT\\_00040\]](#page-27-2)

[\[RS\\_STDT\\_00002\]](#page-18-3) [\[RS\\_STDT\\_00004\]](#page-19-1) [\[RS\\_STDT\\_00005\]](#page-28-1) [\[RS\\_STDT\\_00006\]](#page-28-3) [\[RS\\_STDT\\_00007\]](#page-29-0) [\[RS\\_STDT\\_00008\]](#page-30-1) [\[RS\\_STDT\\_00009\]](#page-30-3) [\[RS\\_STDT\\_00011\]](#page-20-1) [\[RS\\_STDT\\_00012\]](#page-20-2) [\[RS\\_STDT\\_00014\]](#page-21-1) [\[RS\\_STDT\\_00016\]](#page-29-1) [\[RS\\_STDT\\_00020\]](#page-23-1) [\[RS\\_STDT\\_00023\]](#page-24-1) [\[RS\\_STDT\\_00024\]](#page-31-0) [\[RS\\_STDT\\_00025\]](#page-31-1) [\[RS\\_STDT\\_00031\]](#page-32-1) [\[RS\\_STDT\\_00036\]](#page-32-2) [\[RS\\_STDT\\_00037\]](#page-33-0) [\[RS\\_STDT\\_00038\]](#page-33-1) [\[RS\\_STDT\\_00039\]](#page-33-2)

[\[RS\\_STDT\\_00001\]](#page-18-2) [\[RS\\_STDT\\_00003\]](#page-19-0) [\[RS\\_STDT\\_00010\]](#page-20-0) [\[RS\\_STDT\\_00015\]](#page-21-2) [\[RS\\_STDT\\_00017\]](#page-22-0) [\[RS\\_STDT\\_00019\]](#page-23-0) [\[RS\\_STDT\\_00021\]](#page-23-2) [\[RS\\_STDT\\_00022\]](#page-24-0) [\[RS\\_STDT\\_00026\]](#page-24-2) [\[RS\\_STDT\\_00027\]](#page-25-0) [\[RS\\_STDT\\_00029\]](#page-25-1) [\[RS\\_STDT\\_00032\]](#page-26-1) [\[RS\\_STDT\\_00033\]](#page-26-2) [\[RS\\_STDT\\_00034\]](#page-27-0) [\[RS\\_STDT\\_00035\]](#page-27-1)

**Requirement Description Satisfied by**

**Table 1.2: Requirements Tracing**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

support work-share in large inter and intra

<span id="page-13-0"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange formats to

company development groups

14 of 55

AUTOSAR CP Release 4.4.0

[\[RS\\_STDT\\_00101\]](#page-35-1) [\[RS\\_STDT\\_00102\]](#page-35-2) [\[RS\\_STDT\\_00103\]](#page-35-3) [\[RS\\_STDT\\_00104\]](#page-36-0) [\[RS\\_STDT\\_00105\]](#page-36-1) [\[RS\\_STDT\\_00106\]](#page-36-2) [\[RS\\_STDT\\_00107\]](#page-37-0) [\[RS\\_STDT\\_00108\]](#page-38-0) [\[RS\\_STDT\\_00109\]](#page-38-1) [\[RS\\_STDT\\_00110\]](#page-38-2) [\[RS\\_STDT\\_00111\]](#page-39-0) [\[RS\\_STDT\\_00113\]](#page-39-1) [\[RS\\_STDT\\_00114\]](#page-40-0) [\[RS\\_STDT\\_00115\]](#page-40-1) [\[RS\\_STDT\\_00116\]](#page-40-2) [\[RS\\_STDT\\_00117\]](#page-41-0) [\[RS\\_STDT\\_00118\]](#page-41-1) [\[RS\\_STDT\\_00119\]](#page-43-0) [\[RS\\_STDT\\_00120\]](#page-42-0) [\[RS\\_STDT\\_00121\]](#page-42-1) [\[RS\\_STDT\\_00122\]](#page-43-1) [\[RS\\_STDT\\_00123\]](#page-43-2) [\[RS\\_STDT\\_00125\]](#page-29-2)

This chapter describes use-cases for the Standardization Template. The intention of these uses cases is to point out the potential applications of the Standardization Template. In general, the use case of the Standardization Template is to express items standardized by AUTOSAR as AUTOSAR XML artifact. This artifact can subsequently

Each use-case defined in this document has its unique identifier starting with the prefix

**[UC\_STDT\_00001] Support Application Interfaces** d AUTOSAR : provides standardized, openly disclosed interfaces for different domains such as chassis, powertrain, body etc. The definition of these interfaces can be handled on various levels of deep-

**L8** Complete description of the SW-Cs including behavioral model and ports

**L5** Complete description of all ports including data qualities of the interfaces

**L7** Complete description of all ports including interface behavior and data qualities

**L6** Complete description of all ports including textual description of interface behavior

**L4** Complete description of all ports including within-AUTOSAR-agreed data qualities

**L3** Partial description of ports/interfaces of a SWC including within-AUTOSAR-agreed

**L2** Dictionary of interfaces including a set of within-AUTOSAR-agreed data qualities

As of Release 4.0, AUTOSAR standardization covers the level L0 ... L3. Nevertheless vendor internal applications might use Standardization Template for higher levels too.

Applying this formal description will improve consistency and usability of the AUTOSAR Application Interfaces and empower formal checks e.g. of backward compatibility of

<span id="page-14-2"></span>**[UC\_STDT\_00002] Express Parts of SWS** d The Standardization Template shall allow to express parts of SWS for basic software modules formally using the AUTOSAR

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

Note that this partial description includes the fact that only some of the ports are described, as well as the fact that this description of a port is incomplete and is also separated from the applicable component. This is also known as

be used to support the development of AUTOSAR compliant products.

<span id="page-14-1"></span>"UC\_STDT\_" (meaning Standardization Template Use Case).

and the data qualities of the interfaces

**L1** Dictionary of data elements including types and ranges.

This use case mainly covers the application software aspects.

schema. This includes (but is not restricted to):

<span id="page-14-0"></span>**2 Use Cases**

data qualities

PortBluePrint.

**L0** Dictionary of names

application interfaces. c*()*

15 of 55

ness:

• Standardized interfaces (i.e. C-APIs)

AUTOSAR implementations.

Template. c*()*

*()*

• Standardized AUTOSAR Interfaces (Ports, PortInterfaces, ...)

Applying this formal description will improve consistency and usability of the AUTOSAR SWS and empower formal checks e.g. of backward compatibility of interfaces. c*()*

<span id="page-15-0"></span>**[UC\_STDT\_00003] Standardize ECUCParamdefs** d Part of the AUTOSAR SWS is also the set of ECU configuration parameter definitions. These parameter definitions are the basis of the so called vendor specific parameters which are used in particular

Even if this is specified in great detail in [\[5\]](#page-7-4) it is also in the scope of Standardization

<span id="page-15-1"></span>**[UC\_STDT\_00004] Express predefined Paths** d Development partners may mutually agree on a particular package layout and thus share AUTOSAR artifacts in a later phase of the development. For this use case it is helpful to initially express a set of predefined resp. partly predefined reference paths respective referenceBase which

This use case covers the beginning or the end of a reference path. For example the usecase is to standardize the substructure after a variable path: <My-Path>/PortInterfaces. In this case only PortInterfaces is standardized. c

<span id="page-15-2"></span>**[UC\_STDT\_00005] Express PlatformTypes** d The platform types defined in [\[6\]](#page-7-5) need to be available in processable format for AUTOSAR development tools. This approach

<span id="page-15-3"></span>**[UC\_STDT\_00006] Express Examples of applied Standards** d In addition to the application interfaces [\[8\]](#page-7-7) AUTOSAR provides examples how to apply the standardized

**[UC\_STDT\_00007] Support Verification if an implementation adheres to defined Standard** d When an AUTOSAR product is developed an initial verification can be performed by verifying the product against the formalized standard. This includes

• the check of compatibility rules between blueprints and derived model elements. These compatibility rules are to be defined for each meta class eligible to

• tracing between model elements and SWS respectively blueprints in order to

Note that this use case is a very initial verification and does not compete or even

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

replace conformance test specification. It rather contributes to conformance test.

• Definition of ECUC-Parameters (see [\[UC\\_STDT\\_00003\]](#page-15-0))

can be loaded in individual AUTOSAR authoring tools.

improves consistency and quality of AUTOSAR products.

check if all blueprints were implemented.

The details of [\[7\]](#page-7-6) chapter 3.1 apply. c*()*

<span id="page-15-4"></span>The details of [\[7\]](#page-7-6) chapter 3.1 apply. c*()*

elements, in particular blueprints.

blueprints.

16 of 55

The compatibility rules need only to be described in the document, e.g. in form of constraints. There is no formal representation of the compatibility rules in the meta-

The compatibility rules are specified individually for each meta-class eligible for blueprinting. For example all port blueprints follow the same compatibility rules. c

<span id="page-16-0"></span>**[UC\_STDT\_00008] Support reusable Documentation** d Parts of the AUTOSAR SWS may be published such that it can be reused for the actual product documentation. The vendor of an implementation then takes such parts out of an Instance of a Standard-

<span id="page-16-1"></span>**[UC\_STDT\_00009] Define name conventions** d AUTOSAR has modeling guides and naming conventions. If these conventions are published as instance of the Standard-

The use case also covers the ability to express various levels of obligation. This may for example be expressed similar to the keywords "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY",

**[UC\_STDT\_00010] Perform Standardization on Levels beyond the AUTOSAR Scope** d The Standardization Template shall be applicable for company internal standardization respectively for mutual agreements which go beyond the AUTOSAR stan-

<span id="page-16-3"></span>**[UC\_STDT\_00011] Derive Objects from Blueprints by manually changing properties** d The user makes a kind of copy of the blueprint and is allowed to add his own things (e.g. adding own field to a standardized enum-type). Example is the usage of

In case of Standardized PortInterfaces of AUTOSAR Services the Standardization template shall mention the use case that in this case a PortInteface based on the "Standardized PortInterface Blueprint" might contain a subset of ClientServerOperations. c

**[UC\_STDT\_00012] Derive Objects from Blueprints in a completely standardized Way** d The user can only configure or otherwise influence the content of the copied "blueprint" in a completely standardized way, (e.g. configuring the fields of an enum-

This could even go so far, that only the rules of configuration are standardized (like in the case of DCM-PortInterfaces) - but this nonetheless completely determines the

<span id="page-16-5"></span>**[UC\_STDT\_00013] Integrate compile test** d Until Release 4.0 all APIs of the BSW are modeled and chapter 8 of the SWS is mainly generated out of the model. Additionally

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

type according to the "needs" of the software) but he cannot add own things.

ization Template and incorporates it in his own software documentation.

ization Template, they can be utilized to configure e.g. modeling tools.

dardization on meta level[1](#page-16-6) M1 (see [\[UC\\_STDT\\_00001\]](#page-14-1)). c*()*

ApplicationInterfaces and ConfigurationParamaters.

<span id="page-16-6"></span><sup>1</sup>For more details of Meta levels see Chapter 2.2 in [\[7\]](#page-7-6)

outcome in a concrete project. c*()*

The same approach may apply to the explanation of Application Interfaces. c*()*

model.

<span id="page-16-2"></span>and "OPTIONAL". c*()*

*()*

<span id="page-16-4"></span>*()*

17 of 55

we propose to generate empty C functions (and data structures/consts/...) out of the model and link all these functions together. If the compile or link process fails the

<span id="page-17-0"></span>**[UC\_STDT\_00014] Generate BSW "Standard AUTOSAR Interface" description from model** d Until Release 4.0 the "Standard AUTOSAR Interface" is part of each SWS which offers this interface (Typically contained in an own chapter of sub chapter of 7 or 8). The description is mostly plain text with some pseudo language to show the usage of the interface (including constants, etc.). Furthermore the description of the services often uses "elements" from the meta-model which are not up-to-date or their

It is intended to standardize this part of the SWS, e.g. via an own model (and then the generated descriptions can be imported into the SWS like chapter 8) OR via a -standardized- language to clarify the understanding of the interface and allow an au-

<span id="page-17-1"></span>**[UC\_STDT\_00015] Handle General Specification Items** d There might be a set of general requirements which need to fulfilled by all SWS document. On the other hand there might be a general specification which summarizes all common specification

• Tracing shall use both requirements documents, the general one as well as the

• General Requirements may be satisfied by the general specification or by the

• General Requirements may be fully satisfied only by both the general together

<span id="page-17-2"></span>**[UC\_STDT\_00016] Manage requirements in AUTOSAR** d In AUTOSAR all requirements are formally captured in requirement documents (RS/Feature/SRS) with a unique id. Specification documents (SWS) contain specification items that formally trace to requirements. Dependencies between requirements on the same level are expressed in the requirement block itself by providing references to the requirements. c

**[UC\_STDT\_00017] Manage specification items in AUTOSAR** d In AUTOSAR all specification items are formally captured in specification documents (TPS, SWS) with

<span id="page-17-4"></span>**[UC\_STDT\_00018] Manage constraint items in AUTOSAR** d In AUTOSAR all constraint items are formally captured in specification documents (TPS, SWS) with a

<span id="page-17-5"></span>**[UC\_STDT\_00019] Manage test items in AUTOSAR** d In AUTOSAR all test items are

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

a unique id. Specification items formally trace to requirements. c*()*

formally captured in specification documents with a unique id. c*()*

• General Requirements may not be applicable for a particular specification.

consistency (e.g. between different SWS) is violated and needs to be fixed. c*()*

meaning has changed.

individual one

c*()*

<span id="page-17-3"></span>*()*

unique id. c*()*

18 of 55

individual specifications.

with an individual specification.

tomatic conversation for RTE purposes. c*()*

items. This situation shall be handled by tracing:

This chapter describes all requirements driving the work to define the *Standardization*

Each requirement in this document has its unique identifier starting with the prefix

processing excludes the usage of blueprints.

Necessary facilities of the Meta Model shall be defined:

*Rationale:* This helps to understand the concept and application of blueprints as blueprints

— AUTOSAR CONFIDENTIAL —

• mapping blueprints and derived objects

The standardization template shall support blueprints. Blueprint is a kind of "incomplete" model" which is copied and refined lateron. The principles of

• "Instantiation" is done by copy rather than referenced. Downstream

• Define proper terminology for blueprints and blueprinted model

• How are the elements named that are created out of blueprints? • Shall clearly define which parts of the meta-model are eligible for

Blueprinting non-eligible parts of the meta-model shall count as a

• define the rules how to derive objects from blueprints, in particular the strategy, which properties may be added / removed / redefined. These rules shall be defined individually for each meta-class eligible for

[\[UC\\_STDT\\_00001\]](#page-14-1),[\[UC\\_STDT\\_00002\]](#page-14-2),[\[UC\\_STDT\\_00003\]](#page-15-0),[\[UC\\_STDT\\_00004\]](#page-15-1) [\[UC\\_STDT\\_00005\]](#page-15-2),[\[UC\\_STDT\\_00006\]](#page-15-3),[\[UC\\_STDT\\_00007\]](#page-15-4),[\[UC\\_STDT\\_00008\]](#page-16-0)

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

"RS\_STDT\_" (meaning Requirement Specification for Standardization Template).

<span id="page-18-2"></span>**[RS\_STDT\_00001] Shall support and explain Blueprints in general** d

blueprints shall be defined:

elements.

blueprinting.

blueprinting.

• specific blueprints

<span id="page-18-3"></span>**[RS\_STDT\_00002] Formalized description of BSW SWS** d

[\[UC\\_STDT\\_00009\]](#page-16-1)

–

are the main mean of standardization.

"validation error".

<span id="page-18-0"></span>**3 Requirements**

*Template* specification [\[2\]](#page-7-1).

<span id="page-18-1"></span>**3.1 Blueprints**

*Type:* valid

*Description:*

*Use Case:*

*Supporting Material:*

19 of 55

*Dependencies:* –

c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

The standardization Template shall be able to publish formalized parts of a

The Standardization Template shall provide means to describe standardized

The Standardization Template must support the specification of variants of the

Especially the "Standard AUTOSAR Interface" is part of each SWS which offers this interface (Typically contained in an own chapter of subchapter of 7 or 8). The description is mostly plain text with some pseudo language to show the usage of the interface (including constants, etc.). Furthermore the description of the services often uses "elements" from the meta-model which are not up-to-date or their meaning has changed. The current state causes several problems when the RTE "routes" calls between the BSWs and SWC. The

"SWC-Description". If people try to mix modules from different vendors it is not

standardized. We propose to standardize this part of the SWS, e.g. via an own model (and then the generated descriptions can be imported into the SWS like chapter 8) OR via a -standardized- language to clarify the understanding of the

The Standardization Template shall allow the description standardized

pseudo language must be manually transferred into some sort of

interface and allow an automatic conversation for RTE purposes.

*Description:* AUTOSAR standardizes so called "Application Interfaces". These Interfaces in

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

clear how this can work. In our understanding the format needs to be

SWS which then acts as a blueprint of the specified Module.

*Type:* valid

Interfaces (C-APIs).

AUTOSAR Interfaces.

*Use Case:* [\[UC\\_STDT\\_00002\]](#page-14-2),[\[UC\\_STDT\\_00008\]](#page-16-0)

**[RS\_STDT\_00003] Shall allow to represent port blueprints** d

fact result in port blueprints.

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-14-1),[\[UC\\_STDT\\_00008\]](#page-16-0)

*Rationale:* AUTOSAR publishes standardized Models as ARXML.

<span id="page-19-1"></span>**[RS\_STDT\_00004] Shall allow to represent shortName patterns** d

–

–

interfaces.

*Description:*

*Rationale:*

*Dependencies:* –

<span id="page-19-0"></span>c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Supporting Material:*

20 of 55

*Supporting Material:*

*Description:* Blueprints shall allow to represent shortName patterns that describes how to determine the shortName of an derived element.

> ECUC parameter definitions are also standardized by AUTOSAR. Therefore it is in the scope of the Standardization Template. Strictly speaking, these standardizes ECUC Parameter Definitions act as blueprints for the vendor

specific parameters, even if these are not mapped using the

AUTOSAR 4.0, but reflect the relationships.

*Rationale:* This maintains the overall scope and the applied patterns.

<span id="page-20-1"></span>**[RS\_STDT\_00011] Shall be able to standardize components** d

<span id="page-20-2"></span>**[RS\_STDT\_00012] Shall be able to standardize architecture** d

AUTOSAR does not standardize components.

This requirement covers a set of individual components.

*Rationale:* This allows to leverage AUTOSAR standardization principles inside a company.

— AUTOSAR CONFIDENTIAL —

Standardization Template shall not change the approaches at least for

STDT shall be able to express standardization of components, even if

No compatibility rules shall hardwired in STDT. Support is provided by the fact that it only allows to specify SwComponentType as eligible for blueprinting.

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

*Rationale:* AUTOSAR publishes the Application Interfaces Modeling guide

*Dependencies:* TR\_SWCModelingGuide [\[9\]](#page-7-8) might need to be adapted.

**[RS\_STDT\_00010] Shall refer to ECUC parameter definition** d

BluePrintMappingSet.

*Type:* valid

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

21 of 55

<span id="page-20-0"></span>c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Use Case:* [\[UC\\_STDT\\_00009\]](#page-16-1)

–

*Use Case:* [\[UC\\_STDT\\_00003\]](#page-15-0)

*Use Case:* [\[UC\\_STDT\\_00010\]](#page-16-2)

–

[\[5\]](#page-7-4)

The Standardization Template shall be able to express standardization of components and communication, even if AUTOSAR does not standardize architecture of application software. This requirement covers a set of

*Rationale:* This allows to leverage AUTOSAR standardization principles inside a company.

**[RS\_STDT\_00013] Shall be able to express parts of reference paths resp. pack-**

*Rationale:* This allows to leverage AUTOSAR standardization principles inside a company.

<span id="page-21-1"></span>**[RS\_STDT\_00014] Shall be able to express levels of obligation** d

"RECOMMENDED", "MAY", and "OPTIONAL".

*Rationale:* This allows to use Standardization Models to evaluate conformity of an

<span id="page-21-2"></span>**[RS\_STDT\_00015] Shall support different Approaches to derive from Blueprints**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

The Standardization Template shall be able to express standardized reference

beginning respectively the end of a package hierarchy. See UC\_STDT\_004 for

The level of obligation shall be expressed by key words "MUST", "MUST NOT",

"REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT",

paths resp. parts of reference paths. It shall be possible to specify the

communicating components.

*Type:* valid

*Dependencies:* –

<span id="page-21-0"></span>c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

**age hierarchies** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

d

22 of 55

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_04000\)](#page-12-3)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Use Case:* [\[UC\\_STDT\\_00010\]](#page-16-2)

–

an example.

implementation

*Use Case:* [\[UC\\_STDT\\_00009\]](#page-16-1)

–

*Use Case:* [\[UC\\_STDT\\_00004\]](#page-15-1)

–

*Description:*

*Supporting Material:*

Shall support different approaches to derive from blueprints.

0. The user makes a kind of copy of the blueprint and is allowed to add his own things (e.g. adding own field to a standardized enum-type). 0. The user can only configure or otherwise influence the content of the copied "blueprint" in a completely standardized way, (e.g. configuring the fields of an enum-type according to the "needs" of the software) but he

implementation. Conformity depends on the approach to derive objects

The Standardization Template shall describe the compatibility rules between blueprints and derived objects. These compatibility shall be described

Such different approaches are

cannot add own things.

*Use Case:* [\[UC\\_STDT\\_00007\]](#page-15-4),[\[UC\\_STDT\\_00011\]](#page-16-3),[\[UC\\_STDT\\_00012\]](#page-16-4)

*Rationale:* This allows to use Standardization Models to evaluate conformity of an

<span id="page-22-0"></span>**[RS\_STDT\_00017] Shall cover the compatibility of blueprints and derived objects**

individually for each meta class eligible for blueprinting.

**[RS\_STDT\_00018] Shall allow to describe the dependencies of APIs (e.g. invoca-**

5

— AUTOSAR CONFIDENTIAL —

invocation interfaces and the corresponding callback or polling interfaces.

Standardized interfaces consist in many cases of invocation interfaces (C-APIs) and callback or polling interfaces. In many cases it is configurable, which communication pattern is used. This configurable dependency and the

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

*Description:* The Standardization Template shall allow to describe the dependencies of

parameters shall be described via blueprints.

*Rationale:* This supports a continues evolution of a standard

*Type:* valid

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Type:* valid

–

*Use Case:* [\[UC\\_STDT\\_00007\]](#page-15-4) *Dependencies:* [\[RS\\_STDT\\_00001\]](#page-18-2)

–

**tion and callback/polling interfaces)** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:*

23 of 55

<span id="page-22-1"></span>c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Type:* valid

d

4

<span id="page-23-0"></span>**[RS\_STDT\_00019] Shall define the mandatory semantics for a Blueprint** d

a subset of ClientServeOperations.

*Rationale:* Helps to have a common understanding on blueprint model element.

<span id="page-23-1"></span>**[RS\_STDT\_00020] Shall support variants of a VariableDataprototype** d

the same instance of PortInterface.

*Description:* The PortBlueprint should be able to map to different VariableDataprototype of

variants at data type level instead of creating new blueprints.

**[RS\_STDT\_00021] Shall support multiple instantiation for an example SWC with**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

Variant handling for WP10.3 is mostly intended for reusing the definition between passenger cars and trucks. Therefore it's probably useful to have

For a given model element,the template must define which attributes of the

For e.g which information of a PortInterface must be present to be called as

PortInteface based on the "Standardized PortInterface Blueprint" might contain

model element must be standardized to be entitled as a blueprint.

In case of Standardized PortInterfaces of AUTOSAR Services the Standardization template shall mention the use case that in this case a

*Use Case:* [\[UC\\_STDT\\_00002\]](#page-14-2) *Dependencies:* [\[RS\\_STDT\\_00002\]](#page-18-3)

–

blueprint ?

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-14-1)

–

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-14-1)

–

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Type:* valid

*Dependencies:* –

<span id="page-23-2"></span>c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

**PortBlueprint** d

24 of 55

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01064\)](#page-12-4)*

*Type:* valid

*Description:* It should be possible for the PortBlueprint to support multiple instantiation.

**[RS\_STDT\_00022] Means of exchange format between stakeholders for**

AUTOSAR methodology shall define the exchange of the PortInterfaceMapping for a given SWCdescription file, i.e The RTE and the VFB in principle ignores the blueprints but how should the exchange be established between the stakeholders with the blueprint information, while creating the PortPrototypes

e.g. used for system constants in measurement and calibration system

Necessary if system constants will be standardized in future (what is not yet

*Type:* valid

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-14-1)

–

out of it?.

decided)

–

*Use Case:* [\[UC\\_STDT\\_00008\]](#page-16-0),[\[UC\\_STDT\\_00009\]](#page-16-1)

**[RS\_STDT\_00023] Shall be able to standardize Alias Names** d

<span id="page-24-2"></span>**[RS\_STDT\_00026] Shall allow to represent port interface blueprints** d

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

*Description:* STDT shall be able to standardize alias names.

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-14-1)

–

*Rationale:* –

*Dependencies:* –

<span id="page-24-0"></span>c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Type:* valid

*Rationale:* –

*Dependencies:* –

<span id="page-24-1"></span>c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Supporting Material:*

**blueprints** d

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

25 of 55

*Description:* AUTOSAR standardizes so called "Application Interfaces". These Interfaces in

*Rationale:* AUTOSAR publishes standardized Models as ARXML.

**[RS\_STDT\_00027] Shall allow to evaluate the integrity of Blueprints** d

<span id="page-25-1"></span>**[RS\_STDT\_00029] Shall be able to represent further Blueprints** d

• ApplicationDatatype • BswModuleEntry

• BswModuleDescription

• BaseType

• AliasNameSet (see RS\_STDT\_00023)

• CompuMethod - to enhance enumerators

5

— AUTOSAR CONFIDENTIAL —

between different SWS) is violated and needs to be fixed.

did not exists at all). In the compile test such errors will be found.

STDT shall be able to represent blueprints for the following elements:

• DataConstr - to widen ranges as long as it fits in the BaseType not allowed to restrict : Wp: Not allowed to change the range

5

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-14-1),[\[UC\\_STDT\\_00008\]](#page-16-0)

–

*Use Case:* [\[UC\\_STDT\\_00013\]](#page-16-5)

–

fact result in port blueprints and appropriate port interface blueprints

Until Release 4.0 all APIs of the BSW are modeled and chapter 8 of the SWS is mainly generated out of the model. Additionally we propose to generate empty C functions (and data structures/consts/...) out of the model and link all these functions together. If the compile or link process fails the consistency (e.g.

In the past we had often problems that some SWS assume specific services (of structs/consts/...) from other modules and the interface did not match (or even

*Type:* valid

*Dependencies:* –

<span id="page-25-0"></span>c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Type:* valid

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

26 of 55

*Dependencies:* –

c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Type:* valid

4

• ModeDeclarationGroup - to add addtional modes

• PortPrototypeBlueprints (see RS\_STDT\_00003)

*Description:* STDT shall be able to represent blueprints of package structures in particular to

<span id="page-26-1"></span>**[RS\_STDT\_00032] Shall be able to provide Blueprints for Roles and Rights** d

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

*Description:* Standardization Template shall support blueprinting of roles and rights

the derived ones from blueprint

• EcucModuleDef

• EcucDefintionCollection • ImplementationDatatype

RS\_STDT\_00026)

• SwComponentType

*Dependencies:* See also [\[RS\\_STDT\\_00003\]](#page-19-0), [\[RS\\_STDT\\_00026\]](#page-24-2)

predefine access paths.

*Use Case:* [\[UC\\_STDT\\_00003\]](#page-15-0),[\[UC\\_STDT\\_00011\]](#page-16-3),[\[UC\\_STDT\\_00012\]](#page-16-4)

<span id="page-26-0"></span>**[RS\_STDT\_00030] Shall allow to standardize package structures** d

*Rationale:* –

c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Type:* valid

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_04000\)](#page-12-3)*

*Type:* valid

*Rationale:* –

*Dependencies:* –

<span id="page-26-2"></span>c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Supporting Material:*

27 of 55

*Supporting Material:*

–

*Use Case:* [\[UC\\_STDT\\_00004\]](#page-15-1)

–

*Use Case:* [\[UC\\_STDT\\_00010\]](#page-16-2)

–

*Supporting Material:*

4 • DatatypeMappingSet - mapped types in derived Mappings set must be

• PortInterfaces (for sender receiver and client server interfaces) (see

**[RS\_STDT\_00033] Shall be able to provide Blueprints for Build Action Manifest** d

*Description:* Standardization Template shall support blueprinting of Processor Manfest.

**[RS\_STDT\_00034] Blueprinting of Implicit Communication Behavior** d

The AUTOSAR Templates and Methodology shall support blueprinting of the Implicit Communication Behavior descriptions. Grouping of data shall be possible before the [RunnableEntity](#page-51-1)s with all the details (data access points) are known. In a top down approach the grouping of [DataPrototype](#page-51-2)s can already be used to design the system in a way that consistency properties are

guaranteed and that consistency is not required for unrelated

*Rationale:* Define Implicit Communication Behavior requirements in a top down design

*Description:* Keywords shall be blueprintable in order to support vendor specific extensions.

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

*Type:* valid

*Use Case:* [\[UC\\_STDT\\_00010\]](#page-16-2)

–

[DataPrototype](#page-51-2)s.

<span id="page-27-1"></span>**[RS\_STDT\_00035] Shall support blueprinting of keywords** d

*Dependencies:* TR\_SWCModelingGuide [\[9\]](#page-7-8) might need to be adapted.

<span id="page-27-2"></span>**[RS\_STDT\_00040] Multiplicity of elements in derived objects** d

approach

*Rationale:* Support AUTOSAR publication

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-14-1)

–

–

*Rationale:* –

*Dependencies:* –

<span id="page-27-0"></span>c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Type:* valid

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Type:* valid

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

28 of 55

c*[\(RS\\_BRF\\_04024\)](#page-12-1)*

*Description:* The standardization template shall support for elements with upper multiplicity > 1 the description of the expected number of derived objects.

<span id="page-28-1"></span>**[RS\_STDT\_00005] Shall support keywords and keyword abbreviations** d

In [\[9\]](#page-7-8) AUTOSAR publishes building rules for ShortName as sequence of Keywords. These keywords need to be expressed by Standardization Template.

The existing Keyword identifiable should be extended with a ShortLabel.

As Keywords are identifiables, this would lead to a conflict.

<span id="page-28-3"></span>**[RS\_STDT\_00006] Shall be implemented without compatibility problems to exist-**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

Semantics of SHORT-LABEL: used instead of ShortName. Necessary in case there are several nampe parts that are to be abbreviated by the same keyword

*Rationale:* This supports the task Derive From Blueprint.

*Use Case:* [\[UC\\_STDT\\_00011\]](#page-16-3),[\[UC\\_STDT\\_00012\]](#page-16-4)

abbreviation.

*Rationale:* Support AUTOSAR publication

<span id="page-28-2"></span>**3.3 AUTOSAR Integration and Lifecycle**

*Dependencies:* TR\_SWCModelingGuide [\[9\]](#page-7-8) might need to be adapted.

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-14-1)

–

–

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_04008\)](#page-12-5)*

<span id="page-28-0"></span>**3.2 Keywords**

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

**ing template** d

29 of 55

*Type:* valid

*Supporting Material:*

*Description:* New templates shall ensure that they are compatible with existing templates. *Rationale:* Maintenance of backwards compatibility of the Schema as requested for 4.0

> The Standardization Template shall be described using the same mechanisms as the other templates. This includes the modelling in the AUTOSAR meta model and the specification of the XML representation in the AUTOSAR XML

<span id="page-29-0"></span>**[RS\_STDT\_00007] Shall be based on the AUTOSAR XML schema** d

*Rationale:* General approach of having one Meta Model for all templates

state of model elements.

application interfaces for future releases.

**[RS\_STDT\_00125] Support of AUTOSAR Specific Modeling Patterns** d

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

marked as being e.g. "obsolete". *Rationale:* This supports a continues evolution of a standard

**[RS\_STDT\_00016] Shall be able to express information about the state of model**

It would be beneficial, if the STDT would also support information about the

Example: Due to backward compatibility it will be difficult to delete exiting

If some of the model elements are no longer "state of the art", they can be

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Type:* valid

*Dependencies:* –

<span id="page-29-1"></span>c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Type:* valid

*Dependencies:* –

<span id="page-29-2"></span>c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Supporting Material:*

*Description:*

*Supporting Material:*

**elements** d

*Description:*

*Supporting Material:*

30 of 55

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-14-1)

–

Schema.

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-14-1)

–

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-14-1)

–

The template for describing profiles for data exchange points shall be able to

• Pseudo Primitive Datatypes (e.g. Identifier, Verbatim String, Limit)

handle AUTOSAR specific modeling patterns such as

<span id="page-30-1"></span>**[RS\_STDT\_00008] Shall provide means to support analyzing the conformity of**

The Standardization Template should enable the implementer to check if its description (e.g. BSWM) is in conformance with AUTOSAR standards specified

This establishes traceability between AUTOSAR Implementations and defined standard. And is also a precondition to check the application compatibility

• Type / InstanceRef references • Relative references in XML

• VariationPoints

• xml.sequenceOffset • mixed and mixedString

• Splitable

• Formulas

**implementations with the AUTOSAR standards** d

on M1 level (SWS).

between different releases.

<span id="page-30-2"></span>**3.5 Documentation of Specification Elements**

<span id="page-30-3"></span>**[RS\_STDT\_00009] Shall be able to represent requirements stated in SWS** d

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

–

*Type:* valid

*Description:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

<span id="page-30-0"></span>**3.4 Traceability**

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Use Case:* [\[UC\\_STDT\\_00007\]](#page-15-4)

–

*Description:*

*Rationale:*

*Supporting Material:*

31 of 55

*Supporting Material:*

To improve requirements traceability a formalized description of a SWS shall contain textual representatives of each requirement contained in the respective

The statements shall be categorized as one of {Requirement, Specification,

the basis for a improved change management and compatibility assessment.

STDT shall be able to standardize Unique Names and Display Names e.g. in documentation (the complete instance reference would not be readable) and in

Since AUTOSAR has the goal of being backward compatible it is not possible to just delete a standardized model element and add a new one or - even worse -

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

measurement and calibration systems (standardized measurement and calibration formats like A2L require unique names for sw signals).

SWS document (specification items of SWSs).

*Rationale:* This feature enables a automated tracking of changes of requirements, which is

**[RS\_STDT\_00024] Shall be able to standardize Unique Names and Display**

support standardization of unique names, e.g. for

• calibration and measurement tools

**[RS\_STDT\_00025] Shall be able to standardize life cycle states** d

*Description:* STDT shall be able to standardize life the states of a particular lifecycle.

to change the model element without notification.

5

— AUTOSAR CONFIDENTIAL —

• documentation

*Use Case:* [\[UC\\_STDT\\_00009\]](#page-16-1),[\[UC\\_STDT\\_00010\]](#page-16-2)

*Use Case:* [\[UC\\_STDT\\_00009\]](#page-16-1),[\[UC\\_STDT\\_00010\]](#page-16-2)

–

Implementation, Constraint}

*Type:* valid

*Dependencies:* –

<span id="page-31-0"></span>c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Type:* valid

*Use Case:* [\[UC\\_STDT\\_00007\]](#page-15-4)

–

*Description:*

*Supporting Material:*

**Names** d

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

32 of 55

*Dependencies:* –

<span id="page-31-1"></span>c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Type:* valid

*Dependencies:* –

4

<span id="page-32-0"></span>**[RS\_STDT\_00028] Shall allow to generate BSW "Standard AUTOSAR Interface"**

or their meaning has changed.

<span id="page-32-1"></span>**[RS\_STDT\_00031] Shall support general specification items** d

"NA" and "SPEC".

*Use Case:* [\[UC\\_STDT\\_00002\]](#page-14-2),[\[UC\\_STDT\\_00015\]](#page-17-1)

"Standard AUTOSAR Interface" is part of each SWS which offers this interface (Typically contained in an own chapter of subchapter of 7 or 8). The description is mostly plain text with some pseudo language to show the usage of the interface (including constants, etc.). Furthermore the description of the services often uses "elements" from the meta-model which are not up-to-date

STDT shall provide support to standardize this part of the SWS, e.g. via an own model (and then the generated descriptions can be imported into the SWS like chapter 8) OR via a -standardized- language to clarify the understanding of the

interface and allow an automatic conversation for RTE purposes.

support the explicit indication of non applicable requirements and

<span id="page-32-2"></span>**[RS\_STDT\_00036] StandardizationTemplate shall specify the representation of**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

complementary specification items. In particular allow the specifc trace-Indexes

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01056\)](#page-12-6)*

*Type:* valid

*Rationale:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Supporting Material:*

*Description:*

*Supporting Material:*

33 of 55

*Use Case:* [\[UC\\_STDT\\_00014\]](#page-17-0)

–

–

**requirements in AUTOSAR documents** d

c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

**description from model** d

*Type:* valid

–

*Type:* valid

*Dependencies:* –

<span id="page-33-0"></span>c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Supporting Material:*

34 of 55

*Supporting Material:*

*Supporting Material:*

*Use Case:* [\[UC\\_STDT\\_00016\]](#page-17-2)

–

*Description:* Specify content and prefered graphical representation of structured

items in AUTOSAR.

**specification items in AUTOSAR documents** d

meta model.

**constraint items in AUTOSAR documents** d

meta model.

*Use Case:* [\[UC\\_STDT\\_00018\]](#page-17-4)

–

**test items in AUTOSAR documents** d

*Use Case:* [\[UC\\_STDT\\_00017\]](#page-17-3)

–

*Rationale:* Consistent specification and representation of requirements and specifcation

**[RS\_STDT\_00037] StandardizationTemplate shall specify the representation of**

*Description:* Specify content of specification items in AUTOSAR documents and AUTOSAR

*Rationale:* Consistent specification and representation of specification items in AUTOSAR.

<span id="page-33-1"></span>**[RS\_STDT\_00038] StandardizationTemplate shall specify the representation of**

*Description:* Specify content of constraint items in AUTOSAR documents and AUTOSAR

*Rationale:* Consistent specification and representation of constraint items in AUTOSAR.

<span id="page-33-2"></span>**[RS\_STDT\_00039] StandardizationTemplate shall specify the representation of**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

requirements in AUTOSAR documents and AUTOSAR meta model.

*Description:* Specify content of test items in AUTOSAR documents and AUTOSAR meta

*Rationale:* Consistent specification and representation of test items in AUTOSAR.

**[RS\_STDT\_00041] Formalized description of BSW Abstract SWS** d

to be specified in particular.

document of a release

*Use Case:* [\[UC\\_STDT\\_00002\]](#page-14-2),[\[UC\\_STDT\\_00008\]](#page-16-0),[\[UC\\_STDT\\_00015\]](#page-17-1)

*Description:* The standardization template shall be able to publish formalized parts of a

general SWS which then are inherited by derived specific SWSs.

**[RS\_STDT\_00042] Shall provide the ability to define naming conventions for pub-**

Allow automatic processing of specification elements.

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

The standardization template shall provide the ability to define naming conventions for public symbols. This especially includes requirement ids, module abbreviations, meta data and configuration symbols used in the

Avoid ambiguities and name clashes inside the specification. Provide a consistent uniform presentation of meta data to the reader of the specification.

Groups of BSW SWSs often share a common set of specification elements. These general specification elements should not be stated multiple times in order to avoid redundancy. Therefore a specific SWS should be able to inherit the general parts from an abstract SWS and focus on those elements that have

*Type:* valid

*Dependencies:* –

<span id="page-34-0"></span>c*[\(RS\\_BRF\\_04016\)](#page-12-2)*

*Type:* valid

*Dependencies:* –

<span id="page-34-1"></span>c*[\(RS\\_BRF\\_04000\)](#page-12-3)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_BRF\\_01024\)](#page-12-7)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**lic symbols** d

*Description:*

*Rationale:*

*Supporting Material:*

35 of 55

model.

*Use Case:* [\[UC\\_STDT\\_00019\]](#page-17-5)

–

–

*Use Case:* [\[UC\\_STDT\\_00009\]](#page-16-1)

–

<span id="page-35-0"></span>**3.6 Profiles for Data Exchange Points**

free text.

point. *Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

applies. *Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

Requirements)

applies.

–

–

**Readable High-Level Overview** d

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

**uct in Methodology** d

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

**Use** d

36 of 55

<span id="page-35-1"></span>**[RS\_STDT\_00101] Description of Data Exchange Point Shall Provide a Human**

<span id="page-35-2"></span>**[RS\_STDT\_00102] Description of Data Exchange Point Shall Describe Work Prod-**

referencing the artifact in the methodology model

*Rationale:* It should be clear to which artifacts in the AUTOSAR methodology the profile

<span id="page-35-3"></span>**[RS\_STDT\_00103] Description of Data Exchange Point Shall Describe Intended**

*Rationale:* Define the scope of a profile and the process step in the methodology where it

5

— AUTOSAR CONFIDENTIAL —

The standardization template shall support description of the intended use. (e.g. via free text in combination with referencing the work definitions (activities and tasks) in the methodology model, the BSW module or even the list of BSW

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

The standardization template shall support description of a human readable **abstract overview** of the data exchange point. This overview is expected to be

Provide brief information to the user about the scope of the profile. Enable the user to decide whether a profile is applicable to an intended data exchange

The standardization template shall support description of the work product (i.e.

artifact or deliverable) in the methodology which is represented by the description of data exchange point. E.g. via free text in combination with

4

VFB specification - section "VFB Features and Profiles",

<span id="page-36-0"></span>**[RS\_STDT\_00104] Description of Data Exchange Point Shall Describe Tool and**

organizations that are represented by the profile. Examples are:

used by organization C in project D

*Rationale:* Administrative Data that helps relating profiles with actual tools, organizations

<span id="page-36-1"></span>**[RS\_STDT\_00105] Description of Data Exchange Point Shall Describe AUTOSAR**

*Description:* The standardization template shall support description of the AUTOSAR

*Rationale:* Specify the AUTOSAR revision that is used as a baseline of the whole profile.

<span id="page-36-2"></span>**[RS\_STDT\_00106] Description of Data Exchange Point Shall Describe Relevant**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

revision the rules in the profile relates to.

is defined by AUTOSAR

configurations.

or projects

ASAM ProjectData

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

**or Excluded Subset of the AUTOSAR Meta-Model** d

–

The standardization template shall support the description of the tools and

• Profile P1 describes the possible output of tool A in version B that was

• Profile P2 describes a harmonized reference profile of a consumer that

• Profile P3 describes the harmonized subset of a data exchange point

that is supported by a list of tools with specific versions and

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

RS / SRS requirements

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

**Organization** d

*Description:*

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Supporting Material:*

37 of 55

*Supporting Material:*

**Revision** d

*Supporting Material:*

*Description:* The standardization template shall support description of the subset of the meta-model that is relevant for the data exchange point.

methodology. Helps to ovoid interoperability issues:

• Missing elements/attributes

• Loss of information

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

–

**or Excluded Subset of Model** d

• Application of strict XML schema without tailoring

• Multiple possibilities for expressing the same thing

<span id="page-37-0"></span>**[RS\_STDT\_00107] Description of Data Exchange Point Shall Describe Relevant**

(e.g. by explicitly defining how to navigate through the model)

• Application of strict XML schema without tailoring

• Multiple possibilities for expressing the same thing

5

— AUTOSAR CONFIDENTIAL —

model that is relevant for the data exchange point.

doesn't require validation.

Helps to ovoid interoperability issues:

• Missing elements/attributes

• Loss of information

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

The standardization template shall support description of the subset of the

Distinguish between data that is required for execution of the intended step in the methodology that requires validation and data that is not (yet) used and

• Structures without content and orphans - undefined behavior

• Missing implementation of AUTOSAR feature or modeling pattern • Configuration in ECU Configuration instead of upstream templates,

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

Document which parts of the meta-model are involved at a specific step in the

• Structures without content and orphans - undefined behavior

• Missing implementation of AUTOSAR feature or modeling pattern • Configuration in ECU Configuration instead of upstream templates,

*Type:* valid

*Rationale:*

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

*Supporting Material:*

*Description:*

*Rationale:*

38 of 55

4

**[RS\_STDT\_00108] Description of Data Exchange Point Shall Describe Relevant**

*Description:* The standardization template shall support description of constraints that are

Reduce risk of interoperability issues that are cause by

• different interpretation or selection of constraints

<span id="page-38-1"></span>**[RS\_STDT\_00109] Description of Data Exchange Point Shall Describe Relevant**

*Description:* The standardization template shall support description of spec items from all

Reduce risk of interoperability issues that are cause by

• different interpretation or selection of spec items

<span id="page-38-2"></span>**[RS\_STDT\_00110] Description of Data Exchange Point Shall Describe Model**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

template specifications that are relevant for the data exchange point.

• not having implemented required AUTOSAR functionality

Some Spec Items have the character of a checkable constraint. Or the selection of spec items document supported AUTOSAR capabilities.

• not having implemented required AUTOSAR functionality

relevant for the data exchange point.

*Dependencies:* –

<span id="page-38-0"></span>c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

**Completeness** d

39 of 55

–

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

–

–

*Supporting Material:*

**Constraints** d

*Rationale:*

*Supporting Material:*

**Spec Items** d

*Rationale:*

*Supporting Material:*

The standardization template shall support description the completeness of

If the completeness is not specified for a data exchange point, then consuming tools in a tool chain might require information that is not provided by the

Avoid interoperability issues that are caused by different interpretation about

The standardization template shall support describing when a consumer of an AUTOSAR model should apply AUTOSAR defined default values. E.g. "apply

(e.g. by refining the semantics of the lower multiplicity of meta-model

**[RS\_STDT\_00111] Description of Data Exchange Point Shall Describe Applica-**

*Rationale:* Overcome the weak semantics of the current AUTOSAR defined default values

<span id="page-39-1"></span>**[RS\_STDT\_00113] Description of Data Exchange Point Shall Describe Limitation**

5

— AUTOSAR CONFIDENTIAL —

The standardization template shall support the description of restrictions of values of attributes with primitive data types in specific contexts of the specific data exchange point (e.g. limit the values of category or an enumeration)

The consuming tool may only support a subset of the enumeration values or a limited parameter range. E.g. The consuming tool only supports a subset of

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

on revision update", "never apply", "always apply".

data at a data exchange point.

producing tool.

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

–

**of Values of Primitive Attributes** d

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

possible CATEGORY values.

–

references and attributes per exchange point)

required model elements and features.

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

40 of 55

*Dependencies:* –

<span id="page-39-0"></span>c*[\(RS\\_Main\\_00300\)](#page-13-0)*

**bility of Default Values** d

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

*Dependencies:* –

4

<span id="page-40-0"></span>**[RS\_STDT\_00114] Description of Data Exchange Point Shall Support Severity**

<span id="page-40-1"></span>**[RS\_STDT\_00115] Description of Data Exchange Point Shall Describe Rationales**

*Description:* The standardization template shall support description of rationales for any

discussions about tool incompatibilities.

decision that is documented in the specific data exchange point.

**[RS\_STDT\_00116] Description of Data Exchange Point Shall Describe Usage of**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

Provide additional information on why a specific rule is part of the profile and why the decision was taken. This supports maintainability and helps during

The standardization template shall support the description of severities of each

**error** model element is considered to be incompatible to the profile

**warning** model element is suspect, but process step can be continued.

**info** when the rule applies, but has no influence on the process step, e.g. "no

Not every inconsistency of a model with the profile shall block the workflow. In an early stage of the development it may be acceptable for the consumer that some data is missing. Nevertheless such issues shall be reported as warnings.

**Levels for Compliance with Individual Rules of the Profile** d

unit specified for variable x"

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

*Dependencies:* –

<span id="page-40-2"></span>c*[\(RS\\_Main\\_00300\)](#page-13-0)*

**of Decisions** d

*Rationale:*

*Supporting Material:*

41 of 55

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

–

rule:

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

–

**AUTOSAR Extension Mechanisms** d

–

The standardization template shall support description of the usage of AUTOSAR Extension Mechanisms (Category, SDGs) for the specific data exchange point. This includes the textual documentation of the intended use of the extensions including cross references to related spec items and meta

Categories and SDGs are a standard pattern in the AUTOSAR meta model. This provides a solution for project-specific workflows when something is not foreseen in the standard. Nevertheless such extensions are relevant for the interoperability at a data exchange points and it should be possible to validate

classes in newer version of AUTOSAR specifications.

<span id="page-41-0"></span>**[RS\_STDT\_00117] AUTOSAR Shall Provide Guidelines for Comparison of Pro-**

<span id="page-41-1"></span>**[RS\_STDT\_00118] AUTOSAR Shall Provide Guidelines for Compatibility of Pro-**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

of a composed profile that simplifies comparison.

on attribute level is no longer necessary.

The standardization template shall define guidelines for comparing / diffing profiles on different abstraction levels. These guidelines provide hints on how to efficiently interpret the diff of two profiles or how to create a normalized version

The language for the description of profiles supports different degrees of formalization. While some parts are intentionally described as free text other parts are optimized for being processed by tools. This allows determining e.g. modifications between different versions of the same tool. Additionally, the rules can limit the effort for analysis of the differences between profiles: e.g. if the comparison on the feature level finds big incompatibilities the comparison

them with a profile.

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

–

**files for Data Exchange Points** d

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

–

**files for Data Exchange Points** d

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

42 of 55

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

*Type:* valid

compatible.

constraints.

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

–

**Profiles for Data Exchange Points** d

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

–

provided by the producer

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

43 of 55

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

*Dependencies:* –

<span id="page-42-1"></span>c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

*Description:* The Standardization template shall define guidelines for checking the compatibility of profiles on different abstraction levels.

> Similar to the interface compatibility in programming languages it is not always required to have the same interface. Often it is sufficient if the interfaces are

> E.g.: Two tools are incompatible if the consumer requires some data that is not

E.g.: A producer may provide more data than required by a consumer

Additionally, the rules can limit the effort for analysis of incompatibilities between profiles: e.g.: if the profiles are incompatible on the feature level, the discussion can start on this level before dealing with individual attributes or

<span id="page-42-0"></span>**[RS\_STDT\_00120] AUTOSAR Shall Provide Support for Handling of Incomplete**

*Description:* The Standardization Template Shall define rules for how to compare, check compatibility or check composability of incomplete profiles.

groups that further refine the profile provided by AUTOSAR.

**[RS\_STDT\_00121] AUTOSAR Shall Provide Guidance for Checking Compliance**

*Rationale:* Check if the exchanged data complies with the agreed contract. Overcome the limitations of checks against the strict XML schema.

5

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

**of AUTOSAR Model Against Profiles for Data Exchange Points** d

*Description:* The Standardization Template shall define guidance for checking the compliance of AUTOSAR models against a given profile

It might not be possible to agree on all aspects of a profile in the context of AUTOSAR. However, it might be possible to agree in the context of smaller

4

<span id="page-43-0"></span>**[RS\_STDT\_00119] AUTOSAR Shall provide Rules for Composition of Profiles for**

*Description:* The Standardization template shall define rules for composing multiple profiles.

**[RS\_STDT\_00122] AUTOSAR Shall Provide Guidance for Identification of Not Yet**

*Description:* The standardization template shall specify guidelines that help to identify not

<span id="page-43-2"></span>**[RS\_STDT\_00123] AUTOSAR Shall Provide Guidance for Consistency of Profiles**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

The profile allows for referencing spec items, constraints, meta classes, etc. that are mentioned in AUTOSAR specifications. The guidelines e.g. provides guidance on how to leverage existing information in AUTOSAR specifications in order to find related information (e.g. via upstream mapping, cross references,

yet described aspects of a data exchange point.

**Described Aspects within Profiles for Data Exchange Points** d

Modularization of profiles, combining profiles of multiple consuming tools. e.g.: it is acceptable if one tool requires some data while another considers this

e.g.: a conflict occurs if one tool requires some data while another tool

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

data as don't care.

technical terms, ...)

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

–

excludes it.

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

–

–

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

**Data Exchange Points** d

*Type:* valid

*Dependencies:* –

<span id="page-43-1"></span>c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

**for Data Exchange Points** d

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

44 of 55

*Description:* The Standardization Template shall define consistency guidelines for profiles

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

Parts of a profile depend on each other. E.g. statements on default values are only required if the related attributes are relevant. Statements on completeness of meta-classes are only required if the meta-class is reachable from class

for data exchange points

*Use Case:* [UC\_IOAT\_00030] in [\[10\]](#page-7-9)

–

AUTOSAR via containment references.

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00300\)](#page-13-0)*

*Rationale:*

*Supporting Material:*

45 of 55

<span id="page-45-0"></span>**A Change History**

<span id="page-45-2"></span>**A.1.1 Added Use Cases**

<span id="page-45-1"></span>**A.1 Change History R4.0.3**

**Number Heading**

[\[UC\\_STDT\\_00001\]](#page-14-1) Support Application Interfaces

[\[UC\\_STDT\\_00003\]](#page-15-0) Standardize ECUCParamdefs [\[UC\\_STDT\\_00004\]](#page-15-1) Express predefined Paths [\[UC\\_STDT\\_00005\]](#page-15-2) Express PlatformTypes

[\[UC\\_STDT\\_00008\]](#page-16-0) Support reusable Documentation

[\[UC\\_STDT\\_00009\]](#page-16-1) Define name conventions

[\[UC\\_STDT\\_00013\]](#page-16-5) Integrate compile test

<span id="page-45-3"></span>**A.1.2 Added Requirements**

46 of 55

**Number Heading**

[\[UC\\_STDT\\_00006\]](#page-15-3) Express Examples of applied Standards

[\[RS\\_STDT\\_00001\]](#page-18-2) Shall support and explain Blueprints in general

[\[RS\\_STDT\\_00002\]](#page-18-3) Formalized description of BSW SWS [\[RS\\_STDT\\_00003\]](#page-19-0) Shall allow to represent port blueprints [\[RS\\_STDT\\_00004\]](#page-19-1) Shall allow to represent shortName patterns [\[RS\\_STDT\\_00005\]](#page-28-1) Shall support keywords and keyword abbreviations

[\[RS\\_STDT\\_00007\]](#page-29-0) Shall be based on the AUTOSAR schema

[\[RS\\_STDT\\_00010\]](#page-20-0) Shall refer to ECUC parameter definition [\[RS\\_STDT\\_00011\]](#page-20-1) Shall be able to standardize components [\[RS\\_STDT\\_00012\]](#page-20-2) Shall be able to standardize architecture

[\[RS\\_STDT\\_00014\]](#page-21-1) Shall be able to express levels of obligation

chies

[\[UC\\_STDT\\_00007\]](#page-15-4) Support Verification if an implementation adheres to defined Standard

[\[UC\\_STDT\\_00014\]](#page-17-0) Generate BSW "Standard AUTOSAR Interface" description from model

**Table A.1: Added Use Cases in 4.0.3**

[\[RS\\_STDT\\_00006\]](#page-28-3) Shall be implemented without compatibility problems to existing template

[\[RS\\_STDT\\_00008\]](#page-30-1) Shall provide means to support analyzing the conformity of implementa-

[\[RS\\_STDT\\_00013\]](#page-21-0) Shall be able to express parts of reference paths resp. package hierar-

[\[RS\\_STDT\\_00016\]](#page-29-1) Shall be able to express information about the state of model elements

[\[RS\\_STDT\\_00018\]](#page-22-1) Shall allow to describe the dependencies of APIs (e.g. invocation and

[\[RS\\_STDT\\_00021\]](#page-23-2) Shall support multiple instantiation for an example SWC with PortBlueprint

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

— AUTOSAR CONFIDENTIAL —

tions with the AUTOSAR standards

[\[RS\\_STDT\\_00015\]](#page-21-2) Shall support different Approaches to derive from Blueprints

[\[RS\\_STDT\\_00017\]](#page-22-0) Shall cover the compatibility of blueprints and derived objects

callback/polling interfaces) [\[RS\\_STDT\\_00019\]](#page-23-0) Shall define the mandatory semantics for a Blueprint [\[RS\\_STDT\\_00020\]](#page-23-1) Shall support variants of a VariableDataprototype

[\[RS\\_STDT\\_00009\]](#page-30-3) Shall be able to represent requirements stated in SWS

[\[UC\\_STDT\\_00010\]](#page-16-2) Perform Standardization on Levels beyond the AUTOSAR Scope [\[UC\\_STDT\\_00011\]](#page-16-3) Derive Objects from Blueprints by manually changing properties [\[UC\\_STDT\\_00012\]](#page-16-4) Derive Objects from Blueprints in a completly standardized Way

[\[UC\\_STDT\\_00002\]](#page-14-2) Express Parts of SWS

[\[RS\\_STDT\\_00022\]](#page-24-0) Means of exchange format between stakeholders for blueprints

[\[RS\\_STDT\\_00024\]](#page-31-0) Shall be able to standardize Unique Names and Display Names

[\[RS\\_STDT\\_00028\]](#page-32-0) Shall allow to generate BSW "Standard AUTOSAR Interface" description

**Table A.2: Added Requirements in 4.0.3**

**Table A.3: Added Use Cases in 4.1.1**

[\[RS\\_STDT\\_00036\]](#page-32-2) StandardizationTemplate shall specify the representation of requirements

**Table A.4: Added Requirements in 4.1.1**

**Table A.5: Added Use Cases in 4.1.2**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

[\[RS\\_STDT\\_00023\]](#page-24-1) Shall be able to standardize Alias Names

from model [\[RS\\_STDT\\_00029\]](#page-25-1) Shall be able to represent further Blueprints [\[RS\\_STDT\\_00030\]](#page-26-0) Shall allow to standardize package structures

[\[UC\\_STDT\\_00016\]](#page-17-2) Manage requirements in AUTOSAR

[\[RS\\_STDT\\_00031\]](#page-32-1) Shall support general specification items

[\[RS\\_STDT\\_00035\]](#page-27-1) Shall support blueprinting of keywords

[\[UC\\_STDT\\_00017\]](#page-17-3) Manage specification items in AUTOSAR [\[UC\\_STDT\\_00018\]](#page-17-4) Manage constraint items in AUTOSAR

[\[RS\\_STDT\\_00032\]](#page-26-1) Shall be able to provide Blueprints for Roles and Rights [\[RS\\_STDT\\_00033\]](#page-26-2) Shall be able to provide Blueprints for Build Action Manifest

in AUTOSAR documents

[\[RS\\_STDT\\_00034\]](#page-27-0) Blueprinting of Implicit Communication Behavior

<span id="page-46-0"></span>**A.2 Change History R4.1.1**

**Number Heading**

<span id="page-46-2"></span>**A.2.2 Added Requirements**

**Number Heading**

<span id="page-46-3"></span>**A.3 Change History R4.1.2**

**Number Heading**

<span id="page-46-5"></span>**A.3.2 Added Requirements**

47 of 55

<span id="page-46-4"></span>**A.3.1 Added Use Cases**

<span id="page-46-1"></span>**A.2.1 Added Use Cases**

[\[RS\\_STDT\\_00025\]](#page-31-1) Shall be able to standardize life cycle states [\[RS\\_STDT\\_00026\]](#page-24-2) Shall allow to represent port interface blueprints [\[RS\\_STDT\\_00027\]](#page-25-0) Shall allow to evaluate the integrity of Blueprints

[\[RS\\_STDT\\_00037\]](#page-33-0) StandardizationTemplate shall specify the representation of specification

[\[RS\\_STDT\\_00038\]](#page-33-1) StandardizationTemplate shall specify the representation of constraint

**Table A.6: Added Requirements in 4.1.2**

[\[RS\\_STDT\\_00039\]](#page-33-2) StandardizationTemplate shall specify the representation of test items in

**Table A.7: Added Traceables in 4.2.1**

[\[RS\\_STDT\\_00042\]](#page-34-1) Shall provide the ability to define naming conventions for public symbols

[\[RS\\_STDT\\_00006\]](#page-28-3) Shall be implemented without compatibility problems to existing template

[\[RS\\_STDT\\_00008\]](#page-30-1) Shall provide means to support analyzing the conformity of implementations

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

AUTOSAR documents [\[RS\\_STDT\\_00040\]](#page-27-2) Multiplicity of elements in derived objects [\[RS\\_STDT\\_00041\]](#page-34-0) Formalized description of BSW Abstract SWS

[\[RS\\_STDT\\_00001\]](#page-18-2) Shall support and explain Blueprints in general

[\[RS\\_STDT\\_00002\]](#page-18-3) Formalized description of BSW SWS [\[RS\\_STDT\\_00003\]](#page-19-0) Shall allow to represent port blueprints [\[RS\\_STDT\\_00004\]](#page-19-1) Shall allow to represent shortName patterns [\[RS\\_STDT\\_00005\]](#page-28-1) Shall support keywords and keyword abbreviations

[\[RS\\_STDT\\_00007\]](#page-29-0) Shall be based on the AUTOSAR schema

[\[RS\\_STDT\\_00010\]](#page-20-0) Shall refer to ECUC parameter definition

with the AUTOSAR standards [\[RS\\_STDT\\_00009\]](#page-30-3) Shall be able to represent requirements stated in SWS

[\[UC\\_STDT\\_00019\]](#page-17-5) Manage test items in AUTOSAR

items in AUTOSAR documents

items in AUTOSAR documents

**Number Heading**

<span id="page-47-0"></span>**A.4 Change History R4.1.3**

<span id="page-47-1"></span>**A.4.1 Added Use Cases**

<span id="page-47-2"></span>**A.4.2 Added Requirements**

<span id="page-47-3"></span>**A.5 Change History R4.2.1**

<span id="page-47-4"></span>**A.5.1 Added Traceables in 4.2.1**

<span id="page-47-5"></span>**A.5.2 Changed Traceables in 4.2.1**

**Id Heading**

**Id Heading**

none

none

48 of 55

[\[RS\\_STDT\\_00011\]](#page-20-1) Shall be able to standardize components [\[RS\\_STDT\\_00012\]](#page-20-2) Shall be able to standardize architecture

[\[RS\\_STDT\\_00014\]](#page-21-1) Shall be able to express levels of obligation

back/polling interfaces) [\[RS\\_STDT\\_00019\]](#page-23-0) Shall define the mandatory semantics for a Blueprint [\[RS\\_STDT\\_00020\]](#page-23-1) Shall support variants of a VariableDataprototype

[\[RS\\_STDT\\_00023\]](#page-24-1) Shall be able to standardize Alias Names

model

[\[RS\\_STDT\\_00025\]](#page-31-1) Shall be able to standardize life cycle states [\[RS\\_STDT\\_00026\]](#page-24-2) Shall allow to represent port interface blueprints [\[RS\\_STDT\\_00027\]](#page-25-0) Shall allow to evaluate the integrity of Blueprints

[\[RS\\_STDT\\_00029\]](#page-25-1) Shall be able to represent further Blueprints [\[RS\\_STDT\\_00030\]](#page-26-0) Shall allow to standardize package structures [\[RS\\_STDT\\_00031\]](#page-32-1) Shall support general specification items

[\[RS\\_STDT\\_00032\]](#page-26-1) Shall be able to provide Blueprints for Roles and Rights [\[RS\\_STDT\\_00033\]](#page-26-2) Shall be able to provide Blueprints for Build Action Manifest

items in AUTOSAR documents

[\[RS\\_STDT\\_00034\]](#page-27-0) Blueprinting of Implicit Communication Behavior

AUTOSAR documents

in AUTOSAR documents

[\[RS\\_STDT\\_00035\]](#page-27-1) Shall support blueprinting of keywords

[\[UC\\_STDT\\_00006\]](#page-15-3) Express Examples of applied Standards

<span id="page-48-0"></span>**A.5.3 Deleted Traceables in 4.2.1**

<span id="page-48-1"></span>**A.6 Change History R4.2.2**

<span id="page-48-2"></span>**A.6.1 Added Traceables in 4.2.2**

none

none

49 of 55

[\[RS\\_STDT\\_00013\]](#page-21-0) Shall be able to express parts of reference paths resp. package hierarchies

[\[RS\\_STDT\\_00018\]](#page-22-1) Shall allow to describe the dependencies of APIs (e.g. invocation and call-

[\[RS\\_STDT\\_00021\]](#page-23-2) Shall support multiple instantiation for an example SWC with PortBlueprint

[\[RS\\_STDT\\_00028\]](#page-32-0) Shall allow to generate BSW "Standard AUTOSAR Interface" description from

[\[RS\\_STDT\\_00036\]](#page-32-2) StandardizationTemplate shall specify the representation of requirements in

[\[RS\\_STDT\\_00037\]](#page-33-0) StandardizationTemplate shall specify the representation of specification

[\[RS\\_STDT\\_00038\]](#page-33-1) StandardizationTemplate shall specify the representation of constraint items

**Table A.8: Changed Traceables in 4.2.1**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

[\[RS\\_STDT\\_00016\]](#page-29-1) Shall be able to express information about the state of model elements

[\[RS\\_STDT\\_00015\]](#page-21-2) Shall support different Approaches to derive from Blueprints

[\[RS\\_STDT\\_00017\]](#page-22-0) Shall cover the compatibility of blueprints and derived objects

[\[RS\\_STDT\\_00022\]](#page-24-0) Means of exchange format between stakeholders for blueprints

[\[RS\\_STDT\\_00024\]](#page-31-0) Shall be able to standardize Unique Names and Display Names

<span id="page-49-0"></span>**A.6.2 Changed Traceables in 4.2.2**

<span id="page-49-1"></span>**A.6.3 Deleted Traceables in 4.2.2**

<span id="page-49-2"></span>**A.7 Change History R4.3.0**

<span id="page-49-3"></span>**A.7.1 Added Traceables in 4.3.0**

Level Overview

Subset of Model

Primitive Attributes

tension Mechanisms

change Points

change Points

Exchange Points

Points

ology

Values

[\[RS\\_STDT\\_00101\]](#page-35-1) Description of Data Exchange Point Shall Provide a Human Readable High-

[\[RS\\_STDT\\_00102\]](#page-35-2) Description of Data Exchange Point Shall Describe Work Product in Method-

[\[RS\\_STDT\\_00104\]](#page-36-0) Description of Data Exchange Point Shall Describe Tool and Organization [\[RS\\_STDT\\_00105\]](#page-36-1) Description of Data Exchange Point Shall Describe AUTOSAR Revision [\[RS\\_STDT\\_00106\]](#page-36-2) Description of Data Exchange Point Shall Describe Relevant or Excluded

[\[RS\\_STDT\\_00107\]](#page-37-0) Description of Data Exchange Point Shall Describe Relevant or Excluded

[\[RS\\_STDT\\_00113\]](#page-39-1) Description of Data Exchange Point Shall Describe Limitation of Values of

[\[RS\\_STDT\\_00114\]](#page-40-0) Description of Data Exchange Point Shall Support Severity Levels for Com-

[\[RS\\_STDT\\_00115\]](#page-40-1) Description of Data Exchange Point Shall Describe Rationales of Decisions [\[RS\\_STDT\\_00116\]](#page-40-2) Description of Data Exchange Point Shall Describe Usage of AUTOSAR Ex-

[\[RS\\_STDT\\_00117\]](#page-41-0) AUTOSAR Shall Provide Guidelines for Comparison of Profiles for Data Ex-

[\[RS\\_STDT\\_00118\]](#page-41-1) AUTOSAR Shall Provide Guidelines for Compatibility of Profiles for Data Ex-

[\[RS\\_STDT\\_00119\]](#page-43-0) AUTOSAR Shall provide Rules for Composition of Profiles for Data Exchange

[\[RS\\_STDT\\_00120\]](#page-42-0) AUTOSAR Shall Provide Support for Handling of Incomplete Profiles for Data

[\[RS\\_STDT\\_00121\]](#page-42-1) AUTOSAR Shall Provide Guidance for Checking Compliance of AUTOSAR Model Against Profiles for Data Exchange Points [\[RS\\_STDT\\_00122\]](#page-43-1) AUTOSAR Shall Provide Guidance for Identification of Not Yet Described Aspects within Profiles for Data Exchange Points

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

pliance with Individual Rules of the Profile

[\[RS\\_STDT\\_00108\]](#page-38-0) Description of Data Exchange Point Shall Describe Relevant Constraints [\[RS\\_STDT\\_00109\]](#page-38-1) Description of Data Exchange Point Shall Describe Relevant Spec Items [\[RS\\_STDT\\_00110\]](#page-38-2) Description of Data Exchange Point Shall Describe Model Completeness [\[RS\\_STDT\\_00111\]](#page-39-0) Description of Data Exchange Point Shall Describe Applicability of Default

[\[RS\\_STDT\\_00103\]](#page-35-3) Description of Data Exchange Point Shall Describe Intended Use

Subset of the AUTOSAR Meta-Model

**Id Heading**

none

none

50 of 55

[\[RS\\_STDT\\_00123\]](#page-43-2) AUTOSAR Shall Provide Guidance for Consistency of Profiles for Data Ex-

**Table A.9: Added Traceables in 4.3.0**

**Table A.10: Changed Traceables in 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

change Points

<span id="page-50-0"></span>**A.7.2 Changed Traceables in 4.3.0**

<span id="page-50-1"></span>**A.7.3 Deleted Traceables in 4.3.0**

<span id="page-50-2"></span>**A.8 Change History R4.3.1**

<span id="page-50-3"></span>**A.8.1 Added Traceables in 4.3.1**

<span id="page-50-4"></span>**A.8.2 Changed Traceables in 4.3.1**

<span id="page-50-5"></span>**A.8.3 Deleted Traceables in 4.3.1**

**Id Heading**

none

none

none

none

51 of 55

[\[RS\\_STDT\\_00125\]](#page-29-2) Support of AUTOSAR Specific Modeling Patterns

[\[RS\\_STDT\\_00007\]](#page-29-0) Shall be based on the AUTOSAR XML schema

<span id="page-51-0"></span>**B Mentioned Class Tables**

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mul. Kind Note*

*Referrable*, *Referrable*

AsynchronousServer CallResultPoint

RunnableEntity Argument

*Attribute Type Mul. Kind Note*

*Class DataPrototype* (abstract)

*Class* **RunnableEntity**

swDataDef Props

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

dataRead Access

52 of 55

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

<span id="page-51-1"></span>**Table B.1: DataPrototype**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *ExecutableEntity*, *Identifiable*, *Multilanguage*

<span id="page-51-2"></span>SwDataDefProps 0..1 aggr This property allows to specify data definition properties

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

attribute is set to "false".

Boolean 1 attr If the value of this attribute is set to "true" the enclosing

VariableAccess \* aggr RunnableEntity has implicit read access to dataElement

5

— AUTOSAR CONFIDENTIAL —

PortPrototype.

which apply on data prototype level.

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this form of concurrency. Note that the default value of this

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional 5

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses ApplicationCompositeElementDataPrototype*, *AutosarDataPrototype*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

4 existence of sender receiver ports or the variant existence

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of

The aggregation of dataReceivePointByValue is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

of data receive points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

an argument in the function signature.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

4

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

VariableAccess \* aggr RunnableEntity has implicit write access to dataElement

PortPrototype.

*Class* **RunnableEntity**

dataReceive PointBy Argument

dataReceive PointByValue

dataWrite Access

53 of 55

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

**Tags:** atp.Splitkey=externalTriggeringPoint, variation

variability with the purpose to support the variant existence of internal triggering points in the

The aggregation of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode

The aggregation of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit 5

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

access points in the implementation. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=modeAccessPoint, variation

vh.latestBindingTime=preCompileTime

switch points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

4

ModeAccessPoint \* aggr The runnable has a mode access point.

ModeSwitchPoint \* aggr The runnable has a mode switch point.

ParameterAccess \* aggr The presence of a ParameterAccess implies that a

VariableAccess \* aggr The presence of a readLocalVariable implies that a

5

— AUTOSAR CONFIDENTIAL —

Prototype.

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

Point.shortLabel

implementation.

Point.shortLabel

*Class* **RunnableEntity**

external TriggeringPoint

internal TriggeringPoint

modeAccess Point

modeSwitch Point

parameter Access

readLocal Variable

54 of 55

4 InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

Document ID 536: AUTOSAR\_RS\_StandardizationTemplate

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

server call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

required during the RTE contract phase.

explicitInterRunnableVariable.

4

symbol CIdentifier 1 attr The symbol describing this RunnableEntity's entry point.

**Table B.2: RunnableEntity**

— AUTOSAR CONFIDENTIAL —

VariableAccess \* aggr The presence of a writtenLocalVariable implies that a

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint.

*Class* **RunnableEntity**

writtenLocal Variable

55 of 55