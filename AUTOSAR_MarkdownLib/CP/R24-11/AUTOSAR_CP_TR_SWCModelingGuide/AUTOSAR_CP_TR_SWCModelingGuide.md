**Document Title** SW-C and System Modeling Guide

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

published

• Changed semantics of valid short name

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

**Document Identification No** 207

• New modeling rules for Units and Physical Dimensions elements.

in Display names.

domain.

• Extended formulas expression for Units

• System Level description introduced in the CompositionSWComponents

• IDENTICAL CompuMethods modeling rules aligned to ASAM representation.

• Complete traceability towards Modeling

mechanism enhanced through new

recommendations for Long Names

• Document's scope extended to support

• Rules and recommendations defined for

• Extended description of blueprint mechanism applied to Application

Long Names standardizations.

• Rules defined to support multiple meaning of keyword abbreviations.

• Support reuse of CompuMethods for

• Extended structure of blueprintable

Requirements Document.

• Extended naming rules and

modeling rules

standardization

Interfaces Domain

rules for Long Names.

specific resolutions.

packages

5

2 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

• Generic CompuMethods reuse

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-03-15 4.1.1 AUTOSAR

• Description of "Blueprint" mechanism and its impact on Blueprintable elements

in Application Interfaces domain

• New Autosar Application Interfaces

• Keywords handling reformulated according to the Standardization Template specification and the new Application Interfaces Packages

• "Units" section enhanced and new "Physical Dimensions" section

• Modeling rules optimization for multiple

• New RTE specification and requirements

• Set of modelling rules changed to allow different styles of modelling with respect to clustering and future extensibility.

• Set of naming convention rules changed to allow more flexibility in creation of

• Name and number of standardized AR-Packages have changed. Scope of naming convention has been extended

• Blueprints concept supported as a dedicated AR-Package for Ports

• Long Names are now out of scope

• Legal disclaimer revised

• Legal disclaimer revised

• New description of the standardized

Autosar packages structure.

references introduced.

Added support for concepts:

self-explicable names.

accordingly.

Package Structure

Structure

introduced

instances.

4

Administration

Administration

Administration

Administration

Administration • Initial Release

3 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Related Documentation](#page-6-0) 7

[2 Scope](#page-7-0) 8

[3 How to read this document](#page-8-0) 9

[4 Requirements traceability](#page-10-0) 11

[5 Modeling Rules](#page-12-0) 13

[6 Naming Convention for AUTOSAR Model Elements](#page-19-0) 20

[6.1 General Rules for Long Names](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [6.2 General Rules for Short Names](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [6.3 Relation between Model Level and the Implementation Level](#page-23-0) . . . . . . . 24 [6.3.1 Length Restrictions](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [6.3.2 Data Types](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [6.3.3 RTE rules of name mapping](#page-23-3) . . . . . . . . . . . . . . . . . . . 24 [6.3.4 Components and Ports](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [6.3.5 Sender Receiver Interfaces and Data Elements](#page-27-0) . . . . . . . . 28 [6.3.6 Client Server Interfaces, Operations, and Arguments](#page-28-0) . . . . . . 29 [6.4 Usage of Keywords](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.4.1 Keyword Composition Semantic Rules](#page-29-1) . . . . . . . . . . . . . . 30 [6.5 Model Elements](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.5.1 ARPackage \(AR-PACKAGE\)](#page-35-1) . . . . . . . . . . . . . . . . . . . 36 [6.5.2 SenderReceiverInterface \(SENDER-RECEIVER-INTERFACE\)](#page-38-0) 39 [6.5.3 VariableDataPrototype \(VARIABLE-DATA-PROTOTYPE\)](#page-39-0) . . . 40 [6.5.4 ApplicationDataType](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . 41 [6.5.5 CompuMethod \(COMPU-METHOD\)](#page-42-0) . . . . . . . . . . . . . . . 43

[6.5.6 SwComponentType \(COMPOSITION-SW-COMPONENT-](#page-43-0)

5 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

[6.5.7 System \(SYSTEM\)](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [6.5.8 SwComponentPrototype \(SW-COMPONENT-PROTOTYPE\)](#page-47-0) . 48 [6.5.9 PortPrototype \(P-PORT-PROTOTYPE, R-PORT-PROTOTYPE\)](#page-47-1) 48 [6.5.10 Units \(UNIT\)](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [6.5.11 Physical Dimensions](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51

[TYPE\)](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[5.1 Reuse of model element](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Reuse of one interface for multiple ports](#page-12-2) . . . . . . . . . . . . 13 [5.1.2 Reuse of one data type for multiple interfaces](#page-14-0) . . . . . . . . . 15 [5.2 Use of multiple ComponentPrototypes](#page-14-1) . . . . . . . . . . . . . . . . . . . 15 [5.3 Clustering](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3.1 Clustering through Sender Receiver Interfaces](#page-16-0) . . . . . . . . . 17 [5.4 Future extensibility](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[3.1 Conventions used](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.2 Acronyms and Abbreviations](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[6.5.12 Enumerations](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [6.5.13 ClientServerInterface \(CLIENT-SERVER-INTERFACE\)](#page-53-0) . . . . 54 [6.5.14 ParameterInterface \(PARAMETER-INTERFACE\)](#page-54-0) . . . . . . . . 55 [6.5.15 ParameterDataPrototype \(PARAMETER-DATA-PROTOTYPE\)](#page-54-1) 55 [6.5.16 DataConstrs \(DATA-CONSTRS\)](#page-54-2) . . . . . . . . . . . . . . . . . 55 [6.5.17 Blueprintable Elements in Application Interfaces Domain](#page-54-3) . . . 55 [6.5.18 PortPrototypeBlueprint \(PORT-PROTOTYPE-BLUEPRINT\)](#page-56-0) . . 57 [6.5.19 Keywords](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [6.5.20 Guidelines for Float Datatype representation at Application Level5](#page-58-0)9

[A Change history of AUTOSAR traceable items](#page-62-0) 63

6 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

[lease R24-11](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [A.1.1 Added Specification Items in R24-11](#page-62-2) . . . . . . . . . . . . . . . 63 [A.1.2 Changed Specification Items in R24-11](#page-62-3) . . . . . . . . . . . . . 63 [A.1.3 Deleted Specification Items in R24-11](#page-62-4) . . . . . . . . . . . . . . 63

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-62-1)

<span id="page-6-0"></span>**1 Related Documentation**

AUTOSAR\_CP\_RS\_SWCModeling

<span id="page-6-3"></span>[3] AUTOSAR XML Schema Production Rules

<span id="page-6-2"></span>[2] Generic Structure Template

<span id="page-6-4"></span>[4] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<span id="page-6-5"></span>[5] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-6-7"></span>[7] Software Component Template

MISRA\_C\_2012.pdf

<span id="page-6-8"></span>[8] Standardization Template

<span id="page-6-9"></span>[9] System Template

10-1

<span id="page-6-1"></span>[1] Requirements on SW-C and System Modeling

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_CP\_TPS\_SystemTemplate

<span id="page-6-6"></span>[6] Guidelines for the use of the C language in critical systems, ISBN 978-1-906400-

7 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

<span id="page-7-0"></span>**2 Scope**

TOSAR\_TemplateModelingGuide.pdf.

The limits of my language mean the limits of my world. Ludwig Wittgenstein

This document gives guidelines and conventions on using the AUTOSAR model elements in order to build AUTOSAR systems. It does **not** contain guidelines for the AUTOSAR meta model. This is already covered by AU-

8 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

<span id="page-8-0"></span>**3 How to read this document**

The ID starts with "TR\_SWMG\_" for the Modeling Rules followed by four digits (TR\_

The ID starts with "TR\_SWNR\_" for the Naming Rules followed by four digits (TR\_

In requirements, the following specific semantics are used (taken from Request for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular market-

9 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

The provided XML examples conform to the AUTOSAR metamodel.

Comment RFC 2119 from the Internet Engineering Task Force IETF)

All rules are identified by an ID.

<span id="page-8-1"></span>**3.1 Conventions used**

force of these words.

the specification.

different course.

this label.

document are to be interpreted as follows.

SWMG\_xxxx).

SWNR\_xxxx).

place requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

10 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

another vendor may omit the same item.

<span id="page-9-0"></span>**3.2 Acronyms and Abbreviations**

• CAN: Controller Area Network

• ECU: Electronic Control Unit

• HMI: Human Machine Interface

• RTE: Real Time Environment

• SW-C: Software Component

• XML: eXtensible Markup Language

• WP: Work Package

• API: Application Programming Interface

• MISRA: Motor Industry Software Reliability Association

provides.)

• AR: AUTOSAR

[\[TR\\_SWMG\\_00003\]](#page-12-3) [\[TR\\_SWMG\\_00004\]](#page-12-4) [\[TR\\_SWMG\\_00017\]](#page-12-5) [\[TR\\_SWMG\\_00018\]](#page-36-0) [\[TR\\_SWNR\\_00022\]](#page-35-2) [\[TR\\_SWNR\\_00023\]](#page-36-1)

[\[TR\\_SWMG\\_00009\]](#page-17-1) [\[TR\\_SWMG\\_00011\]](#page-13-0) [\[TR\\_SWNR\\_00004\]](#page-22-0) [\[TR\\_SWNR\\_00006\]](#page-22-1)

[\[TR\\_SWMG\\_00009\]](#page-17-1) [\[TR\\_SWMG\\_00011\]](#page-13-0) [\[TR\\_SWNR\\_00004\]](#page-22-0) [\[TR\\_SWNR\\_00006\]](#page-22-1)

[\[TR\\_SWMG\\_00003\]](#page-12-3) [\[TR\\_SWMG\\_00004\]](#page-12-4) [\[TR\\_SWMG\\_00017\]](#page-12-5) [\[TR\\_SWNR\\_00059\]](#page-19-1)

[\[TR\\_SWMG\\_00010\]](#page-17-2) [\[TR\\_SWMG\\_00011\]](#page-13-0) [\[TR\\_SWMG\\_00012\]](#page-17-3) [\[TR\\_SWMG\\_00013\]](#page-17-4) [\[TR\\_SWMG\\_00014\]](#page-18-0) [\[TR\\_SWMG\\_00015\]](#page-18-1) [\[TR\\_SWMG\\_00016\]](#page-18-2) [\[TR\\_SWMG\\_00019\]](#page-18-3) [\[TR\\_SWNR\\_00005\]](#page-22-2) [\[TR\\_SWNR\\_00008\]](#page-23-4) [\[TR\\_SWNR\\_00026\]](#page-39-1) [\[TR\\_SWNR\\_00027\]](#page-39-2) [\[TR\\_SWNR\\_00029\]](#page-39-3) [\[TR\\_SWNR\\_00040\]](#page-48-1) [\[TR\\_SWNR\\_00041\]](#page-48-2) [\[TR\\_SWNR\\_00042\]](#page-48-3) [\[TR\\_SWNR\\_00043\]](#page-48-4) [\[TR\\_SWNR\\_00044\]](#page-41-0) [\[TR\\_SWNR\\_00051\]](#page-38-1) [\[TR\\_SWNR\\_00055\]](#page-41-1) [\[TR\\_SWNR\\_00056\]](#page-40-1) [\[TR\\_SWNR\\_00057\]](#page-40-2) [\[TR\\_SWNR\\_00062\]](#page-53-1) [\[TR\\_SWNR\\_00069\]](#page-42-1) [\[TR\\_SWNR\\_00070\]](#page-42-2) [\[TR\\_SWNR\\_00071\]](#page-42-3) [\[TR\\_SWNR\\_00072\]](#page-50-1) [\[TR\\_SWNR\\_00073\]](#page-49-0)

[\[TR\\_SWNR\\_00009\]](#page-29-2) [\[TR\\_SWNR\\_00010\]](#page-30-0) [\[TR\\_SWNR\\_00011\]](#page-30-1) [\[TR\\_SWNR\\_00013\]](#page-30-2) [\[TR\\_SWNR\\_00018\]](#page-30-3) [\[TR\\_SWNR\\_00066\]](#page-31-0)

[\[TR\\_SWNR\\_00019\]](#page-33-0) [\[TR\\_SWNR\\_00020\]](#page-33-1) [\[TR\\_SWNR\\_00034\]](#page-34-0) [\[TR\\_SWNR\\_00050\]](#page-34-1)

[\[TR\\_SWNR\\_00019\]](#page-33-0) [\[TR\\_SWNR\\_00058\]](#page-32-0)

[\[TR\\_SWNR\\_00001\]](#page-21-2) [\[TR\\_SWNR\\_00013\]](#page-30-2)

[\[TR\\_SWNR\\_00007\]](#page-22-3) [\[TR\\_SWNR\\_00035\]](#page-44-0) [\[TR\\_SWNR\\_00036\]](#page-47-2) [\[TR\\_SWNR\\_00048\]](#page-41-2)

[\[TR\\_SWNR\\_00003\]](#page-21-3) [\[TR\\_SWNR\\_00009\]](#page-29-2)

[\[TR\\_SWNR\\_00058\]](#page-32-0)

[\[TR\\_SWNR\\_00002\]](#page-21-1)

[\[TR\\_SWNR\\_00001\]](#page-21-2)

[\[TR\\_SWNR\\_00068\]](#page-31-2)

[\[TR\\_SWNR\\_00037\]](#page-57-1)

<span id="page-10-0"></span>**4 Requirements traceability**

<span id="page-10-1"></span>**[RS\_SWMG\_00001]** Distinguish Standardized vs not

<span id="page-10-4"></span>**[RS\_SWMG\_00006]** Model Elements names shall be

<span id="page-10-2"></span>**[RS\_SWMG\_00007]** Distinguish model elements of

<span id="page-10-5"></span>**[RS\_SWMG\_00010]** Model Element Names shall follow semantic rules

<span id="page-10-12"></span>**[RS\_SWMG\_00011]** Model Element Names are composed

<span id="page-10-15"></span>**[RS\_SWMG\_00012]** Semantic of Model Element Names

keywords

<span id="page-10-8"></span>**[RS\_SWMG\_00014]** Length restriction for short names of Identifiable

<span id="page-10-16"></span>**[RS\_SWMG\_00016]** Names shall allow to indicate if the

<span id="page-10-6"></span>**[RS\_SWMG\_00017]** Names shall follow the ISO 8855 for English naming.

<span id="page-10-7"></span>**[RS\_SWMG\_00030]** Use English as Standard Language for Names.

<span id="page-10-11"></span>**[RS\_SWMG\_00031]** No Architectural Information in Names

<span id="page-10-10"></span>**[RS\_SWMG\_00040]** Avoid sequences of underscores characters.

conditioned value

ARElement

self-explanatory

<span id="page-10-3"></span>**[RS\_SWMG\_00002]** Name shall reflect the purpose of the model element

quirements document [\[1\]](#page-6-1).

Requirements against this document are exclusively stated in the corresponding re-

The following table references the requirements specified in [\[1\]](#page-6-1) and provides informa-

tion about individual specification items that fulfill a given requirement.

standardized model elements of type

<span id="page-10-13"></span>**[RS\_SWMG\_00005]** Easy creation of names [\[TR\\_SWNR\\_00010\]](#page-30-0)

different model element suppliers

by arranging standardized keywords

shall allow variable number of

value is a direct measurement or a

<span id="page-10-9"></span>**[RS\_SWMG\_00039]** Avoid usage of Trailing underscores [\[TR\\_SWNR\\_00003\]](#page-21-3)

<span id="page-10-14"></span>**[RS\_SWMG\_00034]** Usage of Unique Keywords [\[TR\\_SWNR\\_00066\]](#page-31-0) [\[TR\\_SWNR\\_00067\]](#page-31-1)

5

11 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

**Requirement Description Satisfied by**

[\[TR\\_SWNR\\_00004\]](#page-22-0) [\[TR\\_SWNR\\_00011\]](#page-30-1)

[\[TR\\_SWNR\\_00001\]](#page-21-2) [\[TR\\_SWNR\\_00002\]](#page-21-1) [\[TR\\_SWNR\\_00003\]](#page-21-3) [\[TR\\_SWNR\\_00004\]](#page-22-0) [\[TR\\_SWNR\\_00005\]](#page-22-2) [\[TR\\_SWNR\\_00006\]](#page-22-1) [\[TR\\_SWNR\\_00007\]](#page-22-3) [\[TR\\_SWNR\\_00008\]](#page-23-4) [\[TR\\_SWNR\\_00009\]](#page-29-2) [\[TR\\_SWNR\\_00010\]](#page-30-0) [\[TR\\_SWNR\\_00011\]](#page-30-1) [\[TR\\_SWNR\\_00013\]](#page-30-2) [\[TR\\_SWNR\\_00017\]](#page-31-3) [\[TR\\_SWNR\\_00018\]](#page-30-3) [\[TR\\_SWNR\\_00019\]](#page-33-0) [\[TR\\_SWNR\\_00020\]](#page-33-1) [\[TR\\_SWNR\\_00022\]](#page-35-2) [\[TR\\_SWNR\\_00023\]](#page-36-1) [\[TR\\_SWNR\\_00026\]](#page-39-1) [\[TR\\_SWNR\\_00027\]](#page-39-2) [\[TR\\_SWNR\\_00029\]](#page-39-3) [\[TR\\_SWNR\\_00034\]](#page-34-0) [\[TR\\_SWNR\\_00035\]](#page-44-0) [\[TR\\_SWNR\\_00036\]](#page-47-2) [\[TR\\_SWNR\\_00037\]](#page-57-1) [\[TR\\_SWNR\\_00040\]](#page-48-1) [\[TR\\_SWNR\\_00041\]](#page-48-2) [\[TR\\_SWNR\\_00042\]](#page-48-3) [\[TR\\_SWNR\\_00043\]](#page-48-4) [\[TR\\_SWNR\\_00044\]](#page-41-0) [\[TR\\_SWNR\\_00048\]](#page-41-2) [\[TR\\_SWNR\\_00050\]](#page-34-1) [\[TR\\_SWNR\\_00051\]](#page-38-1) [\[TR\\_SWNR\\_00055\]](#page-41-1) [\[TR\\_SWNR\\_00056\]](#page-40-1) [\[TR\\_SWNR\\_00057\]](#page-40-2) [\[TR\\_SWNR\\_00058\]](#page-32-0) [\[TR\\_SWNR\\_00059\]](#page-19-1) [\[TR\\_SWNR\\_00062\]](#page-53-1) [\[TR\\_SWNR\\_00063\]](#page-20-1) [\[TR\\_SWNR\\_00064\]](#page-20-2) [\[TR\\_SWNR\\_00065\]](#page-20-3) [\[TR\\_SWNR\\_00066\]](#page-31-0) [\[TR\\_SWNR\\_00067\]](#page-31-1) [\[TR\\_SWNR\\_00068\]](#page-31-2) [\[TR\\_SWNR\\_00069\]](#page-42-1) [\[TR\\_SWNR\\_00070\]](#page-42-2) [\[TR\\_SWNR\\_00071\]](#page-42-3) [\[TR\\_SWNR\\_00072\]](#page-50-1) [\[TR\\_SWNR\\_00073\]](#page-49-0)

[\[TR\\_SWMG\\_00018\]](#page-36-0)

[\[TR\\_SWMG\\_00001\]](#page-12-6)

[\[TR\\_SWMG\\_00004\]](#page-12-4)

[\[TR\\_SWMG\\_00001\]](#page-12-6)

[\[TR\\_SWNR\\_00010\]](#page-30-0)

[\[TR\\_SWMG\\_00003\]](#page-12-3) [\[TR\\_SWMG\\_00004\]](#page-12-4) [\[TR\\_SWMG\\_00017\]](#page-12-5) [\[TR\\_SWNR\\_00022\]](#page-35-2)

[\[TR\\_SWNR\\_00003\]](#page-21-3) [\[TR\\_SWNR\\_00004\]](#page-22-0) [\[TR\\_SWNR\\_00005\]](#page-22-2) [\[TR\\_SWNR\\_00006\]](#page-22-1) [\[TR\\_SWNR\\_00007\]](#page-22-3) [\[TR\\_SWNR\\_00063\]](#page-20-1) [\[TR\\_SWNR\\_00064\]](#page-20-2) [\[TR\\_SWNR\\_00065\]](#page-20-3)

[\[TR\\_SWNR\\_00001\]](#page-21-2) [\[TR\\_SWNR\\_00002\]](#page-21-1) [\[TR\\_SWNR\\_00050\]](#page-34-1) [\[TR\\_SWNR\\_00063\]](#page-20-1) [\[TR\\_SWNR\\_00064\]](#page-20-2) [\[TR\\_SWNR\\_00065\]](#page-20-3)

4

**Requirement Description Satisfied by**

<span id="page-11-4"></span>**[RS\_SWMG\_00048]** Easy lookup of names in databases [\[TR\\_SWMG\\_00008\]](#page-15-1)

<span id="page-11-5"></span>**[RS\_SWMG\_00052]** Definition of Package Structure [\[TR\\_SWMG\\_00008\]](#page-15-1)

<span id="page-11-10"></span>**[RS\_SWMG\_00041]** Do not rely on uppercase/lowercase difference only.

<span id="page-11-12"></span>**[RS\_SWMG\_00049]** Support Identifiable already present

<span id="page-11-0"></span>**[RS\_SWMG\_00053]** Model shall be compliant to the Meta Model

<span id="page-11-6"></span>**[RS\_SWMG\_00054]** Provide guidelines how to resolve name conflicts

<span id="page-11-3"></span>**[RS\_SWMG\_00055]** Continuous Data Type resolution

<span id="page-11-2"></span>**[RS\_SWMG\_00056]** Standardized model elements shall

<span id="page-11-1"></span>**[RS\_SWMG\_00057]** Modeling Guide shall support the

<span id="page-11-9"></span>**[RS\_SWMG\_00062]** Naming Convention shall rule Short

construction.

<span id="page-11-11"></span>**[RS\_SWMG\_00059]** There shall be a single set of keywords

elements

should be a power of two

AUTOSAR methodology

Names and Long Names

not contain non standardized

<span id="page-11-7"></span>**[RS\_SWMG\_00060]** Applicability of Naming Convention [\[TR\\_SWNR\\_00059\]](#page-19-1)

<span id="page-11-8"></span>**[RS\_SWMG\_00061]** Naming convention shall be unique [\[TR\\_SWNR\\_00001\]](#page-21-2) [\[TR\\_SWNR\\_00002\]](#page-21-1)

**Table 4.1: Requirements Tracing**

12 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

in the MasterTable

<span id="page-12-0"></span>**5 Modeling Rules**

<span id="page-12-6"></span>**[TR\_SWMG\_00001] Compliance to Autosar Meta Model** *Upstream requirements:* [RS\\_SWMG\\_00053,](#page-11-0) [RS\\_SWMG\\_00057](#page-11-1)

Ex: Autosar\_AISpecification, Supplier1, Supplier2, OEM1

See document [\[2\]](#page-6-2) for AR Package categories classification.

[SWMG\\_00056](#page-11-2)

- continuous Data Type resolution should be a power of two.

<span id="page-12-2"></span>**5.1.1 Reuse of one interface for multiple ports**

<span id="page-12-5"></span>**[TR\_SWMG\_00017] Usage of AR Package category**

provider of the ARPackage, from what is not.c

**partnership**

elements handling.c

Recommendations:

Example:

<span id="page-12-1"></span>**5.1 Reuse of model element**

The reuse of interfaces is encouraged.

<span id="page-12-3"></span>**[TR\_SWMG\_00003] Usage of AR Package concept for SW-Cs**

*Upstream requirements:* [RS\\_SWMG\\_00001,](#page-10-1) [RS\\_SWMG\\_00007,](#page-10-2) [RS\\_SWMG\\_00056](#page-11-2)

*Upstream requirements:* [RS\\_SWMG\\_00001,](#page-10-1) [RS\\_SWMG\\_00007,](#page-10-2) [RS\\_SWMG\\_00056](#page-11-2)

dUse AR Package category to distinguish what is standardized, according to the

<span id="page-12-4"></span>**[TR\_SWMG\_00004] Separate packages for elements not defined by AUTOSAR**

*Upstream requirements:* [RS\\_SWMG\\_00001,](#page-10-1) [RS\\_SWMG\\_00007,](#page-10-2) [RS\\_SWMG\\_00055,](#page-11-3) [RS\\_-](#page-11-2)

dEach element not defined by the AUTOSAR partnership, shall be included in a AR Package different from the one officially released by AUTOSAR, i.e. the AR Package ShortName shall be changed (e.g. SUPPLIER1) and the category may be changed or not according to AR packages category classification and stakeholder specific standard

13 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

dUse AR Package concept for SW-C to distinguish different providers of SW-C.c

dModel shall be compliant to the Meta Model.c

The Temperature interface is used for the InsideTemperature port and OutsideTemper-

dDo not define different interfaces to implement variants. Define one interface that is independent on the variant and define several ports using this interface which are

Using one interface for multiple ports makes variant handling more understandable since the interfaces are not affected by the variant. Ports can be enabled or disabled

Gasoline spark ignition engine management systems know the concept of a slow path and a fast path for torque intervention. Current diesel systems do not know this dis-

• Define an interface TorqueInterventionSlow and an interface TorqueIntervention

• Define a port TorqeInterventionSlow with the interface TorqueInterventionSlow and a port TorqueInterventionFast with the interface TorqueInterventionFast.

• Define a port TorqueInterventionSlow and a port TorqueInterventionFast which

14 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

• In a diesel variant the TorqueInterventionSlow port and interface are ignored.

<span id="page-13-0"></span>**[TR\_SWMG\_00011] Independence of Interfaces definition from variants** *Upstream requirements:* [RS\\_SWMG\\_00002,](#page-10-3) [RS\\_SWMG\\_00006,](#page-10-4) [RS\\_SWMG\\_00010](#page-10-5)

ature port of a component type.

dependent on the variant.c

Example:

tinction.

Fast.

depending on the selected variant.

The following modeling is not recommended:

The following modeling is recommended:

• Define an interface TorqueIntervention1.

both have the interface TorqueIntervention1.

• In a diesel variant the TorqueInterventionSlow port is disabled.

**Figure 5.1: Re-use of PortInterfaces in Ports with variants.**

Please note that in the example, as result of variant handling approach, the two Com-

The Torque data type is used in the Data Elements of the interfaces MinimumTorqueAt

If the same port P (either RPort or PPort) of multiple ComponentPrototypes A1..n of the same ComponentType is connected to another ComponentPrototype B, the name of the ports should be constructed by concatenating the name of the connected Compo-

It is recommended to do the concatenation by means of a preposition (see chapter [6\)](#page-19-0)

Example: The "Washer" ComponentType has an RPort "Activation". There are three ComponentPrototypes of this type: "WasherFront", "WasherRear", and "WasherHeadlamp". The WiperWasherManager ComponentType should have separate PPorts that

15 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

ponentPrototypes are of the same ComponentType.

The reuse of data types is encouraged.

Clutch and MaximumTorqueAtClutch.

Example:

in the following order:

<span id="page-14-0"></span>**5.1.2 Reuse of one data type for multiple interfaces**

<span id="page-14-1"></span>**5.2 Use of multiple ComponentPrototypes**

nentPrototype A<sup>i</sup> and the name of the connected port P.

<Port name>+<Preposition>+[<ComponentPrototype name>]

are connected to the RPorts of the three ComponentPrototypes. These PPorts should have the names "ActivationOfWasherFront", "ActivationOfWasherRear", and "Activa-

**Figure 5.2: Ports of multiple ComponentPrototypes.**

dFunctional elements that belong together shall also be represented in the model to-

The AUTOSAR meta model provides several features to support clustering of model elements. For example, interfaces can contain multiple data elements, record data types and array data types can contain multiple elements. The use of structuring features

16 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

tionOfWasherHeadlamp".

<span id="page-15-0"></span>**5.3 Clustering**

gether.c

<span id="page-15-1"></span>**[TR\_SWMG\_00008] Clustering**

*Upstream requirements:* [RS\\_SWMG\\_00048,](#page-11-4) [RS\\_SWMG\\_00052](#page-11-5)

improves the structure and comprehensibility of the model.

<span id="page-16-0"></span>**5.3.1 Clustering through Sender Receiver Interfaces**

cation scenarios:

A) record data types,

B) array data types

If elements are clustered through Sender receiver Interfaces there is a choice between using three alternatives that have different behaviors and usually fit to different appli-

• elements of a record are transmitted atomically (in one block).

• elements of record data types can have different data types.

• elements of arrays are transmitted atomically (in one block),

• The data elements of interfaces are transmitted separately.

• Data elements of interfaces can have different data types.

**–** wheel dependent information that belong together,

• To C): data that belongs together with independent update times:

**–** axle dependant information that belong together,

**–** status and its value that belong together, e.g. for an actuator

**–** sending of dynamic configuration data, e.g. engine full-load curve, or retarder brake torque curve which may change when vehicle is driven, depending on temperature or altitude. This use case is common in commercial

**–** default for most signals, allows the system configurator most flexibility in

The advantage to use a record instead of an array data type is that a separate name

17 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

• all elements of an array have to use the same data type.

C) interfaces with multiple data elements.

Examples for usage of these three alternatives are:

**–** value(s) and their derivation(s).

scheduling communication.

vehicles J1939 bus protocol on CAN.

• To B): use an array data type

for each element is used.

• To A): use a record data type that includes the

<span id="page-17-0"></span>**5.4 Future extensibility**

ments.

**lowed**

project level.

new AUTOSAR releases.

the sequence number.c

number.c

*Upstream requirements:* [RS\\_SWMG\\_00010](#page-10-5)

*Upstream requirements:* [RS\\_SWMG\\_00010](#page-10-5)

*Upstream requirements:* [RS\\_SWMG\\_00010](#page-10-5)

It is often necessary to adapt and extend model elements to cope with new require-

Defining or standardizing elements named "Reserved" (or with other names indicating a project dependent solution) with undefined meaning as placeholders for future extensions would lead to non standardized elements when customization is performed at a

<span id="page-17-1"></span>**[TR\_SWMG\_00009] Placeholder model elements with undefined meaning not al-**

The following rules ensure forward compatibility of relevant model elements towards

<span id="page-17-2"></span>**[TR\_SWMG\_00010] Standardized Enumeration DataTypes names differentiation**

dIf a new application requires the modification of any attribute (Enumeration Values, Enumeration Value Names) of a standardized enumeration data type, the existing data type shall not be changed, but a new enumeration data type shall be created. The name of the new data type shall differ from the name of the original data type only in

<span id="page-17-3"></span>**[TR\_SWMG\_00012] Standardized Continuous Datatypes names differentiation**

dIf a new application requires the modification of any attribute (Resolution, Physical Limits, Offset, Unit) of a standardized continuous data type, the existing data type shall not be changed, but a new continuous data type shall be created. The name of the new data type shall differ from the name of the original data type only in the sequence

dIf a new application requires the modification of any attribute (number of elements, type of elements) of a standardized array data type, the existing data type shall not be changed, but a new array data type shall be created. The name of the new data type shall differ from the name of the original data type only in the sequence number.c

18 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

<span id="page-17-4"></span>**[TR\_SWMG\_00013] Standardized Array DataTypes names differentiation**

*Upstream requirements:* [RS\\_SWMG\\_00002,](#page-10-3) [RS\\_SWMG\\_00006](#page-10-4)

dPlaceholder model elements with undefined meaning are not allowed.c

<span id="page-18-0"></span>**[TR\_SWMG\_00014] Standardized Record Datatypes names differentiation**

dIf a new application requires the modification of any attribute (Number of Elements, Elements Name, Elements Type) of a standardized record data type, the existing data type shall not be changed, but a new record data type shall be created. The name of the new data type shall differ from the name of the original data type only in the

<span id="page-18-1"></span>**[TR\_SWMG\_00015] Standardized Sender-Receiver Interfaces names differentia-**

dIf a new application requires the modification of any attribute (number of data elements, name of the data elements, type of the data elements) of a standardized senderreceiver interface, the existing interface shall not be changed, but a new senderreceiver interface shall be created. The name of the new interface shall differ from

<span id="page-18-2"></span>**[TR\_SWMG\_00016] Standardized Client-Server Interfaces names differentiation**

dIf a new application requires the modification of any attribute (operation name, number of arguments, argument names, argument data types, argument in/out property) of a standardized client-server interface, the existing interface shall not be changed, but a new interface shall be created. The name of the new interface shall differ from the

<span id="page-18-3"></span>**[TR\_SWMG\_00019] Standardized PortPrototypeBlueprints names differentiation**

dIf a new application requires the modification of the name (shortname) of a standardized PortPrototypeBlueprint, or any change in the referenced elements (port interfaces, application data types, unit) the existing PortPrototypeBlueprint shall not be changed, but a new PortPrototypeBlueprint shall be created. The name (shortname) of the new PortPrototypeBlueprint shall differ from the name of the original PortPrototypeBlueprint only in the sequence number. Changes in the descriptive elements of the PortPrototypeBlueprint (description, longname, introduction) not necessary lead to a new version of the PortPrototypeBlueprint except when the meaning of the original element is

19 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

the name of the original interface only in the sequence number.c

name of the original interface only in the sequence number.c

*Upstream requirements:* [RS\\_SWMG\\_00010](#page-10-5)

*Upstream requirements:* [RS\\_SWMG\\_00010](#page-10-5)

*Upstream requirements:* [RS\\_SWMG\\_00010](#page-10-5)

*Upstream requirements:* [RS\\_SWMG\\_00010](#page-10-5)

sequence number.c

**tion**

modified.c

<span id="page-19-0"></span>**6 Naming Convention for AUTOSAR Model Elements**

This naming convention is applicable in any vehicle application domain of AUTOSAR.

The XML code which is shown in the document is compliant to the AUTOSAR schema

The Naming Convention defined in this document focus on defining rules for building

• attribute longName, derived from the abstract class MultilanguageReferrable

Attributes longName and shortName are common to all Autosar elements listed in [\[TR\\_SWNR\\_00059\]](#page-19-1). The concept of keyword abbreviation is rather closed to the key-

20 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

• attribute shortName, derived from to the abstract class Referrable

This section contains naming conventions for AUTOSAR model elements.

*Upstream requirements:* [RS\\_SWMG\\_00007,](#page-10-2) [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_SWMG\\_00060](#page-11-7)

dThe naming convention applies to the following Model Elements:

<span id="page-19-1"></span>**[TR\_SWNR\_00059] Scope of naming convention**

contents of three main Autosar metamodel elements

word class definition [9] and will be discussed in chapter [6.4.](#page-29-0)

• keywords and keywords abbreviations

• SwComponentTypes

• ApplicationDataTypes

• PhysicalDimensions

• PortPrototypeBlueprints

• PortInterfaces

• PortPrototypes

• DataPrototypes

• CompuMethods

• DataConstrs

• Keywords

c

xsd.

• Units

• SwComponentPrototypes

<span id="page-20-0"></span>**6.1 General Rules for Long Names**

even if its multiplicity is 0..1 in the Autosar MetaModel.c

"and", "or") shall be expressed by small letters.

dThe Usage of spaces between words shall be mandatory.c

known abbreviations should be used in long names.

brackets, e.g. "Application Interfaces, (AI)".

avoid the same long names for several entries

single line text.

c

dIn order to improve readability:

long names constructions:

Long Names constructions:

Usage of abbreviations:

According to [\[2\]](#page-6-2) Long Names (attribute longName) are targeted to humans readers and could be expressed in different languages. They contain the headline of the objects as

<span id="page-20-1"></span>**[TR\_SWNR\_00063] Mandatory Long Names in Application Inerfaces context**

dIn the context of Application Interfaces Domain longName is a mandatory attribute

<span id="page-20-2"></span>**[TR\_SWNR\_00064] Capital and lower letters in English Long Name construction**

• Articles (e.g. "a", "the"), Prepositions (e.g. "at", "by", "to") and Conjunctions (e.g.

*Upstream requirements:* [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_SWMG\\_00061,](#page-11-8) [RS\\_SWMG\\_00062](#page-11-9)

*Upstream requirements:* [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_SWMG\\_00061,](#page-11-8) [RS\\_SWMG\\_00062](#page-11-9)

• Every first word of a long name shall start with a capital letter.

• All other words in the text line shall start with a capital letter.

<span id="page-20-3"></span>**[TR\_SWNR\_00065] Usage of spaces in Long Name construction**

*Upstream requirements:* [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_SWMG\\_00061,](#page-11-8) [RS\\_SWMG\\_00062](#page-11-9)

Additionally some specific recommendations are strongly suggested when dealing with

• Abbreviations should be avoided as much as possible. If required, only well-

• Abbreviations for functionalities and systems should use the long name of the keywords (e.g. "ABS"). If the abbreviation is not very well known, put it into

• Long names should not contain tailing numbers/sequence number in order to

• The base of a long name should be the extended form of the short name.

21 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

• If present, all the abbreviations need to be explained in the description.

• Order of words may be changed and additional terms may be added. Single

• Maximal length of a long name should be limited to 80 characters, according to [\[2\]](#page-6-2). Exception: Long names of keywords follow different rules, see chapter [6.4.1.](#page-29-1)

In this chapter and in the rest of the document from now on, the term "name" refers to

*Upstream requirements:* [RS\\_SWMG\\_00017,](#page-10-6) [RS\\_SWMG\\_00030,](#page-10-7) [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_-](#page-11-8)

According to the rules for AUTOSAR XML files the short name has the type AR:IDENTIFIER (see document [\[3\]](#page-6-3)) and is restricted by the following regular expres-

*Upstream requirements:* [RS\\_SWMG\\_00014,](#page-10-8) [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_SWMG\\_00061,](#page-11-8) [RS\\_-](#page-11-9)

dA short name shall be between 1 and 128 characters long, shall begin with an alpha-

*Upstream requirements:* [RS\\_SWMG\\_00039,](#page-10-9) [RS\\_SWMG\\_00040,](#page-10-10) [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_-](#page-11-8)

dAs additional requirement to the MetaModel, underscores are not allowed in the short

Rules [\[TR\\_SWNR\\_00002\]](#page-21-1) and [\[TR\\_SWNR\\_00003\]](#page-21-3) lead to the following regular ex-

22 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

<span id="page-21-3"></span>**[TR\_SWNR\_00003] Forbidden usage of underscores in Short Names**

terms may be exchanged in order to increase understandability.

<span id="page-21-2"></span>**[TR\_SWNR\_00001] The language for the names shall be English**

[SWMG\\_00061,](#page-11-8) [RS\\_SWMG\\_00062](#page-11-9)

A model element name shows up as a SHORT-NAME in XML in, for example:

<span id="page-21-0"></span>**6.2 General Rules for Short Names**

dThe language for the names shall be English.c

<SHORT-NAME>MyName</SHORT-NAME>

<span id="page-21-1"></span>**[TR\_SWNR\_00002] Length of Short Names**

bet, and shall consists of alphabets and numbers.c

[SWMG\\_00062](#page-11-9)

[SWMG\\_00061](#page-11-8)

sion: [a-zA-Z][a-zA-Z0-9\_]{0,127}

"short name" only.

names.c

pression for short names:

[a-zA-Z][a-zA-Z0-9]{0,127}

<span id="page-22-0"></span>**[TR\_SWNR\_00004] Differentiation based on capitalization not allowed**

[SWMG\\_00054,](#page-11-6) [RS\\_SWMG\\_00061](#page-11-8) dWithin one name space ShortNames shall not differ in capitalization only.c

allowed name differentiation:

Short name 1: DoorLocked

Short name 2: doorLocked

generators, this general restriction is made.

<span id="page-22-1"></span>**[TR\_SWNR\_00006] Short Names meaning**

elements (ports, SWCs, data types,...).

Reasons for not using prefixes:

language APIs.

[SWMG\\_00061](#page-11-8)

dThe names of elements shall document their meaning or use.c

preprocessor.c

*Upstream requirements:* [RS\\_SWMG\\_00002,](#page-10-3) [RS\\_SWMG\\_00006,](#page-10-4) [RS\\_SWMG\\_00041,](#page-11-10) [RS\\_-](#page-11-6)

Do not distinguish names only from uppercase/lowercase format since the user can easily mix up names that differ only for capitalization. The following example lists not

<span id="page-22-2"></span>**[TR\_SWNR\_00005] Valid identifier in source code for C, C++ and C-preprocessor**

dA name must be usable as valid identifier in source code for C, C++ and C-

The rationale behind this rule is, that some of the names are used by code generators, especially the RTE generator, to produce source code symbols. Since it would be difficult to state for each individual name if and in which context it will ever be used by

*Upstream requirements:* [RS\\_SWMG\\_00002,](#page-10-3) [RS\\_SWMG\\_00006,](#page-10-4) [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_-](#page-11-8)

<span id="page-22-3"></span>**[TR\_SWNR\_00007] Usage of prefixes to identify kind of element not allowed**

dNo prefixes related to the kind of the element shall be used in the name of the model

• If we had any prefix for e.g. interfaces, prefixes would have to be defined for all

• Prefixes can be introduced by code generators for the identifiers of programming

• The information, whether some element is a Component, DataType, Interface,

23 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

*Upstream requirements:* [RS\\_SWMG\\_00031,](#page-10-11) [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_SWMG\\_00061](#page-11-8)

elements covered by this Naming Convention, listed in TR\_SWNR\_00059.c

• Shorter names, e.g. if it shows up in the RTE API in names as RTE\_...

etc., is already contained in the structure of the XML file.

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_SWMG\\_00061](#page-11-8)

<span id="page-23-0"></span>**6.3 Relation between Model Level and the Implementation Level**

This section describes the relation between the model level of AUTOSAR and the implementation level. A "model" in this chapter means an AUTOSAR model, i.e., an instance of the AUTOSAR meta model. "Implementation" means the realization of the model in a programming language, like C. For a more detailed explanation please

The RTE Specification [\[5\]](#page-6-5) contains rules on how to map model-level names to gener-

For example, an implementation-level name for a sender/receiver implicit write is cre-

This name is visible to the linker as an external identifier. MISRA [\[6\]](#page-6-6) rule 1.4 requires that the significant part of such a name shall not exceed 31 chars. Since AUTOSAR decided to allow a deviation from this rule, the size of the generated name can exceed 31. Taking into account that each single name from the model cannot exceed 128

<span id="page-23-4"></span>**[TR\_SWNR\_00008] Data type names shall conform to C/C++ names for typedefs**

dData type names in an AUTOSAR model shall conform to C/C++ names for typedefs

The following RTE requirements describe the mapping from modeling level to imple-

24 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

Rte\_IWrite\_<runnable-entity-name>\_<port-name>\_<data-element-name>

characters, the name given above could have as much as

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

10 + 1 + 128 + 1 +128 + 1 + 128 = 397 characters.

refers to AUTOSAR Methodology document [\[4\]](#page-6-4).

<span id="page-23-1"></span>**6.3.1 Length Restrictions**

ated as follows:

<span id="page-23-2"></span>**6.3.2 Data Types**

mentation level:

• SWS\_Rte\_1153

• SWS\_Rte\_3837

.

ated names on implementation-level.

(e.g. they shall not be C keywords).c

<span id="page-23-3"></span>**6.3.3 RTE rules of name mapping**

Such SWS\_Rte rules define the sequence in which model element ShortNames are

<span id="page-24-0"></span><sup>1</sup>The keywords and keyword abbreviations used in this example may not be consistent to the keyword

25 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

concatenated to obtain generated function names in the RTE C Code.

• ShortName of component type: Wshr

• ShortName of runnable entity: Monr

• ShortName of provide port: OutdT

• ShortName the data element: Val

Rte\_IRead\_Monr\_OutdT\_Val

Rte\_IRead\_Wshr\_Monr\_OutdT\_Val

• ShortName of the component prototype: WshrFrnt

• ShortName of sender-receiver interface of this port: T1

Examples of generated function names for rule SWS\_Rte\_3837:

Example:[1](#page-24-0)

list.

<span id="page-25-0"></span>**6.3.4 Components and Ports**

**Figure 6.1: Components And Ports**

The abstract SwComponentType cannot be instantiated, there can only be either a CompositionSwComponentType, a ParameterSwComponentType or a specialized in-

26 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

herited class of the AtomicSwComponentType class. See [\[7\]](#page-6-7) for more details.

Such AtomicSwComponentTypes encapsulate the implementation of their functionality and behavior and merely expose well-defined connection points, called PortPrototypes,

CompositionSwComponentType, which are SwComponentTypes as well, may be aggregated in further CompositionSwComponentTypes, and their purpose is to allow ex-

In a CompositionSwComponentType the SwComponentTypes are occurring in specific

SwComponentTypes names are local to an AR-Package therefore within an AR-Package there must not be two SwComponentTypes having the same name, i.e, the short-names shall be unique. This is explicitly required by RTE implementation since RTE generator rejects those configurations where multiple SwComponentTypes have

See document [\[7\]](#page-6-7) for detailed information on name space provided by Software Com-

The figure also shows that names of connected ports can be different (example: pp2

27 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

The figure above shows the scope of Components and Ports names.

the same short name (see [SWS\_Rte\_7190] in [\[5\]](#page-6-5) for more details)

Port names will appear in the RTE APIs, see RTE specifications [\[5\]](#page-6-5).

• SwComponentPrototypes within a CompositionSwComponentType

to the outside world.

The same applies for:

ponents.

isting software components aggregation.

roles which are called SwComponetPrototypes.

• PortPrototypes within a SwComponentType.

from Component3 connected to rp3 of Component2).

<span id="page-27-0"></span>**6.3.5 Sender Receiver Interfaces and Data Elements**

names.

be unique.

Interfaces.

**Figure 6.2: SenderReceiverInterfaces and Data Elements**

The figure above shows the scope of SenderReceiverInterfaces and Data Elements

Interface names are local to an AR-Package therefore within an AR-Package there must not be two Interfaces having the same name, i.e, the short-names shall be unique.

The same applies for Data Elements i.e. within an Interface, Data Element names shall

See document [\[7\]](#page-6-7) for detailed information on name space provided by Sender Receiver

28 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

Data Element names will appear in the RTE APIs, see RTE specifications [\[5\]](#page-6-5).

<span id="page-28-0"></span>**6.3.6 Client Server Interfaces, Operations, and Arguments**

**Figure 6.3: ClientServerInterfaces and Operations**

The figure above shows the scope of ClientServerInterfaces, Operations, and Argu-

Interface names are local to an AR-Package therefore within an AR-Package there must not be two Interfaces having the same name, i.e, the short-names shall be unique.

See document [\[7\]](#page-6-7) for detailed information on name space provided by Client Server

29 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

Data Element names will appear in the RTE APIs, see RTE specifications [\[5\]](#page-6-5).

ment names.

Interfaces.

The same applies for:

• Operations within a ClientServerInterface.

• Arguments within an Operation.

<span id="page-29-0"></span>**6.4 Usage of Keywords**

construction

shortNames

Example:

longName : Driver

the keyword abbreviations.c

abbrName: Drvr

Depending on its role in the component design, short names for component types, ports, port interfaces or data elements can make use of the predefined keywords and their abbreviations, which are described in more detail in [6.4.1.](#page-29-1) The advantage is, that

• shortName: represent the unique name of the keyword, it's not involved in name

• abbrName: specifies the abbreviated name of the keyword and it's used to build

• classification: describe the semantic field of the keyword (Mean-Environment-

If not differently specified in the rest of the document the term keyword will refer to the longName of the keyword, while the abbreviated name could be referred as "abbr

Usecases (shortName of ports using abbrName attribute): DrvrProf, DrvrDoorLockSt

dNo underscores shall be used to separate keyword abbreviations (abbrName attribute) in short names, because the RTE uses them to separate port names from Data Element names. Instead of underscores capital letters shall be used to separate

30 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

<span id="page-29-2"></span>**[TR\_SWNR\_00009] Invalid usage of underscores for keywords separation** *Upstream requirements:* [RS\\_SWMG\\_00011,](#page-10-12) [RS\\_SWMG\\_00040,](#page-10-10) [RS\\_SWMG\\_00054](#page-11-6)

• introduction: verbal description of the use case (not used at the moment)

Device, Action-PhysicalType, Condition-Qualifier, Index, Preposition)

this results in relatively short names with established meaning.

• longName: represent the long form of the keyword

• desc: represent the definition of the keyword

Name attribute" or "keyword abbreviation" as well.

Definition of keyword describing the driver of a vehicle

According to [\[8\]](#page-6-8) each keyword is described by the following attributes:

<span id="page-29-1"></span>**6.4.1 Keyword Composition Semantic Rules**

<span id="page-30-0"></span>**[TR\_SWNR\_00010] Building Short Names with Keywords**

[SWMG\\_00059](#page-11-11)

**ber, followed by lowercase letters or "-"**

Long Name of Keyword: "A-Pillar"

Examples: Keyword abbreviation (abbrName): "Apil",

abbreviations (abbrName attribute) are provided.c

Name attribute).c

letters or "-".c

*Upstream requirements:* [RS\\_SWMG\\_00005,](#page-10-13) [RS\\_SWMG\\_00011,](#page-10-12) [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_-](#page-11-11)

dShort names are composed by concatenating predefined keyword abbreviations (abbr

<span id="page-30-1"></span>**[TR\_SWNR\_00011] Each keyword shall start with an uppercase letter, or a num-**

dEach keyword shall start with an uppercase letter, or a number, followed by lowercase

dA keyword shall be a single English word or a multiplier prefix, such as "kilo", "giga" or "milli". To shorten the names within maximum allowed numbers of characters keyword

dA keyword abbreviation (abbrName attribute) shall not be a valid single English word unless the meanings of the keyword and the English word are the same. This avoids

The following example is not a valid short name, because non-abbreviated keywords are used: EngineSpd. The correct short name would be: EngN (N for rotational speed).

It could happen that some keywords which are different in their longName form need to be abbreviated in the same way, since different scientific or technical communities usually adopt well-know and wide accepted acronyms or abbreviations in their domain. These acronyms and abbreviations can be tha exactly the same, even if representing different contentsAccording to the definition of keyword class in [9] multiple meaning for keyword abbreviations can be handled by the following set of three rules (TR\_

31 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

*Upstream requirements:* [RS\\_SWMG\\_00011,](#page-10-12) [RS\\_SWMG\\_00041,](#page-11-10) [RS\\_SWMG\\_00054](#page-11-6)

<span id="page-30-2"></span>**[TR\_SWNR\_00013] English as language for Keywords definition**

<span id="page-30-3"></span>**[TR\_SWNR\_00018] Rule for keyword abbreviation definition**

*Upstream requirements:* [RS\\_SWMG\\_00011,](#page-10-12) [RS\\_SWMG\\_00054](#page-11-6)

potential misunderstanding while reading short names.c

SWNR\_00066, TR\_SWNR\_00067 andTR\_SWNR\_00068)

*Upstream requirements:* [RS\\_SWMG\\_00011,](#page-10-12) [RS\\_SWMG\\_00030,](#page-10-7) [RS\\_SWMG\\_00054](#page-11-6)

<span id="page-31-0"></span>**[TR\_SWNR\_00066] Defined attributes of Keywords in Application Interfaces con-**

dEach keyword shall have exactly one shortName, exactly one longName, exactly one

According to [\[2\]](#page-6-2) and [\[8\]](#page-6-8), if an Identifiable element is contained into another Identifiable element, the shortName of the contained Identifiable element shall be unique into the context of the Identifiable element that contains it (in this case Keywords are identifiable

If keywords share the same abbrName it is recommended to use abbrName plus index

<span id="page-31-2"></span>**[TR\_SWNR\_00068] Rule for shortNames keywords definition in case of multiple**

dIf a keyword abbreviation (attribute abbrName) is intended to have N different meanings, N keywords (elements belonging to the class Keyword) sharing the same value of abbrName attribute shall be present and each different meaning shall be described

shortName longName abbrName desc classification Ch (\*) Charge Ch .......... Condition/qualifier Ch1 (\*) Channel Ch .......... Condition/qualifier

tation preserving the uniqueness of the shortnames into the keywords package

<span id="page-31-3"></span>**[TR\_SWNR\_00017] Special Keywords as well-known acronyms**

(longName) shall be identical except for camelcase and adding "-".c

(\*) this example doesn't represent the current implementation but just one possible implemen-

dSome terms of common usage in the automotive environment cannot be expressed by a single English word. In such a case the abbreviation (abbrName) and the keyword

32 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

*Upstream requirements:* [RS\\_SWMG\\_00011,](#page-10-12) [RS\\_SWMG\\_00034,](#page-10-14) [RS\\_SWMG\\_00054](#page-11-6)

<span id="page-31-1"></span>**[TR\_SWNR\_00067] Multiple meanings through abbrName attribute**

As a consequence, each shortName shall be unique in the KeywordSet.

dTwo or more different keywords can share the same abbrName.c

desc, exactly one abbrName and exactly one classification.c

*Upstream requirements:* [RS\\_SWMG\\_00034,](#page-10-14) [RS\\_SWMG\\_00054](#page-11-6)

elements contained into the identifiable element KeywordSet)

*Upstream requirements:* [RS\\_SWMG\\_00034,](#page-10-14) [RS\\_SWMG\\_00054](#page-11-6)

into the corresponding keyword desc attribute.c

*Upstream requirements:* [RS\\_SWMG\\_00054](#page-11-6)

**text**

for the shortName.

**meanings**

Example:

It shall be a noun. It can be also a compound definition. Abbreviation or acronym cannot end with

Examples for Environment: Air, Ambient

or acronym cannot end with a digit.

Examples for Device: Accelerator, AcceleratorPedal,

The Action shall be a verb. The Physical Type shall be a noun. It can be also a compound. Abbreviation

Examples for Action: Move, Pull, Release, Lock,

Examples for Physical Type: Temperature, Speed

It shall be a noun or an adjective. It can be also a compound definition. Abbreviation or acronym

Examples for Qualifier: Request, Command, Status

Examples for Condition: Absolute, Old, New,

It shall be a number, a single character, or an

When used, it is always the last keyword in the

a digit.

Engine

Examples for Mean: Fuel

OpenClose, ShiftUp

cannot end with a digit.

adjective describing the part.

Examples for Index: BrakeSwitch1

AbsoluteEstimated,

sequence:

Examples: Keyword abbr.: "Abs", Long Name of Keyword: "ABS"

Keyword Keyword Abbreviation DefinitionEnglish

ABS Abs Antilock Braking System

Engine Eng Engine

As an exception for the long name definition, in case of terms of common usage and well known acronyms (mainly keywords belonging to the set of keywords ruled by TR\_ SWNR\_00017), the long name of the keyword can be expressed entirely by capital

**Table 6.1: Example of keywords abbreviation of common usage**

<span id="page-32-0"></span>**[TR\_SWNR\_00058] Semantic rules for readable and understandable names**

*Upstream requirements:* [RS\\_SWMG\\_00012,](#page-10-15) [RS\\_SWMG\\_00016,](#page-10-16) [RS\\_SWMG\\_00054](#page-11-6)

Semantic Field Name Description Rules and Examples

conditioning or modifying the Mean-Environment-

Environment-Device or Action-PhysicalType in terms of data flow, event issuing or expresses a particular condition of the signal in terms of numeric treatment, time validity, precision quality, location.

part of a logically structured information. Can be used to identify elements multiply instanced (index) or section of information.

5

33 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

Device.

Physical mean, environment. Define the element subject of Action-PhysicalType.

Keyword abbr.: "Nox", Long Name of Keyword: "NOx"

letters.

d

Sequence

1 Mean-Environment-

Device

2 *Action - Physical Type* Action or physical type

3 Condition- Qualifier Qualifies the Mean-

4 *Index* Identifies the signal as

Examples:

4

In order to build readable and understandable names, keywords shall be arranged according to semantic rules. Such rules define Semantic Fields that must be used in a defined sequence. All the predefined keywords and their corresponding keyword abbreviations are classified ac-

Semantic fields are concatenated according to the Sequence column numbering:

*Upstream requirements:* [RS\\_SWMG\\_00012,](#page-10-15) [RS\\_SWMG\\_00016,](#page-10-16) [RS\\_SWMG\\_00054](#page-11-6)

names can be built by using an arbitrary number of semantic fields.c

Mean-Environment-Device*Action-PhysicalType*Condition-Qualifier*Index* - this se-

dNone of the semantic fields are mandatory and semantic fields can be repeated, i.e.

dOnly keywords classified as Index shall start with a number. When used, Index field

Recommendation: if a semantic field contains more than one keyword they either have to be arranged in a natural English order or the most important keyword has to come

<span id="page-33-2"></span><sup>2</sup>The keywords and keyword abbreviations used in the examples of this chapter may not be consistent

34 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

:

Example: EngNAndPosn CoolgReqFromSteer

TqActAtClu

Semantic Field Name Description Rules and Examples

separating complex naming patterns made by several semantic fields

cording to the semantic fields. This is specified using the classification attribute.

5 *Preposition* Used for joining/

quence is called FieldBlock.

<span id="page-33-0"></span>**[TR\_SWNR\_00019] Sematic fields not mandatory**

<span id="page-33-1"></span>**[TR\_SWNR\_00020] Indexes start with number**

The following examples are valid short names[2](#page-33-2)

is always the last in the field block.c

*Upstream requirements:* [RS\\_SWMG\\_00012,](#page-10-15) [RS\\_SWMG\\_00054](#page-11-6)

Sequence

c

GearAct

Eng*N*

first.

Eng*N*Max

Example:

to the keyword list

Mirr*Move*Cmd

PedalBrake is not recommended, since "brake pedal" is a very well-known English

To increase readability of names, a list of predefined Prepositions is provided within the

However, the number of field blocks should be limited. It is encouraged to separate each field block by adding an appropriate preposition. This leads to the following nam-

Mean-Environment-Device*Action-PhysicalType*Condition-Qualifier*Index*Preposition

It's strongly recommended that each FieldBlock has a meaning independent of the

The interface with the description "Generic interface for total powertrain torque at wheels" can not be represented by "PtTqAtWhlsTot". The FieldBlock "WhlsTot" has not the intended meaning, because "Tot" relates to "Tq". Therefore, one of the possi-

dIf one or more prepositions are used to build a short name the most essential / important element has to be in the FieldBlock1. FieldBlocks that are following are refining

35 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

<span id="page-34-1"></span>**[TR\_SWNR\_00050] Order of FieldBlocks in case of usage of prepositions** *Upstream requirements:* [RS\\_SWMG\\_00012,](#page-10-15) [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_SWMG\\_00062](#page-11-9)

Portion of names separated by prepositions are called FieldBlocks:

FieldBlock1Preposition1FieldBlock2Preposition2...FieldBlockN.

The following example shows the usage of prepositions:

ble compliant solutions for the name is "PtTqTotAtWhls".

the before mentioned FieldBlock.c

Other examples of compound definitions where not all semantic fields are present:

BrakePedalStatus

term.

BrkPedlSwt*1*

*OpenCls*Req

AcvDamprSt

ing pattern:

Eng*N*AtGearTar

other FieldBlocks.

Example:

VehBodyAVertBasMeasd

standardized keyword list.

<span id="page-34-0"></span>**[TR\_SWNR\_00034] Arbitrary number of field blocks** *Upstream requirements:* [RS\\_SWMG\\_00012,](#page-10-15) [RS\\_SWMG\\_00054](#page-11-6) dAn arbitrary number of field blocks can be concatenated.c

. In one system package names have to be

TR\_SWNR\_00050 ensures that the names start with most essential information and

The following interface description: "Driver request torque limitation if accelerator and brake pedal pressed at the same time and implausibilities have occurred." would result in the following name: Drvr*TqLimn*ReqForBrkAccrPedlImpy1. The whole interface describes a driver torque limitation request. Therefore, DrvrTqLimnReq is the most

Naming a PortPrototype: MaximumEngine*Speed* causes a keyword sequence error: Condition-Qualifier keyword cannot precede Mean-Environment-Device keyword. The

The naming conventions apply to the ShortName (SHORT-NAME) attribute of the element. The element must be a specialization of Identifiable. The elements are referred to by their meta-model name. The names in brackets are the XML element names.

To come to a reasonable naming conventions, for each element the objectives of the

*Upstream requirements:* [RS\\_SWMG\\_00001,](#page-10-1) [RS\\_SWMG\\_00054,](#page-11-6) [RS\\_SWMG\\_00056](#page-11-2)

36 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

dAccording to [\[2\]](#page-6-2), chapter 3, below the root an ARPackage with LongName AU-TOSAR and ShortName AUTOSAR shall be placed. Everything inside the toplevel package AUTOSAR is released by the AUTOSAR partnership (see requirements RS\_SWMG\_00001, RS\_SWMG\_00056). The top-level package Long Name and ShortName AUTOSAR is reserved by the AUTOSAR partnership and

The following rules are defined for the standardized package structure:

end with very special details.

<span id="page-35-0"></span>**6.5 Model Elements**

convention are described first.

<span id="page-35-1"></span>**6.5.1 ARPackage (AR-PACKAGE)**

An ARPackage creates a name space[3](#page-35-3)

shall not be used elsewhere.c

<span id="page-35-3"></span><sup>3</sup>For a description of the name space concept see [\[3\]](#page-6-3).

unique. Packages can have sub-packages.

<span id="page-35-2"></span>• **[TR\_SWNR\_00022] ARPackage AUTOSAR**

important FieldBlock. Hence it is the first FieldBlock.

The following examples show incorrect names:

correct sequencing is: Engine*Speed*Maximum.

Example:

<span id="page-36-1"></span>• **[TR\_SWNR\_00023] Packages contained into ARPackage AUTOSAR**

dWithin this ARPackage "AUTOSAR" the following packages are contained

AISpecification, ApplicationDataTypes\_Blueprint, CompuMethods\_Blueprint, DataConstrs\_Blueprint, PortInterfaces\_Blueprint, PortPrototypeBlueprints\_ Blueprint, Collections\_Blueprint, KeywordSets\_Blueprint, ApplicationDataTypes\_ Example, BlueprintMappingSets\_Example, CompuMethods\_Example, Data Constrs\_Example, PortInterfaces\_Example, SwComponentTypes\_Example,

These rules define the standardized package structure for the defined elements of the M2 [REF] modeling level. According to requirement [\[RS\\_SWMG\\_00056\]](#page-11-2) the AU-

dOnly elements which are defined by the AUTOSAR partnership shall be added to this

The following figure shows an example for the resulting standardized package structure

37 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

*Upstream requirements:* [RS\\_SWMG\\_00001,](#page-10-1) [RS\\_SWMG\\_00054](#page-11-6)

PhysicalDimensions, Units, LifeCycleInfoSets, Systems.c

TOSAR package is a reserved name space.

<span id="page-36-0"></span>**[TR\_SWMG\_00018] Policy of names standardization** *Upstream requirements:* [RS\\_SWMG\\_00001,](#page-10-1) [RS\\_SWMG\\_00049](#page-11-12)

name space. These elements shall not be modified (see [\[2\]](#page-6-2))c

(ShortNames):

**Figure 6.4: AUTOSAR Package structure**

As recommendation, names of non standardized AUTOSAR packages should follow

**ARPackage Category** PhysicalDimensions **STANDARD** Units **STANDARD** LifeCycleInfoSets **STANDARD** DataConstrs\_Blueprint **BLUEPRINT** ApplicationDataTypes\_Blueprint **BLUEPRINT** CompuMethods\_Blueprint **BLUEPRINT** PortInterfaces\_Blueprint **BLUEPRINT** PortPrototypeBlueprints\_Blueprint **BLUEPRINT** KeywordSets\_Blueprint **BLUEPRINT** Collections\_Blueprint **BLUEPRINT** ApplicationDataTypes\_Example **EXAMPLE** BlueprintMappingSets\_Example **EXAMPLE** CompuMethods\_Example **EXAMPLE** 5

38 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

ARPackage AUTOSAR does not have a category, while its sub-packages do.

.

the general rules defined in chapter [6.4.1.](#page-29-1)

Categories of the sub-packages are set as follows:

4 PortInterfaces\_Example **EXAMPLE** SwComponentTypes\_Example **EXAMPLE** DataConstrs\_Example **EXAMPLE** Systems **EXAMPLE Table 6.2: Category of ARPackages**

<span id="page-38-1"></span>**[TR\_SWNR\_00051] Usage of sequence number in the Sender-Receiver Interfaces**

dThe interface name shall end with a sequence number to take into account the future

The rule [\[TR\\_SWNR\\_00051\]](#page-38-1) for interfaces is similar to [\[TR\\_SWNR\\_00044\]](#page-41-0) for data

**<DESC><L-2 L=**"EN"**>**This interface provides the actual voltage level as

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**BattU**</SHORT-NAME> <TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

A SenderReceiverInterface should be a reusable element. The name should be independent of its concrete usage by components and ports and should only reflect its

To allow reuse, the communication path (the indication of source or destination of ports

39 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

using the interface) should not be encoded in the interface name.

The following short names are bad examples for interface names:

<span id="page-38-0"></span>**6.5.2 SenderReceiverInterface (SENDER-RECEIVER-INTERFACE)**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**BattU1**</SHORT-NAME> <LONG-NAME><L-4 L=**"EN"**>**Battery Voltage**</L-4></LONG-NAME>**

ApplicationDataTypes"**>**U1**</TYPE-TREF>**

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

measured at the battery.**</L-2></DESC>**

**<IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**names**

types.

Example:

evolution of interfaces.c

**<SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS> </SENDER-RECEIVER-INTERFACE>**

Recommendations:

general purpose.

YawRateStdByEsc

YawRateStdBySecCtrlrYawRate

Objectives:

Rules:

Example:

used.

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

The interface name in this example shall be "YawRate1" and reused by two ports whose

dThe name shall reflect the content of the data. If no sensible name for the data element can be found and the interface is used to indicate a data transfer, it is

dIf the data element prototype contains no value information, but an operation, the name shall reflect the operation that is driven by the data element prototype.c

dIf the SenderReceiverInterface contains more than one data element prototype denoting the same operation, a "Mean-Environment-Device" keyword must be used to differentiate the operations. (Here "operation" is not used in the sense of

40 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

If no sensible name for the data element prototype can be found and the interface is used to indicate an operation, the name Oper (abbreviation of Operation) should be

names could be "YawRateStdByEsc" and "YawRateStdBySecCtrlrYawRate".

• Should only be significant relative to the SenderReceiverInterface.

<span id="page-39-0"></span>**6.5.3 VariableDataPrototype (VARIABLE-DATA-PROTOTYPE)**

• Shall be a unique name per SenderReceiverInterface.

<span id="page-39-1"></span>• **[TR\_SWNR\_00026] Name reflecting data content**

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

recommended to use the name Val (abbreviation of Value).c

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

<span id="page-39-3"></span>• **[TR\_SWNR\_00029] Multiple data denoting same operations** *Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**Val**</SHORT-NAME>**

ApplicationDataTypes"**>**T1**</TYPE-TREF>**

<span id="page-39-2"></span>• **[TR\_SWNR\_00027] Name reflecting operation**

Example: Cls (abbreviation of Close).

ClientServerInterface operations, but as an operation or action which is triggered by a SenderReceiver communication. "Operation" is also not identical to the

Remark: In the last two examples all keywords are classified as "Mean-

• Repeating the name of the enclosing interface in the name of the data element is allowed, but not recommended. Repetition of the name would result in redundant information and would reflect negatively in RTE generated function names (see chapter [6.3.3](#page-23-3) for an example of distribution of information between interface

The following classes are subclasses of the class ApplicationDataType in the AU-TOSAR meta model. Therefore, the naming convention applies also to these classes:

Environment-Device" so they can be arranged in any order

ApplicationPrimitiveDataType (APPLICATION-PRIMITIVE-DATA-TYPE)

<span id="page-40-1"></span>• **[TR\_SWNR\_00056] The name shall reflect the meaning of the type**

41 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

ApplicationRecordDataType (APPLICATION-RECORD-DATA-TYPE)

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6) dNo prefixes, such as "t\_" shall be used in the type name.c

dThe name shall reflect the meaning of the type.c

<span id="page-40-2"></span>• **[TR\_SWNR\_00057] Usage of prefixes not allowed**

ApplicationArrayDataType (APPLICATION-ARRAY-DATA-TYPE)

semantic field "Action".)c

TelegramTransmit TelgrmTx ExteriorLightDisplay ExtrLiDisp ParkingLightDisplay PrkgLiDisp

name and data element name).

<span id="page-40-0"></span>**6.5.4 ApplicationDataType**

UserTransmit UsrTx

Example:

Recommendations:

Rules:

<span id="page-41-1"></span>• **[TR\_SWNR\_00055] Information about array length not allowed in names**

<span id="page-41-0"></span>• **[TR\_SWNR\_00044] Usage of sequence number in the datatypes names**

i.e. names of such data types shall differ only for the sequence number.c

dNo numbers shall be used in an ApplicationArrayDataType name to specify its

dThe data type name shall end with a sequence number to take into account the future evolution. This rule shall also be applied to distinguish data types, which represent the same physical entity, but with different ranges or resolution

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

The rules TR\_SWNR\_00044 ensures the reusability of the data types.

*Upstream requirements:* [RS\\_SWMG\\_00031,](#page-10-11) [RS\\_SWMG\\_00054](#page-11-6)

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**U1**</SHORT-NAME> <LONG-NAME><L-4 L=**"EN"**>**Voltage 1**</L-4></LONG-NAME>**

**<DESC><L-2 L=**"EN"**>**Generic data type for voltage**</L-2></DESC>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

**<SW-INTENDED-RESOLUTION>**0.1**</SW-INTENDED-RESOLUTION> <UNIT-REF DEST=**"UNIT" **BASE=**"Units"**>**Volt**</UNIT-REF>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD" **BASE=**"CompuMethods"**>**U1**</COMPU**

**<DATA-CONSTR-REF DEST=**"DATA-CONSTR" **BASE=**"DataConstrs"**>**U1**</DATA-**

42 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

<span id="page-41-2"></span>• **[TR\_SWNR\_00048] No information about communication in names**

dTo allow reuse, the communication path shall not be encoded in the data type

length.c

Example:

Temperature1 T1

Temperature2 T2

Temperature3 T3

name.c

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**-METHOD-REF>**

**CONSTR-REF>**

**</SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-DATA-DEF-PROPS>**

Example XML:

<span id="page-42-0"></span>**6.5.5 CompuMethod (COMPU-METHOD)**

compuMethod creation)c

Examples:

scales required) **<COMPU-METHOD>**

**</COMPU-METHOD>**

**<COMPU-METHOD>**

2. LINEAR CompuMethod

ApplicationDataType} (mandatory)c

**<CATEGORY>**IDENTICAL**</CATEGORY>**

**<CATEGORY>**LINEAR**</CATEGORY>**

**<COMPU-PHYS-TO-INTERNAL> <COMPU-SCALES>**

COMPU-METHOD shortnames elements fullfill naming convention rules.

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

ing pattern: {shortName of Unit}Identcl (mandatory)c

Specific name patterns shall be followed in order to distinguish special use cases:

<span id="page-42-1"></span>• **[TR\_SWNR\_00069] Generic CompuMethod per Unit for category IDENTICAL**

dGeneric CompuMethod per Unit for category IDENTICAL shall follow the follow-

dGeneric CompuMethod per Unit for category LINEAR (to support reuse of CompuMethods for specific resolutions) shall follow the following pattern: {short Name of Unit}Lnr{sequence number} (mandatory after release 4.2.1 for new

dGeneric CompuMethod for category TEXTTABLE (typically used for enumeration types) shall follow the following pattern: {shortName of the corresponding

1. IDENTICAL CompuMethod (as it would be for float implementation, no compu

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**KelvinIdentcl**</SHORT-NAME>**

**<LONG-NAME><L-4 L=**"EN"**>**Kelvin Identical**</L-4></LONG-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**VoltLnr1**</SHORT-NAME>**

43 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

**<DESC><L-2 L=**"EN"**>**Generic data type for voltage**</L-2></DESC>**

**<UNIT-REF BASE=**"Units" **DEST=**"UNIT"**>**Kelvin**</UNIT-REF>**

**<LONG-NAME><L-4 L=**"EN"**>**Voltage 1**</L-4></LONG-NAME>**

**<UNIT-REF BASE=**"Units" **DEST=**"UNIT"**>**Volt**</UNIT-REF>**

<span id="page-42-2"></span>• **[TR\_SWNR\_00070] Generic CompuMethod per Unit for category LINEAR**

<span id="page-42-3"></span>• **[TR\_SWNR\_00071] Generic CompuMethod for category TEXTTABLE**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**25.2**</UPPER-LIMIT>**

**<DESC><L-2 L=**"EN"**>**0 = NotAcpt (Request not accepted.)**</L-2>**

**<DESC><L-2 L=**"EN"**>**1 = Acpt (Request accepted.)**</L-2></DESC>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</UPPER-LIMIT>**

**<COMPU-SCALE>**

**</COMPU-SCALE>**

3. TEXTTABLE CompuMethod (for Enumeration datatype)

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**AckSt1**</SHORT-NAME> <LONG-NAME><L-4 L=**"EN"**>**Acknowledge Status 1**</L-4></LONG-NAME>**

**<UNIT-REF BASE=**"Units" **DEST=**"UNIT"**>**NoUnit**</UNIT-REF>**

**<VT>**NotAcpt**</VT>**

**</COMPU-SCALES> </COMPU-PHYS-TO-INTERNAL>**

**<CATEGORY>**TEXTTABLE**</CATEGORY>**

**<COMPU-SCALE>**

**</COMPU-SCALE> <COMPU-SCALE>**

**</COMPU-SCALE>**

**</COMPU-SCALES> </COMPU-INTERNAL-TO-PHYS>**

ApplicationSwComponentType

**</COMPU-METHOD>**

Type:

**</DESC>**

**<COMPU-CONST>**

**</COMPU-CONST>**

**<COMPU-CONST>**

**</COMPU-CONST>**

**<VT>**Acpt**</VT>**

<span id="page-43-0"></span>**6.5.6 SwComponentType (COMPOSITION-SW-COMPONENT-TYPE)**

The naming convention applies to the following subclasses of the class SwComponent

44 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

**<COMPU-INTERNAL-TO-PHYS> <COMPU-SCALES>**

**</COMPU-METHOD>**

**<COMPU-METHOD>**

**<COMPU-RATIONAL-COEFFS> <COMPU-NUMERATOR> <V>**0**</V> <V>**1**</V> </COMPU-NUMERATOR> <COMPU-DENOMINATOR> <V>**0.1**</V> </COMPU-DENOMINATOR> </COMPU-RATIONAL-COEFFS>**

CompositionSwComponentType

ParameterSwComponentType

**ComponentTypes**

Recommendations:

VehicleSpeed VehSpd

WiperWasher WiprWshr

**<PORTS>**

VehicleMotionDemand VehMtnDmd

**<COMPOSITION-SW-COMPONENT-TYPE>**

**<P-PORT-PROTOTYPE>**

**TREF> </P-PORT-PROTOTYPE>**

**<P-PORT-PROTOTYPE>**

**<SHORT-NAME>**KeyPad**</SHORT-NAME>**

Examples

Objectives:

Rules

SensorActuatorSwComponentType

• Classification of components

• Avoid name clashes within the package

• Not for component prototypes (see [6.5.7\)](#page-46-0)

• The name should be understandable.

<span id="page-44-0"></span>• **[TR\_SWNR\_00035] Prefixes referring specific domains not allowed for Sw**

dUsing a prefix to indicate the application domain (such as powertrain, body,

• Use a noun or concatenation of nouns. Example SensorSpeed SnsrSpd

*Upstream requirements:* [RS\\_SWMG\\_00031,](#page-10-11) [RS\\_SWMG\\_00054](#page-11-6)

Example (to shorten the example, some lines have been removed):

**<SHORT-NAME>**DrvrDoorKeyPad**</SHORT-NAME>**

**<SHORT-NAME>**KeyPadOfLidRe**</SHORT-NAME>**

**<!--...some ports skipped-->**

from the driver door key pad**</L-2></DESC>**

**<LONG-NAME><L-4 L=**"EN"**>**Driver Door Keypad**</L-4></LONG-NAME> <DESC><L-2 L=**"EN"**>**Request to activate central locking master

**<LONG-NAME><L-4 L=**"EN"**>**Rear Lid Keypad**</L-4></LONG-NAME>**

45 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=** "PortInterfaces\_Blueprint"**>**LockgCenReq1**</PROVIDED-INTERFACE-**

chassis) of the SwComponentType is not allowed.c

**<DESC><L-2 L=**"EN"**>**Request to activate central locking master on

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=** "PortInterfaces\_Blueprint"**>**LockgCenReq1**</PROVIDED-INTERFACE-**

the rear lid from lid key pad**</L-2></DESC>**

**<LONG-NAME><L-4 L=**"EN"**>**KeyPadManager**</L-4></LONG-NAME>**

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE" **BASE=**" SwComponentTypes\_Example"**>**KeyPadMgr**</TYPE-TREF>**

**<P-PORT-IN-COMPOSITION-INSTANCE-REF>**

**</P-PORT-IN-COMPOSITION-INSTANCE-REF>**

**<OUTER-PORT-REF DEST=**"P-PORT-PROTOTYPE" **BASE=**"

**Figure 6.5: Example of SwComponentType**

46 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE " **BASE=**"SwComponentTypes\_Example"**>**KeyPad/

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE" **BASE =**"SwComponentTypes\_Example"**>**KeyPadMgr/ DrvrDoorKeyPad**</TARGET-P-PORT-REF>**

KeyPadMgr**</CONTEXT-COMPONENT-REF>**

SwComponentTypes\_Example"**>**KeyPad/DrvrDoorKeyPad**</OUTER-**

**<DESC><L-2 L=**"EN"**>**Key Pad Manager**</L-2></DESC>**

**TREF> </P-PORT-PROTOTYPE>**

**<SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE>**

**<DELEGATION-SW-CONNECTOR>**

**<SHORT-NAME>**KeyPadMgr**</SHORT-NAME>**

**<SHORT-NAME>**delcon\_0**</SHORT-NAME>**

**<INNER-PORT-IREF>**

**</INNER-PORT-IREF>**

**PORT-REF> </DELEGATION-SW-CONNECTOR>**

**<!-- ... some delegation ports skipped -->**

**</PORTS> <COMPONENTS>**

**</COMPONENTS> <CONNECTORS>**

**</CONNECTORS>**

**</COMPOSITION-SW-COMPONENT-TYPE>**

Even if not in the scope of this document, it's important to know that the top level element of an AUTOSAR System Description is represented by the System element. The System description defines five major elements: Topology, Software, Communication,

With respect to [\[9\]](#page-6-9) and [\[7\]](#page-6-7), in AUTOSAR, Software Components can either be atomic or may consist of a composition of other Software Components and CompositionSw ComponentType. In order to assemble non-trivial applications from AUTOSAR components, such compositions can be built up hierarchically, until the outermost Composition

The System element directly aggregates the root software composition, containing all

This element is not required when the System description is used for a network-only

Moreover, for the purpose of this document the System element always references the highest level of SW Composition, called TopLv (Top Level), and can be modeled just

**<PACKAGE-REF DEST=**"AR-PACKAGE"**>**/SWCModelingGuide\_Examples**</PACKAGE-**

**<SOFTWARE-COMPOSITION-TREF BASE=**"SwComponentTypes" **DEST=**"

47 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

COMPOSITION-SW-COMPONENT-TYPE"**>**TopLvl**</SOFTWARE-COMPOSITION-**

<span id="page-46-0"></span>**6.5.7 System (SYSTEM)**

use-case.

**<AR-PACKAGE>**

**<REFERENCE-BASES>**

**REF>**

**</REFERENCE-BASES>**

**<SYSTEM>**

**</SYSTEM>**

**</ELEMENTS>**

**</AR-PACKAGE>**

**<ELEMENTS>**

**<REFERENCE-BASE>**

**</REFERENCE-BASE>**

**TREF>**

once.

Mapping and Mapping, Constraints.

SwComponentType forms a kind of top-level composition.

**<SHORT-NAME>**Systems**</SHORT-NAME> <CATEGORY>**EXAMPLE**</CATEGORY>**

**<SHORT-NAME>**System**</SHORT-NAME>**

**<ROOT-SOFTWARE-COMPOSITIONS>**

**</ROOT-SOFTWARE-COMPOSITIONS>**

**<CATEGORY>**SYSTEM\_DESCRIPTION**</CATEGORY>**

**<ROOT-SW-COMPOSITION-PROTOTYPE> <SHORT-NAME>**TopLvl**</SHORT-NAME>**

**</ROOT-SW-COMPOSITION-PROTOTYPE>**

software components in the System in a hierarchical structure.

**<SHORT-LABEL>**SwComponentTypes**</SHORT-LABEL>**

<span id="page-47-0"></span>**6.5.8 SwComponentPrototype (SW-COMPONENT-PROTOTYPE)**

*Upstream requirements:* [RS\\_SWMG\\_00031,](#page-10-11) [RS\\_SWMG\\_00054](#page-11-6)

chassis) of the SwComponentPrototype is not allowed.c

multiple SwComponentPrototypes is given in sectio[n5.2.](#page-14-1)

**<SHORT-NAME>**MgrOfMirrAdjAutReqByUsr**</SHORT-NAME>**

<span id="page-47-1"></span>**6.5.9 PortPrototype (P-PORT-PROTOTYPE, R-PORT-PROTOTYPE)**

faces. Please refer to document [\[7\]](#page-6-7) for such compatibility rules.

requests - memory recall.**</L-2></DESC>**

**>**MgrOfMirrAdjAutReqByUsr**</TYPE-TREF>**

• avoid name clashes within the composition

These names are not used within the API to the RTE.

of each component type):

Rules:

• classification of components

**ComponentPrototypes**

Recommendations:

Example: DoorLe, DoorRi

**<SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE>**

**/L-4></LONG-NAME>**

• unique name per component

Example:

Objectives:

Objectives of naming conventions for component prototypes (which are the instances

<span id="page-47-2"></span>• **[TR\_SWNR\_00036] Prefixes referring specific domains not allowed for Sw**

dUsing a prefix to indicate the application domain (such as powertrain, body,

• The name should be understandable. In case a composition contains more than one instance of the same component type, the prototype name should reflect the role of this specific instance in the composition. An example on how to name

**<LONG-NAME><L-4 L=**"EN"**>**ManagerOfMirrorAdjustmentAutomaticRequestByUser**<**

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE" **BASE=**"SwComponentTypes"

**<DESC><L-2 L=**"EN"**>**Component treating the Automatic mirror movement

• should only be significant relative to the SW component (e.g. left, right etc.)

PortProtoypes can be connected as long as they are typed with compatible PortInter-

48 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

Example:

Short-Name: EmgyLockg

**</L-2></DESC>**

**<SHORT-NAME>**EmgyLockg**</SHORT-NAME>**

**<LONG-NAME><L-4 L=**"EN"**>**Emergency Locking**</L-4></LONG-NAME>**

<span id="page-48-1"></span>• **[TR\_SWNR\_00040] Formulas containing "x to power of 2"** *Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

<span id="page-48-2"></span>• **[TR\_SWNR\_00041] Formulas containing "x to power of 3"** *Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

contain "Sqd" (abbreviation of keyword "Squared").c

contain "Cubd" (abbreviation of keyword "Cubed").c

<span id="page-48-4"></span>• **[TR\_SWNR\_00043] Formulas containing division**

shall contain ToPwrOf<number>.c

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**" PortInterfaces"**>**LockUnlckReq1**</REQUIRED-INTERFACE-TREF>**

**<DESC><L-2 L=**"EN"**>**User request for emergency locking in case of danger.

dIf the unit is a formula containing "x to the power of 2" the short name shall

dIf the unit is a formula containing "x to the power of 3" the short name shall

dIf the unit is a formula containing "x to the power of number >3" the short name

dIf the unit is a formula containing a division the short name shall contain "Per"c

49 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

<span id="page-48-3"></span>• **[TR\_SWNR\_00042] Formulas containing "x to power greater than 3"**

**<R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

<span id="page-48-0"></span>**6.5.10 Units (UNIT)**

• Shall be unique.

Objectives:

Rules:

<span id="page-49-0"></span>• **[TR\_SWNR\_00073] Special characters in Display Names** *Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

special characters shall be applied:c

multiplication \* division / square ˆ2 cubic ˆ3 square root ˆ(1/2) cubic root ˆ(1/3) x root ˆ(1/x) y/x root ˆ(y/x) Micro µ Percent % Per mil ‰ Ohm Ω No unit - Opening Bracket ( Closing Bracket )

**<SHORT-NAME>**NwtPerMtr**</SHORT-NAME>**

**<DISPLAY-NAME>**N/m**</DISPLAY-NAME>**

**<FACTOR-SI-TO-UNIT>**1**</FACTOR-SI-TO-UNIT>**

**<SHORT-NAME>**MtrPerSecCubd**</SHORT-NAME>**

**<DISPLAY-NAME>**m/s^3**</DISPLAY-NAME>**

**<FACTOR-SI-TO-UNIT>**1**</FACTOR-SI-TO-UNIT>**

derivative of displacement.**</L-2></DESC>**

meaning

Examples: **<UNIT>**

**</UNIT>**

**<UNIT>**

dTo describe formula expressions in Display names of Units, the following list of

Use

• Recommendation: it's recommended to use brackets in specific order to clearly identify physical meanings in Display Names of Units. Example: Instead of writing J/Kg\*K, we recommend to write (J/Kg)\*K or (J\*K)/Kg, based on the physical

**<DESC><L-2 L=**"EN"**>**surface tension (derived from SI units)**</L-2></DESC>**

**<LONG-NAME><L-4 L=**"EN"**>**Newton Per Meter**</L-4></LONG-NAME>**

**<PHYSICAL-DIMENSION-REF DEST=**"PHYSICAL-DIMENSION" **BASE=**" PhysicalDimensions"**>**M1TiNeg2**</PHYSICAL-DIMENSION-REF>**

**<PHYSICAL-DIMENSION-REF DEST=**"PHYSICAL-DIMENSION" **BASE=**"

PhysicalDimensions"**>**Len1TiNeg3**</PHYSICAL-DIMENSION-REF>**

50 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

**<LONG-NAME><L-4 L=**"EN"**>**Meter Per Second Cubed**</L-4></LONG-NAME>**

**<DESC><L-2 L=**"EN"**>**jerk (derived from SI units), also called jolt (esp. in British English), surge or lurch, is the rate of change of acceleration; more precisely, the derivative of acceleration with respect to time, the second derivative of velocity, or the third

**</UNIT>**

<span id="page-50-0"></span>**6.5.11 Physical Dimensions**

be guaranteed, specific indexes can be used.

The following grammar shall be used:

dThe following grammar shall be used:

PhysDim :: Len | M | Ti | I | T | Amnt | Lumi

Longnames shall describe physical meaning.c

**<SHORT-NAME>**Len2M1TiNeg2**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Torque**</L-4>**

**<LENGTH-EXP>**2**</LENGTH-EXP> <MASS-EXP>**1**</MASS-EXP>**

shortname: "Len2M1TiNeg2" for torque

Dim :: {PhysDim}(Neg){Number}

Index: 1, 2, 3, 4, 5, 6, 7, ...

created according the needs.

Examples

Ex 1: Unit: Nm

longname : Torque

**<PHYSICAL-DIMENSION>**

**<LONG-NAME>**

**</LONG-NAME>**

Physical Dimensions are used to entirely describe and classify elements inside the Units Package. Each unit's physical dimension is represented as generic combination of 7 base physical quantities: electrical current, luminous intensity, time, mass, amount

The short name of a physical dimension is built as a sequence of keywords expressing the seven basic physical quantities with corresponding numbers expressing correct exponents. Physical quantities whose exponents are equal to 0 are not mentioned in the short name of the physical dimension.In specific cases in which uniqueness must

Ex 1: existing "Len1TiNeg1" remains unchanged and then "Len1TiNeg1\_1" could be

51 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

of substance, thermodynamic temperature, length , with specific exponents.

<span id="page-50-1"></span>**[TR\_SWNR\_00072] Long and short name of Physical Dimensions**

Ex 2: "Len2M1TiNeg2" for torque and "Len2M1TiNeg2\_1" for Energy

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

ShortNamePhysDimension : ({Dim}\* | NoDimension)(\_{Index})

**<TIME-EXP>**-2**</TIME-EXP>**

shortname: "Len2M1TiNeg2\_1" for energy

**<L-4 L=**"EN"**>**Energy**</L-4>**

**<LENGTH-EXP>**2**</LENGTH-EXP> <MASS-EXP>**1**</MASS-EXP> <TIME-EXP>**-2**</TIME-EXP>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY> <SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**TEXTTABLE**</CATEGORY> <COMPU-INTERNAL-TO-PHYS>**

> **<COMPU-SCALES> <COMPU-SCALE>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SHORT-NAME>**Len2M1TiNeg2\_1**</SHORT-NAME>**

modeled by using a DataType and a CompuMethod.

There is no explicit support for enumeration types in the metamodel. Enumerations are

**<DESC><L-2 L=**"EN"**>**It represents the selection of the interval time or the speed of the wiper requested by the user. The exact timings and wipe speeds are not standardized and need therefore to be parameterized.**</L**

> **<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS> <COMPU-METHOD-REF DEST=**"COMPU-METHOD" **BASE=**"CompuMethods"**>**

**<DATA-CONSTR-REF DEST=**"DATA-CONSTR" **BASE=**"DataConstrs"**>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**UsrReqForWipg1**</SHORT-NAME> <LONG-NAME><L-4 L=**"EN"**>**User Request For Wiping**</L-4></LONG-NAME>**

UsrReqForWipg1**</COMPU-METHOD-REF>**

UsrReqForWipg1**</DATA-CONSTR-REF>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**UsrReqForWipg1**</SHORT-NAME> <LONG-NAME><L-4 L=**"EN"**>**User Request For Wiping**</L-4></LONG-NAME>**

52 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

**</PHYSICAL-DIMENSION>**

Ex 2: Unit : Joule

longname : Energy

**<PHYSICAL-DIMENSION>**

**<LONG-NAME>**

**</LONG-NAME>**

**</PHYSICAL-DIMENSION>**

<span id="page-51-0"></span>**6.5.12 Enumerations**

**-2></DESC>**

**<COMPU-METHOD>**

Example:

**<DESC><L-2 L=**"EN"**>**4 = UsrReqForWipgSpdHi**</L-2></DESC> <LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**4**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**4**</UPPER-LIMIT> <COMPU-CONST><VT>**UsrReqForWipgSpdHi**</VT></COMPU-CONST>**

**<DESC><L-2 L=**"EN"**>**2 = UsrReqForWipgIntl**</L-2></DESC> <LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**2**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**2**</UPPER-LIMIT> <COMPU-CONST><VT>**UsrReqForWipgIntl**</VT></COMPU-CONST>**

**<DESC><L-2 L=**"EN"**>**3 = UsrReqForWipgSpdLo**</L-2></DESC> <LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**3**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**3**</UPPER-LIMIT> <COMPU-CONST><VT>**UsrReqForWipgSpdLo**</VT></COMPU-CONST>**

**<DESC><L-2 L=**"EN"**>**0 = UsrReqForWipgOff**</L-2></DESC> <LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</UPPER-LIMIT> <COMPU-CONST><VT>**UsrReqForWipgOff**</VT></COMPU-CONST>**

**<DESC><L-2 L=**"EN"**>**1 = WipgStrikeSngReqByUsr**</L-2></DESC> <LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</UPPER-LIMIT>**

**<COMPU-CONST><VT>**WipgStrikeSngReqByUsr**</VT></COMPU-CONST>**

In the Application Domain, but not only, a common use case is representing by the existence of two or more enumeration datatypes sharing the same enumeration label

In order to allow the definition of different enumeration datatypes sharing the same enumeration labels but with different point range, the RTE layer provides a specific

This is also necessary in order to handle enumeration constants supplied by Basic Software modules which all use their own prefix convention. Such Enumeration constant

53 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

mechanism to solve configuration errors that otherwise would arise.

names have to be unique in the whole AUTOSAR system.

**</COMPU-SCALE> <COMPU-SCALE>**

**</COMPU-SCALE> <COMPU-SCALE>**

**</COMPU-SCALE> <COMPU-SCALE>**

**</COMPU-SCALE> <COMPU-SCALE>**

**</COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-METHOD>**

with different value:

e.g:

**</COMPU-INTERNAL-TO-PHYS>**

enum datatype CluSt1 defines Opend = 0

enum datatype LockSt2 defines Opend = 1

Skipping implementation details of the RTE layer (please see [\[5\]](#page-6-5)), it can be resumed that before generating the final code the RTE combines some specific information coming from the CompuMethod used for the enumeration datatype definition and other specific information derived from the set of data that each SW-C declares to use.

All these information guarantee the uniqueness of the enumeration labels into the software architecture. If the set of information required by the RTE is not complete, the

While modeling a ClientServerInterface, names for the following attributes shall be also

<span id="page-53-1"></span>• **[TR\_SWNR\_00062] Usage of sequence number in the Client-Server Inter-**

dThe interface name shall end with a sequence number to take into account the

• The name of OperationPrototype attribute shall follow rule [\[TR\\_SWNR\\_00029\]](#page-39-3) in

• The name of ArgumentPrototype attribute shall follow all the rules in place for

• A ClientServerInterface should be a reusable element. The name of interface should be independent of its concrete usage by components and ports and

• To allow reuse, the communication path (the indication of source or destination of

• The name of ArgumentPrototype attribute should follow all the recommendation

• The name of OperationPrototype attribute should start with a keyword classified

54 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

ports using the interface) shall not be encoded in the interface name.

RTE generator shall reject this input as an invalid configuration.

<span id="page-53-0"></span>**6.5.13 ClientServerInterface (CLIENT-SERVER-INTERFACE)**

*Upstream requirements:* [RS\\_SWMG\\_00010,](#page-10-5) [RS\\_SWMG\\_00054](#page-11-6)

defined:

Rules:

• OperationPrototype

• ArgumentPrototype

**faces names**

Recommendations:

future evolution of interfaces.c

VariableDataPrototype (see [6.5.3\)](#page-39-0)

should only reflect its general purpose.

as "Action / Physical Type"

Example for OperationPrototype:

in place for VariableDataPrototype (see [6.5.3\)](#page-39-0)

place for VariableDataPrototype (see [6.5.3\)](#page-39-0)

Short-Name: SetEveSt

Objectives:

Example:

**<DATA-CONSTR>**

**</DATA-CONSTR>**

face (see chapter [6.5.2\)](#page-38-0) apply.

(see chapter [6.5.3\)](#page-39-0) apply.

**<DATA-CONSTR-RULES> <DATA-CONSTR-RULE> <INTERNAL-CONSTRS>**

**</INTERNAL-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES>**

each AUTOSAR level, please refer to [\[8\]](#page-6-8))

<span id="page-54-2"></span>**6.5.16 DataConstrs (DATA-CONSTRS)**

<span id="page-54-0"></span>**6.5.14 ParameterInterface (PARAMETER-INTERFACE)**

To this model element, same rules and recommendations as for SenderReceiverInter-

To this model element, same rules and recommendations as for VariableDataPrototype

<span id="page-54-1"></span>**6.5.15 ParameterDataPrototype (PARAMETER-DATA-PROTOTYPE)**

• Should only be significant relative to the ParameterInterface.

DATA-CONSTRS shortname elements fullfill naming convention rules..

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</UPPER-LIMIT>**

<span id="page-54-3"></span>**6.5.17 Blueprintable Elements in Application Interfaces Domain**

This blueprint mechanism is mainly based on three entities :

expand model elements starting from a well defined model elements base.

AUTOSAR metamodel provides and supports mechanism to allow users to create and

Its goal is to provide the possibility of deriving elements with enhancing features and attributes that can be used in different contexts (e.g series projects).(for more details and for a complete definition of Blueprint mechanism and meta model UML classes at

55 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**Flg1**</SHORT-NAME>**

• Shall be a unique name per ParameterInterface.

• Blueprint: acts as the predefinition of the element. Basically it follows the same

acts as the element which was derived from the Blueprint. These elements are

• Blueprint Mapping: acts as a reference between blueprints and their derived elements. The main purpose of this blueprint mapping is the ability to validate for

Focusing on the Application Interfaces domain the goal is to promote the reuse of

Blueprintable elements are collected into a sort of stand alone elements library from which derived elements (for example PortPrototypes) can be created, refined and

Blueprintable elements have no impact on the AUTOSAR RTE level (impact covered

There are different types of Blueprintable elements in the Application Interface domain.

In the scope of Application Interfaces, the general rules for compliance of blueprint and

Derived elements from blueprint are allowed to change longName, desc (description) and introduction attributes, while a specific attribute, called namePattern is specified if the shortName, respectively a symbol, is not fixed but intended to be defined when

The shortName of the derived obiects shall follow the pattern defined in namePattern

The complete syntax used by the namePattern attribute is defined in [\[8\]](#page-6-8) and it will not

56 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

derived from blueprints mainly by copy and refine. This "refine" may add

each derived elements that they conform the the blueprint.

They are collected into different packages categorized as BLUEPRINT:

model elements outside the scope of SwComponentType.

structure as the derived elements.

• Blueprinted Element:

further attribute values'

plugged into SWComponentsProtoTypes.

by derive prototype elements)

• ApplicationDataTypes

• PortPrototypeBlueprints

blueprinted elements are strictly followed [\[8\]](#page-6-8).

objects are derived from blueprints (e.g. in series projects).

• DataConstrs

• CompuMethods

• PortInterfaces

• Keywords

• Collections

be reported here in detail.

attribute.

Nevertheless since this syntax nearly leads to any possible solution for building short Names, it's strongly suggested that it's used to stick with rules for shortName construc-

Even if no obligatory pattern is defined and the value of the attribute is 'anyName', the

• Use case 2: element used twice or more (two or more derived elements):

where {blueprintName} represents the shortName / shortLabel / symbol of the applied

Special attention will be payed now to PortPrototypeBlueprint elements since the following considerations are also valid for other blueprintable elements in general (Please

For the scope of this document a PortPrototypeBlueprint has the following characteris-

• It is an ARElement and does therefore not require any element other than an ARPackage as context. It is therefore not necessary to involve "auxiliary" model elements into the definition of a standardized "application interface" for the mere

• The structure of the created PortPrototype is indistinguishable from a PortPrototype created without taking a PortPrototypeBlueprint as a blueprint. A Port PrototypeBlueprint can be taken as the blueprint for as many PortPrototypes as

• It can only be used for the standardization of "application interfaces". A Port PrototypeBlueprint does not play any role in the formal description of any Sw ComponentType or related model artifacts. To be sure, the existence of a Port

• Derived PortPrototypes may have more attributes than the PortPrototype

• The attributes of derived PortPrototypes are copied from the PortPrototype Blueprint with one exception, the attribute namePattern that may not be copied.

The attribute namePattern represents the pattern which shall be used to build the short

This allows to change the shortName of a PortPrototype derived from a PortPrototype

57 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

• Use case 1: element used once (one derived element): {blueprintName}

tion, already defined for each kind of elements in this document.

{blueprintName}({<Keyword>}) 0..n

check [\[8\]](#page-6-8) for more specific details).

blueprint.

tics:

required.

Blueprint

following use cases and relative syntax usage are strongly recommended:

<span id="page-56-0"></span>**6.5.18 PortPrototypeBlueprint (PORT-PROTOTYPE-BLUEPRINT)**

purpose of conforming to the AUTOSAR meta-model.

PrototypeBlueprint has no impact on the AUTOSAR RTE.

Name of the derived elements (in this case PortPrototypes).

Blueprint according to predefined rules.

<span id="page-57-1"></span>**[TR\_SWNR\_00037] Indication of provided/required operation or data**

**<SHORT-NAME>**PortPrototypeBlueprintsBlueprint**</SHORT-NAME>**

**<PACKAGE-REF DEST=**"AR-PACKAGE"**>**/AUTOSAR/AISpecification/

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**DrvrProf**</SHORT-NAME> <LONG-NAME><L-4 L=**"EN"**>**Driver Profile**</L-4></LONG-NAME>**

**<DESC><L-2 L=**"EN"**>**Status of current selected personalization profile from profile manager. It is a common profile selectable from

transponder, remote key, keyless access, Human Machine Interface (

**<INTERFACE-REF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**"PortInterfaces"**>**

Keywords, which represent a set of basic elements for short names construction, are collected into one package, named KeywordSets\_Blueprint, and categorized as BLUEPRINT in order to support the addition of long names and documentation in dif-

Rules for using keywords and their abbreviated names (in the role of abbrName at-

58 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

tribute) in shortnames construction are described in chapte[r6.3.1.](#page-23-1)

**<SHORT-NAME>**KeywordSets\_Blueprint**</SHORT-NAME>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

dThe PortPrototypeBlueprint shall indicate the operation or data that is provided/re-

*Upstream requirements:* [RS\\_SWMG\\_00006,](#page-10-4) [RS\\_SWMG\\_00054](#page-11-6)

**<SHORT-LABEL>**PortInterfaces**</SHORT-LABEL>**

PortInterfaces\_Blueprint**</PACKAGE-REF>**

quired by the port.c

**<REFERENCE-BASES> <REFERENCE-BASE>**

**</REFERENCE-BASE> </REFERENCE-BASES>**

**<PORT-PROTOTYPE-BLUEPRINT>**

HMI),...**</L-2></DESC>**

**</PORT-PROTOTYPE-BLUEPRINT>**

ProfPenSt1**</INTERFACE-REF>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<!-- ... -->**

**<!-- ... -->**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-57-0"></span>**6.5.19 Keywords**

ferent languages.

**<ELEMENTS>**

**<KEYWORD-SET>**

Example : **<AR-PACKAGE>**

**<SHORT-NAME>**KeywordList**</SHORT-NAME>**

**<SHORT-NAME>**Idx0**</SHORT-NAME>**

**<ABBR-NAME>**0**</ABBR-NAME>**

**<SHORT-NAME>**Abs**</SHORT-NAME>**

**<ABBR-NAME>**Abs**</ABBR-NAME>**

**<SHORT-NAME>**Abslt**</SHORT-NAME>**

**<ABBR-NAME>**Abslt**</ABBR-NAME>**

cation datatypes, Implementation datatypes and Base types.

An extract of final arxml at ECU level would be the following:

**<LONG-NAME><L-4 L=**"EN"**>**0**</L-4></LONG-NAME>**

**<CLASSIFICATION>**Index**</CLASSIFICATION>**

**<LONG-NAME><L-4 L=**"EN"**>**Abs**</L-4></LONG-NAME>**

**<DESC><L-2 L=**"EN"**>**antilock braking system**</L-2></DESC>**

**<LONG-NAME><L-4 L=**"EN"**>**Absolute**</L-4></LONG-NAME> <DESC><L-2 L=**"EN"**>**Absolute value**</L-2></DESC>**

<span id="page-58-0"></span>**6.5.20 Guidelines for Float Datatype representation at Application Level**

Usage of float datatype in general impact at low levels of data implementation.

The Software Component Template [\[7\]](#page-6-7) does not specify clearly how to realize float application datatype. Three level of datatype abstraction are present in Autosar: Appli-

59 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

**<CLASSIFICATION>**Condition-Qualifier**</CLASSIFICATION>**

**<CLASSIFICATION>**Mean-Environment-Device**</CLASSIFICATION>**

number zero in form of an index**</L-2></DESC>**

**/L-4></LONG-NAME>**

**<CLASSIFICATIONS>**

**</CLASSIFICATIONS>**

**<CLASSIFICATIONS>**

**</CLASSIFICATIONS>**

**<CLASSIFICATIONS>**

**</CLASSIFICATIONS>**

**<KEYWORDS> <KEYWORD>**

**</KEYWORD>**

**<KEYWORD>**

**</KEYWORD> <KEYWORD>**

**</KEYWORD>**

**</KEYWORDS> </KEYWORD-SET>**

**</ELEMENTS>**

**</AR-PACKAGE>**

**<AR-PACKAGE>**

**<!-- ... -->**

**<!-- ... -->**

**<LONG-NAME><L-4 L=**"EN"**>**AUTOSAR Keywords and Keywords Abbreviations**<**

**<DESC><L-2 L=**"EN"**>**Index 0. This keyword is used to express the

**<SHORT-NAME>**AUTOSAR\_PlatformTypes**</SHORT-NAME>**

**<SHORT-NAME>**SwBaseTypes**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Float**</L-4>**

**<SHORT-NAME>**float32**</SHORT-NAME>**

**<CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**32**</MEM-ALIGNMENT>**

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**PLATFORM041**</SHORT-NAME> <CATEGORY>**SPECIFICATION\_ITEM**</CATEGORY>**

**<L-1 L=**"EN"**>**This standard AUTOSAR type shall be mapped as a single precision (32 bit) floating-point number.**</L-1>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_PlatformTypes/

**<L-4 L=**"EN"**>**AUTOSAR Platform types**</L-4>**

**<SHORT-NAME>**float32**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

SwBaseTypes/float32**</BASE-TYPE-REF>**

60 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

**<L-4 L=**"EN"**>**Float**</L-4>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<BASE-TYPE-ENCODING>**IEEE754**</BASE-TYPE-ENCODING>**

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<!-- ... --> <SW-BASE-TYPE>**

**<LONG-NAME>**

**</LONG-NAME>**

**</SW-BASE-TYPE> <!-- ... --> </ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<LONG-NAME>**

**</LONG-NAME> <ELEMENTS>**

**<!-- ... -->**

**<LONG-NAME>**

**</LONG-NAME>**

**<P>**

**</P> </TRACE> </INTRODUCTION> <SW-DATA-DEF-PROPS>**

**<!-- ... --> </ELEMENTS> </AR-PACKAGE> </AR-PACKAGES>**

**<INTRODUCTION> <TRACE>**

**<IMPLEMENTATION-DATA-TYPE>**

In order to take into account some preliminary requirements for the usage of float

• Use Always 1:1 scaling: e.g. internal representation = 10.1 Physical Value 10.1Pa

• In case the target ECU is known do not use float if the RAM/Stack resources are

• Float is strictly recommended if for one and the same signal either large range and low precision or small range and high precision is required. Examples:

• Float should not be used whenever integer precision is sufficient (e.g. Tempera-

Recommendations for the usage of Float data types in AUTOSAR for Flat Instance

Application datatype which are supposed to implemented with float datatypes simply

They refer to the corresponding IDENTICAL compumethod related to involved Unit

• DataConstrs: unlimited ([-INF..+INF]) range, defined once into Application level

the default value 0.0000001 represents machine epsilon for 32bits, IEEE754 (ISO C

**<DESC> <L-2 L=**"EN"**>**Generic data type for temperature**</L-2> </DESC>**

61 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

• Only single precision calculations shall be done (float 64 is not recommended)

• Float should always be used together with SI Unit as physical representation.

**–** Float is strictly recommended for Pressure ([Pa])

**–** Float is strictly recommended for Injection Quantity ([kg])

• the compatibility rules of AUTOSAR meta model have to be fulfilled

• Any physical display representation can be used.

differ from other continuos value datatypes in

by dataconstrs element RngUnlimd

standard; C, C++ and Python language constants)

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**T6**</SHORT-NAME> <LONG-NAME><L-4 L=**"EN"**>**Temperature 6**</L-4> </LONG-NAME>**

datatypes definition at Application Level, some reccomendations are defined:

Recommendations at PortprototypeBlueprint level:

more critical than CPU load.

**</AR-PACKAGE>**

ture ([K]))

Descriptors (SW Signals):

• Compumethod:

• swIntendedResolution:

E.g T6, float datatype for temperature:

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

Definition of ApplicationDatatype:

**<CATEGORY>**VALUE**</CATEGORY>**

**<INTRODUCTION>**

**</INTRODUCTION> <SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**DATA-CONSTR-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**IDENTICAL**</CATEGORY>**

Definition of unlimited DataConstrs

**<DATA-CONSTR-RULES> <DATA-CONSTR-RULE> <PHYS-CONSTRS>**

**</PHYS-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES>**

**</SW-DATA-DEF-PROPS>**

Definition of CompuMethod

**<COMPU-METHOD>**

**</COMPU-METHOD>**

**<DATA-CONSTR>**

**</DATA-CONSTR>**

**<DESC/>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

KelvinIdentcl**</COMPU-METHOD-REF>**

**</P>**

**<P> <L-1 L=**"EN"**>**Examples for usage: glow plugs temperature, oil temperature, environment temperature, temperature differences

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS> <COMPU-METHOD-REF BASE=**"CompuMethods" **DEST=**"COMPU-METHOD"**>**

**<SW-INTENDED-RESOLUTION>**0.0000001**</SW-INTENDED-RESOLUTION>**

**<UNIT-REF BASE=**"Units" **DEST=**"UNIT"**>**Kelvin**</UNIT-REF>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**KelvinIdentcl**</SHORT-NAME> <LONG-NAME> <L-4 L=**"EN"**>**Kelvin Identical**</L-4> </LONG-NAME>**

**<UNIT-REF BASE=**"Units" **DEST=**"UNIT"**>**Kelvin**</UNIT-REF>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**RngUnlimd**</SHORT-NAME> <LONG-NAME><L-4 L=**"EN"**>**Range Unlimited**</L-4></LONG-NAME>**

> **<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**-INF**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**+INF**</UPPER-LIMIT>**

62 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide

**<DATA-CONSTR-REF BASE=**"DataConstrs" **DEST=**"DATA-CONSTR"**>**RngUnlimd**</**

Remark: use for floating point implementation**</L-1>**

<span id="page-62-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R24-11**

<span id="page-62-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-62-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-62-4"></span>**A.1.3 Deleted Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-62-1"></span>**A.1 Traceable item history of this document according to AU-**

63 of 63 Document ID 207: AUTOSAR\_CP\_TR\_SWCModelingGuide