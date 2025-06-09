**Document Title** Application Interfaces User Guide

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Set Document to obsolete, as

methodology is implemented in AI-Tool

• Editorial changes

incl. online help

• Editorial changes

• Editorial changes

5

1 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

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

**Document Identification No** 442

• Add chapter about implementation of data types as integer or floating point data types – Chapter ID 4.2.3.3. Bugzilla

• Updated the Linear Conversion Example

• Sensors and Actuators Pattern adopted

• Obsolete AI Table substituted by new official AI Tool for content development

• Enhanced collections arxml deliverables

• New ARXML file distribution feature

• Introduced description of Backward

• Description of Categories of model

• Synchronization of Update of XML

• Synchronization to updates of AUTOSAR meta model

package structure especially regarding

• Description of Naming conventions for

Handling (Views) concepts

Compatibility, Lifecyle State and Variant

• Deliverables from Application Interfaces

• Updated categories of model elements (Data Constraints and Keywords to

phase and arxml generation

• Updated explanation of the COMPU\_METHOD reusage

in the AI Domain

4

# 72021

structure

Blueprints)

updated

elements created

Port Blueprints

connectors

Administration • Initial Release

2 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2011-04-15 4.0.2 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Purpose of this document](#page-6-0) 7

[2 Introduction to Application Interfaces Table](#page-8-0) 9

[3 AUTOSAR Methodology](#page-11-0) 12

[1.1 Document Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[2.1 Structural overview of Domains in AI Table](#page-10-0) . . . . . . . . . . . . . . . . 11

[3.1 Overview on available documents](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13 [3.1.1 Software Component Template](#page-12-1) . . . . . . . . . . . . . . . . . 13 [3.1.2 Standardization Template](#page-12-2) . . . . . . . . . . . . . . . . . . . . 13 [3.1.3 Generic Structure Template](#page-12-3) . . . . . . . . . . . . . . . . . . . 13 [3.1.4 AI Specification](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.1.5 Modeling Guide for Application Interfaces](#page-13-0) . . . . . . . . . . . 14 [3.1.6 AUTOSAR Methodology](#page-13-1) . . . . . . . . . . . . . . . . . . . . . 14 [3.1.7 Explanation of Application Interfaces for Domain Body Comfort](#page-13-2) 14 [3.1.8 Explanation of Application Interfaces for Domain Powertrain](#page-13-3) 14 [3.1.9 Explanation of Application Interfaces for Domain Chassis](#page-13-4) . . 14

[3.1.10 Explanation of Application Interfaces for Domain Occupant](#page-13-5)

[3.1.11 Explanation of Application Interfaces for Domain Multimedia,](#page-13-6)

[4.1 Category of Model Elements](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.1 STANDARD](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.2 BLUEPRINT](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.3 EXAMPLE](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2 Meta model diagrams and the AI Table](#page-15-1) . . . . . . . . . . . . . . . . . . 16 [4.2.1 Composition](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.2 Blueprint Mapping & BlueprintMappingSet](#page-22-0) . . . . . . . . . . 23 [4.2.3 PortPrototypes](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.2.4 PortInterfaces](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [4.2.5 DataTypes](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [4.2.6 Physical Units](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [4.2.7 Computation Methods](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [4.2.8 Keyword and KeywordSet](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42

[4 Metamodel representation of AI Table](#page-14-0) 15

[5 Backward Compatibility](#page-43-0) 44

[6 Life Cycle States](#page-48-0) 49

4 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

[6.1 Introduction](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49

[5.1 Introduction](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [5.2 Backward Compatibility Definition](#page-44-0) . . . . . . . . . . . . . . . . . . . . . 45 [5.3 Summary](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[and Pedestrian Safety](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . 14

[Telematics, Human Machine Interface](#page-13-6) . . . . . . . . . . . . . 14

**Contents**

[6.2 Representation in AI Table](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [6.3 Representation in meta model and arxml](#page-50-0) . . . . . . . . . . . . . . . . . 51

[7.1 Introduction](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.2 Implementation in Application Interfaces and Meta Model Representation](#page-52-2) 53

[8.1 Main sheets of the AI Table](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.1.1 Sheet 04\\_Keywords](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . 58 [8.1.2 Sheet 05\\_TopLevel](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . 59 [8.1.3 Sheets 050xxxxx](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.1.4 Sheet 06\\_Interfaces\\_DataElements \(SenderReceiverInterface\)](#page-63-0) 64 [8.1.5 Sheet 06\\_Interface\\_ClientServer](#page-66-0) . . . . . . . . . . . . . . . . 67 [8.1.6 Sheet 07\\_DataTypes\\_ContinuousValue](#page-68-0) . . . . . . . . . . . . 69 [8.1.7 Sheet 08\\_DataTypes\\_Enumeration](#page-68-1) . . . . . . . . . . . . . . 69 [8.1.8 Sheet 09\\_DataTypes\\_Array](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [8.1.9 Sheet 11\\_DataTypes\\_Record](#page-71-0) . . . . . . . . . . . . . . . . . . 72 [8.1.10 Sheet 13\\_Units](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.1.11 Sheet 15\\_Redirected\\_Ports](#page-74-0) . . . . . . . . . . . . . . . . . . . 75 [8.2 Complete List of all Sheets of the AI Table](#page-75-0) . . . . . . . . . . . . . . . . 76

[7 View Concept in Application Interfaces \(Variant Handling\)](#page-52-0) 53

[8 Structure of Application Interfaces \(AI\) Table](#page-57-0) 58

[9 Relationship between AI Table data and XML Output](#page-78-0) 79

5 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

[9.1 Overview](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [9.1.1 Dependencies of XML Generation](#page-78-2) . . . . . . . . . . . . . . . 79 [9.1.2 Contents of Generated XML](#page-78-3) . . . . . . . . . . . . . . . . . . 79 [9.1.3 Schema Structure](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . 82 [9.2 Common Elements](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [9.2.1 Package Structure](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . 84 [9.2.2 References](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [9.2.3 Instance References](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . 90 [9.2.4 Type References](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . 91 [9.2.5 Descriptions](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [9.3 Component Types](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [9.3.1 Composition Types](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . 94 [9.3.2 Ports](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [9.3.3 Components](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [9.3.4 Connectors](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [9.4 PortPrototypeBlueprints](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [9.5 PortInterfaces](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [9.5.1 Sender-Receiver-Interface](#page-99-1) . . . . . . . . . . . . . . . . . . . 100 [9.5.2 Client-Server-Interface](#page-100-0) . . . . . . . . . . . . . . . . . . . . . 101 [9.6 Blueprint Mapping Sets](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [9.7 Data Types](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [9.7.1 Continuous Value Types](#page-103-1) . . . . . . . . . . . . . . . . . . . . . 104 [9.7.2 Enumeration Types](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . 109 [9.7.3 Array Types](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112

[9.7.4 Record Types](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [9.7.5 Float Types](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [9.8 Units](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [9.9 Life Cycle State](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [9.10 Views](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119

[10 References](#page-121-0) 122

6 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

<span id="page-6-0"></span>**1 Purpose of this document**

interfaces of these should be unified.

original AUTOSAR documents are valid.

<span id="page-6-1"></span>**1.1 Document Overview**

table) and explains how to handle it.

interfaces.

AUTOSAR aims at the delivery of functionality through communicating Software-Components, which can be placed nearly arbitrarily on a network of ECUs. To ensure the interoperability of Software-Components from different sources (i.e. vendors), the

The content of the AI Table [\[1\]](#page-121-1) is the specification of interfaces of several automotive domains. The composition of these domains will establish the Top-level domain inside the table. The goal is to define and publish stable and widely accepted application

This document aims at explaining all relevant details about the AI Table especially for users, who have to maintain the standardized application interfaces. Experienced users can skip the Chapter [3,](#page-11-0) AUTOSAR Methodology. Some sections contain extract from other AUTOSAR documents. In case of differences in the contents then the

This document gives an overview of the methodological background of the application interfaces. This document also gives an overview of the content of the 'Application Interface Table', the top level (inter-domain level) and included domains (Body, Powertrain, Chassis, Occupant and Pedestrian Safety, Multimedia, Telematics, Human Machine Interface). It also describes the structure of the AI Table (realized in an Excel

7 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**Abbreviation / Acronym: Description:**

MS Milestone

SW Software VB Visual Basic VFB Virtual Function Bus WP Work package

AI Table Application Interface Table

CPU Central Processing Unit ECU Electronic Control Unit

RTE Run-Time Environment

SW-C Software Component SWC Software Component

XML Extensible Markup Language XSD XML Schema Definition HMI Human Machine Interface

.arxml Autosar Extensible Markup Language File

Bugzilla Tool for change request management

Excel Microsoftw spreadsheet-application

SPEM Software Process Engineering meta-model SVN Subversion (version control system)

**Table 1.1: Acronyms and abbreviations used in the scope of this Document**

8 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

<span id="page-8-0"></span>**2 Introduction to Application Interfaces Table**

at the development units of SW developing companies.

the xml file for data exchange.

components.

explains and supports the blueprint approach.

The application interface table (AI Table) is the user interface dedicated to manage all the data, which define the application interfaces (see Figure [2.1\)](#page-8-1). This is implemented in a tool (Excel) with validation and work product output generation macros (e.g. VB scripts). Input to the tool is based on AUTOSAR defined methodology meta-model data. The output of the tool is a XML model, which is conform to the XSD and follows the semantics defined in the template. The AUTOSAR XML file (called .ARXML file) contains detailed information in a structured format of all the standardized application interfaces data. The xml file contains the definitions of the application interfaces transferred to a commonly readable format, which can be the input for e.g. authoring tools

<span id="page-8-1"></span>**Figure 2.1: The AI Table Process**

The AI Table enables the manipulation of AI definitions in order to produce the outcome:

The SWC template [\[2\]](#page-121-2) tells us what can be modeled. The Standardization Template [\[3\]](#page-121-3)

The AI Table description (i.e. XML) tells us what is being modeled. The AI Table definitions follow the modeling guide defined by SWC modeling guide [\[4\]](#page-121-4). The following Figure [2.2](#page-9-0) shows the main structure of SW composition and their decomposition into

In order to standardize application interfaces a number of SW components are described within the AI Table decomposed to the domains and their main functions. Nevertheless, these components must be seen as examples only (at present for Release

9 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

4.0 only). They are not part of the standard; but they are necessary in order to specify the port / port prototypes in a consistent way. Each port / port prototype needs a

The structure within Figure [2.2](#page-9-0) illustrates the decomposition of Software-Compositions

<span id="page-9-0"></span>**Figure 2.2: Decomposition of a component using the concepts defined in the software**

Note: The yellow blocks in the figure represent the AI Table columns with yellow color, which are the composition that is decomposed into other compositions / components. These component types and prototypes are described within the same AI Table sheet in blue colored columns (see blue blocks in the figure). A SwComponentPrototype

SwComponentPrototypes are only used for implementing SwComponentTypes in a

Example: a SwComponentPrototype "LeftDoorControl" fulfills the role of implementing the SwComponentType "DoorControl" for the left door of a vehicle while the SwComponentPrototype "RightDoorControl" fulfills the role of the SwComponentType "Door-

The AI Table is an Excel table containing a number of work sheets. Within the sheets the following main information that are application interface relevant are handled:

10 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

implements the usage of a SwComponentType in a specific role.

specific role, i.e. they are used to instantiate the SwComponentType.

connection to a component to be specified in a proper way.

using the AUTOSAR Software Component Template [\[2\]](#page-121-2).

**component template**

Control" for the right door.

• Compositions; main compositions are from domains (1) Body, (2) Powertrain, (3) Chassis, (4) Occupant and Pedestrian Safety, (5) multimedia and telematics and

human machine interface

• PortInterfaces and its VariableDataPrototypes

For a detailed list of sheets provided by the table, refer to Chapter [8.](#page-57-0)

Currently the AI Table contains the specification of a number of different automotive domains. The outcome of each domain including inter-domain connections can be

• Multimedia, Telematics, Human Machine Interface (HMI) Sheet: 0505\*

Although the table is structured following the domains, the resulting decomposition into components/compositions is not a mandatory architecture for AUTOSAR compliant vehicle architectures. The AI Table shows components/compositions as examples for explanation of standardized ports and PortInterfaces. The top level composition is a dummy composition required to represent the inter domain ports in the VFB view.

Further explanations on domain details can be found in Chapters [3.1.7](#page-13-2) to [3.1.11](#page-13-6) and

11 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

<span id="page-10-0"></span>**2.1 Structural overview of Domains in AI Table**

• Data types for VariableDataPrototypes

• Instances of component types

identified within the sheets of the AI Table:

• Body Sheet: 0501\*

• Powertrain Sheet: 0502\*

• Chassis Sheet: 0503\*

further referenced documents.

• Interdomain level (Top level) Sheet: 0500

• Occupant and pedestrian safety Sheet: 0504\*

• Components

• Ports

• Units

• Keywords

<span id="page-11-0"></span>**3 AUTOSAR Methodology**

by editing tools. Here is a brief description of activities:

SW-component description.

ECU Extract of System Configuration.

AUTOSAR requires a formal technical approach for some steps of system development. This approach is called the "AUTOSAR Methodology". The AUTOSAR Methodology is neither a complete process description nor a business model and "roles" and "responsibilities" are not defined in this methodology. Furthermore, it does not prescribe a precise order in which activities should be carried out. The methodology is a mere work-product flow: it defines the dependencies of activities on work-products.

During system design, the software components and the hardware have to be selected, and overall system constraints have to be identified. AUTOSAR intends to ease the formal description of these initial system design decisions via the information exchange format and the use of templates. So defining the System Configuration Input means to fill out or edit the appropriate templates. AUTOSAR methodology allows for a high degree of reuse in this context. In any case, this editing is assumed to be supported

**Figure 3.1: Overview AUTOSAR Methodology**

• **Configure System:** mainly maps the software components to the ECUs with regard to resources and timing requirements. The SW-component description, system constraints description and ECU resources description are required to configure the system. The AI Table output along the internal behavior defines the

The output of this activity is the System Configuration Description. This description includes all system information (e.g. bus mapping, topology) and the map-

• **Extract ECU-Specific Information:** extracts the information from the System Configuration Description needed for a specific ECU. This is then placed in the

• **Configure ECU:** adds all necessary information for implementation like task scheduling, necessary Basic Software modules, configuration of the Basic Software, assignment of runnable entities to tasks, etc. The result of the activity Configure ECU is included in the ECU Configuration Description, which collects all

12 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

ping of which software component is located on which ECU.

information that is local to a specific ECU. The runnable software to this specific

• **Generate Executable:** an executable is generated based on the configuration of the ECU described in the ECU Configuration Description. This step typically involves generating code (e.g. for the RTE and the Basic Software), compiling code (compiling generated code or compiling software-components available as

Nevertheless, the implementation of a software component is more or less independent

The general concepts of this chapter are an extract of the detailed AUTOSAR Metho-

This document [\[2\]](#page-121-2) provides introductory description and rationale for the part of the

This document [\[3\]](#page-121-3) is intended to support the delivery of standardized model elements by AUTOSAR. This document also refines the blueprint approach for standardization.

This document [\[6\]](#page-121-6) acts as a supplement for the formal definition provided by the AU-TOSAR meta model. This document provides the introductory description and rationale

This ([\[7\]](#page-121-7), [\[8\]](#page-121-8)) is the output of the standardization of Application Interfaces. The output

13 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

for the parts of the AUTOSAR meta model relevant for all AUTOSAR templates.

AUTOSAR meta-model relevant for the definition of Software Components.

source-code) and linking everything together into an executable.

ECU can be built from this information.

<span id="page-12-0"></span>**3.1 Overview on available documents**

<span id="page-12-1"></span>**3.1.1 Software Component Template**

<span id="page-12-2"></span>**3.1.2 Standardization Template**

<span id="page-12-3"></span>**3.1.3 Generic Structure Template**

is delivered as a set of .arxml files.

<span id="page-12-4"></span>**3.1.4 AI Specification**

For detailed information, following documents are available.

from ECU configuration.

dology [\[5\]](#page-121-5).

<span id="page-13-0"></span>**3.1.5 Modeling Guide for Application Interfaces**

Application Interfaces of the domain Body and Comfort.

Application Interfaces of the domain Powertrain.

Application Interfaces of the domain Chassis.

**ics, Human Machine Interface**

**trian Safety**

face.

AUTOSAR meta-model.

See above [\[5\]](#page-121-5).

<span id="page-13-1"></span>**3.1.6 AUTOSAR Methodology**

This document [\[4\]](#page-121-4) gives guidelines and conventions on using the AUTOSAR model elements in order to build AUTOSAR systems. It does not contain guidelines for the

<span id="page-13-2"></span>**3.1.7 Explanation of Application Interfaces for Domain Body Comfort**

<span id="page-13-3"></span>**3.1.8 Explanation of Application Interfaces for Domain Powertrain**

<span id="page-13-4"></span>**3.1.9 Explanation of Application Interfaces for Domain Chassis**

Application Interfaces of the domain Occupant and pedestrian safety.

The document [\[9\]](#page-121-9) explains design decisions and boundary conditions that lead to the

The document [\[10\]](#page-121-10) explains design decisions and boundary conditions that lead to the

The document [\[11\]](#page-121-11) explains design decisions and boundary conditions that lead to the

<span id="page-13-5"></span>**3.1.10 Explanation of Application Interfaces for Domain Occupant and Pedes-**

The document [\[12\]](#page-121-12) explains design decisions and boundary conditions that lead to the

<span id="page-13-6"></span>**3.1.11 Explanation of Application Interfaces for Domain Multimedia, Telemat-**

The document [\[13\]](#page-121-13) explains design decisions and boundary conditions that lead to the Application Interfaces of the domain Multimedia, Telematics, Human Machine Inter-

To find these documents refer to the table at the end of this document (see Chapter [10\)](#page-121-0).

14 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

<span id="page-14-0"></span>**4 Metamodel representation of AI Table**

Meta Model [\[14\]](#page-121-14)) and representation within the AI Table [\[1\]](#page-121-1)).

well as their semantics are part of this model.

<span id="page-14-1"></span>**4.1 Category of Model Elements**

They are;

• STANDARD

• BLUEPRINT

• EXAMPLE

<span id="page-14-2"></span>**4.1.1 STANDARD**

• Units

before their use in the projects.

• PhysicalDimensions

• LifeCycleInfoSets

<span id="page-14-3"></span>**4.1.2 BLUEPRINT**

Elements of category STANDARD are:

template for projects to create the real elements.

Elements of category BLUEPRINT are:

• ApplicationDataTypes

• CompuMethods

This section describes the relation between meta-model implementation (AUTOSAR

The AUTOSAR meta-model conceptually is defined as 'M2' level, which describes the entities called software components and ports. The relations between those entities as

All Application Interface model elements are classified into three different categories.

All elements, which can be used as they are defined by just including them in the project, belong to the category STANDARD. These elements need no modifications

Blueprints are the pre-definition of model elements, which form the basis for further modeling. Blueprints are model elements from which other model elements can be derived by copying. These elements are not complete in all aspects. They act as a

15 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

• DataConstraints

• KeywordSets

• PortInterfaces

• Collections

dardization work.

<span id="page-15-0"></span>**4.1.3 EXAMPLE**

• PortPrototypeBlueprints

**Rules for naming Prototypes derived from BLUEPRINTs**

pattern from the associated Blueprints

<span id="page-15-1"></span>**4.2 Meta model diagrams and the AI Table**

many possible ways of implementation.

Elements of category EXAMPLE are;

• SwComponentTypes

• ApplicationDataTypes

• BlueprintMappingSets

• CompuMethods

• DataConstrs

• PortInterfaces

ments.

• Recommendation in case of single usage: <ShortName>

AUTOSAR Standardization will use rules for creating ShortNames for prototypes derived from blueprints, i.e. the recommendation below is mandatory for AUTOSAR stan-

• Recommendation in case of multiple usage: <ShortName>{<Keyword>}0..n"

Elements that shall not be standardized, but are helpful for understanding are created as category EXAMPLE. These act as help for the users to actually create their project specific implementations. The elements of category EXAMPLE represent one out of

ApplicationDataTypes, CompuMethods, DataConstrs and PortInterfaces categorized as examples are the derived elements from their blueprints and are not additional ele-

This section describes the AUTOSAR meta-model (M2) diagrams and their relationship

16 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

with the AI Table contents to implement the application software-component.

• The ShortName pattern for the derived model elements may follow a {anyName}

The following diagrams correspond to R4.0 of the AUTOSAR meta-model.

<span id="page-16-1"></span>**Figure 4.1: Composition**

The purpose of an AUTOSAR CompositionSwComponentType is to allow the encapsulation of specific functionality by aggregating existing software-components. Since a CompositionSwComponentType is also a SwComponentType, it may be aggregated again in further CompositionSwComponentTypes. This recursive relation is formally

It is important to understand that while compositions allow for (sub-) system abstraction, they are solely an architectural element for the implementation of model scalability. They simply group existing software-components and thereby take away complexity

17 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

when viewing or designing logical system architecture.

M2::AUTOSARTemplates::SWComponentTemplate::Composition [\[2\]](#page-121-2)

<span id="page-16-0"></span>**4.2.1 Composition**

expressed in Figure [4.1.](#page-16-1)

**Meta Model Reference:**

AUTOSAR\_ApplicationInterfaces.xls [\[1\]](#page-121-1)

Work Sheet Name: Compositions

**AI Table Reference:**

**Figure 4.2: part of sheet 'Compositions'**

In the case of Exterior light Composition found in sheet 050106\_ExteriorLight: the "ExtrLi" which is a CompositionSwComponent type, composed of different component types like ExtrLiMgr, FlashMgr, LiAdprAut, AdprCornrg, AdprHomeCmngAndHome-

**Figure 4.3: part of sheet 'Instances'**

Example: The component type ExtrLiMgr is not decomposed further into component types therefore; it is just a component type. The component prototype ExtrLiMgr found in 050106\_ExteriorLight (cell AB2 shown in Figure [4.4\)](#page-17-0) is of the type ExtrLiMgr (com-

The component prototypes ActrOfHdlampLvlgLe and ActrOfHdlampLvlgRi found in 050106\_ExteriorLight (cell BF2 shown in Figure [4.4\)](#page-17-0) is of the type ActrOfHdlampLvlg (component type). Here the type and prototype have different ShortName and the type

<span id="page-17-0"></span>**Figure 4.4: Sheet 050106\_ExteriorLight - Decomposition Components**

There can be arbitrary numbers of SwComponentPrototypes that refer to specific SwComponentTypes created. Note that CompositionSwComponentType also aggre-

18 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

ponent type). Here the type and prototype have the same ShortName.

Example:

**AI Table Reference:**

is instantiated twice.

Work Sheet Name: Instances

Lvng, HdlampLvlMgr, ActrOfHdlampLvlg etc.

AUTOSAR\_ApplicationInterfaces.xls [\[1\]](#page-121-1)

gates the abstract meta-class SwConnector for connection of the SwComponentPro-

When designing a system it is often the case that elements in the runtime space share the same structure. A well-known example domain is object-oriented programming, where objects instantiated from the same class all have the same structure specified by that class. The ability to specify a structure once and then use it in multiple places

The same concept is used in the AI Table for definition of SwComponentType for the

In the example shown below, the SoftwareComponents WshrFrnt, WshrRe and

**Figure 4.5: Sheet 050108\_WiperWasher - Example of Multiple Instantiation**

All the SwComponentPrototypes instantiated from the SwComponentType will have the same properties of the SwComponentType, in other words for example if SwComponentType is defined with 2 Provider PortPrototypes and 3 Receiver PortPrototypes then all the instances of the SwComponentType will have same number of Provider

If two SwComponentTypes are connected to each other and both the SwComponent-Types are multiply instantiated then it is possible that the connections between these

19 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

totypes belonging to each other.

**4.2.1.1 Multiple Instantiation**

and Receiver PortPrototypes.

in the design is called as multiple instantiation.

components which exists multiple times in a domain.

WshrHdlamp are created from the SwComponentType Wshr.

SwComponentTypes are ambiguous. However due to limitations in the AI Table macros

**Figure 4.6: Composition - Aggregations**

20 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

M2::AUTOSARTemplates::SWComponentTemplate:: Components [\[2\]](#page-121-2)

**Meta Model Reference:**

AUTOSAR\_ApplicationInterfaces.xls [\[1\]](#page-121-1) Work Sheet Name: 050XXXXX Sheets

**AI Table Reference:**

it is currently not feasible to cover all possible model scenarios.

Note that being a SwComponentType, a CompositionSwComponentType also exposes PortPrototypes to the outside world. However, the PortPrototypes are only delegated and do not play the same role as PortPrototypes attached to AtomicSwComponent-Types (AtomicSwComponentTypes encapsulate the implementation of their functionality and behavior and merely expose well defined connection points, called PortPrototypes, to the outside world.). For more details, refer to the SW Component Template

1. AssemblySwConnectors to interconnect PortPrototypes of SwComponentProto-

2. DelegationSwConnectors to connect from "inner" PortPrototypes to delegated

In the case that the outer PortPrototype is referenced by multiple DelegationSwConnectors, the semantic is the multiplication of the AssemblySwConnectors referencing

21 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

CompositionSwComponentTypes contain two types of SwConnectors.

types that are part of the CompositionSwComponentType

"outer" PortPrototypes.

the outer PortPrototypes.

[\[2\]](#page-121-2).

**Figure 4.7: Composition - Connectors**

Example: In the case of Exterior light decomposition, "ExtrLi" software component prototype is the composite type which provides an "outer" PPortPrototype "TrlrSts", which is delegated from "inner" PPortPrototype of software component prototype "ExtrLiAdprTrlr". The same PPortPrototype is connected to RPortPrototype of "ExtrLiAdprReLe"

22 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

and "ExtrLiAdprReRi" through an assembly connector prototype.

**Figure 4.8: : Exterior Light Decomposition example**

Blueprint mapping acts as reference between the blueprint and the derived element. Blueprint mapping identifies the relationship between the blueprinted element and the actual blueprint. It also validates the derived element against the blueprint. Aggregation of these BlueprintMappings is a BlueprintMappingSet. The Figure below shows

23 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

<span id="page-22-0"></span>**4.2.2 Blueprint Mapping & BlueprintMappingSet**

the BlueprintMapping and BlueprintMappingSet.

<span id="page-23-1"></span>**Figure 4.9: BlueprintMapping & BlueprintMappingSet**

PortPrototypes also referred as Ports in some places are the well-defined connection points for communication between different software-components. A PortPrototype is either required type or provided type. A require-port (in technical terms: RPortPrototype) requires certain services or data, while a provider-port (or PPortPrototype) on the

Two SwComponentPrototypes are eventually connected by hooking up a PPortPrototype of one SwComponentPrototype to a compatible RPortPrototype of the other

24 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

<span id="page-23-0"></span>**4.2.3 PortPrototypes**

SwComponentPrototype.

other hand provides those services or data.

**Figure 4.10: PortPrototypes**

PortPrototypeBlueprint is an ARElement and acts as a blueprint for the creation of Port-Prototypes. A user can pick a specific PortPrototypeBlueprint and create PortPrototype

PortPrototypeBlueprint is not related to the SwComponentType. The PortPrototype-Blueprints are not explicitly represented in the AI Table, they can be found as a sepa-

PortPrototypeBlueprints can be seen as a library, from which the user can choose a PortPrototyepBlueprint as a template to create PortProtoype. Consequently, the Port-PrototypeBlueprints are just a collection of PortPrototypes without any architectural relation. As soon as a PortPrototypeBlueprint is attached to a SwComponentPrototpye,

25 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**4.2.3.1 PortPrototypeBlueprints**

rate package in the XML.

it becomes a PortPrototype.

out of it.

**Figure 4.11: PortPrototypeBlueprints**

The process of creating a PortPrototype from the available PortPrototypeBlueprints is called BlueprintMapping. BlueprintMapping is demonstrated in Figure [4.9.](#page-23-1) The mapping between PortPrototypes and PortPrototypeBlueprints can be found in the BlueprintMappingSet "PortPrototypeBlueprintMappings" within the package

Here are few rule and recommendatios how float data can be used for Port Prototypes

• Only single precision calculations shall be done (f64 is not recommended)

• Always use 1:1 Scaling: e.g. Internal representation = 10.1, use Physical Value

• In case target ECU is known: Do not use float if the RAM/Stack resources are

• Float is strictly recommended if for one and the same signal either large range and low precision or small range and high precision is required. Examples:

• Float should always be used together with SI Unit as physical representation.

26 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**4.2.3.2 BlueprintMapping of PortPrototypeBlueprints**

**4.2.3.3 Rules and Recommendations for the usage of Float data**

"BlueprintMappingSets\_Example".

more critical than CPU load

10.1Pa

**–** Float is strictly recommended for Pressure ([Pa])

• Any physical display representation can be used.

ture ([K]))

<span id="page-26-0"></span>**4.2.4 PortInterfaces**

tions are

types.

concept.

**–** Float is strictly recommended for Injection Quantity ([kg])

• The compatibility rules of AUTOSAR meta model have to be fulfilled

• Float should not be used whenever integer precision is sufficient (e.g. Tempera-

While using float in Flat Instance Descriptors (SW Signals), few Rules/Recommenda-

The PortInterface defines the kind of information transported between two PortProto-

PortInterfaces are used to support a design-by-contract workflow, i.e. they provide a means to formally verify structural and dynamic compatibility between softwarecomponents. In other words, PortInterfaces represent a pivotal point in the AUTOSAR

27 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**Figure 4.12: Interfaces Overview**

BlueprintMapping is the process of creating PortInterfaces from the PortInterface-Blueprints. This is demonstrated in Figure [4.9.](#page-23-1) The mappings between PortInterfaces and PortInterfaceBlueprints can be found in the BlueprintMappingSet " PortInterface-

28 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

M2::AUTOSARTemplates::SWComponentTemplate::PortInterface [\[2\]](#page-121-2)

BlueprintMappings" within the package "BlueprintMappingSets\_Example".

**Meta Model Reference:**

**4.2.4.1 Sender Receiver Communication**

tion is sent and received.

SenderReceiverInterfaces allow for the specification of the typically asynchronous communication pattern where a sender provides data that is required by one or more receivers. While the actual communication takes place via the respective PortPrototypes, a SenderReceiverInterface allows for formally describing what kind of informa-

**Figure 4.13: SenderReceiverInterface**

A SenderReceiverInterface declares a number of data elements (VariableDataPrototype) to be sent and received. A SenderReceiverInterface focuses on the description of information items represented by VariableDataPrototypes. A VariableDataPrototype

29 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

aggregated in the role of dataElement represents an atomic piece of information trans-

**Figure 4.14: Sheet 06\_Interface\_DataElements - Example of SenderReceiver Interface**

Example: "TrlrSts1" is a SenderReceiver interface that has one data element "TrlrSts"

The underlying semantics of a client/server communication is that a client may initiate the execution of an operation by a server that supports the operation. The server executes the operation and immediately provides the client with the result (synchronous operation call) or else the client checks for the completion of the operation by itself

30 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

mitted among PortPrototypes typed by a SenderReceiverInterface.

**AI Table Reference:**

of Type "Boolean".

AUTOSAR\_ApplicationInterfaces.xls [\[1\]](#page-121-1)

**4.2.4.2 ClientServer Communication**

(asynchronous operation call).

Work Sheet Name: 06\_Interface\_DataElements

<span id="page-30-0"></span>**Figure 4.15: ClientServerInterface**

ClientServerInterface, therefore to some extent is a counterpart to the SenderReceiver-Interface. Instead of defining pieces of information to be transferred among softwarecomponents, a ClientServerInterface defines a collection of ClientServerOperations.

As depicted in Figure [4.15,](#page-30-0) a ClientServerInterface is composed of ClientServerOperations, i.e. a ClientServerOperation cannot be reused in the context of a different ClientServerInterface. A ClientServerOperation consists of 0 to many ArgumentDat-

31 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

aPrototypes. The latter may be

• passed to the operation

**AI Table Reference:**

**ing operation**

**ing arguments**

ment 'Rat'.

<span id="page-31-0"></span>**4.2.5 DataTypes**

• Returned from the operation.

AUTOSAR\_ApplicationInterfaces.xls [\[1\]](#page-121-1)

Work Sheet Name: 06\_Interface\_ClientServer

**Figure 4.16: Sheet 06\_InterfaceClientServer - Example of ClientServer Interface, show-**

**Figure 4.17: Sheet 06\_InterfaceClientServer - Example of ClientServer Interface, show-**

Example: In the above screen shots, a client/server interface "TrsmRatGear1" is defined to return the gear ratio for a given gear, the client requests the operation 'Get-TrsmRatGear' with input argument 'Gear'. The function call returns the output argu-

It is possible to describe data provided by a software component from the application as well as implementation point of view. The common concept behind this is expressed by the abstract meta-class AutosarDataType, from which an ApplicationDataType and an ImplementationDataType are derived. Figure [4.18](#page-32-0) shows a summary of the basic

32 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

meta-classes used for the definition of AutosarDataTypes.

• passed to and returned from the operation

<span id="page-32-0"></span>**Figure 4.18: DataTypes Overview**

An ApplicationDataType can be composed (in form of a record or an array) of elements, which themselves are typed by another ApplicationDataType. This is expressed by the meta-class ApplicationCompositeElementDataPrototype, which is shown in Figure [4.18](#page-32-0) for completeness. An ImplementationDataType can be composed too, but in

The abstract meta-class ApplicationDataType is further derived into an Application-PrimitiveDataType and an ApplicationCompositeDataType. Like any AutosarDataType, the primitive and composite types on application level are characterized by its category and its SwDataDefProps. For a given category, only a limited set of attributes of the

33 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

this case, no type/prototype concept has been applied.

**4.2.5.1 ApplicationDataTypes**

SwDataDefProps make sense.

**Figure 4.19: Application Data Type**

This chapter defines the primitive application data types that may be used for the data

34 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**4.2.5.1.1 Application Primitive Data Types**

prototypes of PortInterfaces or composite application data types.

**Figure 4.20: Data Types Primitive**

35 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

M2::AUTOSARTemplates::SWComponentTemplate::DataType::DataTypes [\[2\]](#page-121-2)

**Meta Model Reference:**

AUTOSAR\_ApplicationInterfaces.xls [\[1\]](#page-121-1)

Work Sheet Name: 07\_DataTypes\_ContinuousValue

**AI Table Reference:**

**Figure 4.21: Sheet 07\_DataTypes\_ContinuousValue - Example of a Continuous Value**

Example: In the above screen shot, a ContinuousValue DataType Perc8 is defined. The resolution, physical lower and upper limits as well as the offset and unit of this

**Figure 4.22: Sheet 08\_DataTypes\_Enumeration - Example of Enumeration DataType**

Example: In the above screen shot, an Enumeration DataType TrsmTyp1 is defined. All permissible values of the Enumeration DataType are also included in the AI Table.

The meta-classes ApplicationArrayDataType and ApplicationRecordDataType provide the means to define composite DataTypes. Such a composite DataType is required, if the application software wants to have access to the individual elements of the composite as well as to do operations with the whole composite, e.g. wants to communicate

36 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**DataType**

**AI Table Reference:**

DataType are also shown in the screen shot.

Work Sheet Name: 08\_DataTypes\_Enumeration

**4.2.5.1.2 Application Composite Data Types**

the complete record or array in a single transaction.

AUTOSAR\_ApplicationInterfaces.xls [\[1\]](#page-121-1)

**Figure 4.23: Data Types Composite**

It is possible to use a combination of ApplicationArrayDataType and Application-RecordDataType, so that an ApplicationArrayDataType could be defined as ApplicationRecordElement of an ApplicationRecordDataType and in the same manner, an ApplicationRecordDataType could be used as the base type of an ApplicationArray-DataType. The creation of nested ApplicationComposite DataTypes is also possible.

37 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**4.2.5.1.3 ApplicationArrayDataType**

AUTOSAR\_ApplicationInterfaces.xls [\[1\]](#page-121-1) Work Sheet Name: 09\_DataTypes\_Array

elements, each of DataType 'P1'.

**AI Table Reference:**

**4.2.5.1.4 ApplicationRecordDataType**

AUTOSAR\_ApplicationInterfaces.xls [\[1\]](#page-121-1) Work Sheet Name: 11\_DataTypes\_Record

**AI Table Reference:**

the element index runs from 0 to (maxNumberOfElements-1).

An ApplicationArrayDataType may contain maxNumberOfElements of ApplicationArrayElements. Each of these ApplicationArrayElements must have the same type. When referring to an element of an array within the software-component descriptions,

**Figure 4.24: Sheet 09\_DataTypes\_Array - Examples of Array DataType**

Example: The standard variables of DataType array used in application component development are listed here for reference. Array DataType "TirePPerWhl1" contains 5

A declaration of ApplicationRecordDataType describes a nonempty set of objects, each of which has a unique identifier with respect to the ApplicationRecordDataType and each has its own ApplicationDataType. The ShortName of each ApplicationRecordEle-

38 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

ment within the scope of an ApplicationRecordDataType must be unique.

**Figure 4.25: Sheet 11\_DataTypes\_Record - Example of Record DataType**

Example: The "IndcrTurnSeq1" is a record type variable to represent the turn indicator sequence. The record DataType 'IndcrTurnSeq1' contains 5 elements', each element

An important part of the semantics associated with a DataType is its physical dimension. Units are used to augment the value with additional information like m/s or liter. This is necessary for a correct interpretation of the physical value for input and output

39 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

represented in a unique row defined with a corresponding DataType.

processes. The unit involves information about its physical dimensions.

<span id="page-38-0"></span>**4.2.6 Physical Units**

**Figure 4.26: Units**

The unit references one physical dimension. If the physical dimensions of two units are

**Figure 4.27: Sheet 13\_Units - Example of Unit**

40 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

M2::AUTOSARTemplates::SWComponentTemplate::DataType::Units [\[2\]](#page-121-2)

identical, a conversion between them is possible.

AUTOSAR\_ApplicationInterfaces.xls [\[1\]](#page-121-1)

**Meta Model Reference:**

Work Sheet Name: 13\_Units

**AI Table Reference:**

Example: The unit represented as 'DegCgrd', belonging to the physical dimension of

This meta-class represents the ability to express the relationship between a physical

Note that this is still independent of the technical implementation in data types. It only

CompuMethods in general shall be reuseable and not fixed to a specific data type. CompuMethods can be referenced by any kind of datatype which need such described computational features; the reuse is strongly recommended and mandatory for float datatypes definition. Application Interface Tooling (AIT) tool support such cross referencing of parameters. For more information, Refer SW-C and System Modeling Guide

The following example illustrates how a linear conversion is specified using Com-

41 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

specifies the formula how the internal value corresponds to its physical pendant.

'thermodynamic temperature'.

<span id="page-40-0"></span>**4.2.7 Computation Methods**

[\[4\]](#page-121-4).

puMethod.

F[kmh] = 30[kmh] + 2[kmh] ∗ x

**<COMPU-METHOD>**

value and the mathematical representation.

**4.2.7.1 Example of Linear Conversion**

**<CATEGORY>**LINEAR**</CATEGORY>**

**<COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES> <COMPU-SCALE>**

**<SHORT-NAME>**LinearExample**</SHORT-NAME>**

**<UNIT-REF DEST=**"UNIT"**>**kmh**</UNIT-REF>**

**<COMPU-RATIONAL-COEFFS> <COMPU-NUMERATOR> <V>**30**</V> <V>**2**</V>**

**</COMPU-NUMERATOR> <COMPU-DENOMINATOR>**

**</COMPU-DENOMINATOR> </COMPU-RATIONAL-COEFFS>**

**<V>**1**</V>**

**</COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-METHOD>**

**</COMPU-INTERNAL-TO-PHYS>**

<span id="page-41-0"></span>**4.2.8 Keyword and KeywordSet**

An important part of defining short names for component types, ports, PortInterfaces or data elements is to make use of the predefined keywords in AUTOSAR and their abbreviations. The advantage is, that this results in relatively short names with established meaning. The Keywords are aggregated under the category KeywordSets\_Blueprint.

**Figure 4.28: Class diagram for Keyword and KeywordSet**

**Figure 4.29: Sheet 04\_Keywords**

• **ShortName:** represent the unique name of the keyword, it's not involved in name

• **abbrName:** specifies the abbreviated name of the keyword and it's used to build

• **classification:** describe the semantic field of the keyword (Mean-Environment-

If not differently specified in the rest of the document the term keyword will refer to the longName of the keyword, while the abbreviated name could be referred as "abbrName

42 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

Device, Action-PhysicalType, Condition-Qualifier, Index, Preposition)

From Figure above, each keyword is described by the following attributes:

• **longName:** represent the long form of the keyword (Preparation)

construction (Prepn in above e.g)

attribute" or "keyword abbreviation" as well.

**<SHORT-NAME>**AISpecification**</SHORT-NAME>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<SHORT-NAME>**KeywordSets\_Blueprint**</SHORT-NAME>**

The resulting xml outputs is as under:

ShortNames

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

• **desc:** represent the definition of the keyword

**<KEYWORD-SET>**

**<KEYWORDS> <KEYWORD>**

**<SHORT-NAME>**KeywordList**</SHORT-NAME>**

Abbreviations**</L-4></LONG-NAME>**

**<SHORT-NAME>**Prepn**</SHORT-NAME>**

functionality**</L-2></DESC> <ABBR-NAME>**Prepn**</ABBR-NAME>**

**<CLASSIFICATIONS>**

**</CLASSIFICATIONS>**

a defined sequence. These are described further in [\[4\]](#page-121-4).

**</KEYWORD>**

...

**<LONG-NAME><L-4 L=**"EN"**>**AUTOSAR Keywords and Keywords

**<LONG-NAME><L-4 L=**"EN"**>**Preparation**</L-4></LONG-NAME>**

**<DESC><L-2 L=**"EN"**>**this characteristic is used to express a

**<CLASSIFICATION>**Condition-Qualifier**</CLASSIFICATION>**

In order to build readable and understandable names, keywords shall be arranged according to semantic rules. Such rules define **Semantic Fields** that must be used in

43 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

general status of preparation, e.g. processing of certain tasks before an activation of a certain component or

<span id="page-43-0"></span>**5 Backward Compatibility**

In course of the AUTOSAR standard development, it was recognised with newer releases that the standard was not compatible with its predecessor version. This in turn resulted in severe integration issues especially for configurations that intended to use

Therefore, AUTOSAR introduced the Backward Compatibility requirement for new concepts to ensure smooth and error free operation of software with mixed versions of

Three use-cases induce three kinds of compatibility statements that will be provided by AUTOSAR- the respective document owners provide list of changes with analysis

For the Application wise backward compatibility, it considers that set of modules of an AUTOSAR release that has an effect on the interaction of application software compo-

Horizontal "application-compatibility" (only standardized Application Interfaces are re-

• Old scenario: Application development based on standardized Application Inter-

• New scenario: The Applications shall be updated with respect to the standardized

• Question: Do the new standardized Application interfaces work with the older

44 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

(unchanged) standardized Application interfaces without adaptations?

Hence, the use case definition for Application Interfaces is derived to be:

certain modules from the updated version of the specification.

of impact on the three kinds of Backward Compatibility.

• Specification-wise backwards compatibility

• Bus backwards compatibility

• Application backwards compatibility

faces defined in e.g. release R4.0.3

Application Interfaces of e.g. release R4.1.1

<span id="page-43-1"></span>**5.1 Introduction**

implementations.

nents.

garded)

if Qi+1 is able to take the place

if blueprint Qi+1 is able to

that again is referenced by ports (which were left

if Qi+1 is compat-

if

that

<span id="page-44-0"></span>**5.2 Backward Compatibility Definition**

• A product Qi+1 is said to be compatible to product Q<sup>i</sup>

.

ible to Q<sup>i</sup> and Qi+1 is a successor of Q<sup>i</sup>

signed according to application interface Q<sup>i</sup>

• has the same number of dataElementPrototypes

• names of dataElementPrototypes are the same

• Datatypes of the dataElementProtopes are compatible

take the place of blueprint Q<sup>i</sup>

• A product Qi+1 is said to be backwards compatible to product Q<sup>i</sup>

• InterfaceBlueprint of Portblueprint complies to interface of port

Therefore the definition in the context of Application Interfaces is:

• A blueprint Qi+1 is said to be compatible to blueprint Q<sup>i</sup>

According to AUTOSAR;

untouched).

**Example:**

• ...

PortCompliance is:

InterfaceCompliance is:

• ShortNames are equal

designed for product Q<sup>i</sup>

of Q<sup>i</sup>

**Figure 5.1: Illustrative representation of Backward Compatibility**

.

• Application Interface Qi+1 is said to be compatible to application interface Q<sup>i</sup>

application interface Qi+1 is able to take the place of application interface Q<sup>i</sup>

45 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

again is referenced by a system (which were left untouched) and which was de-

.

that again is interacting with other products (which were left untouched)

The Backward Compatibility requirement is a necessary precondition in order to enable

In an ECU developed based upon e.g. release R4.0.3 - the standardized Applications Interfaces shall be updated to the new standardized Application Interfaces of e.g. re-

**Figure 5.2: Example representation of BWC w.r.t. Application Interfaces**

• The standardized Application Interfaces are updated to latest releases; every-

46 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

exchange of SWC with new standardized Application Interfaces.

• ...

**Explanations**

lease R4.1.1

Preconditions:

thing else stays the same

• The SWC is recompiled

• Configurations are semantically equivalent

**Figure 5.3: BWC with reference to Blueprints**

Elements affecting Backward Compatibility; if these elements are changed, backward compatibility is affected (Refer SW-C and System Modeling Guide [\[4\]](#page-121-4), Future exten-

**–** Enumeration value, enumeration value name

**–** Resolution, physical limits, offset, unit

**–** Number of elements, type of elements

**–** Number of elements, elements name, elements type

**–** Number of data elements, name of data elements, type of data elements

47 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

sions (ch. 5.4))

• Short name

• Enumeration data type

• Continuous data type

• Array data type

• Record data type

• Sender-receiver interface

• Client-server interface

**–** Operation name, number of arguments, argument names, argument data

• For any change in a **port blueprint** and it's referenced elements (PortInterfaces, application data types and units) a new version of all affected elements shall be created. Exception: changes to descriptive elements (unless the meaning of

• New elements use same defined sequence numbering as currently used for in-

• Descriptive elements doesn't obligatory\* lead to a new version. This is applied to

Note: In case a descriptive element of a blueprint changes in a way that it's meaning with regard to the original blueprint is also changed, a new version of all affected

48 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

terfaces (see SW-C and System Modeling Guide [\[4\]](#page-121-4), Chapter 5.4).

types, argument in/out property

original element is not modified)

the following elements:

<span id="page-47-0"></span>**5.3 Summary**

• Description

• LongName

• Introduction

elements shall be created.

For AI, R4.0.3 is the basis for BWC.

<span id="page-48-0"></span>**6 Life Cycle States**

**Definition of "Life Cycle" [\[15\]](#page-121-15)**

element in parallel to its version information.

<span id="page-48-2"></span>**6.2 Representation in AI Table**

In order to support evolution and backward compatibility of the standardized model elements like port prototype blueprints, PortInterfaces, keyword abbreviations and other STANDARD or BLUEPRINT elements, AUTOSAR needed to support life cycles states.

The course of development/evolutionary stages of a model element during its life time. A life cycle consists of a set of life cycle states. A life cycle state can be attached to an

A typical life cycle is {valid, obsolete} and means that a valid element is up to date when first introduced but is substituted later by a new one and therefore gets the life

Version: refers to the information traced within the journey of its development to bring

Life Cycle traces the journey of an element from its point of mainstream introduction

In order to support the introduction of Life Cycle states in the AI Table, new columns

**Figure 6.1: Representation of Life Cycle States in AI Table**

The description of the columns is indicated below. Currently there are two Life Cycle

• Obsolete (with a reasoning for its obsolescence and an alternative provided)

49 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

• Valid (default state which is left blank in column "Life Cycle State")

have been added to the affected sheets as depicted in the Figure below.

Life Cycle states is further described in Ch 11 of the GenericStructureTemplate [\[6\]](#page-121-6).

An element's "Life Cycle state" is different from its "Version" in that:

to existence (example: proposal, in work, released...) where as

<span id="page-48-1"></span>**6.1 Introduction**

cycle state "obsolete".

until its obsolescence.

states defined for AI usage:

It is also possible there are two entries available for the attribute "Use Instead". In such

• Life Cycle State valid in case of an empty field

Comment • comment field, e.g. reason not to use the model element any more

this element became obsolete

Please note, that the respective changes to the layout of the AI Table are not reflected

50 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

Use Instead • reference to the model element short name that will replace the obsolete

• Life Cycle State obsolete in case of "obsolete" in the field

Expiry Date • AUTOSAR revision for expiry date in the form of R4.1.1, i.e. the version, when

• in case of two entries in this column, these are separated by a comma (,)

Life Cycle State Extension for Life Cycle concept:

model element

a case, the entries are separated by a comma (,).

Worksheets Column Desc. Explanation

in the other figures throughout this document.

04\*, 05\*, 06\*, 07\*, 08\*, 09\*, 11\*, 13\*,

04\*, 05\*, 06\*, 07\*, 08\*, 09\*, 11\*, 13\*,

04\*, 05\*, 06\*, 07\*, 08\*, 09\*, 11\*, 13\*,

04\*, 05\*, 06\*, 07\*, 08\*, 09\*, 11\*, 13\*,

15\*

15\*

15\*

15\*

<span id="page-50-0"></span>**6.3 Representation in meta model and arxml**

**Figure 6.2: Definition of Life Cycle - meta model representation**

• AUTOSAR\_MOD\_GeneralDefinition\_LifeCycle.arxml: Definition of a life cycle state that is applicable globally in the AUTOSAR project and also used in the Basic SW area (LifeCycleStateDefinitionGroup). This file is not part of the AI deliverables and is only referenced from inside AUTOSAR\_MOD\_GeneralDefinitions.zip

• AUTOSAR\_MOD\_AISpecification\_<Element>\_LifeCycle\_Standard.arxml:Application of a life cycle - refers to elements defined within the Application Interfaces and their associated LifeCycleState (LifeCycleInfoSet). There is one

51 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

The Life Cycle information of elements is available in the xml files generated under

folder.

file per model element and is part of the AI deliverables inside the AU-

For instance, from the above table, it is seen that the Port AbsFlgActv is set to Obsolete

The same is reflected in the arxml extract in file AU-TOSAR\_MOD\_AISpecification\_PortPrototypeBlueprint\_LifeCycle\_Standard.arxml

PortPrototypeBlueprints\\_Blueprint"**>**AbsFlgActv**</LC-OBJECT-REF>**

**<L-1 L=**"EN"**>**Port short names consolidation: receivers should use

PortPrototypeBlueprints\\_Blueprint"**>**AbsCtrlIntvg**</USE-INSTEAD-REF>**

The AUTOSAR\_MOD\_AISpecification\_<Element>\_LifeCycle\_Standard.arxml contains only those elements that are marked as Obsolete (since default value is Valid) and the corresponding element to be used instead, i.e. the substitute of the obsolete element. The expiry version defines the begin of the period of the element being obsolete, i.e. the first AUTOSAR release where this element was set from valid to

52 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

TOSAR\_MOD\_AISpecification.zip folder.

**<LC-OBJECT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT" **BASE=**"

**<USE-INSTEAD-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT" **BASE=**"

**<AR-RELEASE-VERSION>**4.1.1**</AR-RELEASE-VERSION>**

short name of providers.**</L-1>**

and referred to Use Instead AbsCtrlIntvg.

as shown below. **<LIFE-CYCLE-INFO>**

**<PERIOD-BEGIN>**

**</PERIOD-BEGIN>**

**<USE-INSTEAD-REFS>**

**</USE-INSTEAD-REFS> </LIFE-CYCLE-INFO>**

obsolete, in this case "R.4.1.1".

**<REMARK> <P>**

**</P> </REMARK>**

<span id="page-52-0"></span>**7 View Concept in Application Interfaces (Variant**

A Variant Handling Concept will help to implement different architectures in the vehicle using application interfaces. With the port prototype blueprint concept the final end-toend communication of an interface will be performed by the configuration of a system. This will also allow different configurations of physical vehicles such as compact car, premium car, to truck applications to be included in the standardization of application

As AUTOSAR only standardizes blueprints, there is no necessity to implement variant handling in the AI specification. It is easily possible to add new blueprint elements for every variant needed. To differentiate between different variants, different views are introduced. A view allows filtering for blueprint elements for a specific variant or use case. For example, if a view for "trucks" is introduced, it would be possible to filter for the "truck" view, i.e. to filter for all blueprint elements that are relevant for the use case

<span id="page-52-2"></span>**7.2 Implementation in Application Interfaces and Meta Model Rep-**

The views defined by 10.x are in a package of Category BLUEPRINT. The reason for

For the first introduction of views, only views for each domain are introduced, i.e. the views "Body" (Body), "Powertrain" (Pt), "Chassis" (Chassis), "Occupant and Pedestrian Safety" (OccptPedSfty) and "Multimedia, Telematics and HMI" (MmedTelmHmi). More views might be added for future releases. Currently, these views can be specified for PortPrototypeBlueprints and ApplicationDataTypes in the AI Table. The elements belonging to a specific view are marked with the terms in brackets, e.g. as "Pt", "Body" or "Chassis" under the "Views" column in the AI Table sheets as shown below. Upon

53 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

this is, that in a company environment, additional elements may be added.

setting the filter, the respective collection of elements can be seen.

**Handling)**

<span id="page-52-1"></span>**7.1 Introduction**

interfaces.

"trucks".

**resentation**

**Figure 7.1: Representation of Views in AI Table**

Additionally, it is also possible that 'multiple views' can be assigned to a single model element. For instance, in above Figure we see that a single model element (BodyPitchAgAbsltEstimd) has two views assigned to it (Chassis and Pt) respectively sepa-

Please note, that the respective changes to the layout of the AI Table are not reflected

For some use cases it is necessary to establish a collection of elements. Such collections are orthogonal to packages. Therefore a collection resides in a package but is established by associations to the collected elements as seen in the Figure below. For the Application Interfaces however, only a subset of this methodology will be used and

The different views will be specified in form of collections with the category SET and

54 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

rated by a 'comma'.

in the other figures throughout this document.

further details can be seen in [\[6\]](#page-121-6).

the element role PART\_OF\_SUBSET.

**Figure 7.2: Representation of Collections in Meta Model**

Two collections will be specified to define the views, one with autoCollect=REF-ALL

REF-ALL means that this collection automatically will include all referenced model el-

REF-NONE means that this collection does not include any referenced model ele-

For the generated XML the two generated collections will define the respective content.

55 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

ments. That means that only the listed elements of the collection will belong to it.

and the other one with autoCollect=REF-NONE.

ements. These elements are not listed within the collection.

With reference to xml extract below:

views.

**<ADMIN-DATA>**

**</ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>**

CompuMethod and Unit within the collection.

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\\_4-1-1.xsd"**>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<REFERENCE-BASES> <ELEMENTS>**

**<COLLECTION>**

**<ELEMENT-REFS>**

**> </COLLECTION>**

**<COLLECTION>**

...

**<L-4 L=**"EN"**>**AUTOSAR**</L-4>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<LANGUAGE>**EN**</LANGUAGE>**

**<USED-LANGUAGES>**

**</USED-LANGUAGES>**

**<LONG-NAME>**

**</LONG-NAME> <AR-PACKAGES> <AR-PACKAGE>**

The collection with autoCollect=REF-ALL contains a PortPrototypeBlueprint (AbsCtrlIntvg). That means that the referenced model elements like PortInterface, Application-

The collection with autoCollect=REF-NONE contains a PortPrototypeBlueprint (AbsCtrlIntvg) and the referenced model elements like PortInterface, ApplicationDataType,

For the specification of the views within the AI table it is sufficient to mark a PortPrototypeBlueprint on one sheet, e.g. the provider. That means it will belong to the view even if it is not marked on the receiver side. Also, it is possible to have two different views specified on different sheets. The XML generation will consider all the specified

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

DataType, CompuMethod and Unit also belong to this collection.

**<L-10 L=**"EN" **xml:space=**"default"**>**English**</L-10>**

**<SHORT-NAME>**AISpecification**</SHORT-NAME>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<CATEGORY>**SET**</CATEGORY>**

**<CATEGORY>**SET**</CATEGORY>**

**<SHORT-NAME>**Collections\_Blueprint**</SHORT-NAME>**

**<SHORT-NAME>**ChassisRefAll**</SHORT-NAME>**

**<ELEMENT-ROLE>**PART\_OF\_SUBSET**</ELEMENT-ROLE>**

**<ELEMENT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT" **BASE=**"

PortPrototypeBlueprints"**>**AbsCtrlIntvg**</ELEMENT-REF**

**<AUTO-COLLECT>**REF-ALL**</AUTO-COLLECT>**

**<SHORT-NAME>**Chassis**</SHORT-NAME>**

56 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<AUTO-COLLECT>**REF-NONE**</AUTO-COLLECT>**

CtrlSts1**</ELEMENT-REF>**

CtrlSts1**</ELEMENT-REF>**

57 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<ELEMENT-REFS>**

**>**

**-REF>**

**</COLLECTION>**

... **</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

**<ELEMENT-ROLE>**PART\_OF\_SUBSET**</ELEMENT-ROLE>**

**<ELEMENT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT" **BASE=**"

**<ELEMENT-REF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**" PortInterfaces"**>**AbsCtrlIntvg1**</ELEMENT-REF> <ELEMENT-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

**<ELEMENT-REF DEST=**"UNIT" **BASE=**"Units"**>**NoUnit**</ELEMENT**

PhysicalDimensions"**>**NoDimension**</ELEMENT-REF> <ELEMENT-REF DEST=**"DATA-CONSTR" **BASE=**"DataConstrs"**>**

**<ELEMENT-REF DEST=**"PHYSICAL-DIMENSION" **BASE=**"

PortPrototypeBlueprints"**>**AbsCtrlIntvg**</ELEMENT-REF**

**BASE=**"ApplicationDataTypes"**>**CtrlSts1**</ELEMENT-REF> <ELEMENT-REF DEST=**"COMPU-METHOD" **BASE=**"CompuMethods"**>**

<span id="page-57-0"></span>**8 Structure of Application Interfaces (AI) Table**

A brief overview of the sheets can be found in 02\_General\_Purposes of the AI Table.

The following section gives a detailed explanation of the structure with graphical representations. The essential sheets of the AI Table are listed below; a complete list can

These are the sheets relevant for modifying contents of the AI Table for standardized application interfaces without taking into account administrative sheets. Administrative sheets contain the results of consistency checks and they are filled in automatically by the macros. The sheets might have to be checked by the user after consistency check

05... compositions, components Definition of compositions and components along with its

In the following sections, all the main categories of the sheets are explained in detail.

Note: All the figures and screenshots shown in the following sections are only examples

The "04\_Keywords" work sheet of the AI Table contains the Keywords and abbreviations for them. The columns "Short Name","Long Name", "Abbr Name" and "Description" are used to define Keywords (e.g. Accept), keywords abbreviation (e.g. Acpt) which are commonly agreed in AUTOSAR. These defined keyword abbreviations are used to define short names of standardized Meta model elements (e.g. Port, PortInter-

58 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

07\_DataTypes\_ContinuousValue Definition of DataTypes for continuous values 08\_DataTypes\_Enumeration Definition of DataTypes for enumerations 09\_DataTypes\_Array Definition of DataTypes for arrays 11\_DataTypes\_Record Definition of DataTypes for records

ports

Definition of sender/receiver interface ClientServerInterface

The AI Table is referenced as [\[1\]](#page-121-1).

be referenced in Section [8.2.](#page-75-0)

macros are executed.

06\_Interface\_DataElements 06\_Interface\_ClientServer

<span id="page-57-2"></span>**8.1.1 Sheet 04\_Keywords**

<span id="page-57-1"></span>**8.1 Main sheets of the AI Table**

**Sheet number Content**

04\_Keywords Definition of keywords

13\_Units Definition of units

and they may not match exactly to the AI Table content.

15\_Redirected\_Ports Definition of redirected ports

face) in the AI Table. The Keywords sheet is shown in Figure [8.1.](#page-58-1)

<span id="page-58-1"></span>**Figure 8.1: Sheet 04\_Keywords - Example of Keywords**

In certain cases it is observed that the Keywords could have multiple meanings depending on the context of usage. For instance the cases where the Abbr Name of the Keyword is the same, eg "At" may be used as a "Preposition" or also as "Automatic Transmission" as seen in Figure below. Such keyword entries are repeated wherein two separate entries are made with same Abbr Name and corresponding short names and classification is updated based on usage. The Description and Classification of

**Figure 8.2: Sheet 04\_Keywords - Multiple meaning of Keywords**

The TopLevel worksheet contains inter-domain PortPrototypes and PortInterface connection matrix. PortInterface short name, port short name, port long name, port description of each of the entries are present in columns with headings "PortInterface ShortName" "ShortName of Port", "Long name of Port" and "Description of port" respectively. After these columns administrative columns (Initiator WP and Milestone[1](#page-58-2)

and consistency check results matrix columns are present (For consistency check un-

After the administrative columns, communication related information is provided in 'transmissionAcknowledgement Timeout' and 'canInvalidate' columns. 'Transmission-Acknowledgement Timeout' column specifies the number of seconds before an error

<span id="page-58-2"></span><sup>1</sup>The quality of data visible within the AI Table is always with a quality indicator based on a combination taken from step numbers and milestones like SxMSy (where x could be 0, 1, 2, 3 ... and y could be 1, 2, 3, 4). Milestones field needs to be changed manually always after a review or after any modification to the model elements. Milestone of the PortInterface cannot be higher than the milestone of the DataType. Similarly, the milestone of the port cannot be higher than the milestone of the PortInterface.

59 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

derstanding refer sheet 102\_User\_Documentation in AI Table).

the Keyword differentiates its usage and meaning.

<span id="page-58-0"></span>**8.1.2 Sheet 05\_TopLevel**

AUTOSAR CP R24-11

)

is reported or in case of allowed redundancy, the value is sent again. 'canInvalidate' column provides the status whether the component can actively invalidate data. The information 'TransmissionAcknowledgement Timeout' and 'canInvalidate' are not created

After the grey marked 'consistency check' columns, yellow marked 'TopLvl' column is present. This yellow marked column has no functional meaning in this sheet. Each domain is represented in the following columns. The short name of composite composition type (e.g. Body) and short name of composite composition prototype (e.g. Body)

For each entry of PortInterface and its corresponding port, a inter domain link (data

The column "core cond opt" was defined to represent whether the respective Port belongs to the Core functionality of the SWC (Core) or it is just present Conditionally

The 'IV' column is used to specify the initial value in case the sending component is not yet initialized. If the sender also specifies an init value the receiver's value will be

The 'components specific description' is used to specify any additional remarks for the ports that will be considered for the description/introduction [Refer [\[2\]](#page-121-2)] attribute for the

As per AUTOSAR definition there should be a unique provider, resulting in only one column "P" marked with "X" per entry. As data can be received by more than one port,

In some use cases, the P or R columns in the sheet could have the short name of a port written directly in the cell instead of an 'X'. This could happen if the short names of the ports are not identical in different domains or due to modeling of the component

For every port, its corresponding PortInterface is defined with the data elements (for SenderReceiver interface) or arguments for operations (for Client-Server interface). Details of their definition and specification are available in sheets 06\_Interface\_DataElements and 06\_Interface\_ClientServer as part of the interface definition.

60 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

exchange connection) is established with an 'X' in column 'P' or 'R' as required.

used. This information is not created in the XML file generated by the macro.

are mentioned in separate rows for each domain column.

• Existence of port (with headline" core cond opt")

• Description (with headline components specific description)

(Cond). This information is however ignored in ARXML generation.

several "R" columns can be marked with "X" per entry.

Each domain column contains 5 sub columns

• Provider port (with headline 'P")

• Receiver port (with headline 'R")

• Initial value (with headline IV) and

PortPrototype in the XML file.

due to multiple instantiation.

in the generated XML file.

The below diagram shows inter domain interface definitions, for simplicity only two

**Figure 8.3: Sheet 0500\_TopLevel - AI Table inter domain interface definitions**

**Figure 8.4: Sheet 06\_Interface\_DataElements - Interface Specification**

**Figure 8.5: Sheet 07\_DataTypes\_ContinuousValue - ContinuousValue DataType defini-**

61 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

domains "Body "and "Pt" are shown.

**tion**

**Figure 8.6: Sheet 13\_Units - Unit Definition**

In above diagrams the Interface assignment information flow in AI Table is shown by

In ideal case of standardization, there should not be any open ports, but in current release of the AI Table some connections are left open. So in "TopLevel" open ports are allowed although it is not a desired situation. Open ports are those ports which could be defined as provider "P" only or receiver "R" only and there is no closed connection

These worksheet contents are very similar to the contents explained in the "TopLevel" worksheet. For each of the domains a worksheet exists with the format "050x\_<Domain Name / Composite composition>" (e.g. 0501\_Body) which contains the intra domain SoftwareComposition data exchange matrix. Following this first worksheet the domain can have several worksheets "050xy\_<Domain composition type name (Decomposed composition)>" (e.g. 050101\_CentralLocking) will have the intra sub compositions / SW components data exchange matrix. For all the domains worksheet naming and

Below diagram is example for the for "Body" Domain worksheet, in this diagram for

62 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

organization is arranged in the manner as explained above with example.

Below diagram shows the "Body" domain composition work sheets.

Red rectangle boxes.

<span id="page-61-0"></span>**8.1.3 Sheets 050xxxxx**

established between SWCs across domains.

simplicity limited information is shown.

**Figure 8.7: Sheet 0501\_Body - Body Domain Composition Worksheet**

The first worksheet of each domain represents the Toplevel interface matrix for that domain. Corresponding worksheets of the domain are containing information about port and PortInterface connection matrix for each of the SW composition / component.

PortInterface short name, port short name, port long name, port description are present in columns with headings "PortInterface ShortName" "ShortName of Port", "Long name of Port" and "Description of port" respectively. After these columns administrative columns and consistency check results matrix columns are present (For consistency check understanding refer sheet 102\_User\_Documentation in AI Table). In headline row each domain ShortName of component / composition type and ShortName of component / composition prototype are mentioned in different columns depending upon the

For each entry of PortInterface and its corresponding port, a inter domain link (data exchange connection) is established with an 'X' in column 'P' or 'R' as required. As per AUTOSAR definition there should be a unique provider, resulting in only one column "P" marked with "X" per entry. As data can be received by more than one port, several

The column "core cond opt" was defined to represent whether the respective Port belongs to the Core functionality of the SWC (Core) or it is just present Conditionally

The 'IV' column is used to specify the initial value in case the sending component is not yet initialized. If the sender also specifies an init value the receiver's value will be

The 'components specific description' is used to specify any additional remarks for the ports which will be considered for the description/introduction [Refer [\[2\]](#page-121-2)] attribute for

63 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

used. This information is not created in the XML file generated by the macro.

(Cond). This information is however ignored in ARXML generation.

Each of the worksheets contains the following information

number of component / composition.

the PortPrototype in the XML model.

"R" columns can be marked with "X" per entry.

In some use cases, the P or R columns in the sheet could have the short name of a port written directly in the cell instead of an 'X'. This could happen if the short names of the ports are not identical in different domains or due to modeling of the component

For every port, its corresponding PortInterface is defined with the data elements (for SenderReceiver interface) or arguments for operations (for Client-Server interface).

Details of their definition and specification are available in the sheets 06\_Interface\_DataElements and 06\_Interface\_ClientServer as part of the interface definition.

Example diagrams for data information flow across other worksheets are available in

This work book sheet contains all the SenderReceiverinterfaces referenced in any of worksheets 05xx domain / composition. Each of the Sender-Receiver interfaces can be used in all the 05xx domain / composition worksheets more than once. One interface

In this sheet, PortInterface ShortName and PortInterface longname of each of the interfaces are present in columns with headings "SenderReceiverInterface ShortName" and "Long Name" respectively. After these columns administrative data columns and the "Description" column are present. The "Description" column contains the description of the PortInterface. For each of the interfaces at least one data element (Variable Data Prototype) has to be specified. It is also allowed to specify more than one data elements. At the moment in current AI Table a maximum of 6 data elements is used, but if required more data elements can be added. Every data element has data element name, DataType, description of the data element, queuing information and signal quality information in separate columns with headings "Name", "Type", "Description", "Queuing" and "Signal Qualifier" respectively. The 'Queuing' column indicates the way the DataElement must be processed at the receiver's side. TRUE: elements added to a queue in FIFO data structure; FALSE: last is best semantics applies. This information is not exported yet in the XML model and currently not used. The column 'Signal Qualifier' provides additional information on the quality of the signal and its representation. This information is not exported yet in the XML model, and its usage is still under discussion. Data type for each data element can be of continuous value or enumeration or array or record DataTypes, these are defined in the worksheets "07\_DataTypes\_ContinuousValue","08\_DataTypes\_Enumeration","09\_DataTypes\_Array",

In addition, this worksheet has columns marked with grey color headings which are

The diagram below shows the data information flow between the interfaces worksheet 06\_Interfaces\_DataElements and the DataType worksheets (e.g.

64 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

07\_DataTypes\_ContinuousValue) marked with red rectangular boxes.

<span id="page-63-0"></span>**8.1.4 Sheet 06\_Interfaces\_DataElements (SenderReceiverInterface)**

due to multiple instantiation.

can also be used for different ports.

"11\_DataTypes\_Record" respectively.

used for consistency check results.

Chapter [8.1.2.](#page-58-0)

**Figure 8.8: Sheet 06\_Interface\_DataElements - AI Table Sender-Receiver-interfaces**

**Figure 8.9: Sheet 07\_DataTypes\_ContinuousValue - AI Table ContinuousValue DataType**

**Figure 8.10: Sheet 13\_Units - Unit definition**

Since PortInterfaces are designed to support reusability, it is recommended to reuse already defined SenderReceiver PortInterfaces for PortPrototypes with same kind of

Figure [8.11](#page-65-0) demonstrates the reusability of PortInterfaces. In the example shown below the PortInterface BodyRollAg1 is used by the PortPrototypes BodyRollAgAbsltEstimd, BodyRollAgRelEstimd and BodyRollAgRelMeasd. These PortPrototypes are received by the SW-Component Esc. The PortPrototypes BodyRollAgAbsltEstimd and BodyRollAgRelEstimd are provided by the SW-Component Susp and the PortPrototype Body-

65 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

RollAgRelEstimd is provided by the SW-Component ChassisSnsr.

**specification**

**definition**

information to be transported.

<span id="page-65-0"></span>**Figure 8.11: PortInterface reusability example**

**Figure 8.12: Reusability of DataTypes**

66 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

Similar to PortInterfaces, it is recommended to reuse already defined DataType

Note that some rules in the SW-C and System Modeling Guide [\[4\]](#page-121-4), such as NR044 and

This worksheet contains all the ClientServer interfaces referenced in any of worksheets 05xx composite compositions / decomposed composition. Each of the defined ClientServer interfaces can be used in all the 05xx domain / composition worksheets

In this sheet, PortInterface short name and PortInterface long name of each of the interfaces are present in columns with headings "ClientServerInterface ShortName" and "Long Name" respectively. After these columns administrative data columns and the "Description" column are present. The "Description" column contains the description of the PortInterface. After these columns the operation names of the ClientServer interface are defined. This contains information, operation short name, operation long name and operation description as defined in separate columns with headings "ShortName"," Long Name" and "Description" respectively. One interface consists of multiple operations that will be specified in different rows. For each operation it is allowed to specify any number of arguments. For simplifying AI Table in current state any defined interface can specify maximum three arguments. Every argument has an argument short name, argument long name, argument description, argument DataType, type of the argument (input, output and input as well as output) in separate columns with headings "ArgumentName ShortName", "Long Name", "Description", "DataType" and "IN/OUT/INOUT" respectively. The Data type for each element can be of continuous value or enumeration or array or record types, these are defined in the worksheets "07\_DataTypes\_ContinuousValue", "08\_DataTypes\_Enumeration",

In addition, this work sheet contains columns marked with grey color headings, which

The diagram below shows the data information flow between the interfaces worksheet 06\_Interface\_ClientServer and the DataType worksheets marked with red rectangular

67 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

NR048, are defined in order to enable the reusability of the DataType.

more than once. One interface can also be used for different ports.

"09\_DataTypes\_Array", "11\_DataTypes\_Record" respectively.

are used for consistency check results

boxes.

<span id="page-66-0"></span>**8.1.5 Sheet 06\_Interface\_ClientServer**

<span id="page-67-0"></span>**Figure 8.13: : Sheet 06\_Interface\_ClientServer - AI Table ClientServer interfaces specifi-**

<span id="page-67-1"></span>**Figure 8.14: : Sheet 07\_DataTypes\_ContinuousValue - AI Table ContinuousValue**

The unit for the DataType Nr4 is 'NoUnit' and is represented as '-'. The DataType Nr4 is only a number and does not represent any physical quantity hence there is no unit.

**Figure 8.15: Sheet 13\_Units - AI Table Units Definition**

Since PortInterfaces are designed to support reusability, it is recommended to reuse already defined ClientServer PortInterfaces for PortPrototypes with the same kind of

68 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**cation**

**DataType definition**

information to be transported.

<span id="page-68-0"></span>**8.1.6 Sheet 07\_DataTypes\_ContinuousValue**

"13\_Units" referenced by "Unit Display Name".

are used for consistency check results.

interfaces to DataTypes\_ContinuousValue.

<span id="page-68-1"></span>**8.1.7 Sheet 08\_DataTypes\_Enumeration**

than one row belong to each enum DataType definition.

This worksheet will have DataTypes with different resolution defined to be utilized in any of the PortInterfaces defined in any of worksheets 06xx or in complex DataTypes.

In this sheet, Data type short name, Data type long name and DataType description of each of the DataType definition entry are present in columns with headings "Short Name", "Long Name" and "Description" respectively. Following the administrative data columns resolution and range details of the DataTypes are defined. These columns will have information on minimum number of bits requirement, resolution, physical lower and higher limits, offset value and physical unit are defined, with headings "Minimal Bits Size recommended"," Resolution" , "Physical Lower Limit", "Physical Upper Limit", "Offset" and "Unit" respectively. The Minimal Bits Size recommended is calculated from the macro with inputs provided in the resolution, physical lower limit, higher limit and offset value columns. Units column utilizes the physical units defined in the work sheet

Also, there is a column "Is float" used to mark if a DataType is recommended for usage

In addition this worksheet contains columns marked with grey color headings and these

Figure [8.13](#page-67-0) and Figure [8.14](#page-67-1) present above show the data information flow between

This worksheet contains enumeration DataTypes with value to be utilized in any of the

In this sheet, Enumeration (enum) Data type short name, Enum Data type long name and enum DataType description of each of the enum DataType definition entry are present in columns with headings "Data Type Name", "Long Name" and "Description" respectively. Following the administrative data columns information on minimum bits required for enum DataType, value and name of enum elements and comments for each enum are defined in separate columns with headings "Minimal Number of Bits", " value", "name" and "comment" respectively. The Minimal Bits Size required for each enum DataType are calculated from the macro and this value is placed in the first enum element row. Every enum data element value is defined in a separate row, hence more

If the first line of an Enumeration data type definition contains an "X" in column "is boolean", the generator will assign category "BOOLEAN" to the data type. Otherwise, category "VALUE" will be used. Any data type marked "is boolean" must consist of

69 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

exactly two lines of definition, containing literal definitions for values 0 and 1.

PortInterfaces defined in any of worksheets 06xx and complex DataTypes.

as float datatype. In such a case this DataType is marked "x" in this column.

In addition this worksheet contains columns marked with grey color headings and these

The diagrams below show the data information flow between interfaces worksheet to

**Figure 8.16: Sheet 06\_Interface\_DataElements - AI Table SenderReceiver Interfaces**

**Figure 8.17: Sheet 08\_DataTypes\_Enumeration - AI Table non-Boolean enumeration**

**Figure 8.18: 06\_Interface\_DataElements - AI Table SenderReceiver Interface with**

70 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

the enum DataType sheets marked with red rectangular boxes.

are used for consistency check results.

**specification**

**DataType definitions**

**Boolean type Enumeration DataType**

**Figure 8.19: Sheet 08\_DataTypes\_Enumeration - AI Table Boolean enumeration**

This worksheet contains array DataTypes defined to be utilized in any of the PortInter-

In this sheet, Array DataType short name, Array DataType long name and Array DataType description of each of the Array DataType definition entry are present in columns with headings "Data Type Name", "Long Name" and "Description" respectively. Following the administrative data columns information on array elements DataType short name and size of the array are defined in separate columns with headings "Type Name" and " Number of Elements" respectively. Type name of an array can be found in one of the work sheets 07\_DataTypes\_ContinuousValue,

08\_DataTypes\_Enumeration, 09\_DataTypes\_Array and 11\_DataTypes\_Record.

In addition this worksheet contains columns marked with grey color headings and these

The diagrams below show the data information flow between interfaces worksheet 06\_Interfaces\_DataElements to the array DataType sheets marked with red rectan-

**Figure 8.20: Sheet 06\_Interface\_DataElements - AI Table Sender-Receiver-interfaces**

71 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

faces defined in any of work book sheets 06xx and complex DataTypes.

**DataType definitions**

<span id="page-70-0"></span>**8.1.8 Sheet 09\_DataTypes\_Array**

are used for consistency check results.

gular boxes.

**specification**

**Figure 8.21: Sheet 09\_DataTypes\_Array - AI Table array DataType definitions**

**Figure 8.22: Sheet 07\_DataTypes\_ContinuousValue - AI Table ContinuousValue**

**Figure 8.23: Sheet 13\_Units - Unit Definition**

This worksheet contains record DataTypes in which each of the record elements / entries may have different (sub) DataTypes. These are similar DataType definitions like the "C" language structure types. These record DataTypes are defined to be utilized in any of the PortInterfaces defined in any of work book sheets 06xx and complex

In this sheet, record DataType short name, record DataType long name and record DataType description of each of the record DataType definition entry are present in

72 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**DataType definitions**

DataTypes.

<span id="page-71-0"></span>**8.1.9 Sheet 11\_DataTypes\_Record**

columns with headings "Record Type Name", "Long Name" and "Description" respectively. Following the administrative data columns information on number of record data elements in a defined DataType, name of the record element, (sub) DataType of the record element and comments for each element are defined with headings "Number of element", "Name", "Type Name" and " Comment" respectively. Record DataTypes are utilized to store the multiple values of different DataTypes. The record DataTypes can have one or more record elements, each record element will have a different Short-Name and may have different (sub) DataTypes. For every record DataType first row will have the number of the elements defined in the column with heading "Number of element". Each of the record elements is defined in separate rows. Record elements (sub) DataType definition short name can be found in one of the following work sheets 07\_DataTypes\_ContinuousValue, 08\_DataTypes\_Enumeration, 09\_DataTypes\_Array

In addition this worksheet contains columns marked with grey color headings and these

The diagram below shows the data information flow between interfaces worksheet 06\_Interfaces\_DataElements to the record DataType worksheet marked with red rect-

**Figure 8.24: Sheet 06\_Interface\_DataElements - AI Table Sender-Receiver-interfaces**

**Figure 8.25: Sheet 11\_DataTypes\_Record - AI Table Record DataType definition**

73 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

and 11\_DataTypes\_Record.

angular boxes.

**specification**

are used for consistency check results.

**Figure 8.26: Sheet 08\_DataTypes\_Enumeration - AI Table enumeration DataType defini-**

In this sheet, the units used for specification of the continuous DataTypes are defined.

In this sheet, physical unit short name, physical unit long name, physical unit description and physical unit display name of each of the physical unit entry are present in columns with headings "Unit Name (short name)", "Long Name", "Unit Display Name" and "Description" respectively. After these columns, Physical Dimension list columns are present. The seven base quantities of International System of Units are represented between columns E and K. The factor and offset used for the units are mentioned in columns L & M. Following this, administrative data columns and columns

marked with grey color headings used for consistency check results are present.

**Figure 8.27: Sheet 06\_Interface\_DataElements - AI Table SenderReceiverInterfaces**

74 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**tion**

<span id="page-73-0"></span>**8.1.10 Sheet 13\_Units**

**specification**

Units are referenced by the unit display names.

**Figure 8.28: Sheet 07\_DataTypes\_ContinuousValue - ContinuousValue DataType with a**

**Figure 8.29: Sheet 13\_Units - Unit definition**

This sheet is used for providing PortPrototypeBlueprint definitions for ports that have been renamed/redirected in the connection matrix specified in one of the 05 sheets.

As described above, it is possible for any given component prototype to locally rename or redirect the port name given at the beginning of a line by specifying a new port short name in the connection matrix instead of using an "X" in the "P" or "R" fields. In such cases, often the long name and description specified within the first columns in the row will not be correct for the PortPrototypeBlueprint generated for the renamed port.

In order to come to a full definition for these ports, they can either be defined in more detail within the context of another 05 composition sheet; or they can be defined in a generic (i.e. composition type independent way) by adding an entry in worksheet

75 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

<span id="page-74-0"></span>**8.1.11 Sheet 15\_Redirected\_Ports**

15\_Redirected\_Ports.

**unit**

When the macro "Update and Check" detects that one such redirected/renamed port does not have a proper definition, it will create a new entry in Sheet 15. However, it will leave the entries for "long name" and "description" blank; these need to be filled in by a human user. Until the entries are completed, the generator will signal error messages

If a port is defined more than once, i.e. either one of the 05 sheets contains a usable port definition or the same port is defined more than once in sheet 15, the generator will flag the error message "redundant port def. for redirected port" or "unused def. of redirected port". The user should then remove the duplicate entry from Sheet 15 in

**Figure 8.30: Sheet 15\_Redirected\_Ports**

02\_General Purposes Contains a list of column titles in relation to the sheets;

04\_Keywords List of agreed keywords and their abbreviations along with

0500\_TopLevel Toplevel composition contains the information related to

5

76 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

within the table

their usage context description

(e.g. Body, Powertrain)

explanations are given in order to add or change data sets

inter-domain port prototypes of major domain compositions

<span id="page-75-0"></span>**8.2 Complete List of all Sheets of the AI Table**

01\_History History of changes to the table

0501\_Body (1) Body domain composition 050101\_CentralLocking Central locking component 050102\_InteriorLight Interior light component 050103\_MirrorAdjustment Mirror adjustment component 050104\_MirrorTinting Mirror tinting component 050105\_SeatAdjustment Seat adjustment component

05010501\_Seat Seat component 0501050101\_SeatAxis SeatAxis component

Title Content

in consecutive runs.

order to remove the error.

4

Title Content

050106\_ExteriorLight Exterior light component 050107\_WindowControl Window control component 050108\_WiperWasher Wiper washer component 05010801\_NozzleHeater Nozzle heater component 05010802\_Wiper Wiper component 05010803\_Washer Washer component

05010804\_WasherFluidTank Washer fluid tank component 05010805\_RainSensing Rain sensing component 050109\_AntiTheftSystem Anti theft system component 050110\_HornControl Horn control component 050111\_ConvertibleControl Convertible control component 050112\_DefrostControl Defrost control component 050113\_ParkDistanceControl Park distance control component

050114\_Immobilizer Immobilizer component 050115\_BodySensors Body sensors component 050117\_RemoteKeylessEntry Keyless access component 050118\_KeyPad Key pad component 050119\_PassiveEntry Passive entry component

0503\_Chassis (3) Chassis composition

0504\_OPSafety (4) Occupant safety composition

0504102\_SeatBltRmn Seat belt reminder component

13\_Units List of units

The sheets below are administrative sheets and are filled automatically by the macros.

050120\_TerminalClampControl Terminal clamp control component 050121\_SeatClimatization Seat climatization component 0502\_Powertrain (2) Powertrain composition 050201\_CombustionEngine Combustion engine component

050299\_VehicleMotionforPt Vehicle motion for Powertrain component

050301\_CrsCtrlAndAcc Cruise control and adaptive cruise control component

0504001\_OcctPedSftySnrsPool Occupant and pedestrian safety sensor pool component 0504002\_I\_OcctPedSftyActrPool Occupant and pedestrian safety actuator pool component I 0504002\_II\_OcctPedSftyActrPool Occupant and pedestrian safety actuator pool component II 0504002\_III\_OcctPedSftyActrPool Occupant and pedestrian safety actuator pool component III

0505\_MM\_T\_HMI (5) Multimedia, telematics, human machine interface

101\_Description Explanation of results of consistency checks presented in

102\_User\_Documentation Contains a list of available Visual Basic macros and their

5

77 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

06\_Interface\_DataElements List of sender-receiver interface definitions 06\_Interface\_ClientServer List of ClientReceiverInterface definitions 07\_DataTypes\_ContinuousValue List of continuous value DataTypes 08\_DataTypes\_Enumeration List of enumeration DataTypes 09\_DataTypes\_Array List of array DataTypes 11\_DataTypes\_Record List of record DataTypes

15\_Redirected\_Ports List of definition of redirected ports

component

summary dialogue box

functionality.

entries with model elements in relation to milestones. This

relation to milestones and steps. This data is generated by

relation to milestones. The step information will be excluded.

4

Compositions Overview of compositions / components available in the AI

Compositions\_Err Failed consistency check results of compositions and their

Instances Overview of composition prototype (instances) available in

Instances\_Err Failed consistency check results of composition prototypes

90\_ReportMSDiagram Diagram representing history of the distribution of table

90\_ReportMSTable Pivot table history of the distribution of table entries in

90\_ReportMSTableNoSteps Pivot table history of the distribution of table entries in

91\_ReportErrDiagram Diagram representing an overview on detected errors. This

78 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

91\_ReportErrTable Pivot table of detected errors. This data is generated by

Table

decomposition.

the AI Table

(instances)

macros.

macros.

data is generated by macros.

This data is generated by macros.

data is generated by macros.

Title Content

<span id="page-78-0"></span>**9 Relationship between AI Table data and XML Output**

The data from the AI Table, which reflects the structure defined in the AUTOSAR Meta-Model, is used to generate XML descriptions of the AUTOSAR Application Interfaces. The XML descriptions shall adhere to the AUTOSAR Schema [\[16\]](#page-121-16) which is generated

Figure [9.1](#page-78-4) illustrates the dependencies in the XML generation process. Currently, the AI Table reflects the structure for multiple releases in one database, i.e. for R3.0 and R4.0. This common database is then used by the AI XML Generation, to generate XML descriptions for each supported release. This approach implies that not all data from the AI Table will be reflected in all generated XML files as only the data for R4.0

<span id="page-78-4"></span>**Figure 9.1: Dependencies in the XML generation process for application interfaces**

79 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

from the AUTOSAR Meta-Model [\[14\]](#page-121-14).

<span id="page-78-3"></span>**9.1.2 Contents of Generated XML**

• Common elements

The XML files contain descriptions of the following elements:

<span id="page-78-2"></span>**9.1.1 Dependencies of XML Generation**

<span id="page-78-1"></span>**9.1 Overview**

is taken into account.

**–** Package Structure and Categories

**–** References

**–** Descriptions

• Composition Types with

**–** Connectors

• PortPrototypeBlueprints

**–** Ports

• Interfaces

• Units

• Keywords

• Data Constraints

**–** Instance References

**–** Component Prototypes and

**–** Sender-Receiver-Interfaces

**–** BlueprintMappings for PortInterfaces

**–** BlueprintMappings for ApplicationDataTypes

**–** BlueprintMappings for CompuMethods

**–** BlueprintMappings for DataConstrs

80 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**–** Primitive Types with constraints

**–** Client-Server-Interfaces

• Application Data Types, being

**–** Array Types

**–** Record Types

**–** Data Constraints

**–** Computation Methods

**–** Physical Dimension

**–** BlueprintMappings for PortPrototypeBlueprints

**–** Type References

From R4.1.1 onwards, the XML generated from the AI Table is divided into the following .arxml files as shown below. This is due to the AUTOSAR Methodology implications

**–** AUTOSAR\_MOD\_AISpecification\_PhysicalDimension\_Standard.arxml

that require strict separation of categories STANDARD and BLUEPRINT.

the Standard section of the official Release's SVN repository provides:

• AUTOSAR\_MOD\_AISpecification.zip archive , which contains:

**–** AUTOSAR\_MOD\_AISpecification\_Unit\_Standard.arxml

**–** AUTOSAR\_MOD\_AISpecification\_DataConstr\_Blueprint.arxml

**–** AUTOSAR\_MOD\_AISpecification\_CompuMethod\_Blueprint.arxml

**–** AUTOSAR\_MOD\_AISpecification\_PortInterface\_Blueprint.arxml

**–** AUTOSAR\_MOD\_AISpecification\_KeywordSet\_Blueprint.arxml

**–** AUTOSAR\_MOD\_AISpecification\_Collection\_Pt\_Blueprint.arxml

**–** AUTOSAR\_MOD\_AISpecification\_Collection\_Body\_Blueprint.arxml

**–** AUTOSAR\_MOD\_AISpecification\_Collection\_Chassis\_Blueprint.arxml

**–** AUTOSAR\_MOD\_AISpecification\_Collection\_OccptPedSfty\_Blueprint.arxml

**–** AUTOSAR\_MOD\_AISpecification\_Collection\_MmedTelmHmi\_Blueprint.arxml

**–** AUTOSAR\_MOD\_AISpecification\_PortInterface\_LifeCycle\_Standard.arxml

**–** AUTOSAR\_MOD\_AISpecification\_CompuMethod\_LifeCycle\_Standard.arxml

**–** AUTOSAR\_MOD\_AISpecification\_DataConstr\_LifeCycle\_Standard.arxml

**–** AUTOSAR\_MOD\_AISpecification\_Keyword\_LifeCycle\_Standard.arxml

81 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**–** AUTOSAR\_MOD\_AISpecification\_Unit\_LifeCycle\_Standard.arxml

**–** AUTOSAR\_CC\_AISpecification.xml

**–** AUTOSAR\_MOD\_AISpecification\_PortPrototypeBlueprint\_LifeCycle\_Standard.arxml

**–** AUTOSAR\_MOD\_AISpecification\_ApplicationDataType\_LifeCycle\_Standard.arxml

**–** AUTOSAR\_MOD\_AISpecification\_PhysicalDimension\_LifeCycle\_Standard.arxml

**–** AUTOSAR\_MOD\_AISpecification\_Collection\_AIMC\_Keyword\_Blueprint.arxml

**–** AUTOSAR\_MOD\_AISpecification\_ApplicationDataType\_Blueprint.arxml

**–** AUTOSAR\_MOD\_AISpecification\_PortPrototypeBlueprint\_Blueprint.arxml

Delivery Structure of Application Interfaces Domain:

**9.1.2.1 File Distribution**

Please note that the file "AUTOSAR\_MOD\_GeneralDefinition\_Lifecycle.arxml" will be released under the AUTOSAR General Definitions and is not part of Application Interfaces deliverables. For more details please refer the readme.txt file under the Application Interfaces deliverables. The AUTOSAR\_CC\_AISpecification.xml catalog file is

used to help resolve references incase needed by specific tools.

The Auxiliary section of the official Release's SVN repository provides:

**–** AUTOSAR\_MOD\_AISpecification\_Example.arxml

• AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics (pdf)

**–** AUTOSAR\_CC\_AISpecificationExample.xml (\*)

• AUTOSAR\_TR\_SWCModelingGuide (pdf)

• AUTOSAR\_TR\_AIDesignPatternCatalogue (pdf)

sequences of all inherited groups from parent elements.

element in the meta-model, including its inheritance hierarchy.

• AUTOSAR\_RS\_SWCModeling (pdf)

• AUTOSAR\_EXP\_AIUserGuide (pdf)

references incase needed by specific tools.

<span id="page-81-0"></span>**9.1.3 Schema Structure**

• AUTOSAR\_MOD\_AISpecification\_Examples.zip archive, which contains

(\*)The AUTOSAR\_CC\_AISpecificationExample.xml catalog file is used to help resolve

In order to understand the XML generation, it is necessary to understand the relation between meta-model and schema. Generally, the schema contains an xsd:group for each class of the meta-model. The group contains all attributes of the class, including aggregations and references as sequence of xsd:element. Concrete classes (in contrast to abstract classes) also have a corresponding xsd:complexType. These are

The general concept behind the structure of the schema will be described according to the example depicted in the following diagram, which shows the structure of the Unit

82 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**Figure 9.2: Cut-out from the meta-model defining the structure of the element Unit**

83 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

This structure can be found in the following elements in the AUTOSAR schema:

**<xsd:group name=**"UNIT"**>**

**name=**"DISPLAY-NAME"

**name=**"FACTOR-SI-TO-UNIT"

**name=**"OFFSET-SI-TO-UNIT"

**minOccurs=**"0"**/>**

**<xsd:sequence> <xsd:element**

**<xsd:element**

**<xsd:element**

**<xsd:element**

...

**minOccurs=**"0"**>**

**<xsd:annotation>**...**</xsd:annotation>**

**type=**"AR:SINGLE-LANGUAGE-UNIT-NAMES"

**type=**"xsd:double" **minOccurs=**"0"**/>**

**type=**"xsd:double" **minOccurs=**"0"**/>**

**name=**"PHYSICAL-DIMENSION-REF"

**</xsd:element> </xsd:sequence>**

**<xsd:sequence>**

**</xsd:sequence>**

**</xsd:complexType>**

**</DESC>**

described in Chapter [4.](#page-14-0)

<span id="page-83-0"></span>**9.2 Common Elements**

<span id="page-83-1"></span>**9.2.1 Package Structure**

...

**<UNIT>**

**</UNIT>**

**<!-- complex type for class Units::Unit -->**

**<xsd:group ref=**"AR:COLLECTABLE-ELEMENT"**/> <xsd:group ref=**"AR:PACKAGEABLE-ELEMENT"**/>**

**<xsd:group ref=**"AR:AR-OBJECT"**/> <xsd:group ref=**"AR:REFERRABLE"**/> <xsd:group ref=**"AR:IDENTIFIABLE"**/>**

**<xsd:group ref=**"AR:AR-ELEMENT"**/>**

table only contains attributes from Identifiable:

**<SHORT-NAME>**DegCgrd**</SHORT-NAME>**

**<DISPLAY-NAME>**degC**</DISPLAY-NAME>**

**<FACTOR-SI-TO-UNIT>**1**</FACTOR-SI-TO-UNIT>**

**<OFFSET-SI-TO-UNIT>**-273.15**</OFFSET-SI-TO-UNIT>**

Model Persistence Rules for XML [\[17\]](#page-121-17). See also Figure [9.1.](#page-78-4)

All following descriptions refer to the AUTOSAR R4.0 schema.

**<xsd:group ref=**"AR:UNIT"**/>**

**<xsd:complexType name=**"UNIT" **abstract=**"false" **mixed=**"false"**>**

**<LONG-NAME><L-4 L=**"EN"**>**Degree Centigrade**</L-4></LONG-NAME>**

**<PHYSICAL-DIMENSION-REF DEST=**"PHYSICAL-DIMENSION" **BASE=**" PhysicalDimensions"**>**T1**</PHYSICAL-DIMENSION-REF>**

This structuring into groups (for all classes including abstract ones) and complex types (for concrete classes only) leads to the particularity, that only concrete classes can be used on XML instance level, and that the inheritance hierarchy is not visible on instance level. The following example shows a unit from table "13\_Units" on instance level, this

**<DESC><L-2 L=**"EN"**>**temperature, no SI unit, (degC = Kelvin - 273.15)**</L-2>**

Details on the relation of meta-model and AUTOSAR Schema can be found in the

The following sections describe in detail, how the AI Table is related to the elements on XML instance level. Details about the relation of AI Table and meta-model are

The XML content is structured into hierarchical packages. The top-level package is named AUTOSAR and contains one package named AISpecification. Beneath this

84 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

package the output is structured into 20 different packages as listed below.

**</xsd:group>**

The different packages under AISpecification are

cle information of the model elements

all ApplicationDataTypes

computation methods

data constraints

Interface Blueprints

SwComponentTypes

tains all PortPrototypeBlueprints

the elements under the "Body" view

elements under the "Powertrain" view

the elements under the "Chassis" view

BlueprintMappingSets for all Blueprint elements

keywords

ical dimensions

• PhysicalDimensions: Package of the category STANDARD, contains all the phys-

• Units: Package of the category STANDARD, contains all the standardized units

• Standard\_LifeCycle: Package of the category STANDARD, contains the Life Cy-

• ApplicationDataTypes\_Blueprint: Package of the category BLUEPRINT, contains

• CompuMethods\_Blueprint: Package of the category BLUEPRINT, contains all

• DataConstrs\_Blueprint: Package of the category BLUEPRINT, contains all the

• KeywordSets\_Blueprint: Package of the category BLUEPRINT, contains all the

• PortInterfaces\_Blueprint: Package of the category BLUEPRINT, contains all Port-

• PortPrototypeBlueprints\_Blueprint: Package of the category BLUEPRINT, con-

• Collection\_Body\_Blueprint: Package of the category BLUEPRINT, contains all

• Collection\_Pt\_Blueprint: Package of the category BLUEPRINT, contains all the

• Collection\_Chassis\_Blueprint: Package of the category BLUEPRINT, contains all

• Collection\_OccptPedSfty\_Blueprint: Package of the category BLUEPRINT, con-

• Collection\_MmedTelmHmi\_Blueprint: Package of the category BLUEPRINT, con-

• PL\_List: Contains selected keywords that cover physical and logical types of signals; used for documentation, measurement and calibration purposes (AU-

• SwComponentTypes\_Example: Package of the category EXAMPLE, contains all

• BlueprintMappingSets\_Example: Package of the category EXAMPLE, contains

85 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

TOSAR\_MOD\_AISpecification\_Collection\_AIMC\_Keyword\_Blueprint.arxml

tains all the elements under the "Occupant and Pedestrian Safety" view

tains all the elements under the "Mutimedia Telematics and HMI" view

• ApplicationDataTypes\_Example: Package of the category EXAMPLE, exists in

• PortInterfaces\_Example: Package of the category EXAMPLE, exists in this pack-

• CompuMethods\_Example: Package of the category EXAMPLE, exists in this

• DataConstrs\_Example: Package of the category EXAMPLE, exists in this pack-

**<SHORT-NAME>**ApplicationDataTypes\_Blueprint**</SHORT-NAME>**

The XML extract below shows the package structure of each of these categories.

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

this package only as a copy of ApplicationDataTypes\_Blueprint elements

package only as a copy of CompuMethods\_Blueprint elements

age only as a copy of DataConstrs \_Blueprint elements

**<L-10 L=**"EN" **xml:space=**"default"**>**English**</L-10>**

**<SHORT-NAME>**AISpecification**</SHORT-NAME>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<ELEMENTS>**...**</ELEMENTS>**

**<ELEMENTS>**...**</ELEMENTS>**

**<ELEMENTS>**...**</ELEMENTS>**

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

**<SHORT-NAME>**CompuMethods\_Blueprint**</SHORT-NAME>**

**<SHORT-NAME>**DataConstrs\_Blueprint**</SHORT-NAME>**

**<SHORT-NAME>**PortInterfaces\_Blueprint**</SHORT-NAME>**

86 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

age only as a copy of PortInterfaces\_Blueprint

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0%20AUTOSAR\_4-1-1.xsd"**>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<L-4 L=**"EN"**>**AUTOSAR**</L-4>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **</AR-PACKAGE> <AR-PACKAGE>**

> **</AR-PACKAGE> <AR-PACKAGE>**

> **</AR-PACKAGE> <AR-PACKAGE>**

**<LANGUAGE>**EN**</LANGUAGE>**

**<USED-LANGUAGES>**

**</USED-LANGUAGES>**

**<LONG-NAME>**

**</LONG-NAME> <AR-PACKAGES> <AR-PACKAGE>**

**<ADMIN-DATA>**

**</ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**...**</ELEMENTS>**

**<ELEMENTS>**...**</ELEMENTS>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<L-10 L=**"EN" **xml:space=**"default"**>**English**</L-10>**

**<SHORT-NAME>**AISpecification**</SHORT-NAME>**

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

**<SHORT-NAME>**CompuMethods\_Example**</SHORT-NAME>**

87 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<CATEGORY>**EXAMPLE**</CATEGORY>**

**<CATEGORY>**EXAMPLE**</CATEGORY>**

**<CATEGORY>**EXAMPLE**</CATEGORY>**

**<ELEMENTS>**...**</ELEMENTS>**

**<ELEMENTS>**...**</ELEMENTS>**

**<ELEMENTS>**...**</ELEMENTS>**

**<SHORT-NAME>**ApplicationDataTypes\_Example**</SHORT-NAME>**

**<SHORT-NAME>**BlueprintMappingSets\_Example**</SHORT-NAME>**

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

**Listing 9.1: AUTOSAR\_MOD\_AISpecification\_ApplicationDataType\_Blueprint**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**PortPrototypeBlueprints\_Blueprint**</SHORT-NAME>**

**</AR-PACKAGE> <AR-PACKAGE>**

**</AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0%20AUTOSAR\_4-1-1.xsd"**>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<L-4 L=**"EN"**>**AUTOSAR**</L-4>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **</AR-PACKAGE> <AR-PACKAGE>**

> **</AR-PACKAGE> <AR-PACKAGE>**

> **</AR-PACKAGE> <AR-PACKAGE>**

**<LANGUAGE>**EN**</LANGUAGE>**

**<USED-LANGUAGES>**

**</USED-LANGUAGES>**

**<LONG-NAME>**

**</LONG-NAME> <AR-PACKAGES> <AR-PACKAGE>**

**</AUTOSAR>**

**<ADMIN-DATA>**

**</ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**DataConstrs\_Example**</SHORT-NAME>**

**<SHORT-NAME>**PortInterfaces\_Example**</SHORT-NAME>**

**<SHORT-NAME>**SwComponentTypes\_Example**</SHORT-NAME>**

**Listing 9.2: AUTOSAR\_MOD\_AISpecification\_Example.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<L-10 L=**"EN" **xml:space=**"default"**>**English**</L-10>**

**<SHORT-NAME>**AISpecification**</SHORT-NAME>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<ELEMENTS>**...**</ELEMENTS>**

**<SHORT-NAME>**KeywordSets\_Blueprint**</SHORT-NAME>**

88 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

**<CATEGORY>**EXAMPLE**</CATEGORY>**

**<CATEGORY>**EXAMPLE**</CATEGORY>**

**<CATEGORY>**EXAMPLE**</CATEGORY>**

**<ELEMENTS>**...**</ELEMENTS>**

**<ELEMENTS>**...**</ELEMENTS>**

**<ELEMENTS>**...**</ELEMENTS>**

**</AR-PACKAGE> <AR-PACKAGE>**

**</AR-PACKAGE> <AR-PACKAGE>**

**</AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0%AUTOSAR\_4-1-1.xsd"**>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<L-4 L=**"EN"**>**AUTOSAR**</L-4>**

**<AR-PACKAGES> <AR-PACKAGE>**

**</AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**<LANGUAGE>**EN**</LANGUAGE>**

**<USED-LANGUAGES>**

**</USED-LANGUAGES>**

**<LONG-NAME>**

**</LONG-NAME> <AR-PACKAGES> <AR-PACKAGE>**

**</AUTOSAR>**

**<ADMIN-DATA>**

**</ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>**

**Listing 9.3: AUTOSAR\_MOD\_AISpecification\_KeywordSet\_Blueprint.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<L-10 L=**"EN" **xml:space=**"default"**>**English**</L-10>**

**<SHORT-NAME>**AISpecification**</SHORT-NAME>**

**<CATEGORY>**STANDARD**</CATEGORY> <ELEMENTS>**...**</ELEMENTS>**

**<SHORT-NAME>**Units**</SHORT-NAME> <CATEGORY>**STANDARD**</CATEGORY>**

**<ELEMENTS>**...**</ELEMENTS>**

in the composition type WiprWshr from the package

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

**Listing 9.4: AUTOSAR\_MOD\_AISpecification\_Standard.arxml**

The generated XML for the Application Interfaces consistently makes use of referencebases and relative paths for all referencing. A relative path is identified by not starting with a slash ("/"). The following XML snippet shows the reference to a port of a composition type. The DEST-attribute defines the type of the reference XML element, the BASE-Attribute references the nearest reference-base defined in any parent package, and the content defines the reference target, in this case the port WipgSpdIntlFromHmi

89 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<SHORT-NAME>**PhysicalDimensions**</SHORT-NAME>**

**</AUTOSAR>**

**<ADMIN-DATA>**

**</ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>**

**</AUTOSAR>**

<span id="page-88-0"></span>**9.2.2 References**

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0%20AUTOSAR\_4-1-1.xsd"**>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<L-4 L=**"EN"**>**AUTOSAR**</L-4>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **</AR-PACKAGE> <AR-PACKAGE>**

**</AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**<LANGUAGE>**EN**</LANGUAGE>**

**<USED-LANGUAGES>**

**</USED-LANGUAGES>**

**<LONG-NAME>**

**</LONG-NAME> <AR-PACKAGES> <AR-PACKAGE>**

/AUTOSAR/AISpecification/SwComponentTypes\_Example.

**<BASE-IS-THIS-PACKAGE>**false**</BASE-IS-THIS-PACKAGE>**

**<PACKAGE-REF DEST=**"AR-PACKAGE"**>**/AUTOSAR/AISpecification/

**<SHORT-NAME>**WipgSpdIntlFromHmiToWipgSpdIntlFromHmiOfWiprWshrMgr**</SHORT-**

SwComponentTypes"**>**WiprWshr/WiprWshrMgr**</CONTEXT-COMPONENT-REF> <TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE" **BASE=**"SwComponentTypes"**>**

**<OUTER-PORT-REF DEST=**"R-PORT-PROTOTYPE" **BASE=**"SwComponentTypes"**>**WiprWshr/

AUTOSAR XML allows to reference elements from the type definition for a particular instance of the type using instance references. E.g. component prototypes do not define ports, but only reference their composition type, which defines ports. If it is required to reference this port, a reference to the context element is needed. The reference contains the instance and the target element. For a port, the instance is the component prototype, and the target element is the port definition in the composition type. The following example defines a reference to the port WipgSpdIntlFromHmi at the component prototype /AUTOSAR/AISpecification/SwComponentTypes\_Example/WiprWshr/WiprWshrMgr, which is defined in the composition

type /AUTOSAR/AISpecification/SwComponentTypes\_Example/WiprWshrMgr.

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE" **BASE=**"

WiprWshrMgr/WipgSpdIntlFromHmi**</TARGET-R-PORT-REF>**

**<SHORT-NAME>**WipgSpdIntlFromHmiToWipgSpdIntlFromHmiOfWiprWshrMgr**</SHORT-**

SwComponentTypes"**>**WiprWshr/WiprWshrMgr**</CONTEXT-COMPONENT-REF> <TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE" **BASE=**"SwComponentTypes"**>**

90 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE" **BASE=**"

WiprWshrMgr/WipgSpdIntlFromHmi**</TARGET-R-PORT-REF>**

**<SHORT-LABEL>**SwComponentTypes**</SHORT-LABEL>**

SwComponentTypes\_Example**</PACKAGE-REF>**

Example for the definition of reference base:

Example for the usage of the reference base:

**<R-PORT-IN-COMPOSITION-INSTANCE-REF>**

**</R-PORT-IN-COMPOSITION-INSTANCE-REF>**

WipgSpdIntlFromHmi**</OUTER-PORT-REF>**

**<R-PORT-IN-COMPOSITION-INSTANCE-REF>**

**</R-PORT-IN-COMPOSITION-INSTANCE-REF>**

**<IS-DEFAULT>**false**</IS-DEFAULT> <IS-GLOBAL>**false**</IS-GLOBAL>**

**<REFERENCE-BASE>**

**</REFERENCE-BASE>**

**NAME> <INNER-PORT-IREF>**

**<DELEGATION-SW-CONNECTOR>**

**</INNER-PORT-IREF>**

**</DELEGATION-SW-CONNECTOR>**

<span id="page-89-0"></span>**9.2.3 Instance References**

**<DELEGATION-SW-CONNECTOR>**

**NAME> <INNER-PORT-IREF>**

**<OUTER-PORT-REF DEST=**"R-PORT-PROTOTYPE" **BASE=**"SwComponentTypes"**>**WiprWshr/

In case the target element is referenced as type of the source element, AUTOSAR XML uses type references, i.e. a \*-TREF-element, e.g. the following snippet references the element /AUTOSAR/AISpecification/ApplicationDataTypes\_Blueprint/WipgSpdIntl1 as

Descriptions are not simply put into one description element, but parsed and split into multiple different elements, where indicated. The following rules apply to the parsing

• Blank lines separate sections of documentation/description (Hint: line-breaks

• The first section goes to the DESC element, which is supposed to contain a brief

• The subsequent sections go to the INTRODUCTION element as separate sub-

**–** Sections starting with a line that ends with a colon (:) and that is completely capitalized (e.g. REMARK:) will become NOTE elements with the first line

**–** Sections without label will become simple P elements within the INTRODUC-TION. Additional information for the specific PortPrototype can be added

**–** Sections starting with a star ("\*") or a hyphen ("-") become list items. If the

previous section is not a list item, a list element will be started

91 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

In XML, these description fields are mapped into the following two different elements:

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

shall be introduced by Alt+Enter = Chr(10))

being the LABEL, the rest a P element

**</INNER-PORT-IREF>**

<span id="page-90-0"></span>**9.2.4 Type References**

**</DELEGATION-SW-CONNECTOR>**

the type of the data prototype Req.

**<SHORT-NAME>**Req**</SHORT-NAME>**

ApplicationDataTypes"**>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

WipgSpdIntl1 **</TYPE-TREF>**

<span id="page-90-1"></span>**9.2.5 Descriptions**

of description fields:

description.

elements

here.

WipgSpdIntlFromHmi**</OUTER-PORT-REF>**

**–** Sections starting with a blank will become part of a verbatim environment. If the previous section is not part of a verbatim environment, the verbatim

These verbatim environments from a cell would be translated to the following structure

The gear ratio means the theoretical/physical ratio belonging to each gear and not any actual measured value (proposal for Continuously Variable Transmission(CVT): if there is a wide range for gear states, this value could deliver a theoretical

environment will be started

Returns the gear ratio for a given gear

i = ntransmission\_in / ntransmission\_out

Negative values: Reverse driving direction.

**<L-2 L=**"EN"**>**Returns the gear ratio for a given gear**</L-2>**

Theoretical transmission ratio i = ntransmission\_in /

transmission\_in = after converter transmission\_out = gearbox out

The gear ratio means the theoretical/physical ratio belonging to

92 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

each gear and not any actual measured value (proposal for

Theoretical transmission ratio

Without considering the:

\* High/Low-Range ratio

Default value after reset is 1.0}

ntransmission\_out

transmission\_in = after converter transmission\_out = gearbox out

in XML.

value).

REMARK:

**<DESC>**

**</DESC>**

**<P>**

**</P> <P>**

**</P> <P>**

\* axle ratio

XML Structure:

**<INTRODUCTION>**

**</L-1>**

**</L-1>**

**<L-1 L=**"EN"**>**

**<L-1 L=**"EN"**>**

**<L-1 L=**"EN"**>**

\* converter ratio

Text from Cell:

Continuously Variable Transmission(CVT): if there is a wide range for gear states, this value could deliver a theoretical value).

Negative values: Reverse driving direction.

**<ITEM><P><L-1 L=**"EN"**>** axle ratio **</L-1></P></ITEM> <ITEM><P><L-1 L=**"EN"**>** converter ratio **</L-1></P></ITEM> <ITEM><P><L-1 L=**"EN"**>** High/Low-Range ratio **</L-1></P></ITEM>**

**<P><L-1 L=**"EN"**>**Default value after reset is 1.0 **</L-1></P>**

Data for composition types are collected in the "05"-sheets. The rows at the top define composition types, while the rows below define the ports and connectors of composi-

Each "05"-sheet defines one outer composition type (yellow columns) and multiple inner components, called component prototypes (blue columns). Each component prototype must reference a component (composition) type. If this type is not declared on another "05"-sheet as outer composition type (referenced by the hyperlink) it is defined locally. In the latter case the composition type is defined the same as the component

93 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<LABEL><L-4 L=**"EN"**>**REMARK**</L-4></LABEL>**

prototype and shall not be reused in other sheets.

**</L-1>**

**</L-1>**

**</L-1>**

**<L-1 L=**"EN"**>**

**<L-1 L=**"EN"**>**

**<LIST TYPE=**"UNNUMBER"**>**

<span id="page-92-0"></span>**9.3 Component Types**

Without considering the:

**</P> <P>**

**</P> <P>**

**</P>**

**</LIST> <NOTE>**

**</NOTE> </INTRODUCTION>**

tion types.

<span id="page-93-1"></span>**Figure 9.3: Sheet 050108\_WiperWasher - Example specification from the AI Table for the**

The XML generator creates per sheet one composition type for the yellow column and a composition type for each blue column without hyperlink (the composition types for the blue columns with hyperlink are created later, when iterating over the linked "05" sheets). The definition is written to the package /AUTOSAR/AISpecification/SwComponentTypes\_Example. The composition type is defined by its ports (green columns), components (blue columns) and connectors (connector matrix with X's). The composition short-name is taken from the first row in the yellow columns as shown in Figure [9.3](#page-93-1)

The following XML snippet shows the XML generated for the WiprWshr component:

The following sections describe the elements from the three collections Ports, Compo-

94 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**composition type WiprWshr**

<span id="page-93-0"></span>**9.3.1 Composition Types**

**<COMPOSITION-SW-COMPONENT-TYPE>**

... (See Section~9.3.2)

... (See Section~9.3.3)

... (See Section~9.3.4)

**</COMPOSITION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>**WiprWshr**</SHORT-NAME>**

(Cell Z1).

**<PORTS>**

**</PORTS> <COMPONENTS>**

**</COMPONENTS> <CONNECTORS>**

**</CONNECTORS>**

nents and Connectors.

The lower part of the "05"-sheets defines ports and connectors. The green columns define the ports, the right part (below the components) define existence and connections of ports. E.g. row 35 in the screenshot from Figure [9.3](#page-93-1) defines a required port WipgSpdIntlFromHmi for composite component WiprWshr (marked by an X in Cell AA35). The mark in column AA from Figure [9.3](#page-93-1) results in an R-Port-Prototype item

in the ports collection of the composite component type WiprWshr as follows:

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**"

The referenced interface must be a valid interface from the 06\*-sheets (Refer [8.1.4](#page-63-0) and

A similar port with the same name is generated for composition type WiprWshrMgr because of the mark in Cell AC35 in Figure [9.3.](#page-93-1) The (blue) port columns "core/cond/opt"

The internal component prototypes (instances) are taken from the blue columns. Each component prototype has a short-name, taken from row 2 (e.g. AB2), and references a composition type in row 1 (e.g. AB1) as shown in Figure [9.3.](#page-93-1) The following XML snippet is generated for the WiprWshrMgr component prototype into the <COMPONENTS>

Wiper Washer Manager commands Wiper and Washers of the vehicle

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE" **BASE=**"SwComponentTypes"**>**

95 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<SHORT-NAME>**WipgSpdIntlFromHmi**</SHORT-NAME>**

[8.1.5\)](#page-66-0). The interface is referenced via a type-reference.

and IV are currently not relevant for XML generation.

collection of the composition type WiprWshr:

**<SHORT-NAME>**WiprWshrMgr**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Wiper Washer Manager**</L-4>**

**<L-4 L=**"EN"**>**Wiping Speed Interval From Hmi**</L-4>**

<span id="page-94-0"></span>**9.3.2 Ports**

**<R-PORT-PROTOTYPE>**

**<LONG-NAME>**

**</LONG-NAME>**

**</R-PORT-PROTOTYPE>**

<span id="page-94-1"></span>**9.3.3 Components**

**<SW-COMPONENT-PROTOTYPE>**

**<LONG-NAME>**

**</LONG-NAME>**

**</L-2> </DESC>**

**<L-2 L=**"EN"**>**

WiprWshrMgr **</TYPE-TREF>**

**</SW-COMPONENT-PROTOTYPE>**

**<DESC>**

PortInterfaces"**>** WipgSpdIntlReq1

**</REQUIRED-INTERFACE-TREF>**

Via a TYPE-TREF, the component prototype references a composition type, which is generated according to the prototype definition, because the cell AB1 shown in Fig-

In case of multiple instances, such a description will be generated for each instance

Another possibility to declare multiple instances can be achieved while defining the same component more than once with different prototype names like in the following

**Figure 9.4: Multiple instance with one instance per column**

Information about connectors is taken from the connector matrix beginning in Cell Z8 (not visible in Figure [9.3](#page-93-1) as the rows 8-34 are hidden). A connection can be declared with the value X or a specific short name itself. Special values like empty cells or the

Delegation Connectors are created for each X in the blue columns that has the same direction as the X in the yellow column, e.g. the X's in cells AA35 and AC35 in Fig-

**<SHORT-NAME>**WipgSpdIntlFromHmiToWipgSpdIntlFromHmiOfWiprWshrMgr**</SHORT-**

SwComponentTypes"**>**WiprWshr/WiprWshrMgr**</CONTEXT-COMPONENT-REF> <TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE" **BASE=**"SwComponentTypes"**>**

**<OUTER-PORT-REF DEST=**"R-PORT-PROTOTYPE" **BASE=**"SwComponentTypes"**>**WiprWshr/

96 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE" **BASE=**"

WiprWshrMgr/WipgSpdIntlFromHmi**</TARGET-R-PORT-REF>**

literal "N/A" won't establish a connector. Connectors are defined as follows:

ure [9.3](#page-93-1) will result in the following delegation connector:

**<R-PORT-IN-COMPOSITION-INSTANCE-REF>**

**</R-PORT-IN-COMPOSITION-INSTANCE-REF>**

WipgSpdIntlFromHmi**</OUTER-PORT-REF>**

ure [9.3](#page-93-1) does not contain a hyperlink.

example:

<span id="page-95-0"></span>**9.3.4 Connectors**

**<DELEGATION-SW-CONNECTOR>**

**</INNER-PORT-IREF>**

**</DELEGATION-SW-CONNECTOR>**

**NAME> <INNER-PORT-IREF>**

from the comma-separated list in row 2 (e.g. AG2).

The generator creates the short name of the delegation connector according to the rule

<outerPortName>To<innerPortName>Of<InnerComponentPrototypeName>

In the above example <outerPortName> is WipgSpdIntlFromHmi, <innerPortName> is WipgSpdIntlFromHmi, and <InnerComponentPrototypeName> is WiprWshrMgr. Therefore, the short name of the delegation connector shown above is WipgSpdIntl-

The inner port references the port from the component prototype found in the blue column using an instance reference (see Section [9.2.3\)](#page-89-0). Note, that the context of the IREF is the component prototype WiprWshrMgr inside the composition WiprWshr, while the target port references the component type WiprWshrMgr in the general package for all composition types SwComponentTypes, thus the different path prefixes. The outer port references the port from the yellow column, belonging to the composition type

Assembly Connectors are created for each required port (mark in the R-column) and the corresponding P-Port of internal component prototypes from the connector matrix,

ActvnOfWshngCmdOfWshrFrntOfWiprWshrMgrToActvnOfWshngCmdOfWshrFrnt**</**

SwComponentTypes"**>**WiprWshr/WiprWshrMgr**</CONTEXT-COMPONENT-REF> <TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE" **BASE=**"SwComponentTypes"**>** WiprWshrMgr/ActvnOfWshngCmdOfWshrFrnt**</TARGET-P-PORT-REF>**

**<!-- sheet=050108\_WiperWasher, row=43, p\_col=28, r\_col=48-->**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE" **BASE=**"

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE" **BASE=**"

/ActvnOfWshngCmd**</TARGET-R-PORT-REF>**

ShortName>Of<R-Port-SW-C-Prototype-ShortName>

shrFrntOfWiprWshrMgrToActvnOfWshngCmdOfWshrFrnt.

SwComponentTypes"**>**WiprWshr/WshrFrnt**</CONTEXT-COMPONENT-REF> <TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE" **BASE=**"SwComponentTypes"**>**Wshr

As can be seen from the snippet, both ports are referenced via instance references.

The generator creates the name of the assembly connector according to the rule below;

<P-Port-ShortName>Of<P-Port-SW-C-Prototype-ShortName>To<R-Port-

In the context of the above example <P-Port-ShortName> is ActvnOfWshngCmdOfWshrFrnt, <P-Port-SW-C-Prototype-ShortName>, is WiprWshrMgr, <R-Port-ShortName> is ActvnOfWshngCmd, and <R-Port\_SW-C-Prototype-ShortName> is WshrFrnt. Therefore, name of the assembly connector is ActvnOfWshngCmdOfW-

97 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

FromHmiToWipgSpdIntlFromHmiOfWiprWshrMgr.

e.g. for cells AW43 and AB43 from Figure [9.3:](#page-93-1)

defined below;

WiprWshr.

**<ASSEMBLY-SW-CONNECTOR>**

**SHORT-NAME> <PROVIDER-IREF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR>**

**<SHORT-NAME>**

Multiple Instantiation is a particularity in this case. The name of the port WipgCmd-For[Wipr] (cell B49 in Figure [9.3\)](#page-93-1) is expanded according to the instance names from the column referenced by Wipr. All components with this port that are not defined in the referenced column, have multiple ports according to all instance names, e.g. WipgCmdForWiprFrnt and WipgCmdForWiprRe for WiprWshrMgr, while the name is contracted to WipgCmd for all components from the column providing the instance

Semantic Constraints: To guarantee a semantically correct generation of the AU-TOSAR XML, there may be at most one X in a P-column of the blue components. This means that the Application Interfaces will support the generation of the AUTOSAR XML even though the constraints are not met. The following snapshot shows what is

<span id="page-97-1"></span>**Figure 9.5: Sheet 050108\_WiperWasher - Erroneously connected P-Port**

As shown in Figure [9.5](#page-97-1) there are two delegations specified (two P-Columns on blue background marked with X). As this represents an ambiguous definition of the port

Therefore, the existence of multiple X marks in P-Columns is considered a semantic

It is not in the scope of the AUTOSAR Application Interfaces to define complete system compositions. All software component composition types are defined in a package with category EXAMPLE and meant only as illustration of usage of the standardized elements. However, it is in the scope of the Application Interfaces to describe the roles that interfaces can play in compositions. This can be done using PortPrototype-Blueprints, which define potential ports of a component type and can carry more attributes to pre-define values for usages of the blueprint, e.g. an initial value. For details

98 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

prototype at composition it is considered a violation of the semantic constraint.

error. Please note, that a generation of XML is nevertheless possible.

on PortPrototypeBlueprints see the Standardization Template [\[3\]](#page-121-3).

iterator, i.e. the first column with Wipr in the first row.

considered a semantic error:

<span id="page-97-0"></span>**9.4 PortPrototypeBlueprints**

The PortPrototypeBlueprints are collected within a single package /AUTOSAR/AISpec-

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>** AbsCtrlIntvg**</SHORT-NAME> <LONG-NAME><L-4 L=**"EN"**>**ABS Control Intervening**</L-4></LONG-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**AbsFlgActv**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Antilock Braking Systems (ABS) control is active (at

**<INTERFACE-REF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**"PortInterfaces"**>**

**<L-2 L=**"EN"**>**Anti Blocking Systems (ABS) control is active (at least

**<INTERFACE-REF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**"PortInterfaces"**>**

Since the blueprint mechanism is meant as an aid for the creation of PortPrototypes the AUTOSAR XML also provides a mapping mechanism which describes the relation between a blueprint and a prototype. This mechanism allows decoupling of the Port-Prototype from the blueprint without interfering with architectural requirements. The mapping is specified as a sequence of pairs as part of the package /AUTOSAR/AIS-

PortPrototypeBlueprints\_Blueprint"**>**AbsCtrlIntvg**</BLUEPRINT-REF> <DERIVED-OBJECT-REF DEST=**"P-PORT-PROTOTYPE" **BASE=**"SwComponentTypes"**>**

PortPrototypeBlueprints\_Blueprint"**>**AbsCtrlIntvg**</BLUEPRINT-REF>**

pecification/SwComponentTypes\_Example like in the following example:

**<BLUEPRINT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT" **BASE=**"

**<BLUEPRINT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT" **BASE=**"

**<DERIVED-PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE" **BASE=**" SwComponentTypes"**>**Body/AbsCtrlIntvg**</DERIVED-OBJECT-REF>**

99 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<SHORT-NAME>**PortPrototypeBlueprintMappings**</SHORT-NAME>**

Chassis/AbsCtrlIntvg**</DERIVED-OBJECT-REF>**

**<SHORT-NAME>**PortPrototypeBlueprints\_Blueprint**</SHORT-NAME>**

ification/PortPrototypeBlueprints\_Blueprint:

**<REFERENCE-BASES>**...**</REFERENCE-BASES>**

least one wheel)**</L-2>**

AbsCtrlIntvg1**</INTERFACE-REF>**

**<L-4 L=**"EN"**>**AbsControlActive**</L-4>**

AbsCtrlIntvg1**</INTERFACE-REF>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<PORT-PROTOTYPE-BLUEPRINT>**

**</PORT-PROTOTYPE-BLUEPRINT> <PORT-PROTOTYPE-BLUEPRINT>**

one wheel)**</L-2>**

**</PORT-PROTOTYPE-BLUEPRINT>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

**</ELEMENTS> </AR-PACKAGE>**

**<BLUEPRINT-MAPPING-SET>**

**<BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPPING> <BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPPING>**

**<BLUEPRINT-MAPS>**

...

**<BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

<span id="page-99-0"></span>**9.5 PortInterfaces**

that they could be used for PortPrototypes.

<span id="page-99-1"></span>**9.5.1 Sender-Receiver-Interface**

of the dataflow is defined by the port.

**<SENDER-RECEIVER-INTERFACE>**

used.**</L-2>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

The provided or required PortPrototype references a PortInterface defined in the AI Table's "06"-sheets, separated for Sender-Receiver- and Client-Server-Interfaces.

Both sender-receiver-interfaces and client-server-interfaces are kept in the package /AUTOSAR/AISpecification/PortInterfaces\_Blueprint. They are also part of /AU-TOSAR/AISpecification/PortInterfaces\_Example, but only as a copy of the blueprint so

Figure [9.6](#page-99-2) shows one interface from the sender-receiver-interface table, which defines short-name, long-name, description and the contained data elements (the table is capable of capturing up to six data elements per SenderReceiverInterface). The direction

<span id="page-99-2"></span>**Figure 9.6: Structure of the sheet 06\_Interface\_DataElements**

**<L-2 L=**"EN"**>**Requests the interval speed. As long as a interval wipe

100 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

sequence is requested the provided value of interval speed has to be

The XML generator generates the following output for the above table row:

**<L-4 L=**"EN"**>**Wiping Speed Interval Request**</L-4>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**WipgSpdIntlReq1**</SHORT-NAME>**

...

**<IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**Req**</SHORT-NAME> <TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**" ApplicationDataTypes"**>**WipgSpdIntl1**</TYPE-TREF>**

The corresponding BluprintMapping for the above interface is:

package /AUTOSAR/AISpecification/PortInterfaces\_Example.

**<SHORT-NAME>**PortInterfaceBlueprintMappings**</SHORT-NAME>**

**<BLUEPRINT-REF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**"

PortInterfaces\_Blueprint"**>**WipgSpdIntlReq1**</BLUEPRINT-REF> <DERIVED-OBJECT-REF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**" PortInterfaces"**>**WipgSpdIntlReq1**</DERIVED-OBJECT-REF>**

The Blueprint and Derived element is represented in the above XML extract. This mapping shows that the package /AUTOSAR/AISpecification/PortInterfaces\_Blueprint provide the blueprint interfaces which are derived within the EXAMPLE categorized

The information on queuing and signal qualifiers is currently not used for XML generation. The referenced type for each data element must be defined in the DataType

Figure [9.7](#page-101-0) shows one interface from the client-server-interface table, which defines short-name, long-name, description and the contained operations (one operation per row, the table is capable of capturing up to three arguments per operation) and will

101 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

merge all operations with the same interface short name into one interface.

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<BLUEPRINT-MAPPING-SET>**

**<BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPPING>**

<span id="page-100-0"></span>**9.5.2 Client-Server-Interface**

sheets.

<span id="page-101-0"></span>**Figure 9.7: Structure of the sheet 06\_Interface\_ClientServer**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**GetTrsmRatGear**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Returns the Gear Ratio for a Given Gear**</L-4>**

**<L-2 L=**"EN"**>**Returns the gear ratio for a given gear**</L-2>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**Gear**</SHORT-NAME>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

102 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

ApplicationDataTypes"**>**Nr4**</TYPE-TREF>**

**<L-4 L=**"EN"**>**Gear for Which the Ratio Should Be Returned**</L-4>**

**<L-2 L=**"EN"**>**Gear for which the ratio should be returned**</L-2>**

The XML generator generates the following output for the above example:

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**TrsmRatGear1**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Transmission: Gear Ratio for a Given Gear**</L-4>**

**<L-2 L=**"EN"**>**Returns the gear ratio for a given gear**</L-2>**

**<CLIENT-SERVER-INTERFACE>**

**<INTRODUCTION>**... **</INTRODUCTION> <IS-SERVICE>**false**</IS-SERVICE>**

**<ARGUMENT-DATA-PROTOTYPE>**

**<DIRECTION>**IN**</DIRECTION>**

**<CLIENT-SERVER-OPERATION>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

**<LONG-NAME>**

**</LONG-NAME>**

**<OPERATIONS>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC> <ARGUMENTS>**

**<DESC>**

**</DESC>**

**</ARGUMENT-DATA-PROTOTYPE> <ARGUMENT-DATA-PROTOTYPE>**

**<DIRECTION>**OUT**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE>**

of the PortInterface and is equivalent for other elements.

PortInterfaces\_Blueprint"**>**

**<SHORT-NAME>**PortInterfaceBlueprintMappings**</SHORT-NAME>**

**<BLUEPRINT-REF DEST=**"CLIENT-SERVER-INTERFACE" **BASE=**"

**<DERIVED-OBJECT-REF DEST=**"CLIENT-SERVER-INTERFACE" **BASE=**"

**<BLUEPRINT-REF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**"

**<DERIVED-OBJECT-REF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**"

103 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<LONG-NAME>**

**</LONG-NAME>**

**</CLIENT-SERVER-OPERATION>**

<span id="page-102-0"></span>**9.6 Blueprint Mapping Sets**

**<DESC>**

**</DESC>**

**</ARGUMENTS>**

**</CLIENT-SERVER-INTERFACE>**

**<BLUEPRINT-MAPPING-SET>**

**<BLUEPRINT-MAPPING>**

TrsmRatGear1 **</BLUEPRINT-REF>**

TrsmRatGear1

**</BLUEPRINT-MAPPING> <BLUEPRINT-MAPPING>**

**</BLUEPRINT-REF>**

ALgt2

ALgt2

PortInterfaces"**>**

PortInterfaces"**>**

**</DERIVED-PORT-INTERFACE-REF>**

PortInterfaces\_Blueprint"**>**

**<BLUEPRINT-MAPS>**

**</OPERATIONS>**

tion [9.2.5.](#page-90-1)

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**Rat**</SHORT-NAME>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

For details on the generation of description and introduction elements see Sec-

BlueprintMappingSets are used to establish a connection between a Blueprint and element derived from this Blueprint. This helps to trace back the respective Blueprint that was used to create this element. Blueprint Mapping Sets are used for different elements including PortPrototypeBlueprints, PortInterfaces, Application DataTypes, etc. They are defined in the package /AUTOSAR/AISpecification/BlueprintMappingSets\_Example. The following xml provides an example for the Blueprint Mapping

**<L-4 L=**"EN"**>**Gear Ratio of Given Gear**</L-4>**

**<L-2 L=**"EN"**>**Gear ratio of given gear**</L-2>**

ApplicationDataTypes"**>**Fac1**</TYPE-TREF>**

**</DERIVED-PORT-INTERFACE-REF>**

TrsmTyp1**</BLUEPRINT-REF>**

09\_DataTypes\_Array", "Sheet 11\_DataTypes\_Record".

software component and a measurement and calibration tool.

**DERIVED-OBJECT-REF>**

This mapping shows that the package /AUTOSAR/AISpecification/PortInterfaces\_Blueprint provide the blueprint interfaces which are derived within the EXAMPLE categorized package /AUTOSAR/AISpecification/PortInterfaces\_Example.

**<BLUEPRINT-REF DEST=**"DATA-CONSTR" **BASE=**"DataConstrs\_Blueprint"**>**

The interfaces reference DataTypes in data elements for sender-receiver interfaces and arguments for client-server interfaces. The DataTypes are defined in the sheets "Sheet 07\_DataTypes\_ContinuousValue", "Sheet 08\_DataTypes\_Enumeration", Sheet

All DataTypes are kept in the package /AUTOSAR/AISpecification/Application-DataTypes\_Blueprint. They are also part of /AUTOSAR/AISpecification/Application-DataTypes\_Example, but as a copy of the blueprint so that they could be used for

Application DataTypes define the data attributes which are needed from the application point of view, in order to exchange data between software components or between a

The AI Table does not standardize implementation DataTypes. For more details, please

The continuous values need to be scaled to integer numbers; the XML generator creates three elements for a continuous type, the type element itself, which references

104 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<DERIVED-OBJECT-REF DEST=**"DATA-CONSTR" **BASE=**"DataConstrs"**>**TrsmTyp1**</**

Similarly for the DataConstraints the Blueprint Mapping is as under:

**<SHORT-NAME>**DataConstrBlueprintMappings**</SHORT-NAME>**

**</BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

**<BLUEPRINT-MAPPING-SET>**

**<BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPPING>**

**<BLUEPRINT-MAPS>**

**</BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

<span id="page-103-0"></span>**9.7 Data Types**

PortInterfaces.

refer [\[2\]](#page-121-2).

<span id="page-103-1"></span>**9.7.1 Continuous Value Types**

...

...

a SwDataDefProps defining the scale and a data constraint defining the limits of the

**Figure 9.8: Structure of the sheet 07\_DataTypes\_ContinuousValue**

The following snippets define the integer datatype Perc8.The type element gives the name (short and long), description and uses the field "Minimal Bits Size recommended" to provide a recommended implementation type, as well as the Unit field for the unit reference. The references to computation method and data constraint are generated:

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

**<SW-INTENDED-RESOLUTION>**0.00031**</SW-INTENDED-RESOLUTION>**

In addition, the corresponding Blueprint Mapping for the above datatype "Percent 8" can be found in the package /AUTOSAR/AISpecification/Application-

105 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<UNIT-REF DEST=**"UNIT" **BASE=**"Units"**>**Perc**</UNIT-REF>**

**<SHORT-NAME>**ApplicationDataTypeBlueprintMappings**</SHORT-NAME>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD" **BASE=**"CompuMethods"**>**Perc8**</**

**<DATA-CONSTR-REF DEST=**"DATA-CONSTR" **BASE=**"DataConstrs"**>**Perc8**</DATA-**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**Perc8**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Generic data type for percent**</L-2>**

integral values.

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<L-4 L=**"EN"**>**Percent 8**</L-4>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**CONSTR-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**COMPU-METHOD-REF>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

DataTypes\_Example:

**<BLUEPRINT-MAPS>**

**<BLUEPRINT-MAPPING-SET>**

**<BLUEPRINT-MAPPING>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

**<BLUEPRINT-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**" ApplicationDataTypes\_Blueprint"**>**Perc8**</BLUEPRINT-REF> <DERIVED-OBJECT-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

Computation methods are also defined as blueprints. BlueprintMapping for computation methods are also provided to help projects create actual Computation methods from the blueprints. The BlueprintMappings for Computation methods are grouped in the set CompuMethodBlueprintMappings in the package BlueprintMappingSets\_Example. The XML fragment below shows the BlueprintMapping for the

ApplicationDataTypes"**>**Perc8**</DERIVED-OBJECT-REF>**

**<BLUEPRINT-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**Perc8**</SHORT-NAME>**

**name will be chosen based on naming rules -->**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**-5**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**15**</UPPER-LIMIT> <UNIT-REF DEST=**"UNIT" **BASE=**"Units"**>**Perc**</UNIT-REF>**

**<DERIVED-OBJECT-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

The data constraints belong to the package /AUTOSAR/AISpecification/DataCon-

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**FloatDataRange**</SHORT-NAME> <!-- the**

106 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<!-- <UNIT-REF BASE=**"Units" **DEST=**"UNIT"**>MtrPerSecSqd</UNIT-REF> (no**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**-INF**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**+INF**</UPPER-LIMIT>**

ApplicationDataTypes\_Blueprint"**>**

ApplicationDataTypes"**>**

**</BLUEPRINT-MAPPING>**

**</BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>**

CompuMethod Perc8. **<BLUEPRINT-MAPPING>**

**</BLUEPRINT-REF>**

**</DERIVED-OBJECT-REF> </BLUEPRINT-MAPPING>**

**<DATA-CONSTR-RULES> <DATA-CONSTR-RULE> <PHYS-CONSTRS>**

**</PHYS-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES>**

**<DATA-CONSTR-RULES> <DATA-CONSTR-RULE> <PHYS-CONSTRS>**

For Float generic dataconstrs for [-INF,+INF]

**unit required) -->**

Perc8

Perc8

strs\_Blueprint. **<DATA-CONSTR>**

**</DATA-CONSTR>**

**<DATA-CONSTR>**

...

**</PHYS-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES>**

using to the below mentioned formula:

to represent the entire signal range.

In the above model element (Perc8)

**<L-4 L=**"EN"**>**Percent 8**</L-4>**

**<CATEGORY>**LINEAR**</CATEGORY>**

**<COMPU-RATIONAL-COEFFS> <COMPU-NUMERATOR> <V>**5**</V> <V>**1**</V>**

**</COMPU-NUMERATOR> <COMPU-DENOMINATOR> <V>**0.00031**</V> </COMPU-DENOMINATOR> </COMPU-RATIONAL-COEFFS>**

**<COMPU-PHYS-TO-INTERNAL>**

**<COMPU-SCALES> <COMPU-SCALE>**

The data constraints for the lower and upper limit for signed ranges are calculated

These lowerLimit and upperLimit are then used for calculation of minimum required bits

Therefore the minimal recommended bit size is [20/0.00031 = 64516] and hence 'Uint16'. *Please note that the 'minimal recommended bit size' is only used as infor-*

The Computation methods belong to the package /AUTOSAR/AISpecification/Com-

+ Round((phys\_upper\_limit - offset) / factor) + 1

lowerLimit = Round((phys\_lower\_limit - offset) / factor) upperLimit = Round((phys\_upper\_limit - offset) / factor)

upperLimit = Round((phys\_lower\_limit - offset) / factor)

For unsigned ranges the below mentioned formulae are used:

Range = [15 - (-5) =20], Resolution = 0.00031

*mation for the specification period and will not be standardised.*

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**Perc8**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Generic data type for percent**</L-2>**

**<UNIT-REF DEST=**"UNIT" **BASE=**"Units"**>**Perc**</UNIT-REF>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**-5**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**15**</UPPER-LIMIT>**

107 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**</DATA-CONSTR>**

lowerLimit = 0

puMethods\_Blueprint.

**<COMPU-METHOD>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

**</COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-METHOD>**

**<LONG-NAME>**

**</LONG-NAME>**

**<INTRODUCTION>**

**</INTRODUCTION> <SW-DATA-DEF-PROPS>**

**<DESC>**

**</DESC>**

**<P>**

**</P> <P>**

**</P>**

**</COMPU-PHYS-TO-INTERNAL>**

specified as swIntentedResolution.

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<L-4 L=**"EN"**>**Pressure 7**</L-4>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**CONSTR-REF>**

**</SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

In certain cases the specification of application data types that can be implemented as floating point data types (float) is also desired. Reasons could be to avoid resource consuming conversions between physical and internal values (for float, physical and

One of the main differences to fixed point representation (integer) is, that for floating point representation there is no fixed resolution. The resolution for small values is better than for large values. In AUTOSAR, however, it is only possible to give one fixed value for the swIntentedResoultion. Therefore, it was decided to specify the best case resolution of a single float for swIntentedResolution, which is "0.0000001". Consequently, all data types, which are intended to be implemented as float, have this value

The following xml extract for "Pressure 7" marked for usage as "float" is shown.

**<L-1 L=**"EN"**>**Examples for usage: ambient air pressure, particulate

**<L-1 L=**"EN"**>**Remark: use for floating point implementation **</L-1>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

**<SW-INTENDED-RESOLUTION>**0.0000001**</SW-INTENDED-RESOLUTION>**

108 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<UNIT-REF DEST=**"UNIT" **BASE=**"Units"**>**Pa**</UNIT-REF>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD" **BASE=**"CompuMethods"**>**PaIdentcl

**<DATA-CONSTR-REF DEST=**"DATA-CONSTR" **BASE=**"DataConstrs"**>**P7**</DATA-**

filter differential pressure, fuel pressure **</L-1>**

internal value are identical) or to achieve a higher resolution.

Such datatypes are marked with an "x" in the column "Is float".

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**P7**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Generic data type for pressure**</L-2>**

As no conversion between physical value and internal representation is necessary for float, the compu method for these kinds of data types defines a 1:1 relationship between physical and internal value. For this reason the category of such a compu

Additionally, generic compu methods are used in this case. As all compu methods that define a 1:1 relationship are identical for a given unit, only one 1:1 compu method per unit is defined. This compu method has the ShortName <short name of unit> + Identcl

To be generic, these compu methods are also defined without any limits i.e. from (-inf

**Figure 9.9: Structure of the sheet 08\_DataTypes\_Enumeration**

All (consecutive) lines from the table with the same Data Type Name are contained by one enumeration type. The type references a computation method defining the literals, whose size is computed from the count of literals, and a data constraint for the base

Note: The tag <CATEGORY> </CATEGORY> will contain either "BOOLEAN" or "VALUE" depending on whether the column "is boolean" is marked with an 'x' or not.

**<L-2 L=**"EN"**>**Information on standard transmission. Other transmission

109 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**TrsmTyp1**</SHORT-NAME>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**KelvinIdentcl**</SHORT-NAME>**

**<UNIT-REF BASE=**"Units" **DEST=**"UNIT"**>**Kelvin**</UNIT-REF>**

method is "IDENTICAL" (instead of "LINEAR").

**<L-4 L=**"EN"**>**Kelvin Identical**</L-4>**

**<CATEGORY>**IDENTICAL**</CATEGORY>**

type, also reflecting the count of literals.

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<L-4 L=**"EN"**>**Transmission Type**</L-4>**

types on value 5 - 15**</L-2>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

(PaIdentcl in this case).

to +inf)

**<COMPU-METHOD>**

**<LONG-NAME>**

**</LONG-NAME> <DESC/>**

**</COMPU-METHOD>**

<span id="page-108-0"></span>**9.7.2 Enumeration Types**

**</DESC>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**/COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

ApplicationDataTypes\_Blueprint"**>**

copied from its respective data type's long name.

**<L-4 L=**"EN"**>**Transmission Type**</L-4>**

**<CATEGORY>**TEXTTABLE**</CATEGORY>**

**<COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES> <COMPU-SCALE> <DESC>**

**</DESC>**

**</COMPU-SCALE> <COMPU-SCALE> <DESC>**

**DATA-CONSTR-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

ApplicationDataTypes"**>**

**</DERIVED-OBJECT-REF> </BLUEPRINT-MAPPING>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

**<UNIT-REF DEST=**"UNIT" **BASE=**"Units"**>**NoUnit**</UNIT-REF>**

**<BLUEPRINT-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

**<DERIVED-OBJECT-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD" **BASE=**"CompuMethods"**>**TrsmTyp1**<**

**<DATA-CONSTR-REF DEST=**"DATA-CONSTR" **BASE=**"DataConstrs"**>**TrsmTyp1**</**

The XML fragment below shows the BlueprintMapping for the Enumeration DataType.

The literals of the enumeration type are encoded in a computation method, with one COMPU-SCALE for each literal. Descriptions of the literals are not parsed into multiple elements as described in Section [9.2.5.](#page-90-1) The long name of the computation method is

The Computation methods belong to the package /AUTOSAR/AISpecification/Com-

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**TrsmTyp1**</SHORT-NAME>**

**<L-2 L=**"EN"**>**0 = Mt (manual transmission)**</L-2>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</UPPER-LIMIT>**

**<L-2 L=**"EN"**>**1 = At (automatic transmission)**</L-2>**

110 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<COMPU-CONST><VT>**Mt**</VT></COMPU-CONST>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<BLUEPRINT-MAPPING>**

TrsmTyp1 **</BLUEPRINT-REF>**

TrsmTyp1

puMethods\_Blueprint.

**<COMPU-METHOD>**

**<LONG-NAME>**

**</LONG-NAME>**

**</DESC>**

**</COMPU-SCALE> <COMPU-SCALE> <DESC>**

**</DESC>**

**</COMPU-SCALE> <COMPU-SCALE> <DESC>**

**</DESC>**

**</COMPU-SCALE> <COMPU-SCALE> <DESC>**

**</DESC>**

**</COMPU-SCALE> </COMPU-SCALES>**

**<DATA-CONSTR-RULES> <DATA-CONSTR-RULE> <INTERNAL-CONSTRS>**

**</INTERNAL-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES>**

**</COMPU-METHOD>**

**<DATA-CONSTR>**

**</DATA-CONSTR>**

**</COMPU-INTERNAL-TO-PHYS>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**2**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**2**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**3**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**3**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**4**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**4**</UPPER-LIMIT>**

belong to the package /AUTOSAR/AISpecification/DataConstrs\_Blueprint.

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**4**</UPPER-LIMIT>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**TrsmTyp1**</SHORT-NAME>**

The data constraints limit the use of the base type to the really needed values and they

111 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<L-2 L=**"EN"**>**2 = Amt (direct shift/ automated Mt)**</L-2>**

**<L-2 L=**"EN"**>**3 = Cvt (continuously variable transmission)**</L-2>**

**<L-2 L=**"EN"**>**4 = Dct (twin-clutch gearbox or dual or double clutch

**<COMPU-CONST><VT>**At**</VT></COMPU-CONST>**

**<COMPU-CONST><VT>**Amt**</VT></COMPU-CONST>**

**<COMPU-CONST><VT>**Cvt**</VT></COMPU-CONST>**

transmission (Dct))**</L-2>**

**<COMPU-CONST><VT>**Dct**</VT></COMPU-CONST>**

<span id="page-111-1"></span>**Figure 9.10: Structure of the sheet 09\_DataTypes\_Array**

The XML generation is straightforward from the table entries, e.g. the XML for row 5

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**TirePPerWhl1**</SHORT-NAME>**

**<ITEM><P><L-1 L=**"EN"**>** Index 0 = Front Left **</L-1></P></ITEM> <ITEM><P><L-1 L=**"EN"**>** Index 1 = Front Right **</L-1></P></ITEM> <ITEM><P><L-1 L=**"EN"**>** Index 2 = Rear Left **</L-1></P></ITEM> <ITEM><P><L-1 L=**"EN"**>** Index 3 = Rear Right **</L-1></P></ITEM> <ITEM><P><L-1 L=**"EN"**>** Index 4 = Spare Wheel **</L-1></P></ITEM>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

112 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<L-4 L=**"EN"**>**Tire Pressure per Wheel 1**</L-4>**

**<L-2 L=**"EN"**>**Tire pressures at wheels.**</L-2>**

**<L-1 L=**"EN"**>**Convention is:**</L-1>**

<span id="page-111-0"></span>**9.7.3 Array Types**

from Figure [9.10](#page-111-1) would be:

**<LONG-NAME>**

**</LONG-NAME>**

**<INTRODUCTION>**

**<DESC>**

**</DESC>**

**<P>**

**</P>**

**</LIST> </INTRODUCTION> <SW-DATA-DEF-PROPS>**

**<APPLICATION-ARRAY-DATA-TYPE>**

**<CATEGORY>**ARRAY**</CATEGORY>**

**<LIST TYPE=**"UNNUMBER"**>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**TirePPerWhl1**</SHORT-NAME>**

The BlueprintMapping for the array DataType is as shown in the XML fragment below.

<span id="page-112-1"></span>**Figure 9.11: Structure of the sheet 11\_DataTypes\_Record**

As with enumeration types, all consecutive lines with the same record type name are included in one record type, with one line for each record element. E.g. rows 6 and 7

113 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

**<ARRAY-SIZE-SEMANTICS>**FIXED-SIZE**</ARRAY-SIZE-SEMANTICS> <MAX-NUMBER-OF-ELEMENTS>**5**</MAX-NUMBER-OF-ELEMENTS>**

**<BLUEPRINT-REF DEST=**"APPLICATION-ARRAY-DATA-TYPE" **BASE=**"

**<DERIVED-OBJECT-REF DEST=**"APPLICATION-ARRAY-DATA-TYPE" **BASE=**"

ApplicationDataTypes"**>**P1**</TYPE-TREF>**

ApplicationDataTypes\_Blueprint"**>**

Descriptions are parsed according to Section [9.2.5.](#page-90-1)

from Figure [9.11](#page-112-1) will result in the following XML.

**<APPLICATION-RECORD-DATA-TYPE>**

**<ELEMENT>**

**</ELEMENT>**

**<BLUEPRINT-MAPPING>**

TirePPerWhl1 **</BLUEPRINT-REF>**

TirePPerWhl1 **</DERIVED-OBJECT-REF> </BLUEPRINT-MAPPING>**

<span id="page-112-0"></span>**9.7.4 Record Types**

**</APPLICATION-ARRAY-DATA-TYPE>**

ApplicationDataTypes" **>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**DiagcLock1**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Diagnostic of the status of the locking. States if the lock

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**Lock**</SHORT-NAME> <TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**" ApplicationDataTypes"**>**LockActvn1**</TYPE-TREF>**

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**Diagc**</SHORT-NAME> <TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

ApplicationDataTypes"**>**OnOff1**</TYPE-TREF>**

**<BLUEPRINT-REF DEST=**"APPLICATION-RECORD-DATA-TYPE" **BASE=**"

**<DERIVED-OBJECT-REF DEST=**"APPLICATION-RECORD-DATA-TYPE" **BASE=**"

BlueprintMapping for Record Data Type is as shown below.

**<L-4 L=**"EN"**>**Diagnostic Lock**</L-4>**

is working or not.**</L-2>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<CATEGORY>**STRUCTURE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<APPLICATION-RECORD-ELEMENT>**

**</APPLICATION-RECORD-ELEMENT> <APPLICATION-RECORD-ELEMENT>**

**</APPLICATION-RECORD-ELEMENT>**

ApplicationDataTypes\_Blueprint"**>**

Descriptions are parsed according to Section [9.2.5.](#page-90-1)

Datatype definition for float representation as follow

**<SHORT-NAME NAME-PATTERN=**"{anyName}"**>**T6**</SHORT-NAME>**

114 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**</APPLICATION-RECORD-DATA-TYPE>**

ApplicationDataTypes"**>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<L-4 L=**"EN"**>**Temperature 6**</L-4>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

**<ELEMENTS>**

**</ELEMENTS>**

**<BLUEPRINT-MAPPING>**

DiagcLock1 **</BLUEPRINT-REF>**

DiagcLock1

<span id="page-113-0"></span>**9.7.5 Float Types**

**<LONG-NAME>**

**</LONG-NAME>**

**</DERIVED-OBJECT-REF> </BLUEPRINT-MAPPING>**

**<DESC>**

**</DESC>**

**<P>**

**</P>**

<span id="page-114-0"></span>**9.8 Units**

the rules below

• Ti for time

• M for mass

• I for electrical current

• Cd for luminous intensity

**<INTRODUCTION>**

**</INTRODUCTION> <SW-DATA-DEF-PROPS>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

• Usage of already existing keyword abbreviations

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**</SW-DATA-DEF-PROPS>**

KelvinIdentcl**</COMPU-METHOD-REF>**

FloatDatarange **</DATA-CONSTR-REF>**

**<L-2 L=**"EN"**>**Generic data type for temperature**</L-2>**

**<L-1 L=**"EN"**>**Examples for usage: glow plugs temperature, oil

Remark: use for floating point implementation**</L-1>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS> <COMPU-METHOD-REF BASE=**"CompuMethods" **DEST=**"COMPU-METHOD"**>**

**<DATA-CONSTR-REF BASE=**"DataConstrs" **DEST=**"DATA-CONSTR"**>**

**<UNIT-REF BASE=**"Units" **DEST=**"UNIT"**>**Kelvin**</UNIT-REF>**

**<SW-INTENDED-RESOLUTION>**0.0000001**</SW-INTENDED-RESOLUTION>**

**Figure 9.12: Structure of the sheet 13\_Units**

The Units belong to the package /AUTOSAR/AISpecification/Units. The generated XML is derived from the table entries straight-forward according to the following example. The Physical Dimensions are also generated in the XML and referenced to the relevant Units. The short name of the Physical Dimensions are derived according to

115 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

temperature, environment temperature, temperature differences

• Mol for amount of substance

• Neg for negative values

units shall use '-' instead of Negative

**<SHORT-NAME>**KiloGr**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Kilo Gram**</L-4>**

**<DISPLAY-NAME>**kg**</DISPLAY-NAME>**

**<L-2 L=**"EN"**>**SI base unit of mass**</L-2>**

**<FACTOR-SI-TO-UNIT>**1**</FACTOR-SI-TO-UNIT>**

• Len for length

**<UNIT>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESC>**

**</DESC>**

**</UNIT>**

as below.

**<PHYSICAL-DIMENSION>**

**<LONG-NAME>**

**</LONG-NAME>**

**<SHORT-NAME>**M1**</SHORT-NAME>**

**<L-4 L=**"EN"**>**Mass 1**</L-4>**

**<MASS-EXP>**1**</MASS-EXP> </PHYSICAL-DIMENSION>**

<span id="page-115-0"></span>**9.9 Life Cycle State**

• T for thermodynamic temperature

Short names are created as concatenation of the dimensions.

Long names are constructed similar to short names only that the full words are used (Ex: Length, Mass, Time, Amount of Substance etc). The long names for the negative

The Unit KiloGr refers to the physical dimension of M1, which is represented in XML

The Life Cycle information is added in the column "Life Cycle State" of the AI excel

116 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

table as shown below alongwith the alternative to be used and expiry date.

For dimensionless Units a PhysicalDimension "NoDimension" will be used.

**<PHYSICAL-DIMENSION-REF DEST=**"PHYSICAL-DIMENSION" **BASE=**" PhysicalDimensions"**>**M1**</PHYSICAL-DIMENSION-REF>**

**Figure 9.13: Life Cycle State definition in Excel table**

The Life Cycle State of these elements in AI table is output in the XML file AU-

There shall be one Life Cycle info set per model element grouped under the respective categories under the LifeCycleInfoSets . The Obsolete elements under each category is labeled <category>Obslt (e.g KeywordObslt, ApplDataTypObslt, DataConstrObslt, CompuMethodObslt, PortIfObslt, PortPrototypeBlueprintObslt). Both the spellings "obsolete" and "Obsolete" are recognized by the XML generator and the DEFAULT-LC-

For the above example, the PortPrototype element EngSpdGrdt is set to Obsolete un-

The PERIOD-BEGIN is used describe the expiry date of the element (R4.1.1 in the above case) i.e. the fist AUTOSAR release for which the respective element was set

The Comment and Use Instead columns translates to the REMARK and USE-

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

der the BASE "PortPrototypeBlueprints" as seen in the XML extract below.

TOSAR\_MOD\_AISpecification\_Standard\_LifeCycle.arxml

STATE-REF points to "obsolete" as seen below.

INSTEAD sections respectively in the XML description.

**<L-10 L=**"EN" **xml:space=**"default"**>**English**</L-10>**

**<SHORT-NAME>**AISpecification**</SHORT-NAME>**

117 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0(%AUTOSAR\_4-1-1.xsd"**>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<L-4 L=**"EN"**>**AUTOSAR**</L-4>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<LANGUAGE>**EN**</LANGUAGE>**

**<USED-LANGUAGES>**

**</USED-LANGUAGES>**

**<LONG-NAME>**

**</LONG-NAME> <AR-PACKAGES> <AR-PACKAGE>**

to "obsolete".

**<ADMIN-DATA>**

**</ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**LifeCycleInfoSets**</SHORT-NAME>**

**<SHORT-NAME>**PortPrototypeBlueprintObslt**</SHORT-NAME> <DEFAULT-LC-STATE-REF DEST=**"LIFE-CYCLE-STATE" **BASE=**"

AutosarLifeCycleStates/obsolete**</DEFAULT-LC-STATE-**

**<LC-OBJECT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT" **BASE=**" PortPrototypeBlueprints"**>**EngSpdGrdt**</LC-OBJECT-REF**

**<AR-RELEASE-VERSION>**4.1.1**</AR-RELEASE-VERSION>**

**<L-1 L=**"EN"**>**Port short names consolidation:

**<USE-INSTEAD-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT" **BASE=**"PortPrototypeBlueprints"**>**EngNGrdt**</USE-**

**<USED-LIFE-CYCLE-STATE-DEFINITION-GROUP-REF DEST=**"LIFE-

AutosarLifeCycleStates**</USED-LIFE-CYCLE-STATE-**

CYCLE-STATE-DEFINITION-GROUP" **BASE=**" LifeCycleStateDefinitionGroups"**>**

receivers should use short name of providers.**<**

LifeCycleStateDefinitionGroups"**>**

**<CATEGORY>**STANDARD**</CATEGORY>**

**<LIFE-CYCLE-INFO-SET>**

**<LIFE-CYCLE-INFO>**

**<PERIOD-BEGIN>**

**</PERIOD-BEGIN>**

**/L-1>**

**<USE-INSTEAD-REFS>**

**INSTEAD-REF> </USE-INSTEAD-REFS> </LIFE-CYCLE-INFO>**

**DEFINITION-GROUP-REF>**

Similarly the Life Cycle state of other elements (e.g PortInterfaces, Keywords,etc..) are also generated in the XML and the corresponding BASE is referenced. Additionally, DataConstrs are handled in scope of PrimitiveDataTypes. The CompuMethods are marked obsolete if they are linked to obsolete datatype. The PortPrototypeBlueprints

118 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**</LIFE-CYCLE-INFO-SET>**

**REF>**

**>**

**<REMARK> <P>**

**</P> </REMARK>**

...

**</ELEMENTS> </REFERENCE-BASES>**

**</AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

...

**<REFERENCE-BASES> <ELEMENTS>** ...

are also marked as obsolete if marked in 05\_Sheets. The elements marked Obsolete

In certain cases, there may be multiple entries under the attribute "Use Instead" (see

**Figure 9.14: Life Cycle State definition (Multiple entries)**

For such situations, the entries are separated using a comma (,) in the "Use Instead" column. In the above example the Keyword Short Name"Wind" is rendered Obsolete for "Windscreen" and instead needs to be contructed from the abbreviations for "Wind"

**<LC-OBJECT-REF DEST=**"KEYWORD" **BASE=**"KeywordSets"**>**KeywordList/Wind**</LC-**

**<L-1 L=**"EN"**>**correction according naming rules, To use Windscreen,

**<USE-INSTEAD-REF DEST=**"KEYWORD" **BASE=**"KeywordSets"**>**KeywordList/Wind1**</**

**<USE-INSTEAD-REF DEST=**"KEYWORD" **BASE=**"KeywordSets"**>**KeywordList/Scrn**</**

The View information can be added for a model element as described in the Chapter [7.](#page-52-0)

119 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

please build the short name of the keyword abbreviations of Wind

will not appear in the Examples package or BlueprintMappings.

Figure below)

and "Screen" (Scrn) respectively.

and Screen.**</L-1>**

**USE-INSTEAD-REF>**

**USE-INSTEAD-REF>**

**<LIFE-CYCLE-INFO>**

**OBJECT-REF> <PERIOD-BEGIN>**

**<USE-INSTEAD-REFS>**

**</USE-INSTEAD-REFS> </LIFE-CYCLE-INFO>**

**</PERIOD-BEGIN>**

**<REMARK> <P>**

**</P> </REMARK>**

<span id="page-118-0"></span>**9.10 Views**

The corresponding XML extract results as follows:

**<AR-RELEASE-VERSION>**4.1.1**</AR-RELEASE-VERSION>**

To implement the view concept in the AI Excel Table a column to all port sheets (05\*

The Views shall be output as AUTOSAR\_MOD\_AISpecification\_Collection\_<view>\_

Truck (Truck), Body (Body), Pt (Powertrain), Chassis (Chassis), OccptPedSfty (Occu-

The AI table macro generates a collection marked with REF-ALL. This collection only contains the elements that are specified for this view within the AI Table, i.e. mainly

In a second step a collection marked with REF-NONE will be created. Therefore, the generated ARXML file containing the collection marked with REF-ALL needs to be stored and an additional automated job needs to run. It uses the collection with the attribute REF-ALL to build the collection with the attribute REF-NONE. That means for all elements included in the collection, the referenced elements will also be added in

In this way the collection with the attribute REF-NONE will be built and put into the same package within the same ARXML file. Afterwards the new file will be stored back

The collection for REF-NONE contains the elements, that are specified to belong to this view plus all derived elements, e.g. if a PortPrototypeBlueprint (DoorSts) belongs to a certain view also the respective PortInterface, the DataTypes etc. belonging to this

The category of the view shall be "SET" and Element role shall be

A comma-separated list of views is resolved into entries for individual views in the list.

pant and Pedestrian Safety), MmedTelmHmi (Multimedia Telematics and HMI)

Sheets), to all data type sheets is added.

The following views are used (ShortName/longName):

Blueprint.arxml file

PortPrototpyeBlueprints.

case they are not yet included.

collection is listed as well.

For each view, an arxml output file is created.

Hence, the XML generator output is as under:

**<SHORT-NAME>**AISpecification**</SHORT-NAME>**

**<CATEGORY>**BLUEPRINT**</CATEGORY>**

**<SHORT-NAME>**Body**</SHORT-NAME> <CATEGORY>**SET**</CATEGORY>**

**<SHORT-NAME>**Collections\_Blueprint**</SHORT-NAME>**

**<AUTO-COLLECT>**REF-NONE**</AUTO-COLLECT>**

**<ELEMENT-ROLE>**PART\_OF\_SUBSET**</ELEMENT-ROLE>**

120 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

"PART\_OF\_SUBSET".

**<AR-PACKAGES> <AR-PACKAGE>**

...

**<ELEMENTS>**

**<COLLECTION>**

**<ELEMENT-REFS>**

**<AR-PACKAGES> <AR-PACKAGE>**

again.

**<ELEMENT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT" **BASE=**" PortPrototypeBlueprints"**>**DoorSts**</ELEMENT-REF> <ELEMENT-REF DEST=**"SENDER-RECEIVER-INTERFACE" **BASE=**"

ApplicationDataTypes"**>**DoorSts1**</ELEMENT-REF>**

PhysicalDimensions"**>**NoDimension**</ELEMENT-REF>**

**<ELEMENT-REF DEST=**"PORT-PROTOTYPE-BLUEPRINT" **BASE=**" PortPrototypeBlueprints"**>**DoorSts**</ELEMENT-REF>**

121 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

**<ELEMENT-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE" **BASE=**"

**<ELEMENT-REF DEST=**"UNIT" **BASE=**"Units"**>**NoUnit**</ELEMENT-REF>**

**<ELEMENT-REF DEST=**"COMPU-METHOD" **BASE=**"CompuMethods"**>**DoorSts1

**<ELEMENT-REF DEST=**"DATA-CONSTR" **BASE=**"DataConstrs"**>**DoorSts1**</**

PortInterfaces"**>**DoorSts1**</ELEMENT-REF>**

**<ELEMENT-REF DEST=**"PHYSICAL-DIMENSION" **BASE=**"

**</ELEMENT-REF>**

**ELEMENT-REF>**

**<CATEGORY>**SET**</CATEGORY>**

**<SHORT-NAME>**BodyRefAll**</SHORT-NAME>**

**<AUTO-COLLECT>**REF-ALL**</AUTO-COLLECT>**

**<ELEMENT-ROLE>**PART\_OF\_SUBSET**</ELEMENT-ROLE>**

...

...

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**</COLLECTION>**

**</COLLECTION> <COLLECTION>**

**</ELEMENT-REFS>**

**<ELEMENT-REFS>**

**</ELEMENT-REFS>**

<span id="page-121-0"></span>**10 References**

<span id="page-121-1"></span>[1] Application Interface Table (AI Table) AUTOSAR\_ApplicationInterfaces.xls

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_CP\_MOD\_AISpecificationExamples

AUTOSAR\_CP\_EXP\_AIBodyAndComfort

AUTOSAR\_CP\_EXP\_AIPowertrain

AUTOSAR\_CP\_EXP\_AIChassis

AUTOSAR\_FO\_MMOD\_MetaModel

AUTOSAR\_FO\_TR\_Glossary

<span id="page-121-17"></span>[17] ARXML Serialization Rules

<span id="page-121-16"></span>[16] Meta Model-generated XML Schema

AUTOSAR\_FO\_MMOD\_XMLSchema

Domain

main

<span id="page-121-14"></span>[14] Meta Model

<span id="page-121-15"></span>[15] Glossary

<span id="page-121-9"></span>[9] Explanation of Application Interfaces of the Body and Comfort Domain

<span id="page-121-10"></span>[10] Explanation of Application Interfaces of the Powertrain Engine Domain

<span id="page-121-12"></span>[12] Explanation of Application Interfaces of Occupant and Pedestrian Safety Systems

<span id="page-121-13"></span>[13] Explanation of Application Interfaces of the HMI, Multimedia and Telematics Do-

122 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide

<span id="page-121-11"></span>[11] Explanation of Application Interfaces of the Chassis Domain

AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

AUTOSAR\_CP\_TR\_SWCModelingGuide

<span id="page-121-7"></span>[7] XML Specification of Application Interfaces AUTOSAR\_CP\_MOD\_AISpecification

<span id="page-121-2"></span>[2] Software Component Template

<span id="page-121-4"></span>[4] SW-C and System Modeling Guide

<span id="page-121-5"></span>[5] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<span id="page-121-6"></span>[6] Generic Structure Template

<span id="page-121-8"></span>[8] Application Interface Examples

<span id="page-121-3"></span>[3] Standardization Template

AUTOSAR\_FO\_TPS\_ARXMLSerializationRules

123 of 123 Document ID 442: AUTOSAR\_CP\_EXP\_AIUserGuide