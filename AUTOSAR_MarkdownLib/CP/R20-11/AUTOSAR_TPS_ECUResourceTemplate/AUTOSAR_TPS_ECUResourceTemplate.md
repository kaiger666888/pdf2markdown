**Document Title** Specification of ECU Resource Template

**Document Change History**

• No content changes

• Changed Document Status from

• Editorial changes

• Editorial changes

• Layout update.

• Layout update.

• Layout update.

• Layout update.

• Layout update.

tracing.

1 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

• Added specification item numbers for

Final to published

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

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

Administration

**Document Identification No** 60

• Added detailed change history

(appendix [C\)](#page-50-0)

upper case.

Administration • Reworked for Release 4.0.

Administration • Correction of References

extended

• Added [\[constr\\_3500\]](#page-26-0)

• Added Glossary appendix. • Updated category definitions to

• Document meta information

• Legal disclaimer revised • Release Notes added • "'Advice for users"' revised • "'Revision Information"' added

• Small layout adaptations made

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

Administration

Administration

Administration Initial release

2 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-6-0) 7

[2 General Hardware Description](#page-15-0) 16

[3 Hardware Type Specific Description](#page-31-0) 32

[A Examples](#page-36-0) 37

4 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

[A.1 Hardware Element](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [A.2 Hierarchy of Hardware Elements](#page-36-2) . . . . . . . . . . . . . . . . . . . . . 37 [A.3 HwPinGroups and HwPins](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [A.4 Hardware Element Connection](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39 [A.5 Combined Example](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[3.1 HwElement categories](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.1.1 Ecu](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.1.2 Processing Unit](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.1.3 Micro-Controller](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [3.1.4 Memory](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [3.1.5 Communication Controller](#page-32-2) . . . . . . . . . . . . . . . . . . . 33 [3.1.6 Communication Transceiver](#page-33-0) . . . . . . . . . . . . . . . . . . . 34 [3.1.7 Digital IO](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [3.1.8 Analog IO](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [3.1.9 Timer](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.1.10 Watchdog](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.1.11 SensorActuator](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.2 HwPinGroup categories](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.2.1 CommunicationPort](#page-34-4) . . . . . . . . . . . . . . . . . . . . . . . 35 [3.3 HwPin categories](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[2.1 Hardware Description Entity](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.2 Hardware Type](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.3 Hardware Element](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [2.3.1 Multiple occurrence of Hardware Elements](#page-20-0) . . . . . . . . . . 21 [2.4 Hardware Pin and Pin Group](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [2.5 Hardware Connection](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [2.5.1 Scope of Connections](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [2.6 Hardware Category Definition](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [2.6.1 Vendor specific extensions of Hardware Category Definition](#page-28-0) . 29 [2.7 Ecu Resource Variant Handling](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [2.8 Documentation Support](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [2.9 Infrastructural aspects](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[1.1 Scope of the ECU Resource Template](#page-6-1) . . . . . . . . . . . . . . . . . . 7 [1.2 Overview ECU Resource Template](#page-7-0) . . . . . . . . . . . . . . . . . . . . 8 [1.3 Requirements Traceability](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.4 Document Conventions](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.5 Requirements Tracing](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Table of Contents**

[A.5.1 Micro-controller description](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [A.5.2 Transceiver description](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42 [A.5.3 Ecu description](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [A.6 Attribute Definition](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [A.7 Attribute Value Example](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[to AUTOSAR Release R4.0.2](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . 51

[to AUTOSAR Release R4.0.3](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . 51 [C.2.1 Added Constraints in R4.0.3](#page-50-3) . . . . . . . . . . . . . . . . . . 51

[to AUTOSAR Release R4.1.1](#page-50-4) . . . . . . . . . . . . . . . . . . . . . . . 51 [C.3.1 Added Constraints in R4.1.1](#page-50-5) . . . . . . . . . . . . . . . . . . 51 [C.3.2 Added Traceables in R4.1.1](#page-50-6) . . . . . . . . . . . . . . . . . . . 51

[to AUTOSAR Release R4.1.2](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . 52

[to AUTOSAR Release R4.1.3](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . 52

[to AUTOSAR Release R4.2.1](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . 53

[to AUTOSAR Release R4.2.2](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . 53

[to AUTOSAR Release R4.3.0](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . 53

[to AUTOSAR Release R4.3.1](#page-52-3) . . . . . . . . . . . . . . . . . . . . . . . 53

[to AUTOSAR Release R4.4.0](#page-52-4) . . . . . . . . . . . . . . . . . . . . . . . 53

[to AUTOSAR Release R19-11](#page-52-5) . . . . . . . . . . . . . . . . . . . . . . . 53

[to AUTOSAR Release R20-11](#page-52-6) . . . . . . . . . . . . . . . . . . . . . . . 53

[B Glossary](#page-46-0) 47

[C History of Constraints and Specification Items](#page-50-0) 51

[C.1 Constraint and Specification Item History of this document according](#page-50-1)

[C.2 Constraint and Specification Item History of this document according](#page-50-2)

[C.3 Constraint and Specification Item History of this document according](#page-50-4)

[C.4 Constraint and Specification Item History of this document according](#page-51-0)

[C.5 Constraint and Specification Item History of this document according](#page-51-1)

[C.6 Constraint and Specification Item History of this document according](#page-52-0)

[C.7 Constraint and Specification Item History of this document according](#page-52-1)

[C.8 Constraint and Specification Item History of this document according](#page-52-2)

[C.9 Constraint and Specification Item History of this document according](#page-52-3)

[C.10 Constraint and Specification Item History of this document according](#page-52-4)

[C.11 Constraint and Specification Item History of this document according](#page-52-5)

[C.12 Constraint and Specification Item History of this document according](#page-52-6)

[D Mentioned Class Tables](#page-53-0) 54

5 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

**References**

<span id="page-5-1"></span>[2] Meta Model

<span id="page-5-0"></span>[1] Requirements on ECU Resource Template AUTOSAR\_RS\_ECUResourceTemplate

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_TPS\_XMLSchemaProductionRules

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

<span id="page-5-6"></span>[7] IEEE standard for radix-independent floating-point arithmetic

6 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-5-7"></span>[8] Software Process Engineering Meta-Model Specification

AUTOSAR\_MMOD\_MetaModel

<span id="page-5-2"></span>[3] Software Component Template

<span id="page-5-3"></span>[4] XML Schema Production Rules

<span id="page-5-4"></span>[5] Standardization Template

<span id="page-5-5"></span>[6] Generic Structure Template

(ANSI/IEEE Std 854-1987)

<http://www.omg.org/spec/SPEM/2.0/>

One of the most prominent goals of AUTOSAR is the standardization of descriptions relevant for automotive software applications. In this context, the description of under-

This document contains a specification of the modeling elements required to describe the hardware to the necessary extent. One aspect of the ECU Resource Template is to provide the system design engineer with the necessary information to assist the system partitioning, e.g. available memory and communication means of dedicated ECUs. Another aspect of the ECU Resource Template is to support the ECU Configuration engineers and tools with information required for the configuration of the micro-controller

The focus of the ECU Resource Template is to describe an already engineered piece of hardware, its content and structure. It is not in the focus of the ECU Resource Template to support the design of electronics hardware itself. There are established tools and exchange formats to aid in the design of electronics hardware already available. But such tools may be able to export their design using the AUTOSAR ECU Resource

Where applicable, please consult the glossary and the abbreviation list contained in this document. The general characteristics of the ECU Resource Description are introduced followed by a detailed description of the hardware components inside the ECU.

The scope of the ECU Resource Template is the description of ECUs by means of the

The HW Elements are the main describing elements of an ECU, For example: Processing units, memory, peripherals and sensors/actuators. HW Elements have a unique name and can be identified within an ECU description. HW Elements do not necessarily have to be described on the level of an ECU. It is possible to describe HW Elements as parts of other HW Elements. By this means a hierarchical description of

HW Elements provide HW PinGroups and HW Pins for being interconnected among each others. HW PinGroups allow a rough description of how certain groups of HW

7 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

Pins are arranged. The detailed description can be done using the HW Pins.

lying ECU hardware is one of the major topics to resolve.

and ECU abstraction layer residing on a particular ECU.

Template format for later usage in AUTOSAR design tools.

<span id="page-6-1"></span>**1.1 Scope of the ECU Resource Template**

• Hardware PinGroups and Hardware Pins

following basic building blocks:

• Hardware Connections

HW Elements can be created.

• Hardware Elements

<span id="page-6-0"></span>**1 Introduction**

HW Connections are used to describe connections on several levels:

The different levels of abstraction allow to define and gather the required information for the different use-cases of the ECU Resource Template. For a rough understanding how the HW Elements are arranged in the ECU the connections between HW Elements are sufficient. To actually know at which HW Pin a certain signal is provided the detailed

Figure [1.1](#page-7-1) depicts the main elements of an ECU Resource description and their inter-

<span id="page-7-1"></span>**Figure 1.1: Overview of ECU Resource template**

Modeling elements in the ECU Resource Template can be hierarchically organized. A particular ECU (the physical box containing the electronics) can be described as a hierarchical composition of one or more micro-controllers and ECU electronics. Each micro-controller is in turn composed of processing units, memory, peripherals and man-

The same approach can be used to describe a particular ECU in combination with all

The ECU Electronics is the hardware present on the ECU to guarantee the operation of the Processing Units (clock) as well as the conditioning of signals going out of the

8 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

ECU or coming in (communication transceiver, amplifier, discrete electronics).

• connections between HW Elements

• connections between HW PinGroups

<span id="page-7-0"></span>**1.2 Overview ECU Resource Template**

sensors and actuators attached to the ECU.

• connections between HW Pins

HW Pin connections are required.

relations.

agement units.

The relationships between upstream templates and ECU Configuration are described in the AUTOSAR Metamodel [\[2\]](#page-5-1). The configuration parameters in the M1 model contain a number of tagged values with the mapping information.

The requirement is fulfilled by the defined categories and their attributes in chapter [3.](#page-31-0)

A HW vendor can extend the categories of AUTOSAR. New categories can be defined. Attributes can be added to existing categories and new

Hardware Connections can be described on several levels in the ECU Resource Template. These levels are described in

A HW vendor can extend the categories of AUTOSAR. New categories can be defined. New timing attributes can be added to existing categories and new literals to existing

The requirement is fulfilled by

Handling concept (chapter [2.7\)](#page-29-0).

The requirement is fulfilled by the AUTOSAR Documentation Support concept (chapter [2.8\)](#page-30-0).

the AUTOSAR Variant

literals to existing enumerations.

chapter [2.5.](#page-22-0)

enumerations.

<span id="page-8-0"></span>**1.3 Requirements Traceability**

[\[RS\\_ECUR\\_00005\]](#page-14-1) Support configuration of Basic

[\[RS\\_ECUR\\_00003\]](#page-14-2) Describe characteristic properties of specific hardware elements

[\[RS\\_ECUR\\_00004\]](#page-14-3) Describe

[\[RS\\_ECUR\\_00006\]](#page-14-4) Describe

[\[RS\\_ECUR\\_00014\]](#page-14-5) Timing properties of hardware

[\[RS\\_ECUR\\_00015\]](#page-14-6) Describe variability of the hardware

[\[RS\\_ECUR\\_00017\]](#page-14-7) Documentation Support

connections between hardware elements

generic hardware

Software

Tracing of the Requirements on ECU Resource Template [\[1\]](#page-5-0).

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

9 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

structure in the XML

(chapter [2.3\)](#page-19-0).

(chapter [3.1.2\)](#page-31-3).

(chapter [3.2\)](#page-34-3).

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

10 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

controller / processor.

EEPROM, Flash, etc.

hardware.

actuators.

[\[RS\\_ECUR\\_00018\]](#page-14-8) Support hardware descriptions from

several sources

[\[RS\\_ECUR\\_00007\]](#page-14-9)

memory

Processing Unit specification

[\[RS\\_ECUR\\_00008\]](#page-14-10) Available

[\[RS\\_ECUR\\_00009\]](#page-14-11) Available communication means

[\[RS\\_ECUR\\_00010\]](#page-14-12) Available

[\[RS\\_ECUR\\_00011\]](#page-14-14) Available sensors and actuators

Development according to the AUTOSAR Generic Structure

[\[RS\\_ECUR\\_00012\]](#page-14-15)

Template document

IO HW-Peripherals

[\[RS\\_ECUR\\_00016\]](#page-14-13) IO-HW-Abstraction specification

AUTOSAR CP R20-11

The containment hierarchy of hardware elements is not represented as a hierarchical

description but as linked list. This modeling allows the usage of different ARXML files for the description of the container and the nested hardware elements

The requirement is fulfilled by the Processing Unit Category

The requirement is fulfilled by

The requirement is fulfilled by the Hw Pin Group Categories.

The requirement is fulfilled by the Digital IO (chapter [3.1.7\)](#page-33-1) and Analog IO (chapter [3.1.8\)](#page-33-2)

The requirement is fulfilled by the ECU Abstraction Software Component that is defined in the Software Component Template [\[3\]](#page-5-2). The ECU Abstraction is a special

AtomicSwComponentType that

software-component that wants to access ECU periphery and the Microcontroller Abstraction.

The requirement is fulfilled by the SensorActuator Category

The requirement is fulfilled by the AUTOSAR development

resides between a

(chapter [3.1.11\)](#page-34-2).

process.

the Memory Category (chapter [3.1.4\)](#page-32-1).

Format".

**Requirement Description Satisfied by**

The XML representation for the ECU Resource template shall be derived from its UML representation according to the AUTOSAR XML Schema Production Rules.

11 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

[\[RS\\_ECUR\\_00013\]](#page-14-16) Transformation of ECU Resource template modeling according to the AUTOSAR XML Schema Production

Rules

AUTOSAR CP R20-11

The requirement is fulfilled by the AUTOSAR XML Schema generation process. The document called XML Schema Production Rules [\[4\]](#page-5-3) for XML describes how XML is used and how the meta-model designed in the "Ecu Resource Template" should be translated by the "Schema Generator" (MDS) into XML-Schema (XSD) "Data Exchange

Technical terms are typeset in mono spaced font, e.g. PortPrototype. As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. PortPrototypes. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

extract shall be applied when the Ecu configuration for the Com stack is created.

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

5

12 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

**Tags:**xml.sequenceOffset=10

be violated because an incomplete model will obviously show inconsistencies.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

<span id="page-11-0"></span>**1.4 Document Conventions**

AUTOSAR XML Schema.

against misconfiguration.

*Class* **AUTOSAR**

*Base ARObject*

for implementers of AUTOSAR authoring tools.

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:**xml.globalElement=true

*Attribute Type Mult. Kind Note*

tool.

atp.Splitkey=arPackage.shortName, arPackage.variation

intended for example to rpresent disclaimers and legal

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

4

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

Point.shortLabel

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

**Tags:**xml.sequenceOffset=20

arPackage [ARPackage](#page-53-1) \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table 1.1: AUTOSAR**

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

13 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

The first rows in the table have the following meaning:

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

*Class* **AUTOSAR**

fileInfo Comment

field.

ventions of the standard. The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

14 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

Template, chapter Support for Traceability ([\[5\]](#page-5-4)).

([\[5\]](#page-5-4)).

[\[TPS\\_ECUR\\_01003\]](#page-18-1) [\[TPS\\_ECUR\\_01014\]](#page-17-0)

[\[TPS\\_ECUR\\_01001\]](#page-17-2) [\[TPS\\_ECUR\\_01002\]](#page-16-1) [\[TPS\\_ECUR\\_01003\]](#page-18-1) [\[TPS\\_ECUR\\_01005\]](#page-19-1)

[\[TPS\\_ECUR\\_01015\]](#page-15-1)

[\[TPS\\_ECUR\\_01006\]](#page-22-1)

[\[TPS\\_ECUR\\_01034\]](#page-31-4) [\[TPS\\_ECUR\\_01035\]](#page-32-4) [\[TPS\\_ECUR\\_01036\]](#page-33-3) [\[TPS\\_ECUR\\_01037\]](#page-34-5) [\[TPS\\_ECUR\\_01038\]](#page-34-6)

[\[TPS\\_ECUR\\_01010\]](#page-33-4) [\[TPS\\_ECUR\\_01013\]](#page-34-7)

[\[TPS\\_ECUR\\_01032\]](#page-30-2)

[\[TPS\\_ECUR\\_01033\]](#page-30-3)

[\[TPS\\_ECUR\\_01003\]](#page-18-1) [\[TPS\\_ECUR\\_01014\]](#page-17-0) [\[TPS\\_ECUR\\_01029\]](#page-29-1)

[\[TPS\\_ECUR\\_01018\]](#page-19-2)

The following tables reference the requirements specified in [\[1\]](#page-5-0) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

properties of specific hardware

<span id="page-14-3"></span>**[RS\_ECUR\_00004]** Describe generic hardware [\[TPS\\_ECUR\\_01000\]](#page-17-1)

<span id="page-14-9"></span>**[RS\_ECUR\_00007]** Processing Unit specification [\[TPS\\_ECUR\\_01007\]](#page-32-3)

<span id="page-14-11"></span><span id="page-14-10"></span>**[RS\_ECUR\_00008]** Available memory [\[TPS\\_ECUR\\_01008\]](#page-32-5) **[RS\_ECUR\_00009]** Available communication means [\[TPS\\_ECUR\\_01009\]](#page-32-6)

<span id="page-14-14"></span><span id="page-14-12"></span>**[RS\_ECUR\_00010]** Available IO HW-Peripherals [\[TPS\\_ECUR\\_01011\]](#page-33-5) **[RS\_ECUR\_00011]** Available sensors and actuators [\[TPS\\_ECUR\\_01012\]](#page-34-8)

AUTOSAR Generic Structure

Resource template modeling according to the AUTOSAR XML Schema Production Rules

<span id="page-14-5"></span>**[RS\_ECUR\_00014]** Timing properties of hardware [\[TPS\\_ECUR\\_01031\]](#page-27-0)

<span id="page-14-13"></span><span id="page-14-7"></span>**[RS\_ECUR\_00016]** IO-HW-Abstraction specification [\[TPS\\_ECUR\\_01006\]](#page-22-1) **[RS\_ECUR\_00017]** Documentation Support [\[TPS\\_ECUR\\_01030\]](#page-30-4)

15 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

Template document

from several sources

**Requirement Description Satisfied by**

<span id="page-14-0"></span>**1.5 Requirements Tracing**

<span id="page-14-2"></span>**[RS\_ECUR\_00003]** Describe characteristic

elements

<span id="page-14-1"></span>**[RS\_ECUR\_00005]** Support configuration of Basic Software

<span id="page-14-4"></span>**[RS\_ECUR\_00006]** Describe connections between

<span id="page-14-15"></span>**[RS\_ECUR\_00012]** Development according to the

<span id="page-14-16"></span>**[RS\_ECUR\_00013]** Transformation of ECU

<span id="page-14-6"></span>**[RS\_ECUR\_00015]** Describe variability of the

hardware

<span id="page-14-8"></span>**[RS\_ECUR\_00018]** Support hardware descriptions

hardware elements

<span id="page-15-0"></span>**2 General Hardware Description**

• hierarchies of hardware elements

• hardware elements

• hardware pin groups

• hardware connections

• hardware pins

connections.

The ECU Resource Template utilizes the basic building blocks

to describe the relevant aspects of the actual hardware. The ECU Resource Template allows however to choose the appropriate level of detail in the description of the hardware, depending on the use case. It also allows to describe arbitrary hardware and its

<span id="page-15-1"></span>**[TPS\_ECUR\_01015] Support of AUTOSAR Basic Software configuration** dThe primary goal of the ECU Resource Template is to support the configuration of the AUTOSAR Basic Software by providing information on the respective hardware and

16 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

the how the hardware is connected to each other.c*[\(RS\\_ECUR\\_00005\)](#page-14-1)*

In figure [2.1](#page-16-2) the overview of the involved classes is shown.

«atpMixed» HwPinGroupContent

«atpVariation»

+hwPin 1

+hwPinGroupContent 1

0..\*

2

HwPinGroup

Identifiable

HwAttributeValue + vt: VerbatimString [0..1] «atpVariation» + v: Numerical [0..1]

HwPin

Describable

+ pinNumber: Integer [0..1]

+hwPin 2

HwPinConnector

ARElement

 -

«atpVariation» +hwPinGroupConnection

<span id="page-16-0"></span>**2.1 Hardware Description Entity**

hardware categories.c*[\(RS\\_ECUR\\_00004\)](#page-14-3)*

0..\*

of specific attributes can be provided according to section [2.6.](#page-25-0)

Describable

--- 

-

«atpVariation»

-

 -

 -

+hwPinConnection

«atpVariation» +hwPinConnection

0..\*

0..\*

+hwPinGroup

+hwPinGroup 0..\*

«atpVariation» +hwAttributeValue

 

Referrable

HwDescriptionEntity

 -

**Figure 2.1: Overview of ECU Resource template classes**

In order to allow flexibility of the ECU Resource Template with respect to the description of a multitude of hardware types the ECU Resource Template only provides the generic means to describe hardware elements and their connectivity. The description

<span id="page-16-1"></span>**[TPS\_ECUR\_01002] Definition of Hardware Elements** dThe [HwDescriptionEn](#page-17-3)[tity](#page-17-3) allows to provide a set of attribute values which are defined by one or more

17 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

HwPinGroupConnector

«atpVariation»

--- 

<span id="page-16-2"></span>-

HwElement

«atpVariation»

+nestedElement 0..\*

+hwType 0..1

ARElement HwType

> ---

-

Describable HwElementConnector

0..\*

+hwElementConnection

«atpVariation»

+hwElement

2

AUTOSAR CP R20-11

Identifiable

«atpVariation»

+hwPinGroup

1

Please refer to chapter [3](#page-31-0) for details on the actual applicable hardware categories and

The [HwDescriptionEntity](#page-17-3) is able to specify for which hardware categories (see section [2.6\)](#page-25-0) this [HwDescriptionEntity](#page-17-3) is applicable. It is possible to define several

<span id="page-17-1"></span>• **[TPS\_ECUR\_01000] Definition of [HwCategory](#page-25-1)** dIt shall be possible to reference different kinds of [HwCategory](#page-25-1) elements in order to describe different aspects of the hardware (e.g. a Can controller with an integrated Spi channel).c

<span id="page-17-2"></span>• **[TPS\_ECUR\_01001] Extension of [HwCategory](#page-25-1)** dIt shall be possible to extend the standardized [HwCategory](#page-25-1) specification with additional attributes.c*[\(RS\\_-](#page-14-3)*

For more details see section [Vendor specific extensions of Hardware Category](#page-28-0)

<span id="page-17-3"></span>[HwAttributeValue](#page-18-2) \* aggr This aggregation represents a particular hardware

**Tags:**

<span id="page-17-4"></span>hwCategory [HwCategory](#page-25-1) \* ref One of the associations representing one particular

<span id="page-17-5"></span>hwType [HwType](#page-19-3) 0..1 ref This association is used to assign an optional HwType

**Table 2.1: HwDescriptionEntity**

<span id="page-17-0"></span>**[TPS\_ECUR\_01014] Definition of [HwAttributeValue](#page-18-2)** dThe [HwAttributeValue](#page-18-2) is used to specify one value for a predefined attribute. The link of the attribute is defined with the reference to [HwAttributeDef](#page-28-1) in the role [hwAttributeDef](#page-18-3) which is subject

18 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

attribute value.

**Stereotypes:** atpVariation

xml.sequenceOffset=50

hwType reference.

category of the hardware entity. **Tags:**xml.sequenceOffset=30

vh.latestBindingTime=systemDesignTime

which contains the common attribute values for all occurences of this HwDescriptionEntity. Note that Hw Types can not be redefined and therefore shall not have a

Each [HwDescriptionEntity](#page-17-3) may aggregate several [HwAttributeValue](#page-18-2) ele-

For a description of the [hwType](#page-17-5) reference please refer to section [2.2.](#page-18-0)

corresponding attributes.

references in the role [hwCategory](#page-17-4).

*Class HwDescriptionEntity* (abstract)

*Base ARObject*, *[Referrable](#page-56-0)*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

*Subclasses* [HwElement,](#page-20-1) [HwPin,](#page-22-2) [HwPinGroup,](#page-21-1) [HwType](#page-19-3)

*Note* This meta-class represents the ability to describe a hardware entity.

to variant handling.c*[\(RS\\_ECUR\\_00003,](#page-14-2) [RS\\_ECUR\\_00015\)](#page-14-6)*

The definition of attributes is described in section [2.6.](#page-25-0)

*[\(RS\\_ECUR\\_00004\)](#page-14-3)*

*[ECUR\\_00004\)](#page-14-3)*

[Definition.](#page-28-0)

ments.

hwAttribute Value

<span id="page-18-1"></span>**[TPS\_ECUR\_01003] Values of hardware attributes** dThe actual value of a [HwAt-](#page-18-2)

• **v** - the value is specified in a numerical representation. The actual value can be

*Note* This metaclass represents the ability to assign a hardware attribute value. Note that v and vt are mutually

<span id="page-18-3"></span>hwAttributeDef [HwAttributeDef](#page-28-1) 1 ref This association represents the definition of the particular

**Table 2.2: HwAttributeValue**

<span id="page-18-6"></span>**[TPS\_ECUR\_01016] Definition of [HwType](#page-19-3)** dThe [HwType](#page-19-3) is used to gather attribute values for elements which can occur several times in an Ecu and will not change due

For details on the multiple occurrence of hardware elements please refer to section

A [HwType](#page-19-3) is an [ARElement](#page-53-2) which inherits from [HwDescriptionEntity](#page-17-3). The features of [ARElement](#page-53-2) allow the hardware type to have a name and stand for its own inside some package. The features of [HwDescriptionEntity](#page-17-3) allow the hardware

<span id="page-18-7"></span>**[TPS\_ECUR\_01017] Attribute values defined in the [HwType](#page-19-3) are applicable for all occurrences of this [HwType](#page-19-3)** dThe attribute values defined in the [HwType](#page-19-3) are applicable for all occurrences of this [HwType](#page-19-3), although it is possible to override the value in

19 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

type to describe hardware categories and attribute values (see section [2.1\)](#page-16-0).

<span id="page-18-5"></span>v Numerical 0..1 attr This represents a numerical hardware attribute value.

<span id="page-18-4"></span>vt VerbatimString 0..1 attr This represents a textual hardware attribute value.

AttributeValue.

hardware attribute value.

**Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=systemDesignTime

annotation Annotation 0..1 aggr Optional annotation that can be added to each Hw

[tributeValue](#page-18-2) can be provided in one of two ways:

subject to variant handling.

*Class* **HwAttributeValue**

*Base ARObject*

<span id="page-18-0"></span>**2.2 Hardware Type**

to their multiple usage.c*()*

the [HwElement](#page-20-1).c*()*

For more details see section [Hardware Element.](#page-19-0)

[2.3.1.](#page-20-0)

<span id="page-18-2"></span>exclusive.

• **vt** - the value is specified in a textual representation.

c*[\(RS\\_ECUR\\_00003,](#page-14-2) [RS\\_ECUR\\_00004,](#page-14-3) [RS\\_ECUR\\_00015\)](#page-14-6)*

For more details see section [Ecu Resource Variant Handling.](#page-29-0)

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

*Attribute Type Mult. Kind Note*

<span id="page-19-4"></span>**[constr\_3511] [HwType](#page-19-3) shall not have a reference to another [HwType](#page-19-3)** dA [HwType](#page-19-3) (being a [HwDescriptionEntity](#page-17-3)) shall not have a reference to another [HwType](#page-19-3) in

The [HwType](#page-19-3) does not specify any structural features of the hardware. The description of hardware pin groups, hardware pins and hardware connections is only possible at

*Note* This represents the ability to describe Hardware types on an abstract level. The particular types of

*Base [ARElement](#page-53-2)*, *ARObject*, *CollectableElement*, *[HwDescriptionEntity](#page-17-3)*, *[Identifiable](#page-55-0)*, *MultilanguageReferrable*,

**Table 2.3: HwType**

<span id="page-19-1"></span>**[TPS\_ECUR\_01005] The [HwElement](#page-20-1) describes one piece of hardware** dThe [HwElement](#page-20-1) describes how one piece of hardware - as a building block - is contributing to the overall circuit describing the ECU. It can be used to describe any hardware, independent of their granularity and scale. So an ECU can be described as a whole, the connected sensors and actuators, the built-in micro-controller and communication transceiver. But also the processing cores and the memory segments inside the micro-

<span id="page-19-2"></span>**[TPS\_ECUR\_01018] [HwElement](#page-20-1) is self contained** dEach [HwElement](#page-20-1) can be described in a self contained way because the [HwElement](#page-20-1) is an [ARElement](#page-53-2).c*[\(RS\\_-](#page-14-8)*

Each [HwElement](#page-20-1) inherits from [HwDescriptionEntity](#page-17-3) and is therefore capable to

<span id="page-19-5"></span>**[TPS\_ECUR\_01019] [HwElement](#page-20-1) can refer to a [HwType](#page-19-3)** dEach [HwElement](#page-20-1) can optionally refer to a [HwType](#page-19-3) element in the role [hwType](#page-17-5). In the [HwType](#page-19-3) the attribute values, which are common for all occurrences of the hardware type, are described. In case the [HwElement](#page-20-1) provides an attribute value which is also provided in the refer-

The [HwElement](#page-20-1) can describe several [HwPinGroup](#page-21-1) elements which are contained in

20 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

enced [HwType](#page-19-3) the attribute value from the [HwElement](#page-20-1) takes precedence.c*()*

The features of the [nestedElement](#page-20-2) reference are specified in section [2.3.1.](#page-20-0)

the role [hwPinGroup](#page-20-3) (for details on the [HwPinGroup](#page-21-1) refer to section [2.4\)](#page-21-0).

<span id="page-19-3"></span>hardware are distinguished by the category. This category determines the applicable attributes. The

the role [hwType](#page-17-5). The definition of [HwType](#page-19-3)s is not hierarchical.c*()*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

**Tags:**atp.recommendedPackage=HwTypes

*PackageableElement*, *[Referrable](#page-56-0) Attribute Type Mult. Kind Note* – – – – –

controller can be described.c*[\(RS\\_ECUR\\_00004\)](#page-14-3)*

describe a set of attributes (see section [2.1](#page-16-0) for details).

possible categories and attributes are defined in HwCategory.

the hardware element level.

<span id="page-19-0"></span>**2.3 Hardware Element**

*[ECUR\\_00018\)](#page-14-8)*

*Class* **HwType**

The hardware element can describe several [HwElementConnector](#page-23-0) elements which are contained in the role [hwElementConnection](#page-20-4) (for details on the [HwElement-](#page-23-0)

*Note* This represents the ability to describe Hardware Elements on an instance level. The particular types of

*Base [ARElement](#page-53-2)*, *ARObject*, *CollectableElement*, *[HwDescriptionEntity](#page-17-3)*, *[Identifiable](#page-55-0)*, *MultilanguageReferrable*,

<span id="page-20-3"></span>hwPinGroup [HwPinGroup](#page-21-1) \* aggr This aggregation is used to describe the connection

<span id="page-20-2"></span>nestedElement [HwElement](#page-20-1) \* ref This association is used to establish hierarchies of hw

**Table 2.4: HwElement**

<span id="page-20-6"></span>**[TPS\_ECUR\_01020] Hierarchy of hardware** dThe hierarchy of hardware is described via referencing the contained hardware elements with the role [nestedElement](#page-20-2). The containment hierarchy of hardware elements is not represented as a hierarchical struc-

This modeling allows the usage of different ARXML files for the description of the container hardware element and the nested hardware elements. E.g. the CPU is described by a Semiconductor-Vendor, the project specific usage of such a CPU is described by

<span id="page-20-5"></span>**[constr\_3512] No support of multiple instantiation** dAn essential constraint is that each [HwElement](#page-20-1) can only be target of one [nestedElement](#page-20-2) reference. This means that there is no concept of multiple instantiation of hardware elements. If the same

21 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

possible categories and attributes are defined in HwCategory.

**Tags:**atp.recommendedPackage=HwElements

<span id="page-20-1"></span>hardware are distinguished by the category. This category determines the applicable attributes. The

<span id="page-20-4"></span>[HwElementConnector](#page-23-0) \* aggr This represents one particular connection between two

**Tags:**

**Tags:**

**Tags:**

hardware elements. **Stereotypes:** atpVariation

xml.sequenceOffset=110

**Stereotypes:** atpVariation

xml.sequenceOffset=90

any hierarchy level). **Stereotypes:** atpVariation

xml.sequenceOffset=70

vh.latestBindingTime=systemDesignTime

element has no pins but only pingroups.

vh.latestBindingTime=systemDesignTime

vh.latestBindingTime=systemDesignTime

facilities of a hardware element. Note that hardware

elements. Note that one particular HwElement can be target of this association only once. I.e. multiple instantiation of the same HwElement is not supported (at

[Connector](#page-23-0) refer to section [2.5\)](#page-22-0).

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*PackageableElement*, *[Referrable](#page-56-0) Attribute Type Mult. Kind Note*

<span id="page-20-0"></span>**2.3.1 Multiple occurrence of Hardware Elements**

ture in the XML description but as linked list.c*()*

the ECU vendor.

*Class* **HwElement**

hwElement Connection

hardware element shall be used several times (using the [nestedElement](#page-20-2) reference) each occurrence has to have its own description. This is also true for nested elements

Thus the hardware element and all its structural features (hardware pin groups, hardware pins and hardware connections) need to be cloned. There is however the possi-

The [HwPinGroup](#page-21-1) allows to describe dedicated channels of connectivity for hardware elements. It can be used to describe grouped hardware ports like ADC and DIO. It can structure the port information hierarchically. At the detailed level it can be used to

Each [HwPinGroup](#page-21-1) is [Identifiable](#page-55-0). A [HwPinGroup](#page-21-1) can only exist inside a [HwEle-](#page-20-1)

Each [HwPinGroup](#page-21-1) inherits from [HwDescriptionEntity](#page-17-3) and is therefore capable to

The content of the [HwPinGroup](#page-21-1) is aggregated in the role [hwPinGroupContent](#page-21-2).

*Note* This meta-class represents the ability to describe groups of pins which are used to connect hardware

**Table 2.5: HwPinGroup**

The [HwPinGroupContent](#page-22-3) can contain [HwPinGroup](#page-21-1) and [HwPin](#page-22-2). The [HwPinGroup-](#page-22-3)[Content](#page-22-3) is defined as «atpMixed» (see Generic Structure Template [\[6\]](#page-5-5)). The elements contained in the [HwPinGroupContent](#page-22-3) ([HwPinGroup](#page-21-1) and [HwPin](#page-22-2)) can occur in an arbitrary order and multiple times. This allows to describe the ordered occurrence of pins and pin groups within pin groups. One major use-case is to describe physical

22 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

*Base ARObject*, *[HwDescriptionEntity](#page-17-3)*, *[Identifiable](#page-55-0)*, *MultilanguageReferrable*, *[Referrable](#page-56-0)*

<span id="page-21-1"></span>elements. This group acts as a bundle of pins. Thereby they allow to describe high level connections. Pin

[HwPinGroupContent](#page-22-3) 1 aggr This aggregation describes the contained pins/pin groups.

bility to reference the same [HwType](#page-19-3) from several [HwElement](#page-20-1) clones.

of the referenced nested element.c*()*

<span id="page-21-0"></span>**2.4 Hardware Pin and Pin Group**

describe a set of attributes (see section [2.1](#page-16-0) for details).

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

groups can even be nested.

connectors and plugs with chambers and pins.

*Attribute Type Mult. Kind Note*

describe individual hardware pins.

[ment](#page-20-1) or another [HwPinGroup](#page-21-1).

*Class* **HwPinGroup**

<span id="page-21-2"></span>hwPinGroup Content

*Class* <<atpMixed>> **HwPinGroupContent**

*Base ARObject*

<span id="page-22-2"></span>*Class* **HwPin**

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

[tent](#page-22-3) and therefore indirectly in a [HwPinGroup](#page-21-1).

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

<span id="page-22-0"></span>**2.5 Hardware Connection**

*[ECUR\\_00006,](#page-14-4) [RS\\_ECUR\\_00016\)](#page-14-13)*

scribe a set of attributes (see section [2.1](#page-16-0) for details).

*Note* This meta-class represents the possibility to describe a hardware pin.

*Base ARObject*, *[HwDescriptionEntity](#page-17-3)*, *[Identifiable](#page-55-0)*, *MultilanguageReferrable*, *[Referrable](#page-56-0)*

allows the expression of details on the needed level of abstraction.

pinNumber Integer 0..1 attr This attribute contains the physical pin number.

**Table 2.7: HwPin**

Connections can be described on several levels in the ECU Resource Template. This

<span id="page-22-1"></span>**[TPS\_ECUR\_01006] Connections between [HwElement](#page-20-1)s** dThe [HwElementCon](#page-23-0)[nector](#page-23-0) allows to describe the connection between two [HwElement](#page-20-1)s. It is not meant to describe the actual technical connectivity between the two hardware elements. It is used to describe the general connectivity between the hardware elements.c*[\(RS\\_-](#page-14-4)*

23 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

*Note* This meta-class specifies a mixture of hwPins and hwPinGroups.

<span id="page-22-5"></span>hwPin [HwPin](#page-22-2) 1 aggr This aggregation represents a hardware pin in a hardware

<span id="page-22-4"></span>hwPinGroup [HwPinGroup](#page-21-1) 1 aggr This aggregation represents a nested hardware pin group.

**Table 2.6: HwPinGroupContent**

Each [HwPin](#page-22-2) is [Identifiable](#page-55-0). A [HwPin](#page-22-2) can only exist inside a [HwPinGroupCon-](#page-22-3)

Each [HwPin](#page-22-2) inherits from [HwDescriptionEntity](#page-17-3) and is therefore capable to de-

<span id="page-22-3"></span>pin group.

**Tags:**

**Tags:**

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

xml.roleWrapperElement=false

xml.roleWrapperElement=false

vh.latestBindingTime=systemDesignTime

vh.latestBindingTime=systemDesignTime

hardware pins. This connection shall be used if

vh.latestBindingTime=systemDesignTime

vh.latestBindingTime=systemDesignTime

hardware pins. The connected pins shall match the connection provided by the parent hwPinGroup

**Tags:**vh.latestBindingTime=systemDesignTime

pin-to-pin-connection is to be described but no description of the connection between the hierarchical composition of HwPinGroups (using HwPinGroupConnector) is required.

*Class* **HwElementConnector**

*Base ARObject*, *[Describable](#page-54-0)*

*Class* **HwPinGroupConnector**

*Base ARObject*, *[Describable](#page-54-0)*

*Class* **HwPinConnector**

*Base ARObject*, *[Describable](#page-54-0)*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to connect two pins.

*Note* This meta-class represents the ability to connect two pin groups.

hwPin Connection

hwPinGroup Connection

[Group](#page-21-1)s.

hwPin Connection

*Package* M2::AUTOSARTemplates::EcuResourceTemplate

*Attribute Type Mult. Kind Note*

<span id="page-23-0"></span>can be refined by hwPinGroupConnection.

*Note* This meta-class represents the ability to connect two hardware elements. The details of the connection

hwElement [HwElement](#page-20-1) 2 ref This association connects two hardware elements.

[HwPinConnector](#page-23-1) \* aggr This represents one particular connection between two

**Tags:**

[HwPinGroupConnector](#page-23-2) \* aggr This represents one particular connection between two

**Tags:**

[HwPinConnector](#page-23-1) \* aggr This represents one particular connection between two

Connection.

**Stereotypes:** atpVariation

<span id="page-23-2"></span>**Table 2.8: HwElementConnector**

The [HwPinGroupConnector](#page-23-2) allows to describe the connection between two [HwPin-](#page-21-1)

hwPinGroup [HwPinGroup](#page-21-1) 2 ref This association connects two hardware pin groups.

The [HwPinConnector](#page-23-1) allows to describe the connection between two [HwPin](#page-22-2)s.

<span id="page-23-1"></span>**Table 2.9: HwPinGroupConnector**

5

24 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

**Stereotypes:** atpVariation

xml.sequenceOffset=60

xml.sequenceOffset=50

hardware pin groups. **Stereotypes:** atpVariation

4

**Table 2.10: HwPinConnector**

The hardware connections are part of a hardware element and connect the two artifacts via references to the description of the artifacts. In principle such references can refer to any hardware element and its features in the input information. But the scope of connections is restricted based on the containing hardware element of the hardware

<span id="page-24-1"></span>**[constr\_3513] Scope of connections** dEach hardware connection shall only connect features which both are in the hierarchical scope of the hardware element. The hierar-

• all features belonging to hardware elements which are referenced directly and indirectly in the [nestedElement](#page-20-2) relation from the hardware element containing

Especially it is allowed to specify connections in hardware elements which are in

**–** even the connections inside another hierarchical hardware element (e.g. be-

**–** even the connections crossing hierarchical levels (e.g. between "Can" and

**–** only the connections inside the hardware element "MicroController" (e.g. be-

deeper hierarchical level and also connections which cross hierarchical levels.

In the example from figure [A.1](#page-40-1) the following connections are allowed:

• connections specified in the scope of hardware element "MyEcu"

**–** all the shown connections can be specified on this level

tween "Pu1" and "Can") can be specified on this level

• connections specified in the scope of hardware element "MicroController"

25 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

"Trcv") can be specified on this level

tween "Pu1" and "Can") can be specified.

• all features belonging to the hardware element containing the connection

hwPin [HwPin](#page-22-2) 2 ref This association connects two hardware pins.

*Class* **HwPinConnector**

<span id="page-24-0"></span>**2.5.1 Scope of Connections**

connection.

c*()*

chical scope encloses

connection.

HwDescriptionEntity

HwAttributeValue + vt: VerbatimString [0..1] «atpVariation» + v: Numerical [0..1]

«atpVariation»

GeneralAnnotation Annotation

<span id="page-25-0"></span>**2.6 Hardware Category Definition**

needs to update the AUTOSAR XML-Schema.

HwCategory

HwAttributeDef

+ isRequired: Boolean

Identifiable

HwAttributeLiteralDef

*Class* **HwCategory**

+hwAttributeLiteral 0..\*

ARElement AtpDefinition

Identifiable

shown.

The definition of dedicated hardware types allows a flexible usage of the ECU Resource Template. Since the definition of hardware types and the applicable attributes is specified as an AUTOSAR XML file itself it can be updated and extended without the

In figure [2.2](#page-25-2) the relationship between the definition and the description of hardware is

 -

ARElement

<span id="page-25-2"></span>**Figure 2.2: Definition of hardware categories**

The element [HwCategory](#page-25-1) specifies what type of hardware is defined. This can be a for example a memory segment, a processing unit, a communication transceiver etc.

The [HwCategory](#page-25-1) is later referenced from the [HwDescriptionEntity](#page-17-3) in the role [hwCategory](#page-17-4) to describe what type of hardware is described. Possible values for the

[shortName](#page-57-0) of the [HwCategory](#page-25-1) element are defined in table [3.1](#page-31-5) and table [3.5.](#page-34-9)

*Note* This metaclass represents the ability to declare hardware categories and its particular attributes.

*Base [ARElement](#page-53-2)*, *ARObject*, *AtpDefinition*, *CollectableElement*, *[Identifiable](#page-55-0)*, *MultilanguageReferrable*,

5

26 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

The [HwCategory](#page-25-1) may contain several [HwAttributeDef](#page-28-1) elements.

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

<span id="page-25-1"></span>**Tags:**atp.recommendedPackage=HwCategorys

*PackageableElement*, *[Referrable](#page-56-0)*

+unit 0..1 +annotation 0..1

Unit + factorSiToUnit: Float [0..1] + offsetSiToUnit: Float [0..1]

--- 

1

0..\*

-

+hwCategory

+hwAttributeValue 0..\* +hwAttributeDef 0..\*

+hwAttributeDef

AUTOSAR CP R20-11

Referrable

ARElement HwType

+hwType 0..1

ARElement

+nestedElement 0..\*

HwElement

«atpVariation»

4

hwAttributeDef [HwAttributeDef](#page-28-1) \* aggr This aggregation describes particular hardware attribute

**Table 2.11: HwCategory**

The [HwAttributeDef](#page-28-1) specifies one attribute which is applicable for the [HwCate-](#page-25-1)

The type of the attribute is specified by the [category](#page-56-1). Applicable values for the

<span id="page-26-0"></span>**[constr\_3500] [category](#page-56-1) of [HwAttributeDef](#page-28-1) shall not be extended** dIn contrast to the general rule that [category](#page-56-1) can be extended by user-specific values it is **not allowed** to extend the meaning of the attribute [category](#page-56-1) of meta-class [HwAttribut-](#page-28-1)

Defines a boolean attribute.

Defines an integer attribute.

unsigned 64-bit number space.

Defines a float attribute.

754-1985 standard [\[7\]](#page-5-6).

Defines a string attribute.

**Table 2.12: Hardware Attribute Categories**

The element [isRequired](#page-28-2) specifies whether the attribute is mandatory for the defined

27 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

element of [HwAttributeValue](#page-18-2).

of [HwAttributeValue](#page-18-2)

The values of a boolean attribute can be provided in

element of [HwAttributeValue](#page-18-2)

The values of an integer attribute can be a signed / unsigned whole number. The value has to fit in a signed /

The value of a float attribute is represented as an IEEE double-precision 64-bit floating point of the IEEE

The value of a string attribute is provided as text in the [vt](#page-18-4)

Defines an enumeration attribute. The possible enumeration literals are defined with the element [vt](#page-18-4). The value of an enumeration attribute is provided as text

in the [vt](#page-18-4) element of [HwAttributeValue](#page-18-2).

• textual format 'true' / 'false' (using the [vt](#page-18-4) element

• numerical format '1' (true) / '0' (false) (using the [v](#page-18-5)

definition.

*Class* **HwCategory**

[gory](#page-25-1).

[eDef](#page-28-1)c*()*

BOOLEAN

INTEGER

FLOAT

STRING

category.

ENUMERATION

*Attribute Type Mult. Kind Note*

The name of the attribute is defined in the [shortName](#page-57-0).

<span id="page-26-1"></span>**Category Description**

[category](#page-56-1) of [HwAttributeDef](#page-28-1) are defined in table [2.12.](#page-26-1)

<span id="page-27-0"></span>**[TPS\_ECUR\_01031] Definition of attribute unit** dOptionally the attribute definition can have a reference to a [Unit](#page-57-1) element which specifies in which unit the value of this

For details on the [Unit](#page-57-1) specification please refer to the Software Component Tem-

28 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

attribute shall be specified.c*[\(RS\\_ECUR\\_00014\)](#page-14-5)*

plate [\[3\]](#page-5-2).

definition. Only applicable if the category of the Hw

hardware attribute. This is optional due to the fact that

AttributeDef equals Enumeration.

required to be provided.

there are textual attributes.

*Class* **HwAttributeDef**

*Class* **HwAttributeLiteralDef**

[Specific Description.](#page-31-0)

hwAttribute Literal

described.

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory *Note* This metaclass represents the ability to define a particular hardware attribute.

*Base ARObject*, *[Identifiable](#page-55-0)*, *MultilanguageReferrable*, *[Referrable](#page-56-0) Attribute Type Mult. Kind Note*

AttributeEnumerationLiterals specify the available literals.

<span id="page-28-1"></span>The category of this element defines the type of the attributeValue. If the category is Enumeration the hw

[HwAttributeLiteralDef](#page-28-3) \* aggr The available EnumerationLiterals of the Enumeration

<span id="page-28-2"></span>isRequired Boolean 1 attr This attribute specifies if the defined attribute value is

unit [Unit](#page-57-1) 0..1 ref This association specifies the physical unit of the defined

<span id="page-28-3"></span>**Table 2.13: HwAttributeDef**

In case the [category](#page-56-1) of the [HwAttributeDef](#page-28-1) is set to Enumeration the applicable

*Note* One available EnumerationLiteral of the Enumeration definition. Only applicable if the category of the Hw

**Table 2.14: HwAttributeLiteralDef**

In example [A.8](#page-44-1) the definition of some attributes for the MemorySegment category are

In order to allow the description of arbitrary hardware and their relationships the ECU Resource Template allows the extension of the definition of hardware categories and and hardware attributes. When extending the ECU Resource Description for vendor

<span id="page-28-4"></span>• **[TPS\_ECUR\_01021] Definition of new hardware categories** dNew hardware categories for [HwElement](#page-20-1) and [HwPinGroup](#page-21-1) and [HwPin](#page-22-2) can be defined if they are different from the already defined categories. This definition shall be in a package which is not the AUTOSAR package. A [HwDescriptionEntity](#page-17-3) shall

For more details on the already defined categories see chapter [Hardware Type](#page-31-0)

29 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-28-0"></span>**2.6.1 Vendor specific extensions of Hardware Category Definition**

enumeration literals are specified with the element [HwAttributeLiteralDef](#page-28-3).

*Package* M2::AUTOSARTemplates::EcuResourceTemplate::HwElementCategory

AttributeDef equals Enumeration. *Base ARObject*, *[Identifiable](#page-55-0)*, *MultilanguageReferrable*, *[Referrable](#page-56-0) Attribute Type Mult. Kind Note* – – – – –

specific usage the following rules shall be respected:

then reference the extended hardware category.c*()*

<span id="page-29-2"></span>• **[TPS\_ECUR\_01022] Extension of existing hardware categories** dAn existing hardware category can be extended with new attribute definitions. The extension is via defining a hardware category of the same name as the standardized one in a different package than AUTOSAR. A [HwDescriptionEntity](#page-17-3) shall then

For more details on the already existing hardware categories see chapter [Hard-](#page-31-0)

<span id="page-29-3"></span>• **[TPS\_ECUR\_01023] No redefinition of hardware attributes** dAn extension of the standardized hardware category shall not define the same hardware at-

<span id="page-29-4"></span>• **[TPS\_ECUR\_01024] Extension of enumeration** dAn existing enumeration at-

For more details on existing enumerations attributes see chapter [Hardware Type](#page-31-0)

<span id="page-29-5"></span>• **[TPS\_ECUR\_01025] No removal od existing enumeration literals** dEnumeration literals shall not be removed from the specified enumeration

For more details on existing enumerations attributes see chapter [Hardware Type](#page-31-0)

<span id="page-29-6"></span>• **[TPS\_ECUR\_01026] No change of category** dThe category (type) of specified

<span id="page-29-7"></span>• **[TPS\_ECUR\_01027] No change of [isRequired](#page-28-2) value** dThe value of the [is-](#page-28-2)

<span id="page-29-8"></span>• **[TPS\_ECUR\_01028] No change of [Unit](#page-57-1) value** dThe value of the [Unit](#page-57-1) element

For details on the AUTOSAR variant handling support please refer to the *AUTOSAR*

<span id="page-29-1"></span>**[TPS\_ECUR\_01029] Support for variant handling** dIn the description of a hardware

30 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

For more details see chapter [Hardware Type Specific Description.](#page-31-0)

[Required](#page-28-2) element shall not be changed for specified attributes.c*()*

For more details see chapter [Hardware Type Specific Description.](#page-31-0)

For more details see chapter [Hardware Type Specific Description.](#page-31-0)

*Generic Structure Template* [\[6\]](#page-5-5). The structure is shown in figure [2.1.](#page-16-2)

element the following relationships are subject to variant handling:

shall not be changed for specified attributes.c*()*

reference the standardized and the extended hardware category.c*()*

tributes as already defined in the standardized hardware category.c*()*

tribute can be extended with new enumeration literals.c*()*

[ware Type Specific Description.](#page-31-0)

[Specific Description.](#page-31-0)

[Specific Description.](#page-31-0)

attributes shall not be changed.c*()*

<span id="page-29-0"></span>**2.7 Ecu Resource Variant Handling**

• [nestedElement](#page-20-2)

attributes.c*()*

The existence of a [HwPinGroup](#page-21-1) can be variant via the aggregation role [hwPinGroup](#page-20-3) from [HwElement](#page-20-1). So different alternatives of [HwPinGroup](#page-21-1) can be specified. The content of the [HwPinGroup](#page-21-1) can as well be variant via the roles [hwPinGroup](#page-22-4) and

The existence of a [HwElementConnector](#page-23-0) can be variant via the aggregation role [hwElementConnection](#page-20-4) from [HwElement](#page-20-1). The existence of individual [HwPin-](#page-23-2)[GroupConnector](#page-23-2)s and [HwPinConnector](#page-23-1)s in several roles is as well subject to vari-

For the description of attribute values the existence of the [HwAttributeValue](#page-18-2) and

AUTOSAR provides support for integrated and well structured documentation. More details about the AUTOSAR Documentation Support concept can be found in the

<span id="page-30-4"></span>**[TPS\_ECUR\_01030] Documentation support** dAn optional documentation block can be applied to any [Identifiable](#page-55-0) and [Describable](#page-54-0) element in an Ecu Resource Description. This type of documentation is typically used to capture a short introduction

<span id="page-30-2"></span>**[TPS\_ECUR\_01032] Modeling of ECU Resource metamodel** dThe modeling of the ECU Configuration Value and ECU Configuration Parameter Definition metamodels is

<span id="page-30-3"></span>**[TPS\_ECUR\_01033] Transformation of the ECU Resource metamodel to schema definition** dThe transformation of the ECU Resource metamodel to schema definitions is done according to the XML Schema Production Rules [\[4\]](#page-5-3).c*[\(RS\\_ECUR\\_00013\)](#page-14-16)*

31 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

about the role of an element or respectively how it is built.c*[\(RS\\_ECUR\\_00017\)](#page-14-7)*

done according to the Generic Structure Template [\[6\]](#page-5-5).c*[\(RS\\_ECUR\\_00012\)](#page-14-15)*

the actual [v](#page-18-5) element are subject to variability (see also figure [2.2\)](#page-25-2).

• [hwPinGroup](#page-20-3)

c*[\(RS\\_ECUR\\_00015\)](#page-14-6)*

ability.

• [hwElementConnection](#page-20-4)

[hwPin](#page-22-5) from the [HwPinGroupContent](#page-22-3).

<span id="page-30-0"></span>**2.8 Documentation Support**

<span id="page-30-1"></span>**2.9 Infrastructural aspects**

AUTOSAR Generic Structure Template [\[6\]](#page-5-5).

<span id="page-31-0"></span>**3 Hardware Type Specific Description**

<span id="page-31-1"></span>**3.1 HwElement categories**

<span id="page-31-2"></span>**3.1.1 Ecu**

Ecu.c*[\(RS\\_ECUR\\_00007\)](#page-14-9)*

<span id="page-31-3"></span>**3.1.2 Processing Unit**

<span id="page-31-5"></span>**Category Description**

icated attributes of specific hardware elements (e.g. memory size).

Ecu Describes an Ecu (see section [3.1.1\)](#page-31-2).

Currently no special attributes are defined for the ECU.

units with several AUTOSAR Stack instances running.

The processing unit describes one core of a micro-controller.

partly or complete engineered ECU with the ECU Resource Template.

An overview of the applicable categories for [HwElement](#page-20-1) is shown in table [3.1.](#page-31-5)

ProcessingUnit Describes a micro-controller core (see section [3.1.2\)](#page-31-3). MicroController Describes a micro-controller (see section [3.1.3\)](#page-32-0). MemorySegment Describes a memory segment (see section [3.1.4\)](#page-32-1).

Digital Describes a digital IO peripheral (see section [3.1.7\)](#page-33-1). Analog Describes an analog IO peripheral (see section [3.1.8\)](#page-33-2). Timer Describes a timer peripheral (see section [3.1.9\)](#page-34-0). Watchdog Describes a watchdog peripheral (see section [3.1.10\)](#page-34-1). SensorActuator Describes sensors and actuators (see section [3.1.11\)](#page-34-2).

CommunicationController Describes a communication controller (see section [3.1.5\)](#page-32-2). CommunicationTransceiver Describes a communication transceiver (see section [3.1.6\)](#page-33-0).

**Table 3.1: Hardware Element Categories**

<span id="page-31-4"></span>**[TPS\_ECUR\_01034] Category of an Ecu** dThe category of an ECU is defined as

There exists an inconsistency between the System Template and the ECU Resource Template concerning the usage of the term "Ecu". In the System Template "Ecu" is used to determine one instance of an AUTOSAR Stack (e.g. like in ECUInstance). In the Ecu Resource Template 'Ecu" is used to describe the physical box (HardwareElement of category Ecu) containing the electronics which may contain several processing

32 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

Chapter [2](#page-15-0) introduced the general building blocks which are provided to describe hardware elements and their relationships. But in order to use the information from the ECU Resource Description to aid the configuration of an ECU there is need to describe ded-

The following sections deal with the special elements that are necessary to specify a

<span id="page-32-3"></span>**[TPS\_ECUR\_01007] Category of a processing unit** dThe category of a processing

The micro-controller describes one piece of hardware as delivered by the manufacturer of the micro-controller hardware. Typically the micro-controller contains one or several

<span id="page-32-4"></span>**[TPS\_ECUR\_01035] Category of a micro-controller** dThe category of a micro-

Example [A.1](#page-36-3) shows a simple description of a high-level view on a micro-controller.

<span id="page-32-5"></span>**[TPS\_ECUR\_01008] Attributes for the category MemorySegment** dThe special attributes which are applicable for the category MemorySegment hardware elements are

memorySize true INTEGER Specifies the size of the memory segment in

**Table 3.2: MemorySegment Hardware Element Parameters**

<span id="page-32-6"></span>**[TPS\_ECUR\_01009] Category of a communication controller** dThe category of a communication controller is CommunicationController.c*[\(RS\\_ECUR\\_00009\)](#page-14-11)*

33 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

bytes.

• RAM • ROM

• Flash

• EEPROM

Specifies the type of memory:

unit is defined as ProcessingUnit.c*[\(RS\\_ECUR\\_00007\)](#page-14-9)*

processing units, memory segments and peripherals.

defined in table [3.2.](#page-32-7)c*[\(RS\\_ECUR\\_00008\)](#page-14-10)*

memoryType true ENUMERATION

<span id="page-32-2"></span>**3.1.5 Communication Controller**

<span id="page-32-7"></span>**Attribute Required Unit Description**

**Attribute Required Unit Description**

<span id="page-32-0"></span>**3.1.3 Micro-Controller**

<span id="page-32-1"></span>**3.1.4 Memory**

Currently no special attributes are defined for the processing unit.

controller is defined as MicroController.c*[\(RS\\_ECUR\\_00007\)](#page-14-9)*

Currently no special attributes are defined for the micro-controller.

Specifies the type of communication controller:

• CAN • TTCAN • LIN

• FlexRay • Ethernet

• Spi

**Table 3.3: CommunicationController Hardware Element Attributes**

<span id="page-33-4"></span>**[TPS\_ECUR\_01010] Category of a communication transceiver** dThe category of a communication transceiver is defined as CommunicationTransceiver.c*[\(RS\\_-](#page-14-11)*

Disabling false BOOLEAN Specifies whether the transceiver can be

WakeUp false BOOLEAN Specifies whether the transceiver can indicate

**Table 3.4: CommunicationTransceiver Hardware Element Attributes**

<span id="page-33-5"></span>**[TPS\_ECUR\_01011] Category of a digital IO** dThe category of a digital IO hardware

<span id="page-33-3"></span>**[TPS\_ECUR\_01036] Category of an analog IO** dThe category of an analog IO hard-

34 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

disabled.

a wake-up situation on the bus.

communication Controller Type

*[ECUR\\_00009\)](#page-14-11)*

supports

supports

<span id="page-33-1"></span>**3.1.7 Digital IO**

<span id="page-33-2"></span>**3.1.8 Analog IO**

true ENUMERATION

**Attribute Required Unit Description**

element is defined as Digital.c*[\(RS\\_ECUR\\_00010\)](#page-14-12)*

Currently no special attributes are defined for the digital IO.

ware element is defined as Analog.c*[\(RS\\_ECUR\\_00007\)](#page-14-9)*

Currently no special attributes are defined for the analog IO.

<span id="page-33-0"></span>**3.1.6 Communication Transceiver**

<span id="page-34-5"></span>**[TPS\_ECUR\_01037] Category of a timer** dThe category of a timer is defined as

<span id="page-34-6"></span>**[TPS\_ECUR\_01038] Category of a watchdog** dThe category of a watchdog is defined

<span id="page-34-8"></span>**[TPS\_ECUR\_01012] Category of a sensor/actuator** dThe category of a sensor/actu-

An overview of the applicable categories for [HwPinGroup](#page-21-1) is shown in table [3.5.](#page-34-9)

CommunicationPort Describes a communication connector (see section [3.2.1\)](#page-34-4).

**Table 3.5: Hardware Pin Group Categories**

<span id="page-34-7"></span>**[TPS\_ECUR\_01013] Category of a Communication Port** dThe category of a Com-

35 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

munication Port is defined as CommunicationPort.c*[\(RS\\_ECUR\\_00009\)](#page-14-11)*

**Attribute Required Unit Description**

<span id="page-34-0"></span>**3.1.9 Timer**

Timer.c*[\(RS\\_ECUR\\_00007\)](#page-14-9)*

as Watchdog.c*[\(RS\\_ECUR\\_00007\)](#page-14-9)*

<span id="page-34-3"></span>**3.2 HwPinGroup categories**

<span id="page-34-4"></span>**3.2.1 CommunicationPort**

<span id="page-34-9"></span>**Category Description**

<span id="page-34-1"></span>**3.1.10 Watchdog**

<span id="page-34-2"></span>**3.1.11 SensorActuator**

Currently no special attributes are defined for the timer.

Currently no special attributes are defined for the watchdog.

ator is defined as SensorActuator.c*[\(RS\\_ECUR\\_00011\)](#page-14-14)*

Currently no special attributes are defined for the sensor/actuator.

Specifies the type of communication port:

• CAN • TTCAN • LIN

• FlexRay • Ethernet

• Spi

**Table 3.6: CommunicationPort Hardware Element Attributes**

36 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

communication

PortType true ENUMERATION

There are no dedicated categories specified for [HwPin](#page-22-2).

<span id="page-35-0"></span>**3.3 HwPin categories**

<span id="page-36-0"></span>**A Examples**

**Example A.1 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-36-4"></span>controller.

**Example A.2 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

<span id="page-36-1"></span>**A.1 Hardware Element**

**<SHORT-NAME>**VendorA**</SHORT-NAME>**

**CATEGORY-REF> </HW-CATEGORY-REFS>**

<span id="page-36-2"></span>**A.2 Hierarchy of Hardware Elements**

**<SHORT-NAME>**VendorA**</SHORT-NAME>**

**CATEGORY-REF> </HW-CATEGORY-REFS> <NESTED-ELEMENTS>**

**<HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL>**

**<SHORT-NAME>**ProcessingUnit0**</SHORT-NAME>**

**ELEMENT-REF>**

**<HW-CATEGORY-REFS>**

**</NESTED-ELEMENTS>**

**<HW-CATEGORY-REFS>**

**CATEGORY-REF> </HW-CATEGORY-REFS>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT>**

**<HW-CATEGORY-REFS>**

<span id="page-36-3"></span>Example [A.1](#page-36-3) shows a simple description of a high-level view on a micro-controller.

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/MicroController**</HW-**

Example [A.2](#page-36-4) shows the hierarchical description of a processing unit in a micro-

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/MicroController**</HW-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA/ProcessingUnit0**</HW-**

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/ProcessingUnit**</HW-**

37 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

**<SHORT-NAME>**MicroController\_0815**</SHORT-NAME>**

**<SHORT-NAME>**MicroController\_0815**</SHORT-NAME>**

**</ELEMENTS> </AR-PACKAGE>**

**Example A.3 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

<span id="page-37-0"></span>**A.3 HwPinGroups and HwPins**

**<SHORT-NAME>**VendorA**</SHORT-NAME>**

**CATEGORY-REF> </HW-CATEGORY-REFS> <HW-PIN-GROUPS> <HW-PIN-GROUP>**

**<HW-CATEGORY-REFS>**

<span id="page-37-1"></span>Example [A.3](#page-37-1) shows the description of pin groups and pins of the micro-controller.

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/MicroController**</HW-**

**<SHORT-NAME>**MicroController\_0815**</SHORT-NAME>**

**<SHORT-NAME>**AdcPortA**</SHORT-NAME>**

**<SHORT-NAME>**AdcPortB**</SHORT-NAME>**

**<SHORT-NAME>**AdcB01**</SHORT-NAME>**

**<SHORT-NAME>**AdcB02**</SHORT-NAME>**

38 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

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

<span id="page-38-0"></span>**A.4 Hardware Element Connection**

**<SHORT-NAME>**VendorA**</SHORT-NAME>**

**CATEGORY-REF> </HW-CATEGORY-REFS>**

**<HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL> <HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL> <HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL>**

**<HW-CATEGORY-REFS>**

**<NESTED-ELEMENTS>**

**<!-- ... --> </NESTED-ELEMENTS>**

**<HW-ELEMENT-CONNECTIONS> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS>**

**REF>**

**REF> </HW-ELEMENT-REFS> </HW-ELEMENT-CONNECTOR> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS>**

**REF>**

**REF> </HW-ELEMENT-REFS> </HW-ELEMENT-CONNECTOR>**

**</HW-ELEMENT-CONNECTIONS>**

**CATEGORY-REF> </HW-CATEGORY-REFS>**

**<SHORT-NAME>**Core0**</SHORT-NAME>**

**<!-- .. -->**

**<HW-CATEGORY-REFS>**

**</HW-ELEMENT> <HW-ELEMENT>**

**<SHORT-NAME>**MicroController\_0815**</SHORT-NAME>**

<span id="page-38-1"></span>(core).

**Example A.4 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

Example [A.4](#page-38-1) shows the description of the internal structure of a micro-controller in order to define which memory segments are accessible from which processing unit

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/MicroController**</HW-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA/Core0**</HW-ELEMENT-REF>**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA/Core1**</HW-ELEMENT-REF>**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA/Mem01**</HW-ELEMENT-REF>**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA/Core0**</HW-ELEMENT-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA/Mem01**</HW-ELEMENT-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA/Core0**</HW-ELEMENT-**

**<HW-ELEMENT-REF DEST=**"HW-ELEMENT"**>**/VendorA/Mem02**</HW-ELEMENT-**

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/ProcessingUnit**</HW-**

39 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>**

**<HW-CATEGORY-REFS>**

**<HW-CATEGORY-REFS>**

**<HW-CATEGORY-REFS>**

**<HW-CATEGORY-REFS>**

<span id="page-39-0"></span>**A.5 Combined Example**

describe the different abstraction layers.

**CATEGORY-REF> </HW-CATEGORY-REFS>**

**CATEGORY-REF> </HW-CATEGORY-REFS>**

**CATEGORY-REF> </HW-CATEGORY-REFS>**

**CATEGORY-REF> </HW-CATEGORY-REFS>**

**<SHORT-NAME>**Core1**</SHORT-NAME>**

**<SHORT-NAME>**Mem01**</SHORT-NAME>**

**<SHORT-NAME>**Mem02**</SHORT-NAME>**

**<SHORT-NAME>**Mem03**</SHORT-NAME>**

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/ProcessingUnit**</HW-**

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/MemorySegment**</HW-**

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/MemorySegment**</HW-**

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/MemorySegment**</HW-**

In this example section several mechanisms are utilized to describe an Ecu and some of its electronics attributes. The overview is shown in figure [A.1.](#page-40-1) The individual sections

40 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-40-1"></span>**Figure A.1: Example of Ecu description**

The micro-controller consists of the processing unit, a Can controller and a Dio module.

The Dio module defines two [HwPinGroup](#page-21-1)s in order to support more detailed connec-

The whole micro-controller is defined in an own [ARPackage](#page-53-1) so it can be used in several

The processing unit is defined to have access to both of the peripherals.

<span id="page-40-0"></span>**A.5.1 Micro-controller description**

**<SHORT-NAME>**CpuVendor**</SHORT-NAME>**

**<SHORT-NAME>**MicroController**</SHORT-NAME>**

**DEST=**"HW-ELEMENT"**>**Pu1**</HW-ELEMENT-REF>**

**DEST=**"HW-ELEMENT"**>**Can**</HW-ELEMENT-REF>**

**DEST=**"HW-ELEMENT"**>**Dio**</HW-ELEMENT-REF>**

41 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

**<HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL> <HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL> <HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL>**

tion description.

projects.

**Example A.5 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

**<NESTED-ELEMENTS>**

**<HW-ELEMENT-REF**

**<HW-ELEMENT-REF**

**<HW-ELEMENT-REF**

**</NESTED-ELEMENTS>**

**<HW-ELEMENT-CONNECTIONS> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS> <HW-ELEMENT-REF**

**<HW-ELEMENT-REF**

**</HW-ELEMENT-REFS> </HW-ELEMENT-CONNECTOR> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS> <HW-ELEMENT-REF**

**<HW-ELEMENT-REF**

**</HW-ELEMENT-REFS> </HW-ELEMENT-CONNECTOR> </HW-ELEMENT-CONNECTIONS>**

**<SHORT-NAME>**Pu1**</SHORT-NAME>**

**<SHORT-NAME>**Can**</SHORT-NAME>**

**<SHORT-NAME>**Dio**</SHORT-NAME>**

**<SHORT-NAME>**D0**</SHORT-NAME>**

**<SHORT-NAME>**D1**</SHORT-NAME>**

**<SHORT-NAME>**TransceiverVendor**</SHORT-NAME>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT> <HW-ELEMENT>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>**

projects.

**Example A.6 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-PIN-GROUPS> <HW-PIN-GROUP>**

> **</HW-PIN-GROUP> <HW-PIN-GROUP>**

**</HW-PIN-GROUP> </HW-PIN-GROUPS>**

<span id="page-41-0"></span>**A.5.2 Transceiver description**

[Group](#page-21-1)s to describe its connectivity.

**DEST=**"HW-ELEMENT"**>**Pu1**</HW-ELEMENT-REF>**

**DEST=**"HW-ELEMENT"**>**Can**</HW-ELEMENT-REF>**

**DEST=**"HW-ELEMENT"**>**Pu1**</HW-ELEMENT-REF>**

**DEST=**"HW-ELEMENT"**>**Dio**</HW-ELEMENT-REF>**

The transceiver module is defined as a [HwElement](#page-20-1) which provides three [HwPin-](#page-21-1)

The transceiver module is defined in an own [ARPackage](#page-53-1) so it can be used in several

42 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

**<HW-ELEMENT>**

**</HW-ELEMENT>**

<span id="page-42-0"></span>**A.5.3 Ecu description**

outside of the Ecu.

**Example A.7 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

**<NESTED-ELEMENTS>**

**<HW-ELEMENT-REF**

**<HW-ELEMENT-REF**

**</NESTED-ELEMENTS> <HW-PIN-GROUPS> <HW-PIN-GROUP>**

**</HW-PIN-GROUP> </HW-PIN-GROUPS>**

**<HW-ELEMENT-CONNECTIONS> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS> <HW-ELEMENT-REF**

**</ELEMENTS> </AR-PACKAGE>**

**<HW-PIN-GROUPS> <HW-PIN-GROUP>**

> **</HW-PIN-GROUP> <HW-PIN-GROUP>**

> **</HW-PIN-GROUP> <HW-PIN-GROUP>**

**</HW-PIN-GROUP> </HW-PIN-GROUPS>**

**<SHORT-NAME>**Trcv**</SHORT-NAME>**

**<SHORT-NAME>**enable**</SHORT-NAME>**

**<SHORT-NAME>**wakeup**</SHORT-NAME>**

**<SHORT-NAME>**CanBus**</SHORT-NAME>**

The Ecu contains the micro-controller and the transceiver.

The Ecu defines the detailed connectivity inside.

**<SHORT-NAME>**EcuVendor**</SHORT-NAME>**

**<SHORT-NAME>**MyEcu**</SHORT-NAME>**

**<HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL> <HW-ELEMENT-REF-CONDITIONAL>**

**</HW-ELEMENT-REF-CONDITIONAL>**

**<SHORT-NAME>**CanBus**</SHORT-NAME>**

The Ecu defines one [HwPinGroup](#page-21-1) to represent the CanBus communication to the

**DEST=**"HW-ELEMENT"**>**/CpuVendor/MicroController**</HW-ELEMENT-REF>**

**DEST=**"HW-ELEMENT"**>**/TransceiverVendor/Trcv**</HW-ELEMENT-REF>**

43 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

**DEST=**"HW-ELEMENT"**>**/CpuVendor/Can**</HW-ELEMENT-REF>**

**DEST=**"HW-ELEMENT"**>**/CpuVendor/Dio**</HW-ELEMENT-REF>**

Trcv/enable**</HW-PIN-GROUP-REF>**

Trcv/wakeup**</HW-PIN-GROUP-REF>**

**DEST=**"HW-ELEMENT"**>**/TransceiverVendor/Trcv**</HW-ELEMENT-REF>**

**DEST=**"HW-ELEMENT"**>**/TransceiverVendor/Trcv**</HW-ELEMENT-REF>**

**<HW-PIN-GROUP-REF DEST=**"HW-PIN-GROUP"**>**/CpuVendor/Dio/D0**</HW**

**<HW-PIN-GROUP-REF DEST=**"HW-PIN-GROUP"**>**/CpuVendor/Dio/D1**</HW**

**<HW-PIN-GROUP-REF DEST=**"HW-PIN-GROUP"**>**/TransceiverVendor/

**DEST=**"HW-ELEMENT"**>**/TransceiverVendor/Trcv**</HW-ELEMENT-REF>**

**DEST=**"HW-PIN-GROUP"**>**/TransceiverVendor/Trcv/Can**</HW-PIN-**

**DEST=**"HW-PIN-GROUP"**>**/EcuVendor/CanBus**</HW-PIN-GROUP-REF>**

**DEST=**"HW-ELEMENT"**>**/EcuVendor/MyEcu**</HW-ELEMENT-REF>**

44 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

**<HW-PIN-GROUP-REF DEST=**"HW-PIN-GROUP"**>**/TransceiverVendor/

**<HW-ELEMENT-REF**

**</HW-ELEMENT-REFS> </HW-ELEMENT-CONNECTOR> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS> <HW-ELEMENT-REF**

**<HW-ELEMENT-REF**

**</HW-ELEMENT-REFS>**

**<HW-PIN-GROUP-CONNECTIONS> <HW-PIN-GROUP-CONNECTOR> <HW-PIN-GROUP-REFS>**

**</HW-PIN-GROUP-REFS> </HW-PIN-GROUP-CONNECTOR> <HW-PIN-GROUP-CONNECTOR> <HW-PIN-GROUP-REFS>**

**</HW-PIN-GROUP-REFS> </HW-PIN-GROUP-CONNECTOR> </HW-PIN-GROUP-CONNECTIONS>**

**</HW-ELEMENT-CONNECTOR> <HW-ELEMENT-CONNECTOR> <HW-ELEMENT-REFS> <HW-ELEMENT-REF**

**<HW-ELEMENT-REF**

**</HW-ELEMENT-REFS>**

**</HW-ELEMENT-CONNECTOR> </HW-ELEMENT-CONNECTIONS>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>**

**<HW-PIN-GROUP-CONNECTIONS> <HW-PIN-GROUP-CONNECTOR> <HW-PIN-GROUP-REFS> <HW-PIN-GROUP-REF**

> **GROUP-REF> <HW-PIN-GROUP-REF**

**</HW-PIN-GROUP-REFS> </HW-PIN-GROUP-CONNECTOR> </HW-PIN-GROUP-CONNECTIONS>**

**-PIN-GROUP-REF>**

**-PIN-GROUP-REF>**

Example [A.8](#page-44-1) shows how a category and associated attribute definitions are described

**<L-2 L=**"EN"**>**Specifies the size of the memory segment in

**<L-2 L=**"EN"**>**Specifies the type of memory: RAM, ROM, EEPROM,

**<HW-ATTRIBUTE-LITERAL-DEF><SHORT-NAME>**RAM**</SHORT-NAME></HW-**

**<HW-ATTRIBUTE-LITERAL-DEF><SHORT-NAME>**ROM**</SHORT-NAME></HW-**

**<HW-ATTRIBUTE-LITERAL-DEF><SHORT-NAME>**FLASH**</SHORT-NAME></**

**<HW-ATTRIBUTE-LITERAL-DEF><SHORT-NAME>**EEPROM**</SHORT-NAME></**

<span id="page-44-0"></span>**A.6 Attribute Definition**

<span id="page-44-1"></span>in the ECU Resource Template.

**<HW-CATEGORY>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<HW-ATTRIBUTE-DEFS> <HW-ATTRIBUTE-DEF>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**</HW-ATTRIBUTE-DEF> <HW-ATTRIBUTE-DEF>**

**<SHORT-NAME>**MemorySegment**</SHORT-NAME>**

bytes.**</L-2>**

**<CATEGORY>**INTEGER**</CATEGORY> <IS-REQUIRED>**true**</IS-REQUIRED>**

Flash.**</L-2>**

**<HW-ATTRIBUTE-LITERALS>**

**</HW-ATTRIBUTE-LITERALS>**

**</HW-ATTRIBUTE-DEF> </HW-ATTRIBUTE-DEFS>**

**</HW-CATEGORY>**

**</ELEMENTS> </AR-PACKAGE>**

**<SHORT-NAME>**memorySize**</SHORT-NAME>**

**<SHORT-NAME>**memoryType**</SHORT-NAME>**

**<CATEGORY>**ENUMERATION**</CATEGORY>**

**ATTRIBUTE-LITERAL-DEF>**

**ATTRIBUTE-LITERAL-DEF>**

**HW-ATTRIBUTE-LITERAL-DEF>**

**HW-ATTRIBUTE-LITERAL-DEF>**

45 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

**<IS-REQUIRED>**true**</IS-REQUIRED>**

**Example A.8**

**<AR-PACKAGE>**

**<ELEMENTS>**

<span id="page-45-0"></span>**A.7 Attribute Value Example**

**Example A.9 <AR-PACKAGE>**

**<ELEMENTS>**

**<HW-ELEMENT>**

<span id="page-45-1"></span>ECU Resource Template (see example [A.8\)](#page-44-1).

**<SHORT-NAME>**VendorA**</SHORT-NAME>**

**CATEGORY-REF> </HW-CATEGORY-REFS> <HW-ATTRIBUTE-VALUES> <HW-ATTRIBUTE-VALUE>**

**<HW-CATEGORY-REFS>**

**<VT>**RAM**</VT> </HW-ATTRIBUTE-VALUE> <HW-ATTRIBUTE-VALUE>**

**<V>**1024**</V>**

**</HW-ELEMENT>**

**</ELEMENTS> </AR-PACKAGE>**

**</HW-ATTRIBUTE-VALUE> </HW-ATTRIBUTE-VALUES>**

**<SHORT-NAME>**MemorySeg001**</SHORT-NAME>**

Example [A.9](#page-45-1) shows the description of attributes which have been defined using the

**<HW-CATEGORY-REF DEST=**"HW-CATEGORY"**>**/AUTOSAR/MemorySegment**</HW-**

**<HW-ATTRIBUTE-DEF-REF DEST=**"HW-ATTRIBUTE-DEF"**>**/AUTOSAR/ MemorySegment/memoryType**</HW-ATTRIBUTE-DEF-REF>**

**<HW-ATTRIBUTE-DEF-REF DEST=**"HW-ATTRIBUTE-DEF"**>**/AUTOSAR/ MemorySegment/memorySize**</HW-ATTRIBUTE-DEF-REF>**

46 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[8\]](#page-5-7)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

47 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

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

<span id="page-46-0"></span>**B Glossary**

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

48 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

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

49 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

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

50 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

system context for the selection / setting of a concrete variant.

<span id="page-50-0"></span>**C History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R4.0.2**

**according to AUTOSAR Release R4.0.3**

[\[constr\\_3500\]](#page-26-0) [category](#page-56-1) of [HwAttributeDef](#page-28-1) shall not be extended

**according to AUTOSAR Release R4.1.1**

[\[constr\\_3511\]](#page-19-4) [HwType](#page-19-3) shall not have a reference to another [HwType](#page-19-3)

[\[TPS\\_ECUR\\_01005\]](#page-19-1) The [HwElement](#page-20-1) describes one piece of hardware

[\[TPS\\_ECUR\\_01007\]](#page-32-3) The category of a processing unit is defined as ProcessingUnit.

51 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-50-3"></span>**C.2.1 Added Constraints in R4.0.3**

<span id="page-50-5"></span>**C.3.1 Added Constraints in R4.1.1**

[\[constr\\_3513\]](#page-24-1) Scope of connections

<span id="page-50-6"></span>**C.3.2 Added Traceables in R4.1.1**

*SWS Item Rationale*

[\[constr\\_3512\]](#page-20-5) No support of multiple instantiation

[\[TPS\\_ECUR\\_01000\]](#page-17-1) Definition of [HwCategory](#page-25-1) [\[TPS\\_ECUR\\_01001\]](#page-17-2) Extension of [HwCategory](#page-25-1) [\[TPS\\_ECUR\\_01002\]](#page-16-1) Definition of Hardware Elements [\[TPS\\_ECUR\\_01003\]](#page-18-1) Values of hardware attributes

[\[TPS\\_ECUR\\_01006\]](#page-22-1) Connections between [HwElement](#page-20-1)s

**Number Heading**

**Number Heading**

No changes.

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-50-1"></span>**C.1 Constraint and Specification Item History of this document**

<span id="page-50-2"></span>**C.2 Constraint and Specification Item History of this document**

**Table C.1: Added Constraints in R4.0.3**

<span id="page-50-4"></span>**C.3 Constraint and Specification Item History of this document**

**Table C.2: Added Constraints in R4.1.1**

[\[TPS\\_ECUR\\_01008\]](#page-32-5) The special attributes which are applicable for the category MemorySegment

[\[TPS\\_ECUR\\_01009\]](#page-32-6) The category of a communication controller is CommunicationCon-

[\[TPS\\_ECUR\\_01010\]](#page-33-4) The category of a communication transceiver is defined as Communica-

[\[TPS\\_ECUR\\_01013\]](#page-34-7) The category of a Communication Port is defined as CommunicationPort.

[\[TPS\\_ECUR\\_01017\]](#page-18-7) Attribute values defined in the [HwType](#page-19-3) are applicable for all occurrences of

[\[TPS\\_ECUR\\_01033\]](#page-30-3) Transformation of the ECU Resource metamodel to schema definition

**Table C.3: Added Traceables in R4.1.1**

<span id="page-51-0"></span>**C.4 Constraint and Specification Item History of this document**

<span id="page-51-1"></span>**C.5 Constraint and Specification Item History of this document**

52 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

[\[TPS\\_ECUR\\_01011\]](#page-33-5) The category of a digital IO hardware element is defined as Digital. [\[TPS\\_ECUR\\_01012\]](#page-34-8) The category of a sensor/actuator is defined as SensorActuator.

hardware elements are defined in table [3.2.](#page-32-7)

troller.

[\[TPS\\_ECUR\\_01014\]](#page-17-0) Definition of [HwAttributeValue](#page-18-2)

this [HwType](#page-19-3) [\[TPS\\_ECUR\\_01018\]](#page-19-2) [HwElement](#page-20-1) is self contained [\[TPS\\_ECUR\\_01019\]](#page-19-5) [HwElement](#page-20-1) can refer to a [HwType](#page-19-3)

[\[TPS\\_ECUR\\_01021\]](#page-28-4) Definition of new hardware categories [\[TPS\\_ECUR\\_01022\]](#page-29-2) Extension of existing hardware categories [\[TPS\\_ECUR\\_01023\]](#page-29-3) No redefinition of hardware attributes

[\[TPS\\_ECUR\\_01027\]](#page-29-7) No change of [isRequired](#page-28-2) value

[\[TPS\\_ECUR\\_01032\]](#page-30-2) Modeling of ECU Resource metamodel

**according to AUTOSAR Release R4.1.2**

**according to AUTOSAR Release R4.1.3**

[\[TPS\\_ECUR\\_01025\]](#page-29-5) No removal od existing enumeration literals

[\[TPS\\_ECUR\\_01016\]](#page-18-6) Definition of [HwType](#page-19-3)

[\[TPS\\_ECUR\\_01020\]](#page-20-6) Hierarchy of hardware

[\[TPS\\_ECUR\\_01024\]](#page-29-4) Extension of enumeration

[\[TPS\\_ECUR\\_01028\]](#page-29-8) No change of [Unit](#page-57-1) value [\[TPS\\_ECUR\\_01029\]](#page-29-1) Support for variant handling [\[TPS\\_ECUR\\_01030\]](#page-30-4) Documentation support [\[TPS\\_ECUR\\_01031\]](#page-27-0) Definition of attribute unit

[\[TPS\\_ECUR\\_01026\]](#page-29-6) No change of category

[\[TPS\\_ECUR\\_01034\]](#page-31-4) Category of an Ecu

No changes.

No changes.

[\[TPS\\_ECUR\\_01035\]](#page-32-4) Category of a micro-controller [\[TPS\\_ECUR\\_01036\]](#page-33-3) Category of an analog IO [\[TPS\\_ECUR\\_01037\]](#page-34-5) Category of a timer [\[TPS\\_ECUR\\_01038\]](#page-34-6) Category of a watchdog

tionTransceiver.

[\[TPS\\_ECUR\\_01015\]](#page-15-1) Support of AUTOSAR Basic Software configuration

<span id="page-52-0"></span>**C.6 Constraint and Specification Item History of this document**

<span id="page-52-1"></span>**C.7 Constraint and Specification Item History of this document**

<span id="page-52-2"></span>**C.8 Constraint and Specification Item History of this document**

<span id="page-52-3"></span>**C.9 Constraint and Specification Item History of this document**

<span id="page-52-4"></span>**C.10 Constraint and Specification Item History of this document**

<span id="page-52-5"></span>**C.11 Constraint and Specification Item History of this document**

<span id="page-52-6"></span>**C.12 Constraint and Specification Item History of this document**

53 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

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

<span id="page-53-0"></span>**D Mentioned Class Tables**

<span id="page-53-2"></span>packages of course).

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Class* **ARPackage**

*[Referrable](#page-56-0)*

*Class ARElement* (abstract)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-55-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-56-0) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, ApplicationPartition, *AutosarData*

<span id="page-53-1"></span>**Table D.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-55-0)*, *MultilanguageReferrable*,

5

54 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

ARPackages are open sets. This means that in a file based description system multiple files can be used

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*Type*, *BaseType*, BlueprintMappingSet, BswEntryRelationshipSet, BswModuleDescription, BswModule Entry, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceTo BswModuleEntryBlueprintMapping, Collection, CompuMethod, ConsistencyNeedsBlueprintSet, Constant Specification, ConstantSpecificationMappingSet, CpSoftwareCluster, CpSoftwareClusterBinaryManifest Descriptor, CpSoftwareClusterMappingSet, CpSoftwareClusterResourcePool, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, DataConstr, DataExchangePoint, Data TransformationSet, DataTypeMappingSet, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, Documentation, E2EProfileCompatibilityProps, EcucDefinitionCollection, EcucDestinationUriDefSet, EcucModuleConfigurationValues, EcucModuleDef, EcucValueCollection, End ToEndProtectionSet, EthIpProps, EthTcpIpIcmpProps, EthTcpIpProps, EvaluatedVariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, FlatMap, GeneralPurposeConnection, [Hw](#page-25-1) [Category,](#page-25-1) [HwElement,](#page-20-1) [HwType,](#page-19-3) IPSecConfigProps, IPv6ExtHeaderFilterSet, *IdsCommonElement*, Ids Design, *Implementation*, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, Life CycleInfoSet, LifeCycleStateDefinitionGroup, McFunction, McGroup, ModeDeclarationGroup, Mode DeclarationMappingSet, PhysicalDimension, PhysicalDimensionMappingSet, *PortInterface*, PortInterface MappingSet, PortPrototypeBlueprint, PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, SdgDef, SignalServiceTranslationPropsSet, SomeipSd ClientEventGroupTimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroup TimingConfig, SomeipSdServerServiceInstanceConfig, SwAddrMethod, SwAxisType, *SwComponent Type*, SwRecordLayout, SwSystemconst, SwSystemconstantValueSet, SwcBswMapping, System, SystemSignal, SystemSignalGroup, TDCpSoftwareClusterMappingSet, TcpOptionFilterSet, *Timing Extension*, TlvDataIdDefinitionSet, TransformationPropsSet, [Unit,](#page-57-1) UnitGroup, ViewMapSet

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

<span id="page-54-0"></span>**Table D.2: ARPackage**

*Note* This meta-class represents the ability to add a descriptive documentation to non identifiable elements.

*Subclasses* CyclicTiming, EventControlledTiming, [HwElementConnector,](#page-23-0) [HwPinConnector,](#page-23-1) [HwPinGroupConnector,](#page-23-2) I PduTiming, Ipv4DhcpServerConfiguration, Ipv6DhcpServerConfiguration, PncMapping, Socket Connection, *TransformationComSpecProps*, *TransformationDescription*, *TransformationISignalProps*

category CategoryString 0..1 attr The category is a keyword that specializes the semantics

5

55 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

adminData AdminData 0..1 aggr This represents the administrative data for the

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=10

describable object.

**Tags:**xml.sequenceOffset=-20

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

0..1 aggr This represents a general but brief (one paragraph)

of the Describable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particlar how the object is built or used) should go to "introduction".

attribute within the references. **Stereotypes:** atpSplitable

atp.Splitkey=referenceBase.shortLabel

arPackage [ARPackage](#page-53-1) \* aggr This represents a sub package within an ARPackage,

element PackageableElement \* aggr Elements that are part of this package

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

*Class* **ARPackage**

*Class Describable* (abstract)

desc MultiLanguageOverview Paragraph

*Base ARObject*

question is built or is used. Therefore it is a

DocumentationBlock.

**Tags:**xml.sequenceOffset=-30

4

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table D.3: Describable**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* [ARPackage,](#page-53-1) *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-55-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServerCallResult Point, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifestAddressableObject*, BinaryManifestItemDefinition, *Binary ManifestResource*, BinaryManifestResourceDefinition, BlockState, BswInternalTriggeringPoint, Bsw ModuleDependency, *BuildActionEntity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTp Node, Chapter, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *Collectable Element*, ComManagementMapping, *CommConnectorPort*, *CommunicationConnector*, *Communication Controller*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructural Element*, *CpSoftwareClusterResource*, CpSoftwareClusterResourceToApplicationPartitionMapping, Cp SoftwareClusterToEcuInstanceMapping, CpSoftwareClusterToResourceMapping, *CryptoService Mapping*, DataPrototypeGroup, DataTransformation, DependencyOnArtifact, *DiagEventDebounce Algorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibitSource, *DiagnosticRoutineSubfunction*, DltArgument, DltLogChannel, DltMessage, DoIpInterface, DoIpLogic Address, DoIpRoutingActivation, ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, Ecuc ContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumerationLiteralDef, Ecuc Query, EcucValidationCondition, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeature MapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPdu Pool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, [HwAttributeDef,](#page-28-1) [HwAttributeLiteralDef,](#page-28-3) [HwPin,](#page-22-2) [HwPinGroup,](#page-21-1) IPSecRule, IPv6ExtHeader FilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939Shared AddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, Mac MulticastGroup, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, Mode SwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *PackageableElement*, ParameterAccess, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, Port ElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSwCompositionPrototype, RptComponent, RptContainer, RptExecutable Entity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntity Group, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunication FreshnessProps, SecurityEventContextProps, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslation ElementProps, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, Sw GenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TDCpSoftwareClusterMapping, TDCp SoftwareClusterResourceMapping, TcpOptionFilterList, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger,

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

VariableAccess, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

5

56 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

*Attribute Type Mult. Kind Note*

*Class Describable* (abstract)

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-56-0)*

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-56-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-56-0"></span>**Table D.4: Identifiable**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

5

57 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**xml.sequenceOffset=-40

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

are mere design notes. **Tags:**xml.sequenceOffset=-25

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class Referrable* (abstract)

*Base ARObject*

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

0..1 aggr This specifies how the unit shall be displayed in

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=50

documents or in user interfaces of tools.The displayName corresponds to the Unit.Display in an ASAM MCD-2MC

The inverse is used for conversion from units to SI Units.

which the unit belongs to. Note that only values with units of the same physical dimensions might be converted.

4

VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *[Hw](#page-17-3) [DescriptionEntity](#page-17-3)*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, PduActivationRoutingGroup, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table D.5: Referrable**

*Note* This is a physical measurement unit. All units that might be defined should stem from SI units. In order to

x [{unit}] := y \* [{siUnit}] \* factorSiToUnit [[unit]/{siUnit}] + offsetSiToUnit [{unit}]

y {siUnit} := (x\*{unit} - offsetSiToUnit [{unit}]) / (factorSiToUnit [[unit]/{siUnit}]

*Base [ARElement](#page-53-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-55-0)*, *MultilanguageReferrable*, *Packageable*

For the calculation from SI-unit to the defined unit the factor (factorSiToUnit ) and the offset (offsetSiTo

For the calculation from a unit to SI-unit the reciprocal of the factor (factorSiToUnit ) and the negation of

file.

PhysicalDimension 0..1 ref This association represents the physical dimension to

factorSiToUnit Float 0..1 attr This is the factor for the conversion from SI Units to units.

offsetSiToUnit Float 0..1 attr This is the offset for the conversion from and to siUnits.

**Table D.6: Unit**

58 of 58 Document ID 60: AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-57-1"></span>convert one unit into another factor and offset are defined.

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-57-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

*Class Referrable* (abstract)

shortName Fragment

physical Dimension

*Class* **Unit**

*Package* M2::MSR::AsamHdo::Units

Unit ) are applied as follows:

*Element*, *[Referrable](#page-56-0)*

displayName SingleLanguageUnit Names

the offset (offsetSiToUnit ) are applied.

**Tags:**atp.recommendedPackage=Units

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*