• Editorial: wrap tables in specification

• Extend HwPin attributes

• Modeled State Management

• Support for Service-oriented Vehicle

• Rework of signal-to-service conversion

• Rework of raw data stream configuration

• minor corrections / clarifications /

• Support for MACsec

• Support for firewall

editorial changes

editorial changes

• Removal of REST support

• Rework of diagnostic mapping

• minor corrections / clarifications /

Diagnostic

**Document Title** Specification of ECU Resource Template

**Document Change History**

5

1 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

items

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 60

• Remodeling of Phm contribution

• Support for cryptographic Operations

• Remodeling of Diagnostic Mapping

• minor corrections / clarifications /

• Overhaul of Signal-to-Service

• Support for Raw Data Streams

• Support for Service Versioning

• Overhaul of Software Cluster and introduction of Software Package

• Support for Identity and Access

CppImplementationDataType

• Support for optional elements in

• Rework configuration of adaptive

• Network Management Configuration

• Changed Document Status from Final to

• Introduction of Diagnostic Port Interfaces

• Support for Vehicle Package

editorial changes

Translation

published

Management

structures

• Finish introduction of

platform modules

• DDS Deployment

5

2 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

• Time Synchronization

• Reporting of Security Events

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

• Optional elements in Service Interfaces

• Support for interaction with crypto and

• Interaction with web services

• Signal-to-Service translation

• Support for E2E communication

• Platform Health Management

• Uploadable Software Package

• Secure Communication

persistency

• Initial release

4

3 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

AUTOSAR Release Management

AUTOSAR Release Management

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-8-0) 9

[2 General Hardware Description](#page-12-0) 13

[3 Hardware Type Specific Description](#page-28-0) 29

[A Reference Material](#page-33-0) 34

[B Examples](#page-37-0) 38

5 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

[A.1 Requirements Traceability](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [A.2 Requirements Tracing](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[B.1 Hardware Element](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [B.2 Hierarchy of Hardware Elements](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . 38 [B.3 HwPinGroups and HwPins](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 39

[3.1 HwElement categories](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [3.1.1 Ecu](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [3.1.2 Processing Unit](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [3.1.3 Micro-Controller](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [3.1.4 Memory](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [3.1.5 Communication Controller](#page-29-3) . . . . . . . . . . . . . . . . . . . . 30 [3.1.6 Communication Transceiver](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31 [3.1.7 Digital IO](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.1.8 Analog IO](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.1.9 Timer](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.1.10 Watchdog](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.1.11 SensorActuator](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.2 HwPinGroup categories](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.2.1 CommunicationPort](#page-31-4) . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.3 HwPin categories](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[2.1 Hardware Description Entity](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.2 Hardware Type](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.3 Hardware Element](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.3.1 Multiple occurrence of Hardware Elements](#page-17-0) . . . . . . . . . . . 18 [2.4 Hardware Pin and Pin Group](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.5 Hardware Connection](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [2.5.1 Scope of Connections](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [2.6 Hardware Category Definition](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [2.6.1 Vendor specific extensions of Hardware Category Definition](#page-25-0) . . 26 [2.7 Ecu Resource Variant Handling](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [2.8 Documentation Support](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [2.9 Infrastructural aspects](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[1.1 Scope of the ECU Resource Template](#page-8-1) . . . . . . . . . . . . . . . . . . . 9 [1.2 Overview ECU Resource Template](#page-9-0) . . . . . . . . . . . . . . . . . . . . . 10 [1.3 Document Conventions](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[B.4 Hardware Element Connection](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [B.5 Combined Example](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [B.5.1 Micro-controller description](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42 [B.5.2 Transceiver description](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [B.5.3 Ecu description](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [B.6 Attribute Definition](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [B.7 Attribute Value Example](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[C Glossary](#page-47-0) 48

[D History of Constraints and Specification Items](#page-51-0) 52

[to AUTOSAR Release R4.0.2](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . 52

[to AUTOSAR Release R4.0.3](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . . 52 [D.2.1 Added Constraints in R4.0.3](#page-51-3) . . . . . . . . . . . . . . . . . . . 52

[to AUTOSAR Release R4.1.1](#page-51-4) . . . . . . . . . . . . . . . . . . . . . . . . 52 [D.3.1 Added Constraints in R4.1.1](#page-51-5) . . . . . . . . . . . . . . . . . . . 52 [D.3.2 Added Traceables in R4.1.1](#page-51-6) . . . . . . . . . . . . . . . . . . . . 52

[to AUTOSAR Release R4.1.2](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . 53

[to AUTOSAR Release R4.1.3](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . 53

[to AUTOSAR Release R4.2.1](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . 54

[to AUTOSAR Release R4.2.2](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . 54

[to AUTOSAR Release R4.3.0](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . 54

[to AUTOSAR Release R4.3.1](#page-53-3) . . . . . . . . . . . . . . . . . . . . . . . . 54

[to AUTOSAR Release R4.4.0](#page-53-4) . . . . . . . . . . . . . . . . . . . . . . . . 54

[to AUTOSAR Release R19-11](#page-53-5) . . . . . . . . . . . . . . . . . . . . . . . . 54

[to AUTOSAR Release R20-11](#page-53-6) . . . . . . . . . . . . . . . . . . . . . . . . 54

[to AUTOSAR Release 21-11](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [D.13.1 Added Specification Items in R21-11](#page-54-1) . . . . . . . . . . . . . . . 55 [D.13.2 Changed Specification Items in R21-11](#page-54-2) . . . . . . . . . . . . . 55 [D.13.3 Deleted Specification Items in R21-11](#page-54-3) . . . . . . . . . . . . . . 55 [D.13.4 Added Constraints in R21-11](#page-54-4) . . . . . . . . . . . . . . . . . . . 55 [D.13.5 Changed Constraints in R21-11](#page-54-5) . . . . . . . . . . . . . . . . . 55 [D.13.6 Deleted Constraints in R21-11](#page-54-6) . . . . . . . . . . . . . . . . . . 55

[D.1 Constraint and Specification Item History of this document according](#page-51-1)

[D.2 Constraint and Specification Item History of this document according](#page-51-2)

[D.3 Constraint and Specification Item History of this document according](#page-51-4)

[D.4 Constraint and Specification Item History of this document according](#page-52-0)

[D.5 Constraint and Specification Item History of this document according](#page-52-1)

[D.6 Constraint and Specification Item History of this document according](#page-53-0)

[D.7 Constraint and Specification Item History of this document according](#page-53-1)

[D.8 Constraint and Specification Item History of this document according](#page-53-2)

[D.9 Constraint and Specification Item History of this document according](#page-53-3)

[D.10 Constraint and Specification Item History of this document according](#page-53-4)

[D.11 Constraint and Specification Item History of this document according](#page-53-5)

[D.12 Constraint and Specification Item History of this document according](#page-53-6)

[D.13 Constraint and Specification Item History of this document according](#page-54-0)

6 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

[D.14 Constraint and Specification Item History of this document according](#page-55-0)

[D.15 Constraint and Specification Item History of this document according](#page-55-1)

[E Mentioned Class Tables](#page-57-0) 58

7 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

[to AUTOSAR Release R22-11](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . 56

[to AUTOSAR Release 23-11](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [D.15.1 Added Specification Items in R23-11](#page-55-2) . . . . . . . . . . . . . . . 56 [D.15.2 Changed Specification Items in R23-11](#page-55-3) . . . . . . . . . . . . . 56 [D.15.3 Deleted Specification Items in R23-11](#page-55-4) . . . . . . . . . . . . . . 56 [D.15.4 Added Constraints in R23-11](#page-55-5) . . . . . . . . . . . . . . . . . . . 56 [D.15.5 Changed Constraints in R23-11](#page-56-0) . . . . . . . . . . . . . . . . . 57 [D.15.6 Deleted Constraints in R23-11](#page-56-1) . . . . . . . . . . . . . . . . . . 57

**References**

<span id="page-7-6"></span>[7] Meta Model

<span id="page-7-0"></span>[1] Standardization Template

<span id="page-7-1"></span>[2] Generic Structure Template

(ANSI/IEEE Std 854-1987)

<span id="page-7-3"></span>[4] Software Component Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

<span id="page-7-7"></span>[8] Software Process Engineering Meta-Model Specification

8 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-7-4"></span>[5] AUTOSAR XML Schema Production Rules

<span id="page-7-5"></span>[6] Requirements on ECU Resource Template

AUTOSAR\_FO\_MMOD\_MetaModel

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_CP\_RS\_ECUResourceTemplate

<span id="page-7-2"></span>[3] IEEE standard for radix-independent floating-point arithmetic

One of the most prominent goals of AUTOSAR is the standardization of descriptions relevant for automotive software applications. In this context, the description of under-

This document contains a specification of the modeling elements required to describe the hardware to the necessary extent. One aspect of the ECU Resource Template is to provide the system design engineer with the necessary information to assist the system partitioning, e.g. available memory and communication means of dedicated ECUs. Another aspect of the ECU Resource Template is to support the ECU Configuration engineers and tools with information required for the configuration of the micro-controller

The focus of the ECU Resource Template is to describe an already engineered piece of hardware, its content and structure. It is not in the focus of the ECU Resource Template to support the design of electronics hardware itself. There are established tools and exchange formats to aid in the design of electronics hardware already available. But such tools may be able to export their design using the AUTOSAR ECU Resource

Where applicable, please consult the glossary and the abbreviation list contained in this document. The general characteristics of the ECU Resource Description are introduced followed by a detailed description of the hardware components inside the ECU.

The scope of the ECU Resource Template is the description of ECUs by means of the

The HW Elements are the main describing elements of an ECU, For example: Processing units, memory, peripherals and sensors/actuators. HW Elements have a unique name and can be identified within an ECU description. HW Elements do not necessarily have to be described on the level of an ECU. It is possible to describe HW Elements as parts of other HW Elements. By this means a hierarchical description of

HW Elements provide HW PinGroups and HW Pins for being interconnected among each others. HW PinGroups allow a rough description of how certain groups of HW

9 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

Pins are arranged. The detailed description can be done using the HW Pins.

lying ECU hardware is one of the major topics to resolve.

and ECU abstraction layer residing on a particular ECU.

Template format for later usage in AUTOSAR design tools.

<span id="page-8-1"></span>**1.1 Scope of the ECU Resource Template**

• Hardware PinGroups and Hardware Pins

following basic building blocks:

• Hardware Connections

HW Elements can be created.

• Hardware Elements

<span id="page-8-0"></span>**1 Introduction**

HW Connections are used to describe connections on several levels:

The different levels of abstraction allow to define and gather the required information for the different use-cases of the ECU Resource Template. For a rough understanding how the HW Elements are arranged in the ECU the connections between HW Elements are sufficient. To actually know at which HW Pin a certain signal is provided the detailed

Figure [1.1](#page-9-1) depicts the main elements of an ECU Resource description and their inter-

<span id="page-9-1"></span>**Figure 1.1: Overview of ECU Resource template**

Modeling elements in the ECU Resource Template can be hierarchically organized. A particular ECU (the physical box containing the electronics) can be described as a hierarchical composition of one or more micro-controllers and ECU electronics. Each micro-controller is in turn composed of processing units, memory, peripherals and man-

The same approach can be used to describe a particular ECU in combination with all

The ECU Electronics is the hardware present on the ECU to guarantee the operation of the Processing Units (clock) as well as the conditioning of signals going out of the

10 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

ECU or coming in (communication transceiver, amplifier, discrete electronics).

• connections between HW Elements

• connections between HW PinGroups

<span id="page-9-0"></span>**1.2 Overview ECU Resource Template**

sensors and actuators attached to the ECU.

• connections between HW Pins

HW Pin connections are required.

relations.

agement units.

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-61-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-61-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-58-0) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

11 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

extract shall be applied when the Ecu configuration for the Com stack is created.

be violated because an incomplete model will obviously show inconsistencies.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

<span id="page-10-0"></span>**1.3 Document Conventions**

AUTOSAR XML Schema.

against misconfiguration.

the following meaning:

the class in the overall meta model.

tags of the class are also denoted here.

for implementers of AUTOSAR authoring tools.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

tool.

The headers in the table have the following meaning:

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

field.

([\[1\]](#page-7-0)).

ventions of the standard.

Traceability ([\[1\]](#page-7-0)).

guish between class attributes and owned association ends.

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

12 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-12-0"></span>**2 General Hardware Description**

• hierarchies of hardware elements

• hardware elements

• hardware pin groups

• hardware connections

• hardware pins

connections.

The ECU Resource Template utilizes the basic building blocks

to describe the relevant aspects of the actual hardware. The ECU Resource Template allows however to choose the appropriate level of detail in the description of the hardware, depending on the use case. It also allows to describe arbitrary hardware and its

<span id="page-12-1"></span>**[TPS\_ECUR\_01015] Support of AUTOSAR Basic Software configuration** dThe primary goal of the ECU Resource Template is to support the configuration of the AUTOSAR Basic Software by providing information on the respective hardware and

13 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

the how the hardware is connected to each other.c*[\(RS\\_ECUR\\_00005\)](#page-35-1)*

In figure [2.1](#page-13-1) the overview of the involved classes is shown.

HwAttributeValue + vt: VerbatimString [0..1] «atpVariation» + v: Numerical [0..1]

«atpMixed» HwPinGroupContent

+hwPinGroupContent 0..1

«atpVariation,atpSplitable»

+hwPin 0..1

HwPinGroup

Identifiable

HwPin

Describable

+ functionName: String [0..\*] + packagingPinName: String [0..1] + pinNumber: Integer [0..1]

HwPinConnector

+hwPin 0..\*

ARElement

 -

> Describable HwPinGroupConnector

--- 

-

«atpVariation,atpSplitable»

-

 -

 -

+hwPinConnection

«atpVariation,atpSplitable» +hwPinConnection

0..\*

0..\*

+hwPinGroup 0..\*

«atpVariation,atpSplitable» +hwAttributeValue

0..\*

+hwPinGroup 0..\*

 

Referrable

HwDescriptionEntity

 -

**Figure 2.1: Overview of ECU Resource template classes**

In order to allow flexibility of the ECU Resource Template with respect to the description of a multitude of hardware types the ECU Resource Template only provides the generic means to describe hardware elements and their connectivity. The description

<span id="page-13-2"></span>**[TPS\_ECUR\_01002] Definition of Hardware Elements** dThe [HwDescriptionEn](#page-14-0)[tity](#page-14-0) allows to provide a set of attribute values which are defined by one or more

Please refer to chapter [3](#page-28-0) for details on the actual applicable hardware categories and

14 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-13-1"></span>

--- 

-

«atpVariation,atpSplitable»

HwElement

«atpVariation,atpSplitable» +nestedElement 0..\*

«atpVariation,atpSplitable» +hwPinGroupConnection

<span id="page-13-0"></span>**2.1 Hardware Description Entity**

hardware categories.c*[\(RS\\_ECUR\\_00004\)](#page-35-2)*

corresponding attributes.

0..\*

of specific attributes can be provided according to section [2.6.](#page-22-0)

+hwType 0..1

ARElement HwType

> ---

-

Describable HwElementConnector

0..\*

+hwElementConnection

«atpVariation,atpSplitable»

+hwElement 0..\* AUTOSAR CP R23-11

Identifiable

«atpVariation,atpSplitable»

+hwPinGroup

0..1

The [HwDescriptionEntity](#page-14-0) is able to specify for which hardware categories (see section [2.6\)](#page-22-0) this [HwDescriptionEntity](#page-14-0) is applicable. It is possible to define several

<span id="page-14-5"></span>• **[TPS\_ECUR\_01000] Definition of [HwCategory](#page-23-0)** dIt shall be possible to reference different kinds of [HwCategory](#page-23-0) elements in order to describe different aspects of the hardware (e.g. a Can controller with an integrated Spi channel).c

<span id="page-14-6"></span>• **[TPS\_ECUR\_01001] Extension of [HwCategory](#page-23-0)** dIt shall be possible to extend the standardized [HwCategory](#page-23-0) specification with additional attributes.c*[\(RS\\_-](#page-35-2)*

For more details see section [Vendor specific extensions of Hardware Category](#page-25-0)

<span id="page-14-0"></span>[HwAttributeValue](#page-15-1) \* aggr This aggregation represents a particular hardware

**Tags:**

<span id="page-14-1"></span>hwCategory [HwCategory](#page-23-0) \* ref One of the associations representing one particular

<span id="page-14-2"></span>hwType [HwType](#page-16-1) 0..1 ref This association is used to assign an optional HwType

**Table 2.1: HwDescriptionEntity**

<span id="page-14-4"></span>**[TPS\_ECUR\_01014] Definition of [HwAttributeValue](#page-15-1)** dThe [HwAttributeValue](#page-15-1) is used to specify one value for a predefined attribute. The link of the attribute is defined with the reference to [HwAttributeDef](#page-25-1) in the role [hwAttributeDef](#page-15-2) which is subject

15 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

attribute value.

Point.shortLabel

hwType reference.

xml.sequenceOffset=50

category of the hardware entity. **Tags:** xml.sequenceOffset=30

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

which contains the common attribute values for all occurences of this HwDescriptionEntity. Note that Hw Types can not be redefined and therefore shall not have a

atp.Splitkey=hwAttributeValue, hwAttributeValue.variation

Each [HwDescriptionEntity](#page-14-0) may aggregate several [HwAttributeValue](#page-15-1) ele-

For a description of the [hwType](#page-14-2) reference please refer to section [2.2.](#page-15-0)

references in the role [hwCategory](#page-14-1).

*Class HwDescriptionEntity* (abstract)

*Base ARObject*, *[Referrable](#page-62-0)*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

*Subclasses* [HwElement,](#page-17-1) [HwPin,](#page-19-0) [HwPinGroup,](#page-18-1) [HwType](#page-16-1)

*Note* This meta-class represents the ability to describe a hardware entity.

to variant handling.c*[\(RS\\_ECUR\\_00003,](#page-35-3) [RS\\_ECUR\\_00015\)](#page-35-4)*

The definition of attributes is described in section [2.6.](#page-22-0)

*[\(RS\\_ECUR\\_00004\)](#page-35-2)*

*[ECUR\\_00004\)](#page-35-2)*

[Definition.](#page-25-0)

ments.

<span id="page-14-3"></span>hwAttribute Value

<span id="page-15-5"></span>**[TPS\_ECUR\_01003] Values of hardware attributes** dThe actual value of a [HwAt-](#page-15-1)

• **v** - the value is specified in a numerical representation. The actual value can be

*Note* This metaclass represents the ability to assign a hardware attribute value. Note that v and vt are mutually

AttributeValue.

hardware attribute value.

**Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=systemDesignTime

annotation Annotation 0..1 aggr Optional annotation that can be added to each Hw

<span id="page-15-2"></span>hwAttributeDef [HwAttributeDef](#page-25-1) 0..1 ref This association represents the definition of the particular

**Table 2.2: HwAttributeValue**

<span id="page-15-8"></span>**[constr\_11001] Multiplicity of [HwAttributeValue](#page-15-1).[hwAttributeDef](#page-15-2)** dFor each

<span id="page-15-6"></span>**[TPS\_ECUR\_01016] Definition of [HwType](#page-16-1)** dThe [HwType](#page-16-1) is used to gather attribute values for elements which can occur several times in an Ecu and will not change due

For details on the multiple occurrence of hardware elements please refer to section

A [HwType](#page-16-1) is an [ARElement](#page-57-1) which inherits from [HwDescriptionEntity](#page-14-0). The features of [ARElement](#page-57-1) allow the hardware type to have a name and stand for its own inside some package. The features of [HwDescriptionEntity](#page-14-0) allow the hardware

<span id="page-15-7"></span>**[TPS\_ECUR\_01017] Attribute values defined in the [HwType](#page-16-1) are applicable for all occurrences of this [HwType](#page-16-1)** dThe attribute values defined in the [HwType](#page-16-1) are applicable for all occurrences of this [HwType](#page-16-1), although it is possible to override the value in

16 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

type to describe hardware categories and attribute values (see section [2.1\)](#page-13-0).

<span id="page-15-4"></span>v Numerical 0..1 attr This represents a numerical hardware attribute value.

<span id="page-15-3"></span>vt VerbatimString 0..1 attr This represents a textual hardware attribute value.

[HwAttributeValue](#page-15-1) the reference in the role [hwAttributeDef](#page-15-2) shall exist.c*()*

[tributeValue](#page-15-1) can be provided in one of two ways:

subject to variant handling.

*Class* **HwAttributeValue**

*Base ARObject*

<span id="page-15-0"></span>**2.2 Hardware Type**

to their multiple usage.c*()*

the [HwElement](#page-17-1).c*()*

[2.3.1.](#page-17-0)

<span id="page-15-1"></span>exclusive.

*Aggregated by [HwDescriptionEntity](#page-14-0)*[.hwAttributeValue](#page-14-3)

*Attribute Type Mult. Kind Note*

• **vt** - the value is specified in a textual representation.

c*[\(RS\\_ECUR\\_00003,](#page-35-3) [RS\\_ECUR\\_00004,](#page-35-2) [RS\\_ECUR\\_00015\)](#page-35-4)*

For more details see section [Ecu Resource Variant Handling.](#page-26-0)

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

For more details see section [Hardware Element.](#page-16-0)

the hardware element level.

*Aggregated by* [ARPackage](#page-57-2)[.element](#page-58-1)

<span id="page-16-0"></span>**2.3 Hardware Element**

*[ECUR\\_00018\)](#page-36-0)*

*Class* **HwType**

the role [hwType](#page-14-2). The definition of [HwType](#page-16-1)s is not hierarchical.c*()*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

**Tags:** atp.recommendedPackage=HwTypes

*PackageableElement*, *[Referrable](#page-62-0)*

*Attribute Type Mult. Kind Note* – – – – –

controller can be described.c*[\(RS\\_ECUR\\_00004\)](#page-35-2)*

describe a set of attributes (see section [2.1](#page-13-0) for details).

possible categories and attributes are defined in HwCategory.

<span id="page-16-4"></span>**[constr\_3511] [HwType](#page-16-1) shall not have a reference to another [HwType](#page-16-1)** dA [HwType](#page-16-1) (being a [HwDescriptionEntity](#page-14-0)) shall not have a reference to another [HwType](#page-16-1) in

The [HwType](#page-16-1) does not specify any structural features of the hardware. The description of hardware pin groups, hardware pins and hardware connections is only possible at

*Note* This represents the ability to describe Hardware types on an abstract level. The particular types of

*Base [ARElement](#page-57-1)*, *ARObject*, *CollectableElement*, *[HwDescriptionEntity](#page-14-0)*, *[Identifiable](#page-59-0)*, *MultilanguageReferrable*,

**Table 2.3: HwType**

<span id="page-16-2"></span>**[TPS\_ECUR\_01005] The [HwElement](#page-17-1) describes one piece of hardware** dThe [HwElement](#page-17-1) describes how one piece of hardware - as a building block - is contributing to the overall circuit describing the ECU. It can be used to describe any hardware, independent of their granularity and scale. So an ECU can be described as a whole, the connected sensors and actuators, the built-in micro-controller and communication transceiver. But also the processing cores and the memory segments inside the micro-

<span id="page-16-3"></span>**[TPS\_ECUR\_01018] [HwElement](#page-17-1) is self contained** dEach [HwElement](#page-17-1) can be described in a self contained way because the [HwElement](#page-17-1) is an [ARElement](#page-57-1).c*[\(RS\\_-](#page-36-0)*

Each [HwElement](#page-17-1) inherits from [HwDescriptionEntity](#page-14-0) and is therefore capable to

<span id="page-16-5"></span>**[TPS\_ECUR\_01019] [HwElement](#page-17-1) can refer to a [HwType](#page-16-1)** dEach [HwElement](#page-17-1) can optionally refer to a [HwType](#page-16-1) element in the role [hwType](#page-14-2). In the [HwType](#page-16-1) the attribute values, which are common for all occurrences of the hardware type, are described. In case the [HwElement](#page-17-1) provides an attribute value which is also provided in the refer-

17 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

enced [HwType](#page-16-1) the attribute value from the [HwElement](#page-17-1) takes precedence.c*()*

The features of the [nestedElement](#page-17-2) reference are specified in section [2.3.1.](#page-17-0)

<span id="page-16-1"></span>hardware are distinguished by the category. This category determines the applicable attributes. The

The [HwElement](#page-17-1) can describe several [HwPinGroup](#page-18-1) elements which are contained in

The hardware element can describe several [HwElementConnector](#page-20-1) elements which are contained in the role [hwElementConnection](#page-17-4) (for details on the [HwElement-](#page-20-1)

*Note* This represents the ability to describe Hardware Elements on an instance level. The particular types of

*Base [ARElement](#page-57-1)*, *ARObject*, *CollectableElement*, *[HwDescriptionEntity](#page-14-0)*, *[Identifiable](#page-59-0)*, *MultilanguageReferrable*,

<span id="page-17-3"></span>hwPinGroup [HwPinGroup](#page-18-1) \* aggr This aggregation is used to describe the connection

<span id="page-17-2"></span>nestedElement [HwElement](#page-17-1) \* ref This association is used to establish hierarchies of hw

**Table 2.4: HwElement**

<span id="page-17-5"></span>**[TPS\_ECUR\_01020] Hierarchy of hardware** dThe hierarchy of hardware is described via referencing the contained hardware elements with the role [nestedElement](#page-17-2). The containment hierarchy of hardware elements is not represented as a hierarchical struc-

18 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-17-1"></span>hardware are distinguished by the category. This category determines the applicable attributes. The

<span id="page-17-4"></span>[HwElementConnector](#page-20-1) \* aggr This represents one particular connection between two

**Tags:**

**Tags:**

**Tags:**

hardware elements.

xml.sequenceOffset=110

**Stereotypes:** atpSplitable; atpVariation

Connection.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

element has no pins but only pingroups. **Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Element.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

atp.Splitkey=nestedElement.hwElement, nested

Group.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

xml.sequenceOffset=90

any hierarchy level).

xml.sequenceOffset=70

atp.Splitkey=hwPinGroup.shortName, hwPin

atp.Splitkey=hwElementConnection, hwElement

facilities of a hardware element. Note that hardware

elements. Note that one particular HwElement can be target of this association only once. I.e. multiple instantiation of the same HwElement is not supported (at

the role [hwPinGroup](#page-17-3) (for details on the [HwPinGroup](#page-18-1) refer to section [2.4\)](#page-18-0).

possible categories and attributes are defined in HwCategory.

**Tags:** atp.recommendedPackage=HwElements

[Connector](#page-20-1) refer to section [2.5\)](#page-20-0).

*Aggregated by* [ARPackage](#page-57-2)[.element](#page-58-1)

hwElement Connection

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*PackageableElement*, *[Referrable](#page-62-0)*

*Attribute Type Mult. Kind Note*

<span id="page-17-0"></span>**2.3.1 Multiple occurrence of Hardware Elements**

ture in the XML description but as linked list.c*()*

*Class* **HwElement**

This modeling allows the usage of different ARXML files for the description of the container hardware element and the nested hardware elements. E.g. the CPU is described by a Semiconductor-Vendor, the project specific usage of such a CPU is described by

<span id="page-18-3"></span>**[constr\_3512] No support of multiple instantiation** dAn essential constraint is that each [HwElement](#page-17-1) can only be target of one [nestedElement](#page-17-2) reference. This means that there is no concept of multiple instantiation of hardware elements. If the same hardware element shall be used several times (using the [nestedElement](#page-17-2) reference) each occurrence has to have its own description. This is also true for nested elements

Thus the hardware element and all its structural features (hardware pin groups, hardware pins and hardware connections) need to be cloned. There is however the possi-

The [HwPinGroup](#page-18-1) allows to describe dedicated channels of connectivity for hardware elements. It can be used to describe grouped hardware ports like ADC and DIO. It can structure the port information hierarchically. At the detailed level it can be used to

Each [HwPinGroup](#page-18-1) is [Identifiable](#page-59-0). A [HwPinGroup](#page-18-1) can only exist inside a [HwEle-](#page-17-1)

Each [HwPinGroup](#page-18-1) inherits from [HwDescriptionEntity](#page-14-0) and is therefore capable to

The content of the [HwPinGroup](#page-18-1) is aggregated in the role [hwPinGroupContent](#page-18-2).

*Note* This meta-class represents the ability to describe groups of pins which are used to connect hardware

**Table 2.5: HwPinGroup**

The [HwPinGroupContent](#page-19-1) can contain [HwPinGroup](#page-18-1) and [HwPin](#page-19-0). The [HwPinGroup-](#page-19-1)[Content](#page-19-1) is defined as «atpMixed» (see Generic Structure Template [\[2\]](#page-7-1)). The elements contained in the [HwPinGroupContent](#page-19-1) ([HwPinGroup](#page-18-1) and [HwPin](#page-19-0)) can occur in an arbitrary order and multiple times. This allows to describe the ordered occurrence

19 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

*Base ARObject*, *[HwDescriptionEntity](#page-14-0)*, *[Identifiable](#page-59-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-0)*

<span id="page-18-1"></span>elements. This group acts as a bundle of pins. Thereby they allow to describe high level connections. Pin

[HwPinGroupContent](#page-19-1) 0..1 aggr This aggregation describes the contained pins/pin groups.

bility to reference the same [HwType](#page-16-1) from several [HwElement](#page-17-1) clones.

the ECU vendor.

of the referenced nested element.c*()*

<span id="page-18-0"></span>**2.4 Hardware Pin and Pin Group**

describe a set of attributes (see section [2.1](#page-13-0) for details).

*Aggregated by* [HwElement](#page-17-1)[.hwPinGroup,](#page-17-3) [HwPinGroupContent](#page-19-1)[.hwPinGroup](#page-19-2) *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

groups can even be nested.

describe individual hardware pins.

[ment](#page-17-1) or another [HwPinGroup](#page-18-1).

*Class* **HwPinGroup**

<span id="page-18-2"></span>hwPinGroup Content

of pins and pin groups within pin groups. One major use-case is to describe physical

<span id="page-19-3"></span>hwPin [HwPin](#page-19-0) 0..1 aggr This aggregation represents a hardware pin in a hardware

<span id="page-19-2"></span>hwPinGroup [HwPinGroup](#page-18-1) 0..1 aggr This aggregation represents a nested hardware pin group.

**Table 2.6: HwPinGroupContent**

Each [HwPin](#page-19-0) is [Identifiable](#page-59-0). A [HwPin](#page-19-0) can only exist inside a [HwPinGroupCon-](#page-19-1)

Each [HwPin](#page-19-0) inherits from [HwDescriptionEntity](#page-14-0) and is therefore capable to de-

functionName String \* attr This attribute describes the function of the pin (e.g. CLK

**Table 2.7: HwPin**

<span id="page-19-7"></span>**[TPS\_ECUR\_01039] Semantics of [HwPin](#page-19-0) attributes** dThe attributes [packaging-](#page-19-4)[PinName](#page-19-4) and [functionName](#page-19-5) shall be used to describe the semantics of the [HwPin](#page-19-0). The [shortName](#page-62-1) of the [HwPin](#page-19-0) does not carry any defined standardized semantics.c

20 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-19-6"></span>pinNumber Integer 0..1 attr This attribute contains the physical pin number.

for Clock).

<span id="page-19-5"></span>String 0..1 attr This attribute contains the name of the pin according to

<span id="page-19-1"></span>pin group.

Point.shortLabel

**Tags:**

**Tags:**

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=hwPinGroup.shortName, hwPin

the packaging of the hardware element (e.g. A03).

xml.roleWrapperElement=false

Group.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

xml.roleWrapperElement=false

atp.Splitkey=hwPin.shortName, hwPin.variation

connectors and plugs with chambers and pins.

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

[tent](#page-19-1) and therefore indirectly in a [HwPinGroup](#page-18-1).

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

*Aggregated by* [HwPinGroupContent.](#page-19-1)[hwPin](#page-19-3)

scribe a set of attributes (see section [2.1](#page-13-0) for details).

*Note* This meta-class represents the possibility to describe a hardware pin.

*Base ARObject*, *[HwDescriptionEntity](#page-14-0)*, *[Identifiable](#page-59-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-0)*

*Note* This meta-class specifies a mixture of hwPins and hwPinGroups.

*Class* <<atpMixed>> **HwPinGroupContent**

*Aggregated by* [HwPinGroup.](#page-18-1)[hwPinGroupContent](#page-18-2)

*Base ARObject*

<span id="page-19-0"></span>*Class* **HwPin**

<span id="page-19-4"></span>packagingPin Name

*[\(RS\\_ECUR\\_00003\)](#page-35-3)*

Note: For new descriptions of [HwPin](#page-19-0)s, usage of [packagingPinName](#page-19-4) is preferred over [pinNumber](#page-19-6). The [pinNumber](#page-19-6) can additionally be used to specify a numerical

Connections can be described on several levels in the ECU Resource Template. This

<span id="page-20-5"></span>**[TPS\_ECUR\_01006] Connections between [HwElement](#page-17-1)s** dThe [HwElementCon](#page-20-1)[nector](#page-20-1) allows to describe the connection between two [HwElement](#page-17-1)s. It is not meant to describe the actual technical connectivity between the two hardware elements. It is used to describe the general connectivity between the hardware elements.c*[\(RS\\_-](#page-35-5)*

*Note* This meta-class represents the ability to connect two hardware elements. The details of the connection

hwElement [HwElement](#page-17-1) \* ref This association connects two hardware elements.

<span id="page-20-4"></span><span id="page-20-2"></span>[HwPinConnector](#page-21-1) \* aggr This represents one particular connection between two

**Tags:**

<span id="page-20-3"></span>[HwPinGroupConnector](#page-21-2) \* aggr This represents one particular connection between two

**Tags:**

**Table 2.8: HwElementConnector**

<span id="page-20-6"></span>**[constr\_11002] Multiplicity of [HwElementConnector](#page-20-1).[hwElement](#page-20-2)** dFor each [HwElementConnector](#page-20-1) there shall exist exactly 2 references in the role [hwElement](#page-20-2).c

The [HwPinGroupConnector](#page-21-2) allows to describe the connection between two [HwPin-](#page-18-1)

21 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

hardware pins. This connection shall be used if

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=hwPinConnection, hwPin Connection.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

Connection.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

atp.Splitkey=hwPinGroupConnection, hwPinGroup

xml.sequenceOffset=60

xml.sequenceOffset=50

hardware pin groups.

pin-to-pin-connection is to be described but no description of the connection between the hierarchical composition of HwPinGroups (using HwPinGroupConnector) is required.

allows the expression of details on the needed level of abstraction.

ordering of the pins.

<span id="page-20-0"></span>**2.5 Hardware Connection**

*[ECUR\\_00006,](#page-35-5) [RS\\_ECUR\\_00016\)](#page-36-1)*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

<span id="page-20-1"></span>can be refined by hwPinGroupConnection.

*Class* **HwElementConnector**

*Base ARObject*, *[Describable](#page-59-1)*

hwPin Connection

hwPinGroup Connection

*()*

[Group](#page-18-1)s.

*Aggregated by* [HwElement](#page-17-1)[.hwElementConnection](#page-17-4)

hardware pins. The connected pins shall match the connection provided by the parent hwPinGroup

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=hwPinConnection, hwPin Connection.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

*Class* **HwPinGroupConnector**

*Base ARObject*, *[Describable](#page-59-1)*

hwPin Connection

[Group](#page-21-3).c*()*

*Class* **HwPinConnector**

*Base ARObject*, *[Describable](#page-59-1)*

<span id="page-21-0"></span>**2.5.1 Scope of Connections**

connection.

chical scope encloses

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to connect two pins.

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Aggregated by* [HwElementConnector](#page-20-1)[.hwPinGroupConnection](#page-20-3) *Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to connect two pin groups.

<span id="page-21-4"></span><span id="page-21-2"></span>[HwPinConnector](#page-21-1) \* aggr This represents one particular connection between two

**Tags:**

<span id="page-21-3"></span>hwPinGroup [HwPinGroup](#page-18-1) \* ref This association connects two hardware pin groups.

**Table 2.9: HwPinGroupConnector**

<span id="page-21-7"></span>**[constr\_11003] Multiplicity of [HwPinGroupConnector](#page-21-2).[hwPinGroup](#page-21-3)** dFor each [HwPinGroupConnector](#page-21-2) there shall exist exactly 2 references in the role [hwPin-](#page-21-3)

The [HwPinConnector](#page-21-1) allows to describe the connection between two [HwPin](#page-19-0)s.

*Aggregated by* [HwElementConnector](#page-20-1)[.hwPinConnection,](#page-20-4) [HwPinGroupConnector.](#page-21-2)[hwPinConnection](#page-21-4)

[tor](#page-21-1) there shall exist exactly 2 references in the role [hwPin](#page-21-5).c*()*

<span id="page-21-5"></span>hwPin [HwPin](#page-19-0) \* ref This association connects two hardware pins.

<span id="page-21-1"></span>**Table 2.10: HwPinConnector**

<span id="page-21-8"></span>**[constr\_11004] Multiplicity of [HwPinConnector](#page-21-1).[hwPin](#page-21-5)** dFor each [HwPinConnec-](#page-21-1)

The hardware connections are part of a hardware element and connect the two artifacts via references to the description of the artifacts. In principle such references can refer to any hardware element and its features in the input information. But the scope of connections is restricted based on the containing hardware element of the hardware

<span id="page-21-6"></span>**[constr\_3513] Scope of connections** dEach hardware connection shall only connect features which both are in the hierarchical scope of the hardware element. The hierar-

22 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

Connection.

• all features belonging to the hardware element containing the connection

connection.

c*()*

shown.

• all features belonging to hardware elements which are referenced directly and indirectly in the [nestedElement](#page-17-2) relation from the hardware element containing

Especially it is allowed to specify connections in hardware elements which are in

**–** even the connections inside another hierarchical hardware element (e.g. be-

**–** even the connections crossing hierarchical levels (e.g. between "Can" and

**–** only the connections inside the hardware element "MicroController" (e.g. be-

deeper hierarchical level and also connections which cross hierarchical levels.

In the example from figure [B.1](#page-41-1) the following connections are allowed:

• connections specified in the scope of hardware element "MyEcu"

**–** all the shown connections can be specified on this level

tween "Pu1" and "Can") can be specified on this level

• connections specified in the scope of hardware element "MicroController"

The definition of dedicated hardware types allows a flexible usage of the ECU Resource Template. Since the definition of hardware types and the applicable attributes is specified as an AUTOSAR XML file itself it can be updated and extended without the

In figure [2.2](#page-23-1) the relationship between the definition and the description of hardware is

23 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

"Trcv") can be specified on this level

<span id="page-22-0"></span>**2.6 Hardware Category Definition**

needs to update the AUTOSAR XML-Schema.

tween "Pu1" and "Can") can be specified.

HwDescriptionEntity

HwAttributeValue + vt: VerbatimString [0..1] «atpVariation» + v: Numerical [0..1]

«atpVariation,atpSplitable»

GeneralAnnotation Annotation

+annotation 0..1

+hwAttributeValue 0..\*

ARElement AtpDefinition

Identifiable

ARElement

<span id="page-23-1"></span>**Figure 2.2: Definition of hardware categories**

The element [HwCategory](#page-23-0) specifies what type of hardware is defined. This can be a for example a memory segment, a processing unit, a communication transceiver etc.

The [HwCategory](#page-23-0) is later referenced from the [HwDescriptionEntity](#page-14-0) in the role [hwCategory](#page-14-1) to describe what type of hardware is described. Possible values for the [shortName](#page-62-1) of the [HwCategory](#page-23-0) element are defined in [\[TPS\\_ECUR\\_01041\]](#page-28-3) and

*Note* This metaclass represents the ability to declare hardware categories and its particular attributes.

*Base [ARElement](#page-57-1)*, *ARObject*, *AtpDefinition*, *CollectableElement*, *[Identifiable](#page-59-0)*, *MultilanguageReferrable*,

hwAttributeDef [HwAttributeDef](#page-25-1) \* aggr This aggregation describes particular hardware attribute

**Table 2.11: HwCategory**

The [HwAttributeDef](#page-25-1) specifies one attribute which is applicable for the [HwCate-](#page-23-0)

The type of the attribute is specified by the [category](#page-61-1). Applicable values for the

24 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

[category](#page-61-1) of [HwAttributeDef](#page-25-1) are defined in [\[TPS\\_ECUR\\_01040\]](#page-24-0).

definition.

 -

Unit + factorSiToUnit: Float [0..1] + offsetSiToUnit: Float [0..1]

The [HwCategory](#page-23-0) may contain several [HwAttributeDef](#page-25-1) elements.

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

<span id="page-23-0"></span>**Tags:** atp.recommendedPackage=HwCategorys

<span id="page-23-2"></span>*PackageableElement*, *[Referrable](#page-62-0)*

*Attribute Type Mult. Kind Note*

The name of the attribute is defined in the [shortName](#page-62-1).

--- 

0..1

0..\*

-

+hwAttributeDef

+hwCategory

HwCategory

HwAttributeDef

+ isRequired: Boolean [0..1]

+hwAttributeDef 0..\*

Identifiable

+hwAttributeLiteral 0..\* +unit 0..1

HwAttributeLiteralDef

[\[TPS\\_ECUR\\_01045\]](#page-31-5).

*Class* **HwCategory**

*Aggregated by* [ARPackage](#page-57-2)[.element](#page-58-1)

[gory](#page-23-0).

AUTOSAR CP R23-11

Referrable

ARElement HwType

+hwType 0..1

ARElement

+nestedElement 0..\*

HwElement

«atpVariation,atpSplitable»

<span id="page-24-2"></span>**[constr\_3500] [category](#page-61-1) of [HwAttributeDef](#page-25-1) shall not be extended** dIn contrast to the general rule that [category](#page-61-1) can be extended by user-specific values it is **not allowed** to extend the meaning of the attribute [category](#page-61-1) of meta-class [HwAttribut-](#page-25-1)

The values of a boolean attribute can be provided in

• numerical format '1' (true) / '0' (false) (using the [v](#page-15-4) element of

value has to fit in a signed / unsigned 64-bit number space.

floating point of the IEEE 754-1985 standard [\[3\]](#page-7-2).

ENUMERATION Defines an enumeration attribute. The possible enumeration literals are defined

**Table 2.12: [HwAttributeDef](#page-25-1) categories**

The element [isRequired](#page-25-2) specifies whether the attribute is mandatory for the defined

<span id="page-24-1"></span>**[TPS\_ECUR\_01031] Definition of attribute unit** dOptionally the attribute definition can have a reference to a [Unit](#page-63-0) element which specifies in which unit the value of this

For details on the [Unit](#page-63-0) specification please refer to the Software Component Tem-

25 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

with the element [vt](#page-15-3).

[HwAttributeValue](#page-15-1).

[HwAttributeValue](#page-15-1).

• textual format 'true' / 'false' (using the [vt](#page-15-3) element of [HwAttributeValue](#page-15-1)

The values of an integer attribute can be a signed / unsigned whole number. The

The value of a float attribute is represented as an IEEE double-precision 64-bit

The value of an enumeration attribute is provided as text in the [vt](#page-15-3) element of

The value of a string attribute is provided as text in the [vt](#page-15-3) element of

<span id="page-24-0"></span>**[TPS\_ECUR\_01040] Standardized categories for [HwAttributeDef](#page-25-1)** d

[HwAttributeValue](#page-15-1)

**Category Description**

BOOLEAN Defines a boolean attribute.

INTEGER Defines an integer attribute.

FLOAT Defines a float attribute.

STRING Defines a string attribute.

attribute shall be specified.c*[\(RS\\_ECUR\\_00014\)](#page-35-6)*

c*[\(RS\\_ECUR\\_00006\)](#page-35-5)*

[HwCategory](#page-23-0).

plate [\[4\]](#page-7-3).

[eDef](#page-25-1)c*()*

definition. Only applicable if the category of the Hw

hardware attribute. This is optional due to the fact that

AttributeDef equals Enumeration.

required to be provided.

there are textual attributes.

*Class* **HwAttributeDef**

<span id="page-25-4"></span>hwAttribute Literal

*Aggregated by* [HwCategory.](#page-23-0)[hwAttributeDef](#page-23-2)

*Class* **HwAttributeLiteralDef**

are described.

*Aggregated by* [HwAttributeDef](#page-25-1)[.hwAttributeLiteral](#page-25-4)

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory *Note* This metaclass represents the ability to define a particular hardware attribute.

*Base ARObject*, *[Identifiable](#page-59-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-0)*

*Attribute Type Mult. Kind Note*

[tributeDef](#page-25-1) the attribute [isRequired](#page-25-2) shall exist.c*()*

AttributeDef equals Enumeration. *Base ARObject*, *[Identifiable](#page-59-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-0)*

*Attribute Type Mult. Kind Note* – – – – –

specific usage the following rules shall be respected:

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

AttributeEnumerationLiterals specify the available literals.

<span id="page-25-1"></span>The category of this element defines the type of the attributeValue. If the category is Enumeration the hw

[HwAttributeLiteralDef](#page-25-3) \* aggr The available EnumerationLiterals of the Enumeration

<span id="page-25-2"></span>isRequired Boolean 0..1 attr This attribute specifies if the defined attribute value is

unit [Unit](#page-63-0) 0..1 ref This association specifies the physical unit of the defined

**Table 2.13: HwAttributeDef**

<span id="page-25-6"></span>**[constr\_11005] Multiplicity of [HwAttributeDef](#page-25-1).[isRequired](#page-25-2)** dFor each [HwAt-](#page-25-1)

In case the [category](#page-61-1) of the [HwAttributeDef](#page-25-1) is set to Enumeration the applicable

*Note* One available EnumerationLiteral of the Enumeration definition. Only applicable if the category of the Hw

<span id="page-25-3"></span>**Table 2.14: HwAttributeLiteralDef**

In example [B.8](#page-45-1) the definition of some attributes for the MemorySegment [HwCategory](#page-23-0)

In order to allow the description of arbitrary hardware and their relationships the ECU Resource Template allows the extension of the definition of hardware categories and and hardware attributes. When extending the ECU Resource Description for vendor

<span id="page-25-5"></span>• **[TPS\_ECUR\_01021] Definition of new hardware categories** dNew [HwCate](#page-23-0)[gories](#page-23-0) for [HwElement](#page-17-1) and [HwPinGroup](#page-18-1) and [HwPin](#page-19-0) can be defined if they are different from the already defined categories. This definition shall be in a pack-

26 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-25-0"></span>**2.6.1 Vendor specific extensions of Hardware Category Definition**

enumeration literals are specified with the element [HwAttributeLiteralDef](#page-25-3).

age which is not the [AUTOSAR](#page-58-0) package. A [HwDescriptionEntity](#page-14-0) shall then

For more details on the already defined categories see chapter [Hardware Type](#page-28-0)

For more details on the already existing hardware categories see chapter [Hard-](#page-28-0)

<span id="page-26-2"></span>• **[TPS\_ECUR\_01023] No redefinition of hardware attributes** dAn extension of the standardized [HwCategory](#page-23-0) shall not define the same hardware attributes as

<span id="page-26-3"></span>• **[TPS\_ECUR\_01024] Extension of enumeration** dAn existing enumeration at-

For more details on existing enumerations attributes see chapter [Hardware Type](#page-28-0)

<span id="page-26-4"></span>• **[TPS\_ECUR\_01025] No removal od existing enumeration literals** dEnumeration literals shall not be removed from the specified enumeration at-

For more details on existing enumerations attributes see chapter [Hardware Type](#page-28-0)

<span id="page-26-5"></span>• **[TPS\_ECUR\_01026] No change of category** dThe category (type) of specified

<span id="page-26-6"></span>• **[TPS\_ECUR\_01027] No change of [isRequired](#page-25-2) value** dThe value of the [is-](#page-25-2)

<span id="page-26-7"></span>• **[TPS\_ECUR\_01028] No change of [Unit](#page-63-0) value** dThe value of the [Unit](#page-63-0) element

For details on the AUTOSAR variant handling support please refer to the *AUTOSAR*

27 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

For more details see chapter [Hardware Type Specific Description.](#page-28-0)

[Required](#page-25-2) element shall not be changed for specified attributes.c*()*

For more details see chapter [Hardware Type Specific Description.](#page-28-0)

For more details see chapter [Hardware Type Specific Description.](#page-28-0)

*Generic Structure Template* [\[2\]](#page-7-1). The structure is shown in figure [2.1.](#page-13-1)

shall not be changed for specified attributes.c*()*

<span id="page-26-1"></span>• **[TPS\_ECUR\_01022] Extension of existing hardware categories** dAn existing [HwCategory](#page-23-0) can be extended with new attribute definitions. The extension is via defining a [HwCategory](#page-23-0) of the same name as the standardized one in a different package than [AUTOSAR](#page-58-0). A [HwDescriptionEntity](#page-14-0) shall then reference

reference the extended [HwCategory](#page-23-0).c*()*

the standardized and the extended [HwCategory](#page-23-0).c*()*

already defined in the standardized [HwCategory](#page-23-0).c*()*

tribute can be extended with new enumeration literals.c*()*

[Specific Description.](#page-28-0)

[Specific Description.](#page-28-0)

[Specific Description.](#page-28-0)

attributes shall not be changed.c*()*

<span id="page-26-0"></span>**2.7 Ecu Resource Variant Handling**

tributes.c*()*

[ware Type Specific Description.](#page-28-0)

<span id="page-27-4"></span>**[TPS\_ECUR\_01029] Support for variant handling** dIn the description of a hardware

The existence of a [HwPinGroup](#page-18-1) can be variant via the aggregation role [hwPinGroup](#page-17-3) from [HwElement](#page-17-1). So different alternatives of [HwPinGroup](#page-18-1) can be specified. The content of the [HwPinGroup](#page-18-1) can as well be variant via the roles [hwPinGroup](#page-19-2) and

The existence of a [HwElementConnector](#page-20-1) can be variant via the aggregation role [hwElementConnection](#page-17-4) from [HwElement](#page-17-1). The existence of individual [HwPin-](#page-21-2)[GroupConnector](#page-21-2)s and [HwPinConnector](#page-21-1)s in several roles is as well subject to vari-

For the description of attribute values the existence of the [HwAttributeValue](#page-15-1) and

AUTOSAR provides support for integrated and well structured documentation. More details about the AUTOSAR Documentation Support concept can be found in the

<span id="page-27-5"></span>**[TPS\_ECUR\_01030] Documentation support** dAn optional documentation block can be applied to any [Identifiable](#page-59-0) and [Describable](#page-59-1) element in an Ecu Resource Description. This type of documentation is typically used to capture a short introduction

<span id="page-27-2"></span>**[TPS\_ECUR\_01032] Modeling of ECU Resource metamodel** dThe modeling of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels is

<span id="page-27-3"></span>**[TPS\_ECUR\_01033] Transformation of the ECU Resource metamodel to schema definition** dThe transformation of the ECU Resource metamodel to schema definitions is done according to the XML Schema Production Rules [\[5\]](#page-7-4).c*[\(RS\\_ECUR\\_00013\)](#page-35-8)*

28 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

about the role of an element or respectively how it is built.c*[\(RS\\_ECUR\\_00017\)](#page-36-2)*

done according to the Generic Structure Template [\[2\]](#page-7-1).c*[\(RS\\_ECUR\\_00012\)](#page-35-7)*

element the following relationships are subject to variant handling:

the actual [v](#page-15-4) element are subject to variability (see also figure [2.2\)](#page-23-1).

• [nestedElement](#page-17-2)

• [hwElementConnection](#page-17-4)

[hwPin](#page-19-3) from the [HwPinGroupContent](#page-19-1).

<span id="page-27-0"></span>**2.8 Documentation Support**

<span id="page-27-1"></span>**2.9 Infrastructural aspects**

AUTOSAR Generic Structure Template [\[2\]](#page-7-1).

• [hwPinGroup](#page-17-3)

c*[\(RS\\_ECUR\\_00015\)](#page-35-4)*

ability.

<span id="page-28-0"></span>**3 Hardware Type Specific Description**

<span id="page-28-1"></span>**3.1 HwElement categories**

c*[\(RS\\_ECUR\\_00003\)](#page-35-3)*

<span id="page-28-4"></span>as Ecu.c*[\(RS\\_ECUR\\_00007\)](#page-35-9)*

<span id="page-28-2"></span>**3.1.1 Ecu**

**[HwCategory](#page-23-0) Description** [Ecu](#page-28-4) Describes an Ecu

[ProcessingUnit](#page-29-4) Describes a micro-controller core [MicroController](#page-29-5) Describes a micro-controller [MemorySegment](#page-29-6) Describes a memory segment [CommunicationController](#page-29-7) Describes a communication controller [CommunicationTransceiver](#page-30-3) Describes a communication transceiver [Digital](#page-30-4) Describes a digital IO peripheral [Analog](#page-30-5) Describes an analog IO peripheral [Timer](#page-31-6) Describes a timer peripheral [Watchdog](#page-31-7) Describes a watchdog peripheral [SensorActuator](#page-31-8) Describes sensors and actuators

Currently no special attributes are defined for the ECU.

processing units with several AUTOSAR Stack instances running.

icated attributes of specific hardware elements (e.g. memory size).

partly or complete engineered ECU with the ECU Resource Template.

<span id="page-28-3"></span>**[TPS\_ECUR\_01041] Standardized [HwCategories](#page-23-0) for [HwElement](#page-17-1)** d

Chapter [2](#page-12-0) introduced the general building blocks which are provided to describe hardware elements and their relationships. But in order to use the information from the ECU Resource Description to aid the configuration of an ECU there is need to describe ded-

The following sections deal with the special elements that are necessary to specify a

**Table 3.1: [HwElement](#page-17-1) [HwCategories](#page-23-0)**

<span id="page-28-5"></span>**[TPS\_ECUR\_01034] [HwCategory](#page-23-0) of an Ecu** dThe [HwCategory](#page-23-0) of an ECU is defined

There exists an inconsistency between the System Template and the ECU Resource Template concerning the usage of the term "Ecu". In the System Template "Ecu" is used to determine one instance of an AUTOSAR Stack (e.g. like in ECUInstance). In the Ecu Resource Template 'Ecu" is used to describe the physical box (HardwareElement of [HwCategory](#page-23-0) Ecu) containing the electronics which may contain several

29 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-29-0"></span>**3.1.2 Processing Unit**

<span id="page-29-1"></span>**3.1.3 Micro-Controller**

<span id="page-29-2"></span>**3.1.4 Memory**

c*[\(RS\\_ECUR\\_00008\)](#page-35-10)*

<span id="page-29-3"></span>**3.1.5 Communication Controller**

**[ment](#page-29-6)** d

*[00009\)](#page-35-11)*

The processing unit describes one core of a micro-controller.

processing units, memory segments and peripherals.

<span id="page-29-4"></span>cessing unit is defined as ProcessingUnit.c*[\(RS\\_ECUR\\_00007\)](#page-35-9)*

Currently no special attributes are defined for the processing unit.

<span id="page-29-8"></span>**[TPS\_ECUR\_01007] [HwCategory](#page-23-0) of a processing unit** dThe [HwCategory](#page-23-0) of a pro-

The micro-controller describes one piece of hardware as delivered by the manufacturer of the micro-controller hardware. Typically the micro-controller contains one or several

<span id="page-29-9"></span>**[TPS\_ECUR\_01035] [HwCategory](#page-23-0) of a micro-controller** dThe [HwCategory](#page-23-0) of a

Example [B.1](#page-37-3) shows a simple description of a high-level view on a micro-controller.

<span id="page-29-11"></span>**[TPS\_ECUR\_01042] [HwCategory](#page-23-0) of a memory segment** dThe [HwCategory](#page-23-0) of a

<span id="page-29-10"></span>**[TPS\_ECUR\_01008] Standardized attributes for the [HwCategory](#page-23-0) [MemorySeg-](#page-29-6)**

**Table 3.2: [MemorySegment](#page-29-6) [HwElement](#page-17-1) Parameters**

<span id="page-29-12"></span>**[TPS\_ECUR\_01009] [HwCategory](#page-23-0) of a communication controller** dThe [HwCate](#page-23-0)[gory](#page-23-0) of a communication controller is CommunicationController.c*[\(RS\\_ECUR\\_-](#page-35-11)*

30 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-29-7"></span><span id="page-29-6"></span><span id="page-29-5"></span>• RAM • ROM • EEPROM • Flash

memorySize true INTEGER Specifies the size of the memory segment in bytes.

micro-controller is defined as MicroController.c*[\(RS\\_ECUR\\_00007\)](#page-35-9)*

memory segment is defined as MemorySegment.c*[\(RS\\_ECUR\\_00008\)](#page-35-10)*

memoryType true ENUMERATION Specifies the type of memory:

**Attribute Required Unit Description**

Currently no special attributes are defined for the micro-controller.

<span id="page-30-8"></span>**[TPS\_ECUR\_01043] Standardized attributes for the [HwCategory](#page-23-0) [Communica-](#page-29-7)**

**Table 3.3: [CommunicationController](#page-29-7) [HwElement](#page-17-1) Attributes**

<span id="page-30-7"></span>**[TPS\_ECUR\_01010] [HwCategory](#page-23-0) of a communication transceiver** dThe [HwCate](#page-23-0)[gory](#page-23-0) of a communication transceiver is defined as CommunicationTransceiver.c

<span id="page-30-9"></span>**[TPS\_ECUR\_01044] Standardized attributes for the [HwCategory](#page-23-0) [Communica-](#page-30-3)**

**Table 3.4: [CommunicationTransceiver](#page-30-3) [HwElement](#page-17-1) Attributes**

<span id="page-30-10"></span>**[TPS\_ECUR\_01011] [HwCategory](#page-23-0) of a digital IO** dThe [HwCategory](#page-23-0) of a digital IO

<span id="page-30-6"></span>**[TPS\_ECUR\_01036] [HwCategory](#page-23-0) of an analog IO** dThe [HwCategory](#page-23-0) of an analog

31 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-30-4"></span><span id="page-30-3"></span>situation on the bus

supportsDisabling false BOOLEAN Specifies whether the transceiver can be disabled supportsWakeUp false BOOLEAN Specifies whether the transceiver can indicate a wake-up

true ENUMERATION Specifies the type of communication controller: • CAN • TTCAN • LIN • FlexRay • Ethernet • Spi

**Attribute Required Unit Description**

**Attribute Required Unit Description**

hardware element is defined as Digital.c*[\(RS\\_ECUR\\_00010\)](#page-35-12)*

<span id="page-30-5"></span>IO hardware element is defined as Analog.c*[\(RS\\_ECUR\\_00007\)](#page-35-9)*

Currently no special attributes are defined for the analog IO.

Currently no special attributes are defined for the digital IO.

**[tionController](#page-29-7)** d

c*[\(RS\\_ECUR\\_00009\)](#page-35-11)*

*[\(RS\\_ECUR\\_00009\)](#page-35-11)*

**[tionTransceiver](#page-30-3)** d

c*[\(RS\\_ECUR\\_00009\)](#page-35-11)*

<span id="page-30-1"></span>**3.1.7 Digital IO**

<span id="page-30-2"></span>**3.1.8 Analog IO**

<span id="page-30-0"></span>**3.1.6 Communication Transceiver**

communication-ControllerType

<span id="page-31-10"></span>**[TPS\_ECUR\_01037] [HwCategory](#page-23-0) of a timer** dThe [HwCategory](#page-23-0) of a timer is defined

<span id="page-31-11"></span>**[TPS\_ECUR\_01038] [HwCategory](#page-23-0) of a watchdog** dThe [HwCategory](#page-23-0) of a watchdog

<span id="page-31-13"></span>**[TPS\_ECUR\_01012] [HwCategory](#page-23-0) of a sensor/actuator** dThe [HwCategory](#page-23-0) of a sen-

<span id="page-31-9"></span><span id="page-31-8"></span>**Table 3.5: [HwPinGroup](#page-18-1) [HwCategories](#page-23-0)**

<span id="page-31-12"></span>**[TPS\_ECUR\_01013] [HwCategory](#page-23-0) of a Communication Port** dThe [HwCategory](#page-23-0) of a Communication Port is defined as CommunicationPort.c*[\(RS\\_ECUR\\_00009\)](#page-35-11)*

32 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-31-0"></span>**3.1.9 Timer**

<span id="page-31-1"></span>**3.1.10 Watchdog**

<span id="page-31-2"></span>**3.1.11 SensorActuator**

c*[\(RS\\_ECUR\\_00006\)](#page-35-5)*

<span id="page-31-4"></span>**3.2.1 CommunicationPort**

<span id="page-31-3"></span>**3.2 HwPinGroup categories**

**[HwCategory](#page-23-0) Description**

<span id="page-31-6"></span>as Timer.c*[\(RS\\_ECUR\\_00007\)](#page-35-9)*

Currently no special attributes are defined for the timer.

Currently no special attributes are defined for the watchdog.

sor/actuator is defined as SensorActuator.c*[\(RS\\_ECUR\\_00011\)](#page-35-13)*

Currently no special attributes are defined for the sensor/actuator.

<span id="page-31-5"></span>**[TPS\_ECUR\_01045] Standardized [HwCategories](#page-23-0) for [HwPinGroup](#page-18-1)** d

[CommunicationPort](#page-31-9) Describes a communication connector

<span id="page-31-7"></span>is defined as Watchdog.c*[\(RS\\_ECUR\\_00007\)](#page-35-9)*

<span id="page-32-1"></span>**[TPS\_ECUR\_01046] Standardized attributes for the [HwCategory](#page-23-0) [Communica-](#page-31-9)**

**Table 3.6: [CommunicationPort](#page-31-9) [HwPinGroup](#page-18-1) Attributes**

33 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

true ENUMERATION Specifies the type of communication port:

• CAN • TTCAN • LIN • FlexRay • Ethernet • Spi

**Attribute Required Unit Description**

There are no dedicated [HwCategories](#page-23-0) specified for [HwPin](#page-19-0).

**[tionPort](#page-31-9)** d

communication-PortType

c*[\(RS\\_ECUR\\_00009\)](#page-35-11)*

<span id="page-32-0"></span>**3.3 HwPin categories**

The relationships between upstream templates and ECU Configuration are described in the AUTOSAR Metamodel [\[7\]](#page-7-6). The configuration parameters in the M1 model contain a number of tagged values with the mapping information.

The requirement is fulfilled by the defined categories and their attributes in chapter [3.](#page-28-0)

A HW vendor can extend the categories of AUTOSAR. New categories can be defined. Attributes can be added to existing categories and new

Hardware Connections can be described on several levels in the ECU Resource Template. These levels are described in

A HW vendor can extend the categories of AUTOSAR. New categories can be defined. New timing attributes can be added to existing categories and new literals to existing

The requirement is fulfilled by

Handling concept (chapter [2.7\)](#page-26-0).

The requirement is fulfilled by the AUTOSAR Documentation Support concept (chapter [2.8\)](#page-27-0).

the AUTOSAR Variant

literals to existing enumerations.

chapter [2.5.](#page-20-0)

enumerations.

<span id="page-33-0"></span>**A Reference Material**

[\[RS\\_ECUR\\_00005\]](#page-35-1) Support configuration of Basic

[\[RS\\_ECUR\\_00003\]](#page-35-3) Describe characteristic properties of specific hardware elements

[\[RS\\_ECUR\\_00004\]](#page-35-2) Describe

[\[RS\\_ECUR\\_00006\]](#page-35-5) Describe

[\[RS\\_ECUR\\_00014\]](#page-35-6) Timing properties of hardware

[\[RS\\_ECUR\\_00015\]](#page-35-4) Describe variability of the hardware

[\[RS\\_ECUR\\_00017\]](#page-36-2) Documentation Support

connections between hardware elements

generic hardware

Software

<span id="page-33-1"></span>**A.1 Requirements Traceability**

Tracing of the Requirements on ECU Resource Template [\[6\]](#page-7-5).

**Requirement Description Satisfied by**

Basic Software.

their kind.

any kind.

connected.

elements.

I/O hardware port.

The ECU Resource template shall provide means to describe hardware properties which are supporting the configuration of the AUTOSAR

The ECU Resource template shall provide means to describe the common and characteristic properties of hardware elements based on

The ECU Resource template shall provide means to

describe hardware elements of

The ECU Resource template shall provide means to describe in an abstracted way how the individual hardware elements - in an ECU and on the outside of the ECU - are

The ECU Resource template shall provide means to describe the timing properties for hardware I/O, e.g. the latency introduced by a digital

It shall be possible to describe the variability the actual hardware provides.

The ECU Resource template shall provide means to add documentation to the hardware

34 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

structure in the XML

(chapter [2.3\)](#page-16-0).

(chapter [3.1.2\)](#page-29-0).

[3.1.4\)](#page-29-2).

(chapter [3.2\)](#page-31-3).

categories.

**Requirement Description Satisfied by**

sources.

The ECU Resource template shall provide means to combine the hardware descriptions from several

The ECU Resource template shall provide dedicated means to describe a processing unit. A processing unit shall be defined as the core of the micro

The ECU Resource template shall provide dedicated means to describe memory segments. This includes all possible memory kinds like RAM, ROM,

The ECU Resource template shall provide dedicated means to describe communication

The ECU Resource template shall provide dedicated means to describe IO-HW-Peripherals.

The ECU Resource template shall provide the abstract connection information

between the hardware sensor / actuator and the IO-HW peripheral using the IO-HW-Abstraction layer.

The ECU Resource template shall provide dedicated means to describe sensors and

The UML representation of the ECU Resource template SHALL be developed according to the AUTOSAR Generic Structure Template.

35 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

controller / processor.

EEPROM, Flash, etc.

hardware.

actuators.

[\[RS\\_ECUR\\_00018\]](#page-36-0) Support hardware descriptions from

several sources

[\[RS\\_ECUR\\_00007\]](#page-35-9)

memory

Processing Unit specification

[\[RS\\_ECUR\\_00008\]](#page-35-10) Available

[\[RS\\_ECUR\\_00009\]](#page-35-11) Available communication means

[\[RS\\_ECUR\\_00010\]](#page-35-12) Available

[\[RS\\_ECUR\\_00011\]](#page-35-13) Available sensors and actuators

Development according to the AUTOSAR Generic Structure

[\[RS\\_ECUR\\_00012\]](#page-35-7)

Template document

IO HW-Peripherals

[\[RS\\_ECUR\\_00016\]](#page-36-1) IO-HW-Abstraction specification

AUTOSAR CP R23-11

The containment hierarchy of hardware elements is not represented as a hierarchical

description but as linked list. This modeling allows the usage of different ARXML files for the description of the container and the nested hardware elements

The requirement is fulfilled by the Processing Unit Category

The requirement is fulfilled by the Memory Category (chapter

The requirement is fulfilled by the Hw Pin Group Categories.

The requirement is fulfilled by the Digital IO (chapter [3.1.7\)](#page-30-1) and Analog IO (chapter [3.1.8\)](#page-30-2)

The requirement is fulfilled by the ECU Abstraction Software Component that is defined in the Software Component Template [\[4\]](#page-7-3). The ECU Abstraction is a special

AtomicSwComponentType that

software-component that wants to access ECU periphery and the Microcontroller Abstraction.

The requirement is fulfilled by the SensorActuator Category

The requirement is fulfilled by the AUTOSAR development

resides between a

(chapter [3.1.11\)](#page-31-2).

process.

Format".

[\[TPS\\_ECUR\\_01003\]](#page-15-5) [\[TPS\\_ECUR\\_01014\]](#page-14-4) [\[TPS\\_ECUR\\_01039\]](#page-19-7) [\[TPS\\_ECUR\\_01041\]](#page-28-3)

[\[TPS\\_ECUR\\_01002\]](#page-13-2) [\[TPS\\_ECUR\\_01003\]](#page-15-5)

[\[TPS\\_ECUR\\_01006\]](#page-20-5) [\[TPS\\_ECUR\\_01040\]](#page-24-0)

[\[TPS\\_ECUR\\_01035\]](#page-29-9) [\[TPS\\_ECUR\\_01036\]](#page-30-6) [\[TPS\\_ECUR\\_01037\]](#page-31-10) [\[TPS\\_ECUR\\_01038\]](#page-31-11)

[\[TPS\\_ECUR\\_01013\]](#page-31-12) [\[TPS\\_ECUR\\_01043\]](#page-30-8) [\[TPS\\_ECUR\\_01044\]](#page-30-9) [\[TPS\\_ECUR\\_01046\]](#page-32-1)

[\[TPS\\_ECUR\\_01005\]](#page-16-2)

[\[TPS\\_ECUR\\_01015\]](#page-12-1)

[\[TPS\\_ECUR\\_01045\]](#page-31-5)

[\[TPS\\_ECUR\\_01032\]](#page-27-2)

[\[TPS\\_ECUR\\_01033\]](#page-27-3)

[\[TPS\\_ECUR\\_01029\]](#page-27-4)

**Requirement Description Satisfied by**

The XML representation for the ECU Resource template shall be derived from its UML representation according to the AUTOSAR XML Schema Production Rules.

The following tables reference the requirements specified in [\[6\]](#page-7-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-35-2"></span>**[RS\_ECUR\_00004]** Describe generic hardware [\[TPS\\_ECUR\\_01000\]](#page-14-5) [\[TPS\\_ECUR\\_01001\]](#page-14-6)

<span id="page-35-9"></span>**[RS\_ECUR\_00007]** Processing Unit specification [\[TPS\\_ECUR\\_01007\]](#page-29-8) [\[TPS\\_ECUR\\_01034\]](#page-28-5)

<span id="page-35-11"></span><span id="page-35-10"></span>**[RS\_ECUR\_00008]** Available memory [\[TPS\\_ECUR\\_01008\]](#page-29-10) [\[TPS\\_ECUR\\_01042\]](#page-29-11) **[RS\_ECUR\_00009]** Available communication means [\[TPS\\_ECUR\\_01009\]](#page-29-12) [\[TPS\\_ECUR\\_01010\]](#page-30-7)

<span id="page-35-4"></span>**[RS\_ECUR\_00015]** Describe variability of the hardware [\[TPS\\_ECUR\\_01003\]](#page-15-5) [\[TPS\\_ECUR\\_01014\]](#page-14-4)

5

36 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

**Requirement Description Satisfied by**

specific hardware elements

hardware elements

<span id="page-35-13"></span><span id="page-35-12"></span>**[RS\_ECUR\_00010]** Available IO HW-Peripherals [\[TPS\\_ECUR\\_01011\]](#page-30-10) **[RS\_ECUR\_00011]** Available sensors and actuators [\[TPS\\_ECUR\\_01012\]](#page-31-13)

> template modeling according to the AUTOSAR XML Schema Production

<span id="page-35-6"></span>**[RS\_ECUR\_00014]** Timing properties of hardware [\[TPS\\_ECUR\\_01031\]](#page-24-1)

AUTOSAR Generic Structure Template document

<span id="page-35-3"></span>**[RS\_ECUR\_00003]** Describe characteristic properties of

<span id="page-35-1"></span>**[RS\_ECUR\_00005]** Support configuration of Basic Software

<span id="page-35-5"></span>**[RS\_ECUR\_00006]** Describe connections between

<span id="page-35-7"></span>**[RS\_ECUR\_00012]** Development according to the

<span id="page-35-8"></span>**[RS\_ECUR\_00013]** Transformation of ECU Resource

Rules

[\[RS\\_ECUR\\_00013\]](#page-35-8) Transformation of ECU Resource template modeling according to the AUTOSAR XML Schema Production

<span id="page-35-0"></span>**A.2 Requirements Tracing**

Rules

AUTOSAR CP R23-11

The requirement is fulfilled by the AUTOSAR XML Schema generation process. The document called XML Schema Production Rules [\[5\]](#page-7-4) for XML describes how XML is used and how the meta-model designed in the "Ecu Resource Template" should be translated by the "Schema Generator" (MDS) into XML-Schema (XSD) "Data Exchange

4

**Table A.1: RequirementsTracing**

37 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

[\[TPS\\_ECUR\\_01018\]](#page-16-3)

**Requirement Description Satisfied by**

<span id="page-36-0"></span>**[RS\_ECUR\_00018]** Support hardware descriptions from several sources

<span id="page-36-2"></span><span id="page-36-1"></span>**[RS\_ECUR\_00016]** IO-HW-Abstraction specification [\[TPS\\_ECUR\\_01006\]](#page-20-5) **[RS\_ECUR\_00017]** Documentation Support [\[TPS\\_ECUR\\_01030\]](#page-27-5)

<span id="page-37-0"></span>**B Examples**

**Example B.1 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-37-4"></span>controller.

**Example B.2 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

**<HW-CATEGORY-REFS>**

**</HW-CATEGORY-REFS> <NESTED-ELEMENTS>**

**</NESTED-ELEMENTS>**

**<HW-CATEGORY-REFS>**

**</HW-CATEGORY-REFS>**

**HW-CATEGORY-REF>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT>**

**HW-CATEGORY-REF>**

**<HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL>**

**<SHORT-NAME>**ProcessingUnit0**</SHORT-NAME>**

**<HW-CATEGORY-REFS>**

**</HW-CATEGORY-REFS>**

**HW-CATEGORY-REF>**

<span id="page-37-2"></span>**B.2 Hierarchy of Hardware Elements**

**<SHORT-NAME>**VendorA\_Example2**</SHORT-NAME>**

**<SHORT-NAME>**SomeMicroController**</SHORT-NAME>**

ProcessingUnit0**</HW-ELEMENT-REF>**

<span id="page-37-1"></span>**B.1 Hardware Element**

**<SHORT-NAME>**VendorA\_Example1**</SHORT-NAME>**

**<SHORT-NAME>**SomeMicroController**</SHORT-NAME>**

<span id="page-37-3"></span>Example [B.1](#page-37-3) shows a simple description of a high-level view on a micro-controller.

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/EcuR/MicroController**</**

Example [B.2](#page-37-4) shows the hierarchical description of a processing unit in a micro-

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/EcuR/MicroController**</**

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/EcuR/ProcessingUnit**</**

38 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA\_Example2/

**</ELEMENTS> </AR-PACKAGE>**

**Example B.3 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

**<HW-CATEGORY-REFS>**

**</HW-CATEGORY-REFS> <HW-PIN-GROUPS> <HW-PIN-GROUP>**

**HW-CATEGORY-REF>**

<span id="page-38-0"></span>**B.3 HwPinGroups and HwPins**

**<SHORT-NAME>**VendorA\_Example3**</SHORT-NAME>**

**<SHORT-NAME>**Adc**</SHORT-NAME>**

**<HW-PIN-GROUP-CONTENT>**

**</HW-PIN-GROUP-CONTENT>**

**<HW-PIN-GROUP-CONTENT> <HW-PIN-GROUP>**

**</HW-PIN-GROUP> <HW-PIN-GROUP>**

**<HW-PIN>**

**</HW-PIN> <HW-PIN>**

**</HW-PIN>**

**</HW-PIN-GROUP> </HW-PIN-GROUP-CONTENT>**

**</HW-PIN-GROUP> </HW-PIN-GROUPS>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>**

**<SHORT-NAME>**SomeMicroController**</SHORT-NAME>**

**<SHORT-NAME>**AdcPortA**</SHORT-NAME>**

**<SHORT-NAME>**AdcPortB**</SHORT-NAME>**

**<SHORT-NAME>**AdcB01**</SHORT-NAME>**

**<SHORT-NAME>**AdcB02**</SHORT-NAME>**

39 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-38-1"></span>Example [B.3](#page-38-1) shows the description of pin groups and pins of the micro-controller.

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/EcuR/MicroController**</**

<span id="page-39-0"></span>**B.4 Hardware Element Connection**

**<SHORT-NAME>**VendorA\_Example4**</SHORT-NAME>**

**<SHORT-NAME>**SomeMicroController**</SHORT-NAME>**

<span id="page-39-1"></span>(core).

**Example B.4 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

**<HW-CATEGORY-REFS>**

**<NESTED-ELEMENTS>**

**<!-- ... --> </NESTED-ELEMENTS>**

**<!-- .. -->**

**<HW-CATEGORY-REFS>**

**</HW-ELEMENT> <HW-ELEMENT>**

**HW-CATEGORY-REF> </HW-CATEGORY-REFS>**

**ELEMENT-REF>**

**ELEMENT-REF>**

**ELEMENT-REF>**

**<HW-ELEMENT-CONNECTIONS> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS>**

**<HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL> <HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL> <HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL>**

**ELEMENT-REF>**

**ELEMENT-REF> </HW-ELEMENT-REFS> </HW-ELEMENT-CONNECTOR> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS>**

**ELEMENT-REF>**

**ELEMENT-REF> </HW-ELEMENT-REFS> </HW-ELEMENT-CONNECTOR>**

**<SHORT-NAME>**Core0**</SHORT-NAME>**

**</HW-ELEMENT-CONNECTIONS>**

Example [B.4](#page-39-1) shows the description of the internal structure of a micro-controller in order to define which memory segments are accessible from which processing unit

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/EcuR/MicroController**</**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA\_Example4/Core0**</HW-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA\_Example4/Core1**</HW-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA\_Example4/Mem01**</HW-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA\_Example4/Core0**</HW-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA\_Example4/Mem01**</HW-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA\_Example4/Core0**</HW-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA\_Example4/Mem02**</HW-**

40 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/EcuR/ProcessingUnit**</**

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/EcuR/ProcessingUnit**</**

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/EcuR/MemorySegment**</HW**

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/EcuR/MemorySegment**</HW**

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/EcuR/MemorySegment**</HW**

In this example section several mechanisms are utilized to describe an Ecu and some of its electronics attributes. The overview is shown in figure [B.1.](#page-41-1) The individual sections

41 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

**HW-CATEGORY-REF>**

**HW-CATEGORY-REF>**

**-CATEGORY-REF>**

**-CATEGORY-REF>**

**-CATEGORY-REF>**

**<SHORT-NAME>**Core1**</SHORT-NAME>**

**<SHORT-NAME>**Mem01**</SHORT-NAME>**

**<SHORT-NAME>**Mem02**</SHORT-NAME>**

**<SHORT-NAME>**Mem03**</SHORT-NAME>**

**</HW-CATEGORY-REFS>**

**<HW-CATEGORY-REFS>**

**</HW-CATEGORY-REFS>**

**<HW-CATEGORY-REFS>**

**</HW-CATEGORY-REFS>**

**<HW-CATEGORY-REFS>**

**</HW-CATEGORY-REFS>**

**<HW-CATEGORY-REFS>**

**</HW-CATEGORY-REFS>**

<span id="page-40-0"></span>**B.5 Combined Example**

describe the different abstraction layers.

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-41-1"></span>**Figure B.1: Example of Ecu description**

The micro-controller consists of the processing unit, a Can controller and a Dio module.

The Dio module defines two [HwPinGroup](#page-18-1)s in order to support more detailed connec-

The whole micro-controller is defined in an own [ARPackage](#page-57-2) so it can be used in several

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/CpuVendor/Pu1**</HW-ELEMENT-REF>**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/CpuVendor/Can**</HW-ELEMENT-REF>**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/CpuVendor/Dio**</HW-ELEMENT-REF>**

42 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

The processing unit is defined to have access to both of the peripherals.

<span id="page-41-0"></span>**B.5.1 Micro-controller description**

**<SHORT-NAME>**CpuVendor**</SHORT-NAME>**

**<SHORT-NAME>**MicroController**</SHORT-NAME>**

**<HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL> <HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL> <HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL>**

tion description.

projects.

**Example B.5 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

**<NESTED-ELEMENTS>**

**</NESTED-ELEMENTS>**

**<HW-ELEMENT-CONNECTIONS> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS>**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/CpuVendor/Pu1**</HW-ELEMENT-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/CpuVendor/Can**</HW-ELEMENT-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/CpuVendor/Pu1**</HW-ELEMENT-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/CpuVendor/Dio**</HW-ELEMENT-**

The transceiver module is defined as a [HwElement](#page-17-1) which provides three [HwPin-](#page-18-1)

The transceiver module is defined in an own [ARPackage](#page-57-2) so it can be used in several

43 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

**REF>**

**REF> </HW-ELEMENT-REFS> </HW-ELEMENT-CONNECTOR> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS>**

**REF>**

**REF> </HW-ELEMENT-REFS> </HW-ELEMENT-CONNECTOR> </HW-ELEMENT-CONNECTIONS>**

**<SHORT-NAME>**Pu1**</SHORT-NAME>**

**<SHORT-NAME>**Can**</SHORT-NAME>**

**<SHORT-NAME>**Dio**</SHORT-NAME>**

**<SHORT-NAME>**D0**</SHORT-NAME>**

**<SHORT-NAME>**D1**</SHORT-NAME>**

**<SHORT-NAME>**TransceiverVendor**</SHORT-NAME>**

**<SHORT-NAME>**Trcv**</SHORT-NAME>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>**

projects.

**Example B.6 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

**<HW-PIN-GROUPS>**

**<HW-PIN-GROUPS> <HW-PIN-GROUP>**

> **</HW-PIN-GROUP> <HW-PIN-GROUP>**

**</HW-PIN-GROUP> </HW-PIN-GROUPS>**

<span id="page-42-0"></span>**B.5.2 Transceiver description**

[Group](#page-18-1)s to describe its connectivity.

**<HW-PIN-GROUP>**

**</HW-PIN-GROUP> <HW-PIN-GROUP>**

**</HW-PIN-GROUP> <HW-PIN-GROUP>**

**</HW-PIN-GROUP> </HW-PIN-GROUPS>**

**</HW-ELEMENT>**

<span id="page-43-0"></span>**B.5.3 Ecu description**

outside of the Ecu.

**Example B.7 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

**<NESTED-ELEMENTS>**

**</NESTED-ELEMENTS> <HW-PIN-GROUPS> <HW-PIN-GROUP>**

**</HW-PIN-GROUP> </HW-PIN-GROUPS>**

**<HW-ELEMENT-CONNECTIONS> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS>**

**REF>**

**ELEMENT-REF>**

**</ELEMENTS> </AR-PACKAGE>**

**<SHORT-NAME>**enable**</SHORT-NAME>**

**<SHORT-NAME>**wakeup**</SHORT-NAME>**

**<SHORT-NAME>**CanBus**</SHORT-NAME>**

The Ecu contains the micro-controller and the transceiver.

The Ecu defines the detailed connectivity inside.

**<SHORT-NAME>**EcuVendor**</SHORT-NAME>**

**ELEMENT-REF>**

**ELEMENT-REF>**

**<SHORT-NAME>**MyEcu**</SHORT-NAME>**

**<HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL> <HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL>**

**<SHORT-NAME>**CanBus**</SHORT-NAME>**

The Ecu defines one [HwPinGroup](#page-18-1) to represent the CanBus communication to the

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/CpuVendor/MicroController**</HW-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/TransceiverVendor/Trcv**</HW-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/CpuVendor/Can**</HW-ELEMENT-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/TransceiverVendor/Trcv**</HW-**

44 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/CpuVendor/Dio**</HW-ELEMENT-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/TransceiverVendor/Trcv**</HW-**

**<HW-PIN-GROUP-REF DEST=**"HW-PIN-GROUP"**>**/CpuVendor/Dio/D0**</HW**

**<HW-PIN-GROUP-REF DEST=**"HW-PIN-GROUP"**>**/CpuVendor/Dio/D1**</HW**

**<HW-PIN-GROUP-REF DEST=**"HW-PIN-GROUP"**>**/TransceiverVendor/

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/TransceiverVendor/Trcv**</HW-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/EcuVendor/MyEcu**</HW-ELEMENT-**

**<HW-PIN-GROUP-REF DEST=**"HW-PIN-GROUP"**>**/TransceiverVendor/

**<HW-PIN-GROUP-REF DEST=**"HW-PIN-GROUP"**>**/EcuVendor/MyEcu/

**<HW-PIN-GROUP-REF DEST=**"HW-PIN-GROUP"**>**/TransceiverVendor/

**</HW-ELEMENT-REFS> </HW-ELEMENT-CONNECTOR> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS>**

**REF>**

**ELEMENT-REF> </HW-ELEMENT-REFS>**

**<HW-PIN-GROUP-CONNECTIONS> <HW-PIN-GROUP-CONNECTOR> <HW-PIN-GROUP-REFS>**

**</HW-PIN-GROUP-REFS> </HW-PIN-GROUP-CONNECTOR> <HW-PIN-GROUP-CONNECTOR> <HW-PIN-GROUP-REFS>**

**</HW-PIN-GROUP-REFS> </HW-PIN-GROUP-CONNECTOR> </HW-PIN-GROUP-CONNECTIONS>**

**</HW-ELEMENT-CONNECTOR> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS>**

**REF> </HW-ELEMENT-REFS>**

**ELEMENT-REF>**

**<HW-PIN-GROUP-CONNECTIONS> <HW-PIN-GROUP-CONNECTOR> <HW-PIN-GROUP-REFS>**

**</HW-PIN-GROUP-REFS> </HW-PIN-GROUP-CONNECTOR> </HW-PIN-GROUP-CONNECTIONS>**

**</HW-ELEMENT-CONNECTOR> </HW-ELEMENT-CONNECTIONS>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>** **-PIN-GROUP-REF>**

**-PIN-GROUP-REF>**

Trcv/enable**</HW-PIN-GROUP-REF>**

Trcv/wakeup**</HW-PIN-GROUP-REF>**

Trcv/CanBus**</HW-PIN-GROUP-REF>**

45 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

CanBus**</HW-PIN-GROUP-REF>**

Example [B.8](#page-45-1) shows how a category and associated attribute definitions are described

<span id="page-45-0"></span>**B.6 Attribute Definition**

<span id="page-45-1"></span>in the ECU Resource Template.

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<SHORT-NAME>**EcuR**</SHORT-NAME>**

**<HW-ATTRIBUTE-DEFS> <HW-ATTRIBUTE-DEF>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**</HW-ATTRIBUTE-DEF> <HW-ATTRIBUTE-DEF>**

**<SHORT-NAME>**MemorySegment**</SHORT-NAME>**

bytes.**</L-2>**

**<CATEGORY>**INTEGER**</CATEGORY> <IS-REQUIRED>**true**</IS-REQUIRED>**

**<SHORT-NAME>**memorySize**</SHORT-NAME>**

**<SHORT-NAME>**memoryType**</SHORT-NAME>**

EEPROM, Flash.**</L-2>**

**<CATEGORY>**ENUMERATION**</CATEGORY> <HW-ATTRIBUTE-LITERALS>**

**<HW-ATTRIBUTE-LITERAL-DEF>**

**</HW-ATTRIBUTE-LITERAL-DEF> <HW-ATTRIBUTE-LITERAL-DEF>**

**</HW-ATTRIBUTE-LITERAL-DEF>**

**<IS-REQUIRED>**true**</IS-REQUIRED>**

46 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

**</HW-ATTRIBUTE-LITERALS>**

**</HW-ATTRIBUTE-DEF> </HW-ATTRIBUTE-DEFS>**

**</HW-CATEGORY>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

**<SHORT-NAME>**RAM**</SHORT-NAME> </HW-ATTRIBUTE-LITERAL-DEF> <HW-ATTRIBUTE-LITERAL-DEF>**

**<SHORT-NAME>**ROM**</SHORT-NAME> </HW-ATTRIBUTE-LITERAL-DEF> <HW-ATTRIBUTE-LITERAL-DEF>**

**<SHORT-NAME>**FLASH**</SHORT-NAME>**

**<SHORT-NAME>**EEPROM**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Specifies the size of the memory segment in

**<L-2 L=**"EN"**>**Specifies the type of memory: RAM, ROM,

**Example B.8**

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-CATEGORY>**

<span id="page-46-0"></span>**B.7 Attribute Value Example**

**Example B.9 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

**<HW-CATEGORY-REFS>**

**</HW-CATEGORY-REFS> <HW-ATTRIBUTE-VALUES> <HW-ATTRIBUTE-VALUE>**

**<VT>**RAM**</VT> </HW-ATTRIBUTE-VALUE> <HW-ATTRIBUTE-VALUE>**

**<V>**1024**</V>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>**

**</HW-ATTRIBUTE-VALUE> </HW-ATTRIBUTE-VALUES>**

**-CATEGORY-REF>**

<span id="page-46-1"></span>ECU Resource Template (see example [B.8\)](#page-45-1).

**<SHORT-NAME>**VendorA\_Example5**</SHORT-NAME>**

**<SHORT-NAME>**MemorySeg001**</SHORT-NAME>**

Example [B.9](#page-46-1) shows the description of attributes which have been defined using the

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/EcuR/MemorySegment**</HW**

**<HW-ATTRIBUTE-DEF-REF DEST=**"HW-ATTRIBUTE-DEF"**>**/AUTOSAR/EcuR/

**<HW-ATTRIBUTE-DEF-REF DEST=**"HW-ATTRIBUTE-DEF"**>**/AUTOSAR/EcuR/

MemorySegment/memoryType**</HW-ATTRIBUTE-DEF-REF>**

MemorySegment/memorySize**</HW-ATTRIBUTE-DEF-REF>**

47 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[8\]](#page-7-7)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

48 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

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

<span id="page-47-0"></span>**C Glossary**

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

49 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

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

50 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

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

51 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

system context for the selection / setting of a concrete variant.

<span id="page-51-0"></span>**D History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R4.0.2**

**according to AUTOSAR Release R4.0.3**

[\[constr\\_3500\]](#page-24-2) [category](#page-61-1) of [HwAttributeDef](#page-25-1) shall not be extended

**according to AUTOSAR Release R4.1.1**

[\[constr\\_3511\]](#page-16-4) [HwType](#page-16-1) shall not have a reference to another [HwType](#page-16-1)

[\[TPS\\_ECUR\\_01005\]](#page-16-2) The [HwElement](#page-17-1) describes one piece of hardware

[\[TPS\\_ECUR\\_01007\]](#page-29-8) The category of a processing unit is defined as ProcessingUnit.

52 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-51-3"></span>**D.2.1 Added Constraints in R4.0.3**

<span id="page-51-5"></span>**D.3.1 Added Constraints in R4.1.1**

[\[constr\\_3513\]](#page-21-6) Scope of connections

<span id="page-51-6"></span>**D.3.2 Added Traceables in R4.1.1**

*SWS Item Rationale*

[\[constr\\_3512\]](#page-18-3) No support of multiple instantiation

[\[TPS\\_ECUR\\_01000\]](#page-14-5) Definition of [HwCategory](#page-23-0) [\[TPS\\_ECUR\\_01001\]](#page-14-6) Extension of [HwCategory](#page-23-0) [\[TPS\\_ECUR\\_01002\]](#page-13-2) Definition of Hardware Elements [\[TPS\\_ECUR\\_01003\]](#page-15-5) Values of hardware attributes

[\[TPS\\_ECUR\\_01006\]](#page-20-5) Connections between [HwElement](#page-17-1)s

**Number Heading**

**Number Heading**

No changes.

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-51-1"></span>**D.1 Constraint and Specification Item History of this document**

<span id="page-51-2"></span>**D.2 Constraint and Specification Item History of this document**

**Table D.1: Added Constraints in R4.0.3**

<span id="page-51-4"></span>**D.3 Constraint and Specification Item History of this document**

**Table D.2: Added Constraints in R4.1.1**

[\[TPS\\_ECUR\\_01008\]](#page-29-10) The special attributes which are applicable for the category MemorySegment hardware elements are defined in [\[TPS\\_ECUR\\_01008\]](#page-29-10). [\[TPS\\_ECUR\\_01009\]](#page-29-12) The category of a communication controller is CommunicationCon-

[\[TPS\\_ECUR\\_01010\]](#page-30-7) The category of a communication transceiver is defined as Communica-

[\[TPS\\_ECUR\\_01013\]](#page-31-12) The category of a Communication Port is defined as CommunicationPort.

[\[TPS\\_ECUR\\_01017\]](#page-15-7) Attribute values defined in the [HwType](#page-16-1) are applicable for all occurrences of

[\[TPS\\_ECUR\\_01033\]](#page-27-3) Transformation of the ECU Resource metamodel to schema definition

**Table D.3: Added Traceables in R4.1.1**

<span id="page-52-0"></span>**D.4 Constraint and Specification Item History of this document**

<span id="page-52-1"></span>**D.5 Constraint and Specification Item History of this document**

53 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

[\[TPS\\_ECUR\\_01011\]](#page-30-10) The category of a digital IO hardware element is defined as Digital. [\[TPS\\_ECUR\\_01012\]](#page-31-13) The category of a sensor/actuator is defined as SensorActuator.

troller.

[\[TPS\\_ECUR\\_01014\]](#page-14-4) Definition of [HwAttributeValue](#page-15-1)

this [HwType](#page-16-1) [\[TPS\\_ECUR\\_01018\]](#page-16-3) [HwElement](#page-17-1) is self contained [\[TPS\\_ECUR\\_01019\]](#page-16-5) [HwElement](#page-17-1) can refer to a [HwType](#page-16-1)

[\[TPS\\_ECUR\\_01021\]](#page-25-5) Definition of new hardware categories [\[TPS\\_ECUR\\_01022\]](#page-26-1) Extension of existing hardware categories [\[TPS\\_ECUR\\_01023\]](#page-26-2) No redefinition of hardware attributes

[\[TPS\\_ECUR\\_01027\]](#page-26-6) No change of [isRequired](#page-25-2) value

[\[TPS\\_ECUR\\_01032\]](#page-27-2) Modeling of ECU Resource metamodel

**according to AUTOSAR Release R4.1.2**

**according to AUTOSAR Release R4.1.3**

[\[TPS\\_ECUR\\_01025\]](#page-26-4) No removal od existing enumeration literals

[\[TPS\\_ECUR\\_01016\]](#page-15-6) Definition of [HwType](#page-16-1)

[\[TPS\\_ECUR\\_01020\]](#page-17-5) Hierarchy of hardware

[\[TPS\\_ECUR\\_01024\]](#page-26-3) Extension of enumeration

[\[TPS\\_ECUR\\_01028\]](#page-26-7) No change of [Unit](#page-63-0) value [\[TPS\\_ECUR\\_01029\]](#page-27-4) Support for variant handling [\[TPS\\_ECUR\\_01030\]](#page-27-5) Documentation support [\[TPS\\_ECUR\\_01031\]](#page-24-1) Definition of attribute unit

[\[TPS\\_ECUR\\_01026\]](#page-26-5) No change of category

[\[TPS\\_ECUR\\_01034\]](#page-28-5) Category of an Ecu

No changes.

No changes.

[\[TPS\\_ECUR\\_01035\]](#page-29-9) Category of a micro-controller [\[TPS\\_ECUR\\_01036\]](#page-30-6) Category of an analog IO [\[TPS\\_ECUR\\_01037\]](#page-31-10) Category of a timer [\[TPS\\_ECUR\\_01038\]](#page-31-11) Category of a watchdog

tionTransceiver.

[\[TPS\\_ECUR\\_01015\]](#page-12-1) Support of AUTOSAR Basic Software configuration

<span id="page-53-0"></span>**D.6 Constraint and Specification Item History of this document**

<span id="page-53-1"></span>**D.7 Constraint and Specification Item History of this document**

<span id="page-53-2"></span>**D.8 Constraint and Specification Item History of this document**

<span id="page-53-3"></span>**D.9 Constraint and Specification Item History of this document**

<span id="page-53-4"></span>**D.10 Constraint and Specification Item History of this document**

<span id="page-53-5"></span>**D.11 Constraint and Specification Item History of this document**

<span id="page-53-6"></span>**D.12 Constraint and Specification Item History of this document**

54 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

**according to AUTOSAR Release R4.2.1**

**according to AUTOSAR Release R4.2.2**

**according to AUTOSAR Release R4.3.0**

**according to AUTOSAR Release R4.3.1**

**according to AUTOSAR Release R4.4.0**

**according to AUTOSAR Release R19-11**

**according to AUTOSAR Release R20-11**

No changes.

No changes.

No changes.

No changes.

No changes.

No changes.

No changes.

<span id="page-54-0"></span>**D.13 Constraint and Specification Item History of this document**

**Table D.4: Changed Specification Items in R21-11**

**Table D.5: Added Constraints in R21-11**

55 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

**according to AUTOSAR Release 21-11**

<span id="page-54-1"></span>**D.13.1 Added Specification Items in R21-11**

<span id="page-54-2"></span>**D.13.2 Changed Specification Items in R21-11**

[\[TPS\\_ECUR\\_01014\]](#page-14-4) Definition of [HwAttributeValue](#page-15-1) [\[TPS\\_ECUR\\_01021\]](#page-25-5) Definition of new hardware categories [\[TPS\\_ECUR\\_01022\]](#page-26-1) Extension of existing hardware categories

<span id="page-54-3"></span>**D.13.3 Deleted Specification Items in R21-11**

[\[constr\\_11004\]](#page-21-8) Multiplicity of [HwPinConnector](#page-21-1).[hwPin](#page-21-5)

<span id="page-54-5"></span>**D.13.5 Changed Constraints in R21-11**

<span id="page-54-6"></span>**D.13.6 Deleted Constraints in R21-11**

[\[constr\\_11005\]](#page-25-6) Multiplicity of [HwAttributeDef](#page-25-1).[isRequired](#page-25-2)

[\[constr\\_11001\]](#page-15-8) Multiplicity of [HwAttributeValue](#page-15-1).[hwAttributeDef](#page-15-2) [\[constr\\_11002\]](#page-20-6) Multiplicity of [HwElementConnector](#page-20-1).[hwElement](#page-20-2) [\[constr\\_11003\]](#page-21-7) Multiplicity of [HwPinGroupConnector](#page-21-2).[hwPinGroup](#page-21-3)

<span id="page-54-4"></span>**D.13.4 Added Constraints in R21-11**

**Number Heading**

**Number Heading**

none

none

none

none

<span id="page-55-0"></span>**D.14 Constraint and Specification Item History of this document**

<span id="page-55-1"></span>**D.15 Constraint and Specification Item History of this document**

[\[TPS\\_ECUR\\_01043\]](#page-30-8) Standardized attributes for the [HwCategory](#page-23-0) [CommunicationController](#page-29-7)

**Table D.6: Added Specification Items in R23-11**

**Table D.7: Changed Specification Items in R23-11**

56 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

Standardized attributes for the [HwCategory](#page-23-0)

[\[TPS\\_ECUR\\_01046\]](#page-32-1) Standardized attributes for the [HwCategory](#page-23-0) [CommunicationPort](#page-31-9)

[\[TPS\\_ECUR\\_01008\]](#page-29-10) Standardized attributes for the [HwCategory](#page-23-0) [MemorySegment](#page-29-6)

[CommunicationTransceiver](#page-30-3)

**according to AUTOSAR Release R22-11**

**according to AUTOSAR Release 23-11**

[\[TPS\\_ECUR\\_01040\]](#page-24-0) Standardized categories for [HwAttributeDef](#page-25-1) [\[TPS\\_ECUR\\_01041\]](#page-28-3) Standardized [HwCategories](#page-23-0) for [HwElement](#page-17-1)

[\[TPS\\_ECUR\\_01045\]](#page-31-5) Standardized [HwCategories](#page-23-0) for [HwPinGroup](#page-18-1)

<span id="page-55-2"></span>**D.15.1 Added Specification Items in R23-11**

[\[TPS\\_ECUR\\_01039\]](#page-19-7) Semantics of [HwPin](#page-19-0) attributes

[\[TPS\\_ECUR\\_01042\]](#page-29-11) [HwCategory](#page-23-0) of a memory segment

<span id="page-55-3"></span>**D.15.2 Changed Specification Items in R23-11**

<span id="page-55-4"></span>**D.15.3 Deleted Specification Items in R23-11**

<span id="page-55-5"></span>**D.15.4 Added Constraints in R23-11**

**Number Heading**

**Number Heading**

none

none

[\[TPS\\_ECUR\\_01044\]](#page-30-9)

No changes.

<span id="page-56-0"></span>**D.15.5 Changed Constraints in R23-11**

<span id="page-56-1"></span>**D.15.6 Deleted Constraints in R23-11**

57 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

none

none

<span id="page-57-0"></span>**E Mentioned Class Tables**

<span id="page-57-1"></span>packages of course).

*Class ARElement* (abstract)

*Aggregated by* [ARPackage](#page-57-2)[.element](#page-58-1)

*Class* **ARPackage**

*[Referrable](#page-62-0)*

*Aggregated by* [ARPackage](#page-57-2)[.arPackage,](#page-58-2) [AUTOSAR](#page-58-0)[.arPackage](#page-58-3) *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

Set, [Unit,](#page-63-0) UnitGroup, *UploadablePackageElement*, ViewMapSet

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

<span id="page-57-2"></span>**Table E.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-59-0)*, *MultilanguageReferrable*,

5

58 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

ARPackages are open sets. This means that in a file based description system multiple files can be used

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-59-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-62-0) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, ApplicabilityInfoSet, Application

> Partition, *AutosarDataType*, *BaseType*, BlueprintMappingSet, BswEntryRelationshipSet, BswModule Description, BswModuleEntry, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceToBswModuleEntryBlueprintMapping, Collection, CompuMethod, Consistency NeedsBlueprintSet, ConstantSpecification, ConstantSpecificationMappingSet, CpSoftwareCluster, Cp SoftwareClusterBinaryManifestDescriptor, CpSoftwareClusterMappingSet, CpSoftwareClusterResource Pool, CryptoEllipticCurveProps, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, CryptoSignatureScheme, DataConstr, DataExchangePoint, DataTransformation Set, DataTypeMappingSet, DdsCpConfig, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2EProfileCompatibilityProps, Ecuc DefinitionCollection, EcucDestinationUriDefSet, EcucModuleConfigurationValues, EcucModuleDef, Ecuc ValueCollection, EndToEndProtectionSet, EthIpProps, EthTcpIpIcmpProps, EthTcpIpProps, Evaluated VariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, FirewallRule, Flat Map, GeneralPurposeConnection, [HwCategory,](#page-23-0) [HwElement,](#page-17-1) [HwType,](#page-16-1) *IEEE1722TpConnection*, IPSec ConfigProps, IPv6ExtHeaderFilterSet, *IdsCommonElement*, IdsDesign, *Implementation*, ImpositionTime DefinitionGroup, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, LifeCycle InfoSet, LifeCycleStateDefinitionGroup, LogAndTraceMessageCollectionSet, MacSecGlobalKayProps, MacSecParticipantSet, McFunction, McGroup, ModeDeclarationGroup, ModeDeclarationMappingSet, Os TaskProxy, PhysicalDimension, PhysicalDimensionMappingSet, *PortInterface*, PortInterfaceMappingSet, PortPrototypeBlueprint, PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, SdgDef, SignalServiceTranslationPropsSet, SomeipSdClientEventGroup TimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroupTimingConfig, SomeipSdServerServiceInstanceConfig, SwAddrMethod, SwAxisType, SwComponentMapping Constraints, *SwComponentType*, SwRecordLayout, SwSystemconst, SwSystemconstantValueSet, Swc BswMapping, System, SystemSignal, SystemSignalGroup, TDCpSoftwareClusterMappingSet, Tcp OptionFilterSet, *TimingExtension*, TlsConnectionGroup, TlvDataIdDefinitionSet, TransformationProps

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

**Table E.2: ARPackage**

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

<span id="page-58-3"></span>arPackage [ARPackage](#page-57-2) \* aggr This is the top level package in an AUTOSAR model.

**Tags:**

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

5

59 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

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

<span id="page-58-2"></span>arPackage [ARPackage](#page-57-2) \* aggr This represents a sub package within an ARPackage,

<span id="page-58-1"></span>element PackageableElement \* aggr Elements that are part of this package

*Class* **ARPackage**

*Class* **AUTOSAR**

*Base ARObject*

fileInfo Comment

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-58-0"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

intended for example to represent disclaimers and legal

of the Describable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

4

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

<span id="page-59-1"></span>**Table E.3: AUTOSAR**

*Note* This meta-class represents the ability to add a descriptive documentation to non identifiable elements.

*Subclasses* CyclicTiming, EventControlledTiming, [HwElementConnector,](#page-20-1) [HwPinConnector,](#page-21-1) [HwPinGroupConnector,](#page-21-2) I PduTiming, Ipv4DhcpServerConfiguration, Ipv6DhcpServerConfiguration, PncMapping, Socket Connection, *TransformationComSpecProps*, *TransformationDescription*, *TransformationISignalProps*

category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table E.4: Describable**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

60 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

<span id="page-59-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

adminData AdminData 0..1 aggr This represents the administrative data for the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

notes.

**Tags:** xml.sequenceOffset=20

describable object. **Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-20

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

0..1 aggr This represents a general but brief (one paragraph)

**Tags:**

*Class* **AUTOSAR**

*Base ARObject*

*Class Describable* (abstract)

desc MultiLanguageOverview Paragraph

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-62-0)*

4

*Subclasses* [ARPackage,](#page-57-2) *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, AppOsTask ProxyToEcuTaskProxyMapping, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartition Mapping, AppliedStandard, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifest AddressableObject*, BinaryManifestItemDefinition, *BinaryManifestResource*, BinaryManifestResource Definition, BlockState, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, Build ActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, *CouplingElementAbstractDetails*, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, *CpSoftwareClusterResource*, CpSoftwareClusterResourceToApplication PartitionMapping, CpSoftwareClusterToApplicationPartitionMapping, CpSoftwareClusterToEcuInstance Mapping, CpSoftwareClusterToResourceMapping, *CryptoServiceMapping*, DataPrototypeGroup, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnected Indicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibit Source, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, Dlt LogChannel, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, ECUMapping, *EOC*

*ExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, Ecuc DestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, EndToEnd Protection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, [HwAttribute](#page-25-1) [Def,](#page-25-1) [HwAttributeLiteralDef,](#page-25-3) [HwPin,](#page-19-0) [HwPinGroup,](#page-18-1) *IEEE1722TpAcfBus*, *IEEE1722TpAcfBusPart*, IPSec Rule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, Lin ScheduleTable, LinTpNode, Linker, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *Nm Cluster*, NmEcu, *NmNode*, NvBlockDescriptor, *PackageableElement*, ParameterAccess, PduActivation RoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, Port ElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSwCompositionPrototype, RptComponent, RptContainer, RptExecutable Entity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RteEventIn CompositionSeparation, RteEventInCompositionToOsTaskProxyMapping, RteEventInSystemSeparation, RteEventInSystemToOsTaskProxyMapping, RunnableEntityGroup, *SdgAttribute*, SdgClass, Secure CommunicationAuthenticationProps, SecureCommunicationFreshnessProps, SecurityEventContext Props, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslationElementProps, SignalServiceTranslation

EventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElement*

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

5

61 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

Proxy, ViewMap, VlanConfig, WaitPoint *Attribute Type Mult. Kind Note*

*Reference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, SwService Arg, SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImpl Mapping, SwitchAsynchronousTrafficShaperGroupEntry, SwitchFlowMeteringEntry, SwitchStreamFilter ActionDestPortModification, SwitchStreamFilterEntry, SwitchStreamFilterRule, SwitchStreamGateEntry, SwitchStreamIdentification, SystemMapping, SystemSignalGroupToCommunicationResourceMapping, SystemSignalToCommunicationResourceMapping, TDCpSoftwareClusterMapping, TDCpSoftware ClusterResourceMapping, TcpOptionFilterList, *TimingClock*, TimingClockSyncAccuracy, Timing Condition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Tls CryptoCipherSuite, TlsCryptoCipherSuiteProps, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, VariableAccess, VariationPoint

*Class Identifiable* (abstract)

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

0..1 aggr This represents a general but brief (one paragraph)

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-61-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-61-0"></span>**Table E.5: Identifiable**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-59-0)*, *MultilanguageReferrable*, *[Referrable](#page-62-0)*

5

62 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class PortPrototype* (abstract)

existence of ports.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

4

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *[HwDescriptionEntity](#page-14-0)*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table E.7: Referrable**

63 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-62-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-62-0"></span>**Table E.6: PortPrototype**

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

*Class PortPrototype* (abstract)

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

*Attribute Type Mult. Kind Note*

*Class Referrable* (abstract)

*Base ARObject*

Annotation

IoHwAbstractionServer

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

shortName Fragment

documents or in user interfaces of tools.The displayName corresponds to the Unit.Display in an ASAM MCD-2MC

The inverse is used for conversion from units to SI Units.

which the unit belongs to. Note that only values with units of the same physical dimensions might be converted.

*Note* This is a physical measurement unit. All units that might be defined should stem from SI units. In order to

x [{unit}] := y \* [{siUnit}] \* factorSiToUnit [[unit]/{siUnit}] + offsetSiToUnit [{unit}]

y {siUnit} := (x\*{unit} - offsetSiToUnit [{unit}]) / (factorSiToUnit [[unit]/{siUnit}]

*Base [ARElement](#page-57-1)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-59-0)*, *MultilanguageReferrable*, *Packageable*

For the calculation from SI-unit to the defined unit the factor (factorSiToUnit ) and the offset (offsetSiTo

For the calculation from a unit to SI-unit the reciprocal of the factor (factorSiToUnit ) and the negation of

file.

PhysicalDimension 0..1 ref This association represents the physical dimension to

factorSiToUnit Float 0..1 attr This is the factor for the conversion from SI Units to units.

offsetSiToUnit Float 0..1 attr This is the offset for the conversion from and to siUnits.

**Table E.8: Unit**

64 of 64 Document ID 60: AUTOSAR\_CP\_TPS\_ECUResourceTemplate

0..1 aggr This specifies how the unit shall be displayed in

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=50

<span id="page-63-0"></span>convert one unit into another factor and offset are defined.

*Class* **Unit**

*Package* M2::MSR::AsamHdo::Units

Unit ) are applied as follows:

*Element*, *[Referrable](#page-62-0)*

*Aggregated by* [ARPackage](#page-57-2)[.element](#page-58-1)

displayName SingleLanguageUnit Names

physical Dimension the offset (offsetSiToUnit ) are applied.

**Tags:** atp.recommendedPackage=Units

*Attribute Type Mult. Kind Note*