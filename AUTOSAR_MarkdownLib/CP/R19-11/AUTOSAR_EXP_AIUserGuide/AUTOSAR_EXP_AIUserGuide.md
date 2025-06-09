1 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Document Title** Application Interfaces User

**Document Change History**

Editorial changes

Editorial changes

Editorial changes

Example

generation

Set Document to obsolete, as

Tool incl. online help

methodology is implemented in AI-

 Add chapter about implementation of data types as integer or floating

point data types – Chapter ID

COMPU\_METHOD reusage Updated the Linear Conversion

 Sensors and Actuators Pattern adopted in the AI Domain

 Obsolete AI Table substituted by new official AI Tool for content development phase and arxml

New ARXML file distribution feature

 Enhanced collections arxml deliverables structure

4.2.3.3. Bugzilla # 72021

Updated explanation of the

Guide

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Identification No** 442

**Document Status** obsolete

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Updated categories of model

Keywords to Blueprints)

Deliverables from Application

Interfaces updated

elements created

for connectors

Initial Release

elements (Data Constraints and

 Introduced description of Backward Compatibility, Lifecyle State and Variant Handling (Views) concepts

Description of Categories of model

 Synchronization of Update of XML package structure especially regarding Port Blueprints Synchronization to updates of AUTOSAR meta model

Description of Naming conventions

2 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2011-04-15 4.0.2 AUTOSAR

3 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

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

4 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

5 [Backward Compatibility....................................................................................](#page-36-0) 37

1 Purpose of this document [..................................................................................](#page-6-0) 7

2 [Introduction to Application Interfaces Table](#page-7-0) ....................................................... 8

3 AUTOSAR Methodology [..................................................................................](#page-10-0) 11

3.1.10 [Explanation of Application Interfaces for Domain Occupant and](#page-12-3) 

3.1.11 [Explanation of Application Interfaces for Domain Multimedia,](#page-12-4) 

4 Metamodel representation of AI Table [.............................................................](#page-13-0) 14

4.1 Category of Model Elements [......................................................................](#page-13-1) 14

4.1.1 STANDARD [...........................................................................................](#page-13-2) 14 4.1.2 [BLUEPRINT...........................................................................................](#page-13-3) 14 4.1.3 [EXAMPLE..............................................................................................](#page-14-0) 15 4.2 [Meta model diagrams and the AI Table......................................................](#page-14-1) 15

4.2.1 [Composition...........................................................................................](#page-14-2) 15 4.2.2 [Blueprint Mapping & BlueprintMappingSet.............................................](#page-20-0) 21 4.2.3 PortPrototypes [.......................................................................................](#page-20-1) 21 4.2.4 [PortInterfaces.........................................................................................](#page-23-0) 24 4.2.5 [DataTypes..............................................................................................](#page-26-0) 27 4.2.6 Physical Units [........................................................................................](#page-32-0) 33 4.2.7 [Computation Methods............................................................................](#page-33-0) 34 4.2.8 [Keyword and KeywordSet......................................................................](#page-33-1) 34

[Pedestrian Safety \[14\]............................................................................](#page-12-3) 13

[Telematics, Human Machine Interface \[15\]............................................](#page-12-4) 13

1.1 Document Overview [.....................................................................................](#page-6-1) 7

2.1 [Structural overview of Domains in AI Table................................................](#page-9-0) 10

3.1 [Overview on available documents..............................................................](#page-11-0) 12

3.1.1 Software Component Template [1] [........................................................](#page-11-1) 12 3.1.2 Standardization Template [2] [.................................................................](#page-11-2) 12 3.1.3 [Generic Structure Template \[4\]..............................................................](#page-11-3) 12 3.1.4 AI Specification [6] [.................................................................................](#page-11-4) 12 3.1.5 [Modeling Guide for Application Interfaces \[9\].........................................](#page-11-5) 12 3.1.6 AUTOSAR Methodology [10] [.................................................................](#page-11-6) 12 3.1.7 [Explanation of Application Interfaces for Domain Body Comfort \[11\].....](#page-12-0) 13 3.1.8 [Explanation of Application Interfaces for Domain Powertrain \[12\]..........](#page-12-1) 13 3.1.9 [Explanation of Application Interfaces for Domain Chassis \[13\]](#page-12-2) .............. 13

**Table of Contents**

7 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Purpose of this document**

interfaces of these should be unified.

original AUTOSAR documents are valid.

(realized in an Excel table) and explains how to handle it.

AI Table Application Interface Table

CPU Central Processing Unit ECU Electronic Control Unit

RTE Run-Time Environment

SW-C SoftwareComponent SWC SoftwareComponent

VFB Virtual Function Bus

XSD XML Schema Definition HMI Human Machine Interface

XML Extensible Markup Language

WP Work package

.arxml Autosar Extensible Markup Language File

SPEM Software Process Engineering meta-model

Bugzilla Tool for change request management

Excel Microsoft spreadsheet-application

SVN Subversion (version control system)

<span id="page-6-1"></span>**1.1 Document Overview**

Abbreviation Meaning

MS Milestone

SW Software VB Visual Basic

application interfaces.

Abbreviations List

AUTOSAR aims at the delivery of functionality through communicating Software-Components, which can be placed nearly arbitrarily on a network of ECUs. To ensure the interoperability of Software-Components from different sources (i.e. vendors), the

The content of the AI Table [\[8\]](#page-101-3) is the specification of interfaces of several automotive domains. The composition of these domains will establish the Top-level domain inside the table. The goal is to define and publish stable and widely accepted

This document aims at explaining all relevant details about the AI Table especially for users, who have to maintain the standardized application interfaces. Experienced users can skip the chapter [AUTOSAR Methodology.](#page-10-0) Some sections contain extract from other AUTOSAR documents. In case of differences in the contents then the

This document gives an overview of the methodological background of the application interfaces. This document also gives an overview of the content of the 'Application Interface Table', the top level (inter-domain level) and included domains (Body, Powertrain, Chassis, Occupant and Pedestrian Safety, Multimedia, Telematics, Human Machine Interface). It also describes the structure of the AI Table

8 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

needs a connection to a component to be specified in a proper way.

**Figure 1: The AI Table Process**

<span id="page-7-1"></span>The AI Table enables the manipulation of AI definitions in order to produce the

The SWC template [\[1\]](#page-101-4) tells us what can be modeled. The Standardization Template

The AI Table description (i.e. XML) tells us what is being modeled. The AI Table definitions follow the modeling guide defined by SWC modeling guide [\[9\].](#page-101-6) The following [Figure 2](#page-8-0) shows the main structure of SW composition and their

In order to standardize application interfaces a number of SW components are described within the AI Table decomposed to the domains and their main functions. Nevertheless, these components must be seen as examples only (at present for Release 4.0 only). They are not part of the standard; but they are necessary in order to specify the port / port prototypes in a consistent way. Each port / port prototype

<span id="page-7-0"></span>**2 Introduction to Application Interfaces Table**

developing companies.

outcome: the xml file for data exchange.

decomposition into components.

[\[2\]](#page-101-5) explains and supports the blueprint approach.

The application interface table (AI Table) is the user interface dedicated to manage all the data, which define the application interfaces (see [Figure 1\)](#page-7-1). This is implemented in a tool (Excel) with validation and work product output generation macros (e.g. VB scripts). Input to the tool is based on AUTOSAR defined methodology meta-model data. The output of the tool is a XML model, which is conform to the XSD and follows the semantics defined in the template. The AUTOSAR XML file (called .ARXML file) contains detailed information in a structured format of all the standardized application interfaces data. The xml file contains the definitions of the application interfaces transferred to a commonly readable format, which can be the input for e.g. authoring tools at the development units of SW

9 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

The structure within [Figure 2](#page-8-0) illustrates the decomposition of Software-Compositions

<span id="page-8-0"></span>**Figure 2: Decomposition of a component using the concepts defined in the software component template** Note: The yellow blocks in the figure represent the AI Table columns with yellow color, which are the composition that is decomposed into other compositions / components. These component types and prototypes are described within the same AI Table sheet in blue colored columns (see blue blocks in the figure). A SwComponentPrototype implements the usage of a SwComponentType in a specific

SwComponentPrototypes are only used for implementing SwComponentTypes in a

Example: a SwComponentPrototype "LeftDoorControl" fulfills the role of implementing the SwComponentType "DoorControl" for the left door of a vehicle while the SwComponentPrototype "RightDoorControl" fulfills the role of the SwComponentType

The AI Table is an Excel table containing a number of work sheets. Within the sheets the following main information that are application interface relevant are handled:

 Compositions; main compositions are from domains (1) Body, (2) Powertrain, (3) Chassis, (4) Occupant and Pedestrian Safety, (5) multimedia and telematics and

specific role, i.e. they are used to instantiate the SwComponentType.

using the AUTOSAR Software Component Template [\[1\].](#page-101-4)

role.

"DoorControl" for the right door.

human machine interface

Instances of component types

PortInterfaces and its VariableDataPrototypes

Data types for VariableDataPrototypes

Components

Ports

Units

10 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

Keywords

the VFB view.

further referenced documents.

For a detailed list of sheets provided by the table, refer to Chapter 8.

Currently the AI Table contains the specification of a number of different automotive domains. The outcome of each domain including inter-domain connections can be

Although the table is structured following the domains, the resulting decomposition into components/compositions is not a mandatory architecture for AUTOSAR compliant vehicle architectures. The AI Table shows components/compositions as examples for explanation of standardized ports and PortInterfaces. The top level composition is a dummy composition required to represent the inter domain ports in

Further explanations on domain details can be found in chapter [3.1.7](#page-12-0) to [3.1.11](#page-12-4) and

 Interdomain level (Top level) Sheet: 0500 Body Sheet: 0501\* Powertrain Sheet: 0502\* Chassis Sheet: 0503\* Occupant and pedestrian safety Sheet: 0504\* Multimedia, Telematics, Human Machine Interface (HMI) Sheet: 0505\*

<span id="page-9-0"></span>**2.1 Structural overview of Domains in AI Table**

identified within the sheets of the AI Table:

11 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

- *Configure ECU*: adds all necessary information for implementation like task scheduling, necessary Basic Software modules, configuration of the Basic Software, assignment of runnable entities to tasks, etc. The result of the activity Configure ECU

**Figure 3: Overview AUTOSAR Methodology**

- *Configure System*: mainly maps the software components to the ECUs with regard

The SW-component description, system constraints description and ECU resources

The AI Table output along the internal behavior defines the SW-component

The output of this activity is the System Configuration Description. This description includes all system information (e.g. bus mapping, topology) and the mapping of

- *Extract ECU-Specific Information*: extracts the information from the System Configuration Description needed for a specific ECU. This is then placed in the ECU

<span id="page-10-0"></span>**3 AUTOSAR Methodology**

to resources and timing requirements.

Extract of System Configuration.

description are required to configure the system.

which software component is located on which ECU.

work-products.

activities:

description.

AUTOSAR requires a formal technical approach for some steps of system development. This approach is called the "AUTOSAR Methodology". The AUTOSAR Methodology is neither a complete process description nor a business model and "roles" and "responsibilities" are not defined in this methodology. Furthermore, it does not prescribe a precise order in which activities should be carried out. The methodology is a mere work-product flow: it defines the dependencies of activities on

During system design, the software components and the hardware have to be selected, and overall system constraints have to be identified. AUTOSAR intends to ease the formal description of these initial system design decisions via the information exchange format and the use of templates. So defining the System Configuration Input means to fill out or edit the appropriate templates. AUTOSAR methodology allows for a high degree of reuse in this context. In any case, this editing is assumed to be supported by editing tools. Here is a brief description of

12 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

This document gives guidelines and conventions on using the AUTOSAR model elements in order to build AUTOSAR systems. It does not contain guidelines for the

is included in the ECU Configuration Description, which collects all information that is local to a specific ECU. The runnable software to this specific ECU can be built from

- *Generate Executable*: an executable is generated based on the configuration of the ECU described in the ECU Configuration Description. This step typically involves generating code (e.g. for the RTE and the Basic Software), compiling code (compiling generated code or compiling software-components available as source-

Nevertheless, the implementation of a software component is more or less

The general concepts of this chapter are an extract of the detailed AUTOSAR

This document provides introductory description and rationale for the part of the

This document is intended to support the delivery of standardized model elements by AUTOSAR. This document also refines the blueprint approach for standardization.

This document acts as a supplement for the formal definition provided by the AUTOSAR meta model. This document provides the introductory description and rationale for the parts of the AUTOSAR meta model relevant for all AUTOSAR

This is the output of the standardization of Application Interfaces. The output is

AUTOSAR meta-model relevant for the definition of Software Components.

code) and linking everything together into an executable.

For detailed information, following documents are available.

independent from ECU configuration.

<span id="page-11-0"></span>**3.1 Overview on available documents**

<span id="page-11-1"></span>**3.1.1 Software Component Template [\[1\]](#page-101-4)**

<span id="page-11-2"></span>**3.1.2 Standardization Template [\[2\]](#page-101-5)**

<span id="page-11-3"></span>**3.1.3 Generic Structure Template [\[4\]](#page-101-8)**

this information.

Methodology [\[10\].](#page-101-7)

templates.

See above.

<span id="page-11-4"></span>**3.1.4 AI Specification [\[6\]](#page-101-9)**

AUTOSAR meta-model.

delivered as a set of .arxml files.

<span id="page-11-6"></span>**3.1.6 AUTOSAR Methodology [\[10\]](#page-101-7)**

<span id="page-11-5"></span>**3.1.5 Modeling Guide for Application Interfaces [\[9\]](#page-101-6)**

13 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<span id="page-12-0"></span>**3.1.7 Explanation of Application Interfaces for Domain Body Comfort [\[11\]](#page-101-10)**

<span id="page-12-1"></span>**3.1.8 Explanation of Application Interfaces for Domain Powertrain [\[12\]](#page-101-11)**

<span id="page-12-2"></span>**3.1.9 Explanation of Application Interfaces for Domain Chassis [\[13\]](#page-101-12)**

<span id="page-12-3"></span>**3.1.10 Explanation of Application Interfaces for Domain Occupant and**

Application Interfaces of the domain Occupant and pedestrian safety.

Application Interfaces of the domain Body and Comfort.

Application Interfaces of the domain Powertrain.

Application Interfaces of the domain Chassis.

**Human Machine Interface [\[15\]](#page-101-14)**

**Pedestrian Safety [\[14\]](#page-101-13)**

Interface.

[10\)](#page-101-0).

The document explains design decisions and boundary conditions that lead to the

The document explains design decisions and boundary conditions that lead to the

The document explains design decisions and boundary conditions that lead to the

The document explains design decisions and boundary conditions that lead to the

<span id="page-12-4"></span>**3.1.11 Explanation of Application Interfaces for Domain Multimedia, Telematics,** 

The document explains design decisions and boundary conditions that lead to the Application Interfaces of the domain Multimedia, Telematics, Human Machine

To find these documents refer to the table at the end of this document (See Chapter

14 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

Recommendation in case of multiple usage: <ShortName>{<Keyword>}0..n"

AUTOSAR Standardization will use rules for creating ShortNames for prototypes derived from blueprints, i.e. the recommendation below is mandatory for AUTOSAR

<span id="page-13-0"></span>**4 Metamodel representation of AI Table**

Meta Model [\[7\]\)](#page-101-15) and representation within the AI Table [\[8\]\)](#page-101-3).

entities as well as their semantics are part of this model.

<span id="page-13-1"></span>**4.1 Category of Model Elements**

They are;

STANDARD BLUEPRINT EXAMPLE

<span id="page-13-2"></span>**4.1.1 STANDARD**

Units

<span id="page-13-3"></span>**4.1.2 BLUEPRINT**

before their use in the projects.

PhysicalDimensions

LifeCycleInfoSets

Elements of category STANDARD are;

for projects to create the real elements.

Elements of category BLUEPRINT are;

ApplicationDataTypes

PortPrototypeBlueprints

**Rules for naming Prototypes derived from BLUEPRINTs**

Recommendation in case of single usage: <ShortName>

 CompuMethods DataConstraints KeywordSets PortInterfaces

Collections

standardization work.

This section describes the relation between meta-model implementation (AUTOSAR

The AUTOSAR meta-model conceptually is defined as 'M2' level, which describes the entities called software components and ports. The relations between those

All Application Interface model elements are classified into three different categories.

All elements, which can be used as they are defined by just including them in the project, belong to the category STANDARD. These elements need no modifications

Blueprints are the pre-definition of model elements, which form the basis for further modeling. Blueprints are model elements from which other model elements can be derived by copying. These elements are not complete in all aspects. They act as a template

The ShortName pattern for the derived model elements may follow a

Elements that shall not be standardized, but are helpful for understanding are created as category EXAMPLE. These act as help for the users to actually create their project specific implementations. The elements of category EXAMPLE represent

ApplicationDataTypes, CompuMethods, DataConstrs and PortInterfaces categorized as examples are the derived elements from their blueprints and are not additional

This section describes the AUTOSAR meta-model (M2) diagrams and their relationship with the AI Table contents to implement the application software-

The following diagrams correspond to R4.0 of the AUTOSAR meta-model.

{anyName} pattern from the associated Blueprints

one out of many possible ways of implementation.

<span id="page-14-1"></span>**4.2 Meta model diagrams and the AI Table**

Elements of category EXAMPLE are;

 SwComponentTypes ApplicationDataTypes BlueprintMappingSets

 CompuMethods DataConstrs PortInterfaces

elements.

component.

<span id="page-14-2"></span>**4.2.1 Composition**

<span id="page-14-0"></span>**4.1.3 EXAMPLE**

<span id="page-14-3"></span>15 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 4: Composition**

16 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

The component prototypes ActrOfHdlampLvlgLe and ActrOfHdlampLvlgRi found in 050106\_ExteriorLight (cell BF2 shown in [Figure 7\)](#page-16-0) is of the type ActrOfHdlampLvlg (component type). Here the type and prototype have different ShortName and the

**Figure 6: part of sheet 'Instances'** Example: The component type ExtrLiMgr is not decomposed further into component types therefore; it is just a component type. The component prototype ExtrLiMgr found in 050106\_ExteriorLight (cell AB2 shown in [Figure 7\)](#page-16-0) is of the type ExtrLiMgr

(component type). Here the type and prototype have the same ShortName.

The purpose of an AUTOSAR CompositionSwComponentType is to allow the encapsulation of specific functionality by aggregating existing software-components. Since a CompositionSwComponentType is also a SwComponentType, it may be aggregated again in further CompositionSwComponentTypes. This recursive relation

It is important to understand that while compositions allow for (sub-) system abstraction, they are solely an architectural element for the implementation of model scalability. They simply group existing software-components and thereby take away

**Figure 5: part of sheet 'Compositions'**

In the case of Exterior light Composition found in sheet 050106\_ExteriorLight: the "ExtrLi" which is a CompositionSwComponent type, composed of different component types like ExtrLiMgr, FlashMgr, LiAdprAut, AdprCornrg,

AdprHomeCmngAndHomeLvng, HdlampLvlMgr, ActrOfHdlampLvlg etc…

complexity when viewing or designing logical system architecture.

M2::AUTOSARTemplates::SWComponentTemplate::Composition [\[1\]](#page-101-4)

is formally expressed in [Figure 4.](#page-14-3)

AUTOSAR\_ApplicationInterfaces.xls [\[8\]](#page-101-3)

AUTOSAR\_ApplicationInterfaces.xls [\[8\]](#page-101-3)

Work Sheet Name: Instances

type is instantiated twice.

Work Sheet Name: Compositions

*Meta Model Reference*:

*AI Table Reference*:

Example:

*AI Table Reference*:

17 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 7: Sheet 050106\_ExteriorLight - Decomposition Components**

<span id="page-16-0"></span>There can be arbitrary numbers of SwComponentPrototypes that refer to specific SwComponentTypes created. Note that CompositionSwComponentType also aggregates the abstract meta-class SwConnector for connection of the

When designing a system it is often the case that elements in the runtime space share the same structure. A well-known example domain is object-oriented programming, where objects instantiated from the same class all have the same structure specified by that class. The ability to specify a structure once and then use it in multiple places in the design is called

The same concept is used in the AI Table for definition of SwComponentType for the

In the example shown below, the SoftwareComponents WshrFrnt, WshrRe and WshrHdlamp

SwComponentPrototypes belonging to each other.

components which exists multiple times in a domain.

are created from the SwComponentType Wshr.

**4.2.1.1 Multiple Instantiation**

as multiple instantiation.

18 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 8: Sheet 050108\_WiperWasher – Example of Multiple Instantiation** All the SwComponentPrototypes instantiated from the SwComponentType will have the same properties of the SwComponentType, in other words for example if SwComponentType is defined with 2 Provider PortPrototypes and 3 Receiver PortPrototypes then all the instances of the SwComponentType will have same

If two SwComponentTypes are connected to each other and both the SwComponentTypes are multiply instantiated then it is possible that the connections between these SwComponentTypes are ambiguous. However due to limitations in the AI Table macros it is currently not feasible to cover all possible model scenarios.

number of Provider and Receiver PortPrototypes.

19 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 9: Composition – Aggregations**

Note that being a SwComponentType, a CompositionSwComponentType also exposes PortPrototypes to the outside world. However, the PortPrototypes are only delegated and do not play the same role as PortPrototypes attached to AtomicSwComponentTypes (AtomicSwComponentTypes encapsulate the implementation of their functionality and behavior and merely expose well defined connection points, called PortPrototypes, to the outside world.). For more details, refer to

M2::AUTOSARTemplates::SWComponentTemplate:: Components [\[1\]](#page-101-4)

CompositionSwComponentTypes contain two types of SwConnectors.

*Meta Model Reference*:

*AI Table Reference*:

AUTOSAR\_ApplicationInterfaces.xls [\[8\]](#page-101-3) Work Sheet Name: 050XXXXX Sheets

the SW Component Template [\[1\]](#page-101-4)

1. AssemblySwConnectors to interconnect PortPrototypes of SwComponentPrototypes that are part of the CompositionSwComponentType

2. DelegationSwConnectors to connect from "inner" PortPrototypes to delegated

In the case that the outer PortPrototype is referenced by multiple DelegationSwConnectors, the semantic is the multiplication of the

AssemblySwConnectors referencing the outer PortPrototypes.

"outer" PortPrototypes.

20 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 10: Composition - Connectors**

Example: In the case of Exterior light decomposition, "ExtrLi" software component prototype is the composite type which provides an "outer" PPortPrototype "TrlrSts", which is delegated from "inner" PPortPrototype of software component prototype "ExtrLiAdprTrlr". The same PPortPrototype is connected to RPortPrototype of "ExtrLiAdprReLe" and "ExtrLiAdprReRi" through an assembly connector prototype.

21 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 11 : Exterior Light Decomposition example**

Blueprint mapping acts as reference between the blueprint and the derived element. Blueprint mapping identifies the relationship between the blueprinted element and the

Aggregation of these BlueprintMappings is a BlueprintMappingSet. The Figure below

**BlueprintMapping:: BlueprintMappingSet**

*ARElement*

actual blueprint. It also validates the derived element against the blueprint.

*Identifiable*

{redefines atpBlueprint}

**BlueprintMapping**

**Figure 12: BlueprintMapping & BlueprintMappingSet**

PortPrototypes also referred as Ports in some places are the well-defined connection points for communication between different software-components. A PortPrototype is either required type or provided type. A require-port (in technical terms: RPortPrototype)

*AbstractBlueprintStructure::AtpBlueprintMapping*

+blueprintMap 0..\*

*Identifiable*

{redefines atpBlueprintedElement}

*AbstractBlueprintStructure:: AtpBlueprintable*

«atpAbstract»

+/atpBlueprintedElement 1

+derivedObject 1

*AbstractBlueprintStructure:: AtpBlueprint*

«atpAbstract,atpUriDef» +/atpBlueprint 1

+blueprint 1

<span id="page-20-2"></span><span id="page-20-1"></span>**4.2.3 PortPrototypes**

<span id="page-20-0"></span>**4.2.2 Blueprint Mapping & BlueprintMappingSet**

shows the BlueprintMapping and BlueprintMappingSet.

22 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 13: PortPrototypes**

PortPrototypeBlueprint is an ARElement and acts as a blueprint for the creation of PortPrototypes. A user can pick a specific PortPrototypeBlueprint and create PortPrototype

PortPrototypeBlueprint is not related to the SwComponentType. The PortPrototypeBlueprints are not explicitly represented in the AI Table, they can be

PortPrototypeBlueprints can be seen as a library, from which the user can choose a PortPrototyepBlueprint as a template to create PortProtoype. Consequently, the PortPrototypeBlueprints are just a collection of PortPrototypes without any architectural relation. As soon as a PortPrototypeBlueprint is attached to a

requires certain services or data, while a provider-port (or PPortPrototype) on the other

Two SwComponentPrototypes are eventually connected by hooking up a PPortPrototype of one SwComponentPrototype to a compatible RPortPrototype of the other

hand provides those services or data.

**4.2.3.1 PortPrototypeBlueprints**

found as a separate package in the XML.

SwComponentPrototpye, it becomes a PortPrototype.

out of it.

SwComponentPrototype.

23 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 14: PortPrototypeBlueprints**

The process of creating a PortPrototype from the available PortPrototypeBlueprints is called BlueprintMapping. BlueprintMapping is demonstrated in [Figure 12.](#page-20-2) The mapping between PortPrototypes and PortPrototypeBlueprints can be found in the BlueprintMappingSet "PortPrototypeBlueprintMappings" within the package

Here are few rule and recommendatios how float data can be used for Port

Only single precision calculations shall be done (f64 is not recommended)

Always use 1:1 Scaling: e.g. Internal representation = 10.1, use Physical

In case target ECU is known: Do not use float if the RAM/Stack resources are

Float should not be used whenever integer precision is sufficient (e.g.

While using float in Flat Instance Descriptors (SW Signals) , few

 Float should always be used together with SI Unit as physical representation. Float is strictly recommended if for one and the same signal either large range and low precision or small range and high precision is required. Examples:

**4.2.3.3 Rules and Recommendations for the usage of Float data** 

a. Float is strictly recommended for Pressure ([Pa])

b. Float is strictly recommended for Injection Quantity ([kg])

The compatibility rules of AUTOSAR meta model have to be fulfilled

Any physical display representation can be used.

**4.2.3.2 BlueprintMapping of PortPrototypeBlueprints**

"BlueprintMappingSets\_Example".

Value 10.1Pa

Temperature ([K]))

Rules/Recommendations are

more critical than CPU load

Prototypes

24 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 15: Interfaces Overview**

BlueprintMapping is the process of creating PortInterfaces from the PortInterfaceBlueprints. This is demonstrated in [Figure 12.](#page-20-2) The mappings between PortInterfaces and PortInterfaceBlueprints can be found in the BlueprintMappingSet " PortInterfaceBlueprintMappings" within the package

M2::AUTOSARTemplates::SWComponentTemplate::PortInterface [\[1\]](#page-101-4)

The PortInterface defines the kind of information transported between two

PortInterfaces are used to support a design-by-contract workflow, i.e. they provide a means to formally verify structural and dynamic compatibility between softwarecomponents. In other words, PortInterfaces represent a pivotal point in the

<span id="page-23-0"></span>**4.2.4 PortInterfaces**

AUTOSAR concept.

*Meta Model Reference*:

"BlueprintMappingSets\_Example".

PortPrototypes.

25 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 16: SenderReceiverInterface**

A SenderReceiverInterface declares a number of data elements (VariableDataPrototype) to be sent and received. A SenderReceiverInterface focuses on the description of information items represented by VariableDataPrototypes. A VariableDataPrototype aggregated in the role of dataElement represents an atomic piece of information transmitted among PortPrototypes typed by a

**4.2.4.1 Sender Receiver Communication**

of information is sent and received.

SenderReceiverInterface.

AUTOSAR\_ApplicationInterfaces.xls [\[8\]](#page-101-3)

Work Sheet Name: 06\_Interface\_DataElements

*AI Table Reference*:

SenderReceiverInterfaces allow for the specification of the typically asynchronous communication pattern where a sender provides data that is required by one or more receivers. While the actual communication takes place via the respective PortPrototypes, a SenderReceiverInterface allows for formally describing what kind

<span id="page-25-0"></span>26 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 18: ClientServerInterface**

**Figure 17: Sheet 06\_Interface\_DataElements – Example of SenderReceiver Interface** Example: "TrlrSts1" is a SenderReceiver interface that has one data element "TrlrSts"

The underlying semantics of a client/server communication is that a client may initiate the execution of an operation by a server that supports the operation. The server executes the operation and immediately provides the client with the result (synchronous operation call) or else the client checks for the completion of the

of Type "Boolean".

**4.2.4.2 ClientServer Communication**

operation by itself (asynchronous operation call).

27 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**It is possible to describe data provided by a software component from the application as well as implementation point of view. The common concept behind this is expressed by the abstract meta-class AutosarDataType, from which an ApplicationDataType and an ImplementationDataType are derived.**

ClientServerInterface, therefore to some extent is a counterpart to the SenderReceiverInterface. Instead of defining pieces of information to be transferred among software-components, a ClientServerInterface defines a collection of

As depicted in [Figure 18,](#page-25-0) a ClientServerInterface is composed of ClientServerOperations, i.e. a ClientServerOperation cannot be reused in the context of a different ClientServerInterface. A ClientServerOperation consists of 0 to many

**Figure 19: Sheet 06\_InterfaceClientServer – Example of ClientServer Interface, showing operation**

**Figure 20: Sheet 06\_InterfaceClientServer – Example of ClientServer Interface, showing arguments**

Example: In the above screen shots, a client/server interface "TrsmRatGear1" is defined to return the gear ratio for a given gear, the client requests the operation 'GetTrsmRatGear' with input argument 'Gear'. The function call returns the output

ClientServerOperations.

argument 'Rat'.

<span id="page-26-0"></span>**4.2.5 DataTypes**

ArgumentDataPrototypes. The latter may be passed to the operation

Returned from the operation.

Work Sheet Name: 06\_Interface\_ClientServer

passed to and returned from the operation

*AI Table Reference*: AUTOSAR\_ApplicationInterfaces.xls [\[8\]](#page-101-3)

28 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 21: DataTypes Overview**

**An ApplicationDataType can be composed (in form of a record or an array) of elements, which themselves are typed by another ApplicationDataType. This is expressed by the meta-class ApplicationCompositeElementDataPrototype, which is shown in** [Figure 21](#page-27-0) for completeness. An ImplementationDataType can be composed too, but

The abstract meta-class ApplicationDataType is further derived into an ApplicationPrimitiveDataType and an ApplicationCompositeDataType. Like any AutosarDataType, the primitive and composite types on application level are characterized by its category and its SwDataDefProps. For a given category, only a

in this case, no type/prototype concept has been applied.

limited set of attributes of the SwDataDefProps make sense.

**4.2.5.1 ApplicationDataTypes**

[Figure 21](#page-27-0) shows a summary of the basic meta-classes used for the definition of

<span id="page-27-0"></span>AutosarDataTypes.

29 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 23: Data Types Primitive**

**Figure 22: Application Data Type**

This chapter defines the primitive application data types that may be used for the

data prototypes of PortInterfaces or composite application data types.

**4.2.5.1.1 Application Primitive Data Types**

30 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

*Meta Model Reference*:

Table.

M2::AUTOSARTemplates::SWComponentTemplate::DataType::DataTypes [\[1\]](#page-101-4)

**Figure 24: Sheet 07\_DataTypes\_ContinuousValue – Example of a Continuous Value DataType** Example: In the above screen shot, a ContinuousValue DataType Perc8 is defined. The resolution, physical lower and upper limits as well as the offset and unit of this

**Figure 25: Sheet 08\_DataTypes\_Enumeration – Example of Enumeration DataType** Example: In the above screen shot, an Enumeration DataType TrsmTyp1 is defined. All permissible values of the Enumeration DataType are also included in the AI

The meta-classes ApplicationArrayDataType and ApplicationRecordDataType provide the means to define composite DataTypes. Such a composite DataType is required, if the application software wants to have access to the individual elements of the composite as well as to do operations with the whole composite, e.g. wants to

communicate the complete record or array in a single transaction.

*AI Table Reference*: AUTOSAR\_ApplicationInterfaces.xls [\[8\]](#page-101-3) Work Sheet Name: 07\_DataTypes\_ContinuousValue

*AI Table Reference*: AUTOSAR\_ApplicationInterfaces.xls [\[8\]](#page-101-3)

DataType are also shown in the screen shot.

**4.2.5.1.2 Application Composite Data Types**

Work Sheet Name: 08\_DataTypes\_Enumeration

31 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 26: Data Types Composite**

It is possible to use a combination of ApplicationArrayDataType and ApplicationRecordDataType, so that an ApplicationArrayDataType could be defined as ApplicationRecordElement of an ApplicationRecordDataType and in the same manner, an ApplicationRecordDataType could be used as the base type of an ApplicationArrayDataType. The creation of nested ApplicationComposite DataTypes

An ApplicationArrayDataType may contain maxNumberOfElements of ApplicationArrayElements. Each of these ApplicationArrayElements must have the same type. When referring to an element of an array within the software-component

descriptions, the element index runs from 0 to (maxNumberOfElements-1).

*AI Table Reference*: AUTOSAR\_ApplicationInterfaces.xls [\[8\]](#page-101-3)

is also possible.

**4.2.5.1.3 ApplicationArrayDataType**

Work Sheet Name: 09\_DataTypes\_Array

32 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 28: Sheet 11\_DataTypes\_Record – Example of Record DataType** Example: The "IndcrTurnSeq1" is a record type variable to represent the turn indicator sequence. The record DataType 'IndcrTurnSeq1' contains 5 elements', each element represented in a unique row defined with a corresponding DataType.

**Figure 27: Sheet 09\_DataTypes\_Array – Examples of Array DataType** Example: The standard variables of DataType array used in application component development are listed here for reference. Array DataType "TirePPerWhl1" contains

A declaration of ApplicationRecordDataType describes a nonempty set of objects, each of which has a unique identifier with respect to the ApplicationRecordDataType and each has its own ApplicationDataType. The ShortName of each ApplicationRecordElement within the scope of an ApplicationRecordDataType must

5 elements, each of DataType 'P1'.

**4.2.5.1.4 ApplicationRecordDataType**

Work Sheet Name: 11\_DataTypes\_Record

*AI Table Reference*: AUTOSAR\_ApplicationInterfaces.xls [\[8\]](#page-101-3)

be unique.

33 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 30: Sheet 13\_Units – Example of Unit**

An important part of the semantics associated with a DataType is its physical dimension. Units are used to augment the value with additional information like m/s or liter. This is necessary for a correct interpretation of the physical value for input and output processes. The unit involves information about its physical dimensions.

**Figure 29: Units** The unit references one physical dimension. If the physical dimensions of two units

M2::AUTOSARTemplates::SWComponentTemplate::DataType::Units [\[1\]](#page-101-4)

are identical, a conversion between them is possible.

*AI Table Reference*: AUTOSAR\_ApplicationInterfaces.xls [\[8\]](#page-101-3)

<span id="page-32-0"></span>**4.2.6 Physical Units**

*Meta Model Reference*:

Work Sheet Name: 13\_Units

34 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

An important part of defining short names for component types, ports, PortInterfaces or data elements is to make use of the predefined keywords in AUTOSAR and their abbreviations. The advantage is, that this results in relatively short names with

established meaning. The Keywords are aggregated under the category

Example: The unit represented as 'DegCgrd', belonging to the physical dimension of

This meta-class represents the ability to express the relationship between a physical

Note that this is still independent of the technical implementation in data types. It only

specifies the formula how the internal value corresponds to its physical pendant.

CompuMethods in general shall be reuseable and not fixed to a specific data type. CompuMethods can be referenced by any kind of datatype which need such described computational features; the reuse is strongly recommended and mandatory for float datatypes definition. Application Interface Tooling (AIT) tool support such cross referencing of parameters. For more information, Refer SW-C

The following examples illustrates how a linear conversion is specified using CompuMethod.

'thermodynamic temperature'.

<span id="page-33-0"></span>**4.2.7 Computation Methods**

and System Modeling Guide [\[9\].](#page-101-6)

<COMPU-METHOD>

</COMPU-METHOD>

KeywordSets\_Blueprint.

value and the mathematical representation.

**4.2.7.1 Example of Linear Conversion**

<CATEGORY>LINEAR</CATEGORY>

<COMPU-NUMERATOR> <V>30</V> <V>2</V> </COMPU-NUMERATOR> <COMPU-DENOMINATOR> <V>1</V> </COMPU-DENOMINATOR> </COMPU-RATIONAL-COEFFS>

</COMPU-SCALE> </COMPU-SCALES> </COMPU-INTERNAL-TO-PHYS>

<span id="page-33-1"></span>**4.2.8 Keyword and KeywordSet**

<COMPU-INTERNAL-TO-PHYS> <COMPU-SCALES> <COMPU-SCALE>

<SHORT-NAME>LinearExample</SHORT-NAME>

<UNIT-REF DEST="UNIT">kmh</UNIT-REF>

<COMPU-RATIONAL-COEFFS>

35 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<CLASSIFICATION>Condition-Qualifier</CLASSIFICATION>

 <DESC><L-2 L="EN">this characteristic is used to express a general status of preparation, e.g. processing of certain tasks before an activation of a certain

<LONG-NAME><L-4 L="EN">AUTOSAR Keywords and

**Figure 31: Class diagram for Keyword and KeywordSet**

**Figure 32: Sheet 04\_Keywords**

*ShortName*: represent the unique name of the keyword, it's **not** involved in

*abbrName:* specifies the abbreviated name of the keyword and **it's used to** 

 *classification:* describe the semantic field of the keyword (Mean-Environment-Device, Action-PhysicalType, Condition-Qualifier, Index,

If not differently specified in the rest of the document the term *keyword* will refer to the *longName* of the keyword, while the abbreviated name could be referred as

<SHORT-NAME>KeywordSets\_Blueprint</SHORT-NAME>

<SHORT-NAME>KeywordList</SHORT-NAME>

From Figure above, each keyword is described by the following attributes:

*longName*: represent the long form of the keyword (Preparation)

name construction (Prepn in above e.g)

**build ShortNames**

The resulting xml outputs is as under:

 <AR-PACKAGES> <AR-PACKAGE>

<SHORT-NAME>AISpecification</SHORT-NAME>

<KEYWORD-SET>

<KEYWORDS>

 <ABBR-NAME>Prepn</ABBR-NAME> <CLASSIFICATIONS>

component or functionality</L-2></DESC>

Preposition)

*desc*: represent the definition of the keyword

"abbrName attribute" or "keyword abbreviation" as well.

<CATEGORY>BLUEPRINT</CATEGORY>

<ELEMENTS>

Keywords Abbreviations</L-4></LONG-NAME>

 <KEYWORD> <SHORT-NAME>Prepn</SHORT-NAME> <LONG-NAME><L-4 L="EN">Preparation</L-4></LONG-NAME>

36 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

</CLASSIFICATIONS>

a defined sequence. These are described further in [9]

In order to build readable and understandable names, keywords shall be arranged according to semantic rules. Such rules define **Semantic Fields** that must be used in

</KEYWORD>

……

37 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 33: Illustrative representation of Backward Compatibility**

<span id="page-36-0"></span>**5 Backward Compatibility**

In course of the AUTOSAR standard development, it was recognised with newer releases that the standard was not compatible with its predecessor version. This in turn resulted in severe integration issues especially for configurations that intended to

Therefore, AUTOSAR introduced the Backward Compatibility requirement for new concepts to ensure smooth and error free operation of software with mixed versions

Three use-cases induce three kinds of compatibility statements that will be provided by AUTOSAR- the respective document owners provide list of changes with analysis

For the Application wise backward compatibility, it considers that set of modules of an AUTOSAR release that has an effect on the interaction of application software

Horizontal "application-compatibility" (only standardized Application Interfaces are

New scenario: The Applications shall be updated with respect to the standardized

 Question: Do the new standardized Application interfaces work with the older (unchanged) standardized Application interfaces without adaptations?

Old scenario: Application development based on standardized Application

Hence, the use case definition for Application Interfaces is derived to be:

use certain modules from the updated version of the specification.

of impact on the three kinds of Backward Compatibility.

Specification-wise backwards compatibility

Interfaces defined in e.g. release R4.0.3

Application Interfaces of e.g. release R4.1.1

<span id="page-36-2"></span>**5.2 Backward Compatibility Definition**

**<sup>Q</sup>***i+1* **<sup>Q</sup>***<sup>i</sup>*

Bus backwards compatibility

Application backwards compatibility

<span id="page-36-1"></span>**5.1 Introduction**

of implementations.

components.

regarded)

 A product Q*i+1* is said to be compatible to product Q*i* if Q*i+1* is able to take the place of Q*i* that again is interacting with other products (which were left

A product Q*i+1* is said to be backwards compatible to product Q*i* if Q*i+1* is

A blueprint Q*i+1* is said to be compatible to blueprint Q*i* if blueprint Q*i+1* is

able to take the place of blueprint Q*i* that again is referenced by ports (which

 Application Interface Q*i+1* is said to be compatible to application interface Q*i* if application interface Q*i+1* is able to take the place of application interface Q*i* that again is referenced by a system (which were left untouched) and which

\* InterfaceBlueprint of Portblueprint complies to interface of port

 \* has the same number of dataElementPrototypes \* names of dataElementPrototypes are the same

enable exchange of SWC with new standardized Application Interfaces.

SWC*n-1*

**BWC** wrt std app if

\* Datatypes of the dataElementProtopes are compatible

The Backward Compatibility requirement is a necessary precondition in order to

In an ECU developed based upon e.g. release R4.0.3 - the standardized Applications Interfaces shall be updated to the new standardized Application Interfaces of e.g.

38 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 34: Example representation of BWC w.r.t. Application Interfaces**

SWC*<sup>i</sup>* := SWC<sup>i</sup> using std app interfaces of R4.0.3 SWC*<sup>i</sup>* := SWC<sup>i</sup> using std app interfaces of R4.0.4

CDD

Microcontroller

Microcontroller Abstraction Layer

ECU Abstraction Layer

Runtime Environment

SWC<sup>1</sup> SWC<sup>2</sup> SWC*<sup>n</sup>*

SWC<sup>3</sup>

SWC*n-1*

Services Layer

CDD

According to AUTOSAR;

were left untouched).

**Example**:

**Explanations**

release R4.1.1

PortCompliance is:

\* …

InterfaceCompliance is:

\* …

Microcontroller

Microcontroller Abstraction Layer

ECU Abstraction Layer

Runtime Environment

SWC<sup>1</sup> SWC<sup>2</sup> SWC*<sup>n</sup>*

SWC<sup>3</sup>

Services Layer

untouched) designed for product Q*i*.

\* ShortNames are equal

compatible to Q*i* and Q*i+1* is a successor of Q*i*.

Therefore the definition in the context of Application Interfaces is:

was designed according to application interface Q*i*.

The standardized Application Interfaces are updated to latest releases;

successor

Release N+1 Release N

Backward Compatibiltiy regarding **Port Blueprints**

**Comp Y Comp Y**

**PBP A**

Comp Y is untouched

Component Y is untouched

A A A

maps to maps to maps to

everything else stays the same

**Comp X**

The SWC is recompiled

Configurations are semantically equivalent

39 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

o Number of data elements, name of data elements, type of data

o Operation name, number of arguments, argument names, argument

**Figure 35: BWC with reference to Blueprints**

Elements affecting Backward Compatibility; if these elements are changed, backward

(Refer [SW-C and System Modeling Guide \[9\],](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/RS_SWCModeling_267/AUTOSAR_RS_SWCModeling.pdf) Future extensions (ch. 5.4))

**PBP A**

o Number of elements, elements name, elements type

o Enumeration value, enumeration value name

o Resolution, physical limits, offset, unit

o Number of elements, type of elements

data types, argument in/out property

**Preconditions**:

compatibility is affected

Short name

Enumeration data type

Continuous data type

Array data type

Record data type

Sender-receiver interface

elements Client-server interface

40 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<span id="page-39-0"></span>**5.3 Summary**

For any change in a **port blueprint** and it's referenced elements

the meaning of original element is not modified)

to the following elements:

 Description LongName Introduction

elements shall be created.

For AI, R4.0.3 is the basis for BWC.

(PortInterfaces, application data types and units) a new version of all affected elements shall be created. Exception: changes to descriptive elements (unless

 New elements use same defined sequence numbering as currently used for interfaces (see [SW-C and System Modeling Guide \[9\],](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/RS_SWCModeling_267/AUTOSAR_RS_SWCModeling.pdf) chapter 5.4).

\*Note: In case a descriptive element of a blueprint changes in a way that it's meaning with regard to the original blueprint is also changed, a new version of all affected

Descriptive elements doesn't obligatory\* lead to a new version. This is applied

41 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

field

Life Cycle State Extension for Life Cycle concept:

- Life Cycle State valid in case of an empty field - Life Cycle State obsolete in case of "obsolete" in the

In order to support evolution and backward compatibility of the standardized model elements like port prototype blueprints, PortInterfaces, keyword abbreviations and other STANDARD or BLUEPRINT elements, AUTOSAR needed to support life

The course of development/evolutionary stages of a model element during its

A life cycle consists of a set of life cycle states. A life cycle state can be

Version: refers to the information traced within the journey of its development to bring

Life Cycle traces the journey of an element from its point of mainstream introduction

Life Cycle states is further described in Ch 11 of the [GenericStructureTemplate \[4\].](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TPS_GenericStructureTemplate_202/AUTOSAR_TPS_GenericStructureTemplate.pdf)

In order to support the introduction of Life Cycle states in the AI Table, new columns

**Figure 36: Representation of Life Cycle States in AI Table** The description of the columns is indicated below. Currently there are two Life Cycle

Obsolete (with a reasoning for its obsolescence and an alternative provided)

Valid (default state which is left *blank* in column "Life Cycle State")

such a case, the entries are separated by a *comma* (,).

**Worksheets Column Desc. Explanation**

It is also possible there are two entries available for the attribute "Use Instead". In

have been added to the affected sheets as depicted in the Figure below.

A typical life cycle is {valid, obsolete} and means that a valid element is up to date when first introduced but is substituted later by a new one and therefore gets the life

attached to an element in parallel to its version information.

An element's "Life Cycle state" is different from its "Version" in that:

to existence (example: proposal, in work, released...) where as

<span id="page-40-0"></span>**6 Life Cycle States**

**Definition of "Life Cycle" [\[17\]](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TR_Glossary_055/AUTOSAR_TR_Glossary.doc)**

<span id="page-40-1"></span>**6.1 Introduction**

life time.

cycle state "obsolete".

until its obsolescence.

states defined for AI usage:

04\*,05\*,06\*,07\*,08\*, 09\*,11\*,13\*,15\*

<span id="page-40-2"></span>**6.2 Representation in AI Table**

cycles states.

AUTOSAR CP R19-11

Default State=Valid (Blank)

Use Instead - reference to the model element short name that will replace the obsolete model element

Comment - comment field, e.g. reason not to use the model element

Expiry Date - AUTOSAR revision for expiry date in the form of R4.1.1,

separated by a comma (,)

any more

Please note, that the respective changes to the layout of the AI Table are not

reflected in the other figures throughout this document.

<span id="page-41-0"></span>**6.3 Representation in meta model and arxml**

- in case of two entries in this column, these are

i.e. the version, when this element became obsolete

42 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 37: Definition of Life Cycle – meta model representation**

The Life Cycle information of elements is available in the xml files generated under

04\*,05\*,06\*,07\*,08\*, 09\*,11\*,13\*,15\*

04\*,05\*,06\*,07\*,08\*, 09\*,11\*,13\*,15\*

04\*,05\*,06\*,07\*,08\*, 09\*,11\*,13\*,15\*

 AUTOSAR\_MOD\_GeneralDefinition\_LifeCycle.arxml: Definition of a life cycle state that is applicable globally in the AUTOSAR project and also used in the Basic SW area

 AUTOSAR\_MOD\_AISpecification\_<*Element*>\_LifeCycle\_Standard.arxml:Application of a life cycle – refers to elements defined within the Application Interfaces and their

For instance, from the above table, it is seen that the Port **AbsFlgActv** is set to Obsolete and

BASE="PortPrototypeBlueprints\_Blueprint">**AbsFlgActv**</LC-OBJECT-REF>

<AR-RELEASE-VERSION>4.1.1</AR-RELEASE-VERSION>

should use short name of providers.</L-1></P>

BASE="PortPrototypeBlueprints\_Blueprint">**AbsCtrlIntvg**</USE-

<USE-INSTEAD-REF DEST="PORT-PROTOTYPE-BLUEPRINT"

The AUTOSAR\_MOD\_AISpecification\_<*Element*>\_LifeCycle\_Standard.arxml contains only

corresponding element to be used instead, i.e. the substitute of the obsolete element. The expiry version defines the begin of the period of the element being obsolete, i.e. the first AUTOSAR release where this element was set from valid to obsolete, in this case "R.4.1.1".

those elements that are marked as Obsolete (since default value is Valid) and the

<P><L-1 L="EN">Port short names consolidation: receivers

AUTOSAR\_MOD\_AISpecification\_PortPrototypeBlueprint\_LifeCycle\_Standard.arxml as

<LC-OBJECT-REF DEST="PORT-PROTOTYPE-BLUEPRINT"

referenced from inside AUTOSAR\_MOD\_GeneralDefinitions.zip folder.

referred to Use Instead **AbsCtrlIntvg.**

shown below.

<LIFE-CYCLE-INFO>

</LIFE-CYCLE-INFO>

The same is reflected in the arxml extract in file

<PERIOD-BEGIN>

</PERIOD-BEGIN>

<REMARK>

</REMARK> <USE-INSTEAD-REFS>

INSTEAD-REF> </USE-INSTEAD-REFS>

(LifeCycleStateDefinitionGroup). This file is not part of the AI deliverables and is only

associated LifeCycleState (LifeCycleInfoSet). There is one file per model element and is part of the AI deliverables inside the AUTOSAR\_MOD\_AISpecification.zip folder.

43 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

44 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 38: Representation of Views in AI Table**

<span id="page-43-0"></span>**7 View Concept in Application Interfaces (Variant** 

A Variant Handling Concept will help to implement different architectures in the vehicle using application interfaces. With the port prototype blueprint concept the final end-to-end communication of an interface will be performed by the configuration of a system. This will also allow different configurations of physical vehicles such as compact car, premium car, to truck applications to be included in the standardization

As AUTOSAR only standardizes blueprints, there is no necessity to implement variant handling in the AI specification. It is easily possible to add new blueprint elements for every variant needed. To differentiate between different variants, different views are introduced. A view allows filtering for blueprint elements for a specific variant or use case. For example, if a view for "trucks" is introduced, it would be possible to filter for the "truck" view, i.e. to filter for all blueprint elements that are

<span id="page-43-2"></span>**7.2 Implementation in Application Interfaces and Meta Model** 

this is, that in a company environment, additional elements may be added.

The views defined by 10.x are in a package of Category BLUEPRINT. The reason for

For the first introduction of views, only views for each domain are introduced, i.e. the views "Body" (Body), "Powertrain" (Pt), "Chassis" (Chassis), "Occupant and Pedestrian Safety" (OccptPedSfty) and "Multimedia, Telematics and HMI" (MmedTelmHmi). More views might be added for future releases. Currently, these views can be specified for PortPrototypeBlueprints and ApplicationDataTypes in the AI Table. The elements belonging to a specific view are marked with the terms in brackets, e.g. as "Pt", "Body" or "Chassis" under the "Views" column in the AI Table sheets as shown below. Upon setting the filter, the respective collection of elements

**Handling)**

<span id="page-43-1"></span>**7.1 Introduction**

of application interfaces.

**Representation** 

can be seen.

relevant for the use case "trucks".

45 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 39: Representation of Collections in Meta Model** Two collections will be specified to define the views, one with **autoCollect=REF-ALL**

REF-ALL means that this collection automatically will **include all referenced** model

REF-NONE means that this collection **does not include any referenced** model elements. That means that only the listed elements of the collection will belong to it. For the generated XML the two generated collections will define the respective

and the other one with **autoCollect=REF-NONE**.

With reference to xml extract below:

elements. These elements are **not listed** within the collection.

Additionally, it is also possible that 'multiple views' can be assigned to a single model element. For instance, in above Figure we see that a single model element (BodyPitchAgAbsltEstimd) has two views assigned to it (*Chassis* and *Pt*) respectively

Please note, that the respective changes to the layout of the AI Table are not

For some use cases it is necessary to establish a collection of elements. Such collections are orthogonal to packages. Therefore a collection resides in a package but is established by associations to the collected elements as seen in the Figure below. For the Application Interfaces however, only a subset of this methodology will be used and further details

The different views will be specified in form of collections with the category SET and

separated by a 'comma'.

can be seen in [4].

content.

the element role PART\_OF\_SUBSET

reflected in the other figures throughout this document.

46 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

The collection with autoCollect=**REF-ALL** contains a PortPrototypeBlueprint (**AbsCtrlIntvg**). That means that the referenced model elements like PortInterface,

The collection with autoCollect=**REF-NONE** contains a PortPrototypeBlueprint (**AbsCtrlIntvg**) and the referenced model elements like PortInterface,

For the specification of the views within the AI table it is sufficient to mark a PortPrototypeBlueprint on one sheet, e.g. the provider. That means it will belong to the view even if it is not marked on the receiver side. Also, it is possible to have two different views specified on different sheets. The XML generation will consider all the

ApplicationDataType, CompuMethod and Unit **also belong** to this collection.

xsi:schemaLocation="http://autosar.org/schema/r4.0 AUTOSAR\_4-1-1.xsd">

ApplicationDataType, CompuMethod and Unit **within** the collection.

specified views.

<ADMIN-DATA>

 </ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>

<?xml version="1.0" encoding="UTF-8"?>

<LANGUAGE>EN</LANGUAGE>

<USED-LANGUAGES>

</USED-LANGUAGES>

<LONG-NAME>

 </LONG-NAME> <AR-PACKAGES> <AR-PACKAGE>

<AUTOSAR xmlns="http://autosar.org/schema/r4.0"

<SHORT-NAME>AUTOSAR</SHORT-NAME>

<L-4 L="EN">AUTOSAR</L-4>

 <AR-PACKAGES> <AR-PACKAGE>

xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"

<L-10 L="EN" xml:space="default">English</L-10>

<SHORT-NAME>AISpecification</SHORT-NAME>

<CATEGORY>BLUEPRINT</CATEGORY>

<ELEMENTS>

T-REF>

……

<CATEGORY>SET</CATEGORY>

INTERFACE" BASE="PortInterfaces">AbsCtrlIntvg1</ELEMENT-REF>

<SHORT-NAME>Collections\_Blueprint</SHORT-NAME>

<REFERENCE-BASES>

<ELEMENT-REFS>

<SHORT-NAME>**ChassisRefAll**</SHORT-NAME>

<AUTO-COLLECT>**REF-NONE**</AUTO-COLLECT>

<CATEGORY>SET</CATEGORY>

<ELEMENT-REF DEST="PORT-PROTOTYPE-BLUEPRINT"

 <AUTO-COLLECT>**REF-ALL**</AUTO-COLLECT> <ELEMENT-ROLE>PART\_OF\_SUBSET</ELEMENT-ROLE>

BASE="PortPrototypeBlueprints">**AbsCtrlIntvg**</ELEMEN

<COLLECTION>

</COLLECTION>

<COLLECTION> <SHORT-NAME>Chassis</SHORT-NAME>

<ELEMENT-ROLE>PART\_OF\_SUBSET</ELEMENT-ROLE>

<ELEMENT-REF DEST="SENDER-RECEIVER-

 <ELEMENT-REF DEST="PORT-PROTOTYPE-BLUEPRINT" BASE="PortPrototypeBlueprints">**AbsCtrlIntvg**</ELEMENT-REF>

<ELEMENT-REFS>

47 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

 <ELEMENT-REF DEST="APPLICATION-PRIMITIVE-DATA-TYPE" BASE="ApplicationDataTypes">CtrlSts1</ELEMENT-REF> <ELEMENT-REF DEST="COMPU-METHOD"

<ELEMENT-REF DEST="UNIT"

DIMENSION" BASE="PhysicalDimensions">NoDimension</ELEMENT-REF>

……

<ELEMENT-REF DEST="PHYSICAL-

<ELEMENT-REF DEST="DATA-CONSTR"

</COLLECTION>

BASE="CompuMethods">CtrlSts1</ELEMENT-REF>

BASE="DataConstrs">CtrlSts1</ELEMENT-REF>

 </ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>

BASE="Units">NoUnit</ELEMENT-REF>

</AUTOSAR>

48 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<span id="page-47-0"></span>**8 Structure of Application Interfaces (AI) Table**

A brief overview of the sheets can be found in 02\_General\_Purposes of the AI Table. The following section gives a detailed explanation of the structure with graphical representations. The essential sheets of the AI Table are listed below; a complete list

These are the sheets relevant for modifying contents of the AI Table for standardized application interfaces without taking into account administrative sheets. Administrative sheets contain the results of consistency checks and they are filled in automatically by the macros. The sheets might have to be checked by the user after

05… compositions, components Definition of compositions and components

07\_DataTypes\_ContinuousValue Definition of DataTypes for continuous values 08\_DataTypes\_Enumeration Definition of DataTypes for enumerations

In the following sections, all the main categories of the sheets are explained in detail.

Note: All the figures and screenshots shown in the following sections are only

The "04\_Keywords" work sheet of the AI Table contains the Keywords and abbreviations for them. The columns "Short Name","Long Name", "Abbr Name" and "Description" are used to define Keywords (e.g. Accept), keywords abbreviation (e.g. Acpt) which are commonly agreed in AUTOSAR. These defined keyword abbreviations are used to define short names of standardized Meta model elements (e.g. Port, PortInterface) in the AI Table. The Keywords sheet is shown in [Figure 40.](#page-48-1)

09\_DataTypes\_Array Definition of DataTypes for arrays 11\_DataTypes\_Record Definition of DataTypes for records

15\_Redirected\_Ports Definition of redirected ports

examples and they may not match exactly to the AI Table content.

along with its ports

ClientServerInterface

Definition of sender/receiver interface

The AI Table is referenced as [\[8\].](#page-101-3)

<span id="page-47-1"></span>**8.1 Main sheets of the AI Table**

can be referenced in sub-section [8.2.](#page-63-0)

consistency check macros are executed.

06\_Interface\_DataElements 06\_Interface\_ClientServer

<span id="page-47-2"></span>**8.1.1 Sheet 04\_Keywords**

Sheet number Content

04\_Keywords Definition of keywords

13\_Units Definition of units

49 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

The quality of data visible within the AI Table is always with a quality indicator based on a combination taken from step numbers and milestones like SxMSy (where x could be 0, 1, 2, 3 … and y could be 1, 2, 3, 4). Milestones field needs to be changed manually always after a review or after any modification to the model elements. Milestone of the PortInterface cannot be higher than the milestone of the DataType. Similarly, the milestone of the port cannot be higher than the milestone of the

<span id="page-48-1"></span>**Figure 40: Sheet 04\_Keywords – Example of Keywords** In certain cases it is observed that the Keywords could have multiple meanings depending on the context of usage. For instance the cases where the Abbr Name of the Keyword is the same, eg "At" may be used as a "Preposition" or also as "Automatic Transmission" as seen in Figure below. Such keyword entries are repeated wherein two separate entries are made with **same Abbr Name** and corresponding short names and classification is updated based on usage. The Description and Classification of the Keyword differentiates its usage and meaning.

**Figure 41: Sheet 04\_Keywords – Multiple meaning of Keywords**

The TopLevel worksheet contains inter-domain PortPrototypes and PortInterface connection matrix. PortInterface short name, port short name, port long name, port description of each of the entries are present in columns with headings "PortInterface ShortName" "ShortName of Port", "Long name of Port" and "Description of port" respectively. After these columns administrative columns (Initiator WP and

consistency check understanding refer sheet 102\_User\_Documentation in AI Table). After the administrative columns, communication related information is provided in 'transmissionAcknowledgement Timeout' and 'canInvalidate' columns. 'TransmissionAcknowledgement Timeout' column specifies the number of seconds before an error is reported or in case of allowed redundancy, the value is sent again. 'canInvalidate' column provides the status whether the component can actively invalidate data. The information 'TransmissionAcknowledgement Timeout' and

'canInvalidate' are not created in the generated XML file.

) and consistency check results matrix columns are present (For

<span id="page-48-0"></span>**8.1.2 Sheet 05\_TopLevel**

Milestone <sup>1</sup>

 1

PortInterface.

50 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

After the grey marked 'consistency check' columns, yellow marked 'TopLvl' column is present. This yellow marked column has no functional meaning in this sheet. Each domain is represented in the following columns. The short name of composite composition type (e.g. Body) and short name of composite composition prototype

For each entry of PortInterface and its corresponding port, a inter domain link (data

The column "core cond opt" was defined to represent whether the respective Port belongs to the Core functionality of the SWC (Core) or it is just present Conditionally

The 'IV' column is used to specify the initial value in case the sending component is not yet initialized. If the sender also specifies an init value the receiver's value will be

The 'components specific description' is used to specify any additional remarks for the ports that will be considered for the description/introduction [Refer [\[1\]\]](#page-101-4) attribute for

As per AUTOSAR definition there should be a unique provider, resulting in only one column "P" marked with "X" per entry. As data can be received by more than one

In some use cases, the P or R columns in the sheet could have the short name of a port written directly in the cell instead of an 'X'. This could happen if the short names of the ports are not identical in different domains or due to modeling of the

For every port, its corresponding PortInterface is defined with the data elements (for SenderReceiver interface) or arguments for operations (for Client-Server interface). Details of their definition and specification are available in sheets 06\_Interface\_DataElements and 06\_Interface\_ClientServer as part of the interface

The below diagram shows inter domain interface definitions, for simplicity only two

used. This information is not created in the XML file generated by the macro.

exchange connection) is established with an 'X' in column 'P' or 'R' as required.

(e.g. Body) are mentioned in separate rows for each domain column.

Description (with headline components specific description)

(Cond). This information is however ignored in ARXML generation.

port, several "R" columns can be marked with "X" per entry.

Each domain column contains 5 sub columns

Existence of port (with headline" core cond opt")

Provider port (with headline 'P") Receiver port (with headline 'R")

Initial value (with headline IV) and

the PortPrototype in the XML file.

component due to multiple instantiation.

domains "Body "and "Pt" are shown.

definition.

51 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

In ideal case of standardization, there should not be any open ports, but in current release of the AI Table some connections are left open. So in "TopLevel" open ports

**Figure 45: Sheet 13\_Units - Unit Definition** In above diagrams the Interface assignment information flow in AI Table is shown by

Red rectangle boxes.

**Figure 42: Sheet 0500\_TopLevel – AI Table inter domain interface definitions**

**Figure 43: Sheet 06\_Interface\_DataElements – Interface Specification**

**Figure 44: Sheet 07\_DataTypes\_ContinuousValue - ContinuousValue DataType definition**

52 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

For each entry of PortInterface and its corresponding port, a inter domain link (data exchange connection) is established with an 'X' in column 'P' or 'R' as required. As per AUTOSAR definition there should be a unique provider, resulting in only one

**Figure 46: Sheet 0501\_Body – Body Domain Composition Worksheet** The first worksheet of each domain represents the Toplevel interface matrix for that domain. Corresponding worksheets of the domain are containing information about port and PortInterface connection matrix for each of the SW composition /

PortInterface short name, port short name, port long name, port description are present in columns with headings "PortInterface ShortName" "ShortName of Port", "Long name of Port" and "Description of port" respectively. After these columns administrative columns and consistency check results matrix columns are present (For consistency check understanding refer sheet 102\_User\_Documentation in AI Table). In headline row each domain ShortName of component / composition type and ShortName of component / composition prototype are mentioned in different

are allowed although it is not a desired situation. Open ports are those ports which could be defined as provider "P" only or receiver "R" only and there is no closed

These worksheet contents are very similar to the contents explained in the "TopLevel" worksheet. For each of the domains a worksheet exists with the format "050x\_<Domain Name / Composite composition>" (e.g. 0501\_Body) which contains the intra domain SoftwareComposition data exchange matrix. Following this first worksheet the domain can have several worksheets "050xy\_<Domain composition type name (Decomposed composition)>" (e.g. 050101\_CentralLocking) will have the intra sub compositions / SW components data exchange matrix. For all the domains worksheet naming and organization is arranged in the manner as explained above

Below diagram is example for the for "Body" Domain worksheet, in this diagram for

Below diagram shows the "Body" domain composition work sheets

Each of the worksheets contains the following information

columns depending upon the number of component / composition.

connection established between SWCs across domains.

<span id="page-51-0"></span>**8.1.3 Sheets 050xxxxx**

simplicity limited information is shown

with example.

component.

53 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

column "P" marked with "X" per entry. As data can be received by more than one

The column "core cond opt" was defined to represent whether the respective Port belongs to the Core functionality of the SWC (Core) or it is just present Conditionally

The 'IV' column is used to specify the initial value in case the sending component is not yet initialized. If the sender also specifies an init value the receiver's value will be

The 'components specific description' is used to specify any additional remarks for the ports which will be considered for the description/introduction [Refer [\[1\]\]](#page-101-4) attribute

In some use cases, the P or R columns in the sheet could have the short name of a port written directly in the cell instead of an 'X'. This could happen if the short names of the ports are not identical in different domains or due to modeling of the

For every port, its corresponding PortInterface is defined with the data elements (for SenderReceiver interface) or arguments for operations (for Client-Server interface). Details of their definition and specification are available in the sheets 06\_Interface\_DataElements and 06\_Interface\_ClientServer as part of the interface

Example diagrams for data information flow across other worksheets are available in

This work book sheet contains all the SenderReceiverinterfaces referenced in any of worksheets 05xx domain / composition. Each of the Sender-Receiver interfaces can be used in all the 05xx domain / composition worksheets more than once. One

In this sheet, PortInterface ShortName and PortInterface longname of each of the interfaces are present in columns with headings "SenderReceiverInterface ShortName" and "Long Name" respectively. After these columns administrative data columns and the "Description" column are present. The "Description" column contains the description of the PortInterface. For each of the interfaces at least one data element (Variable Data Prototype) has to be specified. It is also allowed to specify more than one data elements. At the moment in current AI Table a maximum of 6 data elements is used, but if required more data elements can be added. Every data element has data element name, DataType, description of the data element, queuing information and signal quality information in separate columns with headings "Name", "Type", "Description", "Queuing" and "Signal Qualifier" respectively. The 'Queuing' column indicates the way the DataElement must be processed at the receiver's side. TRUE: elements added to a queue in FIFO data structure; FALSE: last is best semantics applies. This information is not exported yet in the XML model and currently not used. The column 'Signal Qualifier' provides additional information on the quality of the signal and its representation. This information is not exported yet in the XML model, and its usage is still under discussion. Data type for each data

<span id="page-52-0"></span>**8.1.4 Sheet 06\_Interfaces\_DataElements (SenderReceiverInterface)**

used. This information is not created in the XML file generated by the macro.

port, several "R" columns can be marked with "X" per entry.

for the PortPrototype in the XML model.

component due to multiple instantiation.

interface can also be used for different ports.

definition.

Chapter [8.1.2.](#page-48-0)

(Cond). This information is however ignored in ARXML generation.

54 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

element can be of continuous value or enumeration or array or record DataTypes, these are defined in the worksheets "07\_DataTypes\_ContinuousValue","08\_DataTypes\_Enumeration","09\_DataTypes\_Ar

In addition, this worksheet has columns marked with grey color headings which are

The diagram below shows the data information flow between the interfaces worksheet 06\_Interfaces\_DataElements and the DataType worksheets (e.g.

**Figure 47: Sheet 06\_Interface\_DataElements – AI Table Sender-Receiver-interfaces specification**

**Figure 48: Sheet 07\_DataTypes\_ContinuousValue – AI Table ContinuousValue DataType definition**

**Figure 49: Sheet 13\_Units - Unit definition** Since PortInterfaces are designed to support reusability, it is recommended to reuse already defined SenderReceiver PortInterfaces for PortPrototypes with same kind of

[Figure 50](#page-54-1) demonstrates the reusability of PortInterfaces. In the example shown below the PortInterface BodyRollAg1 is used by the PortPrototypes BodyRollAgAbsltEstimd, BodyRollAgRelEstimd and BodyRollAgRelMeasd. These PortPrototypes are received by the SW-Component Esc. The PortPrototypes BodyRollAgAbsltEstimd and BodyRollAgRelEstimd are provided by the SW-Component Susp and the PortPrototype BodyRollAgRelEstimd is provided by the

07\_DataTypes\_ContinuousValue) marked with red rectangular boxes.

ray", "11\_DataTypes\_Record" respectively.

used for consistency check results.

information to be transported.

SW-Component ChassisSnsr.

55 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 51: Reusability of DataTypes** Note that some rules in the SW-C and System Modeling Guide [\[9\],](#page-101-6) such as NR044

This worksheet contains all the ClientServer interfaces referenced in any of worksheets 05xx composite compositions / decomposed composition. Each of the defined ClientServer interfaces can be used in all the 05xx domain / composition

In this sheet, PortInterface short name and PortInterface long name of each of the interfaces are present in columns with headings "ClientServerInterface ShortName" and "Long Name" respectively. After these columns administrative data columns and the "Description" column are present. The "Description" column contains the description of the PortInterface. After these columns the operation names of the ClientServer interface are defined. This contains information, operation short name,

and NR048, are defined in order to enable the reusability of the DataType.

worksheets more than once. One interface can also be used for different ports.

<span id="page-54-0"></span>**8.1.5 Sheet 06\_Interface\_ClientServer**

<span id="page-54-1"></span>**Figure 50: PortInterface reusability example** Similar to PortInterfaces, it is recommended to reuse already defined DataType

56 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<span id="page-55-1"></span>**Figure 53 : Sheet 07\_DataTypes\_ContinuousValue – AI Table ContinuousValue DataType definition**

<span id="page-55-0"></span>**Figure 52 : Sheet 06\_Interface\_ClientServer – AI Table ClientServer interfaces specification**

operation long name and operation description as defined in separate columns with headings "ShortName"," Long Name" and "Description" respectively. One interface consists of multiple operations that will be specified in different rows. For each operation it is allowed to specify any number of arguments. For simplifying AI Table in current state any defined interface can specify maximum three arguments. Every argument has an argument short name, argument long name, argument description, argument DataType, type of the argument (input, output and input as well as output) in separate columns with headings "ArgumentName ShortName", "Long Name", "Description", "DataType" and "IN/OUT/INOUT" respectively. The Data type for each element can be of continuous value or enumeration or array or record types, these are defined in the worksheets "07\_DataTypes\_ContinuousValue", "08\_DataTypes\_Enumeration", "09\_DataTypes\_Array", "11\_DataTypes\_Record"

In addition, this work sheet contains columns marked with grey color headings, which

The diagram below shows the data information flow between the interfaces worksheet 06\_Interface\_ClientServer and the DataType worksheets marked with red

respectively.

rectangular boxes.

are used for consistency check results

57 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

The unit for the DataType Nr4 is 'NoUnit' and is represented as '-'. The DataType Nr4 is only a number and does not represent any physical quantity hence there is no unit.

**Figure 54: Sheet 13\_Units - AI Table Units Definition**

Since PortInterfaces are designed to support reusability, it is recommended to reuse already defined ClientServer PortInterfaces for PortPrototypes with the same kind of

This worksheet will have DataTypes with different resolution defined to be utilized in any of the PortInterfaces defined in any of worksheets 06xx or in complex

In this sheet, Data type short name, Data type long name and DataType description of each of the DataType definition entry are present in columns with headings "Short Name", "Long Name" and "Description" respectively. Following the administrative data columns resolution and range details of the DataTypes are defined. These columns will have information on minimum number of bits requirement, resolution, physical lower and higher limits, offset value and physical unit are defined, with headings "Minimal Bits Size recommended"," Resolution" , "Physical Lower Limit", "Physical Upper Limit", "Offset" and "Unit" respectively. The Minimal Bits Size recommended is calculated from the macro with inputs provided in the resolution, physical lower limit, higher limit and offset value columns. Units column utilizes the physical units defined in the work sheet "13\_Units" referenced by "Unit Display

Also, there is a column "Is float" used to mark if a DataType is recommended for usage as float datatype. In such a case this DataType is marked "x" in this column.

In addition this worksheet contains columns marked with grey color headings and

[Figure 52](#page-55-0) and [Figure 53](#page-55-1) present above show the data information flow between

This worksheet contains enumeration DataTypes with value to be utilized in any of

In this sheet, Enumeration (enum) Data type short name, Enum Data type long name and enum DataType description of each of the enum DataType definition entry are present in columns with headings "Data Type Name", "Long Name" and "Description" respectively. Following the administrative data columns information on minimum bits required for enum DataType, value and name of enum elements and comments for

the PortInterfaces defined in any of worksheets 06xx and complex DataTypes.

information to be transported.

DataTypes.

Name".

<span id="page-56-0"></span>**8.1.6 Sheet 07\_DataTypes\_ContinuousValue**

these are used for consistency check results.

interfaces to DataTypes\_ContinuousValue.

<span id="page-56-1"></span>**8.1.7 Sheet 08\_DataTypes\_Enumeration**

58 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 57: 06\_Interface\_DataElements – AI Table SenderReceiver Interface with Boolean type Enumeration DataType**

each enum are defined in separate columns with headings "Minimal Number of Bits", " value", "name" and "comment" respectively. The Minimal Bits Size required for each enum DataType are calculated from the macro and this value is placed in the first enum element row. Every enum data element value is defined in a separate row,

If the first line of an Enumeration data type definition contains an "X" in column "is boolean", the generator will assign category "BOOLEAN" to the data type. Otherwise, category "VALUE" will be used. Any data type marked "is boolean" must consist of

In addition this worksheet contains columns marked with grey color headings and

The diagrams below show the data information flow between interfaces worksheet to

**Figure 55: Sheet 06\_Interface\_DataElements – AI Table SenderReceiver Interfaces specification**

**Figure 56: Sheet 08\_DataTypes\_Enumeration – AI Table non-Boolean enumeration DataType definitions**

exactly two lines of definition, containing literal definitions for values 0 and 1.

hence more than one row belong to each enum DataType definition.

the enum DataType sheets marked with red rectangular boxes.

these are used for consistency check results.

59 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 59: Sheet 06\_Interface\_DataElements – AI Table Sender-Receiver-interfaces specification**

**Figure 58: Sheet 08\_DataTypes\_Enumeration – AI Table Boolean enumeration DataType definitions**

This worksheet contains array DataTypes defined to be utilized in any of the

In this sheet, Array DataType short name, Array DataType long name and Array DataType description of each of the Array DataType definition entry are present in columns with headings "Data Type Name", "Long Name" and "Description" respectively. Following the administrative data columns information on array elements DataType short name and size of the array are defined in separate columns with headings "Type Name" and " Number of Elements" respectively. Type name of an array can be found in one of the work sheets 07\_DataTypes\_ContinuousValue, 08\_DataTypes\_Enumeration,

In addition this worksheet contains columns marked with grey color headings and

The diagrams below show the data information flow between interfaces worksheet 06\_Interfaces\_DataElements to the array DataType sheets marked with red

PortInterfaces defined in any of work book sheets 06xx and complex DataTypes.

<span id="page-58-0"></span>**8.1.8 Sheet 09\_DataTypes\_Array**

09\_DataTypes\_Array and 11\_DataTypes\_Record.

these are used for consistency check results.

rectangular boxes.

60 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 60: Sheet 09\_DataTypes\_Array – AI Table array DataType definitions**

**Figure 61: Sheet 07\_DataTypes\_ContinuousValue – AI Table ContinuousValue DataType definitions**

**Figure 62: Sheet 13\_Units - Unit Definition**

This worksheet contains record DataTypes in which each of the record elements / entries may have different (sub) DataTypes. These are similar DataType definitions like the "C" language structure types. These record DataTypes are defined to be utilized in any of the PortInterfaces defined in any of work book sheets 06xx and

In this sheet, record DataType short name, record DataType long name and record DataType description of each of the record DataType definition entry are present in columns with headings "Record Type Name", "Long Name" and "Description" respectively. Following the administrative data columns information on number of record data elements in a defined DataType, name of the record element, (sub) DataType of the record element and comments for each element are defined with headings "Number of element", "Name", "Type Name" and " Comment" respectively. Record DataTypes are utilized to store the multiple values of different DataTypes. The record DataTypes can have one or more record elements, each record element

<span id="page-59-0"></span>**8.1.9 Sheet 11\_DataTypes\_Record**

complex DataTypes.

61 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 65: Sheet 08\_DataTypes\_Enumeration – AI Table enumeration DataType definition**

**Figure 64: Sheet 11\_DataTypes\_Record – AI Table Record DataType definition**

will have a different ShortName and may have different (sub) DataTypes. For every record DataType first row will have the number of the elements defined in the column with heading "Number of element". Each of the record elements is defined in separate rows. Record elements (sub) DataType definition short name can be found in one of the following work sheets 07\_DataTypes\_ContinuousValue,

In addition this worksheet contains columns marked with grey color headings and

The diagram below shows the data information flow between interfaces worksheet 06\_Interfaces\_DataElements to the record DataType worksheet marked with red

**Figure 63: Sheet 06\_Interface\_DataElements – AI Table Sender-Receiver-interfaces specification**

08\_DataTypes\_Enumeration, 09\_DataTypes\_Array and 11\_DataTypes\_Record.

these are used for consistency check results.

rectangular boxes.

62 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<span id="page-61-0"></span>**8.1.10 Sheet 13\_Units**

check results are present.

In this sheet, the units used for specification of the continuous DataTypes are

In this sheet, physical unit short name, physical unit long name, physical unit description and physical unit display name of each of the physical unit entry are present in columns with headings "Unit Name (short name)", "Long Name", "Unit Display Name" and "Description" respectively. After these columns, Physical Dimension list columns are present. The seven base quantities of International System of Units are represented between columns E and K. The factor and offset used for the units are mentioned in columns L & M. Following this, administrative data columns and columns marked with grey color headings used for consistency

**Figure 66: Sheet 06\_Interface\_DataElements – AI Table SenderReceiverInterfaces specification**

**Figure 67: Sheet 07\_DataTypes\_ContinuousValue – ContinuousValue DataType with a unit**

defined. Units are referenced by the unit display names.

63 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 68: Sheet 13\_Units – Unit definition**

This sheet is used for providing PortPrototypeBlueprint definitions for ports that have been renamed/redirected in the connection matrix specified in one of the 05 sheets.

rename or redirect the port name given at the beginning of a line by specifying a new port short name in the connection matrix instead of using an "X" in the "P" or "R" fields. In such cases, often the long name and description specified within the first columns in the row will not be correct for the PortPrototypeBlueprint generated for the

In order to come to a full definition for these ports, they can either be defined in more detail within the context of another 05 composition sheet; or they can be defined in a generic (i.e. composition type independent way) by adding an entry in worksheet

When the macro "Update and Check" detects that one such redirected/renamed port does not have a proper definition, it will create a new entry in Sheet 15. However, it will leave the entries for "long name" and "description" blank; these need to be filled in by a human user. Until the entries are completed, the generator will signal error

If a port is defined more than once, i.e. either one of the 05 sheets contains a usable port definition or the same port is defined more than once in sheet 15, the generator will flag the error message "redundant port def. for redirected port" or "unused def. of redirected port". The user should then remove the duplicate entry from Sheet 15 in

As described above, it is possible for any given component prototype to locally

<span id="page-62-0"></span>**8.1.11 Sheet 15\_Redirected\_Ports**

renamed port.

15\_Redirected\_Ports.

messages in consecutive runs.

order to remove the error.

to the sheets; explanations are given in order to add or change data sets within

abbreviations along with their usage

information related to inter-domain port

compositions (e.g. Body, Powertrain)

64 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 69: Sheet 15\_Redirected\_Ports**

2. 02\_General Purposes Contains a list of column titles in relation

the table

context description

prototypes of major domain

1. 01\_History History of changes to the table

3. 04\_Keywords List of agreed keywords and their

4. 0500\_TopLevel Toplevel composition contains the

5. 0501\_Body (1) Body domain composition 6. 050101\_CentralLocking Central locking component 7. 050102\_InteriorLight Interior light component

8. 050103\_MirrorAdjustment Mirror adjustment component 9. 050104\_MirrorTinting Mirror tinting component 10. 050105\_SeatAdjustment Seat adjustment component

19. 05010804\_WasherFluidTank Washer fluid tank component 20. 05010805\_RainSensing Rain sensing component 21. 050109\_AntiTheftSystem Anti theft system component 22. 050110\_HornControl Horn control component

23. 050111\_ConvertibleControl Convertible control component 24. 050112\_DefrostControl Defrost control component

25. 050113\_ParkDistanceControl Park distance control component

11. 05010501\_Seat Seat component 12. 0501050101\_SeatAxis SeatAxis component 13. 050106\_ExteriorLight Exterior light component 14. 050107\_WindowControl Window control component 15. 050108\_WiperWasher Wiper washer component 16. 05010801\_NozzleHeater Nozzle heater component

17. 05010802\_Wiper Wiper component 18. 05010803\_Washer Washer component

<span id="page-63-0"></span>**8.2 Complete List of all Sheets of the AI Table**

Title Content

65 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

56. Compositions\_Err Failed consistency check results of

Title Content

26. 050114\_Immobilizer Immobilizer component 27. 050115\_BodySensors Body sensors component 28. 050117\_RemoteKeylessEntry Keyless access component

29. 050118\_KeyPad Key pad component 30. 050119\_PassiveEntry Passive entry component

36. 0503\_Chassis (3) Chassis composition

31. 050120\_TerminalClampControl Terminal clamp control component 32. 050121\_SeatClimatization Seat climatization component 33. 0502\_Powertrain (2) Powertrain composition 34. 050201\_CombustionEngine Combustion engine component 35. 050299\_VehicleMotionforPt Vehicle motion for Powertrain

37. 050301\_CrsCtrlAndAcc Cruise control and adaptive cruise

39. 0504001\_OcctPedSftySnrsPool Occupant and pedestrian safety sensor

38. 0504\_OPSafety (4) Occupant safety composition

40. 0504002\_I\_OcctPedSftyActrPool Occupant and pedestrian safety

41. 0504002\_II\_OcctPedSftyActrPool Occupant and pedestrian safety

42. 0504002\_III\_OcctPedSftyActrPool Occupant and pedestrian safety

43. 0504102\_SeatBltRmn Seat belt reminder component 44. 0505\_MM\_T\_HMI (5) Multimedia, telematics, human

45. 06\_Interface\_DataElements List of sender-receiver interface

47. 07\_DataTypes\_ContinuousValue List of continuous value DataTypes 48. 08\_DataTypes\_Enumeration List of enumeration DataTypes

52. 15\_Redirected\_Ports List of definition of redirected ports 53. 101\_Description Explanation of results of consistency

54. 102\_User\_Documentation Contains a list of available Visual Basic

The sheets below are administrative sheets and are filled automatically by the macros.

55. Compositions Overview of compositions / components

46. 06\_Interface\_ClientServer List of ClientReceiverInterface

49. 09\_DataTypes\_Array List of array DataTypes 50. 11\_DataTypes\_Record List of record DataTypes

51. 13\_Units List of units

component

control component

pool component

definitions

definitions

box

actuator pool component I

actuator pool component II

actuator pool component III

machine interface component

checks presented in summary dialogue

compositions and their decomposition.

macros and their functionality.

available in the AI Table

(instances) available in the AI Table

composition prototypes (instances)

data is generated by macros.

distribution of table entries with model elements in relation to milestones. This

table entries in relation to milestones and steps. This data is generated by

table entries in relation to milestones. The step information will be excluded. This data is generated by macros.

detected errors. This data is generated

66 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

Title Content

57. Instances Overview of composition prototype

58. Instances\_Err Failed consistency check results of

59. 90\_ReportMSDiagram Diagram representing history of the

60. 90\_ReportMSTable Pivot table history of the distribution of

61. 90\_ReportMSTableNoSteps Pivot table history of the distribution of

62. 91\_ReportErrDiagram Diagram representing an overview on

63. 91\_ReportErrTable Pivot table of detected errors. This data

macros.

by macros.

is generated by macros.

<span id="page-66-4"></span>AUTOSAR Schemas

67 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

o BlueprintMappings for PortPrototypeBlueprints

<span id="page-66-0"></span>**9 Relationship between AI Table data and XML Output**

generated from the AUTOSAR Meta-Model [\[7\].](#page-101-15)

<span id="page-66-2"></span>**9.1.1 Dependencies of XML Generation**

Application

(one for each release)

The XML files contain descriptions of the following elements:

o Package Structure and Categories

<span id="page-66-3"></span>**9.1.2 Contents of Generated XML**

o References

o Connectors PortPrototypeBlueprints

o Instance References o Type References o Descriptions Composition Types with o Ports

o Component Prototypes and

Common elements

<span id="page-66-1"></span>**9.1 Overview**

is taken into account.

The data from the AI Table, which reflects the structure defined in the AUTOSAR Meta-Model, is used to generate XML descriptions of the AUTOSAR Application Interfaces. The XML descriptions shall adhere to the AUTOSAR Schema [\[3\]](#page-101-16) which is

[Figure 70](#page-66-4) illustrates the dependencies in the XML generation process. Currently, the AI Table reflects the structure for multiple releases in one database, i.e. for R3.0 and R4.0. This common database is then used by the AI XML Generation, to generate XML descriptions for each supported release. This approach implies that not all data from the AI Table will be reflected in all generated XML files as only the data for R4.0

> XML Generation

Interfaces AI XML Files (one for each release)

Schema Generation

adhere to match

AUTOSAR Meta Models (one for each release)

<span id="page-66-5"></span>**Figure 70: Dependencies in the XML generation process for application interfaces**

68 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

o AUTOSAR\_MOD\_AISpecification\_Keyword\_LifeCycle\_Standard.arxml o AUTOSAR\_MOD\_AISpecification\_Collection\_AIMC\_Keyword\_Blueprint.arxml

o AUTOSAR\_MOD\_AISpecification\_PortInterface\_LifeCycle\_Standard.arxml

Interfaces

Units

BLUEPRINT.

o

o

Keywords

Data Constraints

**9.1.2.1 File Distribution**

o Sender-Receiver-Interfaces o Client-Server-Interfaces

Application Data Types, being

o Data Constraints o Computation Methods

o Physical Dimension

o Array Types o Record Types

o BlueprintMappings for PortInterfaces

o BlueprintMappings for ApplicationDataTypes

From R4.1.1 onwards, the XML generated from the AI Table is divided into the following .arxml files as shown below. This is due to the AUTOSAR Methodology

o AUTOSAR\_MOD\_AISpecification\_PhysicalDimension\_Standard.arxml

o AUTOSAR\_MOD\_AISpecification\_PortPrototypeBlueprint\_Blueprint.arxml

o AUTOSAR\_MOD\_AISpecification\_PortPrototypeBlueprint\_LifeCycle\_Standard.arxml

o AUTOSAR\_MOD\_AISpecification\_ApplicationDataType\_LifeCycle\_Standard.arxml o AUTOSAR\_MOD\_AISpecification\_CompuMethod\_LifeCycle\_Standard.arxml o AUTOSAR\_MOD\_AISpecification\_DataConstr\_LifeCycle\_Standard.arxml o AUTOSAR\_MOD\_AISpecification\_Unit\_LifeCycle\_Standard.arxml

o AUTOSAR\_MOD\_AISpecification\_PhysicalDimension\_LifeCycle\_Standard.arxml

o AUTOSAR\_MOD\_AISpecification\_PortInterface\_Blueprint.arxml

o AUTOSAR\_MOD\_AISpecification\_KeywordSet\_Blueprint.arxml

o AUTOSAR\_MOD\_AISpecification\_Collection\_Body\_Blueprint.arxml o AUTOSAR\_MOD\_AISpecification\_Collection\_Pt\_Blueprint.arxml o AUTOSAR\_MOD\_AISpecification\_Collection\_Chassis\_Blueprint.arxml o AUTOSAR\_MOD\_AISpecification\_Collection\_OccptPedSfty\_Blueprint.arxml o AUTOSAR\_MOD\_AISpecification\_Collection\_MmedTelmHmi\_Blueprint.arxml

implications that require strict separation of categories STANDARD and

the **Standard** section of the official Release's SVN repository provides: **AUTOSAR\_MOD\_AISpecification.zip** archive , which contains:

> o AUTOSAR\_MOD\_AISpecification\_Unit\_Standard.arxml o AUTOSAR\_MOD\_AISpecification\_DataConstr\_Blueprint.arxml o AUTOSAR\_MOD\_AISpecification\_CompuMethod\_Blueprint.arxml o AUTOSAR\_MOD\_AISpecification\_ApplicationDataType\_Blueprint.arxml

o BlueprintMappings for CompuMethods

o BlueprintMappings for DataConstrs

Delivery Structure of Application Interfaces Domain:

o Primitive Types with constraints

69 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

o AUTOSAR\_CC\_AISpecification.xml

Please note that the file "*AUTOSAR\_MOD\_GeneralDefinition\_Lifecycle.arxml*" will be

**AUTOSAR\_MOD\_AISpecification\_Examples.zip** archive, which contains

released under the AUTOSAR General Definitions and is not part of Application Interfaces deliverables. For more details please refer the *readme.txt* file under the Application Interfaces deliverables. The *AUTOSAR\_CC\_AISpecification.xml* catalog

file is used to help resolve references incase needed by specific tools.

The **Auxiliary** section of the official Release's SVN repository provides:

**AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics (pdf)**

**(\*)**The *AUTOSAR\_CC\_AISpecificationExample.xml* catalog file is used to help

In order to understand the XML generation, it is necessary to understand the relation between meta-model and schema. Generally, the schema contains an **xsd:group** for each class of the meta-model. The group contains all attributes of the class, including aggregations and references as sequence of **xsd:element**. Concrete classes (in contrast to abstract classes) also have a corresponding **xsd:complexType**. These are

The general concept behind the structure of the schema will be described according to the example depicted in the following diagram, which shows the structure of the

o AUTOSAR\_MOD\_AISpecification\_Example.arxml o AUTOSAR\_CC\_AISpecificationExample.xml (\*)

**AUTOSAR\_TR\_SWCModelingGuide (pdf)**

**AUTOSAR\_TR\_AIDesignPatternCatalogue (pdf)**

 **AUTOSAR\_RS\_SWCModeling (pdf) AUTOSAR\_EXP\_AIUserGuide (pdf)**

resolve references incase needed by specific tools.

sequences of all inherited groups from parent elements.

Unit element in the meta-model, including its inheritance hierarchy.

<span id="page-68-0"></span>**9.1.3 Schema Structure**

**MultilanguageData:: MultiLanguageOv erv iewParagraph**

**MultilanguageData:: MultilanguageLongName**

+displayName 0..1

+desc 0..1

+longName 0..1

70 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**PhysicalDimension** + currentExp: Numerical [0..1] + lengthExp: Numerical [0..1] + luminousIntensityExp: Numerical [0..1] + massExp: Numerical [0..1] + molarAmountExp: Numerical [0..1] + temperatureExp: Numerical [0..1] + timeExp: Numerical [0..1]

<xsd:annotation>...</xsd:annotation>

name="DISPLAY-NAME"

name="FACTOR-SI-TO-UNIT"

name="OFFSET-SI-TO-UNIT"

minOccurs="0"/>

minOccurs="0">

<!-- complex type for class Units::Unit -->

<xsd:group ref="AR:AR-OBJECT"/>

+physicalDimension 0..1

*Identifiable::Identifiable* + category: Identifier [0..1] + uuid: String [0..1]

*Identifiable::Referrable* + shortName: Identifier

*ARPackage::ARElement*

<xsd:group name="UNIT">

<xsd:sequence>

<xsd:element

<xsd:element

<xsd:element

<xsd:element

... </xsd:element>

</xsd:sequence>

<xsd:sequence>

</xsd:group>

*ARPackage::PackageableElement*

*ElementCollection:: CollectableElement*

> **Unit** + factorSiToUnit: Float [0..1] + offsetSiToUnit: Float [0..1]

**Figure 71: Cut-out from the meta-model defining the structure of the element Unit**

This structure can be found in the following elements in the AUTOSAR schema:

type="AR:SINGLE-LANGUAGE-UNIT-NAMES"

type="xsd:double" minOccurs="0"/>

type="xsd:double" minOccurs="0"/>

<xsd:complexType name="UNIT" abstract="false" mixed="false">

name="PHYSICAL-DIMENSION-REF"

**class UnitType**

AUTOSAR CP R19-11

*MixedContentForUnitNames* «atpMixedString» **SingleLanguageData:: SingleLanguageUnitNames**

71 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<xsd:group ref="AR:REFERRABLE"/> <xsd:group ref="AR:IDENTIFIABLE"/>

<xsd:group ref="AR:AR-ELEMENT"/> <xsd:group ref="AR:UNIT"/>

</xsd:sequence>

</xsd:complexType>

...

<UNIT>

2></DESC>

</UNIT>

described in Chapter [4.](#page-13-0)

<span id="page-70-0"></span>**9.2 Common Elements**

physical dimensions

computation methods

units

<span id="page-70-1"></span>**9.2.1 Package Structure**

<xsd:group ref="AR:COLLECTABLE-ELEMENT"/> <xsd:group ref="AR:PACKAGEABLE-ELEMENT"/>

instance level, this table only contains attributes from Identifiable:

<LONG-NAME><L-4 L="EN">Degree Centigrade</L-4></LONG-NAME>

<SHORT-NAME>DegCgrd</SHORT-NAME>

 <FACTOR-SI-TO-UNIT>1</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>-273.15</OFFSET-SI-TO-UNIT> <PHYSICAL-DIMENSION-REF DEST="PHYSICAL-DIMENSION" BASE="PhysicalDimensions">T1</PHYSICAL-DIMENSION-REF>

Model Persistence Rules for XML [\[5\].](#page-101-17) See also [Figure 70.](#page-66-5)

All following descriptions refer to the AUTOSAR R4.0 schema.

The different packages under AISpecification are

Cycle information of the model elements

contains all ApplicationDataTypes

<DISPLAY-NAME>degC</DISPLAY-NAME>

This structuring into groups (for all classes including abstract ones) and complex types (for concrete classes only) leads to the particularity, that only concrete classes can be used on XML instance level, and that the inheritance hierarchy is not visible on instance level. The following example shows a unit from table "13\_Units" on

<DESC><L-2 L="EN">temperature, no SI unit, (degC = Kelvin - 273.15)</L-

Details on the relation of meta-model and AUTOSAR Schema can be found in the

The following sections describe in detail, how the AI Table is related to the elements on XML instance level. Details about the relation of AI Table and meta-model are

The XML content is structured into hierarchical packages. The top-level package is named **AUTOSAR** and contains one package named **AISpecification**. Beneath this

PhysicalDimensions: Package of the category STANDARD, contains all the

Units: Package of the category STANDARD, contains all the standardized

ApplicationDataTypes\_Blueprint: Package of the category BLUEPRINT,

Standard\_LifeCycle: Package of the category STANDARD, contains the Life

CompuMethods\_Blueprint: Package of the category BLUEPRINT, contains all

package the output is structured into 20 different packages as listed below.

DataConstrs\_Blueprint: Package of the category BLUEPRINT, contains all the

KeywordSets\_Blueprint: Package of the category BLUEPRINT, contains all

PortInterfaces\_Blueprint: Package of the category BLUEPRINT, contains all

Collection\_Body\_Blueprint: Package of the category BLUEPRINT, contains all

Collection\_Chassis\_Blueprint: Package of the category BLUEPRINT, contains

(AUTOSAR\_MOD\_AISpecification\_Collection\_AIMC\_Keyword\_Blueprint.arxm

SwComponentTypes\_Example: Package of the category EXAMPLE, contains

 ApplicationDataTypes\_Example: Package of the category EXAMPLE, exists in this package only as a copy of ApplicationDataTypes\_Blueprint elements PortInterfaces\_Example: Package of the category EXAMPLE, exists in this

CompuMethods\_Example: Package of the category EXAMPLE, exists in this

DataConstrs\_Example: Package of the category EXAMPLE, exists in this

The XML extract below shows the package structure of each of these categories.

BlueprintMappingSets\_Example: Package of the category EXAMPLE,

package only as a copy of CompuMethods\_Blueprint elements

package only as a copy of DataConstrs \_Blueprint elements

contains BlueprintMappingSets for all Blueprint elements

package only as a copy of PortInterfaces\_Blueprint

AUTOSAR\_MOD\_AISpecification\_ApplicationDataType\_Blueprint

xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"

<L-10 L="EN" xml:space="default">English</L-10>

xmlns="http://autosar.org/schema/r4.0"

Collection\_Pt\_Blueprint: Package of the category BLUEPRINT, contains all

 Collection\_OccptPedSfty\_Blueprint: Package of the category BLUEPRINT, contains all the elements under the "Occupant and Pedestrian Safety" view Collection\_MmedTelmHmi\_Blueprint: Package of the category BLUEPRINT, contains all the elements under the "Mutimedia Telematics and HMI" view PL\_List: Contains selected keywords that cover physical and logical types of signals; used for documentation, measurement and calibration purposes

PortPrototypeBlueprints\_Blueprint: Package of the category BLUEPRINT,

data constraints

PortInterface Blueprints

all SwComponentTypes

<?xml version="1.0" encoding="UTF-8"?>

<USED-LANGUAGES>

</USED-LANGUAGES>

<LANGUAGE>EN</LANGUAGE>

<AUTOSAR

<ADMIN-DATA>

 </ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>

>

contains all PortPrototypeBlueprints

the elements under the "Body" view

the elements under the "Powertrain" view

all the elements under the "Chassis" view

the keywords

l

72 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

xsi:schemaLocation="[http://autosar.org/schema/r4.0%20AUTOSAR\\_4-1-1.xsd](http://autosar.org/schema/r4.0%20AUTOSAR_4-1-1.xsd)"

73 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

xsi:schemaLocation=["http://autosar.org/schema/r4.0%20AUTOSAR\\_4-1-1.xsd"](http://autosar.org/schema/r4.0%20AUTOSAR_4-1-1.xsd)

<SHORT-NAME>AUTOSAR</SHORT-NAME>

</SHORT-NAME>

</SHORT-NAME>

 </AR-PACKAGE> <AR-PACKAGE> <SHORT-NAME>

</AR-PACKAGE>

</AR-PACKAGE>

 <AR-PACKAGE> <SHORT-NAME>

</AR-PACKAGE>

 </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>

AUTOSAR\_MOD\_AISpecification\_Example.arxml

xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"

<L-10 L="EN" xml:space="default">English</L-10>

<?xml version="1.0" encoding="UTF-8"?>

<LANGUAGE>EN</LANGUAGE>

<USED-LANGUAGES>

</USED-LANGUAGES>

xmlns="http://autosar.org/schema/r4.0"

</AUTOSAR>

<AUTOSAR

<ADMIN-DATA>

>

<SHORT-NAME>

</SHORT-NAME>

<SHORT-NAME>

</SHORT-NAME>

</SHORT-NAME>

 <AR-PACKAGES> <AR-PACKAGE>

 <AR-PACKAGES> <AR-PACKAGE> <SHORT-NAME>

<LONG-NAME><L-4 L="EN">AUTOSAR</L-4></LONG-NAME>

<SHORT-NAME>AISpecification</SHORT-NAME>

ApplicationDataTypes\_Blueprint

<REFERENCE-BASES> ... </REFERENCE-BASES>

<REFERENCE-BASES> ... </REFERENCE-BASES>

<REFERENCE-BASES> ... </REFERENCE-BASES>

<CATEGORY>BLUEPRINT</CATEGORY>

<CATEGORY>BLUEPRINT</CATEGORY>

<CATEGORY>BLUEPRINT</CATEGORY>

<CATEGORY>BLUEPRINT</CATEGORY>

<REFERENCE-BASES> ... </REFERENCE-BASES>

<CATEGORY>BLUEPRINT</CATEGORY>

<ELEMENTS> ... </ELEMENTS>

CompuMethods\_Blueprint

<ELEMENTS> ... </ELEMENTS>

DataConstrs\_Blueprint

<ELEMENTS> ... </ELEMENTS>

PortInterfaces\_Blueprint

<ELEMENTS> ... </ELEMENTS>

<ELEMENTS> ... </ELEMENTS>

<AR-PACKAGE>

PortPrototypeBlueprints\_Blueprint

<REFERENCE-BASES> ... </REFERENCE-BASES>

<AR-PACKAGE>

74 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

xsi:schemaLocation=["http://autosar.org/schema/r4.0 AUTOSAR\\_4-1-1.xsd"](http://autosar.org/schema/r4.0%20AUTOSAR_4-1-1.xsd)

 </ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>

 <AR-PACKAGES> <AR-PACKAGE>

 <AR-PACKAGES> <AR-PACKAGE> <SHORT-NAME>

<SHORT-NAME>AUTOSAR</SHORT-NAME>

</SHORT-NAME>

</AR-PACKAGE>

 </AR-PACKAGE> <AR-PACKAGE>

</AR-PACKAGE>

</AR-PACKAGE>

</AR-PACKAGE>

 </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>

<?xml version="1.0" encoding="UTF-8"?>

<LANGUAGE>EN</LANGUAGE>

xmlns="http://autosar.org/schema/r4.0"

</AUTOSAR>

<AUTOSAR

<ADMIN-DATA>

>

<SHORT-NAME>

</SHORT-NAME>

<LONG-NAME><L-4 L="EN">AUTOSAR</L-4></LONG-NAME>

<SHORT-NAME>AISpecification</SHORT-NAME>

**ApplicationDataTypes\_Example**

<AR-PACKAGE>

 **BlueprintMappingSets\_Example**

<ELEMENTS> ... </ELEMENTS>

<ELEMENTS> ... </ELEMENTS>

<CATEGORY>EXAMPLE</CATEGORY>

<ELEMENTS> ... </ELEMENTS>

<AR-PACKAGE>

<CATEGORY>EXAMPLE</CATEGORY>

<CATEGORY>EXAMPLE</CATEGORY>

<CATEGORY>EXAMPLE</CATEGORY>

<ELEMENTS> ... </ELEMENTS>

<ELEMENTS> ... </ELEMENTS>

<AR-PACKAGE>

<AR-PACKAGE>

AUTOSAR\_MOD\_AISpecification\_KeywordSet\_Blueprint.arxml

xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"

<ELEMENTS> ... </ELEMENTS>

<CATEGORY>EXAMPLE</CATEGORY>

<CATEGORY>EXAMPLE</CATEGORY>

<SHORT-NAME>**CompuMethods\_Example**</SHORT-NAME>

<SHORT-NAME**>DataConstrs\_Example**</SHORT-NAME>

<SHORT-NAME>**PortInterfaces\_Example**</SHORT-NAME>

<SHORT-NAME>**SwComponentTypes\_Example**</SHORT-NAME>

<REFERENCE-BASES> ... </REFERENCE-BASES>

<REFERENCE-BASES> ... </REFERENCE-BASES>

<REFERENCE-BASES> ... </REFERENCE-BASES>

<REFERENCE-BASES> ... </REFERENCE-BASES>

<REFERENCE-BASES> ... </REFERENCE-BASES>

<REFERENCE-BASES> ... </REFERENCE-BASES>

75 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<USED-LANGUAGES><L-10 L="EN" xml:space="default">English</L-10></USED-

<SHORT-NAME>KeywordSets\_Blueprint</SHORT-NAME>

xsi:schemaLocation=["http://autosar.org/schema/r4.0%20AUTOSAR\\_4-1-1.xsd"](http://autosar.org/schema/r4.0%20AUTOSAR_4-1-1.xsd)

<ELEMENTS>…… </ELEMENTS>

LANGUAGES>

</AUTOSAR>

<AUTOSAR

<ADMIN-DATA>

 </ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>

</AUTOSAR>

>

 </ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>

 <AR-PACKAGES> <AR-PACKAGE>

 <AR-PACKAGES> <AR-PACKAGE>

 </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>

<?xml version="1.0" encoding="UTF-8"?>

<LANGUAGE>EN</LANGUAGE>

<USED-LANGUAGES>

</USED-LANGUAGES>

 <AR-PACKAGES> <AR-PACKAGE>

 <AR-PACKAGES> <AR-PACKAGE>

</AR-PACKAGE>

 </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>

xmlns="http://autosar.org/schema/r4.0"

<SHORT-NAME>AUTOSAR</SHORT-NAME>

<SHORT-NAME>AUTOSAR</SHORT-NAME>

<LONG-NAME><L-4 L="EN">AUTOSAR</L-4></LONG-NAME>

<SHORT-NAME>AISpecification</SHORT-NAME>

<CATEGORY>BLUEPRINT</CATEGORY>

AUTOSAR\_MOD\_AISpecification\_Standard.arxml

xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"

<L-10 L="EN" xml:space="default">English</L-10>

<LONG-NAME><L-4 L="EN">AUTOSAR</L-4></LONG-NAME>

<SHORT-NAME>AISpecification</SHORT-NAME>

<CATEGORY>STANDARD</CATEGORY>

<ELEMENTS> ... </ELEMENTS>

<AR-PACKAGE> <SHORT-NAME>Units</SHORT-NAME> <CATEGORY>STANDARD</CATEGORY>

<SHORT-NAME>PhysicalDimensions</SHORT-NAME>

<ELEMENTS> ... </ELEMENTS>

<REFERENCE-BASES> ... </REFERENCE-BASES>

76 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<SHORT-NAME>WipgSpdIntlFromHmiToWipgSpdIntlFromHmiOfWiprWshrMgr</SHORT-

The generated XML for the Application Interfaces consistently makes use of reference-bases and relative paths for all referencing. A relative path is identified by not starting with a slash ("/"). The following XML snippet shows the reference to a port of a composition type. The **DEST**-attribute defines the type of the reference XML element, the **BASE**-Attribute references the nearest reference-base defined in any parent package, and the content defines the reference target, in this case the port **WipgSpdIntlFromHmi** in the composition type **WiprWshr** from the package

<SHORT-NAME>WipgSpdIntlFromHmiToWipgSpdIntlFromHmiOfWiprWshrMgr</SHORT-

<CONTEXT-COMPONENT-REF DEST="SW-COMPONENT-PROTOTYPE" BASE="SwComponentTypes">WiprWshr/WiprWshrMgr</CONTEXT-COMPONENT-REF>

BASE="SwComponentTypes">WiprWshrMgr/WipgSpdIntlFromHmi</TARGET-R-PORT-REF>

BASE="SwComponentTypes">WiprWshr/WipgSpdIntlFromHmi</OUTER-PORT-REF>

AUTOSAR XML allows to reference elements from the type definition for a particular instance of the type using instance references. E.g. component prototypes do not define ports, but only reference their composition type, which defines ports. If it is required to reference this port, a reference to the context element is needed. The reference contains the instance and the target element. For a port, the instance is the component prototype, and the target element is the port definition in the composition type. The following example defines a reference to the port **WipgSpdIntlFromHmi** at

**/AUTOSAR/AISpecification/SwComponentTypes\_Example/WiprWshr/WiprWshrMgr**, which is

**/AUTOSAR/AISpecification/SwComponentTypes\_Example/WiprWshrMgr**.

<R-PORT-IN-COMPOSITION-INSTANCE-REF>

**/AUTOSAR/AISpecification/SwComponentTypes\_Example**.

<SHORT-LABEL>SwComponentTypes</SHORT-LABEL>

<BASE-IS-THIS-PACKAGE>false</BASE-IS-THIS-PACKAGE>

/AUTOSAR/AISpecification/SwComponentTypes\_Example

<R-PORT-IN-COMPOSITION-INSTANCE-REF>

</R-PORT-IN-COMPOSITION-INSTANCE-REF>

<OUTER-PORT-REF DEST="R-PORT-PROTOTYPE"

<TARGET-R-PORT-REF DEST="R-PORT-PROTOTYPE"

Example for the definition of reference base:

 <IS-DEFAULT>false</IS-DEFAULT> <IS-GLOBAL>false</IS-GLOBAL>

<PACKAGE-REF DEST="AR-PACKAGE">

<DELEGATION-SW-CONNECTOR>

<INNER-PORT-IREF>

</INNER-PORT-IREF>

<span id="page-75-1"></span>**9.2.3 Instance References**

the component prototype

NAME>

defined in the composition type

<DELEGATION-SW-CONNECTOR>

<INNER-PORT-IREF>

</DELEGATION-SW-CONNECTOR>

Example for the usage of the reference base:

<span id="page-75-0"></span>**9.2.2 References**

<REFERENCE-BASE>

 </PACKAGE-REF> </REFERENCE-BASE>

NAME>

<CONTEXT-COMPONENT-REF DEST="SW-COMPONENT-PROTOTYPE"

BASE="SwComponentTypes">WiprWshrMgr/WipgSpdIntlFromHmi</TARGET-R-PORT-REF>

In case the target element is referenced as type of the source element, AUTOSAR XML uses type references, i.e. a **\*-TREF**-element, e.g. the following snippet

**/AUTOSAR/AISpecification/ApplicationDataTypes\_Blueprint/WipgSpdIntl1** as the type of the

Descriptions are not simply put into one description element, but parsed and split into multiple different elements, where indicated. The following rules apply to the parsing

In XML, these description fields are mapped into the following two different elements: The first section goes to the **DESC** element, which is supposed to contain a

with the first line being the **LABEL**, the rest a **P** element

environment, the verbatim environment will be started

Blank lines separate sections of documentation/description (Hint: line-breaks

The subsequent sections go to the **INTRODUCTION** element as separate

o Sections starting with a line that ends with a colon (:) and that is completely capitalized (e.g. REMARK:) will become **NOTE** elements

o Sections without label will become simple **P** elements within the **INTRODUCTION**. Additional information for the specific PortPrototype

o Sections starting with a star ("\*") or a hyphen ("-") become list items. If the previous section is not a list item, a list element will be started o Sections starting with a blank will become part of a verbatim environment. If the previous section is not part of a verbatim

BASE="SwComponentTypes">WiprWshr/WiprWshrMgr</CONTEXT-COMPONENT-REF>

BASE="SwComponentTypes">WiprWshr/WipgSpdIntlFromHmi</OUTER-PORT-REF>

DEST="APPLICATION-PRIMITIVE-DATA-TYPE"

BASE="ApplicationDataTypes">

shall be introduced by Alt+Enter = Chr(10))

can be added here.

<TARGET-R-PORT-REF DEST="R-PORT-PROTOTYPE"

</R-PORT-IN-COMPOSITION-INSTANCE-REF>

<OUTER-PORT-REF DEST="R-PORT-PROTOTYPE"

</INNER-PORT-IREF>

<span id="page-76-0"></span>**9.2.4 Type References**

references the element

data prototype **Req**.

<span id="page-76-1"></span>**9.2.5 Descriptions**

of description fields:

structure in XML.

**Text from Cell:**

</DELEGATION-SW-CONNECTOR>

<VARIABLE-DATA-PROTOTYPE>

WipgSpdIntl1

<TYPE-TREF

</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE>

brief description.

sub-elements

<SHORT-NAME>Req</SHORT-NAME>

77 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

These verbatim environments from a cell would be translated to the following

78 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

Returns the gear ratio for a given gear

i = ntransmission\_in / ntransmission\_out

Negative values: Reverse driving direction.

The gear ratio means the theoretical/physical ratio belonging to each gear and

Transmission(CVT): if there is a wide range for gear states, this value could

not any actual measured value (proposal for Continuously Variable

<DESC><L-2 L="EN">Returns the gear ratio for a given gear</L-2></DESC>

Theoretical transmission ratio i = ntransmission\_in /

Negative values: Reverse driving direction.

<LABEL><L-4 L="EN">REMARK</L-4></LABEL>

<ITEM><P><L-1 L="EN"> axle ratio </L-1></P></ITEM> <ITEM><P><L-1 L="EN"> converter ratio </L-1></P></ITEM> <ITEM><P><L-1 L="EN"> High/Low-Range ratio </L-1></P></ITEM>

<P><L-1 L="EN">Default value after reset is 1.0 </L-1></P>

Data for composition types are collected in the "05"-sheets. The rows at the top define composition types, while the rows below define the ports and connectors of

Each "05"-sheet defines one outer composition type (yellow columns) and multiple inner components, called component prototypes (blue columns). Each component prototype must reference a component (composition) type. If this type is not declared on another "05"-sheet as outer composition type (referenced by the hyperlink) it is

transmission\_in = after converter transmission\_out = gearbox out

The gear ratio means the theoretical/physical ratio belonging to each gear and not any actual measured value (proposal for

Continuously Variable Transmission(CVT): if there is a wide range for gear states, this value could deliver a theoretical value).

Theoretical transmission ratio

deliver a theoretical value).

Default value after reset is 1.0

ntransmission\_out

</L-1></P> <P><L-1 L="EN">

<LIST TYPE="UNNUMBER">

Without considering the:

Without considering the:

\* axle ratio \* converter ratio \* High/Low-Range ratio

REMARK:

**XML Structure:**

<INTRODUCTION>

<P><L-1 L="EN">

</L-1></P> <P><L-1 L="EN">

</L-1></P> <P><L-1 L="EN">

</L-1></P> <P><L-1 L="EN">

</L-1></P>

</LIST> <NOTE>

</NOTE> </INTRODUCTION>

composition types.

<span id="page-77-0"></span>**9.3 Component Types**

transmission\_in = after converter transmission\_out = gearbox out

79 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

defined locally. In the latter case the composition type is defined the same as the

<span id="page-78-1"></span>**Figure 72: Sheet 050108\_WiperWasher – Example specification from the AI Table for the composition type WiprWshr**

The XML generator creates per sheet one composition type for the yellow column and a composition type for each blue column without hyperlink (the composition types for the blue columns *with* hyperlink are created later, when iterating over the linked "05"-sheets). The definition is written to the package **/AUTOSAR/AISpecification/SwComponentTypes\_Example**. The composition type is defined by its ports (green columns), components (blue columns) and connectors (connector matrix with X's). The composition short-name is taken from the first row in the yellow

component prototype and shall not be reused in other sheets.

<span id="page-78-0"></span>**9.3.1 Composition Types**

columns as shown in [Figure 72](#page-78-1) (Cell Z1).

80 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

Wiper Washer Manager commands Wiper and Washers of the vehicle

<LONG-NAME><L-4 L="EN">Wiper Washer Manager</L-4></LONG-NAME>

The following XML snippet shows the XML generated for the **WiprWshr** component:

The following sections describe the elements from the three collections Ports,

The lower part of the "05"-sheets defines ports and connectors. The green columns define the ports, the right part (below the components) define existence and connections of ports. E.g. row 35 in the screenshot from [Figure 72](#page-78-1) defines a required port **WipgSpdIntlFromHmi** for composite component **WiprWshr** (marked by an X in Cell AA35). The mark in column AA from [Figure 72](#page-78-1) results in an **R-Port-Prototype** item

<LONG-NAME><L-4 L="EN">Wiping Speed Interval From Hmi</L-4></LONG-NAME>

The referenced interface must be a valid interface from the 06\*-sheets (Refer [8.1.4](#page-52-0)

A similar port with the same name is generated for composition type **WiprWshrMgr** because of the mark in Cell AC35 in [Figure 72.](#page-78-1) The (blue) port columns

The internal component prototypes (instances) are taken from the blue columns. Each component prototype has a short-name, taken from row 2 (e.g. AB2), and references a composition type in row 1 (e.g. AB1) as shown in [Figure 72.](#page-78-1) The following XML snippet is generated for the **WiprWshrMgr** component prototype into

in the ports collection of the composite component type **WiprWshr** as follows:

<SHORT-NAME>WipgSpdIntlFromHmi</SHORT-NAME>

BASE="PortInterfaces">

and [8.1.5\)](#page-54-0). The interface is referenced via a type-reference.

DEST="SENDER-RECEIVER-INTERFACE"

"core/cond/opt" and IV are currently not relevant for XML generation.

the **<COMPONENTS>** collection of the composition type **WiprWshr**:

<SHORT-NAME>WiprWshrMgr</SHORT-NAME>

<COMPOSITION-SW-COMPONENT-TYPE>

</COMPOSITION-SW-COMPONENT-TYPE>

<REQUIRED-INTERFACE-TREF

WipgSpdIntlReq1 </REQUIRED-INTERFACE-TREF>

<PORTS>

</PORTS> <COMPONENTS>

</COMPONENTS> <CONNECTORS>

</CONNECTORS>

Components and Connectors.

<R-PORT-PROTOTYPE>

</R-PORT-PROTOTYPE>

<span id="page-79-1"></span>**9.3.3 Components**

<SW-COMPONENT-PROTOTYPE>

</L-2></DESC>

<DESC><L-2 L="EN">

<span id="page-79-0"></span>**9.3.2 Ports**

<SHORT-NAME>WiprWshr</SHORT-NAME>

... *(See Section [9.3.2\)](#page-79-0)*

... *(See Section [9.3.3\)](#page-79-1)*

... *(See Section [9.3.4\)](#page-80-0)*

81 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

The generator creates the short name of the delegation connector according to the

<TYPE-TREF

</TYPE-TREF> </SW-COMPONENT-PROTOTYPE>

example:

<span id="page-80-0"></span>**9.3.4 Connectors**

NAME>

rule defined below;

WiprWshrMgr

[Figure 72](#page-78-1) does not contain a hyperlink.

from the comma-separated list in row 2 (e.g. AG2).

DEST="COMPOSITION-SW-COMPONENT-TYPE"

Via a **TYPE-TREF**, the component prototype references a composition type, which is generated according to the prototype definition, because the cell AB1 shown in

In case of multiple instances, such a description will be generated for each instance

Another possibility to declare multiple instances can be achieved while defining the same component more than once with different prototype names like in the following

**Figure 73: Multiple instance with one instance per column**

Information about connectors is taken from the connector matrix beginning in Cell Z8 (not visible in [Figure 72](#page-78-1) as the rows 8-34 are hidden). A connection can be declared with the value X or a specific short name itself. Special values like empty cells or the

**Delegation Connectors** are created for each X in the blue columns that has the same direction as the X in the yellow column, e.g. the X's in cells AA35 and AC35 in

<SHORT-NAME>WipgSpdIntlFromHmiToWipgSpdIntlFromHmiOfWiprWshrMgr</SHORT-

<CONTEXT-COMPONENT-REF DEST="SW-COMPONENT-PROTOTYPE"

BASE="SwComponentTypes">WiprWshr/WiprWshrMgr</CONTEXT-COMPONENT-REF> <TARGET-R-PORT-REF DEST="R-PORT-PROTOTYPE" BASE="SwComponentTypes">WiprWshrMgr/WipgSpdIntlFromHmi</TARGET-R-PORT-REF>

BASE="SwComponentTypes">WiprWshr/WipgSpdIntlFromHmi</OUTER-PORT-REF>

<outerPortName>To<innerPortName>Of<InnerComponentPrototypeName>

literal "N/A" won't establish a connector. Connectors are defined as follows:

[Figure 72](#page-78-1) will result in the following delegation connector:

<R-PORT-IN-COMPOSITION-INSTANCE-REF>

</R-PORT-IN-COMPOSITION-INSTANCE-REF>

<OUTER-PORT-REF DEST="R-PORT-PROTOTYPE"

<DELEGATION-SW-CONNECTOR>

<INNER-PORT-IREF>

</INNER-PORT-IREF>

</DELEGATION-SW-CONNECTOR>

BASE="SwComponentTypes">

82 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

In the above example <outerPortName> is WipgSpdIntlFromHmi, <innerPortName> is WipgSpdIntlFromHmi, and <InnerComponentPrototypeName> is WiprWshrMgr. Therefore, the short name of the delegation connector shown above is

The inner port references the port from the component prototype found in the blue column using an instance reference (see Section [9.2.3\)](#page-75-1). Note, that the context of the IREF is the component prototype **WiprWshrMgr** inside the composition **WiprWshr**, while the target port references the component type **WiprWshrMgr** in the general package for all composition types SwComponentTypes, thus the different path prefixes. The outer port references the port from the yellow column, belonging to the

**Assembly Connectors** are created for each required port (mark in the R-column) and the corresponding P-Port of internal component prototypes from the connector

NAME>ActvnOfWshngCmdOfWshrFrntOfWiprWshrMgrToActvnOfWshngCmdOfWshrFrnt</SHORT-

BASE="SwComponentTypes">WiprWshrMgr/ActvnOfWshngCmdOfWshrFrnt</TARGET-P-PORT-

<!-- sheet=050108\_WiperWasher, row=43, p\_col=28, r\_col=48-->

<CONTEXT-COMPONENT-REF DEST="SW-COMPONENT-PROTOTYPE" BASE="SwComponentTypes">WiprWshr/WiprWshrMgr</CONTEXT-COMPONENT-REF>

<CONTEXT-COMPONENT-REF DEST="SW-COMPONENT-PROTOTYPE" BASE="SwComponentTypes">WiprWshr/WshrFrnt</CONTEXT-COMPONENT-REF>

As can be seen from the snippet, both ports are referenced via instance references.

The generator creates the name of the assembly connector according to the rule

In the context of the above example <P-Port-ShortName> is ActvnOfWshngCmdOfWshrFrnt, <P-Port-SW-C-Prototype-ShortName>, is WiprWshrMgr, <R-Port-ShortName> is ActvnOfWshngCmd, and <R-Port\_SW-C-Prototype-ShortName> is WshrFrnt. Therefore, name of the assembly connector is ActvnOfWshngCmdOfWshrFrntOfWiprWshrMgrToActvnOfWshngCmdOfWshrFrnt.

**Multiple Instantiation** is a particularity in this case. The name of the port WipgCmdFor[Wipr] (cell B49 in [Figure 72\)](#page-78-1) is expanded according to the instance names from the column referenced by **Wipr**. All components with this port that are not defined in the referenced column, have multiple ports according to all instance names, e.g. WipgCmdForWiprFrnt and WipgCmdForWiprRe for **WiprWshrMgr**, while

BASE="SwComponentTypes">Wshr/ActvnOfWshngCmd</TARGET-R-PORT-REF>

<P-Port-ShortName>Of<P-Port-SW-C-Prototype-ShortName>To<R-Port-

WipgSpdIntlFromHmi**To**WipgSpdIntlFromHmi**Of**WiprWshrMgr.

matrix, e.g. for cells AW43 and AB43 from [Figure 72:](#page-78-1)

<TARGET-P-PORT-REF DEST="P-PORT-PROTOTYPE"

<TARGET-R-PORT-REF DEST="R-PORT-PROTOTYPE"

ShortName>Of<R-Port-SW-C-Prototype-ShortName>

composition type **WiprWshr**.

<ASSEMBLY-SW-CONNECTOR>

<PROVIDER-IREF>

</PROVIDER-IREF> <REQUESTER-IREF>

</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR>

<SHORT-

NAME>

REF>

below;

83 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<SHORT-NAME NAME-PATTERN="{anyName}"> AbsCtrlIntvg</SHORT-NAME> <LONG-NAME><L-4 L="EN">ABS Control Intervening</L-4></LONG-NAME>

the name is contracted to **WipgCmd** for all components from the column providing

**Semantic Constraints:** To guarantee a semantically correct generation of the AUTOSAR XML, there may be at most one X in a P-column of the blue components. This means that the Application Interfaces will support the generation of the AUTOSAR XML even though the constraints are not met. The following snapshot

**Figure 74: Sheet 050108\_WiperWasher – Erroneously connected P-Port**

<span id="page-82-1"></span>As shown in [Figure 74](#page-82-1) there are two delegations specified (two P-Columns on blue background marked with X). As this represents an ambiguous definition of the port

Therefore, the existence of multiple X marks in P-Columns is considered a semantic

It is not in the scope of the AUTOSAR Application Interfaces to define complete system compositions. All software component composition types are defined in a package with category EXAMPLE and meant only as illustration of usage of the standardized elements. However, it is in the scope of the Application Interfaces to describe the roles that interfaces can play in compositions. This can be done using PortPrototypeBlueprints, which define potential ports of a component type and can carry more attributes to pre-define values for usages of the blueprint, e.g. an initial value. For details on PortPrototypeBlueprints see the Standardization Template [\[2\].](#page-101-5)

The PortPrototypeBlueprints are collected within a single package

<SHORT-NAME>PortPrototypeBlueprints\_Blueprint</SHORT-NAME>

prototype at composition it is considered a violation of the semantic constraint.

error. Please note, that a generation of XML is nevertheless possible.

**/AUTOSAR/AISpecification/PortPrototypeBlueprints\_Blueprint**:

<CATEGORY>BLUEPRINT</CATEGORY>

<PORT-PROTOTYPE-BLUEPRINT>

the instance iterator, i.e. the first column with **Wipr** in the first row.

shows what is considered a semantic error:

<span id="page-82-0"></span>**9.4 PortPrototypeBlueprints**

<AR-PACKAGE>

...

<REFERENCE-BASES>

 </REFERENCE-BASES> <ELEMENTS>

<DESC><L-2 L="EN"> Antilock Braking System's (ABS) control is

<SHORT-NAME NAME-PATTERN="{anyName}">AbsFlgActv</SHORT-NAME> <LONG-NAME><L-4 L="EN">AbsControlActive</L-4></LONG-NAME>

<DESC><L-2 L="EN">Anti Blocking Systems (ABS) control is active (at

<INTERFACE-REF DEST="SENDER-RECEIVER-INTERFACE"

<INTERFACE-REF DEST="SENDER-RECEIVER-INTERFACE"

Since the blueprint mechanism is meant as an aid for the creation of PortPrototypes the AUTOSAR XML also provides a mapping mechanism which describes the relation between a blueprint and a prototype. This mechanism allows decoupling of the PortPrototype from the blueprint without interfering with architectural requirements. The mapping is specified as a sequence of pairs as part of the package **/AUTOSAR/AISpecification/SwComponentTypes\_Example** like in the following

<SHORT-NAME>PortPrototypeBlueprintMappings</SHORT-NAME>

BASE="SwComponentTypes">Body/AbsCtrlIntvg</DERIVED-OBJECT-REF>

**/AUTOSAR/AISpecification/PortInterfaces\_Blueprint**. They are also part of

<BLUEPRINT-REF DEST="PORT-PROTOTYPE-BLUEPRINT" BASE="PortPrototypeBlueprints\_Blueprint">AbsCtrlIntvg</BLUEPRINT-REF> <DERIVED-OBJECT-REF DEST="P-PORT-PROTOTYPE" BASE="SwComponentTypes">Chassis/AbsCtrlIntvg</DERIVED-OBJECT-REF>

<BLUEPRINT-REF DEST="PORT-PROTOTYPE-BLUEPRINT" BASE="PortPrototypeBlueprints\_Blueprint">AbsCtrlIntvg</BLUEPRINT-REF>

<DERIVED-PORT-PROTOTYPE-REF DEST="R-PORT-PROTOTYPE"

The provided or required PortPrototype references a PortInterface defined in the AI Table's "06"-sheets, separated for Sender-Receiver- and Client-Server-Interfaces. Both sender-receiver-interfaces and client-server-interfaces are kept in the package

**/AUTOSAR/AISpecification/PortInterfaces\_Example**, but only as a copy of the blueprint so

[Figure 75](#page-84-1) shows one interface from the sender-receiver-interface table, which defines short-name, long-name, description and the contained data elements (the table is capable of capturing up to six data elements per SenderReceiverInterface).

active (at least one wheel)</DESC>

least one wheel)</DESC>

<BLUEPRINT-MAPPING-SET>

<BLUEPRINT-MAPS>

... </BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>

<span id="page-83-0"></span>**9.5 PortInterfaces**

<BLUEPRINT-MAPPING>

</BLUEPRINT-MAPPING> <BLUEPRINT-MAPPING>

</BLUEPRINT-MAPPING> <BLUEPRINT-MAPPING>

that they could be used for PortPrototypes.

The direction of the dataflow is defined by the port.

<span id="page-83-1"></span>**9.5.1 Sender-Receiver-Interface**

 ... </ELEMENTS>

</AR-PACKAGE>

example:

BASE="PortInterfaces">AbsCtrlIntvg1</INTERFACE-REF>

BASE="PortInterfaces">AbsCtrlIntvg1</INTERFACE-REF>

</PORT-PROTOTYPE-BLUEPRINT> <PORT-PROTOTYPE-BLUEPRINT>

</PORT-PROTOTYPE-BLUEPRINT>

84 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

85 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

merge all operations with the same interface short name into one interface.

The Blueprint and Derived element is represented in the above XML extract. This mapping shows that the package /AUTOSAR/AISpecification/PortInterfaces\_Blueprint provide the blueprint interfaces which are derived within the EXAMPLE categorized package

The information on queuing and signal qualifiers is currently not used for XML generation. The referenced type for each data element must be defined in the

[Figure 76](#page-85-0) shows one interface from the client-server-interface table, which defines short-name, long-name, description and the contained operations (one operation per row, the table is capable of capturing up to three arguments per operation) and will

**Figure 75: Structure of the sheet 06\_Interface\_DataElements**

 <LONG-NAME><L-4 L="EN">Wiping Speed Interval Request</L-4></LONG-NAME> <DESC><L-2 L="EN">Requests the interval speed. As long as a interval wipe sequence is requested the provided value of interval speed has to be

<span id="page-84-1"></span>The XML generator generates the following output for the above table row:

 <SHORT-NAME NAME-PATTERN="{anyName}">Req</SHORT-NAME> <TYPE-TREF DEST="APPLICATION-PRIMITIVE-DATA-TYPE" BASE="ApplicationDataTypes">WipgSpdIntl1</TYPE-TREF>

The corresponding BluprintMapping for the above interface is:

<BLUEPRINT-REF DEST="SENDER-RECEIVER-INTERFACE"

<SHORT-NAME>PortInterfaceBlueprintMappings</SHORT-NAME>

BASE="PortInterfaces\_Blueprint">WipgSpdIntlReq1</BLUEPRINT-REF> <DERIVED-OBJECT-REF DEST="SENDER-RECEIVER-INTERFACE" BASE="PortInterfaces">WipgSpdIntlReq1</DERIVED-OBJECT-REF>

<SHORT-NAME NAME-PATTERN="{anyName}">WipgSpdIntlReq1</SHORT-NAME>

<SENDER-RECEIVER-INTERFACE>

<IS-SERVICE>false</IS-SERVICE>

<VARIABLE-DATA-PROTOTYPE>

</VARIABLE-DATA-PROTOTYPE>

/AUTOSAR/AISpecification/PortInterfaces\_Example.

used.</L-2></DESC>

<DATA-ELEMENTS>

 </DATA-ELEMENTS> </SENDER-RECEIVER-INTERFACE>

<BLUEPRINT-MAPPING-SET>

<BLUEPRINT-MAPPING>

</BLUEPRINT-MAPPING>

<span id="page-84-0"></span>**9.5.2 Client-Server-Interface**

DataType sheets.

86 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 76: Structure of the sheet 06\_Interface\_ClientServer**

<LONG-NAME><L-4 L="EN">Transmission: Gear Ratio for a Given Gear</L-4></LONG-

 <SHORT-NAME NAME-PATTERN="{anyName}">GetTrsmRatGear</SHORT-NAME> <LONG-NAME><L-4 L="EN">Returns the Gear Ratio for a Given Gear</L-

<DESC><L-2 L="EN">Returns the gear ratio for a given gear</L-

 <SHORT-NAME NAME-PATTERN="{anyName}">Gear</SHORT-NAME> <LONG-NAME><L-4 L="EN">Gear for Which the Ratio Should Be

<DESC><L-2 L="EN">Gear for which the ratio should be

 <SHORT-NAME NAME-PATTERN="{anyName}">Rat</SHORT-NAME> <LONG-NAME><L-4 L="EN">Gear Ratio of Given Gear</L-

 <DESC><L-2 L="EN">Gear ratio of given gear</L-2></DESC> <TYPE-TREF DEST="APPLICATION-PRIMITIVE-DATA-TYPE"

<TYPE-TREF DEST="APPLICATION-PRIMITIVE-DATA-TYPE"

<DESC><L-2 L="EN">Returns the gear ratio for a given gear</L-2></DESC>

<span id="page-85-0"></span>The XML generator generates the following output for the above example:

<SHORT-NAME NAME-PATTERN="{anyName}">TrsmRatGear1</SHORT-NAME>

<CLIENT-SERVER-INTERFACE>

<OPERATIONS>

<ARGUMENTS>

Returned</L-4></LONG-NAME>

returned</L-2></DESC>

4></LONG-NAME>

4></LONG-NAME>

</ARGUMENTS>

</OPERATIONS>

</CLIENT-SERVER-OPERATION>

</CLIENT-SERVER-INTERFACE>

2></DESC>

 <INTRODUCTION>... </INTRODUCTION> <IS-SERVICE>false</IS-SERVICE>

<ARGUMENT-DATA-PROTOTYPE>

BASE="ApplicationDataTypes">Nr4</TYPE-TREF> <DIRECTION>IN</DIRECTION> </ARGUMENT-DATA-PROTOTYPE> <ARGUMENT-DATA-PROTOTYPE>

BASE="ApplicationDataTypes">Fac1</TYPE-TREF> <DIRECTION>OUT</DIRECTION> </ARGUMENT-DATA-PROTOTYPE>

<CLIENT-SERVER-OPERATION>

NAME>

87 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<DERIVED-OBJECT-REF DEST="DATA-CONSTR" BASE="DataConstrs">TrsmTyp1</DERIVED-

For details on the generation of description and introduction elements see Section

BlueprintMappingSets are used to establish a connection between a Blueprint and element derived from this Blueprint. This helps to trace back the respective Blueprint that was used to create this element. Blueprint Mapping Sets are used for different elements including PortPrototypeBlueprints, PortInterfaces, Application DataTypes,

**/AUTOSAR/AISpecification/BlueprintMappingSets\_Example**. The following xml provides an example for the Blueprint Mapping of the PortInterface and is equivalent

<SHORT-NAME>PortInterfaceBlueprintMappings</SHORT-NAME>

<BLUEPRINT-REF DEST="CLIENT-SERVER-INTERFACE"

</DERIVED-PORT-INTERFACE-REF>

</DERIVED-PORT-INTERFACE-REF>

Similarly for the DataConstraints the Blueprint Mapping is as under:

<SHORT-NAME>DataConstrBlueprintMappings</SHORT-NAME>

BASE="DataConstrs\_Blueprint">TrsmTyp1</BLUEPRINT-REF>

<DERIVED-OBJECT-REF DEST="CLIENT-SERVER-INTERFACE"

<BLUEPRINT-REF DEST="SENDER-RECEIVER-INTERFACE"

<DERIVED-OBJECT-REF DEST="SENDER-RECEIVER-INTERFACE"

This mapping shows that the package /AUTOSAR/AISpecification/PortInterfaces\_Blueprint provide the blueprint interfaces which are derived within the EXAMPLE categorized

TrsmRatGear1 </BLUEPRINT-REF>

TrsmRatGear1

[9.2.5.](#page-76-1)

<span id="page-86-0"></span>**9.6 Blueprint Mapping Sets**

etc. They are defined in the package

<BLUEPRINT-MAPPING-SET>

<BLUEPRINT-MAPPING>

 </BLUEPRINT-MAPPING> <BLUEPRINT-MAPPING>

</BLUEPRINT-MAPPING>

BASE="PortInterfaces\_Blueprint">

ALgt2 </BLUEPRINT-REF>

ALgt2

package /AUTOSAR/AISpecification/PortInterfaces\_Example.

<BLUEPRINT-REF DEST="DATA-CONSTR"

BASE="PortInterfaces\_Blueprint">

<BLUEPRINT-MAPS>

BASE="PortInterfaces">

BASE="PortInterfaces">

... </BLUEPRINT-MAPS>

</BLUEPRINT-MAPPING-SET>

<BLUEPRINT-MAPPING-SET>

OBJECT-REF>

...

 <BLUEPRINT-MAPS> <BLUEPRINT-MAPPING>

</BLUEPRINT-MAPPING>

 </BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>

for other elements.

88 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<SW-CALIBRATION-ACCESS>READ-ONLY</SW-CALIBRATION-ACCESS>

**Figure 77: Structure of the sheet 07\_DataTypes\_ContinuousValue** The following snippets define the integer datatype **Perc8**.The type element gives the name (short and long), description and uses the field "Minimal Bits Size recommended" to provide a recommended implementation type, as well as the Unit field for the unit reference. The references to computation method and data

 <SHORT-NAME NAME-PATTERN="{anyName}">Perc8</SHORT-NAME> <LONG-NAME><L-4 L="EN">Percent 8</L-4></LONG-NAME>

<COMPU-METHOD-REF DEST="COMPU-METHOD"

<DESC><L-2 L="EN">Generic data type for percent</L-2></DESC>

The interfaces reference DataTypes in data elements for sender-receiver interfaces and arguments for client-server interfaces. The DataTypes are defined in the sheets ["Sheet 07\\_DataTypes\\_ContinuousValue"](#page-56-0), ["Sheet 08\\_DataTypes\\_Enumeration"](#page-56-1),

**/AUTOSAR/AISpecification/ApplicationDataTypes\_Blueprint**. They are also part of **/AUTOSAR/AISpecification/ApplicationDataTypes\_Example**, but as a copy of

Application DataTypes define the data attributes which are needed from the application point of view, in order to exchange data between software components or

The AI Table does not standardize implementation DataTypes. For more details,

The continuous values need to be scaled to integer numbers; the XML generator creates three elements for a continuous type, the type element itself, which references a SwDataDefProps defining the scale and a data constraint defining the

between a software component and a measurement and calibration tool.

[Sheet 09\\_DataTypes\\_Array"](#page-58-0), "Sheet [11\\_DataTypes\\_Record"](#page-59-0).

the blueprint so that they could be used for PortInterfaces.

All DataTypes are kept in the package

<span id="page-87-1"></span>**9.7.1 Continuous Value Types**

limits of the integral values.

constraint are generated:

<APPLICATION-PRIMITIVE-DATA-TYPE>

<CATEGORY>VALUE</CATEGORY>

<SW-DATA-DEF-PROPS-VARIANTS>

<SW-DATA-DEF-PROPS-CONDITIONAL>

BASE="CompuMethods">Perc8</COMPU-METHOD-REF>

<SW-DATA-DEF-PROPS>

<span id="page-87-0"></span>**9.7 Data Types**

please refer [\[1\].](#page-101-4)

89 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<DATA-CONSTR-REF DEST="DATA-CONSTR"

/AUTOSAR/AISpecification/ApplicationDataTypes\_Example:

<SHORT-NAME>ApplicationDataTypeBlueprintMappings</SHORT-NAME>

BASE="ApplicationDataTypes">Perc8</DERIVED-OBJECT-REF>

 <BLUEPRINT-REF DEST="APPLICATION-PRIMITIVE-DATA-TYPE" BASE="ApplicationDataTypes\_Blueprint">**Perc8**</BLUEPRINT-REF> <DERIVED-OBJECT-REF DEST="APPLICATION-PRIMITIVE-DATA-TYPE"

 <BLUEPRINT-REF DEST="APPLICATION-PRIMITIVE-DATA-TYPE" BASE="ApplicationDataTypes\_Blueprint"

BASE="ApplicationDataTypes"

<DERIVED-OBJECT-REF DEST="APPLICATION-PRIMITIVE-DATA-TYPE"

<SHORT-NAME NAME-PATTERN="{anyName}">Perc8</SHORT-NAME>

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">-5</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">15</UPPER-LIMIT> <UNIT-REF DEST="UNIT" BASE="Units">Perc</UNIT-REF>

 <SW-INTENDED-RESOLUTION>0.00031</SW-INTENDED-RESOLUTION> <UNIT-REF DEST="UNIT" BASE="Units">Perc</UNIT-REF>

In addition, the corresponding Blueprint Mapping for the above datatype "Percent 8"

Computation methods are also defined as blueprints. BlueprintMapping for computation methods are also provided to help projects create actual Computation methods from the blueprints. The BlueprintMappings for Computation methods are grouped in the set CompuMethodBlueprintMappings in the package BlueprintMappingSets\_Example. The XML fragment below shows the

BASE="DataConstrs">Perc8</DATA-CONSTR-REF>

</SW-DATA-DEF-PROPS-CONDITIONAL>

</SW-DATA-DEF-PROPS-VARIANTS>

</APPLICATION-PRIMITIVE-DATA-TYPE>

<BLUEPRINT-MAPPING>

</BLUEPRINT-MAPPING>

BlueprintMapping for the CompuMethod Perc8.

</SW-DATA-DEF-PROPS>

can be found in the package

<BLUEPRINT-MAPS>

 </BLUEPRINT-MAPS> </BLUEPRINT-MAPPING-SET>

<BLUEPRINT-MAPPING>

Perc8

Perc8

</BLUEPRINT-MAPPING>

**<**DATA-CONSTR>

</DATA-CONSTR>

</BLUEPRINT-REF>

</DERIVED-OBJECT-REF>

<DATA-CONSTR-RULES> <DATA-CONSTR-RULE>

 </PHYS-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES>

The data constraints belong to the package

/AUTOSAR/AISpecification/DataConstrs\_Blueprint.

<PHYS-CONSTRS>

>

>

<BLUEPRINT-MAPPING-SET>

...

90 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

For Float generic dataconstrs for [-INF,+INF]

will be chosen based on naming rules)

<SHORT-NAME NAME-PATTERN="{anyName}">FloatDataRange</SHORT-NAME> (the name

\*\*\*<UNIT-REF BASE="Units" DEST="UNIT">MtrPerSecSqd</UNIT-REF>\*\*\* (no

The data constraints for the lower and upper limit for signed ranges are calculated

These lowerLimit and upperLimit are then used for calculation of minimum required

Therefore the minimal recommended bit size is [20/0.00031 = 64516] and hence 'Uint16'. *Please note that the 'minimal recommended bit size' is only used as* 

The Computation methods belong to the package

<LOWER-LIMIT INTERVAL-TYPE="CLOSED">-5</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">15</UPPER-LIMIT>

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">-INF</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">+INF</UPPER-LIMIT>

lowerLimit = Round((phys\_lower\_limit - offset) / factor) upperLimit = Round((phys\_upper\_limit - offset) / factor)

upperLimit = Round((phys\_lower\_limit - offset) / factor) + Round((phys\_upper\_limit - offset) / factor)

*information for the specification period and will not be standardised*

<SHORT-NAME NAME-PATTERN="{anyName}">Perc8</SHORT-NAME> <LONG-NAME><L-4 L="EN">Percent 8</L-4></LONG-NAME>

<UNIT-REF DEST="UNIT" BASE="Units">Perc</UNIT-REF>

<COMPU-RATIONAL-COEFFS> <COMPU-NUMERATOR> <V>5</V> <V>1</V> </COMPU-NUMERATOR> <COMPU-DENOMINATOR> <V>0.00031</V> </COMPU-DENOMINATOR> </COMPU-RATIONAL-COEFFS>

<DESC><L-2 L="EN">Generic data type for percent</L-2></DESC>

For unsigned ranges the below mentioned formulae are used:

<DATA-CONSTR>

unit required)

</DATA-CONSTR>

lowerLimit = 0

+ 1

<COMPU-METHOD>

 <DATA-CONSTR-RULES> <DATA-CONSTR-RULE> <PHYS-CONSTRS>

 </PHYS-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES>

using to the below mentioned formulae:

bits to represent the entire signal range. In the above model element (Perc8)

Range = [15 – (-5) =20], Resolution = 0.00031

<CATEGORY>LINEAR</CATEGORY>

<COMPU-SCALE>

</COMPU-SCALE>

</COMPU-SCALES> </COMPU-PHYS-TO-INTERNAL>

</COMPU-METHOD>

<COMPU-PHYS-TO-INTERNAL> <COMPU-SCALES>

/AUTOSAR/AISpecification/CompuMethods\_Blueprint.

91 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

In certain cases the specification of application data types that can be implemented

One of the main differences to fixed point representation (integer) is, that for floating point representation there is no fixed resolution. The resolution for small values is better than for large values. In AUTOSAR, however, it is only possible to give one fixed value for the swIntentedResoultion. Therefore, it was decided to specify the best case resolution of a single float for swIntentedResolution, which is "0.0000001". Consequently, all data types, which are intended to be implemented as float, have

The following xml extract for "Pressure 7" marked for usage as "float" is shown.

<DESC><L-2 L="EN">Generic data type for pressure</L-2></DESC>

<P><L-1 L="EN">Examples for usage: ambient air pressure, particulate filter

<P><L-1 L="EN">**Remark: use for floating point implementation** </L-1></P>

<SW-CALIBRATION-ACCESS>READ-ONLY</SW-CALIBRATION-ACCESS>

<SW-INTENDED-RESOLUTION>**0.0000001**</SW-INTENDED-RESOLUTION>

As no conversion between physical value and internal representation is necessary for

float, the compu method for these kinds of data types defines a 1:1 relationship between physical and internal value. For this reason the category of such a compu

Additionally, generic compu methods are used in this case. As all compu methods that define a 1:1 relationship are identical for a given unit, only one 1:1 compu method per unit is defined. This compu method has the ShortName <short name of

To be generic, these compu methods are also defined without any limits

<SHORT-NAME NAME-PATTERN="{anyName}">KelvinIdentcl</SHORT-NAME>

<UNIT-REF DEST="UNIT" BASE="Units">Pa</UNIT-REF>

 <SHORT-NAME NAME-PATTERN="{anyName}">P7</SHORT-NAME> <LONG-NAME><L-4 L="EN">**Pressure 7**</L-4></LONG-NAME>

<COMPU-METHOD-REF DEST="COMPU-METHOD"

as floating point data types (float) is also desired. Reasons could be to avoid resource consuming conversions between physical and internal values (for float,

physical and internal value are identical) or to achieve a higher resolution.

Such datatypes are marked with an "x" in the column "Is float".

this value specified as swIntentedResolution.

<APPLICATION-PRIMITIVE-DATA-TYPE>

<SW-DATA-DEF-PROPS>

BASE="DataConstrs">P7</DATA-CONSTR-REF>

 </SW-DATA-DEF-PROPS> </APPLICATION-PRIMITIVE-DATA-TYPE>

method is "IDENTICAL" (instead of "LINEAR").

<L-4 L="EN">Kelvin Identical</L-4>

unit> + Identcl (**PaIdentcl** in this case).

i.e. from (*–inf* to *+inf*)

<COMPU-METHOD>

<LONG-NAME>

</LONG-NAME>

<INTRODUCTION>

</INTRODUCTION>

<CATEGORY>VALUE</CATEGORY>

differential pressure, fuel pressure </L-1></P>

 <SW-DATA-DEF-PROPS-VARIANTS> <SW-DATA-DEF-PROPS-CONDITIONAL>

BASE="CompuMethods">**PaIdentcl**</COMPU-METHOD-REF> <DATA-CONSTR-REF DEST="DATA-CONSTR"

 </SW-DATA-DEF-PROPS-CONDITIONAL> </SW-DATA-DEF-PROPS-VARIANTS>

92 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<DESC/>

</COMPU-METHOD>

<span id="page-91-0"></span>**9.7.2 Enumeration Types**

<CATEGORY>IDENTICAL</CATEGORY>

the base type, also reflecting the count of literals.

<APPLICATION-PRIMITIVE-DATA-TYPE>

types on value 5 - 15</L-2></DESC> <CATEGORY>VALUE</CATEGORY>

<SW-DATA-DEF-PROPS-VARIANTS>

BASE="CompuMethods">TrsmTyp1</COMPU-METHOD-REF>

BASE="DataConstrs">TrsmTyp1</DATA-CONSTR-REF>

</SW-DATA-DEF-PROPS-VARIANTS>

<SW-DATA-DEF-PROPS>

BASE="Units">NoUnit</UNIT-REF>

</SW-DATA-DEF-PROPS> </APPLICATION-PRIMITIVE-DATA-TYPE>

<BLUEPRINT-MAPPING>

 TrsmTyp1 </BLUEPRINT-REF>

TrsmTyp1

</BLUEPRINT-MAPPING>

</DERIVED-OBJECT-REF>

DataType.

>

>

<UNIT-REF BASE="Units" DEST="UNIT">Kelvin</UNIT-REF>

**Figure 78: Structure of the sheet 08\_DataTypes\_Enumeration** All (consecutive) lines from the table with the same Data Type Name are contained by one enumeration type. The type references a computation method defining the literals, whose size is computed from the count of literals, and a data constraint for

Note: The tag <CATEGORY> </CATEGORY> will contain either "BOOLEAN" or "VALUE"

<COMPU-METHOD-REF DEST="COMPU-METHOD"

The XML fragment below shows the BlueprintMapping for the Enumeration

<DATA-CONSTR-REF DEST="DATA-CONSTR"

<DESC><L-2 L="EN">Information on standard transmission. Other transmission

<SW-CALIBRATION-ACCESS>READ-ONLY</SW-CALIBRATION-ACCESS>

depending on whether the column "is boolean" is marked with an 'x' or not.

 <SHORT-NAME NAME-PATTERN="{anyName}">TrsmTyp1</SHORT-NAME> <LONG-NAME><L-4 L="EN">Transmission Type</L-4></LONG-NAME>

<SW-DATA-DEF-PROPS-CONDITIONAL>

<UNIT-REF DEST="UNIT"

</SW-DATA-DEF-PROPS-CONDITIONAL>

 <BLUEPRINT-REF DEST="APPLICATION-PRIMITIVE-DATA-TYPE" BASE="ApplicationDataTypes\_Blueprint"

BASE="ApplicationDataTypes"

<DERIVED-OBJECT-REF DEST="APPLICATION-PRIMITIVE-DATA-TYPE"

93 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

The data constraints limit the use of the base type to the really needed values and

they belong to the package /AUTOSAR/AISpecification/DataConstrs\_Blueprint.

The literals of the enumeration type are encoded in a computation method, with one COMPU-SCALE for each literal. Descriptions of the literals are not parsed into multiple elements as described in Section [9.2.5.](#page-76-1) The long name of the computation method is

The Computation methods belong to the package

<DESC><L-2 L="EN">0 = Mt (manual transmission)</L-2></DESC>

<DESC><L-2 L="EN">1 = At (automatic transmission)</L-2></DESC>

<DESC><L-2 L="EN">2 = Amt (direct shift/ automated Mt)</L-2></DESC>

<DESC><L-2 L="EN">3 = Cvt (continuously variable transmission)</L-

<DESC><L-2 L="EN">4 = Dct (twin-clutch gearbox or dual or double

<SHORT-NAME NAME-PATTERN="{anyName}">TrsmTyp1</SHORT-NAME> <LONG-NAME><L-4 L="EN">Transmission Type</L-4></LONG-NAME>

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">0</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">0</UPPER-LIMIT>

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">1</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">1</UPPER-LIMIT>

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">2</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">2</UPPER-LIMIT>

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">3</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">3</UPPER-LIMIT>

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">4</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">4</UPPER-LIMIT> <COMPU-CONST><VT>Dct</VT></COMPU-CONST>

<COMPU-CONST><VT>Mt</VT></COMPU-CONST>

<COMPU-CONST><VT>At</VT></COMPU-CONST>

<COMPU-CONST><VT>Amt</VT></COMPU-CONST>

<COMPU-CONST><VT>Cvt</VT></COMPU-CONST>

<SHORT-NAME NAME-PATTERN="{anyName}">TrsmTyp1</SHORT-NAME>

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">0</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">4</UPPER-LIMIT>

copied from its respective data type's long name.

 <CATEGORY>TEXTTABLE</CATEGORY> <COMPU-INTERNAL-TO-PHYS> <COMPU-SCALES>

<COMPU-SCALE>

</COMPU-SCALE>

<COMPU-SCALE>

 </COMPU-SCALE> <COMPU-SCALE>

 </COMPU-SCALE> <COMPU-SCALE>

 </COMPU-SCALE> <COMPU-SCALE>

 </COMPU-SCALE> </COMPU-SCALES> </COMPU-INTERNAL-TO-PHYS>

</COMPU-METHOD>

 <DATA-CONSTR-RULES> <DATA-CONSTR-RULE> <INTERNAL-CONSTRS>

 </INTERNAL-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES>

<DATA-CONSTR>

</DATA-CONSTR>

clutch transmission (Dct))</L-2></DESC>

2></DESC>

<COMPU-METHOD>

/AUTOSAR/AISpecification/CompuMethods\_Blueprint.

94 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

The BlueprintMapping for the array DataType is as shown in the XML fragment

<span id="page-93-1"></span>**Figure 79: Structure of the sheet 09\_DataTypes\_Array** The XML generation is straightforward from the table entries, e.g. the XML for row 5

 <SHORT-NAME NAME-PATTERN="{anyName}">TirePPerWhl1</SHORT-NAME> <LONG-NAME><L-4 L="EN">Tire Pressure per Wheel 1</L-4></LONG-NAME>

 <ITEM><P><L-1 L="EN"> Index 0 = Front Left </L-1></P></ITEM> <ITEM><P><L-1 L="EN"> Index 1 = Front Right </L-1></P></ITEM> <ITEM><P><L-1 L="EN"> Index 2 = Rear Left </L-1></P></ITEM> <ITEM><P><L-1 L="EN"> Index 3 = Rear Right </L-1></P></ITEM> <ITEM><P><L-1 L="EN"> Index 4 = Spare Wheel </L-1></P></ITEM>

<SW-CALIBRATION-ACCESS>READ-ONLY</SW-CALIBRATION-ACCESS>

<TYPE-TREF DEST="APPLICATION-PRIMITIVE-DATA-TYPE"

<BLUEPRINT-REF DEST="APPLICATION-ARRAY-DATA-TYPE"

BASE="ApplicationDataTypes\_Blueprint"

 <ARRAY-SIZE-SEMANTICS>FIXED-SIZE</ARRAY-SIZE-SEMANTICS> <MAX-NUMBER-OF-ELEMENTS>5</MAX-NUMBER-OF-ELEMENTS>

<SHORT-NAME NAME-PATTERN="{anyName}">TirePPerWhl1</SHORT-NAME>

<DESC><L-2 L="EN">Tire pressures at wheels.</L-2></DESC>

<span id="page-93-0"></span>**9.7.3 Array Types**

from [Figure 79](#page-93-1) would be:

<INTRODUCTION>

</LIST>

 </INTRODUCTION> <SW-DATA-DEF-PROPS>

</SW-DATA-DEF-PROPS>

</APPLICATION-ARRAY-DATA-TYPE>

<ELEMENT>

</ELEMENT>

<BLUEPRINT-MAPPING>

>

below.

<APPLICATION-ARRAY-DATA-TYPE>

<CATEGORY>ARRAY</CATEGORY>

 <SW-DATA-DEF-PROPS-VARIANTS> <SW-DATA-DEF-PROPS-CONDITIONAL>

 </SW-DATA-DEF-PROPS-CONDITIONAL> </SW-DATA-DEF-PROPS-VARIANTS>

BASE="ApplicationDataTypes">P1</TYPE-TREF>

<LIST TYPE="UNNUMBER">

<P><L-1 L="EN">Convention is: </L-1></P>

95 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<SHORT-NAME NAME-PATTERN="{anyName}">Lock</SHORT-NAME>

<SHORT-NAME NAME-PATTERN="{anyName}">Diagc</SHORT-NAME>

<TYPE-TREF DEST="APPLICATION-PRIMITIVE-DATA-TYPE"

<TYPE-TREF DEST="APPLICATION-PRIMITIVE-DATA-TYPE"

<span id="page-94-1"></span>**Figure 80: Structure of the sheet 11\_DataTypes\_Record** As with enumeration types, all consecutive lines with the same record type name are included in one record type, with one line for each record element. E.g. rows 6 and 7

<DESC><L-2 L="EN">Diagnostic of the status of the locking. States if the

<SW-CALIBRATION-ACCESS>READ-ONLY</SW-CALIBRATION-ACCESS>

<SHORT-NAME NAME-PATTERN="{anyName}">DiagcLock1</SHORT-NAME>

<LONG-NAME><L-4 L="EN">Diagnostic Lock</L-4></LONG-NAME>

<SW-DATA-DEF-PROPS-CONDITIONAL>

 TirePPerWhl1 </BLUEPRINT-REF>

 TirePPerWhl1 </DERIVED-OBJECT-REF>

Descriptions are parsed according to Section [9.2.5.](#page-76-1)

from [Figure 80](#page-94-1) will result in the following XML.

lock is working or not.</L-2></DESC> <CATEGORY>STRUCTURE</CATEGORY>

</SW-DATA-DEF-PROPS-VARIANTS>

 </APPLICATION-RECORD-ELEMENT> <APPLICATION-RECORD-ELEMENT>

<SW-DATA-DEF-PROPS-VARIANTS>

</SW-DATA-DEF-PROPS-CONDITIONAL>

<APPLICATION-RECORD-ELEMENT>

BASE="ApplicationDataTypes">OnOff1</TYPE-TREF>

BASE="ApplicationDataTypes">LockActvn1</TYPE-TREF>

<APPLICATION-RECORD-DATA-TYPE>

<SW-DATA-DEF-PROPS>

</SW-DATA-DEF-PROPS>

<ELEMENTS>

</BLUEPRINT-MAPPING>

>

<span id="page-94-0"></span>**9.7.4 Record Types**

 <DERIVED-OBJECT-REF DEST="APPLICATION-ARRAY-DATA-TYPE" BASE="ApplicationDataTypes"

96 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 81: Structure of the sheet 13\_Units**

</APPLICATION-RECORD-ELEMENT>

BlueprintMapping for Record Data Type is as shown below.

 <BLUEPRINT-REF DEST="APPLICATION-RECORD-DATA-TYPE" BASE="ApplicationDataTypes\_Blueprint"

 <DERIVED-OBJECT-REF DEST="APPLICATION-RECORD-DATA-TYPE" BASE="ApplicationDataTypes"

<SHORT-NAME NAME-PATTERN="{anyName}">T6</SHORT-NAME>

<L-2 L="EN">Generic data type for temperature</L-2>

<L-1 L="EN">Examples for usage: glow plugs temperature, oil

 <SW-CALIBRATION-ACCESS>READ-ONLY</SW-CALIBRATION-ACCESS> <COMPU-METHOD-REF BASE="CompuMethods" DEST="COMPU-

<DATA-CONSTR-REF BASE="DataConstrs" DEST="DATA-CONSTR">

 <SW-INTENDED-RESOLUTION>0.0000001</SW-INTENDED-RESOLUTION> <UNIT-REF BASE="Units" DEST="UNIT">Kelvin</UNIT-REF>

<CATEGORY>VALUE</CATEGORY>

temperature, environment temperature, temperature differences

</APPLICATION-RECORD-DATA-TYPE>

</ELEMENTS>

>

>

<span id="page-95-0"></span>**9.7.5 Float Types**

<BLUEPRINT-MAPPING>

 DiagcLock1 </BLUEPRINT-REF>

DiagcLock1

</BLUEPRINT-MAPPING>

<LONG-NAME>

</LONG-NAME>

</DESC>

<P>

</P>

<span id="page-95-1"></span>**9.8 Units**

</INTRODUCTION>

FloatDatarange </DATA-CONSTR-REF>

</DERIVED-OBJECT-REF>

Descriptions are parsed according to Section [9.2.5.](#page-76-1)

Datatype definition for float representation as follow

<L-4 L="EN">Temperature 6</L-4>

<INTRODUCTION>

Remark: use for floating point implementation</L-1>

 <SW-DATA-DEF-PROPS-VARIANTS> <SW-DATA-DEF-PROPS-CONDITIONAL>

METHOD">KelvinIdentcl</COMPU-METHOD-REF>

</SW-DATA-DEF-PROPS>

<SW-DATA-DEF-PROPS>

 </SW-DATA-DEF-PROPS-CONDITIONAL> </SW-DATA-DEF-PROPS-VARIANTS>

</APPLICATION-PRIMITIVE-DATA-TYPE>

<APPLICATION-PRIMITIVE-DATA-TYPE>

<DESC>

97 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

The Units belong to the package /AUTOSAR/AISpecification/Units. The generated XML is derived from the table entries straight-forward according to the following example. The Physical Dimensions are also generated in the XML and referenced to the relevant Units. The short name of the Physical Dimensions are derived according

Long names are constructed similar to short names only that the full words are used

The Unit KiloGr refers to the physical dimension of M1, which is represented in XML

The Life Cycle information is added in the column "Life Cycle State" of the AI excel

table as shown below alongwith the alternative to be used and expiry date.

(Ex: Length, Mass, Time, Amount of Substance etc). The long names for the

For dimensionless Units a PhysicalDimension "NoDimension" will be used.

Usage of already existing keyword abbreviations

Short names are created as concatenation of the dimensions.

 <LONG-NAME><L-4 L="EN">Kilo Gram</L-4></LONG-NAME> <DESC><L-2 L="EN">SI base unit of mass</L-2></DESC>

<PHYSICAL-DIMENSION-REF DEST="PHYSICAL-DIMENSION"

<LONG-NAME><L-4 L="EN">Mass 1</L-4></LONG-NAME>

to the rules below

 Ti for time M for mass

Len for length

<UNIT>

</UNIT>

as below.

 I for electrical current Cd for luminous intensity

 Mol for amount of substance T for thermodynamic temperature

negative units shall use '-' instead of Negative

<SHORT-NAME>KiloGr</SHORT-NAME>

<DISPLAY-NAME>kg</DISPLAY-NAME> <FACTOR-SI-TO-UNIT>1</FACTOR-SI-TO-UNIT>

BASE="PhysicalDimensions">

</PHYSICAL-DIMENSION-REF>

<SHORT-NAME>M1</SHORT-NAME>

M1

<PHYSICAL-DIMENSION>

<span id="page-96-0"></span>**9.9 Life Cycle State**

 <MASS-EXP>1</MASS-EXP> </PHYSICAL-DIMENSION>

Neg for negative values

98 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 82: Life Cycle State definition in Excel table**

The Life Cycle State of these elements in AI table is output in the XML file

There shall be one Life Cycle info set per model element grouped under the

and the DEFAULT-LC-STATE-REF points to "obsolete" as seen below.

respective categories under the **LifeCycleInfoSets** . The Obsolete elements under each category is labeled <category>Obslt (e.g KeywordObslt, ApplDataTypObslt, DataConstrObslt, CompuMethodObslt, PortIfObslt, PortPrototypeBlueprintObslt). Both the spellings "obsolete" and "Obsolete" are recognized by the XML generator

For the above example, the PortPrototype element **EngSpdGrdt** is set to Obsolete under the BASE "PortPrototypeBlueprints" as seen in the XML extract below.

The Comment and Use Instead columns translates to the REMARK and USE-

xsi:schemaLocation="http://autosar.org/schema/r4.0 AUTOSAR\_4-1-1.xsd"

<USED-LANGUAGES><L-10 L="EN" xml:space="default">English</L-10></USED-

The PERIOD-BEGIN is used describe the expiry date of the element (R4.1.1 in the above case) i.e. the fist AUTOSAR release for which the respective element was set

AUTOSAR\_MOD\_AISpecification\_Standard\_LifeCycle.arxml

INSTEAD sections respectively in the XML description.

xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"

<LONG-NAME><L-4 L="EN">AUTOSAR</L-4></LONG-NAME>

<SHORT-NAME>AISpecification</SHORT-NAME>

<CATEGORY>STANDARD</CATEGORY>

<ELEMENTS>

<SHORT-NAME>**PortPrototypeBlueprintObslt**</SHORT-NAME>

<SHORT-NAME>**LifeCycleInfoSets**</SHORT-NAME>

<REFERENCE-BASES>

<?xml version="1.0" encoding="UTF-8"?>

<LANGUAGE>EN</LANGUAGE>

xmlns="http://autosar.org/schema/r4.0"

<SHORT-NAME>AUTOSAR</SHORT-NAME>

to "obsolete".

<ADMIN-DATA>

 </ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>

 <AR-PACKAGES> <AR-PACKAGE>

 <AR-PACKAGES> <AR-PACKAGE>

<LIFE-CYCLE-INFO-SET>

<AUTOSAR

LANGUAGES>

>

………

99 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

**Figure 83: Life Cycle State definition (Multiple entries)**

<DEFAULT-LC-STATE-REF DEST="LIFE-CYCLE-STATE"

 <LC-OBJECT-REF DEST="PORT-PROTOTYPE-BLUEPRINT" BASE="PortPrototypeBlueprints">**EngSpdGrdt**</LC-OBJECT-REF>

STATE-REF>

<LIFE-CYCLE-INFO>

<PERIOD-BEGIN>

</PERIOD-BEGIN>

use short name of providers.</L-1></P>

<USE-INSTEAD-REFS>

</USE-INSTEAD-REFS>

</LIFE-CYCLE-INFO-SET>

 </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>

<REMARK>

</REMARK>

</LIFE-CYCLE-INFO>

………

………

</AUTOSAR>

BlueprintMappings.

Figure below)

BASE="LifeCycleStateDefinitionGroups">AutosarLifeCycleStates/obsolete</DEFAULT-LC-

<AR-RELEASE-VERSION>4.1.1</AR-RELEASE-VERSION>

<USED-LIFE-CYCLE-STATE-DEFINITION-GROUP-REF DEST="LIFE-CYCLE-

BASE="LifeCycleStateDefinitionGroups">AutosarLifeCycleStates</US

<P><L-1 L="EN">Port short names consolidation: receivers should

ED-LIFE-CYCLE-STATE-DEFINITION-GROUP-REF>

Similarly the Life Cycle state of other elements (e.g PortInterfaces, Keywords,etc..)

CompuMethods are marked obsolete if they are linked to obsolete datatype. The PortPrototypeBlueprints are also marked as obsolete if marked in 05\_Sheets. The

In certain cases, there may be multiple entries under the attribute "Use Instead" (see

are also generated in the XML and the corresponding BASE is referenced. Additionally, DataConstrs are handled in scope of PrimitiveDataTypes. The

elements marked Obsolete will not appear in the Examples package or

<USE-INSTEAD-REF DEST="PORT-PROTOTYPE-BLUEPRINT"

STATE-DEFINITION-GROUP"

</ELEMENTS>

BASE="PortPrototypeBlueprints">**EngNGrdt**</USE-INSTEAD-REF>

100 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

For such situations, the entries are separated using a comma (,) in the "Use Instead" column. In the above example the Keyword Short Name"Wind" is rendered Obsolete for "Windscreen" and instead needs to be contructed from the abbreviations for

<LC-OBJECT-REF DEST="KEYWORD" BASE="KeywordSets">KeywordList/Wind</LC-

 <P><L-1 L="EN">correction according naming rules, To use Windscreen, please build the short name of the keyword abbreviations of Wind and

The View information can be added for a model element as described in the Chapter

To implement the view concept in the AI Excel Table a column to all port sheets (05\*

AUTOSAR\_MOD\_AISpecification\_Collection\_*<view>*\_Blueprint.arxml file

Truck (Truck), Body (Body), Pt (Powertrain), Chassis (Chassis), OccptPedSfty

(Occupant and Pedestrian Safety), MmedTelmHmi (Multimedia Telematics and HMI)

The AI table macro generates a collection marked with REF-ALL. This collection only contains the elements that are specified for this view within the AI Table, i.e. mainly

In a second step a collection marked with REF-NONE will be created. Therefore, the generated ARXML file containing the collection marked with REF-ALL needs to be stored and an additional automated job needs to run. It uses the collection with the attribute REF-ALL to build the collection with the attribute REF-NONE. That means for all elements included in the collection, the referenced elements will also be added

In this way the collection with the attribute REF-NONE will be built and put into the same package within the same ARXML file. Afterwards the new file will be stored

The collection for REF-NONE contains the elements, that are specified to belong to

this view plus all derived elements, e.g. if a PortPrototypeBlueprint (**DoorSts**)

"Wind" and "Screen" (Scrn) respectively.

<USE-INSTEAD-REF DEST="KEYWORD"

<USE-INSTEAD-REF DEST="KEYWORD"

Sheets), to all data type sheets is added.

The following views are used (ShortName/longName):

<LIFE-CYCLE-INFO>

 </PERIOD-BEGIN> <REMARK>

Screen.</L-1></P> </REMARK>

<span id="page-99-0"></span>**9.10Views**

View Concept.

<USE-INSTEAD-REFS>

 </USE-INSTEAD-REFS> </LIFE-CYCLE-INFO>

The Views shall be output as

PortPrototpyeBlueprints.

back again.

in case they are not yet included.

OBJECT-REF> <PERIOD-BEGIN>

The corresponding XML extract results as follows:

<AR-RELEASE-VERSION>4.1.1</AR-RELEASE-VERSION>

BASE="KeywordSets">KeywordList/**Wind1**</USE-INSTEAD-REF>

BASE="KeywordSets">KeywordList/**Scrn**</USE-INSTEAD-REF>

<AUTO-COLLECT>**REF-NONE**</AUTO-COLLECT>

<AUTO-COLLECT>**REF-ALL**</AUTO-COLLECT>

101 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

belongs to a certain view also the respective PortInterface, the DataTypes etc.

A comma-separated list of views is resolved into entries for individual views in the

The category of the view shall be "SET" and Element role shall be

<SHORT-NAME>AISpecification</SHORT-NAME>

<CATEGORY>BLUEPRINT</CATEGORY>

<COLLECTION>

 <ELEMENT-REFS> <ELEMENT-REF DEST="PORT-PROTOTYPE-BLUEPRINT" BASE="PortPrototypeBlueprints">**DoorSts**</ELEMENT-REF>

BASE="CompuMethods">DoorSts1</ELEMENT-REF>

<COLLECTION>

 <ELEMENT-REFS> <ELEMENT-REF DEST="PORT-PROTOTYPE-BLUEPRINT"

 </ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>

BASE="PortPrototypeBlueprints">DoorSts</ELEMENT-REF>

BASE="Units">NoUnit</ELEMENT-REF>

BASE="DataConstrs">DoorSts1</ELEMENT-REF>

INTERFACE" BASE="PortInterfaces">DoorSts1</ELEMENT-REF>

BASE="PhysicalDimensions">NoDimension</ELEMENT-REF>

<SHORT-NAME>Collections\_Blueprint</SHORT-NAME>

 <SHORT-NAME>**Body**</SHORT-NAME> <CATEGORY>SET</CATEGORY>

<ELEMENTS>

<ELEMENT-ROLE>PART\_OF\_SUBSET</ELEMENT-ROLE>

<ELEMENT-REF DEST="PHYSICAL-DIMENSION"

</ELEMENT-REFS>

<ELEMENT-ROLE>PART\_OF\_SUBSET</ELEMENT-ROLE>

 </ELEMENT-REFS> </COLLECTION>

</COLLECTION>

<SHORT-NAME>**BodyRefAll**</SHORT-NAME>

<ELEMENT-REF DEST="SENDER-RECEIVER-

 <ELEMENT-REF DEST="APPLICATION-PRIMITIVE-DATA-TYPE" BASE="ApplicationDataTypes">DoorSts1</ELEMENT-REF> <ELEMENT-REF DEST="COMPU-METHOD"

<ELEMENT-REF DEST="UNIT"

<ELEMENT-REF DEST="DATA-CONSTR"

<CATEGORY>SET</CATEGORY>

belonging to this collection is listed as well.

list. For each view, an arxml output file is created.

Hence, the XML generator output is as under:

"PART\_OF\_SUBSET".

<AR-PACKAGES>

…….

……

…………

</AR-PACKAGES>

<AR-PACKAGE>

 <AR-PACKAGES> <AR-PACKAGE>

102 of 102 Document ID 442: AUTOSAR\_EXP\_AIUserGuide - AUTOSAR confidential -

<span id="page-101-0"></span>**10 References**

<span id="page-101-1"></span>**10.1Standard documents**

<span id="page-101-16"></span><span id="page-101-5"></span>**[2]** Standardization Template **[3]** AUTOSAR XML schema

<span id="page-101-8"></span>**[4]** Generic Structure Template

<span id="page-101-2"></span>**10.2Auxiliary documents** 

<span id="page-101-15"></span>**[7]** AUTOSAR Metamodel

<span id="page-101-7"></span>**[10]** AUTOSAR Methodology

Interface.

**[17]** AUTOSAR Glossary

<span id="page-101-9"></span>**[6]** AI Specification

<span id="page-101-17"></span>**[5]** Model Persistence Rules for XML

<span id="page-101-3"></span>**[8]** Application Interface table (AI Table)

<span id="page-101-10"></span>**[11]** AUTOSAR domain explanation Body and Comfort

<span id="page-101-13"></span>**[14]** AUTOSAR domain explanation Occupant and Pedestrian Safety

**[16]** Unique Names for Documentation, Measurement and Calibration

<span id="page-101-14"></span>**[15]** AUTOSAR domain explanation Multimedia, Telematics, Human Machine

<span id="page-101-11"></span>**[12]** AUTOSAR domain explanation Powertrain

<span id="page-101-12"></span>**[13]** AUTOSAR domain explanation Chassis

<span id="page-101-6"></span>**[9]** SW-C and System Modeling Guide

<span id="page-101-4"></span>**[1]** Software Component Template

In this section, the references used in this document are listed.