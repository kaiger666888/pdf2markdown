• Migration of document to standard

• Addition of several Appendix

• Restructuring and further conceptual

Foundation

detailing

examples

• Initial release

**Document Title** Specification of Abstract Platform

**Document Change History**

1 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

**Document Identification No** 947

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Concept](#page-10-0) 11

[3 Abstract Platform](#page-15-0) 16

[3.1 Methodology](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.1.1 Overview](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.2 System Model](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2.1 Overview](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2.2 Root Composition](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.3 Software Component Model](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.3.1 Overview](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.3.2 Component Compositions](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [3.3.2.1 SwComponentPrototypes](#page-19-1) . . . . . . . . . . . . . . . 20 [3.3.3 Component Types](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20 [3.3.4 Connectors](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.3.5 Port Groups](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.4 Port Interfaces](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [3.4.1 Overview](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [3.4.2 Composite Interface](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [3.4.2.1 Elements of Composite Interface](#page-25-0) . . . . . . . . . . . 26

[3.5 Data Types](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [3.5.1 Overview](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [3.5.2 Properties of Data Definitions](#page-29-2) . . . . . . . . . . . . . . . . . . 30 [3.5.3 Data Type Categories](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [3.5.4 Application Data Types](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 [3.5.5 Sub-classes of ApplicationDataType](#page-35-0) . . . . . . . . . . . . . . 36 [3.5.5.1 Deferred Data Type](#page-35-1) . . . . . . . . . . . . . . . . . . . 36 [3.5.6 Type Tracing](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [3.5.6.1 Deferred Data Type](#page-37-0) . . . . . . . . . . . . . . . . . . . 38

3 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

[2.1 Background](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2 Usage](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.1 General](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.2 AUTOSAR Specific](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13 [2.3 Modeling Approach](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.3.1 Meta-Model Choice](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [2.3.2 Bottom-up vs Top-down](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [2.3.2.1 Top-down](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.3.2.2 Bottom-up](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.3.3 Meta-class selection](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . 14

[1.1 Document Structure](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Terms and Abbreviations](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Document Conventions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.4 Scope and Limitations](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

[4 Requirements](#page-39-0) 40

[A Examples](#page-40-0) 41

[B Mentioned Class Tables](#page-43-0) 44

[C History of Constraints and Specification Items](#page-49-0) 50

[to AUTOSAR Release R19-11](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . 50 [C.1.1 Added Traceables in R19-11](#page-49-2) . . . . . . . . . . . . . . . . . . 50 [C.1.2 Changed Traceables in R19-11](#page-50-0) . . . . . . . . . . . . . . . . . 51 [C.1.3 Deleted Traceables in R19-11](#page-50-1) . . . . . . . . . . . . . . . . . 51 [C.1.4 Added Constraints in R19-11](#page-50-2) . . . . . . . . . . . . . . . . . . 51 [C.1.5 Changed Constraints in R19-11](#page-51-0) . . . . . . . . . . . . . . . . 52 [C.1.6 Deleted Constraints in R19-11](#page-51-1) . . . . . . . . . . . . . . . . . 52

[to AUTOSAR Release R20-11](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . 52 [C.2.1 Added Traceables in R20-11](#page-51-3) . . . . . . . . . . . . . . . . . . 52 [C.2.2 Changed Traceables in R20-11](#page-52-0) . . . . . . . . . . . . . . . . . 53 [C.2.3 Deleted Traceables in R20-11](#page-53-0) . . . . . . . . . . . . . . . . . 54 [C.2.4 Added Constraints in R20-11](#page-53-1) . . . . . . . . . . . . . . . . . . 54 [C.2.5 Changed Constraints in R20-11](#page-53-2) . . . . . . . . . . . . . . . . 54 [C.2.6 Deleted Constraints in R20-11](#page-53-3) . . . . . . . . . . . . . . . . . 54

[C.1 Constraint and Specification Item History of this document according](#page-49-1)

[C.2 Constraint and Specification Item History of this document according](#page-51-2)

[D Splitable Elements in the Scope of this Document](#page-55-0) 56

[E Variation Points in the Scope of this Document](#page-56-0) 57

4 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

[4.1 Overview](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[A.1 System](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [A.2 Component hierarchy](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [A.3 Data type tracing](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

**References**

<span id="page-4-2"></span>[3] Meta Model

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_MMOD\_MetaModel

<span id="page-4-3"></span>[4] Generic Structure Template

<span id="page-4-4"></span>[5] Software Component Template

<span id="page-4-1"></span>[2] Virtual Functional Bus AUTOSAR\_EXP\_VFB

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_TPS\_SoftwareComponentTemplate

5 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

<span id="page-5-0"></span>**1 Introduction**

dation ([FO](#page-5-5)).

*Term/Abbre-*

*viation*

<span id="page-5-1"></span>**1.1 Document Structure**

The document is structured in the following way:

limitations in the specification and requirement tracing.

classes to realize the design of an abstract platform and...

with the spelled-out meaning of each of the abbreviations.

<span id="page-5-3"></span>AP (AUTOSAR) Adaptive Platform/Standards

<span id="page-5-4"></span>CP (AUTOSAR) Classic Platform/Standards

AA (AUTOSAR) Adaptive Application

API Application Programming Interface ASD Abstract Platform System Description

<span id="page-5-5"></span>FO (AUTOSAR) Foundation Standards GENIVI GENeva In-Vehicle Infotainment

Section [4](#page-39-0) annotation and traceability of requirements.

<span id="page-5-2"></span>**1.2 Terms and Abbreviations**

*Meaning*

ARXML AUTOSAR XML

<span id="page-5-6"></span>ECU Electrical Control Unit

This document contains the specification of the design of an AUTOSAR abstract platform ([XP](#page-6-1)). Due to the specification being abstract of the AUTOSAR adaptive platform [\(](#page-5-3) [AP](#page-5-3)) and AUTOSAR classic platform ([CP](#page-5-4)), it is released as part of the AUTOSAR foun-

Section [1](#page-5-0) (this chapter) documents the terms, abbreviations, conventions; scope and

Section [2](#page-10-0) provides a description of the big picture, sets the background reasons and motivation for the specification and usage principles for intended stakeholders. Addi-

Section [3](#page-15-0) dives into the design aspects of an *abstract platform*. The modeling is described along with constraints and requirement specifics. The sub-sections follow the main use-cases: introduction of new meta-classes and description of existing meta-

The following table contains a list of terms used in the scope of this document along

5

6 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

tionally, the general modeling approach and modeling decisions are described.

4

*Term/Abbre-*

*Meaning*

JSON JavaScript Object Notation

NVM Non Volatile Memory

<span id="page-6-9"></span>RPC Remote Procedure Call RSI REST Services Interface

<span id="page-6-4"></span>SWC Software Component

<span id="page-6-3"></span>VFB++ Abstract Platform VFB

<span id="page-6-1"></span>XP Abstract Platform

<span id="page-6-0"></span>**1.3 Document Conventions**

AUTOSAR XML Schema.

OS Operating System

IO Input/Output

<span id="page-6-6"></span>IDL Interface Description Language

<span id="page-6-5"></span>OEM Original Equipment Manufacturer

<span id="page-6-8"></span>SOA Service-Oriented Architecture

SYSML Systems Modelling Language

W3C World Wide Web Consortium XML Extensible Markup Language

<span id="page-6-7"></span>XSC Abstract Software Component

XSD XML Schema Definition

<span id="page-6-2"></span>VFB Classic/Adaptive Platform Virtual Functional Bus

**Table 1.1: Terms and Abbreviations used in the scope of this Document**

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-47-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-47-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

7 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

VISS Vehicle Information Service Specification VIWI Volkswagen Infotainment Web Interface

*viation*

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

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

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table 1.2: AUTOSAR**

8 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

**Tags:**xml.sequenceOffset=10

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

intended for example to rpresent disclaimers and legal

be violated because an incomplete model will obviously show inconsistencies.

tool.

against misconfiguration.

*Class* **AUTOSAR**

*Base ARObject*

fileInfo Comment

for implementers of AUTOSAR authoring tools.

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:**xml.globalElement=true

*Attribute Type Mult. Kind Note*

The first rows in the table have the following meaning:

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

Template, chapter Support for Traceability ([\[1\]](#page-4-0)).

<span id="page-8-0"></span>**1.4 Scope and Limitations**

the AUTOSAR Foundation.

field.

([\[1\]](#page-4-0)).

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding conventions of the standard. The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

In the AUTOSAR timeline, the [XP](#page-6-1) specification was added after the [CP](#page-5-4) and [AP](#page-5-3). It is also independent of the existing [CP](#page-5-4)/[AP](#page-5-3)s, and for that reason, it is released as part of

The [XP](#page-6-1) uses the terms: [VFB](#page-6-2) and [VFB++](#page-6-3). The AUTOSAR [VFB](#page-6-2) is conceptually described in [\[2\]](#page-4-1). While that document resides in the [CP](#page-5-4), the general principles in [\[2\]](#page-4-1) chapter "Overall mechanisms and concepts" also apply to [AP](#page-5-3) and [XP](#page-6-1). In particular the idea of a [VFB](#page-6-2) level view applies in modeling terms to the set of those meta-model artifacts [i](#page-5-6).e. components, ports, interfaces, connectors used to describe the functional inter[-](#page-5-6)

9 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

[ECU](#page-5-6) communications. This is independent of whether the platform under discussion is

An [XP](#page-6-1) [VFB++](#page-6-3) description is a purely functional design description. It is independent of

An [XP](#page-6-1) description has its technical borders. The basis of an [XP](#page-6-1) description shall be an AUTOSAR [System](#page-17-1) description. This fits together with general methodology of AUTOSAR to root the description of an AUTOSAR system in an own description, see

The scope of the [XP](#page-6-1) system description is, on [VFB](#page-6-2) level, from the outlining of the [SWC](#page-6-4) design down to the detailing of the definition of application level data types in the

See [TPS\_SWCT\_01229], [TPS\_SWCT\_01230] and [TPS\_SWCT\_01236] for details

10 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

signal based, service based or abstract.

software interfaces, see [3.5.](#page-29-0)

on application level data types.

[3.2.](#page-16-0)

topology and deployment and thus does not describe these.

The existing AUTOSAR meta-model provides a means to comprehensively design and deploy applications on [CP](#page-5-4) [ECU](#page-5-6)s and [AP](#page-5-3) Machines. Depending on the intended chosen platform for concrete deployment, the feature/function design model is (intentionally)

A system designer is drawn *a priori* into a concrete decision whether to design and deploy on [AP](#page-5-3) or [CP](#page-5-4) or indeed non-AUTOSAR platform. The design choices become

**Figure 2.1: Placement of an abstract platform**

An system designer at an early **software** design stage may not necessarily care about for example what type of concrete component shall implement the function, or, which

Rather the designer just wants to model the interaction between the functional software blocks and specify the basics: i.e. signal names, the directional flow of the data (providers/consumers) and the physical data types. Further refinement of the design

In methodology terms, this dovetails quite neatly to the whole design approach of AUTOSAR - whereby typically a staged approach to design is used. Foreseeably, this would be generally more suited to a *green-fields* or *blank-page* design methodology

<span id="page-10-2"></span><sup>1</sup>and progressing through various stages of refinement ending in a design finalization (by either in-

11 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

- in contrast to other types of design methodology, e.g. where

<span id="page-10-0"></span>**2 Concept**

<span id="page-10-1"></span>**2.1 Background**

tightly coupled to the choice of platform.

therefore biased by the intended deployment platform.

type of concrete interface provides the required data.

the supplier has very limited technical design decision.

implemented in the [OEM](#page-6-5)[1](#page-10-2)

house or external supplier)

will be done in a downstream stage, i.e. separation of concerns.

The specification aims to provide a system description of a functional model. It further allows requirement annotation and general traceability of model elements including requirements and functional elements. The abstract description may provide a higher level view of a system, to help a system designers "'step back"' from early decisions about deployment, or indeed whether to defer that decision to a downstream design

While the principal use-cases are founded for [AP](#page-5-3) and [CP](#page-5-4), it is not (by design) intended to be exclusive to those platforms. Usage with *other* automotive or non-automotive

Standardized Non-AUTOSAR systems have their own domain-specific models/[IDL](#page-6-6)s and it is not within the scope of the [XP](#page-6-1) to try to determine what these domain-specific models/[IDL](#page-6-6)s are - or indeed, whether they should be accommodated in the scope of the [XP](#page-6-1). Rather, the intention is that through domain-specific tooling some form of model-to-model translation/derivation can be done from an [XP](#page-6-1) description to a non-

<span id="page-11-2"></span>**Figure 2.2: General relationship between abstract and concrete level standards**

12 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

domains should also be possible as shown in Figure [2.2.](#page-11-2)

<span id="page-11-0"></span>**2.2 Usage**

<span id="page-11-1"></span>**2.2.1 General**

stage or to a supplier(s).

AUTOSAR model.

.

There is not a *hard* modeling dependency between an [XP](#page-6-1) and a [AP](#page-5-3)/[CP](#page-5-4) platform view in the sense that the concrete level depends on the abstract. The methodological approach does not forbid a system designer bypassing entirely an [XP](#page-6-1) model and de-

Nevertheless, with the support of tooling and tracing, it should be similarly entirely

An example scenario is shown in Figure [2.3.](#page-12-4) An abstract platform model with several levels of compositions of [XSC](#page-6-7)s of different flavors, is derived to parallel [AP](#page-5-3)/[CP](#page-5-4) models. In this case a split of the [XP](#page-6-1) model is shown, but in general, any number of permutations

<span id="page-12-4"></span>**Figure 2.3: Relationship between AUTOSAR Abstract, Classic and Adaptive models**

If the goal is to allow an abstract design, it could be argued that the chosen M2 model should also be abstract (of AUTOSAR). However, while the abstract design should be open to designers of *non-AUTOSAR platform*s to utilize, the primary focus is usage

For that reason, the argumentation of using the AUTOSAR Meta-Model [\[3\]](#page-4-2) as the basis for the M2 level modeling approach is solidified. The [XP](#page-6-1) is designed using the AUTOSAR meta-model, but should not restrict usage of abstract designs to AUTOSAR.

13 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

signing only in an [AP](#page-5-3)/[CP](#page-5-4) model to achieve the desired result[2](#page-12-3)

could be possible include a full derivation to either platform.

possible to create an [XP](#page-6-1) out of an [AP](#page-5-3)/[CP](#page-5-4) description.

<span id="page-12-0"></span>**2.2.2 AUTOSAR Specific**

<span id="page-12-1"></span>**2.3 Modeling Approach**

within the AUTOSAR domain i.e. [AP](#page-5-3)/[CP](#page-5-4).

<span id="page-12-2"></span>**2.3.1 Meta-Model Choice**

<span id="page-12-3"></span><sup>2</sup>backwards compatibility

<span id="page-13-0"></span>**2.3.2 Bottom-up vs Top-down**

Support::Documentation Block"'.

<span id="page-13-1"></span>**2.3.2.1 Top-down**

of a new concrete model.

<span id="page-13-2"></span>**2.3.2.2 Bottom-up**

an [XP](#page-6-1) description.

<span id="page-13-3"></span>**2.3.3 Meta-class selection**

classes or re-design new meta-classes.

define this.

platforms.

Based on the assumption of the meta-model choice in [2.3.1,](#page-12-2) the next point is how to approach the creation of an abstract platform model. In very general terms, there are two possible approaches: bottom-up and top-down. Note: AUTOSAR supports tracing between models with dedicated meta-model artifacts in [\[4\]](#page-4-3) chapter "'Documentation

If an [XP](#page-6-1) model is created top-down, the [VFB++](#page-6-3) functional interactions are modeled using a *green fields* approach - this abstract model is then traced through to the creation

If the concrete model shall be an AUTOSAR model this involves deriving the [VFB++](#page-6-3) view to the [VFB](#page-6-2) view in the respective [AP](#page-5-3)/[CP](#page-5-4). If the concrete model is a non-AUTOSAR

While this approach offers more freedom to design, there is a risk of specifying an [XP](#page-6-1) which, in the end, is too distant from the needs of the existing platforms. The more

If an [XP](#page-6-1) model is created by bottom-up, an existing concrete platform model is taken as the basis for the content. This in practice means that this form of [XP](#page-6-1) description is immediately *more* valid than the former approach because it already has a basis in a concrete platform model. This approach would also allow for an automated creation of

If the concrete model is an [AP](#page-5-3) and [CP](#page-5-4) model, the existing [VFB](#page-6-2) view in the [AP](#page-5-3)/[CP](#page-5-4) platforms should be abstracted upstream to create the [XP](#page-6-1) [VFB++](#page-6-3) model. If the concrete model is a non-AUTOSAR model it is in the domain of the non-AUTOSAR model to

With this approach, the [XP](#page-6-1) design is better guaranteed to fit well with the existing

Having decided on the general approach for the design of the [XP](#page-6-1), the next question is which approach to use regarding meta-class selection, i.e. re-use existing meta-

14 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

model it is in the domain of the non-AUTOSAR model to define this.

likely approach therefore is to favor the bottom-up method.

While the [AP](#page-5-3) and [CP](#page-5-4) are based on different architecture principles, they mostly share the same modeling principles on [VFB](#page-6-2) level and thus the [VFB](#page-6-2) modeling. The approach is therefore to examine the [VFB](#page-6-2) level model in both platforms as a primary basis and

The existing AUTOSAR meta-model, especially the specification of the AUTOSAR Software-Component Template [\[5\]](#page-4-4) already provides a good basis to comprehensively design a software component model. The principles therein may also be found in other

It may be that any given identical meta-class may be used in any of the [XP](#page-6-1), [AP](#page-5-3) or [CP](#page-5-4) platforms. This approach is similar to that used when designing the [AP](#page-5-3) meta-model, and similarly, it is necessary to either extend meta-classes with [XP](#page-6-1) specifics and con-

15 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

the non-AUTOSAR platforms as a secondary basis.

more generic non-AUTOSAR component models.

strain them to the [XP](#page-6-1) ([TPS\_GST\_00372]).

<span id="page-15-0"></span>**3 Abstract Platform**

model as the basis for modeling.c*()*

[CP](#page-5-4)/[AP](#page-5-3) in an [XP](#page-6-1)) however, is allowed.

explanation of tagging.

other platforms.c*()*

platform is agnostic of deployment aspects.c*()*

An abstract platform system description provides the possibility to achieve a higherlevel software view on the system. An architect can decide during design time which type of downstream AUTOSAR system description to use. A level of architectural freedom through abstraction is attained by formally describing the functional interactions on a *component model* level, but without fixing details of any downstream implementation

<span id="page-15-4"></span>**[TPS\_APSD\_01000]**{DRAFT} **Principle of an abstract platform system description** dAn abstract platform system description allows a platform independent specifica-

<span id="page-15-5"></span>**[TPS\_APSD\_01001]**{DRAFT} **VFB level modeling of an abstract platform** dAn abstract platform description uses those VFB level elements in the AUTOSAR meta-

<span id="page-15-6"></span>**[TPS\_APSD\_01002]**{DRAFT} **Agnosticism of deployment aspects** dAn abstract

AUTOSAR [CP](#page-5-4)/[AP](#page-5-3) models are still the basis for platform specific software design and should remain independent of an [XP](#page-6-1). To preserve the separation of concerns, it should be avoided that AUTOSAR [CP](#page-5-4)/[AP](#page-5-3) models use [XP](#page-6-1) artifacts. The inverse case (usage of

This is enforced by utilizing the tagging mechanism to place platform specific restrictions on those [XP](#page-6-1) artifacts to exclude their visibility in [CP](#page-5-4)/[AP](#page-5-3) models. Refer to [TPS\_- GST\_00372] in [\[4\]](#page-4-3) chapter "'Usage of UML in AUTOSAR Templates::UML Tags"' for an

<span id="page-15-7"></span>**[TPS\_APSD\_01035]**{DRAFT} **Placement of an abstract platform model** dAn ab-

<span id="page-15-3"></span>**[TPS\_APSD\_01003]**{DRAFT} **Exclusion of abstract platform artifacts to an AUTOSAR concrete platform** dThe abstract platform uses the AUTOSAR mmt.RestrictToStandards tag to exclude abstract platform meta-model artifacts from

16 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

stract platform model is wholly independent of concrete platform models.c*()*

tion of the functional interactions of inter-connected software components.c*()*

<span id="page-15-1"></span>**3.1 Methodology**

<span id="page-15-2"></span>**3.1.1 Overview**

platform.

**Figure 3.1: Abstract Platform System Description in Methodology**

As per existing system descriptions in [AP](#page-5-3) and [CP](#page-5-4), an [XP](#page-6-1) needs its own system description to distinguish [XP](#page-6-1) content from other types of system descriptions/extracts. The basis for all AUTOSAR system descriptions/extracts is the meta-class [System](#page-17-1) and as with other AUTOSAR system descriptions, the [category](#page-46-0) shall be used to identify the

<span id="page-16-2"></span>**[TPS\_APSD\_01004]**{DRAFT} **System [category](#page-46-0) for a system description with Abstract Platform content** dThe [System](#page-17-1) element that contains design artifacts that

17 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

are relevant for an Abstract Platform shall have the [category](#page-46-0):

• ABSTRACT\_PLATFORM\_SYSTEM\_DESCRIPTION.

See [A.1](#page-40-1) for an example ARXML listing.

<span id="page-16-0"></span>**3.2 System Model**

<span id="page-16-1"></span>**3.2.1 Overview**

content.

c*()*

ARElement AtpStructureElement

 

AtpPrototype Identifiable

---

\$%&'-

 ! -"#

"")" )

" ( )

SwComponentType

{redefines atpType}

**Figure 3.2: Modeling of an Abstract Platform [System](#page-17-1)**

As with other types of [System](#page-17-1)s in [AP](#page-5-3) and [CP](#page-5-4), the [RootSwCompositionProto](#page-18-2)[type](#page-18-2) in an [XP](#page-6-1) references a [CompositionSwComponentType](#page-21-0) as the root composition. With reference to [\[TPS\\_APSD\\_01019\]](#page-19-3), this has the semantics of just a plain old

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *PackageableElement*, *[Referrable](#page-47-2)*

**Tags:**

5

18 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

Point.shortLabel

vh.latestBindingTime=postBuild

atp.Splitkey=mapping.shortName, mapping.variation

mapping SystemMapping \* aggr **Stereotypes:** atpSplitable; atpVariation

System

RootSwCompositionPrototype

«atpVariation,atpSplitable»

CompositionSwComponentType

«isOfType»

1

+ systemVersion: RevisionLabelString

+rootSoftwareComposition 0..1

+softwareComposition

<span id="page-17-0"></span>**3.2.2 Root Composition**

composition.

<span id="page-17-1"></span>*Class* **System**

*Package* M2::AUTOSARTemplates::SystemTemplate

*Attribute Type Mult. Kind Note*

*Note* The top level element of the Abstract Platform System Description. **Tags:**atp.recommendedPackage=Systems

-

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

1 tref We assume that there is exactly one top-level composition

**Stereotypes:** isOfType

that includes all Component instances of the system

all software components in the System in a hierarchical

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

4

<span id="page-18-2"></span>**Table 3.1: System**

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within a

software composition will often contain empty compositions which represent subsystems.

**Table 3.2: RootSwCompositionPrototype**

The [XP](#page-6-1) software component model follows generally the aspects laid out in [\[5\]](#page-4-4) chapter "'Overview::Software Components..."'. The principles of reusability of [SWC](#page-6-4)s and the type-prototype pattern are applicable in an [XP](#page-6-1), albeit in most cases, with a more restrictive view than the concrete platforms. An example of this more restrictive view is

Another feature taken over from [\[5\]](#page-4-4) is the ability to specify a hierarchy of [SWC](#page-6-4)s of arbitrary complexity. In contrast to the [CP](#page-5-4) software component model which specifies precise atomic [SWC](#page-6-4) types with precise use cases in mind; the [XP](#page-6-1) relaxes this kind of

19 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

systemVersion RevisionLabelString 1 attr Version number of the System Description.

This may for example be a more or less complete VFB++ description.

Prototypes, PortInterfaces, VariableDataPrototypes, etc.).

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *[Referrable](#page-47-2)*

structure.

Therefore the RootSwComposition will only occasionally contain all atomic software components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port

**Tags:**

*Class* **System**

[RootSwComposition](#page-18-2)

[Prototype](#page-18-2)

*Class* **RootSwCompositionPrototype**

given System.

[CompositionSw](#page-21-0) [ComponentType](#page-21-0)

<span id="page-18-0"></span>**3.3 Software Component Model**

in the permitted types of software components shown later.

precision and targets a more generic typing of [SWC](#page-6-4)s.

*Package* M2::AUTOSARTemplates::SystemTemplate

*Attribute Type Mult. Kind Note*

rootSoftware Composition

software Composition

<span id="page-18-1"></span>**3.3.1 Overview**

The [XP](#page-6-1) [SWC](#page-6-4) model allows a component design which does not force any intended downstream usage to the designer, but nevertheless allows a limited set of indicators

This [\[TPS\\_APSD\\_01006\]](#page-19-4) is no different than in [AP](#page-5-3) and [CP](#page-5-4) which handle encapsulation of [SWC](#page-6-4)s the same. The modeling principles of compositions and encapsulation are suitably explained in [\[5\]](#page-4-4) chapters "'Composition::Overview"' and "'Composi-

<span id="page-19-4"></span>**[TPS\_APSD\_01006]**{DRAFT} **Recursive component definition in an abstract platform** dAn abstract component design allows recursive depth-wise definition of compo-

The meta-class [CompositionSwComponentType](#page-21-0) aggregates [SwComponentPro](#page-21-1)[totype](#page-21-1) in the role [component](#page-21-2) which facilitates the modeling of an arbitrary nesting of components of [SwComponentType](#page-21-3)s. However, the [XP](#page-6-1) only utilizes [Composition-](#page-21-0)

<span id="page-19-3"></span>**[TPS\_APSD\_01019]**{DRAFT} **Typing of [SwComponentPrototype](#page-21-1)s used in a [CompositionSwComponentType](#page-21-0) in an abstract platform** dThe [SwComponent-](#page-21-1)[Prototype](#page-21-1).[type](#page-21-4) aggregated in a [CompositionSwComponentType](#page-21-0) shall be [Com-](#page-21-0)

In an [XP](#page-6-1), an designer should have the freedom to design a [VFB++](#page-6-3) hierarchical [SWC](#page-6-4) model in a rather free-floating manner. The [SWC](#page-6-4)s can be described by utilizing a subset

The approach is to allow a modeling of a generic type of component, [Composition-](#page-21-0)[SwComponentType](#page-21-0) as the generic component type. In other words, an abstract platform component is not bound to a specific use case. The [CompositionSwCompo](#page-21-0)[nentType](#page-21-0) inherits from the [category](#page-46-0) attribute from [Identifiable](#page-45-0) which means it can be assigned a subset of a [category](#page-46-0)s to specify the functional intent of the

20 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

tion::SwComponentPrototype"' and do not need to be further detailed here.

[\[TPS\\_APSD\\_01005\]](#page-20-0) to identify the intended usage of the component.

<span id="page-19-0"></span>**3.3.2 Component Compositions**

<span id="page-19-1"></span>**3.3.2.1 SwComponentPrototypes**

<span id="page-19-2"></span>**3.3.3 Component Types**

of intended component types.

component.

[SwComponentType](#page-21-0)s as the contained [type](#page-21-4).

[positionSwComponentType](#page-21-0) in an abstract platform.c*()*

nents.c*()*

ARElement AtpBlueprint AtpBlueprintable AtpType

AtpBlueprintable AtpPrototype PortPrototype

+port 0..\*

SwComponentType

«atpVariation» «atpVariation,atpSplitable»

«atpVariation» +outerPort 0..\*

AtpStructureElement Identifiable PortGroup

«instanceRef»

+innerGroup 0..\*

+portGroup 0..\*

AtpPrototype SwComponentPrototype

AtpStructureElement SwConnector

stricted depending on the intent.

[tionSwComponentType](#page-21-0).c*()*

<span id="page-20-2"></span>• [XP\\_COMPONENT\\_APPLICATION](#page-20-2)

the [category](#page-46-0) set to:

ware component.c*()*

c*()*

component type.

+component 0..\*

«atpVariation,atpSplitable»

+connector \* «atpVariation,atpSplitable»

CompositionSwComponentType

«isOfType»

+type 0..1 {redefines atpType}

-

**Figure 3.3: Modeling of Abstract Platform Components**

Since [CompositionSwComponentType](#page-21-0) is used in this way instead of a designated [AtomicSwComponentType](#page-44-0), it means [CompositionSwComponentType](#page-21-0) is used all the way down the component hierarchy tree. To distinguish between the cases where a [CompositionSwComponentType](#page-21-0) is designated as an actual plain composite software component, or as a 'quasi' atomic software component the [category](#page-46-0) is re-

Without [\[constr\\_6803\]](#page-20-1), it is very arbitrary how to trace the usage of a component between an [XP](#page-6-1) and a concrete platform - foreseeably the abstract component could only be derived by default to say an arbitrary representation in a downstream platform and it would be a pure manual step and not allow for any future automation. Usage of the [category](#page-46-0) should therefore allow an architect to specify some finer detailing of the

<span id="page-20-0"></span>**[TPS\_APSD\_01005]**{DRAFT} **Identification of component types in an abstract platform** dThe abstract platform uses the [category](#page-46-0) of the [CompositionSwCom](#page-21-0)[ponentType](#page-21-0) as a means to optionally identify the intended usage of the [Composi-](#page-21-0)

<span id="page-20-1"></span>**[constr\_6803]**{DRAFT} **Standarized values of [CompositionSwCom](#page-21-0)[ponentType](#page-21-0).[category](#page-46-0)** dIn a [System](#page-17-1) with the [category](#page-46-0) set to AB-STRACT\_PLATFORM\_SYSTEM\_DESCRIPTION, any [CompositionSwComponent-](#page-21-0)[Type](#page-21-0) which is referenced by a [SwComponentPrototype](#page-21-1) in the role [type](#page-21-4) shall have

<span id="page-20-3"></span>**[TPS\_APSD\_01020]**{DRAFT} **Semantics of a [CompositionSwComponentType](#page-21-0) of [category](#page-46-0) XP\_COMPONENT\_APPLICATION** dA composition of [category](#page-46-0) XP\_COMPONENT\_APPLICATION in an abstract platform represents an application soft-

21 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

See [A.2](#page-40-2) for an example ARXML listing.

*Class* **CompositionSwComponentType**

component [SwComponent](#page-21-1)

<span id="page-21-2"></span>[Prototype](#page-21-1)

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

<span id="page-21-4"></span>type [SwComponentType](#page-21-3) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *[Referrable](#page-47-2)*

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

structures of software-components can be created. **Tags:**atp.recommendedPackage=SwComponentTypes

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by Sw

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

<span id="page-21-1"></span>**Table 3.3: CompositionSwComponentType**

<span id="page-21-3"></span>**Table 3.4: SwComponentPrototype**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *PackageableElement*, *[Referrable](#page-47-2) Subclasses [AtomicSwComponentType](#page-44-0)*, [CompositionSwComponentType,](#page-21-0) ParameterSwComponentType

5

22 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

*[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *PackageableElement*, *[Referrable](#page-47-2)*, *[SwComponentType](#page-21-3)*

**Tags:**

**Tags:**

Point.shortLabel

**Stereotypes:** isOfType

ComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means hierarchical

<span id="page-21-0"></span>\* aggr **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

Details are refined by subclasses.

vh.latestBindingTime=postBuild

Point.shortLabel

atp.Splitkey=component.shortName, component.variation

connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType.

The aggregation of SwConnectors is subject to variability

atp.Splitkey=connector.shortName, connector.variation

with the purpose to support variant data flow. **Stereotypes:** atpSplitable; atpVariation

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

4

Type can communicate.

**Stereotypes:** atpVariation

xml.sequenceOffset=-10

PortPrototypes.

**Tags:**

Label

**Tags:**

**Table 3.5: SwComponentType**

While support for modeling of port connectors in an [XP](#page-6-1) entirely makes sense for certain downstream architectures, in others it doesn't. Especially for [SOA](#page-6-8) based platforms it can be argued that they are superfluous - [SOA](#page-6-8) middlewares typically only create the "'connection"' when the provided service is "'found"' during run time after the other side

<span id="page-22-2"></span>**[TPS\_APSD\_01012]**{DRAFT} **Modeling of connectors in an abstract platform** dThe [XP](#page-6-1) allows modeling of connectors, but defers their concrete application to a down-

In other words, the [XP](#page-6-1) is agnostic of the concrete platform, but to facilitate a usage of connectors in a concrete platform where they have real semantics, it does not prohibit

The [XP](#page-6-1) therefore takes over the modeling of connectors from [\[5\]](#page-4-4) chapter

Port grouping is fairly standard in component models, though it is really at the discretion of the model itself what the semantic meaning of a port group is. Several scenarios are possible such as limiting inclusion of discrete ports in discrete groups or allowing discrete ports to be mapped into different groups. Some models define an abstract

23 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

port [PortPrototype](#page-47-0) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

*Class SwComponentType* (abstract)

SwComponent Documentation

swComponent Documentation

<span id="page-22-0"></span>**3.3.4 Connectors**

has initiated a search.

stream platform.c*()*

<span id="page-22-1"></span>**3.3.5 Port Groups**

"'Overview::Composition::Connectors"'.

their use.

port group as being a composition which may be further decomposed in a downstream

<span id="page-23-3"></span>**[TPS\_APSD\_01009]**{DRAFT} **Grouping of ports in an abstract platform** dAssigning discrete ports to zero or more port groups shall be possible in an abstract

The [XP](#page-6-1) follows the same general principles laid down in [\[5\]](#page-4-4) chapter "'Overview::Port Interface..."'. The [XP](#page-6-1) restricts the model to disallow that the same port is read/write.

<span id="page-23-2"></span>**[TPS\_APSD\_01007]**{DRAFT} **Prototyping of ports in an abstract platform** dAn ab-

24 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

stract platform port is either in the role of requirer or provider but not both.c*()*

platform.

platform.c*()*

<span id="page-23-0"></span>**3.4 Port Interfaces**

<span id="page-23-1"></span>**3.4.1 Overview**

 -

ARElement AtpBlueprint AtpBlueprintable AtpType

> ---

-

AtpBlueprintable AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

0..1 {redefines atpType}

«isOfType»

+requiredInterface

**Figure 3.4: Modeling of Abstract Platform Ports**

The [XP](#page-6-1) does not mandate for specific types of [PortInterface](#page-27-0)s. Whereas in [CP](#page-5-4)/[AP](#page-5-3), the respective [VFB](#page-6-2) models in each, specify specific types of [PortInterface](#page-27-0)s for an intended functional usage, e.g.: [AP](#page-5-3) ServiceInterface is intended for a [SOA](#page-6-8) based

The [XP](#page-6-1) does allow to provide some further semantics to a [CompositeInterface](#page-27-1) to indicate an intended usage for a certain port via [CompositeInterface](#page-27-1).[category](#page-46-0). This serves as a hint which may be optionally considered when deriving (if it has a

25 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

deployment, the [XP](#page-6-1) opts for an interface type which could be applied generically.

SwComponentType

PortPrototype

+port 0..\* «atpVariation,atpSplitable»

AbstractProvidedPortPrototype AbstractRequiredPortPrototype

PPortPrototype RPortPrototype

«isOfType»

0..1 {redefines atpType}

+providedInterface

<span id="page-24-0"></span>**3.4.2 Composite Interface**

PortInterface

CompositeInterface

semantical meaning on the downstream platform), even though the [CompositeIn](#page-27-1)[terface](#page-27-1) itself does convey anything relating to the functional usage or underlying

<span id="page-25-4"></span>**[TPS\_APSD\_01008]**{DRAFT} **Generic typing of interfaces in an abstract platform** dThe abstract platform does not semantically bind types of [PortInterface](#page-27-0)s to a

<span id="page-25-1"></span>**[TPS\_APSD\_01010]**{DRAFT} **Agnosticism of abstract platform interfaces to middleware deployments** dAn abstract platform interface is agnostic of both architecture

<span id="page-25-5"></span>**[TPS\_APSD\_01022]**{DRAFT} **Semantics of a [CompositeInterface](#page-27-1)** dA [Compos](#page-27-1)[iteInterface](#page-27-1) inherits from a [PortInterface](#page-27-0) and provides an functionally agnostic [PortInterface](#page-27-0) type to allow data exchange between [PortPrototype](#page-47-0)s.c*()*

<span id="page-25-2"></span>**[constr\_6807]**{DRAFT} **Exclusivity of a [CompositeInterface](#page-27-1) to an Abstract Platform** dA [CompositeInterface](#page-27-1) shall not type a [PortPrototype](#page-47-0) unless the [category](#page-46-0) of the [System](#page-17-1) is ABSTRACT\_PLATFORM\_SYSTEM\_DESCRIPTION.c*()*

The make-up of a [CompositeInterface](#page-27-1) borrows from the approach taken in the [AP](#page-5-3) ServiceInterface to allow flexibility as to the choice of how data is exchanged.[1](#page-25-3)

It is possible that a downstream platform only supports atomic interface types, in this case, during derivation, the individual elements of a [CompositeInterface](#page-27-1) must be mapped to discrete atomic interfaces. Obviously, this may have an impact on ports which would then need to be created or alternatively some facade pattern employed.

<span id="page-25-6"></span>**[TPS\_APSD\_01023]**{DRAFT} **Elements of a [CompositeInterface](#page-27-1)** dA [Compos-](#page-27-1)

<span id="page-25-7"></span>**[TPS\_APSD\_01024]**{DRAFT} **Semantics of a [CompositeInterface](#page-27-1).[command](#page-28-1)** dA [command](#page-28-1) is a [RPC](#page-6-9) with optional function arguments, called by the requirer and exe-

<span id="page-25-3"></span><sup>1</sup>An alternative approach to a [CompositeInterface](#page-27-1) could be to use [CP](#page-5-4) style atomic interfaces (a singular message exchange element). However, the aggregation of singular exchange elements in a

26 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

The rationale for [\[constr\\_6807\]](#page-25-2) is grounded in [\[TPS\\_APSD\\_01003\]](#page-15-3).

[iteInterface](#page-27-1) allows the following forms of data exchange:

• a [ClientServerOperation](#page-28-0) aggregated in the role [command](#page-28-1).

• a [VariableDataPrototype](#page-28-2) aggregated in the role [indication](#page-28-3).

signaling architecture between ports [\[TPS\\_APSD\\_01010\]](#page-25-1).

particular functional usage.c*()*

and any middleware deployment options.c*()*

<span id="page-25-0"></span>**3.4.2.1 Elements of Composite Interface**

cuted on the side of the provider.c*()*

[CompositeInterface](#page-27-1) offers more flexibility.

c*()*

<span id="page-26-5"></span>**[TPS\_APSD\_01025]**{DRAFT} **Semantics of a [CompositeInterface](#page-27-1).[indica](#page-28-3)[tion](#page-28-3)** dA [indication](#page-28-3) is a plain block of data that shall be updated (indicated) by

<span id="page-26-4"></span>**[constr\_6806]**{DRAFT} **Standarized values of [CompositeInterface](#page-27-1).[category](#page-46-0)**

<span id="page-26-6"></span>**[TPS\_APSD\_01026]**{DRAFT} **Semantics of a [CompositeInterface](#page-27-1) of [cat](#page-46-0)[egory](#page-46-0) XP\_PORT\_CTRL\_SECURITY** dA [CompositeInterface](#page-27-1) of [category](#page-46-0) XP\_PORT\_CTRL\_SECURITY represents a control port to a security entity: e.g. a cryp-

<span id="page-26-7"></span>**[TPS\_APSD\_01027]**{DRAFT} **Semantics of a [CompositeInterface](#page-27-1) of [cat](#page-46-0)[egory](#page-46-0) XP\_PORT\_CTRL\_TIMESYNC** dA [CompositeInterface](#page-27-1) of [category](#page-46-0) XP\_PORT\_CTRL\_TIMESYNC represents a control port to a time synchronization entity:

<span id="page-26-8"></span><span id="page-26-2"></span>**[TPS\_APSD\_01028]**{DRAFT} **Semantics of a [CompositeInterface](#page-27-1) of [cat](#page-46-0)[egory](#page-46-0) XP\_PORT\_DATA\_STORAGE** dA [CompositeInterface](#page-27-1) of [category](#page-46-0) XP\_DATA\_CTRL\_STORAGE represents a port to a storage entity used to hold persistent data: e.g. [AP](#page-5-3) PersistencyInterface or [CP](#page-5-4) NvDataInterface.c*()*

<span id="page-26-9"></span>**[TPS\_APSD\_01029]**{DRAFT} **Semantics of a [CompositeInterface](#page-27-1) of [cat](#page-46-0)[egory](#page-46-0) XP\_PORT\_DATA\_APPLICATION** dA [CompositeInterface](#page-27-1) of [category](#page-46-0) XP\_PORT\_DATA\_APPLICATION represents a general application data port: e.g. an

27 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

dThe [category](#page-46-0) of a [CompositeInterface](#page-27-1) can be set to either:

the provider.c*()*

c*()*

• [XP\\_PORT\\_CTRL\\_SECURITY](#page-26-0)

• [XP\\_PORT\\_CTRL\\_TIMESYNC](#page-26-1)

• [XP\\_PORT\\_DATA\\_STORAGE](#page-26-2)

tographic or authentication entity.c*()*

<span id="page-26-3"></span>[AP](#page-5-3) ServiceInterface.c*()*

<span id="page-26-1"></span>e.g. [AP](#page-5-3) TimeSynchronizationInterface.c*()*

<span id="page-26-0"></span>• [XP\\_PORT\\_DATA\\_APPLICATION](#page-26-3)

PortInterface

ARElement AtpType

{redefines atpType}

DataPrototype

AutosarDataType

AutosarDataPrototype

«isOfType» +type 0..1

CompositeInterface

«atpVariation»

 -

 

 -

 -

VariableDataPrototype AtpStructureElement

ArgumentDataPrototype

<span id="page-27-0"></span>**Figure 3.5: Modeling of Abstract Platform interfaces**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *PackageableElement*, *[Referrable](#page-47-2) Subclasses* ClientServerInterface, [CompositeInterface,](#page-27-1) *DataInterface*, ModeSwitchInterface, TriggerInterface

<span id="page-27-1"></span>**Table 3.6: PortInterface**

*Note* This represents the ability to define a PortInterface that consists of a composition of commands and

5

28 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

+indication 0..\*

Identifiable

--- 

--

-

-

 !-

ClientServerOperation

«atpVariation»

+command 0..\*

+argument \* {ordered} «atpVariation»

*Class PortInterface* (abstract)

*Class* **CompositeInterface**

indications. **Tags:**

atp.Status=draft

+ direction: ArgumentDirectionEnum [0..1]

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AbstractPlatform

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

atp.recommendedPackage=CompositeInterfaces

calls (with optional data arguments) defined in the context

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

**Tags:**vh.latestBindingTime=blueprintDerivationTime

optional data argument) defined in the context of an

of an ApplicationInterface. **Stereotypes:** atpVariation

4

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *PackageableElement*, *[PortInterface](#page-27-0)*, *[Referrable](#page-47-2)*

<span id="page-28-1"></span>command [ClientServerOperation](#page-28-0) \* aggr This represents the collection of commands or function

<span id="page-28-3"></span>indication [VariableDataPrototype](#page-28-2) \* aggr This represents the collection of indication or events (with

<span id="page-28-0"></span>**Table 3.7: CompositeInterface**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*,

[ArgumentDataPrototype](#page-28-4) \* aggr An argument of this ClientServerOperation

<span id="page-28-2"></span>**Table 3.8: ClientServerOperation**

*Note* A VariableDataPrototype is used to contain arbitrary values in a software component. In particular, the

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-45-0)*, *[Multilanguage](#page-47-1)*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table 3.9: VariableDataPrototype**

*Note* An argument of an operation, much like a data element, but also carries direction information and is

<span id="page-28-4"></span>5

29 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

**Tags:**

**Tags:**

atp.Status=draft

ApplicationInterface. **Stereotypes:** atpVariation

**Stereotypes:** atpVariation

atp.Status=draft

*Class* **CompositeInterface**

*Class* **ClientServerOperation**

*Class* **VariableDataPrototype**

*Class* **ArgumentDataPrototype**

*[Referrable](#page-47-1)*, *[Referrable](#page-47-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

owned by a particular ClientServerOperation.

argument (ordered)

*[Referrable](#page-47-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Note* A remote procedure call declared within the scope of the current interface.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

value of a VariableDataPrototype is likely to change over its lifetime.

4

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-45-0)*, *[Multilanguage](#page-47-1)*

**Table 3.10: ArgumentDataPrototype**

The [XP](#page-6-1) *partially* takes over the AUTOSAR data typing model and principles defined in [\[5\]](#page-4-4) chapter "'Data Description"'. With reference to [TPS\_SWCT\_01229] and the table "'Abstraction Levels for Describing Data", only the *Application Data Level* shall

The [XP](#page-6-1) is concerned with a modeling of high-level data types and attributes of data types like the physical meaning of a data type. [XP](#page-6-1) data types are not concerned with implementation or platform level data types; it is expected that these are fully in the

<span id="page-29-4"></span>**[TPS\_APSD\_01014]**{DRAFT} **Allowed data types in an abstract platform** dThe ab-

<span id="page-29-3"></span>**[TPS\_APSD\_01013]**{DRAFT} **Usage of application level data types** dData typing in

<span id="page-29-5"></span>**[TPS\_APSD\_01030]**{DRAFT} **Exclusion of implementation level data types** dThe abstract platform does not support modeling of implementation level data types.c*()*

The properties of data definitions from [\[5\]](#page-4-4) chapter "'Data Description::Properties of [D](#page-46-0)ata Definitions"' also apply in [XP](#page-6-1). However, due to the reduced subset of supported

30 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

the abstract platform uses the AUTOSAR application level data types.c*()*

stract platform allows deferral of data typing or data typing using:

• integrals in the form of [category](#page-46-0)=[VALUE](#page-32-0)

• arrays in the form of [category](#page-46-0)=[ARRAY](#page-32-2)

<span id="page-29-2"></span>**3.5.2 Properties of Data Definitions**

• strings in the form of [category](#page-46-0)=[STRING](#page-32-3)

• booleans in the form of [category](#page-46-0)=[BOOLEAN](#page-32-4)

• structures in the form of [category](#page-46-0)=[STRUCTURE](#page-32-1)

0..1 attr This attribute specifies the direction of the argument

prototype.

*Class* **ArgumentDataPrototype**

direction ArgumentDirection Enum

domain of a concrete platform.

<span id="page-29-0"></span>**3.5 Data Types**

<span id="page-29-1"></span>**3.5.1 Overview**

be used.

c*()*

*[Referrable](#page-47-1)*, *[Referrable](#page-47-2)*

*Attribute Type Mult. Kind Note*

**per Category**

[category](#page-46-0)s of [ApplicationDataType](#page-33-0)s (see [3.5.3\)](#page-31-0), the list of [SwDataDefProps](#page-31-1)

The semantical meaning of those attributes defined in Table [3.11](#page-30-0) is specified in [\[5\]](#page-4-4)

<span id="page-30-2"></span>**[constr\_6812]**{DRAFT} **[SwDataDefProps](#page-31-1) applicable to [ApplicationDataType](#page-33-0)s exclusive to the abstract platform** dA complete list of the allowed [SwDataDefProps](#page-31-1) attributes and their multiplicities which are allowed for a given [category](#page-46-0) is shown in

**[ApplicationDataType](#page-33-0)**

**[ApplicationDeferredDataType](#page-36-1)**

**[ApplicationRecordElement](#page-43-1)**

**[ApplicationArrayElement](#page-43-2)**

**[VALUE](#page-32-0)**

**[STRUCTURE](#page-32-1)**

**[ARRAY](#page-32-2)**

**[STRING](#page-32-3)**

**[BOOLEAN](#page-32-4)**

chapter "'Data Description::Elements used in Properties of Data Definitions"'.

<span id="page-30-0"></span>**Attributes of SwDataDefProps Root Elem. Attribute Existence**

**[annotation](#page-31-2)** x x x x \* \* \* \* \* **[compuMethod](#page-31-3)** x 0..1 0..1 **[dataConstr](#page-31-4).[dataConstrRule](#page-45-1).[physConstrs](#page-45-2)** x x x 0..1 0..1 0..1 **[dataConstr](#page-31-4).[dataConstrRule](#page-45-1).[internalConstrs](#page-45-3)** x x x d/c[2](#page-30-1) d/c d/c **[displayFormat](#page-31-5)** x x x 0..1 0..1 0..1 0..1 **[invalidValue](#page-31-6)** x 0..1 0..1 0..1 **[swTextProps](#page-31-7)** x 1 **[unit](#page-31-8)** x 0..1 0..1 0..1

**[ApplicationRecordElement](#page-43-1)** <sup>x</sup> <sup>x</sup> <sup>x</sup> 1..\*

**[ApplicationArrayElement](#page-43-2)** <sup>x</sup> <sup>x</sup> <sup>x</sup> <sup>1</sup> **[ApplicationArrayElement](#page-43-2).[arraySizeSemantics](#page-43-3)** x 0..1 **[ApplicationArrayElement](#page-43-2).[maxNumberOfElements](#page-43-4)** x 1

**Table 3.11: Allowed Attributes vs. [category](#page-46-0) for [ApplicationDataType](#page-33-0)s**

31 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

attributes is therefore also constrained respectively.

table [3.11.](#page-30-0)c*()*

**Other Attributes below the Root Element**

**[element](#page-34-1):**

**[element](#page-34-2):**

<span id="page-30-1"></span><sup>2</sup>don't care

*Class* <<atpVariation>> **SwDataDefProps**

*Base ARObject*

<span id="page-31-0"></span>**3.5.3 Data Type Categories**

classes.c*()*

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mult. Kind Note*

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

<span id="page-31-2"></span>annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

<span id="page-31-3"></span>compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

<span id="page-31-5"></span>displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

<span id="page-31-6"></span>invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

<span id="page-31-7"></span>swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

<span id="page-31-8"></span>unit Unit 0..1 ref Physical unit associated with the semantics of this data

**Table 3.12: SwDataDefProps**

The basis for allowed application data types in an [XP](#page-6-1) are those application data types cited in AUTOSAR Software-Component Template [\[5\]](#page-4-4) chapter "'Data Types::Data Categories"' - but not all [category](#page-46-0)s of [ApplicationDataType](#page-33-0) are supported in [XP](#page-6-1).

<span id="page-31-9"></span>**[constr\_6810] Applicable categories for data types in an abstract platform** dTable [3.13](#page-32-5) defines the applicable data type [category](#page-46-0)s relating to applicable meta-model

32 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

objects of all classes in which SwDataDefProps is aggregated.

<span id="page-31-4"></span>dataConstr [DataConstr](#page-44-1) 0..1 ref Data constraint for this data object.

**Tags:**vh.latestBindingTime=codeGenerationTime

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

element.

**Tags:**xml.sequenceOffset=180

**Tags:**xml.sequenceOffset=190

**Tags:**xml.sequenceOffset=210

**Tags:**xml.sequenceOffset=255

**Tags:**xml.sequenceOffset=120

**Tags:**xml.sequenceOffset=350

e.g. in documents or in a measurement and calibration

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

are specified the units shall be compatible.

<span id="page-31-1"></span>...) related to the current data object.

Holds one or several further elements which can have different [AutosarDataType](#page-33-2)s.

Contains a single value interpreted as a text string (note that it appears as a single value for the application domain).

> +swDataDefProps 0..1

«atpVariation» SwDataDefProps

<span id="page-32-5"></span>**Category Applicable to ... Description**

**[ApplicationDataType](#page-33-0)**

<span id="page-32-1"></span>**STRUCTURE** x x x

<span id="page-32-3"></span>**STRING** x x x

ApplicationDeferredDataType

**[ApplicationDeferredDataType](#page-36-1)**

**[ApplicationArrayDataType](#page-34-3)**

**[ApplicationRecordDataType](#page-34-4)**

DataPrototype AutosarDataPrototype

**[ApplicationPrimitiveDataType](#page-33-1)**

**[ApplicationRecordElement](#page-43-1)**

**[ApplicationArrayElement](#page-43-2)**

<span id="page-32-0"></span>**VALUE** x x x Contains a single value.

«isOfType» +type 0..1 {redefines atpType}

<span id="page-32-4"></span><span id="page-32-2"></span>**ARRAY** x x x A fixed-sized array of sub-elements of the same type. **BOOLEAN** x x x Contains a single boolean (true/false) state.

**Table 3.13: Usage of [category](#page-46-0) for Data Types**

ARElement AtpType AutosarDataType

AtpBlueprint AtpBlueprintable ApplicationDataType

ApplicationPrimitiveDataType ApplicationCompositeDataType

**Figure 3.6: Modeling of Abstract Platform data types**

33 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

ApplicationRecordDataType ApplicationArrayDataType

*Class AutosarDataType* (abstract)

*Class ApplicationDataType* (abstract)

Types only.

*Class* **ApplicationPrimitiveDataType**

*[Referrable](#page-47-2)*

*[Referrable](#page-47-2)*

swDataDef Props

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for software.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=ApplicationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for all application data types composed of other data types.

whenever something "physical" is at stake.

*Attribute Type Mult. Kind Note* – – – – –

*Note* A primitive data type defines a set of allowed values.

*Attribute Type Mult. Kind Note* – – – – –

*Subclasses* [ApplicationArrayDataType,](#page-34-3) [ApplicationRecordDataType](#page-34-4)

*Class ApplicationCompositeDataType* (abstract)

<span id="page-33-2"></span>*[Referrable](#page-47-1)*, *PackageableElement*, *[Referrable](#page-47-2)*

*Subclasses [AbstractImplementationDataType](#page-43-5)*, *[ApplicationDataType](#page-33-0) Attribute Type Mult. Kind Note*

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-45-0)*, *[Multilanguage](#page-47-1)*

[SwDataDefProps](#page-31-1) 0..1 aggr The properties of this AutosarDataType.

<span id="page-33-0"></span>**Table 3.14: AutosarDataType**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-33-2)*,

*Subclasses [ApplicationCompositeDataType](#page-33-3)*, [ApplicationDeferredDataType,](#page-36-1) [ApplicationPrimitiveDataType](#page-33-1)

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *PackageableElement*, *[Referrable](#page-47-2)*

<span id="page-33-1"></span>**Table 3.15: ApplicationDataType**

*Base ARElement*, *ARObject*, *[ApplicationDataType](#page-33-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

<span id="page-33-3"></span>**Table 3.16: ApplicationPrimitiveDataType**

*Base ARElement*, *ARObject*, *[ApplicationDataType](#page-33-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

5

34 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

*[AutosarDataType](#page-33-2)*, *CollectableElement*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *PackageableElement*,

*[AutosarDataType](#page-33-2)*, *CollectableElement*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *PackageableElement*,

4

<span id="page-34-4"></span>**Table 3.17: ApplicationCompositeDataType**

*Note* An application data type which can be decomposed into prototypes of other application data types.

*Base ARElement*, *ARObject*, *[ApplicationCompositeDataType](#page-33-3)*, *[ApplicationDataType](#page-33-0)*, *AtpBlueprint*, *Atp*

*Blueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-33-2)*, *CollectableElement*, *[Identifiable](#page-45-0)*, *[Multilanguage](#page-47-1)*

Type.

*Blueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-33-2)*, *CollectableElement*, *[Identifiable](#page-45-0)*, *[Multilanguage](#page-47-1)*

String 0..1 attr Specifies the profile which the array will follow if it is a

variable size array.

an interpolation routine.

0..1 aggr This association implements the concept of an array

element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for

<span id="page-34-3"></span>**Table 3.18: ApplicationRecordDataType**

*Note* An application data type which is an array, each element is of the same application data type.

*Base ARElement*, *ARObject*, *[ApplicationCompositeDataType](#page-33-3)*, *[ApplicationDataType](#page-33-0)*, *AtpBlueprint*, *Atp*

**Table 3.19: ApplicationArrayDataType**

The [XP](#page-6-1) is targeting a platform independent design of data exchange between [SWC](#page-6-4)s (applications). To keep to the underlying goal of remaining independent of concrete platform implementation details, a description of the used data types in the [XP](#page-6-1) is there-

35 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

\* aggr Specifies an element of a record.

**Stereotypes:** atpVariation

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a ApplicationrecordData

**Tags:**vh.latestBindingTime=preCompileTime

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=ApplicationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=ApplicationDataTypes

*[Referrable](#page-47-1)*, *PackageableElement*, *[Referrable](#page-47-2)*

*Attribute Type Mult. Kind Note*

*[Referrable](#page-47-1)*, *PackageableElement*, *[Referrable](#page-47-2)*

*Attribute Type Mult. Kind Note*

[ApplicationRecord](#page-43-1)

[Element](#page-43-1)

*Class* **ApplicationArrayDataType**

*Class ApplicationCompositeDataType* (abstract) *Attribute Type Mult. Kind Note* – – – – –

*Class* **ApplicationRecordDataType**

<span id="page-34-1"></span>element (ordered)

dynamicArray SizeProfile

<span id="page-34-2"></span>element [ApplicationArray](#page-43-2)

[Element](#page-43-2)

<span id="page-34-0"></span>**3.5.4 Application Data Types**

fore naturally limited to application data types.

The AUTOSAR data type model starts with [AutosarDataType](#page-33-2). The meta-class [AutosarDataType](#page-33-2) inherits from [Identifiable](#page-45-0) which provides the identifying attributes needed: [longName](#page-47-3), [shortName](#page-48-0). The [category](#page-46-0) is then used to identify the

The [XP](#page-6-1) supports the sub-classes in the table in [\[constr\\_6810\]](#page-31-9). Partially those subclasses are re-used from [\[5\]](#page-4-4) chapter "'Data Types::Application Data Type"' and are

<span id="page-35-3"></span>**[TPS\_APSD\_01031]**{DRAFT} **Sub-classes of ApplicationDataType** dIn an abstract

Due to the fact that a data type may not *yet* be known in the [XP](#page-6-1), or shall be defined later in the design in a downstream stage, [XP](#page-6-1) typing can be deferred with the proviso that it shall be concretely defined during derivation to a concrete platform or mapping

This is done using the [XP](#page-6-1) exclusive type called [ApplicationDeferredDataType](#page-36-1).

<span id="page-35-2"></span>**[TPS\_APSD\_01015]**{DRAFT} **Deferral of the [category](#page-46-0) of data type in an abstract platform** dThe abstract platform provides a non-committal data type [Application-](#page-36-1)

<span id="page-35-4"></span>**[TPS\_APSD\_01032]**{DRAFT} **Semantics of an [ApplicationDeferredDataType](#page-36-1)** dAn [ApplicationDeferredDataType](#page-36-1) represents a placeholder, [Identifiable](#page-45-0)

As mentioned previously in [3.5.3,](#page-31-0) AUTOSAR [ApplicationDataType](#page-33-0)s are assigned a [category](#page-46-0) value from the Table [3.13.](#page-32-5) The [ApplicationDeferredDataType](#page-36-1) how-

It is therefore necessary to exclude any assignment of [category](#page-46-0)s of type in a model [\[constr\\_6814\]](#page-36-2). Further to that, no properties of data definitions are assigned to [Ap](#page-36-1)[plicationDeferredDataType](#page-36-1) which would convey in any way concrete data type characteristics [\[constr\\_6812\]](#page-30-2). In other words, the list of attributes is deliberately very

36 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

[DeferredDataType](#page-36-1) to allow deferral of an actual data type to a later stage.c*()*

within a model, but having no actual applicable [category](#page-46-0) of data type.c*()*

thus defined there. The sub-classes defined purely by the [XP](#page-6-1) are detailed here.

platform, the abstract meta-class [ApplicationDataType](#page-33-0) is sub-classed into:

These [XP](#page-6-1) specific sub-classes are detailed in the following sections.

Fully usable in an [XP](#page-6-1), together with their properties (Table [3.11\)](#page-30-0).

ever is an exception to this rule since it has no concrete type yet.

constrained in order to be agnostic of concrete data typing.

underlying category of application level data type.

<span id="page-35-0"></span>**3.5.5 Sub-classes of ApplicationDataType**

• [ApplicationDeferredDataType](#page-36-1)

<span id="page-35-1"></span>**3.5.5.1 Deferred Data Type**

to a implementation data type.

c*()*

<span id="page-36-2"></span>**[constr\_6814]**{DRAFT} **Restriction of [ApplicationDeferredDataType](#page-36-1).[cate](#page-46-0)[gory](#page-46-0)** dThe [category](#page-46-0) of an [ApplicationDeferredDataType](#page-36-1) shall be unas-

*Note* An abstract placeholder data type in which the precise application data type is deferred to a later stage.

*Base ARElement*, *ARObject*, *[ApplicationDataType](#page-33-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

**Table 3.20: ApplicationDeferredDataType**

As mentioned previously, the [XP](#page-6-1) is not concerned with those data types below the level of [ApplicationDataType](#page-33-0)s. Data type tracing between an [XP](#page-6-1) and a concrete platform model must be done on the same level - in the context of AUTOSAR, that means tracing only between [ApplicationDataType](#page-33-0)s in [XP](#page-6-1)/[CP](#page-5-4)/[AP](#page-5-3) as shown in Figure [3.7.](#page-36-3)

<span id="page-36-3"></span>**Figure 3.7: Permitted data type tracing**

Any usage of [XP](#page-6-1) [ApplicationDataType](#page-33-0)s in a [CP](#page-5-4) or [CP](#page-5-4) is not allowed (Figure [3.7](#page-36-3) *left*). Any indirect tracing between [XP](#page-6-1) [ApplicationDataType](#page-33-0)s and either [CP](#page-5-4) [AbstractImplementationDataType](#page-43-5)s or [AP](#page-5-3) [AbstractImplementation-](#page-43-5)

37 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

*[AutosarDataType](#page-33-2)*, *CollectableElement*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *PackageableElement*,

signed/undefined.c*()*

<span id="page-36-0"></span>**3.5.6 Type Tracing**

*Class* **ApplicationDeferredDataType**

atp.Status=draft

*[Referrable](#page-47-2)*

<span id="page-36-1"></span>**Tags:**

*Package* M2::AUTOSARTemplates::AbstractPlatform

*Attribute Type Mult. Kind Note* – – – – –

[DataType](#page-43-5)s is not supported (Figure [3.7](#page-36-3) *right*).

atp.recommendedPackage=ApplicationDataTypes

**Figure 3.8: Prohibited data type tracing**

<span id="page-37-3"></span>**[TPS\_APSD\_01036]**{DRAFT} **Data type tracing between abstract and concrete platform models** dTracing of data types between abstract and concrete platform mod-

For a model based example view on tracing see chapter [A.3.](#page-42-0) The remainder of this section details any aspects to consider when tracing (deriving/abstracting) [XP](#page-6-1) specific

Since an [ApplicationDeferredDataType](#page-36-1) is basically a placeholder type, and holds no concrete data type properties, it is straightforward to trace this type between

<span id="page-37-4"></span>**[TPS\_APSD\_01037]**{DRAFT} **Compatibility of an [ApplicationDeferred-](#page-36-1)[DataType](#page-36-1)** dDuring tracing, the [ApplicationDeferredDataType](#page-36-1) provides *none*, and the concrete platform type provides *all* of the aspects of necessary typing.c*()*

<span id="page-37-1"></span>**[TPS\_APSD\_01016]**{DRAFT} **Concrete data type resolution of an [Applica](#page-36-1)[tionDeferredDataType](#page-36-1)** dThe precise data typing of a [ApplicationDeferred-](#page-36-1)

• derivation of [ApplicationDataType](#page-33-0)s defined in the context of an [XP](#page-6-1), to corresponding [ApplicationDataType](#page-33-0)s defined in the context of either a [CP](#page-5-4) or an

• derivation of [ApplicationDataType](#page-33-0)s defined in the context of an [XP](#page-6-1), to a cor-

responding domain specific representation in a non-AUTOSAR platform.

<span id="page-37-2"></span>**[TPS\_APSD\_01033]**{DRAFT} **Traceability of an [ApplicationDeferred-](#page-36-1)**

38 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

[DataType](#page-36-1) is not required until the methodology step before, or latest during:

sub-classes of [ApplicationDataType](#page-33-0)s (listed by sub-chapter here).

els is solely on the level of [ApplicationDataType](#page-33-0)s.c*()*

<span id="page-37-0"></span>**3.5.6.1 Deferred Data Type**

[AP](#page-5-3).

c*()*

an abstract and concrete platform.

**[DataType](#page-36-1)** dIf the concrete platform is:

• an AUTOSAR platform: an [ApplicationDeferredDataType](#page-36-1) can be traced to any of the supported [ApplicationDataType](#page-33-0)s on the concrete platform.

39 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

• a non-AUTOSAR platform: tracing is domain specific.

c*()*

The AUTOSAR meta-model already provides a healthy set of meta-classes for the topic of requirements in the AUTOSAR Standardization Template [\[1\]](#page-4-0) [TPS\_STDT\_00060]. For requirements engineering (annotation, documentation, rationalization, traceability)

The [XP](#page-6-1) allows requirement engineering to be performed within the context of an [XP](#page-6-1) system description. A top-level requirement can be added which can be recursively broken-down (decomposed) into N x *child* level requirements and annotated to an [XP](#page-6-1)

It is at the discretion of the designer how and when to do this step and to decide when the current decomposition level is sufficient. During the concrete platform implementation stage a developer would then implement according to the requirements.There are no restrictions on what a requirement is, nor on the number of decompositions of a requirement. The meta-class [StructuredReq](#page-48-1) may be reused directly for requirement

<span id="page-39-2"></span>**[TPS\_APSD\_01034]**{DRAFT} **Requirement annotation and in an abstract platform** dAn abstract platform description supports recursive depths of requirements an-

For a detailed description of AUTOSAR's support for traceability of all kinds refer to [\[4\]](#page-4-3)

40 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

<span id="page-39-0"></span>**4 Requirements**

in an [XP](#page-6-1), they can be directly applied.

<span id="page-39-1"></span>**4.1 Overview**

description.

specification.

notation, decomposition.c*()*

chapter "'Documentation Support"'.

This chapter contains a collection of examples that reflect concepts described in different chapters of this document. The content of the chapter provides mere explanation

<span id="page-40-3"></span>The listing in [A.1](#page-40-3) illustrates the definition of a [System](#page-17-1) to describe an abstract platform.

**Listing A.1: Example ARXML for abstract platform system**

**<SOFTWARE-COMPOSITION-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/

The listing in [A.2](#page-40-4) illustrates the usage of [CompositionSwComponentType](#page-21-0) to define

**Listing A.2: Example ARXML for abstract software components**

ARDesign/SystemDesign/MyTopLevelComposition**</SOFTWARE-COMPOSITION-**

**<CATEGORY>**ABSTRACT\_PLATFORM\_SYSTEM\_DESCRIPTION**</CATEGORY>**

**<SHORT-NAME>**MyRootSwComposition**</SHORT-NAME>**

<span id="page-40-0"></span>**A Examples**

<span id="page-40-1"></span>**A.1 System**

**TREF>**

**<SYSTEM>**

**</SYSTEM>**

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

and does not add anything to the model semantics.

**<SHORT-NAME>**MySystem**</SHORT-NAME>**

**<ROOT-SW-COMPOSITION-PROTOTYPE>**

**</ROOT-SW-COMPOSITION-PROTOTYPE>**

**<SHORT-NAME>**Components**</SHORT-NAME>**

**<COMPONENTS>**

**<SHORT-NAME>**RadarFusionUnit**</SHORT-NAME>**

**<SHORT-NAME>**components**</SHORT-NAME>**

**<COMPOSITION-SW-COMPONENT-TYPE> <SHORT-NAME>**Unit**</SHORT-NAME>**

**<SW-COMPONENT-PROTOTYPE>**

**-TREF>**

**<SHORT-NAME>**radar**</SHORT-NAME>**

41 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ARDesign /Components/RadarFusionUnit/components/UnitRadar**</TYPE**

**<SYSTEM-VERSION>**0.1.0**</SYSTEM-VERSION>**

**<ROOT-SOFTWARE-COMPOSITIONS>**

**</ROOT-SOFTWARE-COMPOSITIONS>**

<span id="page-40-2"></span>**A.2 Component hierarchy**

<span id="page-40-4"></span>a hierarchy of components.

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**TYPE-TREF> </SW-COMPONENT-PROTOTYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE>**

**<SW-COMPONENT-PROTOTYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE>**

**<SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE>**

**TYPE-TREF> </SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**TYPE-TREF> </SW-COMPONENT-PROTOTYPE>**

**<SHORT-NAME>**UnitRadar**</SHORT-NAME>**

**<SHORT-NAME>**app**</SHORT-NAME>**

**<SHORT-NAME>**UnitCamera**</SHORT-NAME>**

**<SHORT-NAME>**app**</SHORT-NAME>**

**<SHORT-NAME>**sensor**</SHORT-NAME>**

UnitCameraSensor**</TYPE-TREF>**

**<SHORT-NAME>**UnitCameraSensor**</SHORT-NAME> <CATEGORY>**XP\_COMPONENT\_APPLICATION**</CATEGORY>**

**<SHORT-NAME>**UnitCameraApp**</SHORT-NAME>**

**<SHORT-NAME>**UnitRadarApp**</SHORT-NAME>**

**<CATEGORY>**XP\_COMPONENT\_APPLICATION**</CATEGORY>**

**<CATEGORY>**XP\_COMPONENT\_APPLICATION**</CATEGORY>**

42 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

**<CATEGORY>**XP\_COMPONENT\_APPLICATION**</CATEGORY>**

**</COMPONENTS>**

**<COMPONENTS>**

**</COMPONENTS>**

**<COMPONENTS>**

**</COMPONENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

**<SHORT-NAME>**camera**</SHORT-NAME>**

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ARDesign /Components/RadarFusionUnit/components/UnitCamera**</**

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ARDesign /Components/RadarFusionUnit/components/UnitRadarApp**</**

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ARDesign /Components/RadarFusionUnit/components/UnitCameraApp**</**

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ARDesign

/Components/RadarFusionUnit/components/

The model example [A.1](#page-42-1) illustrates a meta-model view on tracing between an [XP](#page-6-1) and a

Abstract Platform

+swDataDefProps 0..1

«trace»

«atpVariation» SwDataDefProps

AtpBlueprint AtpBlueprintable ApplicationDataType

1

<span id="page-42-1"></span>+applicationDataType

**Figure A.1: Data type tracing**

43 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

DataTypeMap

ARElement AtpType AutosarDataType

Adaptive Platform

+swDataDefProps 0..1

1

AtpBlueprint AtpBlueprintable ApplicationDataType

> «atpVariation» SwDataDefProps

AtpBlueprint AtpBlueprintable

AbstractImplementationDataType

+implementationDataType <sup>1</sup>

ARElement AtpType

AutosarDataType

<span id="page-42-0"></span>**A.3 Data type tracing**

Classic Platform

+swDataDefProps 0..1

AtpBlueprint AtpBlueprintable ApplicationDataType

+applicationDataType

«trace»

DataTypeMap

1

ARElement AtpType AutosarDataType

[CP](#page-5-4)/[AP](#page-5-3).

AUTOSAR FO R20-11

«atpVariation» SwDataDefProps

AtpBlueprint AtpBlueprintable

+implementationDataType

AbstractImplementationDataType

<span id="page-43-0"></span>**B Mentioned Class Tables**

*Class AbstractImplementationDataType* (abstract)

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

ArraySizeHandling

ArraySizeSemantics

*Subclasses* ImplementationDataType

*Class* **ApplicationArrayElement**

Enum

<span id="page-43-3"></span>Enum

*Class* **ApplicationRecordElement**

indexDataType [ApplicationPrimitive](#page-33-1) [DataType](#page-33-1)

arraySize Handling

arraySize Semantics

<span id="page-43-4"></span>maxNumberOf Elements

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class represents an abstract base class for different flavors of ImplementationDataType. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-33-2)*,

<span id="page-43-5"></span>*CollectableElement*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *PackageableElement*, *[Referrable](#page-47-2)*

<span id="page-43-2"></span>**Table B.1: AbstractImplementationDataType**

*Base ARObject*, *ApplicationCompositeElementDataPrototype*, *AtpFeature*, *AtpPrototype*, *DataPrototype*,

0..1 attr The way how the size of the array is handled.

size shall be interpreted.

**Stereotypes:** atpVariation

symbolic name.

PositiveInteger 0..1 attr The maximum number of elements that the array can contain.

<span id="page-43-1"></span>**Table B.2: ApplicationArrayElement**

*Base ARObject*, *ApplicationCompositeElementDataPrototype*, *AtpFeature*, *AtpPrototype*, *DataPrototype*,

5

44 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

0..1 attr This attribute controls how the information about the array

0..1 ref This reference can be taken to assign a CompuMethod of

**Tags:**vh.latestBindingTime=preCompileTime

category TEXTTABLE to the array. The texttable entries associate a textual value to an index number such that the element with that index number is represented by a

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of the elements of an application array data type.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of one particular element of an application record data type.

*[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *[Referrable](#page-47-2)*

*Attribute Type Mult. Kind Note*

*[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *[Referrable](#page-47-2)*

enclosing ApplicationRecordElement as optional. This means the that, at runtime, the ApplicationRecord Element may or may not have a valid value and shall

The underlying runtime software provides means to set the ApplicationRecordElement as not valid at the sending end of a communication and determine its validity at the

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:**atp.Splitkey=symbolProps.shortName

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

therefore be ignored.

receiving end.

4

<span id="page-44-0"></span>**Table B.3: ApplicationRecordElement**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior SwcInternalBehavior 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

<span id="page-44-1"></span>**Table B.4: AtomicSwComponentType**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-45-0)*, *[Multilanguage](#page-47-1)*

5

45 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

*[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *PackageableElement*, *[Referrable](#page-47-2)*, *[SwComponentType](#page-21-3) Subclasses* ApplicationSwComponentType, ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

ComponentType.

**Stereotypes:** atpSplitable

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

*Class* **ApplicationRecordElement**

*Class AtomicSwComponentType* (abstract)

*Class* **DataConstr**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

distributed across multiple ECUs.

Type, ServiceSwComponentType *Attribute Type Mult. Kind Note*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to specify constraints on data. **Tags:**atp.recommendedPackage=DataConstrs

*[Referrable](#page-47-1)*, *PackageableElement*, *[Referrable](#page-47-2)*

of its functions is in the area of constraint violation, where it can be used from a certain level, to produce error

The lower the level, the more stringent the check.

domain (as opposed to the physical domain).

domain (as opposed to the internal domain).

Used to distinguish hard or soft limits. **Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=30

4

<span id="page-45-4"></span>**Table B.5: DataConstr**

constrLevel Integer 0..1 attr This attribute describes the category of a constraint. One

<span id="page-45-3"></span>internalConstrs InternalConstrs 0..1 aggr Describes the limitations applicable on the internal

<span id="page-45-2"></span>physConstrs PhysConstrs 0..1 aggr Describes the limitations applicable on the physical

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

<span id="page-45-0"></span>**Table B.6: DataConstrRule**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

5

46 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperation ArgumentInstance, AutosarVariableInstance, BlockState, *BuildActionEntity*, BuildActionEnvironment, Chapter, ClassContentConditional, ClientIdDefinition, [ClientServerOperation,](#page-28-0) Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, DependencyOnArtifact, *DiagEvent DebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibit Source, *DiagnosticRoutineSubfunction*, DltArgument, DltLogChannel, DltMessage, DoIpInterface, DoIp LogicAddress, DoIpRoutingActivation, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeature MapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, 5

messages.

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

<span id="page-45-1"></span>dataConstrRule [DataConstrRule](#page-45-4) \* aggr This is one particular rule within the data constraints.

*Class* **DataConstr**

*Class* **DataConstrRule**

*Class Identifiable* (abstract)

*Base ARObject*, *[MultilanguageReferrable](#page-47-1)*, *[Referrable](#page-47-2)*

*Base ARObject*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to express one specific data constraint rule.

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-46-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

5

47 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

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

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published 5

question is built or is used. Therefore it is a

4 *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *Heap Usage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilter List, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, Keyword, LifeCycle State, Linker, MacMulticastGroup, McDataInstance, MemorySection, ModeDeclaration, ModeDeclaration Mapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, Parameter Access, PduToFrameMapping, PduTriggering, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, [RootSwCompositionPrototype,](#page-18-2) RptComponent, Rpt Container, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptService Point, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunication FreshnessProps, SecurityEventContextProps, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *Stack Usage*, StaticSocketConnection, [StructuredReq,](#page-48-1) SwGenericAxisParamType, SwServiceArg, SwcService Dependency, SystemMapping, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, VariableAccess,

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

VariationPointProxy, ViewMap, VlanConfig

*Attribute Type Mult. Kind Note*

4 in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

omitted, DCE is assumed. An example is

0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

manage the timestamp. **Tags:**xml.attribute=true

4

<span id="page-47-1"></span>**Table B.7: Identifiable**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

<span id="page-47-0"></span>**Table B.8: MultilanguageReferrable**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *[Referrable](#page-47-2)*

<span id="page-47-2"></span>**Table B.9: PortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

5

48 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-45-0)*, SdgCaption, *TraceReferrable*, *Traceable*

also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *[MultilanguageReferrable](#page-47-1)*, PduActivationRoutingGroup, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Class Identifiable* (abstract)

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *[Referrable](#page-47-2)*

<span id="page-47-3"></span>longName MultilanguageLong Name

*Class PortPrototype* (abstract)

*Class Referrable* (abstract)

*Base ARObject*

existence of ports.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.namePlural=APPLIES-TO-DEPENDENCIES

dependencies. Note that upstream tracing should be formalized in the property trace provided by the

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

4

<span id="page-48-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-48-1"></span>**Table B.10: Referrable**

*Note* This represents a structured requirement. This is intended for a case where specific requirements for

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-45-0)*, *[MultilanguageReferrable](#page-47-1)*, *Paginateable*, *[Referrable](#page-47-2)*,

appliesTo standardNameEnum \* attr This attribute represents the platform the requirement is

conflicts DocumentationBlock 0..1 aggr This represents an informal specification of conflicts.

date DateTime 1 attr This represents the date when the requirement was

dependencies DocumentationBlock 0..1 aggr This represents an informal specifiaction of

description DocumentationBlock 0..1 aggr Ths represents the general description of the

importance String 1 attr This allows to represent the importance of the

issuedBy String 1 attr This represents the person, organization or authority

rationale DocumentationBlock 0..1 aggr This represents the rationale of the requirement.

5

49 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

assigned to. **Tags:**

initiated.

xml.sequenceOffset=25

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=5

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=8

which issued the requirement. **Tags:**xml.sequenceOffset=6

**Tags:**xml.sequenceOffset=20

superclass Traceable. **Tags:**xml.sequenceOffset=30

requirement.

requirement.

*Class Referrable* (abstract)

*Class* **StructuredReq**

shortName Fragment

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

Note that this can be rendered as a labeled list.

features are collected.

*Attribute Type Mult. Kind Note*

*Traceable*

modeled as annotation, since these remark is still

same specification level. This supports for example the of

denote for example is it an "enhancement", "new feature"

references to use cases should be done in the trace

essential part of the requirement. **Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=7

**Tags:**xml.sequenceOffset=35

supporting material.

acceptance tests.

4

remark DocumentationBlock 0..1 aggr This represents an informal remark. Note that this is not

testedItem Traceable \* ref This assocation represents the ability to trace on the

type String 1 attr This attribute allows to denote the type of requirement to

useCase DocumentationBlock 0..1 aggr This describes the relevant use cases. Note that formal

**Table B.11: StructuredReq**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-49-1"></span>**C.1 Constraint and Specification Item History of this document**

<span id="page-49-0"></span>**C History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R19-11**

[\[TPS\\_APSD\\_01000\]](#page-15-4) Principle of an abstract platform system description

[\[TPS\\_APSD\\_01001\]](#page-15-5) Modeling of vehicle communications in an abstract platform

[\[TPS\\_APSD\\_01005\]](#page-20-0) Identification of component types in an abstract platform

[\[TPS\\_APSD\\_01002\]](#page-15-6) Agnosticism of deployment modeling artifacts in an abstract platform [\[TPS\\_APSD\\_01003\]](#page-15-3) Exclusion of abstract platform artifacts to an AUTOSAR concrete platform [\[TPS\\_APSD\\_01004\]](#page-16-2) System [category](#page-46-0) for a system description with Abstract Platform content

5

50 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

<span id="page-49-2"></span>**C.1.1 Added Traceables in R19-11**

**Number Heading**

DocumentationBlock 0..1 aggr This represents an informal specifiaction of the

etc.

relation.

*Class* **StructuredReq**

supporting Material

4

[\[TPS\\_APSD\\_01010\]](#page-25-1) Agnosticism of abstract platform interfaces to middleware deployments [TPS\_APSD\_01011] Aggregation of interface elements in an abstract platform interface

[\[TPS\\_APSD\\_01013\]](#page-29-3) Abstraction of implementation details of data types in an abstract platform

**Table C.1: Added Traceables in R19-11**

[constr\_6800] Non-relevance of FibexElement and SystemMapping for a [System](#page-17-1) description

[constr\_6801] Non-relevance of the attributes System.pncVectorLength, System.pncVectorOffset for a [System](#page-17-1) description with Abstract Platform content

5

51 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

Restriction of the [category](#page-46-0) of a [CompositionSwComponentType](#page-21-0) which types a [RootSwCompositionPrototype](#page-18-2) in a [System](#page-17-1) description with Abstract Platform

Deferral of the [category](#page-46-0) of an [ApplicationDataType](#page-33-0) typing in an ab-

[\[TPS\\_APSD\\_01006\]](#page-19-4) Recursive component definition in an abstract platform

[\[TPS\\_APSD\\_01008\]](#page-25-4) Generic typing of interfaces in an abstract platform

[\[TPS\\_APSD\\_01012\]](#page-22-2) Modeling of connectors in an abstract platform

[TPS\_APSD\_01017] The [category](#page-46-0) of a deferred type in an abstract platform

[TPS\_APSD\_01018] Exclusion of type mapping in an abstract platform [TPS\_APSD\_01100] Requirement annotation in an abstract platform [TPS\_APSD\_01101] Requirements tracing in an abstract platform [TPS\_APSD\_01102] Functional tracing in an abstract platform

[\[TPS\\_APSD\\_01014\]](#page-29-4) Allowed data types in an abstract platform

stract platform [\[TPS\\_APSD\\_01016\]](#page-37-1) Concrete definition of a deferred type

<span id="page-50-0"></span>**C.1.2 Changed Traceables in R19-11**

<span id="page-50-1"></span>**C.1.3 Deleted Traceables in R19-11**

<span id="page-50-2"></span>**C.1.4 Added Constraints in R19-11**

content

with Abstract Platform content

**Number Heading**

[constr\_6802]

[\[TPS\\_APSD\\_01007\]](#page-23-2) Prototyping of ports in an abstract platform

[\[TPS\\_APSD\\_01009\]](#page-23-3) Grouping of ports in an abstract platform

**Number Heading**

[\[TPS\\_APSD\\_01015\]](#page-35-2)

none

none

4

[constr\_6804] Non-relevance of ConstantSpecificationMappingSet and DataTypeMap-

[constr\_6805] Non-relevance of PRPortPrototype for a [System](#page-17-1) with Abstract Platform content

[constr\_6808] Non-relevance of the attribute ClientServerOperation.fireAndForget for a [ClientServerOperation](#page-28-0) used in a [CompositeInterface](#page-27-1) [constr\_6809] Non-relevance of ApApplicationError and ApApplicationErrorSet for a [ClientServerOperation](#page-28-0) in the context of a [CompositeInterface](#page-27-1)

[constr\_6811] Exclusivity of [ApplicationDataType](#page-33-0).[category](#page-46-0) DEFERRED to the *abstract plat-*

**Table C.2: Added Constraints in R19-11**

<span id="page-51-2"></span>**C.2 Constraint and Specification Item History of this document**

5

52 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

Typing of [SwComponentPrototype](#page-21-1)s used in a [CompositionSwCompo-](#page-21-0)

[\[constr\\_6807\]](#page-25-2) Exclusivity of an [CompositeInterface](#page-27-1) to an Abstract Platform

[\[constr\\_6810\]](#page-31-9) Applicable categories for data types in an abstract platform

[constr\_6813] Restriction of [SwComponentType](#page-21-3)s in an Abstract Platform

**according to AUTOSAR Release R20-11**

[nentType](#page-21-0) in an abstract platform

pingSet for a [CompositionSwComponentType](#page-21-0) in an Abstract Platform

Restriction of the [category](#page-46-0) of a [CompositionSwComponentType](#page-21-0) which references a [SwComponentPrototype](#page-21-1) in a [System](#page-17-1) description with Abstract Platform

Restriction of the [category](#page-46-0) of a [PortInterface](#page-27-0) for a [System](#page-17-1) description with

[SwDataDefProps](#page-31-1) applicable to [ApplicationDataType](#page-33-0)s exclusive to the *abstract*

**Number Heading**

content

*form*

*platform*

<span id="page-51-0"></span>**C.1.5 Changed Constraints in R19-11**

<span id="page-51-1"></span>**C.1.6 Deleted Constraints in R19-11**

<span id="page-51-3"></span>**C.2.1 Added Traceables in R20-11**

**Number Heading**

[\[TPS\\_APSD\\_01019\]](#page-19-3)

Abstract Platform content

[\[constr\\_6803\]](#page-20-1)

[\[constr\\_6806\]](#page-26-4)

[\[constr\\_6812\]](#page-30-2)

none

none

4

XP\_COMPONENT\_APPLICATION

[\[TPS\\_APSD\\_01024\]](#page-25-7) Semantics of a [CompositeInterface](#page-27-1).[command](#page-28-1) [\[TPS\\_APSD\\_01025\]](#page-26-5) Semantics of a [CompositeInterface](#page-27-1).[indication](#page-28-3)

XP\_PORT\_CTRL\_SECURITY

XP\_PORT\_CTRL\_TIMESYNC

XP\_PORT\_DATA\_STORAGE

[\[TPS\\_APSD\\_01032\]](#page-35-4) Semantics of an [ApplicationDeferredDataType](#page-36-1) [\[TPS\\_APSD\\_01033\]](#page-37-2) Traceability of an [ApplicationDeferredDataType](#page-36-1) [\[TPS\\_APSD\\_01034\]](#page-39-2) Requirement annotation and in an abstract platform

[\[TPS\\_APSD\\_01037\]](#page-37-4) Compatibility of an [ApplicationDeferredDataType](#page-36-1)

[\[TPS\\_APSD\\_01000\]](#page-15-4) Principle of an abstract platform system description

[\[TPS\\_APSD\\_01005\]](#page-20-0) Identification of component types in an abstract platform

[\[TPS\\_APSD\\_01015\]](#page-35-2) Deferral of the [category](#page-46-0) of data type in an abstract platform

[\[TPS\\_APSD\\_01008\]](#page-25-4) Generic typing of interfaces in an abstract platform [\[TPS\\_APSD\\_01012\]](#page-22-2) Modeling of connectors in an abstract platform

[\[TPS\\_APSD\\_01001\]](#page-15-5) VFB level modeling of an abstract platform

[\[TPS\\_APSD\\_01002\]](#page-15-6) Agnosticism of deployment aspects

[\[TPS\\_APSD\\_01013\]](#page-29-3) Usage of application level data types [\[TPS\\_APSD\\_01014\]](#page-29-4) Allowed data types in an abstract platform

[\[TPS\\_APSD\\_01030\]](#page-29-5) Exclusion of implementation level data types

[\[TPS\\_APSD\\_01031\]](#page-35-3) Sub-classes of ApplicationDataType

[\[TPS\\_APSD\\_01035\]](#page-15-7) Placement of an abstract platform model

<span id="page-52-0"></span>**C.2.2 Changed Traceables in R20-11**

**Number Heading**

XP\_PORT\_DATA\_APPLICATION

[\[TPS\\_APSD\\_01036\]](#page-37-3) Data type tracing between abstract and concrete platform models

**Table C.3: Added Traceables in R20-11**

[\[TPS\\_APSD\\_01003\]](#page-15-3) Exclusion of abstract platform artifacts to an AUTOSAR concrete platform

[\[TPS\\_APSD\\_01016\]](#page-37-1) Concrete data type resolution of an [ApplicationDeferredDataType](#page-36-1) **Table C.4: Changed Traceables in R20-11**

53 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

[\[TPS\\_APSD\\_01022\]](#page-25-5) Semantics of a [CompositeInterface](#page-27-1) [\[TPS\\_APSD\\_01023\]](#page-25-6) Elements of a [CompositeInterface](#page-27-1)

Semantics of a [CompositionSwComponentType](#page-21-0) of [category](#page-46-0)

Semantics of a [CompositeInterface](#page-27-1) of [category](#page-46-0)

Semantics of a [CompositeInterface](#page-27-1) of [category](#page-46-0)

Semantics of a [CompositeInterface](#page-27-1) of [category](#page-46-0)

Semantics of a [CompositeInterface](#page-27-1) of [category](#page-46-0)

**Number Heading**

[\[TPS\\_APSD\\_01020\]](#page-20-3)

[\[TPS\\_APSD\\_01026\]](#page-26-6)

[\[TPS\\_APSD\\_01027\]](#page-26-7)

[\[TPS\\_APSD\\_01028\]](#page-26-8)

[\[TPS\\_APSD\\_01029\]](#page-26-9)

<span id="page-53-0"></span>**C.2.3 Deleted Traceables in R20-11**

<span id="page-53-1"></span>**C.2.4 Added Constraints in R20-11**

<span id="page-53-2"></span>**C.2.5 Changed Constraints in R20-11**

<span id="page-53-3"></span>**C.2.6 Deleted Constraints in R20-11**

content

*form*

**Number Heading**

**Number Heading**

**Number Heading**

[constr\_6802]

[TPS\_APSD\_01011] Aggregation of interface elements in an abstract platform interface

**Table C.5: Deleted Traceables in R20-11**

**Table C.6: Added Constraints in R20-11**

**Table C.7: Changed Constraints in R20-11**

[constr\_6800] Non-relevance of FibexElement and SystemMapping for a [System](#page-17-1) description

[constr\_6801] Non-relevance of the attributes System.pncVectorLength, System.pncVectorOffset for a [System](#page-17-1) description with Abstract Platform content

[constr\_6804] Non-relevance of ConstantSpecificationMappingSet and DataTypeMap-

[constr\_6805] Non-relevance of PRPortPrototype for a [System](#page-17-1) with Abstract Platform content [constr\_6808] Non-relevance of the attribute ClientServerOperation.fireAndForget for a [ClientServerOperation](#page-28-0) used in a [CompositeInterface](#page-27-1) [constr\_6809] Non-relevance of ApApplicationError and ApApplicationErrorSet for a [ClientServerOperation](#page-28-0) in the context of a [CompositeInterface](#page-27-1)

[constr\_6811] Exclusivity of [ApplicationDataType](#page-33-0).[category](#page-46-0) DEFERRED to the *abstract plat-*

5

54 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

pingSet for a [CompositionSwComponentType](#page-21-0) in an Abstract Platform

Restriction of the [category](#page-46-0) of a [CompositionSwComponentType](#page-21-0) which types a [RootSwCompositionPrototype](#page-18-2) in a [System](#page-17-1) description with Abstract Platform

[TPS\_APSD\_01017] The [category](#page-46-0) of a deferred type in an abstract platform

[\[constr\\_6814\]](#page-36-2) Restriction of [ApplicationDeferredDataType](#page-36-1).[category](#page-46-0)

[\[constr\\_6803\]](#page-20-1) Standarized values of [CompositionSwComponentType](#page-21-0).[category](#page-46-0)

[\[constr\\_6806\]](#page-26-4) Standarized values of [CompositeInterface](#page-27-1).[category](#page-46-0)

with Abstract Platform content

[TPS\_APSD\_01018] Exclusion of type mapping in an abstract platform [TPS\_APSD\_01100] Requirement annotation in an abstract platform [TPS\_APSD\_01101] Requirements tracing in an abstract platform [TPS\_APSD\_01102] Functional tracing in an abstract platform

**Number Heading**

4

**Table C.8: Deleted Constraints in R20-11**

55 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

[constr\_6813] Restriction of [SwComponentType](#page-21-3)s in an Abstract Platform

**Number Heading**

<span id="page-55-0"></span>**D Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[4\]](#page-4-3).

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in the table consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

56 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

and the applicable value of the tagged value atp.Splitkey.

<span id="page-56-0"></span>**E Variation Points in the Scope of this Document**

applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[4\]](#page-4-3).

in the scope of this document.

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the table consists of the identification of the model element itself and the

For more information about the concept of variation points and how model elements

**Table E.1: Usage of variation points**

57 of 57 Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

*Variation Point Latest Binding Time* [CompositeInterface](#page-27-1)[.command](#page-28-1) blueprintDerivationTime [CompositeInterface](#page-27-1)[.indication](#page-28-3) blueprintDerivationTime