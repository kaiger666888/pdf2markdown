1 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

**Document Title** SW-C and System Modeling

**Document Change History**

Editorial changes

Editorial changes

Editorial changes

domain.

representation.

modeling rules

standardization

Interfaces Domain

Final to published

Changed Document Status from

 New modeling rules for Units and Physical Dimensions elements. Extended formulas expression for

 System Level description introduced in the CompositionSWComponents

modeling rules aligned to ASAM

Modeling Requirements Document.

mechanism enhanced through new

recommendations for Long Names

 Extended description of blueprint mechanism applied to Application

Units in Display names.

IDENTICAL CompuMethods

Complete traceability towards

Generic CompuMethods reuse

Extended naming rules and

Guide

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 207

 Document's scope extended to support rules for Long Names.

 Rules and recommendations defined for Long Names

Rules defined to support multiple

meaning of keyword abbreviations. Support reuse of CompuMethods for

Extended structure of blueprintable

mechanism and its impact on Blueprintable elements in Application Interfaces domain New Autosar Application Interfaces

 Keywords handling reformulated according to the Standardization Template specification and the new Application Interfaces Packages

 "Units" section enhanced and new "Physical Dimensions" section

 New description of the standardized Autosar packages structure.

requirements references introduced.

Modeling rules optimization for

New RTE specification and

multiple instances.

standardizations.

specific resolutions.

Description of "Blueprint"

Package Structure

packages

Structure

introduced

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

 Set of modelling rules changed to allow different styles of modelling with respect to clustering and future

Set of naming convention rules

changed to allow more flexibility in creation of self-explicable names. Name and number of standardized

AR-Packages have changed. Scope

of naming convention has been

 Blueprints concept supported as a dedicated AR-Package for Ports Long Names are now out of scope

extended accordingly.

Legal disclaimer revised

Legal disclaimer revised

Initial Release

extensibility.

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

3 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

4 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

5 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

1 References [...........................................................................................................7](#page-6-0) 2 Scope [...................................................................................................................8](#page-7-0) 3 [How to read this document...................................................................................9](#page-8-0) 3.1 [Conventions used..........................................................................................9](#page-8-1) 3.2 [Acronyms and Abbreviations.......................................................................10](#page-9-0) 4 Requirements traceability [...................................................................................11](#page-10-0) 5 [Modeling Rules...................................................................................................14](#page-13-0) 5.1 [Reuse of model element..............................................................................14](#page-13-1) 5.1.1 [Reuse of one interface for multiple ports.............................................](#page-13-2) 14 5.1.2 [Reuse of one data type for multiple interfaces](#page-14-0) .................................... 15 5.2 [Use of multiple ComponentPrototypes](#page-15-0) ........................................................16 5.3 Clustering [....................................................................................................16](#page-15-1) 5.3.1 [Clustering through Sender Receiver Interfaces...................................](#page-16-0) 17 5.4 Future extensibility [......................................................................................17](#page-16-1) 6 [Naming Convention for AUTOSAR Model Elements](#page-19-0) ..........................................20 6.1 General Rules for Long Names [...................................................................20](#page-19-1) 6.2 General Rules for Short Names [..................................................................21](#page-20-0) 6.3 [Relation between Model Level and the Implementation Level.....................23](#page-22-0) 6.3.1 [Length Restrictions..............................................................................](#page-22-1) 23 6.3.2 [Data Types..........................................................................................](#page-22-2) 23 6.3.3 [RTE rules of name mapping................................................................](#page-22-3) 23 6.3.4 [Components and Ports........................................................................](#page-24-0) 25 6.3.5 [Sender Receiver Interfaces and Data Elements](#page-26-0) ................................. 27 6.3.6 [Client Server Interfaces, Operations, and Arguments](#page-27-0) ......................... 28 6.4 Usage of Keywords [.....................................................................................28](#page-27-1) 6.4.1 [Keyword Composition Semantic Rules](#page-28-0) ............................................... 29 6.5 [Model Elements...........................................................................................35](#page-34-0) 6.5.1 ARPackage (AR-PACKAGE) [..............................................................](#page-34-1) 35 6.5.2 [SenderReceiverInterface \(SENDER-RECEIVER-INTERFACE\)](#page-35-0) ......... 36 6.5.3 [VariableDataPrototype \(VARIABLE-DATA-PROTOTYPE\)](#page-36-0) ................. 37 6.5.4 ApplicationDataType [...........................................................................](#page-38-0) 39 6.5.5 [CompuMethod \(COMPU-METHOD\)](#page-39-0) ................................................... 40 6.5.6 [SwComponentType \(COMPOSITION-SW-COMPONENT-TYPE\)......](#page-40-0) 41 6.5.7 System (SYSTEM) [..............................................................................](#page-42-0) 43 6.5.8 [SwComponentPrototype \(SW-COMPONENT-PROTOTYPE\).............](#page-43-0) 44 6.5.9 [PortPrototype \(P-PORT-PROTOTYPE, R-PORT-PROTOTYPE\)](#page-43-1) ....... 44 6.5.10 Units (UNIT) [........................................................................................](#page-44-0) 45 6.5.11 Physical Dimensions [...........................................................................](#page-45-0) 46 6.5.12 Enumerations [......................................................................................](#page-46-0) 47 6.5.13 [ClientServerInterface \(CLIENT-SERVER-INTERFACE\)](#page-48-0) ..................... 49 6.5.14 [ParameterInterface \(PARAMETER-INTERFACE\)](#page-49-0) .............................. 50 6.5.15 [ParameterDataPrototype \(PARAMETER-DATA-PROTOTYPE\).........](#page-49-1) 50 6.5.16 [DataConstrs \(DATA-CONSTRS\).........................................................](#page-49-2) 50 6.5.17 [Blueprintable Elements in Application Interfaces Domain](#page-49-3) ................... 50 6.5.18 [PortPrototypeBlueprint \(PORT-PROTOTYPE-BLUEPRINT\)](#page-51-0) .............. 52 6.5.19 Keywords [............................................................................................](#page-53-0) 54 6.5.20 [Guidelines for Float Datatype representation at Application Level](#page-54-0) ...... 55

**Table of Contents**

6 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

**[Table 1 Example of keywords abbreviation of common usage](#page-30-0)**..........................31 **Table 2 Fields**[...........................................................................................................32](#page-31-0) **Table 3 Category of ARPackages**[...........................................................................36](#page-35-1)

**List of Tables**

7 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

<span id="page-6-0"></span>**1 References**

<span id="page-6-1"></span>[1] Template UML Profile and Modeling Guide AUTOSAR\_TemplateModelingGuide.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

<span id="page-6-7"></span>[5] MISRA-C: 2004. Guidelines for the use of the C language in critical systems.

<span id="page-6-4"></span>[4] AUTOSAR Model Persistence Rules for XML

AUTOSAR\_TPS\_GenericStructureTemplate.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-6-2"></span>[10] Requirements for Software Component Modeling

[8] Requirements on Runtime Environment

AUTOSAR\_TR\_XMLPersistenceRules.pdf

<span id="page-6-6"></span>[2] Specification of RTE Software

<span id="page-6-8"></span>[3] Software Component Template

AUTOSAR\_SWS\_RTE.pdf

<span id="page-6-5"></span>[6] Autosar Methodology

AUTOSAR\_SRS\_RTE.pdf

<span id="page-6-9"></span>[9] Standardization Template

AUTOSAR\_RS\_SWCModeling.pdf

<span id="page-6-10"></span>[11] AUTOSAR System Template AUTOSAR\_TPS\_SystemTemplate.pdf

AUTOSAR\_TR\_Methodology.pdf

<span id="page-6-3"></span>[7] Generic Structure Template

*The limits of my language mean the limits of my world.* Ludwig Wittgenstein

This document gives guidelines and conventions on using the AUTOSAR model elements in order to build AUTOSAR systems. It does **not** contain guidelines for the

AUTOSAR meta model. This is already covered by [\[1\].](#page-6-1)

8 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

<span id="page-7-0"></span>**2 Scope**

9 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

<span id="page-8-0"></span>**3 How to read this document**

choosing a different course.

feature the option provides.)

behavior described with this label.

The ID starts with "TR\_SWMG\_" for the Modeling Rules followed by four digits

The ID starts with "TR\_SWNR\_" for the Naming Rules followed by four digits

In requirements, the following specific semantics are used (taken from Request for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted as described in RFC 2119. Note that the requirement

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

level of the document in which they are used modifies the force of these words.

The provided XML examples conform to the AUTOSAR metamodel.

Comment RFC 2119 from the Internet Engineering Task Force IETF)

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

All rules are identified by an ID.

<span id="page-8-1"></span>**3.1 Conventions used**

(TR\_SWMG\_xxxx).

(TR\_SWNR\_xxxx).

10 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

<span id="page-9-0"></span>**3.2 Acronyms and Abbreviations**

 CAN: Controller Area Network ECU: Electronic Control Unit HMI: Human Machine Interface

 RTE: Real Time Environment SW-C: Software Component

XML: eXtensible Markup Language

WP: Work Package

AR: AUTOSAR

API: Application Programming Interface

MISRA: Motor Industry Software Reliability Association

TR\_SWMG\_00003, TR\_SWMG\_00004, TR\_SWMG\_00017, TR\_SWMG\_00018,

TR\_SWMG\_00009, TR\_SWMG\_00011,

TR\_SWMG\_00009, TR\_SWMG\_00011, TR\_SWNR\_00004, TR\_SWNR\_00006,

TR\_SWMG\_00003, TR\_SWMG\_00004,

TR\_SWMG\_00010, TR\_SWMG\_00011, TR\_SWMG\_00012, TR\_SWMG\_00013, TR\_SWMG\_00014, TR\_SWMG\_00015, TR\_SWMG\_00016, TR\_SWMG\_00019, TR\_SWNR\_00005, TR\_SWNR\_00008, TR\_SWNR\_00026, TR\_SWNR\_00027, TR\_SWNR\_00029, TR\_SWNR\_00040, TR\_SWNR\_00041, TR\_SWNR\_00042, TR\_SWNR\_00043, TR\_SWNR\_00044, TR\_SWNR\_00051, TR\_SWNR\_00055, TR\_SWNR\_00056, TR\_SWNR\_00057, TR\_SWNR\_00062, TR\_SWNR\_00069, TR\_SWNR\_00070, TR\_SWNR\_00071,

TR\_SWNR\_00009, TR\_SWNR\_00010, TR\_SWNR\_00011, TR\_SWNR\_00013,

TR\_SWNR\_00019, TR\_SWNR\_00020, TR\_SWNR\_00034, TR\_SWNR\_00050,

TR\_SWNR\_00018, TR\_SWNR\_00066

TR\_SWNR\_00019, TR\_SWNR\_00058

TR\_SWNR\_00022, TR\_SWNR\_00023

TR\_SWNR\_00004, TR\_SWNR\_00006

TR\_SWMG\_00017, TR\_SWNR\_00059

TR\_SWNR\_00037

TR\_SWNR\_00072

TR\_SWNR\_00058

TR\_SWNR\_00002

TR\_SWNR\_00001

11 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

<span id="page-10-0"></span>**4 Requirements traceability**

RS\_SWMG\_00001 Distinguish Standardized

RS\_SWMG\_00002 Name shall reflect the

element

RS\_SWMG\_00006 Model Elements names

RS\_SWMG\_00007 Distinguish model elements

suppliers

RS\_SWMG\_00010 Model Element Names

RS\_SWMG\_00011 Model Element Names are

RS\_SWMG\_00012 Semantic of Model Element

RS\_SWMG\_00014 Length restriction for short

RS\_SWMG\_00016 Names shall allow to

RS\_SWMG\_00017 Names shall follow the ISO

ARElement

requirements document [\[10\].](#page-6-2)

Requirements against this document are exclusively stated in the corresponding

**Requirement Description Satisfied by**

about individual specification items that fulfill a given requirement.

vs not standardized model elements of type

purpose of the model

RS\_SWMG\_00005 Easy creation of names TR\_SWNR\_00010

of different model element

shall follow semantic rules

composed by arranging standardized keywords

Names shall allow variable

indicate if the value is a direct measurement or a

8855 for English naming.

number of keywords

names of Identifiable

conditioned value

shall be self-explanatory

The following table references the requirements specified in [\[10\]](#page-6-2) and provides information

TR\_SWNR\_00007, TR\_SWNR\_00035,

TR\_SWNR\_00001, TR\_SWNR\_00002, TR\_SWNR\_00003, TR\_SWNR\_00004, TR\_SWNR\_00005, TR\_SWNR\_00006, TR\_SWNR\_00007, TR\_SWNR\_00008, TR\_SWNR\_00009, TR\_SWNR\_00010, TR\_SWNR\_00011, TR\_SWNR\_00013, TR\_SWNR\_00017, TR\_SWNR\_00018, TR\_SWNR\_00019, TR\_SWNR\_00020, TR\_SWNR\_00022, TR\_SWNR\_00023, TR\_SWNR\_00026, TR\_SWNR\_00027, TR\_SWNR\_00029, TR\_SWNR\_00034, TR\_SWNR\_00035, TR\_SWNR\_00036, TR\_SWNR\_00037, TR\_SWNR\_00040, TR\_SWNR\_00041, TR\_SWNR\_00042, TR\_SWNR\_00043, TR\_SWNR\_00044, TR\_SWNR\_00048, TR\_SWNR\_00050, TR\_SWNR\_00051, TR\_SWNR\_00055, TR\_SWNR\_00056, TR\_SWNR\_00057, TR\_SWNR\_00058, TR\_SWNR\_00059, TR\_SWNR\_00062, TR\_SWNR\_00063, TR\_SWNR\_00064, TR\_SWNR\_00065, TR\_SWNR\_00066, TR\_SWNR\_00067, TR\_SWNR\_00068, TR\_SWNR\_00069, TR\_SWNR\_00070, TR\_SWNR\_00071,

TR\_SWMG\_00003, TR\_SWMG\_00004,

TR\_SWMG\_00017, TR\_SWNR\_00022

TR\_SWNR\_00001, TR\_SWNR\_00013

TR\_SWNR\_00036, TR\_SWNR\_00048

TR\_SWNR\_00003, TR\_SWNR\_00009

TR\_SWNR\_00004, TR\_SWNR\_00011

RS\_SWMG\_00034 Usage of Unique Keywords TR\_SWNR\_00066, TR\_SWNR\_00067,

TR\_SWNR\_00068

TR\_SWNR\_00003

TR\_SWMG\_00008

TR\_SWMG\_00018

TR\_SWMG\_00008

TR\_SWMG\_00001

TR\_SWNR\_00072

TR\_SWMG\_00004

12 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

RS\_SWMG\_00030 Use English as Standard

RS\_SWMG\_00031 No Architectural

RS\_SWMG\_00039 Avoid usage of Trailing underscores

RS\_SWMG\_00040 Avoid sequences of

RS\_SWMG\_00041 Do not rely on

RS\_SWMG\_00048 Easy lookup of names in databases

RS\_SWMG\_00049 Support Identifiable already

RS\_SWMG\_00052 Definition of Package Structure

RS\_SWMG\_00053 Model shall be compliant to

RS\_SWMG\_00054 Provide guidelines how to

RS\_SWMG\_00055 Continuous Data Type

RS\_SWMG\_00056 Standardized model

power of two

resolution should be a

elements shall not contain non standardized elements

RS\_SWMG\_00057 Modeling Guide shall TR\_SWMG\_00001

the Meta Model

resolve name conflicts

Language for Names.

Information in Names

underscores characters.

uppercase/lowercase difference only.

present in the MasterTable

TR\_SWNR\_00001, TR\_SWNR\_00002, TR\_SWNR\_00003, TR\_SWNR\_00004, TR\_SWNR\_00005, TR\_SWNR\_00006, TR\_SWNR\_00007, TR\_SWNR\_00063,

TR\_SWNR\_00001, TR\_SWNR\_00002, TR\_SWNR\_00050, TR\_SWNR\_00063,

TR\_SWNR\_00064, TR\_SWNR\_00065

TR\_SWNR\_00064, TR\_SWNR\_00065

TR\_SWNR\_00010

TR\_SWNR\_00059

13 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

support the AUTOSAR

rule Short Names and Long

Names construction.

methodology

RS\_SWMG\_00059 There shall be a single set of keywords

RS\_SWMG\_00060 Applicability of Naming Convention

RS\_SWMG\_00061 Naming convention shall be unique

RS\_SWMG\_00062 Naming Convention shall

14 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

Using one interface for multiple ports makes variant handling more understandable since the interfaces are not affected by the variant. Ports can be enabled or disabled

The *Temperature* interface is used for the *InsideTemperature* port and

[TR\_SWMG\_00011] **Independence of Interfaces definition from variants** ⌈ Do not define different interfaces to implement variants. Define one interface that is independent on the variant and define several ports using this interface which are dependent on the variant.⌋ ( RS\_SWMG\_00002 , RS\_SWMG\_00006 ,

[TR\_SWMG\_00001] **Compliance to Autosar Meta Model** ⌈ Model shall be

[TR\_SWMG\_00003] **Usage of AR Package concept for SW-Cs** ⌈ Use AR Package concept for SW-C to distinguish different providers of SW-C.⌋ (

[TR\_SWMG\_00017] **Usage of AR Package** *category* ⌈ Use AR Package *category* to distinguish what is standardized, according to the provider of the ARPackage, from

[TR\_SWMG\_00004] **Separate packages for elements not defined by AUTOSAR partnership** ⌈ Each element not defined by the AUTOSAR partnership, shall be included in a AR Package different from the one officially released by AUTOSAR, i.e. the AR Package ShortName shall be changed (e.g. SUPPLIER1) and the category may be changed or not according to AR packages category classification and stakeholder specific standard elements handling.⌋ ( RS\_SWMG\_00001 ,

what is not.⌋ ( RS\_SWMG\_00001, RS\_SWMG\_00007 , RS\_SWMG\_00056)

compliant to the Meta Model.⌋( RS\_SWMG\_00053 , RS\_SWMG\_00057)

RS\_SWMG\_00001 , RS\_SWMG\_00007 , RS\_SWMG\_00056)

Ex: Autosar\_AISpecification, Supplier1, Supplier2, OEM1

See document [\[7\]](#page-6-3) for AR Package categories classification.

RS\_SWMG\_00007 , RS\_SWMG\_00055 , RS\_SWMG\_00056)

- continuous Data Type resolution should be a power of two.

<span id="page-13-0"></span>**5 Modeling Rules**

Recommendations:

Example:

RS\_SWMG\_00010)

<span id="page-13-1"></span>**5.1 Reuse of model element**

The reuse of interfaces is encouraged.

depending on the selected variant.

<span id="page-13-2"></span>**5.1.1 Reuse of one interface for multiple ports**

*OutsideTemperature* port of a component type.

15 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

The *Torque* data type is used in the Data Elements of the interfaces

**Figure 1: Re-use of PortInterfaces in Ports with variants.**

Please note that in the example, as result of variant handling approach, the two

Gasoline spark ignition engine management systems know the concept of a slow path and a fast path for torque intervention. Current diesel systems do not know this

Define an interface TorqueInterventionSlow and an interface

 Define a port TorqeInterventionSlow with the interface TorqueInterventionSlow and a port TorqueInterventionFast with the interface TorqueInterventionFast. In a diesel variant the TorqueInterventionSlow port and interface are ignored.

Define a port TorqueInterventionSlow and a port TorqueInterventionFast which

**EngineControl TorqueIntervention1**

*PPort*

*PPort*

*PPort*

Example:

distinction.

*AtomicSoftwareComponent* **EngineControl**

The following modeling is **not** recommended:

TorqueInterventionFast.

The following modeling is recommended:

Define an interface TorqueIntervention1.

both have the interface TorqueIntervention1.

ComponentPrototypes are of the same ComponentType.

<span id="page-14-0"></span>**5.1.2 Reuse of one data type for multiple interfaces**

*MinimumTorqueAtClutch* and *MaximumTorqueAtClutch.*

The reuse of data types is encouraged.

Example:

In a diesel variant the TorqueInterventionSlow port is disabled.

**(gasoline variant)**

TorqueInterventionFast

*ComponentPrototype*

**EngineControl (diesel variant)**

TorqueInterventionFast

*ComponentPrototype*

TorqueInterventionSlow

AUTOSAR CP R19-11

*PortInterface*

16 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

[TR\_SWMG\_00008] **Clustering** ⌈ Functional elements that belong together shall also be represented in the model together. ⌋ ( RS\_SWMG\_00048 ,

**Figure 2: Ports of multiple ComponentPrototypes.**

<span id="page-15-0"></span>**5.2 Use of multiple ComponentPrototypes**

in the following order:

*AtomicSoftwareComponent*

<span id="page-15-1"></span>**5.3 Clustering**

RS\_SWMG\_00052)

ComponentPrototype A<sup>i</sup> and the name of the connected port P.

<Port name>+<Preposition>+[<ComponentPrototype name>]

"ActivationOfWasherRear", and "ActivationOfWasherHeadlamp".

**WiperWasherMgr WasherFront**

**WiperWasherMgr**

ActivationOfWasherFront

ActivationOfWasherRear

*ComponentPrototype*

ActivationOfWasherHeadlamp

If the same port P (either RPort or PPort) of multiple ComponentPrototypes A1..n of the same ComponentType is connected to another ComponentPrototype B, the name of the ports should be constructed by concatenating the name of the connected

It is recommended to do the concatenation by means of a preposition (see chapter [6\)](#page-19-0)

Example: The "Washer" ComponentType has an RPort "Activation". There are three ComponentPrototypes of this type: "WasherFront", "WasherRear", and "WasherHeadlamp". The WiperWasherManager ComponentType should have separate PPorts that are connected to the RPorts of the three ComponentPrototypes. These PPorts should have the names "ActivationOfWasherFront",

*PPort*

*PPort*

*PPort*

*RPort*

*RPort*

*RPort*

Activation

*ComponentPrototype*

**WasherRear**

Activation

*ComponentPrototype*

**WasherHeadlamp**

Activation

*ComponentPrototype*

AUTOSAR CP R19-11

*AtomicSoftwareComponet* **Washer**

17 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

It is often necessary to adapt and extend model elements to cope with new

Defining or standardizing elements named "Reserved" (or with other names indicating a project dependent solution) with undefined meaning as placeholders for future

The advantage to use a record instead of an array data type is that a separate name

The AUTOSAR meta model provides several features to support clustering of model elements. For example, interfaces can contain multiple data elements, record data types and array data types can contain multiple elements. The use of structuring

If elements are clustered through Sender receiver Interfaces there is a choice between using three alternatives that have different behaviors and usually fit to

features improves the structure and comprehensibility of the model.

 elements of a record are transmitted atomically (in one block). elements of record data types can have different data types.

 elements of arrays are transmitted atomically (in one block), all elements of an array have to use the same data type.

 The data elements of interfaces are transmitted separately. Data elements of interfaces can have different data types.

o status and its value that belong together, e.g. for an actuator

o sending of dynamic configuration data, e.g. engine full-load curve, or retarder brake torque curve which may change when vehicle is driven, depending on temperature or altitude. This use case is common in

o default for most signals, allows the system configurator most flexibility in

o wheel dependent information that belong together, o axle dependant information that belong together,

commercial vehicles J1939 bus protocol on CAN. To C): data that belongs together with independent update times:

<span id="page-16-0"></span>**5.3.1 Clustering through Sender Receiver Interfaces**

different application scenarios:

C) interfaces with multiple data elements.

To B): use an array data type

for each element is used.

requirements.

<span id="page-16-1"></span>**5.4 Future extensibility**

Examples for usage of these three alternatives are:

To A): use a record data type that includes the

o value(s) and their derivation(s).

scheduling communication.

A) record data types,

B) array data types

18 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

[TR\_SWMG\_00016] **Standardized Client-Server Interfaces names differentiation** ⌈ If a new application requires the modification of any attribute (operation name, number of arguments, argument names, argument data types, argument in/out

extensions would lead to non standardized elements when customization is

[TR\_SWMG\_00009] **Placeholder model elements with undefined meaning not allowed** ⌈ Placeholder model elements with undefined meaning are not allowed. ⌋

The following rules ensure forward compatibility of relevant model elements towards

[TR\_SWMG\_00010] **Standardized Enumeration DataTypes names differentiation** ⌈ If a new application requires the modification of any attribute (Enumeration Values, Enumeration Value Names) of a standardized enumeration data type, the existing data type shall not be changed, but a new enumeration data type shall be created. The name of the new data type shall differ from the name of the original data type

[TR\_SWMG\_00012] **Standardized Continuous Datatypes names differentiation** ⌈ If a new application requires the modification of any attribute (Resolution, Physical Limits, Offset, Unit) of a standardized continuous data type, the existing data type shall not be changed, but a new continuous data type shall be created. The name of the new data type shall differ from the name of the original data type only in the

[TR\_SWMG\_00013] **Standardized Array DataTypes names differentiation** ⌈ If a new application requires the modification of any attribute (number of elements, type of elements) of a standardized array data type, the existing data type shall not be changed, but a new array data type shall be created. The name of the new data type shall differ from the name of the original data type only in the sequence number. ⌋ (

[TR\_SWMG\_00014] **Standardized Record Datatypes names differentiation** ⌈ If a new application requires the modification of any attribute (Number of Elements, Elements Name, Elements Type) of a standardized record data type, the existing data type shall not be changed, but a new record data type shall be created. The name of the new data type shall differ from the name of the original data type only in

[TR\_SWMG\_00015] **Standardized Sender-Receiver Interfaces names differentiation** ⌈ If a new application requires the modification of any attribute (number of data elements, name of the data elements, type of the data elements) of a standardized sender-receiver interface, the existing interface shall not be changed, but a new sender-receiver interface shall be created. The name of the new interface shall differ from the name of the original interface only in the sequence number. ⌋ (

performed at a project level.

new AUTOSAR releases.

RS\_SWMG\_00010)

RS\_SWMG\_00010)

( RS\_SWMG\_00002 , RS\_SWMG\_00006 )

sequence number. ⌋ ( RS\_SWMG\_00010)

the sequence number. ⌋ ( RS\_SWMG\_00010)

only in the sequence number. ⌋ ( RS\_SWMG\_00010)

19 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

property) of a standardized client-server interface, the existing interface shall not be changed, but a new interface shall be created. The name of the new interface shall differ from the name of the original interface only in the sequence number. ⌋ (

[TR\_SWMG\_00019] **Standardized PortPrototypeBlueprints names differentiation** ⌈ If a new application requires the modification of the name (shortname) of a standardized PortPrototypeBlueprint, or any change in the referenced elements (port interfaces, application data types, unit) the existing PortPrototypeBlueprint shall not be changed, but a new PortPrototypeBlueprint shall be created. The name (shortname) of the new PortPrototypeBlueprint shall differ from the name of the original PortPrototypeBlueprint only in the sequence number. Changes in the descriptive elements of the PortPrototypeBlueprint (description, longname, introduction) not necessary lead to a new version of the PortPrototypeBlueprint except when the meaning of the original element is modified.⌋ ( RS\_SWMG\_00010)

RS\_SWMG\_00010)

20 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

[TR\_SWNR\_00064] **Capital and lower letters in English Long Name construction**

<span id="page-19-0"></span>**6 Naming Convention for AUTOSAR Model Elements**

This naming convention is applicable in any vehicle application domain of AUTOSAR.

<span id="page-19-2"></span>[TR\_SWNR\_00059] **Scope of naming convention** ⌈ The naming convention

The XML code which is shown in the document is compliant to the AUTOSAR

The Naming Convention defined in this document focus on defining rules for building

1. attribute **longName**, derived from the abstract class *MultilanguageReferrable*

Attributes longName and shortName are common to all Autosar elements listed in [TR\\_SWNR\\_00059.](#page-19-2) The concept of keyword abbreviation is rather closed to the

According to [7](#page-6-3) Long Names (*attribute longName*) are targeted to humans readers and could be expressed in different languages. They contain the headline of the

[TR\_SWNR\_00063] **Mandatory Long Names in Application Inerfaces context** ⌈ In the context of Application Interfaces Domain *longName* is a mandatory attribute even if its multiplicity is 0..1 in the Autosar MetaModel.⌋ ( RS\_SWMG\_00054 ,

2. attribute **shortName**, derived from to the abstract class *Referrable*

This section contains naming conventions for AUTOSAR model elements.

⌋ ( RS\_SWMG\_00007 , RS\_SWMG\_00054 , RS\_SWMG\_00060)

keyword class definition [9] and will be discussed in chapter 6.4

contents of three main Autosar metamodel elements

3. keywords and keywords abbreviations

<span id="page-19-1"></span>**6.1 General Rules for Long Names** 

RS\_SWMG\_00061 , RS\_SWMG\_00062)

⌈ In order to improve readability:

objects as **single line text.**

applies to the following Model Elements:

SwComponentTypes SwComponentPrototypes ApplicationDataTypes

PhysicalDimensions

PortPrototypeBlueprints

PortInterfaces

PortPrototypes DataPrototypes CompuMethods DataConstrs Keywords

Units

schema xsd.

21 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

According to the rules for AUTOSAR XML files the short name has the type AR:IDENTIFIER (see document [\[4\]\)](#page-6-4) and is restricted by the following regular

Every first word of a long name shall start with a capital letter.

RS\_SWMG\_00054 , RS\_SWMG\_00061 , RS\_SWMG\_00062)

(e.g. "and", "or") shall be expressed by small letters.

known abbreviations should be used in long names.

brackets, e.g. "Application Interfaces, (AI)".

avoid the same long names for several entries

, RS\_SWMG\_00054 , RS\_SWMG\_00061 , RS\_SWMG\_00062)

<SHORT-NAME>**MyName**</SHORT-NAME>

expression: [a-zA-Z][a-zA-Z0-9\_]{0,127}

<span id="page-20-0"></span>**6.2 General Rules for Short Names**

RS\_SWMG\_00061 , RS\_SWMG\_00062)

with long names constructions:

**Long Names constructions:**

6.4.1.

"short name" only.

**Usage of abbreviations:**

Articles (e.g. "a", "the"), Prepositions (e.g. "at", "by", "to") and Conjunctions

All other words in the text line shall start with a capital letter.⌋ (

[TR\_SWNR\_00065] **Usage of spaces in Long Name construction** ⌈ The Usage of spaces between words shall be mandatory.⌋ ( RS\_SWMG\_00054 ,

Additionally some specific recommendations are strongly suggested when dealing

Abbreviations should be avoided as much as possible. If required, only well-

 Abbreviations for functionalities and systems should use the long name of the keywords (e.g. "ABS"). If the abbreviation is not very well known, put it into

Long names should not contain tailing numbers/sequence number in order to

Order of words may be changed and additional terms may be added. Single

 Maximal length of a long name should be limited to 80 characters, according to [7.](#page-6-3) Exception: Long names of keywords follow different rules, see chapter

In this chapter and in the rest of the document from now on, the term "name" refers to

[TR\_SWNR\_00001] **The language for the names shall be English** ⌈ The language for the names shall be English.⌋ ( RS\_SWMG\_00017 , RS\_SWMG\_00030

A model element name shows up as a SHORT-NAME in XML in, for example:

The base of a long name should be the extended form of the short name.

terms may be exchanged in order to increase understandability.

If present, all the abbreviations need to be explained in the description.

22 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

If we had any prefix for e.g. interfaces, prefixes would have to be defined for

Shorter names, e.g. if it shows up in the RTE API in names as RTE\_...

<span id="page-21-0"></span>[TR\_SWNR\_00002] **Length of Short Names** ⌈ A short name shall be between 1 and 128 characters long, shall begin with an alphabet, and shall consists of alphabets and numbers. ⌋ ( RS\_SWMG\_00014 , RS\_SWMG\_00054 , RS\_SWMG\_00061 ,

<span id="page-21-1"></span>[TR\_SWNR\_00003] **Forbidden usage of underscores in Short Names** ⌈ As additional requirement to the MetaModel, underscores are not allowed in the short names.⌋ ( RS\_SWMG\_00039 , RS\_SWMG\_00040 , RS\_SWMG\_00054 ,

Rules [TR\\_SWNR\\_00002](#page-21-0) and [TR\\_SWNR\\_00003](#page-21-1) lead to the following regular expression for short names:

[TR\_SWNR\_00004] **Differentiation based on capitalization not allowed** ⌈ Within one name space ShortNames shall not differ in capitalization only.⌋ ( RS\_SWMG\_00002 , RS\_SWMG\_00006 , RS\_SWMG\_00041 , RS\_SWMG\_00054 ,

Do not distinguish names only from uppercase/lowercase format since the user can easily mix up names that differ only for capitalization. The following example lists not

[TR\_SWNR\_00005] **Valid identifier in source code for C, C++ and Cpreprocessor** ⌈ A name must be usable as valid identifier in source code for C, C++ and C-preprocessor. ⌋ ( RS\_SWMG\_00010 , RS\_SWMG\_00054 ,

The rationale behind this rule is, that some of the names are used by code generators, especially the RTE generator, to produce source code symbols. Since it would be difficult to state for each individual name if and in which context it will ever

[TR\_SWNR\_00006] **Short Names meaning** ⌈ The names of elements shall document their meaning or use.⌋ ( RS\_SWMG\_00002 , RS\_SWMG\_00006 ,

[TR\_SWNR\_00007] **Usage of prefixes to identify kind of element not allowed** ⌈ No prefixes related to the kind of the element shall be used in the name of the model elements covered by this Naming Convention, listed in [TR\\_SWNR\\_00059.](#page-19-2)⌋ (

be used by generators, this general restriction is made.

RS\_SWMG\_00031 , RS\_SWMG\_00054 , RS\_SWMG\_00061)

all elements (ports, SWCs, data types,...).

RS\_SWMG\_00054, RS\_SWMG\_00061)

Reasons for not using prefixes:

RS\_SWMG\_00062)

RS\_SWMG\_00061)

RS\_SWMG\_00061)

RS\_SWMG\_00061)

allowed name differentiation: Short name 1: DoorLocked Short name 2: doorLocked

[a-zA-Z][a-zA-Z0-9]{0,127}

Prefixes can be introduced by code generators for the identifiers of

The information, whether some element is a Component, DataType, Interface,

<span id="page-22-0"></span>**6.3 Relation between Model Level and the Implementation Level**

This section describes the relation between the model level of AUTOSAR and the implementation level. A "model" in this chapter means an AUTOSAR model, i.e., an instance of the AUTOSAR meta model. "Implementation" means the realization of the model in a programming language, like C. For a more detailed explanation please

The RTE Specification [\[2\]](#page-6-6) contains rules on how to map model-level names to

For example, an implementation-level name for a sender/receiver implicit write is

This name is visible to the linker as an external identifier. MISRA [\[5\]](#page-6-7) rule 1.4 requires that the significant part of such a name shall not exceed 31 chars. Since AUTOSAR decided to allow a deviation from this rule, the size of the generated name can exceed 31. Taking into account that each single name from the model cannot exceed

[TR\_SWNR\_00008] **Data type names shall conform to C/C++ names for typedefs** ⌈ Data type names in an AUTOSAR model shall conform to C/C++ names for typedefs (e.g. they shall not be C keywords).⌋ ( RS\_SWMG\_00010 ,

Rte\_IWrite\_<runnable-entity-name>\_<port-name>\_<data-element-name>

128 characters, the name given above could have as much as

10 + 1 + 128 + 1 +128 + 1 + 128 = 397 characters.

etc., is already contained in the structure of the XML file.

programming language APIs.

refers to AUTOSAR Methodology document [\[6\].](#page-6-5)

generated names on implementation-level.

<span id="page-22-1"></span>**6.3.1 Length Restrictions**

created as follows:

<span id="page-22-2"></span>**6.3.2 Data Types**

RS\_SWMG\_00054)

implementation level:

<span id="page-22-3"></span>**6.3.3 RTE rules of name mapping**

 SWS\_Rte\_1153 SWS\_Rte\_3837

.

23 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

The following RTE requirements describe the mapping from modeling level to

24 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

The keywords and keyword abbreviations used in this example may not be consistent to the keyword

Such SWS\_Rte rules define the sequence in which model element ShortNames are

concatenated to obtain generated function names in the RTE C Code.

ShortName of the component prototype: **WshrFrnt**

ShortName of sender-receiver interface of this port: **T1**

Examples of generated function names for rule SWS\_Rte\_3837:

ShortName of component type: **Wshr**

 ShortName of runnable entity: **Monr** ShortName of provide port: **OutdT**

ShortName the data element: **Val**

**Rte\_IRead\_Monr\_OutdT\_Val Rte\_IRead\_Wshr\_Monr\_OutdT\_Val**

Example: <sup>1</sup>

 1

list.

**rp2 rp1**

25 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

**Figure 3: Components and ports**

**SwComponentPrototype 3**

**SwComponentPrototype 1**

**pp2 pp1**

**rp2**

**pp2 rp3**

**rp1 pp1**

*Composition*

The abstract *SwComponentType* cannot be instantiated, there can only be either a *CompositionSwComponentType*, a *ParameterSwComponentType* or a specialized

Such AtomicSwComponentTypes encapsulate the implementation of their functionality and behavior and merely expose well-defined connection points, called

inherited class of the *AtomicSwComponentType* class. See [\[3\]](#page-6-8) for more details.

*PortPrototypes*, to the outside world.

<span id="page-24-0"></span>**6.3.4 Components and Ports**

**SwComponentPrototype Name (typed by** 

**- will not appear in the source code (but in the header file and the binary**

**- will be used as part of the file name**

**- Is local to an AUTOSAR package**

 **CompositionSWComponentType**

**- will appear in the source code**

**SwComponentType)**

 **of the header file**

 **interface)**

**- is local to a** 

**Port Name**

 **<SHORT-NAME>Package1</SHORT-NAME>**

**- is local to a SWComponentType (in the role of** 

 **<PORTS></PORTS> <COMPONENTS>**

**…….**

 **<P-PORT-PROTOTYPE>**

 **</P-PORT-PROTOTYPE>**

 **<R-PORT-PROTOTYPE>**

 **</COMPONENTS>**

 **…….**

 **…..**

 **</PORTS>**

 **… </ELEMENTS>**

**</AR-PACKAGE>**

 **<COMPOSITION-SW-COMPONENT-TYPE> <SHORT-NAME>Composition</SHORT-NAME>**

 **<SW-COMPONENT-PROTOTYPE>**

 **</SW-COMPONENT-PROTOTYPE>**

 **<COMPOSITION-SW-COMPONENT-TYPE>**

 **<SHORT-NAME>pp1</SHORT-NAME>**

 **</COMPOSITION-SW-COMPONENT-TYPE>**

 **<SHORT-NAME>SwComponentPrototype1</SHORT-NAME>**

 **<PROVIDED-INTERFACE-TREF>Interface1</PROVIDED-INTERFACE-TREF>**

 **<TYPE-TREF ….>SwComponentPrototype1</TYPE-TREF>**

**CompositionSWComponentType) pp1**

 **<SHORT-NAME>SwComponentPrototype1</SHORT-NAME>**

**<AR-PACKAGE>**

**….. <ELEMENTS>**

 **……**

 **…**

 **... <PORTS>** AUTOSAR CP R19-11

**SwComponentPrototype 2**

26 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

CompositionSwComponentType, which are SwComponentTypes as well, may be aggregated in further CompositionSwComponentTypes, and their purpose is to allow

In a CompositionSwComponentType the SwComponentTypes are occurring in

SwComponentTypes names are local to an AR-Package therefore within an AR-Package there must not be two SwComponentTypes having the same name, i.e, the short-names shall be unique. This is explicitly required by RTE implementation since RTE generator rejects those configurations where multiple SwComponentTypes have

SwComponentPrototypes within a CompositionSwComponentType

See document [\[3\]](#page-6-8) for detailed information on name space provided by Software

The figure also shows that names of connected ports can be different (example: pp2

existing software components aggregation.

The same applies for:

Components.

specific roles which are called *SwComponetPrototypes.*

The figure above shows the scope of Components and Ports names.

the same short name (see [SWS\_Rte\_7190] in [\[2\]](#page-6-6) for more details)

Port names will appear in the RTE APIs, see RTE specifications [\[2\].](#page-6-6)

PortPrototypes within a SwComponentType.

from Component3 connected to rp3 of Component2).

27 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

**Figure 4: SenderReceiverInterfaces and Data Elements**

The figure above shows the scope of SenderReceiverInterfaces and Data Elements

Interface names are local to an AR-Package therefore within an AR-Package there must not be two Interfaces having the same name, i.e, the short-names shall be

The same applies for Data Elements i.e. within an Interface, Data Element names

See document [\[3\]](#page-6-8) for detailed information on name space provided by Sender

Data Element names will appear in the RTE APIs, see RTE specifications [\[2\].](#page-6-6)

names.

unique.

shall be unique.

Receiver Interfaces.

<span id="page-26-0"></span>**6.3.5 Sender Receiver Interfaces and Data Elements**

28 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

Depending on its role in the component design, short names for component types, ports, port interfaces or data elements can make use of the predefined keywords and their abbreviations, which are described in more detail in [6.4.1.](#page-28-0) The advantage is,

**Figure 5: ClientServerInterfaces and Operations**

The figure above shows the scope of ClientServerInterfaces, Operations, and

Interface names are local to an AR-Package therefore within an AR-Package there must not be two Interfaces having the same name, i.e, the short-names shall be

See document [\[3\]](#page-6-8) for detailed information on name space provided by Client Server

Data Element names will appear in the RTE APIs, see RTE specifications [\[2\].](#page-6-6)

that this results in relatively short names with established meaning.

Argument names.

The same applies for:

<span id="page-27-1"></span>**6.4 Usage of Keywords**

Operations within a ClientServerInterface.

Arguments within an Operation.

unique.

Interfaces.

<span id="page-27-0"></span>**6.3.6 Client Server Interfaces, Operations, and Arguments**

29 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

[TR\_SWNR\_00013] **English as language for Keywords definition** ⌈ A keyword shall be a single English word or a multiplier prefix, such as "kilo", "giga" or "milli". To shorten the names within maximum allowed numbers of characters keyword

<span id="page-28-0"></span>**6.4.1 Keyword Composition Semantic Rules**

name construction

**build shortNames**

Preposition)

Example:

*longName* : Driver *abbrName*: Drvr

RS\_SWMG\_00059)

According to [\[9\]](#page-6-9) each keyword is described by the following attributes:

*longName*: represent the long form of the keyword

*desc*: represent the definition of the keyword

"abbrName attribute" or "keyword abbreviation" as well.

Definition of keyword describing the driver of a vehicle

*shortName*: represent the unique name of the keyword, it's **not** involved in

*abbrName:* specifies the abbreviated name of the keyword and **it's used to** 

 *classification:* describe the semantic field of the keyword (Mean-Environment-Device, Action-PhysicalType, Condition-Qualifier, Index,

If not differently specified in the rest of the document the term *keyword* will refer to the *longName* of the keyword, while the abbreviated name could be referred as

Usecases (shortName of ports using abbrName attribute): DrvrProf, DrvrDoorLockSt

[TR\_SWNR\_00009] **Invalid usage of underscores for keywords separation** ⌈ No underscores shall be used to separate keyword abbreviations (abbrName attribute) in short names, because the RTE uses them to separate port names from Data Element names. Instead of underscores **capital letters** shall be used to separate the keyword

[TR\_SWNR\_00010] **Building Short Names with Keywords** ⌈ Short names are composed by concatenating predefined keyword abbreviations (abbrName attribute). ⌋ ( RS\_SWMG\_00005 , RS\_SWMG\_00011 , RS\_SWMG\_00054 ,

[TR\_SWNR\_00011] **Each keyword shall start with an uppercase letter, or a number, followed by lowercase letters or "-"** ⌈ Each keyword shall start with an

uppercase letter, or a number, followed by lowercase letters or "-". ⌋ ( RS\_SWMG\_00011 , RS\_SWMG\_00041 , RS\_SWMG\_00054)

Examples: Keyword abbreviation (*abbrName*): "Apil",

Long Name of Keyword: "A-Pillar"

abbreviations.⌋ ( RS\_SWMG\_00011 , RS\_SWMG\_00040 , RS\_SWMG\_00054)

*introduction*: verbal description of the use case (*not used at the moment*)

30 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

Ch (\*) Charge Ch ………. Condition/qualifier

*shortName longName abbrName desc classification*

abbreviations (abbrName attribute) are provided. ⌋ ( RS\_SWMG\_00011 ,

[TR\_SWNR\_00018] **Rule for keyword abbreviation definition** ⌈ A keyword abbreviation (abbrName attribute) shall not be a valid single English word unless the meanings of the keyword and the English word are the same. This avoids potential misunderstanding while reading short names.⌋ ( RS\_SWMG\_00011 ,

The following example is not a valid short name, because non-abbreviated keywords

It could happen that some keywords which are different in their *longName* form need to be abbreviated in the same way, since different scientific or technical communities usually adopt well-know and wide accepted acronyms or abbreviations in their domain. These acronyms and abbreviations can be tha exactly the same, even if representing different contentsAccording to the definition of keyword class in [9] multiple meaning for keyword abbreviations can be handled by the following set of

<span id="page-29-0"></span>[TR\_SWNR\_00066] **Defined attributes of Keywords in Application Interfaces context** ⌈ Each keyword shall have exactly one *shortName*, exactly one *longName*, exactly one *desc*, exactly one *abbrName* and exactly one *classification*.⌋ (

<span id="page-29-1"></span>[TR\_SWNR\_00067**] Multiple meanings through abbrName attribute** ⌈ Two or more different keywords can share the same *abbrName.*⌋ ( RS\_SWMG\_00034 ,

According to [\[7\]](#page-6-3) and [\[9\],](#page-6-9) if an *Identifiable* element is contained into another *Identifiable* element, the *shortName* of the contained *Identifiable* element shall be unique into the context of the *Identifiable* element that contains it (in this case *Keywords* are *identifiable* elements contained into the *identifiable* element

If keywords share the same *abbrName* it is recommended to use *abbrName* plus

<span id="page-29-2"></span>[TR\_SWNR\_00068] **Rule for shortNames keywords definition in case of multiple meanings** ⌈ If a keyword abbreviation (attribute abbrName) is intended to have N different meanings, N keywords (elements belonging to the class Keyword) sharing the same value of abbrName attribute shall be present and each different meaning shall be described into the corresponding keyword desc attribute. ⌋ (

As a consequence, each shortName shall be unique in the KeywordSet.

are used: EngineSpd. The correct short name would be: EngSpd.

RS\_SWMG\_00011 , RS\_SWMG\_00034 , RS\_SWMG\_00054)

three rules [\(TR\\_SWNR\\_00066,](#page-29-0) [TR\\_SWNR\\_00067](#page-29-1) an[dTR\\_SWNR\\_00068\)](#page-29-2)

RS\_SWMG\_00030 , RS\_SWMG\_00054)

RS\_SWMG\_00054)

RS\_SWMG\_00054)

index for the *shortName*.

RS\_SWMG\_00034 , RS\_SWMG\_00054)

*KeywordSet*)

Example:

Ch1 (\*) Channel Ch ………. Condition/qualifier (\*) this example doesn't represent the current implementation but just one possible implementation preserving the uniqueness of the shortnames into the keywords package

<span id="page-30-1"></span>[TR\_SWNR\_00017] **Special Keywords as well-known acronyms** ⌈ Some terms of common usage in the automotive environment cannot be expressed by a single English word. In such a case the abbreviation (abbrName) and the keyword (longName) shall be identical except for camelcase and adding "-".⌋ (

As an exception for the long name definition, in case of terms of common usage and well known acronyms (mainly keywords belonging to the set of keywords ruled by [TR\\_SWNR\\_00017\)](#page-30-1), the long name of the keyword can be expressed entirely by

**Abbreviation DefinitionEnglish**

**Table 1 Example of keywords abbreviation of common usage**

[TR\_SWNR\_00058] **Semantic rules for readable and understandable names** ⌈ In order to build readable and understandable names, keywords shall be arranged according to semantic rules. Such rules define **Semantic Fields** that must be used in

Examples: Keyword abbr.: "Abs", Long Name of Keyword: "ABS" Keyword abbr.: "Nox", Long Name of Keyword: "NOx"

**Keyword** 

<span id="page-30-0"></span>ABS Abs Antilock Braking System

Engine Eng Engine

RS\_SWMG\_00054)

capital letters.

Examples:

**Keyword**

a defined sequence:

31 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

It shall be a noun. It can be also a compound definition. Abbreviation or acronym cannot end

The Action shall be a verb. The Physical Type shall be a noun. It can be also a compound. Abbreviation or acronym cannot end with a digit. Examples for Action: Move, Pull, Release, Lock,

Examples for Physical Type: Temperature, Speed

It shall be a noun or an adjective. It can be also a compound definition. Abbreviation or acronym

Examples for Condition: Absolute, Old, New,

Examples for Qualifier: Request, Command,

It shall be a number, a single character, or an

When used, it is always the last keyword in the

adjective describing the part**.**

Examples for Index: BrakeSwitch**1**

Examples for Environment: Air, Ambient Examples for Device: Accelerator,

32 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

Semantic fields are concatenated according to the **Sequence** column numbering: **Mean-Environment-Device***Action-PhysicalType***Condition-Qualifier***Index* **-**

**Table 2 Fields**

<span id="page-31-0"></span>All the predefined keywords and their corresponding keyword abbreviations are classified according to the semantic fields. This is specified using the *classification*

attribute.⌋ ( RS\_SWMG\_00012 , RS\_SWMG\_00016 , RS\_SWMG\_00054)

**Sequence**

**1**

**2**

**3**

**Semantic Field** 

**Mean-Environment-Device**

> *Action-Physical Type*

**Condition-Qualifier**

**4** *Index*

**5** *Preposition*

this sequence is called **FieldBlock**.

**Name Description Rules and Examples**

with a digit.

Examples for Mean: Fuel

AcceleratorPedal, Engine

OpenClose, ShiftUp

cannot end with a digit.

AbsoluteEstimated,

Status

sequence:

Example:

TqAct**At**Clu

EngSpd**And**Posn CoolgReq**From**Steer

Physical mean, environment. Define the element subject of **Action-PhysicalType.**

Action or physical type conditioning or modifying the

Qualifies the

Identifies the signal as part of a logically structured information. Can be used to identify elements multiply instanced (index) or section of

information.

fields

Used for joining/separating complex naming patterns made by several semantic

**Mean-**

**Mean-**

**Environment-Device.**

**Environment-Device** or **Action-PhysicalType** in terms of data flow, event issuing or expresses a particular condition of the signal in terms of numeric treatment, time validity, precision quality, location.

33 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

The keywords and keyword abbreviations used in the examples of this chapter may not be consistent

[TR\_SWNR\_00019] **Sematic fields not mandatory** ⌈ None of the semantic fields are mandatory and semantic fields can be repeated, i.e. names can be built by using an arbitrary number of semantic fields.⌋ ( RS\_SWMG\_00012 , RS\_SWMG\_00016 ,

[TR\_SWNR\_00020] **Indexes start with number** ⌈ Only keywords classified as **Index** shall start with a number. When used, **Index** field is always the last in the field

Recommendation: if a semantic field contains more than one keyword they either have to be arranged in a natural English order or the most important keyword has to

PedalBrake is not recommended, since "brake pedal" is a very well-known English

To increase readability of names, a list of predefined Prepositions is provided within

[TR\_SWNR\_00034] **Arbitrary number of field blocks** ⌈ An arbitrary number of

However, the number of field blocks should be limited. It is encouraged to separate each field block by adding an appropriate preposition. This leads to the following

field blocks can be concatenated.⌋ ( RS\_SWMG\_00012 , RS\_SWMG\_00054)

**Mean-Environment-Device***Action-PhysicalType***Condition-Qualifier***Index***PrepositionMean-Environment-Device***Action-*

Portion of names separated by prepositions are called FieldBlocks:

*PhysicalType***Condition-Qualifier***Index***Preposition …**

Other examples of compound definitions where not all semantic fields are present:

:

RS\_SWMG\_00054)

**GearAct**

**Eng***Spd* **Eng***Spd***Max**

come first.

Example:

term.

**BrakePedalStatus**

**VehBodyAVertBasMeasd**

the standardized keyword list.

**BrkPedlSwt***1*

*OpenCls***Req AcvDamprSt**

naming pattern:

to the keyword list

 2

**Mirr***Move***Cmd**

block.⌋ ( RS\_SWMG\_00012 , RS\_SWMG\_00054)

The following examples are valid short names<sup>2</sup>

34 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

FieldBlock1**Preposition1**FieldBlock2**Preposition2**…FieldBlockN.

It's strongly recommended that each FieldBlock has a meaning independent of the

The interface with the description "*Generic interface for total powertrain torque at wheels*" can not be represented by "PtTq**At**WhlsTot". The FieldBlock "WhlsTot" has not the intended meaning, because "Tot" relates to "Tq". Therefore, one of the

<span id="page-33-0"></span>[TR\_SWNR\_00050] **Order of FieldBlocks in case of usage of prepositions** ⌈ If one or more prepositions are used to build a short name the most essential / important element has to be in the FieldBlock1. FieldBlocks that are following are refining the before mentioned FieldBlock. ⌋ ( RS\_SWMG\_00012 ,

[TR\\_SWNR\\_00050](#page-33-0) ensures that the names start with most essential information and

The following interface description: *"Driver request torque limitation if accelerator and brake pedal pressed at the same time and implausibilities have occurred."* would result in the following name: **Drvr***TqLimn***ReqForBrkAccrPedlImpy1**. The whole interface describes a driver torque limitation request. Therefore, DrvrTqLimnReq is

Naming a PortPrototype: **MaximumEngine***Speed* causes a keyword sequence error: **Condition-Qualifier** keyword cannot precede **Mean-Environment-Device**

The following example shows the usage of prepositions:

possible compliant solutions for the name is "PtTqTot**At**Whls".

the most important FieldBlock. Hence it is the first FieldBlock.

keyword. The correct sequencing is: **Engine***Speed***Maximum.**

The following examples show incorrect names:

RS\_SWMG\_00054, RS\_SWMG\_00062)

end with very special details.

**Eng***Spd*At**GearTar**

other FieldBlocks.

Example:

Example:

. In one system package names have to be

35 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

The naming conventions apply to the *ShortName* (*SHORT-NAME*) attribute of the element. The element must be a specialization of *Identifiable*. The elements are referred to by their meta-model name. The names in brackets are the XML element

To come to a reasonable naming conventions, for each element the objectives of the

 [TR\_SWNR\_00022] **ARPackage AUTOSAR** ⌈ According to [\[7\],](#page-6-3) chapter 3, below the root an ARPackage with LongName AUTOSAR and ShortName AUTOSAR shall be placed. Everything inside the top-level package AUTOSAR is released by the AUTOSAR partnership (see requirements RS\_SWMG\_00001, RS\_SWMG\_00056). The top-level package LongName and ShortName AUTOSAR is reserved by the AUTOSAR partnership and shall not be used elsewhere.⌋ ( RS\_SWMG\_00001 ,

[TR\_SWNR\_00023] **Packages contained into ARPackage AUTOSAR** ⌈

Within this ARPackage "AUTOSAR" the following packages are contained

The following rules are defined for the standardized package structure:

RS\_SWMG\_00054, RS\_SWMG\_00056)

AISpecification, ApplicationDataTypes\_Blueprint, CompuMethods\_Blueprint, DataConstrs\_Blueprint,

Collections\_Blueprint, KeywordSets\_Blueprint,

RS\_SWMG\_00001 , RS\_SWMG\_00054)

AUTOSAR package is a reserved name space.

For a description of the name space concept see [\[4\].](#page-6-4)

CompuMethods\_Example, DataConstrs\_Example,

PortInterfaces\_Blueprint, PortPrototypeBlueprints\_Blueprint,

PortInterfaces\_Example, SwComponentTypes\_Example, PhysicalDimensions, Units, LifeCycleInfoSets, Systems.⌋ (

ApplicationDataTypes\_Example, BlueprintMappingSets\_Example,

These rules define the standardized package structure for the defined elements of the M2 [\[1\]](#page-6-1) modeling level. According to requirement RS\_SWMG\_00056 the

[TR\_SWMG\_00018] **Policy of names standardization** ⌈ Only elements which are defined by the AUTOSAR partnership shall be added to this name space. These elements shall not be modified (see [7])⌋ ( RS\_SWMG\_00001 , RS\_SWMG\_00049)

<span id="page-34-0"></span>**6.5 Model Elements**

convention are described first.

<span id="page-34-1"></span>**6.5.1 ARPackage (AR-PACKAGE)**

(ShortNames):

An ARPackage creates a name space<sup>3</sup>

unique. Packages can have sub-packages.

names.

 3

.

36 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

<span id="page-35-2"></span>[TR\_SWNR\_00051] **Usage of sequence number in the Sender-Receiver Interfaces names** ⌈ The interface name shall end with a sequence number to take

**Table 3 Category of ARPackages**

<span id="page-35-1"></span><span id="page-35-0"></span>**6.5.2 SenderReceiverInterface (SENDER-RECEIVER-INTERFACE)**

The following figure shows an example for the resulting standardized package

**Figure 6: AUTOSAR Package structure**

As recommendation, names of non standardized AUTOSAR packages should follow

**ARPackage Category** PhysicalDimensions **STANDARD**

Units **STANDARD** LifeCycleInfoSets **STANDARD** DataConstrs\_Blueprint **BLUEPRINT** ApplicationDataTypes\_Blueprint **BLUEPRINT** CompuMethods\_Blueprint **BLUEPRINT** PortInterfaces\_Blueprint **BLUEPRINT** PortPrototypeBlueprints\_Blueprint **BLUEPRINT** KeywordSets\_Blueprint **BLUEPRINT** Collections\_Blueprint **BLUEPRINT** ApplicationDataTypes\_Example **EXAMPLE** BlueprintMappingSets\_Example **EXAMPLE** CompuMethods\_Example **EXAMPLE** PortInterfaces\_Example **EXAMPLE** SwComponentTypes\_Example **EXAMPLE** DataConstrs\_Example **EXAMPLE** Systems **EXAMPLE**

ARPackage AUTOSAR does not have a *category*, while its sub-packages do.

the general rules defined in chapter [6.4.1.](#page-28-0)

Categories of the sub-packages are set as follows:

structure

37 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

 [TR\_SWNR\_00026] **Name reflecting data content** ⌈ The name shall reflect the content of the data. If no sensible name for the data element can be found

into account the future evolution of interfaces.⌋ ( RS\_SWMG\_00010 ,

The rule [TR\\_SWNR\\_00051](#page-35-2) for interfaces is similar to [TR\\_SWNR\\_00044](#page-38-1) for data

<DESC><L-2 L="EN">This interface provides the actual voltage level as measured at the

A SenderReceiverInterface should be a reusable element. The name should be independent of its concrete usage by components and ports and should only reflect

To allow reuse, the communication path (the indication of source or destination of

The interface name in this example shall be "YawRate1" and reused by two ports whose names could be "YawRateStdByEsc" and "YawRateStdBySecCtrlrYawRate".

ports using the interface) should not be encoded in the interface name.

The following short names are bad examples for interface names:

<span id="page-36-0"></span>**6.5.3 VariableDataPrototype (VARIABLE-DATA-PROTOTYPE)**

Shall be a unique name per SenderReceiverInterface.

Should only be significant relative to the SenderReceiverInterface.

RS\_SWMG\_00054)

<SENDER-RECEIVER-INTERFACE>

<DATA-ELEMENTS>

 </DATA-ELEMENTS> </SENDER-RECEIVER-INTERFACE>

Recommendations:

its general purpose.

YawRateStdByEsc

Objectives:

Rules:

YawRateStdBySecCtrlrYawRate

 battery.</L-2></DESC> <IS-SERVICE>false</IS-SERVICE>

<VARIABLE-DATA-PROTOTYPE>

</VARIABLE-DATA-PROTOTYPE>

 <SHORT-NAME NAME-PATTERN="{anyName}">BattU1</SHORT-NAME> <LONG-NAME><L-4 L="EN">Battery Voltage</L-4></LONG-NAME>

 <SHORT-NAME NAME-PATTERN="{anyName}">BattU</SHORT-NAME> <TYPE-TREF DEST="APPLICATION-PRIMITIVE-DATA-TYPE" BASE="ApplicationDataTypes">U1</TYPE-TREF>

types.

Example:

and the interface is used to indicate a data transfer, it is recommended to use the name Val (abbreviation of Value).⌋ ( RS\_SWMG\_00010 ,

 [TR\_SWNR\_00027] **Name reflecting operation** ⌈ If the data element prototype contains no value information, but an operation, the name shall reflect the operation that is driven by the data element prototype.⌋ ( RS\_SWMG\_00010 , RS\_SWMG\_00054)

If no sensible name for the data element prototype can be found and the interface is used to indicate an operation, the name Oper (abbreviation of

<span id="page-37-0"></span> [TR\_SWNR\_00029] **Multiple data denoting same operations** ⌈ If the SenderReceiverInterface contains more than one data element prototype denoting the same operation, a "Mean-Environment-Device" keyword must be used to differentiate the operations. (Here "operation" is not used in the sense of ClientServerInterface operations, but as an operation or action which is triggered by a SenderReceiver communication. "Operation" is also not identical to the semantic field "Action".)⌋ ( RS\_SWMG\_00010 ,

Remark: In the last two examples all keywords are classified as "Mean-

 Repeating the name of the enclosing interface in the name of the data element is allowed, but not recommended. Repetition of the name would result in redundant information and would reflect negatively in RTE generated function names (see chapter [6.3.3](#page-22-3) for an example of distribution of information between

 <SHORT-NAME NAME-PATTERN="{anyName}">*Val*</SHORT-NAME> <TYPE-TREF DEST="APPLICATION-PRIMITIVE-DATA-TYPE"

Example: Cls (abbreviation of Close).

UserTransmit UsrTx TelegramTransmit TelgrmTx ExteriorLightDisplay ExtrLiDisp ParkingLightDisplay PrkgLiDisp

interface name and data element name).

Environment-Device" so they can be arranged in any order

Operation) should be used.

RS\_SWMG\_00054)

Example:

Recommendations:

BASE="ApplicationDataTypes">T1</TYPE-TREF>

RS\_SWMG\_00054)

Example:

<VARIABLE-DATA-PROTOTYPE>

</VARIABLE-DATA-PROTOTYPE>

38 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

39 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

 [TR\_SWNR\_00048] **No information about communication in names** ⌈ To allow reuse, the communication path shall not be encoded in the data type

The rules [TR\\_SWNR\\_00044](#page-38-1) ensures the reusability of the data types.

The following classes are subclasses of the class ApplicationDataType in the AUTOSAR meta model. Therefore, the naming convention applies also to these

 [TR\_SWNR\_00056] **The name shall reflect the meaning of the type** ⌈ The name shall reflect the meaning of the type.⌋ ( RS\_SWMG\_00010 ,

 [TR\_SWNR\_00057] **Usage of prefixes not allowed** ⌈ No prefixes, such as "t\_" shall be used in the type name.⌋ ( RS\_SWMG\_00010 ,

 [TR\_SWNR\_00055] **Information about array length not allowed in names** ⌈ No numbers shall be used in an ApplicationArrayDataType name to specify

<span id="page-38-1"></span>[TR\_SWNR\_00044] **Usage of sequence number in the datatypes names** ⌈

The data type name shall end with a sequence number to take into account the future evolution. This rule shall also be applied to distinguish data types, which represent the same physical entity, but with different ranges or resolution i.e. names of such data types shall differ only for the sequence

its length.⌋ ( RS\_SWMG\_00010 , RS\_SWMG\_00054)

number.⌋ ( RS\_SWMG\_00010 , RS\_SWMG\_00054)

name.⌋ ( RS\_SWMG\_00031 , RS\_SWMG\_00054)

ApplicationPrimitiveDataType (APPLICATION-PRIMITIVE-DATA-TYPE) ApplicationRecordDataType (APPLICATION-RECORD-DATA-TYPE) ApplicationArrayDataType (APPLICATION-ARRAY-DATA-TYPE)

<span id="page-38-0"></span>**6.5.4 ApplicationDataType**

RS\_SWMG\_00054)

RS\_SWMG\_00054)

Temperature1 T1 Temperature2 T2 Temperature3 T3

Example:

Example XML:

classes:

Rules:

40 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

 <SHORT-NAME NAME-PATTERN="{anyName}">**KelvinIdentcl**</SHORT-NAME> <LONG-NAME><L-4 L="EN">Kelvin Identical</L-4></LONG-NAME>

<UNIT-REF BASE="Units" DEST="UNIT">**Kelvin**</UNIT-REF>

<APPLICATION-PRIMITIVE-DATA-TYPE>

 <CATEGORY>VALUE</CATEGORY> <SW-DATA-DEF-PROPS>

<SW-DATA-DEF-PROPS-VARIANTS>

</SW-DATA-DEF-PROPS-VARIANTS>

 </SW-DATA-DEF-PROPS> </APPLICATION-PRIMITIVE-DATA-TYPE>

<SW-DATA-DEF-PROPS-CONDITIONAL>

</SW-DATA-DEF-PROPS-CONDITIONAL>

<span id="page-39-0"></span>**6.5.5 CompuMethod (COMPU-METHOD)**

follow the following pattern:

{shortName of Unit}**Lnr**{sequence number}

RS\_SWMG\_00010 , RS\_SWMG\_00054)

RS\_SWMG\_00010 , RS\_SWMG\_00054)

<CATEGORY>**IDENTICAL**</CATEGORY>

enumeration types) shall follow the following pattern:

RS\_SWMG\_00054)

Examples:

required)

<COMPU-METHOD>

</COMPU-METHOD>

 <SHORT-NAME NAME-PATTERN="{anyName}">U1</SHORT-NAME> <LONG-NAME><L-4 L="EN">Voltage 1</L-4></LONG-NAME>

<DESC><L-2 L="EN">Generic data type for voltage</L-2></DESC>

<SW-CALIBRATION-ACCESS>READ-ONLY</SW-CALIBRATION-ACCESS>

COMPU-METHOD shortnames elements fullfill naming convention rules.

 <SW-INTENDED-RESOLUTION>0.1</SW-INTENDED-RESOLUTION> <UNIT-REF DEST="UNIT" BASE="Units">Volt</UNIT-REF>

 <COMPU-METHOD-REF DEST="COMPU-METHOD" BASE="CompuMethods">U1</COMPU-METHOD-REF> <DATA-CONSTR-REF DEST="DATA-CONSTR" BASE="DataConstrs">U1</DATA-CONSTR-REF>

Specific name patterns shall be followed in order to distinguish special use cases:

{shortName of Unit}**Identcl** (mandatory)⌋ ( RS\_SWMG\_00010 ,

 [TR\_SWNR\_00070] **Generic CompuMethod per Unit for category LINEAR** ⌈ Generic CompuMethod per Unit for category LINEAR (to support reuse of CompuMethods for specific resolutions) shall follow the following pattern:

(mandatory after release 4.2.1 for new compuMethod creation)⌋ (

 [TR\_SWNR\_00071] **Generic CompuMethod for category TEXTTABLE** ⌈ Generic CompuMethod for category TEXTTABLE (typically used for

{shortName of the corresponding ApplicationDataType} (mandatory)⌋ (

1) IDENTICAL CompuMethod (as it would be for float implementation, no compu scales

**IDENTICAL** ⌈ Generic CompuMethod per Unit for category IDENTICAL shall

[TR\_SWNR\_00069] **Generic CompuMethod per Unit for category** 

41 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

The naming convention applies to the following subclasses of the class

2) LINEAR CompuMethod

<CATEGORY>**LINEAR**</CATEGORY>

 <COMPU-RATIONAL-COEFFS> <COMPU-NUMERATOR> <V>0</V> <V>1</V> </COMPU-NUMERATOR> <COMPU-DENOMINATOR> <V>0.1</V> </COMPU-DENOMINATOR> </COMPU-RATIONAL-COEFFS>

 <COMPU-PHYS-TO-INTERNAL> <COMPU-SCALES> <COMPU-SCALE>

 </COMPU-SCALE> </COMPU-SCALES> </COMPU-PHYS-TO-INTERNAL>

<CATEGORY>**TEXTTABLE**</CATEGORY>

 <COMPU-INTERNAL-TO-PHYS> <COMPU-SCALES> <COMPU-SCALE>

 <COMPU-CONST> <VT>**NotAcpt**</VT> </COMPU-CONST> </COMPU-SCALE>

 <COMPU-CONST> <VT>**Acpt**</VT> </COMPU-CONST> </COMPU-SCALE> </COMPU-SCALES> </COMPU-INTERNAL-TO-PHYS>

</COMPU-METHOD>

SwComponentType:

ApplicationSwComponentType CompositionSwComponentType SensorActuatorSwComponentType ParameterSwComponentType

<COMPU-SCALE>

</COMPU-METHOD>

<COMPU-METHOD>

<SHORT-NAME NAME-PATTERN="{anyName}">VoltLnr1</SHORT-NAME>

<DESC><L-2 L="EN">Generic data type for voltage</L-2></DESC>

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">0</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">25.2</UPPER-LIMIT>

<LONG-NAME><L-4 L="EN">**Voltage 1**</L-4></LONG-NAME>

<UNIT-REF BASE="Units" DEST="UNIT">Volt</UNIT-REF>

3) TEXTTABLE CompuMethod (for Enumeration datatype)

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">**0**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">**0**</UPPER-LIMIT>

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">**1**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">**1**</UPPER-LIMIT>

<DESC><L-2 L="EN">0 = NotAcpt (Request not accepted.)</L-2></DESC>

<DESC><L-2 L="EN">1 = Acpt (Request accepted.)</L-2></DESC>

<span id="page-40-0"></span>**6.5.6 SwComponentType (COMPOSITION-SW-COMPONENT-TYPE)**

 <SHORT-NAME NAME-PATTERN="{anyName}">AckSt1</SHORT-NAME> <LONG-NAME><L-4 L="EN">Acknowledge Status 1</L-4></LONG-NAME>

<UNIT-REF BASE="Units" DEST="UNIT">NoUnit</UNIT-REF>

<COMPU-METHOD>

42 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

Objectives:

Recommendations:

**Example**

**Examples**

<COMPOSITION-SW-COMPONENT-TYPE> <SHORT-NAME>KeyPad</SHORT-NAME>

<P-PORT-PROTOTYPE>

</P-PORT-PROTOTYPE>

<P-PORT-PROTOTYPE>

</P-PORT-PROTOTYPE>

<SW-COMPONENT-PROTOTYPE>

</SW-COMPONENT-PROTOTYPE>

<DELEGATION-SW-CONNECTOR>

<INNER-PORT-IREF>

<SHORT-NAME>delcon\_0</SHORT-NAME>

 </COMPONENTS> <CONNECTORS>

Rules

 

<PORTS>

 </PORTS> <COMPONENTS>

Avoid name clashes within the package

Not for component prototypes (see [6.5.7\)](#page-42-0)

Use a noun or concatenation of nouns.

The name should be understandable.

<SHORT-NAME>DrvrDoorKeyPad</SHORT-NAME>

…some ports skipped

<SHORT-NAME>KeyPadOfLidRe</SHORT-NAME>

<SHORT-NAME>KeyPadMgr</SHORT-NAME>

door key pad</L-2></DESC>

⌋ ( RS\_SWMG\_00031 , RS\_SWMG\_00054)

SensorSpeed SnsrSpd

VehicleSpeed VehSpd VehicleMotionDemand VehMtnDmd WiperWasher WiprWshr

Example (to shorten the example, some lines have been removed):

<LONG-NAME><L-4 L="EN">Driver Door Keypad</L-4></LONG-NAME>

<PROVIDED-INTERFACE-TREF DEST="SENDER-RECEIVER-INTERFACE"

<LONG-NAME><L-4 L="EN">Rear Lid Keypad</L-4></LONG-NAME>

 lid from lid key pad</L-2></DESC> <PROVIDED-INTERFACE-TREF DEST="SENDER-RECEIVER-INTERFACE"

<LONG-NAME><L-4 L="EN">KeyPadManager</L-4></LONG-NAME>

BASE="SwComponentTypes\_Example">KeyPadMgr</TYPE-TREF>

 <DESC><L-2 L="EN">Key Pad Manager</L-2></DESC> <TYPE-TREF DEST="COMPOSITION-SW-COMPONENT-TYPE"

<P-PORT-IN-COMPOSITION-INSTANCE-REF>

<DESC><L-2 L="EN">Request to activate central locking master from the driver

BASE="PortInterfaces\_Blueprint">LockgCenReq1</PROVIDED-INTERFACE-TREF>

<DESC><L-2 L="EN">Request to activate central locking master on the rear

BASE="PortInterfaces\_Blueprint">LockgCenReq1</PROVIDED-INTERFACE-TREF>

 [TR\_SWNR\_00035] **Prefixes referring specific domains not allowed for SwComponentTypes** ⌈ Using a prefix to indicate the application domain (such as powertrain, body, chassis) of the SwComponentType is **not** allowed.

Classification of components

43 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

<PACKAGE-REF DEST="AR-PACKAGE">/AUTOSAR/AISpecification/SwComponentTypes\_Example</PACKAGE-REF>

<CONTEXT-COMPONENT-REF DEST="SW-COMPONENT-PROTOTYPE"

<TARGET-P-PORT-REF DEST="P-PORT-PROTOTYPE"

**DrvrDoorKeypad**

</P-PORT-IN-COMPOSITION-INSTANCE-REF>

<OUTER-PORT-REF DEST="P-PORT-PROTOTYPE"

….some delegation ports skipped

Communication, Mapping and Mapping, Constraints.

software components in the System in a hierarchical structure.

</INNER-PORT-IREF>

</COMPOSITION-SW-COMPONENT-TYPE>

</CONNECTORS>

<span id="page-42-0"></span>**6.5.7 System (SYSTEM)**

KeyPad

use-case.

just once.

<AR-PACKAGE>

 <REFERENCE-BASES> <REFERENCE-BASE>

 </REFERENCE-BASE> </REFERENCE-BASES>

 <SHORT-NAME>**Systems**</SHORT-NAME> <CATEGORY>EXAMPLE</CATEGORY>

 <IS-DEFAULT>false</IS-DEFAULT> <IS-GLOBAL>false</IS-GLOBAL>

<SHORT-LABEL>SwComponentTypes</SHORT-LABEL>

<BASE-IS-THIS-PACKAGE>false</BASE-IS-THIS-PACKAGE>

</DELEGATION-SW-CONNECTOR>

KeyPadMgr

*SwComponentPrototype*

BASE="SwComponentTypes\_Example">KeyPad/KeyPadMgr</CONTEXT-COMPONENT-REF>

BASE="SwComponentTypes\_Example">KeyPad/DrvrDoorKeyPad</OUTER-PORT-REF>

BASE="SwComponentTypes\_Example">KeyPadMgr/DrvrDoorKeyPad</TARGET-P-PORT-REF>

**Figure 7: Example of SwComponentType**

*SwComponentType*

Even if not in the scope of this document, it's important to know that the top level element of an AUTOSAR System Description is represented by the *System* element. The System description defines five major elements: Topology, Software,

With respect to [\[11\]](#page-6-10) and [\[3\],](#page-6-8) in AUTOSAR, Software Components can either be atomic or may consist of a composition of other Software Components and CompositionSwComponentType. In order to assemble non-trivial applications from AUTOSAR components, such compositions can be built up hierarchically, until the outermost CompositionSwComponentType forms a kind of top-level composition. The System element directly aggregates the root software composition, containing all

This element is not required when the System description is used for a network-only

Moreover, for the purpose of this document the System element always references the highest level of SW Compsitiojn, called *TopLv* (Top Level), and can be modeled

AUTOSAR CP R19-11

**KeyPadOfLidRe**

**DrvrDoorKeypad**

44 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

should only be significant relative to the SW component (e.g. left, right etc.)

 <ELEMENTS> <SYSTEM>

 </SYSTEM> </ELEMENTS> </AR-PACKAGE>

Rules:

Example:

Objectives:

<SHORT-NAME>**System**</SHORT-NAME>

 <ROOT-SOFTWARE-COMPOSITIONS> <ROOT-SW-COMPOSITION-PROTOTYPE> <SHORT-NAME>TopLvl</SHORT-NAME>

TYPE">**TopLvl**</SOFTWARE-COMPOSITION-TREF> </ROOT-SW-COMPOSITION-PROTOTYPE> </ROOT-SOFTWARE-COMPOSITIONS>

of each component type):

Recommendations:

Example: DoorLe, DoorRi

<SHORT-NAME>MgrOfMirrAdjAutReqByUsr</SHORT-NAME>

<TYPE-TREF DEST="COMPOSITION-SW-COMPONENT-TYPE"

<DESC><L-2 L="EN">Component treating the Automatic mirror movement

BASE="SwComponentTypes">MgrOfMirrAdjAutReqByUsr</TYPE-TREF>

<span id="page-43-1"></span>**6.5.9 PortPrototype (P-PORT-PROTOTYPE, R-PORT-PROTOTYPE)**

requests - memory recall. </L-2></DESC>

<SW-COMPONENT-PROTOTYPE>

</SW-COMPONENT-PROTOTYPE>

classification of components

<CATEGORY>SYSTEM\_DESCRIPTION</CATEGORY>

<SOFTWARE-COMPOSITION-TREF BASE="SwComponentTypes" DEST="COMPOSITION-SW-COMPONENT-

Objectives of naming conventions for component prototypes (which are the instances

 [TR\_SWNR\_00036] **Prefixes referring specific domains not allowed for SwComponentPrototypes** ⌈ Using a prefix to indicate the application domain (such as powertrain, body, chassis) of the SwComponentPrototype is

 The name should be understandable. In case a composition contains more than one instance of the same component type, the prototype name should reflect the role of this specific instance in the composition. An example on how

to name multiple SwComponentPrototypes is given in section [5.2.](#page-15-0)

<LONG-NAME><L-4 L="EN">ManagerOfMirrorAdjustmentAutomaticRequestByUser</L-4></LONG-NAME>

<span id="page-43-0"></span>**6.5.8 SwComponentPrototype (SW-COMPONENT-PROTOTYPE)**

not allowed.⌋ ( RS\_SWMG\_00031 , RS\_SWMG\_00054)

avoid name clashes within the composition

These names are not used within the API to the RTE.

45 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

unique name per component

Example:

<R-PORT-PROTOTYPE>

</R-PORT-PROTOTYPE>

Objectives:

Rules:

<span id="page-44-0"></span>**6.5.10 Units (UNIT)**

Shall be unique.

RS\_SWMG\_00054)

RS\_SWMG\_00054)

, RS\_SWMG\_00054)

multiplication \* division / square ^2 cubic ^3 square root ^(1/2) cubic root ^(1/3) x root ^(1/x) y/x root ^(y/x)

Short-Name: EmgyLockg

<SHORT-NAME>EmgyLockg</SHORT-NAME>

PortProtoypes can be connected as long as they are typed with compatible

<DESC><L-2 L="EN">User request for emergency locking in case of danger.</L-2></DESC>

BASE="PortInterfaces">LockUnlckReq1</REQUIRED-INTERFACE-TREF>

 [TR\_SWNR\_00040] **Formulas containing "x to power of 2"** ⌈ If the unit is a formula containing "*x* to the power of 2" the short name shall contain "Sqd" (abbreviation of keyword "Squared").⌋ ( RS\_SWMG\_00010 ,

 [TR\_SWNR\_00041] **Formulas containing "x to power of 3"** ⌈ If the unit is a formula containing "*x* to the power of 3" the short name shall contain "Cubd" (abbreviation of keyword "Cubed").⌋ ( RS\_SWMG\_00010 ,

 [TR\_SWNR\_00042] **Formulas containing "x to power greater than 3"** ⌈ If the unit is a formula containing "*x* to the power of *number >3*" the short name shall contain ToPwrOf<number>.⌋ ( RS\_SWMG\_00010 , RS\_SWMG\_00054) [TR\_SWNR\_00043] **Formulas containing division** ⌈ If the unit is a formula containing a division the short name shall contain "Per"⌋ ( RS\_SWMG\_00010

 [TR\_SWNR\_00073] **Special characters in Display Names** ⌈ To describe formula expressions in Display names of Units, the following list of special characters shall be applied:

Use

PortInterfaces. Please refer to document [\[3\]](#page-6-8) for such compatibility rules.

<LONG-NAME><L-4 L="EN">Emergency Locking</L-4></LONG-NAME>

<REQUIRED-INTERFACE-TREF DEST="SENDER-RECEIVER-INTERFACE"

46 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

[TR\_SWNR\_00072] **Long and short name of Physical Dimensions** ⌈ The

 Recommendation: it's recommended to use brackets in specific order to clearly identify physical meanings in Display Names of Units.

Example: Instead of writing *J/Kg\*K*, we recommend to write *(J/Kg)\*K* or

Micro µ Percent % Per mil ‰ Ohm Ω No unit - Opening Bracket ( Closing Bracket )

⌋ ( RS\_SWMG\_00010 , RS\_SWMG\_00054)

<SHORT-NAME>**NwtPerMtr**</SHORT-NAME>

<DISPLAY-NAME>N/m</DISPLAY-NAME>

<FACTOR-SI-TO-UNIT>1</FACTOR-SI-TO-UNIT>

<SHORT-NAME>**MtrPerSecCubd**</SHORT-NAME>

 <DISPLAY-NAME>m/s^3</DISPLAY-NAME> <FACTOR-SI-TO-UNIT>1</FACTOR-SI-TO-UNIT>

The following grammar shall be used:

following grammar shall be used:

<span id="page-45-0"></span>**6.5.11 Physical Dimensions**

third derivative of displacement.</L-2></DESC>

<PHYSICAL-DIMENSION-REF DEST="PHYSICAL-DIMENSION"

<PHYSICAL-DIMENSION-REF DEST="PHYSICAL-DIMENSION"

Examples:

<UNIT>

</UNIT> <UNIT>

</UNIT>

*(J\*K)/Kg*, based on the physical meaning

<LONG-NAME><L-4 L="EN">Newton Per Meter</L-4></LONG-NAME>

<LONG-NAME><L-4 L="EN">Meter Per Second Cubed</L-4></LONG-NAME>

<DESC><L-2 L="EN">surface tension (derived from SI units)</L-2></DESC>

BASE="PhysicalDimensions">M1TiNeg2</PHYSICAL-DIMENSION-REF>

 <DESC><L-2 L="EN">jerk (derived from SI units), also called jolt (esp. in British English), surge or lurch, is the rate of change of acceleration; more precisely, the derivative of acceleration with respect to time, the second derivative of velocity, or the

BASE="PhysicalDimensions">Len1TiNeg3</PHYSICAL-DIMENSION-REF>

Physical Dimensions are used to entirely describe and classify elements inside the Units Package. Each unit's physical dimension is represented as generic combination of 7 base physical quantities: electrical current, luminous intensity, time, mass, amount of substance, thermodynamic temperature, length , with specific exponents.

The short name of a physical dimension is built as a sequence of keywords expressing the seven basic physical quantities with corresponding numbers expressing correct exponents. Physical quantities whose exponents are equal to 0 are not mentioned in the short name of the physical dimension.In specific cases in

which uniqueness must be guaranteed, specific indexes can be used.

47 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

There is no explicit support for enumeration types in the metamodel. Enumerations

*ShortNamePhysDimension* : ({*Dim*}\* | *NoDimension*)(\_{*Index*})

Ex 2: "*Len2M1TiNeg2*" for torque and "*Len2M1TiNeg2\_1*" for Energy

Ex 1: existing "*Len1TiNeg1*" remains unchanged and then "*Len1TiNeg1\_1*" could be

*Dim* :: {PhysDim}(Neg){Number}

*Index*: 1, 2, 3, 4, 5, 6, 7, …

created according the needs.

Examples

Ex 1: Unit: Nm

longname : Torque

<L-4 L="EN">Torque</L-4>

 <LENGTH-EXP>2</LENGTH-EXP> <MASS-EXP>1</MASS-EXP> <TIME-EXP>-2</TIME-EXP> </PHYSICAL-DIMENSION>

<PHYSICAL-DIMENSION>

<LONG-NAME>

</LONG-NAME>

Ex 2: Unit : Joule

<PHYSICAL-DIMENSION>

<LONG-NAME>

</LONG-NAME>

longname : Energy

<span id="page-46-0"></span>**6.5.12 Enumerations**

<APPLICATION-PRIMITIVE-DATA-TYPE>

Example:

<L-4 L="EN">Energy</L-4>

 <LENGTH-EXP>2</LENGTH-EXP> <MASS-EXP>1</MASS-EXP> <TIME-EXP>-2</TIME-EXP> </PHYSICAL-DIMENSION>

*PhysDim* :: Len | M | Ti | I | T | Amnt | Lumi

**Longnames shall describe physical meaning.**

⌋ ( RS\_SWMG\_00010 , RS\_SWMG\_00054)

shortname: "Len2M1TiNeg2" for torque

shortname: "Len2M1TiNeg2\_1" for energy

are modeled by using a DataType and a CompuMethod.

<SHORT-NAME>Len2M1TiNeg2\_1</SHORT-NAME>

<SHORT-NAME>Len2M1TiNeg2</SHORT-NAME>

48 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

In the Application Domain, but not only, a common use case is representing by the existence of two or more enumeration datatypes sharing the same enumeration label

 <SHORT-NAME NAME-PATTERN="{anyName}">UsrReqForWipg1</SHORT-NAME> <LONG-NAME><L-4 L="EN">User Request For Wiping</L-4></LONG-NAME>

<SW-CALIBRATION-ACCESS>READ-ONLY</SW-CALIBRATION-ACCESS>

 <SHORT-NAME NAME-PATTERN="{anyName}">UsrReqForWipg1</SHORT-NAME> <LONG-NAME><L-4 L="EN">User Request For Wiping</L-4></LONG-NAME>

 <DESC><L-2 L="EN">4 = UsrReqForWipgSpdHi</L-2></DESC> <LOWER-LIMIT INTERVAL-TYPE="CLOSED">4</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">4</UPPER-LIMIT> <COMPU-CONST><VT>UsrReqForWipgSpdHi</VT></COMPU-CONST>

 <DESC><L-2 L="EN">2 = UsrReqForWipgIntl</L-2></DESC> <LOWER-LIMIT INTERVAL-TYPE="CLOSED">2</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">2</UPPER-LIMIT> <COMPU-CONST><VT>UsrReqForWipgIntl</VT></COMPU-CONST>

 <DESC><L-2 L="EN">3 = UsrReqForWipgSpdLo</L-2></DESC> <LOWER-LIMIT INTERVAL-TYPE="CLOSED">3</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">3</UPPER-LIMIT> <COMPU-CONST><VT>UsrReqForWipgSpdLo</VT></COMPU-CONST>

 <DESC><L-2 L="EN">0 = UsrReqForWipgOff</L-2></DESC> <LOWER-LIMIT INTERVAL-TYPE="CLOSED">0</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">0</UPPER-LIMIT> <COMPU-CONST><VT>UsrReqForWipgOff</VT></COMPU-CONST>

 <DESC><L-2 L="EN">1 = WipgStrikeSngReqByUsr</L-2></DESC> <LOWER-LIMIT INTERVAL-TYPE="CLOSED">1</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">1</UPPER-LIMIT> <COMPU-CONST><VT>WipgStrikeSngReqByUsr</VT></COMPU-CONST>

therefore to be parameterized.</L-2></DESC>

 <CATEGORY>VALUE</CATEGORY> <SW-DATA-DEF-PROPS>

</SW-DATA-DEF-PROPS>

METHOD-REF>

<COMPU-METHOD>

REF>

 <SW-DATA-DEF-PROPS-VARIANTS> <SW-DATA-DEF-PROPS-CONDITIONAL>

 </SW-DATA-DEF-PROPS-CONDITIONAL> </SW-DATA-DEF-PROPS-VARIANTS>

</APPLICATION-PRIMITIVE-DATA-TYPE>

 <CATEGORY>TEXTTABLE</CATEGORY> <COMPU-INTERNAL-TO-PHYS> <COMPU-SCALES> <COMPU-SCALE>

 </COMPU-SCALE> <COMPU-SCALE>

</COMPU-SCALE>

</COMPU-SCALE>

</COMPU-SCALE>

 </COMPU-SCALE> </COMPU-SCALES> </COMPU-INTERNAL-TO-PHYS>

</COMPU-METHOD>

e.g:

with different value:

<COMPU-SCALE>

<COMPU-SCALE>

<COMPU-SCALE>

enum datatype *CluSt1* defines *Opend = 0* enum datatype *LockSt2* defines *Opend = 1*

 <DESC><L-2 L="EN">It represents the selection of the interval time or the speed of the wiper requested by the user. The exact timings and wipe speeds are not standardized and need

<COMPU-METHOD-REF DEST="COMPU-METHOD" BASE="CompuMethods">UsrReqForWipg1</COMPU-

<DATA-CONSTR-REF DEST="DATA-CONSTR" BASE="DataConstrs">UsrReqForWipg1</DATA-CONSTR-

49 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

In order to allow the definition of different enumeration datatypes sharing the same enumeration labels but with different point range, the RTE layer provides a specific

This is also necessary in order to handle enumeration constants supplied by Basic Software modules which all use their own prefix convention. Such Enumeration

Skipping implementation details of the RTE layer (please see [\[2\]\)](#page-6-6), it can be resumed that before generating the final code the RTE combines some specific information coming from the CompuMethod used for the enumeration datatype definition and other specific information derived from the set of data that each SW-C declares to

All these information guarantee the uniqueness of the enumeration labels into the software architecture. If the set of information required by the RTE is not complete,

While modeling a ClientServerInterface, names for the following attributes shall be

 [TR\_SWNR\_00062] **Usage of sequence number in the Client-Server Interfaces names** ⌈ The interface name shall end with a sequence number to take into account the future evolution of interfaces.⌋ ( RS\_SWMG\_00010 ,

The name of OperationPrototype attribute shall follow rule [TR\\_SWNR\\_00029](#page-37-0)

The name of ArgumentPrototype attribute shall follow all the rules in place for

 A ClientServerInterface should be a reusable element. The name of interface should be independent of its concrete usage by components and ports and

 To allow reuse, the communication path (the indication of source or destination of ports using the interface) shall not be encoded in the interface name. The name of ArgumentPrototype attribute should follow all the

The name of OperationPrototype attribute should start with a keyword

recommendation in place for VariableDataPrototype (see [6.5.3\)](#page-36-0)

mechanism to solve configuration errors that otherwise would arise.

constant names have to be unique in the whole AUTOSAR system.

the RTE generator shall reject this input as an invalid configuration.

<span id="page-48-0"></span>**6.5.13 ClientServerInterface (CLIENT-SERVER-INTERFACE)**

in place for VariableDataPrototype (see [6.5.3\)](#page-36-0)

VariableDataPrototype (see [6.5.3\)](#page-36-0)

should only reflect its general purpose.

classified as "Action / Physical Type"

 OperationPrototype ArgumentPrototype

RS\_SWMG\_00054)

Example for OperationPrototype:

Short-Name: SetEveSt

Recommendations:

use.

also defined:

Rules:

50 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

acts as the predefinition of the element. Basically it follows the same structure

AUTOSAR metamodel provides and supports mechanism to allow users to create

Its goal is to provide the possibility of deriving elements with enhancing features and attributes that can be used in different contexts (e.g series projects).(for more details and for a complete definition of Blueprint mechanism and meta model UML classes at

and expand model elements starting from a well defined model elements base.

<span id="page-49-0"></span>**6.5.14 ParameterInterface (PARAMETER-INTERFACE)**

SenderReceiverInterface (see chapter [6.5.2\)](#page-35-0) apply.

Objectives:

Example:

To this model element, same rules and recommendations as for

To this model element, same rules and recommendations as for

<span id="page-49-1"></span>**6.5.15 ParameterDataPrototype (PARAMETER-DATA-PROTOTYPE)**

Should only be significant relative to the ParameterInterface.

DATA-CONSTRS shortname elements fullfill naming convention rules..

<SHORT-NAME NAME-PATTERN="{anyName}">**Flg1**</SHORT-NAME>

<span id="page-49-3"></span>**6.5.17 Blueprintable Elements in Application Interfaces Domain**

This blueprint mechanism is mainly based on three entities :

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">0</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">1</UPPER-LIMIT>

Shall be a unique name per ParameterInterface.

VariableDataPrototype (see chapter [6.5.3\)](#page-36-0) apply.

<span id="page-49-2"></span>**6.5.16 DataConstrs (DATA-CONSTRS)**

<DATA-CONSTR>

/DATA-CONSTR>

*Blueprint:*

 <DATA-CONSTR-RULES> <DATA-CONSTR-RULE> <INTERNAL-CONSTRS>

 </INTERNAL-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES>

each AUTOSAR level, please refer to [\[9\]\)](#page-6-9)

as the derived elements.

*Blueprinted Element:*

acts as the element which was derived from the Blueprint. These elements are

acts as a reference between blueprints and their derived elements. The main purpose of this blueprint mapping is the ability to validate for each derived

derived from blueprints mainly by copy and refine. This "refine" may add

Focusing on the Application Interfaces domain the goal is to promote the reuse of

Blueprintable elements are collected into a sort of stand alone elements library from which derived elements (for example PortPrototypes) can be created, refined and

Blueprintable elements have no impact on the AUTOSAR RTE level (impact covered

There are different types of Blueprintable elements in the Application Interface

In the scope of Application Interfaces, the general rules for compliance of blueprint

Derived elements from blueprint are allowed to change longName, desc (description) and introduction attributes, while a specific attribute, called *namePattern* is specified if the shortName, respectively a symbol, is not fixed but intended to be defined when

The *shortName* of the derived obiects shall follow the pattern defined in *namePattern*

The complete syntax used by the *namePattern* attribute is defined in [\[9\]](#page-6-9) and it will not

Nevertheless since this syntax nearly leads to any possible solution for building shortNames, it's strongly suggested that it's used to stick with rules for shortName

Even if no obligatory pattern is defined and the value of the attribute is 'anyName',

construction, already defined for each kind of elements in this document.

the following use cases and relative syntax usage are strongly recommended:

 Use case 1: element used once (one derived element): {blueprintName} Use case 2: element used twice or more (two or more derived elements):

domain. They are collected into different packages categorized as BLUEPRINT:

further attribute values'

plugged into SWComponentsProtoTypes.

elements that they conform the the blueprint.

model elements outside the scope of SwComponentType.

*Blueprint Mapping:*

by derive prototype elements)

ApplicationDataTypes

PortPrototypeBlueprints

and blueprinted elements are strictly followed [\[9\].](#page-6-9)

{blueprintName}({<Keyword>})0..n

objects are derived from blueprints (e.g. in series projects).

DataConstrs

 Keywords Collections

attribute.

blueprint.

 CompuMethods PortInterfaces

be reported here in detail.

51 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

where {blueprintName} represents the shortName / shortLabel / symbol of the applied

52 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

Special attention will be payed now to PortPrototypeBlueprint elements since the following considerations are also valid for other blueprintable elements in general

For the scope of this document a PortPrototypeBlueprint has the following

the mere purpose of conforming to the AUTOSAR meta-model.

PortPrototypeBlueprint has no impact on the AUTOSAR RTE.

shortName of the derived elements (in this case *PortPrototypes*).

PortPrototypeBlueprint according to predefined rules.

by the port.⌋ ( RS\_SWMG\_00006 , RS\_SWMG\_00054)

<SHORT-NAME>PortPrototypeBlueprints\_Blueprint</SHORT-NAME>

<BASE-IS-THIS-PACKAGE>false</BASE-IS-THIS-PACKAGE>

PACKAGE">/AUTOSAR/AISpecification/PortInterfaces\_Blueprint</PACKAGE-REF>

<SHORT-NAME NAME-PATTERN="{anyName}">DrvrProf</SHORT-NAME>

<SHORT-LABEL>PortInterfaces</SHORT-LABEL>

 It is an ARElement and does therefore not require any element other than an ARPackage as context. It is therefore not necessary to involve "auxiliary" model elements into the definition of a standardized "application interface" for

 The structure of the created PortPrototype is indistinguishable from a PortPrototype created without taking a PortPrototypeBlueprint as a blueprint. A PortPrototypeBlueprint can be taken as the blueprint for as many

 It can only be used for the standardization of "application interfaces". A PortPrototypeBlueprint does not play any role in the formal description of any SwComponentType or related model artifacts. To be sure, the existence of a

Derived PortPrototypes may have more attributes than the

 The attributes of derived PortPrototypes are copied from the PortPrototypeBlueprint with one exception, the attribute *namePattern* that

The attribute *namePattern* represents the pattern which shall be used to build the

This allows to change the shortName of a PortPrototype derived from a

[TR\_SWNR\_00037] **Indication of provided/required operation or data** ⌈ The PortPrototypeBlueprint shall indicate the operation or data that is provided/required

<span id="page-51-0"></span>**6.5.18 PortPrototypeBlueprint (PORT-PROTOTYPE-BLUEPRINT)**

(Please check [\[9\]](#page-6-9) for more specific details).

PortPrototypes as required.

PortPrototypeBlueprint

may not be copied.

<CATEGORY>BLUEPRINT</CATEGORY>

<PACKAGE-REF DEST="AR-

<PORT-PROTOTYPE-BLUEPRINT>

 <IS-DEFAULT>false</IS-DEFAULT> <IS-GLOBAL>false</IS-GLOBAL>

<AR-PACKAGE>

 <REFERENCE-BASES> <REFERENCE-BASE>

 </REFERENCE-BASE> </REFERENCE-BASES>

 <ELEMENTS> . . .

characteristics:

53 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

<LONG-NAME><L-4 L="EN">Driver Profile</L-4></LONG-NAME>

BASE="PortInterfaces">ProfPenSt1</INTERFACE-REF>

<INTERFACE-REF DEST="SENDER-RECEIVER-INTERFACE"

Machine Interface (HMI),...</L-2></DESC>

</PORT-PROTOTYPE-BLUEPRINT>

. . . </ELEMENTS> </AR-PACKAGE>

 <DESC><L-2 L="EN">Status of current selected personalization profile from profile manager. It is a common profile selectable from transponder, remote key, keyless access, Human

54 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

Keywords, which represent a set of basic elements for short names construction, are collected into one package, named KeywordSets\_Blueprint, and categorized as BLUEPRINT in order to support the addition of long names and documentation in

Rules for using keywords and their abbreviated names (in the role of abbrName

<LONG-NAME><L-4 L="EN">AUTOSAR Keywords and Keywords Abbreviations</L-4></LONG-NAME>

<DESC><L-2 L="EN">Index 0. This keyword is used to express the number zero

<CLASSIFICATION>Mean-Environment-Device</CLASSIFICATION>

attribute) in shortnames construction are described in chapter 6.3.1.

<SHORT-NAME>KeywordSets\_Blueprint</SHORT-NAME>

<SHORT-NAME>KeywordList</SHORT-NAME>

<SHORT-NAME>Idx0</SHORT-NAME>

<ABBR-NAME>**0**</ABBR-NAME>

<SHORT-NAME>Abs</SHORT-NAME>

<SHORT-NAME>Abslt</SHORT-NAME>

<ABBR-NAME>**Abslt**</ABBR-NAME>

<ABBR-NAME>**Abs**</ABBR-NAME>

<CLASSIFICATIONS>

<CLASSIFICATIONS>

</CLASSIFICATIONS>

<CLASSIFICATIONS>

</CLASSIFICATIONS>

</CLASSIFICATIONS>

<LONG-NAME><L-4 L="EN">0</L-4></LONG-NAME>

<CLASSIFICATION>Index</CLASSIFICATION>

 <LONG-NAME><L-4 L="EN">Abs</L-4></LONG-NAME> <DESC><L-2 L="EN">antilock braking system</L-2></DESC>

<LONG-NAME><L-4 L="EN">Absolute</L-4></LONG-NAME>

<CLASSIFICATION>Condition-Qualifier</CLASSIFICATION>

<DESC><L-2 L="EN">Absolute value</L-2></DESC>

in form of an index</L-2></DESC>

<CATEGORY>BLUEPRINT</CATEGORY>

<span id="page-53-0"></span>**6.5.19 Keywords**

different languages.

Example :

<AR-PACKAGE>

 <ELEMENTS> <KEYWORD-SET>

 <KEYWORDS> <KEYWORD>

</KEYWORD>

<KEYWORD>

 </KEYWORD> <KEYWORD>

</KEYWORD>

 </KEYWORDS> </KEYWORD-SET> </ELEMENTS> </AR-PACKAGE>

 . .

 . . .

55 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

In order to take into account some preliminary requirements for the usage of float

Use Always 1:1 scaling: e.g. internal representation = 10.1 Physical Value

 Only single precision calculations shall be done (float 64 is not recommended) In case the target ECU is known do not use float if the RAM/Stack resources

<L-1 L="EN">**This standard AUTOSAR type shall be mapped as a single precision (32 bit) floating-point number**.</L-1>

<BASE-TYPE-REF DEST="SW-BASE-TYPE">**/AUTOSAR\_PlatformTypes/SwBaseTypes/float32**</BASE-TYPE-REF>

datatypes definition at Application Level, some reccomendations are defined:

<span id="page-54-0"></span>**6.5.20 Guidelines for Float Datatype representation at Application Level**

Usage of float datatype in general impact at low levels of data implementation.

Application datatypes, Implementation datatypes and Base types.

An extract of final arxml at ECU level would be the following:

<SHORT-NAME>**AUTOSAR\_PlatformTypes**</SHORT-NAME>

<SHORT-NAME>**SwBaseTypes**</SHORT-NAME>

<SHORT-NAME>**float32**</SHORT-NAME>

 <CATEGORY>FIXED\_LENGTH</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>

<MEM-ALIGNMENT>**32**</MEM-ALIGNMENT>

<L-4 L="EN">AUTOSAR Platform types</L-4>

 <IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**float32**</SHORT-NAME>

<CATEGORY>VALUE</CATEGORY>

 <SW-DATA-DEF-PROPS-VARIANTS> <SW-DATA-DEF-PROPS-CONDITIONAL>

 </SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>

10.1Pa

…. </AR-PACKAGE> </AR-PACKAGES>

 </SW-DATA-DEF-PROPS-CONDITIONAL> </SW-DATA-DEF-PROPS-VARIANTS>

Recommendations at PortprototypeBlueprint level:

are more critical than CPU load.

 <SHORT-NAME>PLATFORM041</SHORT-NAME> <CATEGORY>SPECIFICATION\_ITEM</CATEGORY>

<BASE-TYPE-ENCODING>**IEEE754**</BASE-TYPE-ENCODING>

<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>

<BYTE-ORDER>MOST-SIGNIFICANT-BYTE-LAST</BYTE-ORDER>

….

 <AR-PACKAGES> <AR-PACKAGE>

 <AR-PACKAGES> <AR-PACKAGE>

 <ELEMENTS> … <SW-BASE-TYPE>

 <LONG-NAME> <L-4 L="EN">**Float**</L-4> </LONG-NAME>

 </SW-BASE-TYPE> … </ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>

<LONG-NAME>

 </LONG-NAME> <ELEMENTS> ….

 <LONG-NAME> <L-4 L="EN">**Float**</L-4> </LONG-NAME>

 <INTRODUCTION> <TRACE>

<P>

 </P> </TRACE> </INTRODUCTION> <SW-DATA-DEF-PROPS>

The Software Component Template [\[3\]](#page-6-8) does not specify clearly how to realize float application datatype. Three level of datatype abstraction are present in Autosar:

 Float should always be used together with SI Unit as physical representation. Float is strictly recommended if for one and the same signal either large range and low precision or small range and high precision is required.

Float should not be used whenever integer precision is sufficient (e.g.

Recommendations for the usage of Float data types in AUTOSAR for Flat Instance

Application datatype which are supposed to implemented with float datatypes simply

They refer to the corresponding IDENTICAL compumethod related to involved

unlimited ([-INF..+INF]) range, defined once into Application level by

the default value 0.0000001 represents machine epsilon for 32bits, IEEE754

• Float is strictly recommended for Pressure ([Pa])

Any physical display representation can be used.

(ISO C standard; C, C++ and Python language constants)

<P> <L-1 L="EN">Examples for usage: glow plugs temperature, oil temperature, environment temperature, temperature differences

 <COMPU-METHOD-REF BASE="CompuMethods" DEST="COMPU-METHOD">**KelvinIdentcl**</COMPU-METHOD-REF> <DATA-CONSTR-REF BASE="DataConstrs" DEST="DATA-CONSTR">**RngUnlimd**</DATA-CONSTR-REF>

differ from other continuos value datatypes in

dataconstrs element *RngUnlimd*

• Float is strictly recommended for Injection Quantity ([kg])

the compatibility rules of AUTOSAR meta model have to be fulfilled

Examples:

Descriptors (SW Signals):

*Compumethod:*

*DataConstrs:*

*swIntendedResolution:*

*Definition of ApplicationDatatype:*

**Remark: use for floating point implementation**</L-1>

<APPLICATION-PRIMITIVE-DATA-TYPE>

<CATEGORY>VALUE</CATEGORY>

<INTRODUCTION>

 </INTRODUCTION> <SW-DATA-DEF-PROPS> <SW-DATA-DEF-PROPS-VARIANTS> <SW-DATA-DEF-PROPS-CONDITIONAL>

<COMPU-METHOD>

</COMPU-METHOD>

<DATA-CONSTR>

 <DATA-CONSTR-RULES> <DATA-CONSTR-RULE>

<DESC/>

</P>

E.g T6, float datatype for temperature:

 <SHORT-NAME NAME-PATTERN="{anyName}">**T6**</SHORT-NAME> <LONG-NAME><L-4 L="EN">**Temperature 6**</L-4> </LONG-NAME> <DESC> <L-2 L="EN">**Generic data type for temperature**</L-2> </DESC>

<SW-CALIBRATION-ACCESS>READ-ONLY</SW-CALIBRATION-ACCESS>

<SW-INTENDED-RESOLUTION>**0.0000001**</SW-INTENDED-RESOLUTION>

 <SHORT-NAME NAME-PATTERN="{anyName}">**KelvinIdentcl**</SHORT-NAME> <LONG-NAME> <L-4 L="EN">Kelvin Identical</L-4> </LONG-NAME>

 <SHORT-NAME NAME-PATTERN="{anyName}">**RngUnlimd**</SHORT-NAME> <LONG-NAME><L-4 L="EN">**Range Unlimited**</L-4></LONG-NAME>

<UNIT-REF BASE="Units" DEST="UNIT">**Kelvin**</UNIT-REF>

<UNIT-REF BASE="Units" DEST="UNIT">**Kelvin**</UNIT-REF>

*Definition of unlimited DataConstrs*

 </SW-DATA-DEF-PROPS-CONDITIONAL> </SW-DATA-DEF-PROPS-VARIANTS> </SW-DATA-DEF-PROPS>

</APPLICATION-PRIMITIVE-DATA-TYPE>

*Definition of CompuMethod*

<CATEGORY>**IDENTICAL**</CATEGORY>

Unit

Temperature ([K]))

56 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

57 of 57 Document ID 207: AUTOSAR\_TR\_SWCModelingGuide - AUTOSAR Confidential -

<PHYS-CONSTRS>

 </PHYS-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES> </DATA-CONSTR>

 <LOWER-LIMIT INTERVAL-TYPE="CLOSED">**-INF**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE="CLOSED">**+INF**</UPPER-LIMIT>