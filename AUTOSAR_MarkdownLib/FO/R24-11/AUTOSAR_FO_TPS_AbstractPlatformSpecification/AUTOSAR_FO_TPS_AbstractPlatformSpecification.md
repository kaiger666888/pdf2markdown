**Document Title** Specification of Abstract Platform

**Document Change History**

• No content changes

• No content changes

• No content changes

ApplicationInterface

Foundation

detailing

• Initial release

1 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

• support for attributes in an ApplicationInterface

• CompositeInterface renamed to

• Migration of document to standard

• Restructuring and further conceptual

• Addition of several Appendix examples

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 947

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-6-0) 7

[2 Concept](#page-10-0) 11

[3 Abstract Platform](#page-15-0) 16

[3.1 Methodology](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.1.1 Overview](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.2 System Model](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2.1 Overview](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.2.2 Root Composition](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.3 Software Component Model](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [3.3.1 Overview](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [3.3.2 Component Compositions](#page-19-2) . . . . . . . . . . . . . . . . . . . . . 20 [3.3.2.1 SwComponentPrototypes](#page-19-3) . . . . . . . . . . . . . . . . 20 [3.3.3 Component Types](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [3.3.4 Connectors](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [3.3.5 Port Groups](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.4 Port Interfaces](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.4.1 Overview](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.4.2 Port Interfaces](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [3.4.2.1 Elements of Application Interface](#page-26-0) . . . . . . . . . . . . 27

[3.5 Data Types](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.5.1 Overview](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.5.2 Properties of Data Definitions](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [3.5.3 Data Type Categories](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [3.5.4 Application Data Types](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . 38 [3.5.5 Sub-classes of ApplicationDataType](#page-38-0) . . . . . . . . . . . . . . . 39 [3.5.5.1 Deferred Data Type](#page-38-1) . . . . . . . . . . . . . . . . . . . . 39 [3.5.6 Type Tracing](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.5.6.1 Deferred Data Type](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42

3 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

[2.1 Background](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2 Usage](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.1 General](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.2 AUTOSAR Specific](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.3 Modeling Approach](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.3.1 Meta-Model Choice](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.3.2 Bottom-up vs Top-down](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . 14 [2.3.2.1 Top-down](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.3.2.2 Bottom-up](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.3.3 Meta-class selection](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . 14

[1.1 Document Structure](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Document Conventions](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Requirements Tracing](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.4 Scope and Limitations](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[4 Requirements](#page-42-0) 43

[A Reference Material](#page-43-0) 44

[B Mentioned Class Tables](#page-44-0) 45

[C Examples](#page-53-0) 54

[D Splitable Elements in the Scope of this Document](#page-55-0) 56

[E Variation Points in the Scope of this Document](#page-56-0) 57

[F Change History](#page-57-0) 58

[R19-11](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [F.1.1 Added Specification Items in R19-11](#page-57-2) . . . . . . . . . . . . . . . 58 [F.1.2 Changed Specification Items in R19-11](#page-58-0) . . . . . . . . . . . . . 59 [F.1.3 Deleted Specification Items in R19-11](#page-58-1) . . . . . . . . . . . . . . 59 [F.1.4 Added Constraints in R19-11](#page-58-2) . . . . . . . . . . . . . . . . . . . 59 [F.1.5 Changed Constraints in R19-11](#page-58-3) . . . . . . . . . . . . . . . . . 59 [F.1.6 Deleted Constraints in R19-11](#page-59-0) . . . . . . . . . . . . . . . . . . 60

[R20-11](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [F.2.1 Added Specification Items in R20-11](#page-59-2) . . . . . . . . . . . . . . . 60 [F.2.2 Changed Specification Items in R20-11](#page-60-0) . . . . . . . . . . . . . 61 [F.2.3 Deleted Specification Items in R20-11](#page-60-1) . . . . . . . . . . . . . . 61 [F.2.4 Added Constraints in R20-11](#page-60-2) . . . . . . . . . . . . . . . . . . . 61 [F.2.5 Changed Constraints in R20-11](#page-61-0) . . . . . . . . . . . . . . . . . 62 [F.2.6 Deleted Constraints in R20-11](#page-61-1) . . . . . . . . . . . . . . . . . . 62

[R21-11](#page-61-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [F.3.1 Added Specification Items in R21-11](#page-61-3) . . . . . . . . . . . . . . . 62 [F.3.2 Changed Specification Items in R21-11](#page-62-0) . . . . . . . . . . . . . 63 [F.3.3 Deleted Specification Items in R21-11](#page-62-1) . . . . . . . . . . . . . . 63 [F.3.4 Added Constraints in R21-11](#page-62-2) . . . . . . . . . . . . . . . . . . . 63 [F.3.5 Changed Constraints in R21-11](#page-62-3) . . . . . . . . . . . . . . . . . 63 [F.3.6 Deleted Constraints in R21-11](#page-63-0) . . . . . . . . . . . . . . . . . . 64

[R22-11](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [F.4.1 Added Specification Items in R22-11](#page-63-2) . . . . . . . . . . . . . . . 64 [F.4.2 Changed Specification Items in R22-11](#page-63-3) . . . . . . . . . . . . . 64

[F.1 Change History of this document according to AUTOSAR Release](#page-57-1)

[F.2 Change History of this document according to AUTOSAR Release](#page-59-1)

[F.3 Change History of this document according to AUTOSAR Release](#page-61-2)

[F.4 Change History of this document according to AUTOSAR Release](#page-63-1)

4 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

[C.1 Example ARXML for a System](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . 54 [C.2 Example ARXML for Software Components](#page-53-2) . . . . . . . . . . . . . . . . 54 [C.3 Data type tracing](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55

[4.1 Overview](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[A.1 Terms and Abbreviations](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [A.2 Imposition Times](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[F.4.3 Deleted Specification Items in R22-11](#page-63-4) . . . . . . . . . . . . . . 64 [F.4.4 Added Constraints in R22-11](#page-63-5) . . . . . . . . . . . . . . . . . . . 64 [F.4.5 Changed Constraints in R22-11](#page-63-6) . . . . . . . . . . . . . . . . . 64 [F.4.6 Deleted Constraints in R22-11](#page-63-7) . . . . . . . . . . . . . . . . . . 64

[R23-11](#page-63-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [F.5.1 Added Specification Items in R23-11](#page-63-9) . . . . . . . . . . . . . . . 64 [F.5.2 Changed Specification Items in R23-11](#page-64-0) . . . . . . . . . . . . . 65 [F.5.3 Deleted Specification Items in R23-11](#page-64-1) . . . . . . . . . . . . . . 65 [F.5.4 Added Constraints in R23-11](#page-64-2) . . . . . . . . . . . . . . . . . . . 65 [F.5.5 Changed Constraints in R23-11](#page-64-3) . . . . . . . . . . . . . . . . . 65 [F.5.6 Deleted Constraints in R23-11](#page-64-4) . . . . . . . . . . . . . . . . . . 65

[R24-11](#page-64-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [F.6.1 Added Specification Items in R24-11](#page-64-6) . . . . . . . . . . . . . . . 65 [F.6.2 Changed Specification Items in R24-11](#page-64-7) . . . . . . . . . . . . . 65 [F.6.3 Deleted Specification Items in R24-11](#page-64-8) . . . . . . . . . . . . . . 65 [F.6.4 Added Constraints in R24-11](#page-65-0) . . . . . . . . . . . . . . . . . . . 66 [F.6.5 Changed Constraints in R24-11](#page-65-1) . . . . . . . . . . . . . . . . . 66 [F.6.6 Deleted Constraints in R24-11](#page-65-2) . . . . . . . . . . . . . . . . . . 66

[F.5 Change History of this document according to AUTOSAR Release](#page-63-8)

[F.6 Change History of this document according to AUTOSAR Release](#page-64-5)

5 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

**References**

<span id="page-5-2"></span>[3] Meta Model

<span id="page-5-6"></span>[7] Glossary

<span id="page-5-0"></span>[1] Standardization Template

AUTOSAR\_CP\_EXP\_VFB

<span id="page-5-3"></span>[4] Generic Structure Template

<span id="page-5-4"></span>[5] Software Component Template

<span id="page-5-5"></span>[6] Methodology for Adaptive Platform AUTOSAR\_AP\_TR\_Methodology

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_MMOD\_MetaModel

<span id="page-5-1"></span>[2] Virtual Functional Bus

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

6 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

<span id="page-6-0"></span>**1 Introduction**

dation (FO).

<span id="page-6-1"></span>**1.1 Document Structure**

The document is structured in the following way:

limitations in the specification and requirement tracing.

Section [4](#page-42-0) annotation and traceability of requirements.

Section [C](#page-53-0) example ARXML listings and models.

<span id="page-6-2"></span>**1.2 Document Conventions**

AUTOSAR XML Schema.

tool.

This document contains the specification of the design of an AUTOSAR abstract platform (XP). Due to the specification being abstract of the AUTOSAR adaptive platform ( AP) and AUTOSAR classic platform (CP), it is released as part of the AUTOSAR foun-

Section [1](#page-6-0) (this chapter) documents the terms, abbreviations, conventions; scope and

Section [2](#page-10-0) provides a description of the big picture, sets the background reasons and motivation for the specification and usage principles for intended stakeholders. Addi-

Section [3](#page-15-0) dives into the design aspects of an *abstract platform*. The modeling is described along with constraints and specification items. The sub-sections detail the

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-50-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-50-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

7 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

tionally, the general modeling approach and modeling decisions are described.

methodology, the modeling of the VFB elements and the data types.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-44-1) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

8 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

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

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

9 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

Traceability ([\[1\]](#page-5-0)).

<span id="page-8-0"></span>**1.3 Requirements Tracing**

([\[1\]](#page-5-0)).

None.

<span id="page-9-0"></span>**1.4 Scope and Limitations**

signal based, service based or abstract.

the AUTOSAR Foundation.

software interfaces, see [3.5.](#page-31-0)

on application level data types.

[3.2.](#page-16-0)

In the AUTOSAR timeline, the XP specification was added after the CP and AP. It is also independent of the existing CP/APs, and for that reason, it is released as part of

The XP uses the terms: VFB and [VFB++](#page-43-3). The AUTOSAR VFB is conceptually described in [\[2\]](#page-5-1). While that document resides in the CP, the general principles in [\[2\]](#page-5-1) chapter "Overall mechanisms and concepts" also apply to AP and XP. In particular the idea of a VFB level view applies in modeling terms to the set of those meta-model artifacts i.e. components, ports, interfaces, connectors used to describe the functional inter-ECU communications. This is independent of whether the platform under discussion is

An XP [VFB++](#page-43-3) description is a purely software functional design description. It is inde-

An XP description has its technical borders. The basis of an XP description shall be an AUTOSAR [System](#page-18-0) description. This fits together with general methodology of AUTOSAR to root the description of an AUTOSAR system in an own description, see

The scope of the XP system description is, on VFB level, from the outlining of the SWC design down to the detailing of the definition of application level data types in the

See [TPS\_SWCT\_01229], [TPS\_SWCT\_01230] and [TPS\_SWCT\_01236] for details

10 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

pendent of topology and deployment and thus does not describe these.

The existing AUTOSAR meta-model provides a means to comprehensively design and deploy applications on CP ECUs and AP Machines. Depending on the intended chosen platform for concrete deployment, the feature/function design model is (intentionally)

A system designer is drawn in advance into a concrete decision whether to design and deploy on AP or CP or indeed non-AUTOSAR platform. The design choices become

**Figure 2.1: Placement of an abstract platform**

An system designer at an early **software** design stage may not necessarily care about for example what type of concrete component shall implement the function, or, which

Rather the designer just wants to model the interaction between the functional software blocks and specify the basics: i.e. signal names, the directional flow of the data (providers/consumers) and the physical data types. Further refinement of the design

In methodology terms, this dovetails quite neatly to the whole design approach of AUTOSAR - whereby typically a staged approach to design is used. Foreseeably, this would be generally more suited to a *green-fields* or *blank-page* design methodology implemented in the OEM - in contrast to other types of design methodology, e.g. where

The specification aims to provide a system description of a functional model. It further allows requirement annotation and general traceability of model elements including requirements and functional elements. The abstract description may provide a higher level view of a system, to help a system designers "step back" from early decisions

11 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

<span id="page-10-0"></span>**2 Concept**

<span id="page-10-1"></span>**2.1 Background**

tightly coupled to the choice of platform.

therefore biased by the intended deployment platform.

type of concrete interface provides the required data.

the supplier has very limited technical design decision.

<span id="page-10-2"></span>**2.2 Usage**

<span id="page-10-3"></span>**2.2.1 General**

will be done in a downstream stage, i.e. separation of concerns.

about deployment, or indeed whether to defer that decision to a downstream design

While the principal use-cases are founded for AP and CP, it is not (by design) intended to be exclusive to those platforms. Usage with *other* automotive or non-automotive

Standardized Non-AUTOSAR systems have their own domain-specific models/IDLs and it is not within the scope of the XP to try to determine what these domain-specific models/IDLs are - or indeed, whether they should be accommodated in the scope of the XP. Rather, the intention is that through domain-specific tooling some form of model-to-model translation/derivation can be done from an XP description to a non-

<span id="page-11-1"></span>**Figure 2.2: General relationship between abstract and concrete level standards**

There is not a *hard* modeling dependency between an XP and a AP/CP platform view in the sense that the concrete level depends on the abstract. The methodological approach does not forbid a system designer bypassing entirely an XP model and de-

12 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

.

signing only in an AP/CP model to achieve the desired result[1](#page-11-2)

domains should also be possible as shown in Figure [2.2.](#page-11-1)

stage or to a supplier(s).

AUTOSAR model.

<span id="page-11-0"></span>**2.2.2 AUTOSAR Specific**

<span id="page-11-2"></span><sup>1</sup>backwards compatibility

Nevertheless, with the support of tooling and tracing, it should be similarly entirely

An example scenario is shown in Figure [2.3.](#page-12-2) An abstract platform model with several levels of compositions of [XSC](#page-43-4)s of different flavors, is derived to parallel AP/CP models. In this case a split of the XP model is shown, but in general, any number of permutations

<span id="page-12-2"></span>**Figure 2.3: Relationship between AUTOSAR Abstract, Classic and Adaptive models**

If the goal is to allow an abstract design, it could be argued that the chosen M2 model should also be abstract (of AUTOSAR). However, while the abstract design should be open to designers of *non-AUTOSAR platform*s to utilize, the primary focus is usage

For that reason, the argumentation of using the AUTOSAR Meta-Model [\[3\]](#page-5-2) as the basis for the M2 level modeling approach is solidified. The XP is designed using the AUTOSAR meta-model, but should not restrict usage of abstract designs to AUTOSAR.

13 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

possible to create an XP out of an AP/CP description.

<span id="page-12-0"></span>**2.3 Modeling Approach**

within the AUTOSAR domain i.e. AP/CP.

<span id="page-12-1"></span>**2.3.1 Meta-Model Choice**

could be possible include a full derivation to either platform.

<span id="page-13-0"></span>**2.3.2 Bottom-up vs Top-down**

Support::Documentation Block".

<span id="page-13-1"></span>**2.3.2.1 Top-down**

of a new concrete model.

<span id="page-13-2"></span>**2.3.2.2 Bottom-up**

an XP description.

<span id="page-13-3"></span>**2.3.3 Meta-class selection**

classes or create new meta-classes.

define this.

platforms.

Based on the assumption of the meta-model choice in [2.3.1,](#page-12-1) the next point is how to approach the creation of an abstract platform model. In very general terms, there are two possible approaches: bottom-up and top-down. Note: AUTOSAR supports tracing between models with dedicated meta-model artifacts in [\[4\]](#page-5-3) chapter "Documentation

If an XP model is created top-down, the [VFB++](#page-43-3) functional interactions are modeled using a *green fields* approach - this abstract model is then traced through to the creation

If the concrete model shall be an AUTOSAR model this involves deriving the [VFB++](#page-43-3) view to the VFB view in the respective AP/CP. If the concrete model is a non-AUTOSAR

While this approach offers more freedom to design, there is a risk of specifying an XP which, in the end, is too distant from the needs of the existing platforms. The more

If an XP model is created by bottom-up, an existing concrete platform model is taken as the basis for the content. This in practice means that this form of XP description is immediately *more* valid than the former approach because it already has a basis in a concrete platform model. This approach would also allow for an automated creation of

If the concrete model is an AP and CP model, the existing VFB view in the AP/CP platforms should be abstracted upstream to create the XP [VFB++](#page-43-3) model. If the concrete model is a non-AUTOSAR model it is in the domain of the non-AUTOSAR model to

With this approach, the XP design is better guaranteed to fit well with the existing

Having decided on the general approach for the design of the XP, the next question is which approach to use regarding meta-class selection, i.e. re-use existing meta-

14 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

model it is in the domain of the non-AUTOSAR model to define this.

likely approach therefore is to favor the bottom-up method.

While the AP and CP are based on different architecture principles, they mostly share the same modeling principles on VFB level and thus the VFB modeling. The approach is therefore to examine the VFB level model in both platforms as a primary basis and

The existing AUTOSAR meta-model, especially the specification of the AUTOSAR Software-Component Template [\[5\]](#page-5-4) already provides a good basis to comprehensively design a software component model. The principles therein may also be found in other

It may be that any given identical meta-class may be used in any of the XP, AP or CP platforms. This approach is similar to that used when designing the AP meta-model, and similarly, it is necessary to either extend meta-classes with XP specifics and con-

15 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

the non-AUTOSAR platforms as a secondary basis.

more generic non-AUTOSAR component models.

strain them to the XP ([TPS\_GST\_00372]).

<span id="page-15-0"></span>**3 Abstract Platform**

downstream implementation platform.

meta-model as the basis for modeling.c

CP/AP in an XP) however, is allowed.

An abstract platform system description provides the possibility to achieve a higherlevel software view on the system. An architect can decide during design time which

A level of architectural freedom through abstraction is attained by formally describing the functional interactions on a *component model* level, but without fixing details of any

dAn abstract platform system description allows a platform independent specification

dAn abstract platform description uses those VFB level elements in the AUTOSAR

AUTOSAR CP/AP models are still the basis for platform specific software design and should remain independent of an XP. To preserve the separation of concerns, it should be avoided that AUTOSAR CP/AP models use XP artifacts. The inverse case (usage of

This is enforced by utilizing the tagging mechanism to place platform specific restrictions on those XP artifacts to exclude their visibility in CP/AP models. Refer to [TPS\_- GST\_00372] in [\[4\]](#page-5-3) chapter "Usage of UML in AUTOSAR Templates::UML Tags" for an

dAn abstract platform model is wholly independent of concrete platform models.c

16 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

<span id="page-15-3"></span>**[TPS\_APSD\_01000] Principle of an abstract platform system description**

of the functional interactions of inter-connected software components.c

<span id="page-15-4"></span>**[TPS\_APSD\_01001] VFB level modeling of an abstract platform**

<span id="page-15-5"></span>**[TPS\_APSD\_01002] Agnosticism of deployment aspects**

dAn abstract platform is agnostic of deployment aspects.c

<span id="page-15-6"></span>**[TPS\_APSD\_01035] Placement of an abstract platform model**

type of downstream AUTOSAR system description to use.

<span id="page-15-1"></span>**3.1 Methodology**

<span id="page-15-2"></span>**3.1.1 Overview**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

explanation of tagging.

*Status:* DRAFT

<span id="page-16-3"></span>**[TPS\_APSD\_01003] Exclusion of abstract platform artifacts to an AUTOSAR con-**

dThe abstract platform uses the mmt.RestrictToStandards="FO" meta-model tag to semantically exclude abstract platform meta-model artifacts from other platforms

As seen in [3.1,](#page-16-2) in a methodological view the XP System Description is decoupled

Currently, there is no further detailed specification of e.g. roles, sub-tasks or deliverables (this may be added in a future release) - it is therefore advised to apply the same

<span id="page-16-2"></span>**Figure 3.1: Abstract Platform System Description in Methodology**

As per existing system descriptions in AP and CP, an XP needs its own system description to distinguish XP content from other types of system descriptions/extracts. The basis for all AUTOSAR system descriptions/extracts is the meta-class [System](#page-18-0) and as with other AUTOSAR system descriptions, the [category](#page-48-0) shall be used to identify the

17 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

(see [TPS\_GST\_00372], [TPS\_GST\_00429], [TPS\_GST\_00430]).c

completely from the equivalent System Descriptions in CP and AP.

methodology steps from [\[6\]](#page-5-5) since they are in most cases aligned.

**crete platform** *Status:* DRAFT

<span id="page-16-0"></span>**3.2 System Model**

<span id="page-16-1"></span>**3.2.1 Overview**

content.

<span id="page-17-1"></span>**[TPS\_APSD\_01004] System [category](#page-48-0) for a system description with Abstract**

dThe [System](#page-18-0) element that contains design artifacts that are relevant for an Abstract

System

RootSwCompositionPrototype

«atpVariation,atpSplitable»

CompositionSwComponentType

«isOfType»

0..1

{redefines atpType}

**Figure 3.2: Modeling of an Abstract Platform [System](#page-18-0)**

As with other types of [System](#page-18-0)s in AP and CP, the [RootSwCompositionProto](#page-18-1)[type](#page-18-1) in an XP references a [CompositionSwComponentType](#page-21-0) as the root composition. With reference to [\[TPS\\_APSD\\_01019\]](#page-19-4), this has the semantics of just a plain old

18 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

+ systemVersion: RevisionLabelString [0..1]

+rootSoftwareComposition 0..1

+softwareComposition

-

ARElement AtpStructureElement UploadableDesignElement

 

AtpPrototype Identifiable

---

\$%&'-

 ! -"#

"")" )

" ( )

SwComponentType

**Platform content** *Status:* DRAFT

c

Platform shall have the [category](#page-48-0):

See [C.1](#page-53-1) for an example ARXML listing.

<span id="page-17-0"></span>**3.2.2 Root Composition**

composition.

• ABSTRACT\_PLATFORM\_SYSTEM\_DESCRIPTION.

atp.Splitkey=mapping.shortName, mapping.variation

all software components in the System in a hierarchical

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

*Class* **System**

rootSoftware Composition

software Composition

*Package* M2::AUTOSARTemplates::SystemTemplate

*UploadablePackageElement Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

[RootSwComposition](#page-18-1)

<span id="page-18-2"></span>[Prototype](#page-18-1)

*Class* **RootSwCompositionPrototype**

given System.

[CompositionSw](#page-21-0) [ComponentType](#page-21-0)

*Package* M2::AUTOSARTemplates::SystemTemplate

*Note* The top level element of the Abstract Platform System Description. **Tags:** atp.recommendedPackage=Systems

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*,

mapping SystemMapping \* aggr **Stereotypes:** atpSplitable; atpVariation

systemVersion RevisionLabelString 0..1 attr Version number of the System Description.

This may for example be a more or less complete VFB++ description.

Prototypes, PortInterfaces, VariableDataPrototypes, etc.).

*Aggregated by AtpClassifier*.atpFeature, [System.](#page-18-0)[rootSoftwareComposition](#page-18-2) *Attribute Type Mult. Kind Note*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *[Referrable](#page-51-0)*

<span id="page-18-1"></span>**Table 3.1: System**

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within a

software composition will often contain empty compositions which represent subsystems.

**Table 3.2: RootSwCompositionPrototype**

19 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

<span id="page-18-0"></span>*[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *PackageableElement*, *[Referrable](#page-51-0)*, *UploadableDesignElement*,

**Tags:**

structure.

Therefore the RootSwComposition will only occasionally contain all atomic software components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port

**Tags:**

Point.shortLabel

vh.latestBindingTime=postBuild

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

0..1 tref We assume that there is exactly one top-level composition

**Stereotypes:** isOfType

that includes all Component instances of the system.

<span id="page-19-0"></span>**3.3 Software Component Model**

in the permitted types of software components shown later.

precision and targets a more generic typing of SWCs.

<span id="page-19-2"></span>**3.3.2 Component Compositions**

<span id="page-19-3"></span>**3.3.2.1 SwComponentPrototypes**

[SwComponentType](#page-21-0)s as the contained [type](#page-22-2).

**[tionSwComponentType](#page-21-0) in an abstract platform**

*Status:* DRAFT

*Status:* DRAFT

The XP software component model follows generally the aspects laid out in [\[5\]](#page-5-4) chapter "Overview::Software Components...". The principles of reusability of SWCs and the type-prototype pattern are applicable in an XP, albeit in most cases, with a more restrictive view than the concrete platforms. An example of this more restrictive view is

Another feature taken over from [\[5\]](#page-5-4) is the ability to specify a hierarchy of SWCs of arbitrary complexity. In contrast to the CP software component model which specifies precise atomic SWC types with precise use cases in mind; the XP relaxes this kind of

The XP SWC model allows a component design which does not force any intended downstream usage to the designer, but nevertheless allows a limited set of indicators

This [\[TPS\\_APSD\\_01006\]](#page-19-5) is no different than in AP and CP which handle encapsulation of SWCs the same. The modeling principles of compositions and encapsulation are suitably explained in [\[5\]](#page-5-4) chapters "Composition::Overview" and "Composi-

[\[TPS\\_APSD\\_01005\]](#page-21-1) to identify the intended usage of the component.

tion::SwComponentPrototype" and do not need to be further detailed here.

<span id="page-19-5"></span>**[TPS\_APSD\_01006] Recursive component definition in an abstract platform**

dAn abstract component design allows recursive depth-wise definition of components.c

The meta-class [CompositionSwComponentType](#page-21-0) aggregates [SwComponentPro](#page-22-0)[totype](#page-22-0) in the role [component](#page-21-2) which facilitates the modeling of an arbitrary nesting of components of [SwComponentType](#page-22-1)s. However, the XP only utilizes [Composition-](#page-21-0)

<span id="page-19-4"></span>**[TPS\_APSD\_01019] Typing of [SwComponentPrototype](#page-22-0)s used in a [Composi-](#page-21-0)**

dThe [SwComponentPrototype](#page-22-0).[type](#page-22-2) aggregated in a [CompositionSwCompo-](#page-21-0)

20 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

[nentType](#page-21-0) shall be [CompositionSwComponentType](#page-21-0) in an abstract platform.c

<span id="page-19-1"></span>**3.3.1 Overview**

In an XP, an designer should have the freedom to design a [VFB++](#page-43-3) hierarchical SWC model in a rather free-floating manner. The SWCs can be described by utilizing a subset

The approach is to allow a modeling of a generic type of component, [Composition-](#page-21-0)[SwComponentType](#page-21-0) as the generic component type. In other words, an abstract platform component is not bound to a specific use case. The [CompositionSwCompo](#page-21-0)[nentType](#page-21-0) inherits from the [category](#page-48-0) attribute from [Identifiable](#page-47-0) which means it can be assigned a subset of a [category](#page-48-0)s to specify the functional intent of the

SwComponentType

«atpVariation,atpSplitable»

+outerPort 0..\*

AtpStructureElement Identifiable PortGroup

«atpVariation,atpSplitable» +portGroup 0..\*

«instanceRef»

+innerGroup 0..\*

<span id="page-20-0"></span>**3.3.3 Component Types**

of intended component types.

AtpPrototype SwComponentPrototype

+component 0..\*

AtpStructureElement SwConnector

+connector 0..\*

stricted depending on the intent.

component type.

CompositionSwComponentType

«isOfType»

{redefines atpType}

+type 0..1

-

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

**Figure 3.3: Modeling of Abstract Platform Components**

Since [CompositionSwComponentType](#page-21-0) is used in this way instead of a designated [AtomicSwComponentType](#page-45-0), it means [CompositionSwComponentType](#page-21-0) is used all the way down the component hierarchy tree. To distinguish between the cases where a [CompositionSwComponentType](#page-21-0) is designated as an actual plain composite software component, or as a 'quasi' atomic software component the [category](#page-48-0) is re-

Without [\[constr\\_6803\]](#page-21-3), it is very arbitrary how to trace the usage of a component between an XP and a concrete platform - foreseeably the abstract component could only be derived by default to say an arbitrary representation in a downstream platform and it would be a pure manual step and not allow for any future automation. Usage of the [category](#page-48-0) should therefore allow an architect to specify some finer detailing of the

21 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

component.

AUTOSAR FO R24-11

ARElement AtpBlueprint AtpBlueprintable AtpType

AtpBlueprintable AtpPrototype PortPrototype

«atpVariation,atpSplitable» +port 0..\*

<span id="page-21-1"></span>**[TPS\_APSD\_01005] Identification of component types in an abstract platform**

dThe abstract platform uses the [category](#page-48-0) of the [CompositionSwComponentType](#page-21-0) as a means to optionally identify the intended usage of the [CompositionSwCompo-](#page-21-0)

<span id="page-21-3"></span>**[constr\_6803] Standardized values of [CompositionSwComponentType](#page-21-0).[cate-](#page-48-0)**

dIn a [System](#page-18-0) with the [category](#page-48-0) set to AB-STRACT\_PLATFORM\_SYSTEM\_DESCRIPTION, any [CompositionSwComponent-](#page-21-0)[Type](#page-21-0) which is referenced by a [SwComponentPrototype](#page-22-0) in the role [type](#page-22-2) shall have

<span id="page-21-5"></span>**[TPS\_APSD\_01020] Semantics of a [CompositionSwComponentType](#page-21-0) of [cate-](#page-48-0)**

dA composition of [category](#page-48-0) XP\_COMPONENT\_APPLICATION in an abstract platform

*Note* A CompositionSwComponentType aggregates [SwComponentPrototype](#page-22-0)s (that in turn are typed by

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

22 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

*[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *PackageableElement*, *[Referrable](#page-51-0)*, *[SwComponentType](#page-22-1)*

<span id="page-21-4"></span>**Tags:**

<span id="page-21-0"></span>SwComponentTypes) as well as SwConnectors for primarily connecting [SwComponentPrototype](#page-22-0)s among each others and towards the surface of the CompositionSwComponentType. By this means, a

\* aggr **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

Point.shortLabel

atp.Splitkey=component.shortName, component.variation

*Status:* DRAFT

*Status:* DRAFT *Imposition time:* [IT\\_Apsd](#page-43-5)

the [category](#page-48-0) set to:

*Status:* DRAFT

• [XP\\_COMPONENT\\_APPLICATION](#page-21-4)

**[gory](#page-48-0) XP\_COMPONENT\_APPLICATION**

See [C.2](#page-53-2) for an example ARXML listing.

*Class* **CompositionSwComponentType**

*Aggregated by* ARPackage.element

<span id="page-21-2"></span>[Prototype](#page-22-0)

component [SwComponent](#page-22-0)

represents an application software component.c

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

hierarchical structures of software-components can be created. **Tags:** atp.recommendedPackage=SwComponentTypes

[nentType](#page-21-0).c

**[gory](#page-48-0)**

c

connection among [PortPrototype](#page-50-0)s. They can have

[CompositionSwComponentType](#page-21-0). Details are refined

atp.Splitkey=connector.shortName, connector.variation

PhysicalDimensionMappingSet that is applicable in

The aggregation of SwConnectors is subject to variability with the purpose to support variant data flow.

**Stereotypes:** atpSplitable; atpVariation

[CompositionSwComponentType](#page-21-0). The PhysicalDimensionMappings contained in the PhysicalDimensionMappingSet shall be taken into account for the assessment of the compatibility of PhysicalDimensions in the context of creation of a PortInterfaceMapping in the scope of the

[CompositionSwComponentType](#page-21-0).

vh.latestBindingTime=postBuild

the context of the enclosing

**Stereotypes:** isOfType

many roles in the context of a

by subclasses.

Point.shortLabel

**Tags:**

0..1 ref This reference identifies the

4

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

<span id="page-22-0"></span>**Table 3.3: CompositionSwComponentType**

<span id="page-22-1"></span>**Table 3.4: SwComponentPrototype**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *PackageableElement*, *[Referrable](#page-51-0) Subclasses [AtomicSwComponentType](#page-45-0)*, [CompositionSwComponentType,](#page-21-0) ParameterSwComponentType

5

23 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

*Class* **CompositionSwComponentType**

PhysicalDimension MappingSet

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-21-0)[component](#page-21-2)

<span id="page-22-2"></span>type [SwComponentType](#page-22-1) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *[Referrable](#page-51-0)*

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

physical Dimension Mapping

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

atp.Splitkey=portGroup.shortName, portGroup.variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=-10

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

4

Type can communicate.

PortPrototypes.

**Tags:**

Label

**Tags:**

**Tags:**

**Table 3.5: SwComponentType**

While support for modeling of port connectors in an XP entirely makes sense for certain downstream architectures, in others it doesn't. Especially for SOA based platforms it can be argued that they are superfluous - SOA middlewares typically only create the "connection" when the provided service is "found" during run time after the other side

dThe XP allows modeling of connectors, but defers their concrete application to a down-

In other words, the XP is agnostic of the concrete platform, but to facilitate a usage of connectors in a concrete platform where they have real semantics, it does not prohibit

The XP therefore takes over the modeling of connectors from [\[5\]](#page-5-4) chapter

24 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

<span id="page-23-2"></span>**[TPS\_APSD\_01012] Modeling of connectors in an abstract platform**

Point.shortLabel

<span id="page-23-1"></span>port [PortPrototype](#page-50-0) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

*Class SwComponentType* (abstract)

SwComponent Documentation

swComponent Documentation

<span id="page-23-0"></span>**3.3.4 Connectors**

has initiated a search.

*Status:* DRAFT

stream platform.c

"Overview::Composition::Connectors".

their use.

Port grouping is fairly standard in component models, though it is really at the discretion of the model itself what the semantic meaning of a port group is. Several scenarios are possible such as limiting inclusion of discrete ports in discrete groups or allowing discrete ports to be mapped into different groups. Some models define an abstract port group as being a composition which may be further decomposed in a downstream

dAssigning discrete ports to zero or more port groups shall be possible in an abstract

The XP follows the same general principles laid down in [\[5\]](#page-5-4) chapter "Overview::Port Interface...". The XP restricts the model to disallow that the same port is read/write.

dAn abstract platform port is either in the role of requirer or provider but not both.c

25 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

<span id="page-24-4"></span>**[TPS\_APSD\_01009] Grouping of ports in an abstract platform**

<span id="page-24-3"></span>**[TPS\_APSD\_01007] Prototyping of ports in an abstract platform**

<span id="page-24-0"></span>**3.3.5 Port Groups**

platform.

platform.c

*Status:* DRAFT

<span id="page-24-2"></span>**3.4.1 Overview**

*Status:* DRAFT

<span id="page-24-1"></span>**3.4 Port Interfaces**

 -

ARElement AtpBlueprint AtpBlueprintable AtpType

> ---

-

AtpBlueprintable AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

{redefines atpType}

0..1

«isOfType»

+requiredInterface

**Figure 3.4: Modeling of Abstract Platform Ports**

The XP does not mandate for specific types of [PortInterface](#page-29-0)s. Whereas in CP/AP, the respective VFB models in each, specify specific types of [PortInterface](#page-29-0)s for an intended functional usage, e.g.: AP ServiceInterface is intended for a SOA based

The XP does allow to provide some further semantics to a [ApplicationInterface](#page-30-0) to indicate an intended usage for a certain port via [ApplicationInterface](#page-30-0).[cate](#page-48-0)[gory](#page-48-0). This serves as a hint which may be optionally considered when deriving (if it has a semantic meaning on the downstream platform), even though the [Application-](#page-30-0)[Interface](#page-30-0) itself does convey anything relating to the functional usage or underlying

dThe abstract platform does not semantically bind types of [PortInterface](#page-29-0)s to a

26 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

deployment, the XP opts for an interface type which could be applied generically.

<span id="page-25-1"></span>**[TPS\_APSD\_01008] Generic typing of interfaces in an abstract platform**

SwComponentType

«atpVariation,atpSplitable» +port 0..\*

PortPrototype

AbstractProvidedPortPrototype AbstractRequiredPortPrototype

PPortPrototype RPortPrototype

«isOfType»

0..1

signaling architecture between ports [\[TPS\\_APSD\\_01010\]](#page-26-1).

{redefines atpType}

+providedInterface

<span id="page-25-0"></span>**3.4.2 Port Interfaces**

*Status:* DRAFT

particular functional usage.c

PortInterface

ApplicationInterface

<span id="page-26-1"></span>**[TPS\_APSD\_01010] Agnosticism of abstract platform interfaces to middleware**

dAn abstract platform interface is agnostic of both architecture and any middleware

dA [ApplicationInterface](#page-30-0) inherits from a [PortInterface](#page-29-0) and provides an functionally agnostic [PortInterface](#page-29-0) type to allow data exchange between [PortProto-](#page-50-0)

<span id="page-26-2"></span>**[constr\_6807] Exclusivity of a [ApplicationInterface](#page-30-0) to an Abstract Platform**

dA [ApplicationInterface](#page-30-0) shall not type a [PortPrototype](#page-50-0) unless the [category](#page-48-0)

The make-up of a [ApplicationInterface](#page-30-0) borrows from the approach taken in the AP ServiceInterface to allow flexibility as to the choice of how data is exchanged.[1](#page-26-3)

It is possible that a downstream platform only supports atomic interface types, in this case, during derivation, the individual elements of a [ApplicationInterface](#page-30-0) must be mapped to discrete atomic interfaces. Obviously, this may have an impact on ports which would then need to be created or alternatively some facade pattern employed.

<span id="page-26-4"></span>**[TPS\_APSD\_01022] Semantics of a [ApplicationInterface](#page-30-0)**

of the [System](#page-18-0) is ABSTRACT\_PLATFORM\_SYSTEM\_DESCRIPTION.c

The rationale for [\[constr\\_6807\]](#page-26-2) is grounded in [\[TPS\\_APSD\\_01003\]](#page-16-3).

<span id="page-26-5"></span>**[TPS\_APSD\_01023] Elements of a [ApplicationInterface](#page-30-0)**

• [Field](#page-47-1) aggregated in the role [attribute](#page-30-4).

[ApplicationInterface](#page-30-0) offers more flexibility.

dA [ApplicationInterface](#page-30-0) allows the following forms of data exchange:

• [VariableDataPrototype](#page-31-2) aggregated in the role [indication](#page-30-3).

<span id="page-26-3"></span><sup>1</sup>An alternative approach to a [ApplicationInterface](#page-30-0) could be to use CP style atomic interfaces (a singular message exchange element). However, the aggregation of singular exchange elements in a

27 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

• [ClientServerOperation](#page-30-1) aggregated in the role [command](#page-30-2).

<span id="page-26-0"></span>**3.4.2.1 Elements of Application Interface**

**deployments**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

c

[type](#page-50-0)s.c

deployment options.c

*Status:* DRAFT *Imposition time:* [IT\\_Apsd](#page-43-5)

<span id="page-27-1"></span>**[TPS\_APSD\_01024] Semantics of a [ApplicationInterface](#page-30-0).[command](#page-30-2)**

and executed on the side of the provider (server).c

dA [command](#page-30-2) is a RPC with optional function arguments, called by the requirer (client)

dAn [indication](#page-30-3) is a plain block of data that shall be updated (indicated) by the

dAn attribute (analogous to a "field" in a class/object) offers the combined features of a [command](#page-30-2) and [indication](#page-30-3). A requirer (client) side entity may get or set an [attribute](#page-30-4) or, receive an [indication](#page-30-3) from a provider (server) side entity when the value of the [attribute](#page-30-4) has been updated (irrespective of whether the value has

• a [hasGetter](#page-47-2): setting [hasGetter](#page-47-2) to TRUE/FALSE is equivalent to allowing/for-

• a [hasSetter](#page-47-3): setting [hasSetter](#page-47-3) to TRUE/FALSE is equivalent to allowing/for-

• a [hasNotifier](#page-47-4): setting [hasNotifier](#page-47-4) to TRUE/FALSE is equivalent to allowing/forbidding the provider (server) to send notification updates to the requirer (client) when the attribute value has changed (irrespective of whether the value

<span id="page-27-0"></span>**[constr\_6806] Standardized values of [ApplicationInterface](#page-30-0).[category](#page-48-0)**

28 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

dThe [category](#page-48-0) of a [ApplicationInterface](#page-30-0) can be set to either:

<span id="page-27-2"></span>**[TPS\_APSD\_01025] Semantics of a [ApplicationInterface](#page-30-0).[indication](#page-30-3)**

<span id="page-27-3"></span>**[TPS\_APSD\_01039] Semantics of a [ApplicationInterface](#page-30-0).[attribute](#page-30-4)**

dA [Field](#page-47-1) supports the following attributes with associated semantics:

bidding requirer (client) side retrieval of the attribute value.

bidding requirer (client) side updating of the attribute value.

*Status:* DRAFT

*Status:* DRAFT

provider (server).c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT *Imposition time:* [IT\\_Apsd](#page-43-5)

• [XP\\_PORT\\_SECURITY](#page-28-0)

• [XP\\_PORT\\_TIMESYNC](#page-28-1)

• [XP\\_PORT\\_STORAGE](#page-28-2)

c

changed from the previous value).c

<span id="page-27-4"></span>**[TPS\_APSD\_01040] Attributes of a [Field](#page-47-1)**

has changed from the previous value).

• [XP\\_PORT\\_APPLICATION](#page-28-3)

<span id="page-28-5"></span>**[TPS\_APSD\_01026] Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)**

dA [ApplicationInterface](#page-30-0) of [category](#page-48-0) XP\_PORT\_SECURITY represents a con-

<span id="page-28-6"></span>**[TPS\_APSD\_01027] Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)**

dA [ApplicationInterface](#page-30-0) of [category](#page-48-0) XP\_PORT\_TIMESYNC represents a control port to a time synchronization entity: e.g. AP AbstractSynchronizedTimeBa-

<span id="page-28-7"></span>**[TPS\_APSD\_01028] Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)**

dA [ApplicationInterface](#page-30-0) of [category](#page-48-0) XP\_STORAGE represents a port to a storage entity used to hold persistent data: e.g. AP PersistencyInterface or CP

<span id="page-28-8"></span>**[TPS\_APSD\_01029] Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)**

dA [ApplicationInterface](#page-30-0) of [category](#page-48-0) XP\_PORT\_APPLICATION represents a

<span id="page-28-9"></span>**[TPS\_APSD\_01038] Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)**

dA [ApplicationInterface](#page-30-0) of [category](#page-48-0) XP\_PORT\_APPLICATION represents a port to a safety entity: e.g. an AP PlatformHealthManagementInterface or an

29 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

general application data port: e.g. an AP ServiceInterface.c

trol port to a security entity: e.g. a cryptographic or authentication entity.c

• [XP\\_PORT\\_SAFETY](#page-28-4)

**XP\_PORT\_SECURITY**

**XP\_PORT\_TIMESYNC**

<span id="page-28-1"></span>*Status:* DRAFT

seInterface.c

**XP\_PORT\_STORAGE**

NvDataInterface.c

**XP\_PORT\_APPLICATION**

<span id="page-28-2"></span>*Status:* DRAFT

<span id="page-28-3"></span>*Status:* DRAFT

**XP\_PORT\_SAFETY**

equivalent CP entity.c

<span id="page-28-4"></span>*Status:* DRAFT

<span id="page-28-0"></span>*Status:* DRAFT

c

 

ARElement AtpType

!

DataPrototype

{redefines atpType}

AutosarDataPrototype

AutosarDataType

«isOfType» +type 0..1

 -

 -

 -

 
 -

ApplicationInterface

--- 

--

«atpVariation,atpSplitable»

+indication 0..\*

-

-

VariableDataPrototype AtpStructureElement

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note* – – – – –

ArgumentDataPrototype

<span id="page-29-0"></span>**Figure 3.5: Modeling of Abstract Platform interfaces**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *PackageableElement*, *[Referrable](#page-51-0) Subclasses* [ApplicationInterface,](#page-30-0) ClientServerInterface, *DataInterface*, ModeSwitchInterface, TriggerInterface

**Table 3.6: PortInterface**

30 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

Identifiable

ClientServerOperation

«atpVariation,atpSplitable» +argument 0..\*

*Class PortInterface* (abstract)

*Aggregated by* ARPackage.element

+command 0..\*

«atpVariation,atpSplitable»

+ direction: ArgumentDirectionEnum [0..1]

{ordered}

AUTOSAR FO R24-11

PortInterface

Field + hasGetter: Boolean [0..1] + hasNotifier: Boolean [0..1] + hasSetter: Boolean [0..1]

+attribute 0..\*

«atpVariation,atpSplitable»

of an Abstract Platform ApplicationInterface. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=attribute.shortName, attribute.variation

calls (with optional data arguments) defined in the context

atp.Splitkey=command.shortName, command.variation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

optional data argument) defined in the context of an

atp.Splitkey=indication.shortName, indication.variation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

*Class* **ApplicationInterface**

**Tags:**

*Aggregated by* ARPackage.element

*Class* **ClientServerOperation**

*[Referrable](#page-51-0)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Note* A remote procedure call declared within the scope of the current interface.

atp.Status=draft

*Package* M2::AUTOSARTemplates::AbstractPlatform

<span id="page-30-0"></span>calls), indications (events) and attributes (fields)

atp.recommendedPackage=Interfaces

*Attribute Type Mult. Kind Note*

*Note* This represents the ability to define a PortInterface that consists of a composition of commands (method

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *PackageableElement*, *[PortInterface](#page-29-0)*, *[Referrable](#page-51-0)*

<span id="page-30-4"></span>attribute [Field](#page-47-1) \* aggr This represents the set of attributes defined in the context

<span id="page-30-2"></span>command [ClientServerOperation](#page-30-1) \* aggr This represents the collection of commands or function

<span id="page-30-3"></span>indication [VariableDataPrototype](#page-31-2) \* aggr This represents the collection of indication or events (with

<span id="page-30-1"></span>**Table 3.7: ApplicationInterface**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*,

*Aggregated by* [ApplicationInterface.](#page-30-0)[command,](#page-30-2) *AtpClassifier*.atpFeature, ClientServerInterface.operation, Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, ServiceInterface.method

5

31 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

**Tags:**

**Tags:**

**Tags:**

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

Point.shortLabel atp.Status=draft

Point.shortLabel atp.Status=draft

ApplicationInterface.

Point.shortLabel atp.Status=draft

of an ApplicationInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

vh.latestBindingTime=blueprintDerivationTime

4

<span id="page-31-2"></span>**Table 3.8: ClientServerOperation**

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-47-0)*, *[Multilanguage](#page-50-1)*

*Aggregated by* [ApplicationInterface.](#page-30-0)[indication,](#page-30-3) *AtpClassifier*.atpFeature, BswInternalBehavior.arTypedPerInstance

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table 3.9: VariableDataPrototype**

*Note* An argument of an operation, much like a data element, but also carries direction information and is

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-47-0)*, *[Multilanguage](#page-50-1)*

**Table 3.10: ArgumentDataPrototype**

The XP *partially* takes over the AUTOSAR data typing model and principles defined in [\[5\]](#page-5-4) chapter "Data Description". With reference to [TPS\_SWCT\_01229] and the table "Abstraction Levels for Describing Data", only the *Application Data Level* shall be used.

32 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

0..1 attr This attribute specifies the direction of the argument

prototype.

gives the otherwise generic VariableDataPrototype a dedicated semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

[ArgumentDataPrototype](#page-31-3) \* aggr An argument of this ClientServerOperation

**Tags:**

Point.shortLabel

the application software layer. VariableDataPrototype is used in various contexts and the specific context

Memory, BswModuleDescription.providedData, BswModuleDescription.requiredData, BulkNvData Descriptor.bulkNvBlock, *InternalBehavior*.staticMemory, NvBlockDescriptor.ramBlock, NvDataInterface. nvData, SenderReceiverInterface.dataElement, ServiceInterface.event, SwcInternalBehavior.arTypedPer InstanceMemory, SwcInternalBehavior.explicitInterRunnableVariable, SwcInternalBehavior.implicitInter

*Class* **ClientServerOperation**

*Class* **VariableDataPrototype**

*[Referrable](#page-50-1)*, *[Referrable](#page-51-0)*

RunnableVariable

*[Referrable](#page-50-1)*, *[Referrable](#page-51-0)*

*Class* **ArgumentDataPrototype**

direction ArgumentDirection Enum

<span id="page-31-0"></span>**3.5 Data Types**

<span id="page-31-1"></span>**3.5.1 Overview**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

<span id="page-31-3"></span>owned by a particular ClientServerOperation.

*Aggregated by AtpClassifier*.atpFeature, [ClientServerOperation](#page-30-1)[.argument](#page-31-4) *Attribute Type Mult. Kind Note*

<span id="page-31-4"></span>argument (ordered)

The XP is concerned with a modeling of high-level data types and attributes of data types like the physical meaning of a data type. XP data types are not concerned with implementation or platform level data types; it is expected that these are fully in the

dThe abstract platform allows deferral of data typing or explicit data typing using:

• structures in the form of [ApplicationDataType](#page-36-0).[category](#page-48-0)=[STRUCTURE](#page-35-1)

• integrals in the form of [ApplicationDataType](#page-36-0).[category](#page-48-0)=[VALUE](#page-35-0)

• arrays in the form of [ApplicationDataType](#page-36-0).[category](#page-48-0)=[ARRAY](#page-35-2)

<span id="page-32-3"></span>**[TPS\_APSD\_01030] Exclusion of implementation level data types**

• strings in the form of [ApplicationDataType](#page-36-0).[category](#page-48-0)=[STRING](#page-35-3)

• booleans in the form of [ApplicationDataType](#page-36-0).[category](#page-48-0)=[BOOLEAN](#page-35-4)

dThe abstract platform does not support modeling of [ImplementationDataType](#page-49-0).c

The properties of data definitions from [\[5\]](#page-5-4) chapter "Data Description::Properties of Data Definitions" also apply in XP. However, due to the reduced subset of supported [cat](#page-48-0)[egory](#page-48-0)s of [ApplicationDataType](#page-36-0)s (see [3.5.3\)](#page-34-0), the list of [SwDataDefProps](#page-33-0) at-

The semantic meaning of those attributes defined in [\[constr\\_6812\]](#page-32-1) is specified in [\[5\]](#page-5-4)

<span id="page-32-1"></span>**[constr\_6812] Supported [SwDataDefProps](#page-33-0) applicable to [Application-](#page-36-0)**

33 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

chapter "Data Description::Elements used in Properties of Data Definitions".

<span id="page-32-2"></span>**[TPS\_APSD\_01014] Allowed data types in an abstract platform**

domain of a concrete platform.

*Status:* DRAFT

*Status:* DRAFT

<span id="page-32-0"></span>**3.5.2 Properties of Data Definitions**

tributes is therefore also constrained respectively.

**[DataType](#page-36-0)s exclusive to the abstract platform**

*Status:* DRAFT *Imposition time:* [IT\\_Apsd](#page-43-5)

c

d

**Attributes of SwDataDefProps Root Elem. Attribute Existence**

**[annotation](#page-34-1)** x x x x \* \* \* \* \* **[compuMethod](#page-34-2)** x 0..1 0..1 **[dataConstr](#page-34-3).[dataConstrRule](#page-46-0).[physConstrs](#page-47-5)** x x x 0..1 0..1 0..1 **[dataConstr](#page-34-3).[dataConstrRule](#page-46-0).[internalConstrs](#page-47-6)** x x x d/c[2](#page-33-1) d/c d/c **[displayFormat](#page-34-4)** x x x 0..1 0..1 0..1 0..1 **[invalidValue](#page-34-5)** x 0..1 0..1 0..1 **[swTextProps](#page-34-6)** x 1 **[unit](#page-34-7)** x 0..1 0..1 0..1

**[element](#page-37-1):[ApplicationRecordElement](#page-45-1)** x x x 1..\* **[element](#page-37-2):[ApplicationArrayElement](#page-45-2)** x x x 1 **[ApplicationArrayElement](#page-45-2).[arraySizeSemantics](#page-45-3)** x 0..1 **[ApplicationArrayElement](#page-45-2).[maxNumberOfElements](#page-45-4)** x 1

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

*Aggregated by [AutosarDataType](#page-46-1)*[.swDataDefProps,](#page-46-2) CompositeNetworkRepresentation.networkRepresentation, Cpp

5

34 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

objects of all classes in which SwDataDefProps is aggregated.

**Tags:** vh.latestBindingTime=codeGenerationTime

<span id="page-33-0"></span>consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

ImplementationDataTypeElement.swDataDefProps, *DataPrototype*.swDataDefProps, DataPrototype TransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, Diagnostic EnvDataElementCondition.swDataDefProps, DltArgument.networkRepresentation, FlatInstance Descriptor.swDataDefProps, ImplementationDataTypeElement.swDataDefProps, InstantiationDataDef Props.swDataDefProps, ISignal.networkRepresentationProps, McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.swDataDefProps, *ReceiverComSpec*.network Representation, SecurityEventContextDataElement.networkRepresentation, *SenderComSpec*.network Representation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTarget Props.swDataDefProps, SwServiceArg.swDataDefProps, SwSystemconst.swDataDefProps, System

**Other Attributes below the Root Element**

*Class* «atpVariation» **SwDataDefProps**

*Base ARObject*

<span id="page-33-1"></span><sup>2</sup>don't care

*Package* M2::MSR::DataDictionary::DataDefProperties

Signal.physicalProps

*Attribute Type Mult. Kind Note*

c

**[ApplicationDataType](#page-36-0)**

**[ApplicationDeferredDataType](#page-39-1)**

**[ApplicationRecordElement](#page-45-1)**

**[ApplicationArrayElement](#page-45-2)**

**[VALUE](#page-35-0)**

**[STRUCTURE](#page-35-1)**

**[ARRAY](#page-35-2)**

**[STRING](#page-35-3)**

**[BOOLEAN](#page-35-4)**

AUTOSAR FO R24-11

**per Category**

...) related to the current data object.

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

**Tags:** xml.sequenceOffset=255

xml.sequenceOffset=170 xml.typeElement=false

xml.sequenceOffset=220 xml.typeElement=false

**Tags:** xml.sequenceOffset=120

**Tags:** xml.sequenceOffset=350

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

e.g. in documents or in a measurement and calibration

host-variable for a bit variable. Only applicable to bit

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

are specified the units shall be compatible.

4

<span id="page-34-1"></span>annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

<span id="page-34-2"></span>compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

<span id="page-34-4"></span>displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

<span id="page-34-6"></span>swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

<span id="page-34-7"></span>unit Unit 0..1 ref Physical unit associated with the semantics of this data

**Table 3.11: SwDataDefProps**

The basis for allowed application data types in an XP are those application data types cited in AUTOSAR Software-Component Template [\[5\]](#page-5-4) chapter "Data Types::Data Categories" - but not all [category](#page-48-0)s of [ApplicationDataType](#page-36-0) are supported in XP.

35 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

<span id="page-34-3"></span>dataConstr [DataConstr](#page-46-3) 0..1 ref Data constraint for this data object.

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

element.

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

> objects. **Tags:**

*Class* «atpVariation» **SwDataDefProps**

DisplayPresentation

<span id="page-34-5"></span>Enum

<span id="page-34-0"></span>**3.5.3 Data Type Categories**

display Presentation

swComparison Variable

Holds one or several further elements which can have different [AutosarDataType](#page-46-1)s.

Contains a single value interpreted as a text string (note that it appears as a single value for the application domain).

> «atpSplitable» +swDataDefProps

0..1

ApplicationRecordDataType ApplicationArrayDataType

«atpVariation» SwDataDefProps

<span id="page-35-5"></span>**[constr\_6810] Applicable [category](#page-48-0)s for data types in an abstract platform**

*Status:* DRAFT *Imposition time:* [IT\\_Apsd](#page-43-5)

**Category Applicable to ... Description**

**[ApplicationDataType](#page-36-0)**

<span id="page-35-1"></span>**STRUCTURE** x x x

<span id="page-35-3"></span>**STRING** x x x

ApplicationDeferredDataType

**[ApplicationDeferredDataType](#page-39-1)**

**[ApplicationArrayDataType](#page-37-3)**

DataPrototype AutosarDataPrototype

**[ApplicationRecordDataType](#page-36-1)**

**[ApplicationPrimitiveDataType](#page-36-2)**

**[ApplicationRecordElement](#page-45-1)**

**[ApplicationArrayElement](#page-45-2)**

<span id="page-35-0"></span>**VALUE** x x x Contains a single value.

«isOfType» +type

{redefines atpType}

0..1

<span id="page-35-4"></span><span id="page-35-2"></span>**ARRAY** x x x A fixed-sized array of sub-elements of the same type. **BOOLEAN** x x x Contains a single boolean (true/false) state.

> ARElement AtpType AutosarDataType

AtpBlueprint AtpBlueprintable ApplicationDataType

ApplicationPrimitiveDataType ApplicationCompositeDataType

**Figure 3.6: Modeling of Abstract Platform data types**

36 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

d

c

*Class ApplicationDataType* (abstract)

Types only.

*Class* **ApplicationPrimitiveDataType**

*[Referrable](#page-51-0)*

*[Referrable](#page-51-0)*

*Class* **ApplicationRecordDataType**

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for all application data types composed of other data types.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

<span id="page-36-0"></span>whenever something "physical" is at stake.

*Attribute Type Mult. Kind Note* – – – – –

*Note* A primitive data type defines a set of allowed values.

*Attribute Type Mult. Kind Note* – – – – –

*Subclasses* [ApplicationArrayDataType,](#page-37-3) [ApplicationRecordDataType](#page-36-1)

*Attribute Type Mult. Kind Note* – – – – –

*Class ApplicationCompositeDataType* (abstract)

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-46-1)*,

*Subclasses [ApplicationCompositeDataType](#page-36-3)*, [ApplicationDeferredDataType,](#page-39-1) [ApplicationPrimitiveDataType](#page-36-2)

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *PackageableElement*, *[Referrable](#page-51-0)*

<span id="page-36-2"></span>**Table 3.12: ApplicationDataType**

*Base ARElement*, *ARObject*, *[ApplicationDataType](#page-36-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

<span id="page-36-3"></span>**Table 3.13: ApplicationPrimitiveDataType**

*Base ARElement*, *ARObject*, *[ApplicationDataType](#page-36-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

**Table 3.14: ApplicationCompositeDataType**

*Note* An application data type which can be decomposed into prototypes of other application data types.

<span id="page-36-1"></span>5

37 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

*[AutosarDataType](#page-46-1)*, *CollectableElement*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *PackageableElement*,

*[AutosarDataType](#page-46-1)*, *CollectableElement*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *PackageableElement*,

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a ApplicationrecordData

atp.Splitkey=element.shortName, element.variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

4

*Blueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-46-1)*, *CollectableElement*, *[Identifiable](#page-47-0)*, *[Multilanguage](#page-50-1)*

Type.

**Tags:**

*Blueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-46-1)*, *CollectableElement*, *[Identifiable](#page-47-0)*, *[Multilanguage](#page-50-1)*

String 0..1 attr Specifies the profile which the array will follow if it is a

**Table 3.16: ApplicationArrayDataType**

The XP is targeting a platform independent design of data exchange between SWCs (applications). To keep to the underlying goal of remaining independent of concrete platform implementation details, a description of the used data types in the XP is there-

The AUTOSAR data type model starts with [AutosarDataType](#page-46-1). The meta-class [AutosarDataType](#page-46-1) inherits from [Identifiable](#page-47-0) which provides the identifying attributes needed: [longName](#page-50-2), [shortName](#page-51-1). The [category](#page-48-0) is then used to identify the

38 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

variable size array.

an interpolation routine.

0..1 aggr This association implements the concept of an array

element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for

<span id="page-37-3"></span>**Table 3.15: ApplicationRecordDataType**

*Note* An application data type which is an array, each element is of the same application data type.

*Base ARElement*, *ARObject*, *[ApplicationCompositeDataType](#page-36-3)*, *[ApplicationDataType](#page-36-0)*, *AtpBlueprint*, *Atp*

\* aggr Specifies an element of a record.

Point.shortLabel

*Base ARElement*, *ARObject*, *[ApplicationCompositeDataType](#page-36-3)*, *[ApplicationDataType](#page-36-0)*, *AtpBlueprint*, *Atp*

*[Referrable](#page-50-1)*, *PackageableElement*, *[Referrable](#page-51-0)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*[Referrable](#page-50-1)*, *PackageableElement*, *[Referrable](#page-51-0)*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Attribute Type Mult. Kind Note*

[ApplicationRecord](#page-45-1)

[Element](#page-45-1)

*Class* **ApplicationArrayDataType**

*Aggregated by* ARPackage.element

<span id="page-37-2"></span>element [ApplicationArray](#page-45-2)

[Element](#page-45-2)

<span id="page-37-0"></span>**3.5.4 Application Data Types**

fore naturally limited to application data types.

underlying category of application level data type.

dynamicArray SizeProfile

*Class* **ApplicationRecordDataType**

*Aggregated by* ARPackage.element

<span id="page-37-1"></span>element (ordered)

<span id="page-38-0"></span>**3.5.5 Sub-classes of ApplicationDataType**

• [ApplicationDeferredDataType](#page-39-1)

<span id="page-38-1"></span>**3.5.5.1 Deferred Data Type**

to a implementation data type.

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

classed into:

c

The XP supports the sub-classes in the table in [\[constr\\_6810\]](#page-35-5). Partially those subclasses are re-used from [\[5\]](#page-5-4) chapter "Data Types::Application Data Type" and are thus

dIn an abstract platform, the abstract meta-class [ApplicationDataType](#page-36-0) is sub-

Due to the fact that a data type may not *yet* be known in the XP, or shall be defined later in the design in a downstream stage, XP typing can be deferred with the proviso that it shall be concretely defined during derivation to a concrete platform or mapping

This is done using the XP exclusive type called [ApplicationDeferredDataType](#page-39-1).

<span id="page-38-2"></span>**[TPS\_APSD\_01015] Deferral of the [category](#page-48-0) of data type in an abstract platform**

dThe abstract platform provides a non-committal data type [ApplicationDeferred-](#page-39-1)

dAn [ApplicationDeferredDataType](#page-39-1) represents a placeholder, [Identifiable](#page-47-0)

As mentioned previously in [3.5.3,](#page-34-0) AUTOSAR [ApplicationDataType](#page-36-0)s are assigned a [category](#page-48-0) value from [\[constr\\_6810\]](#page-35-5). The [ApplicationDeferredDataType](#page-39-1) how-

39 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

defined there. The sub-classes defined purely by the XP are detailed here.

<span id="page-38-3"></span>**[TPS\_APSD\_01031] Sub-classes of ApplicationDataType**

These XP specific sub-classes are detailed in the following sections.

Fully usable in an XP, together with their properties ([\[constr\\_6812\]](#page-32-1)).

[DataType](#page-39-1) to allow deferral of an actual data type to a later stage.c

<span id="page-38-4"></span>**[TPS\_APSD\_01032] Semantics of an [ApplicationDeferredDataType](#page-39-1)**

within a model, but having no actual applicable [category](#page-48-0) of data type.c

ever is an exception to this rule since it has no concrete type yet.

It is therefore necessary to exclude any assignment of [category](#page-48-0)s of type in a model [\[constr\\_6814\]](#page-39-2). Further to that, no properties of data definitions are assigned to [Ap](#page-39-1)[plicationDeferredDataType](#page-39-1) which would convey in any way concrete data type characteristics [\[constr\\_6812\]](#page-32-1). In other words, the list of attributes is deliberately very

dThe [category](#page-48-0) of an [ApplicationDeferredDataType](#page-39-1) shall be unassigned/unde-

<span id="page-39-2"></span>**[constr\_6814] Restriction of [ApplicationDeferredDataType](#page-39-1).[category](#page-48-0)**

*Note* A placeholder data type in which the precise application data type is deferred to a later stage.

*Base ARElement*, *ARObject*, *[ApplicationDataType](#page-36-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

**Table 3.17: ApplicationDeferredDataType**

As mentioned previously, the XP is not concerned with those data types below the level of [ApplicationDataType](#page-36-0)s. Data type tracing between an XP and a concrete platform model must be done on the same level - in the context of AUTOSAR, that means tracing only between [ApplicationDataType](#page-36-0)s in XP/CP/AP as shown in Figure [3.7.](#page-40-0)

40 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

*[AutosarDataType](#page-46-1)*, *CollectableElement*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *PackageableElement*,

atp.recommendedPackage=ApplicationDataTypes

constrained in order to be agnostic of concrete data typing.

*Status:* DRAFT *Imposition time:* [IT\\_Apsd](#page-43-5)

*Class* **ApplicationDeferredDataType**

atp.Status=draft

*[Referrable](#page-51-0)*

*Aggregated by* ARPackage.element

<span id="page-39-0"></span>**3.5.6 Type Tracing**

<span id="page-39-1"></span>**Tags:**

*Package* M2::AUTOSARTemplates::AbstractPlatform

*Attribute Type Mult. Kind Note* – – – – –

fined.c

<span id="page-40-0"></span>**Figure 3.7: Permitted data type tracing**

Any usage of XP [ApplicationDataType](#page-36-0)s in a CP or AP is not allowed (Figure [3.7](#page-40-0) *left*). Any indirect tracing between XP [ApplicationDataType](#page-36-0)s and either CP [AbstractImplementationDataType](#page-44-2)s or AP [AbstractImplementation-](#page-44-2)

**Figure 3.8: Prohibited data type tracing**

<span id="page-40-1"></span>**[TPS\_APSD\_01036] Data type tracing between abstract and concrete platform**

dTracing of data types between abstract and concrete platform models is solely on the

41 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

[DataType](#page-44-2)s is not supported (Figure [3.7](#page-40-0) *right*).

**models**

*Status:* DRAFT

level of [ApplicationDataType](#page-36-0)s.c

For a model based example view on tracing see chapter [C.3.](#page-54-0) The remainder of this section details any aspects to consider when tracing (deriving/abstracting) XP specific

Since an [ApplicationDeferredDataType](#page-39-1) is basically a placeholder type, and holds no concrete data type properties, it is straightforward to trace this type between

dDuring tracing, the [ApplicationDeferredDataType](#page-39-1) provides *none*, and the con-

<span id="page-41-1"></span>**[TPS\_APSD\_01016] Concrete data type resolution of an [ApplicationDe-](#page-39-1)**

dThe precise data typing of a [ApplicationDeferredDataType](#page-39-1) is not required until

• derivation of [ApplicationDataType](#page-36-0)s defined in the context of an XP, to corresponding [ApplicationDataType](#page-36-0)s defined in the context of either a CP or an

• derivation of [ApplicationDataType](#page-36-0)s defined in the context of an XP, to a cor-

• an AUTOSAR platform: an [ApplicationDeferredDataType](#page-39-1) can be traced to any of the supported [ApplicationDataType](#page-36-0)s on the concrete platform.

42 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

responding domain specific representation in a non-AUTOSAR platform.

<span id="page-41-2"></span>**[TPS\_APSD\_01033] Traceability of an [ApplicationDeferredDataType](#page-39-1)**

• a non-AUTOSAR platform: tracing is domain specific.

<span id="page-41-3"></span>**[TPS\_APSD\_01037] Compatibility of an [ApplicationDeferredDataType](#page-39-1)**

crete platform type provides *all* of the aspects of necessary typing.c

sub-classes of [ApplicationDataType](#page-36-0)s (listed by sub-chapter here).

<span id="page-41-0"></span>**3.5.6.1 Deferred Data Type**

*Status:* DRAFT

**[ferredDataType](#page-39-1)**

*Status:* DRAFT

AP.

*Status:* DRAFT

dIf the concrete platform is:

c

c

an abstract and concrete platform.

the methodology step before, or latest during:

The AUTOSAR meta-model already provides a healthy set of meta-classes for the topic of requirements in the AUTOSAR Standardization Template [\[1\]](#page-5-0) [TPS\_STDT\_00060]. For requirements engineering (annotation, documentation, rationalization, traceability)

The XP allows requirement engineering to be performed within the context of an XP system description. A top-level requirement can be added which can be recursively broken-down (decomposed) into N x *child* level requirements and annotated to an XP

It is at the discretion of the designer how and when to do this step and to decide when the current decomposition level is sufficient. During the concrete platform implementation stage a developer would then implement according to the requirements.There are no restrictions on what a requirement is, nor on the number of decompositions of a requirement. The meta-class [StructuredReq](#page-51-2) may be reused directly for requirement

dAn abstract platform description supports recursive depths of requirements annota-

For a detailed description of AUTOSAR's support for traceability of all kinds refer to [\[4\]](#page-5-3)

43 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

<span id="page-42-2"></span>**[TPS\_APSD\_01034] Requirement annotation and in an abstract platform**

<span id="page-42-0"></span>**4 Requirements**

in an XP, they can be directly applied.

<span id="page-42-1"></span>**4.1 Overview**

description.

specification.

*Status:* DRAFT

tion, decomposition.c

chapter "Documentation Support".

This imposition time indicates when the Abstract Platform

System Description is complete.

<span id="page-43-0"></span>**A Reference Material**

*Term/Abbrevia-*

*tion*

<span id="page-43-1"></span>**A.1 Terms and Abbreviations**

*Meaning*

RSI REST Services Interface SYSML Systems Modelling Language

<span id="page-43-3"></span>VFB++ Abstract Platform VFB

<span id="page-43-2"></span>**A.2 Imposition Times**

<span id="page-43-5"></span>IT\_Apsd Creation of the Abstract

finished

<span id="page-43-4"></span>XSC Abstract Software Component

ASD Abstract Platform System Description

VIWI Volkswagen Infotainment Web Interface

**Imposition Time Description Motivation**

Platform System Description is

The main list of terms and abbreviations are defined in [\[7\]](#page-5-6). The following table contains the list of terms and abbreviations used in the scope of this document which are not already defined in [\[7\]](#page-5-6) along with the spelled-out meaning of each of the abbreviations.

**Table A.1: Terms and Abbreviations used in the scope of this Document**

**Table A.2: Imposition Times of constraints in this document**

44 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

<span id="page-44-0"></span>**B Mentioned Class Tables**

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-44-1"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

*Class AbstractImplementationDataType* (abstract)

*Attribute Type Mult. Kind Note* – – – – –

*Subclasses* [ImplementationDataType](#page-49-0) *Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

*Class* **AUTOSAR**

*Base ARObject*

fileInfo Comment

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

<span id="page-44-2"></span>**Table B.1: AUTOSAR**

*Note* This meta-class represents an abstract base class for different flavors of ImplementationDataType. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-46-1)*,

*CollectableElement*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *PackageableElement*, *[Referrable](#page-51-0)*

**Table B.2: AbstractImplementationDataType**

45 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

**Tags:**

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

Point.shortLabel

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

**Tags:** xml.sequenceOffset=20

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

intended for example to represent disclaimers and legal

atp.Splitkey=adminData xml.sequenceOffset=10

directly in the scope of describing specific meta-model semantics.

*Class* **ApplicationArrayElement**

Enum

<span id="page-45-3"></span>Enum

*Class* **ApplicationRecordElement**

indexDataType [ApplicationPrimitive](#page-36-2) [DataType](#page-36-2)

arraySize Handling

arraySize Semantics

<span id="page-45-4"></span>maxNumberOf Elements

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of the elements of an application array data type.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of one particular element of an application record data type.

*[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *[Referrable](#page-51-0) Aggregated by* [ApplicationRecordDataType](#page-36-1)[.element,](#page-37-1) *AtpClassifier*.atpFeature

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

distributed across multiple ECUs.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Class AtomicSwComponentType* (abstract)

*Aggregated by* ARPackage.element

*[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *[Referrable](#page-51-0)*

*Aggregated by* [ApplicationArrayDataType](#page-37-3)[.element,](#page-37-2) *AtpClassifier*.atpFeature

*Attribute Type Mult. Kind Note*

ArraySizeHandling

ArraySizeSemantics

*Base ARObject*, *ApplicationCompositeElementDataPrototype*, *AtpFeature*, *AtpPrototype*, *DataPrototype*,

<span id="page-45-2"></span>0..1 attr The way how the size of the array is handled.

size shall be interpreted.

**Stereotypes:** atpVariation

therefore be ignored.

receiving end.

symbolic name.

PositiveInteger 0..1 attr The maximum number of elements that the array can contain.

<span id="page-45-1"></span>**Table B.3: ApplicationArrayElement**

*Base ARObject*, *ApplicationCompositeElementDataPrototype*, *AtpFeature*, *AtpPrototype*, *DataPrototype*,

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

<span id="page-45-0"></span>**Table B.4: ApplicationRecordElement**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

46 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

*[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *PackageableElement*, *[Referrable](#page-51-0)*, *[SwComponentType](#page-22-1) Subclasses* ApplicationSwComponentType, ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, SensorActuatorSwComponentType, ServiceProxySwComponentType, ServiceSwComponentType

0..1 attr This attribute controls how the information about the array

0..1 ref This reference can be taken to assign a CompuMethod of

**Tags:** vh.latestBindingTime=preCompileTime

enclosing ApplicationRecordElement as optional. This means the that, at runtime, the ApplicationRecord Element may or may not have a valid value and shall

The underlying runtime software provides means to set the ApplicationRecordElement as not valid at the sending end of a communication and determine its validity at the

category TEXTTABLE to the array. The texttable entries associate a textual value to an index number such that the element with that index number is represented by a

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:** atp.Splitkey=symbolProps.shortName

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

**Tags:**

ComponentType.

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=swDataDefProps

internalBehavior SwcInternalBehavior 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-47-0)*, *[Multilanguage](#page-50-1)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for software.

*[Referrable](#page-50-1)*, *PackageableElement*, *[Referrable](#page-51-0)*

*Subclasses [AbstractImplementationDataType](#page-44-2)*, *[ApplicationDataType](#page-36-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to specify constraints on data. **Tags:** atp.recommendedPackage=DataConstrs

<span id="page-46-0"></span>*[Referrable](#page-50-1)*, *PackageableElement*, *[Referrable](#page-51-0)*

<span id="page-46-1"></span>**Table B.5: AtomicSwComponentType**

[SwDataDefProps](#page-33-0) 0..1 aggr The properties of this AutosarDataType.

<span id="page-46-3"></span>**Table B.6: AutosarDataType**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-47-0)*, *[Multilanguage](#page-50-1)*

dataConstrRule [DataConstrRule](#page-47-7) \* aggr This is one particular rule within the data constraints.

**Table B.7: DataConstr**

47 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

*Class AtomicSwComponentType* (abstract)

*Class AutosarDataType* (abstract)

*Aggregated by* ARPackage.element

*Class* **DataConstr**

*Aggregated by* ARPackage.element

<span id="page-46-2"></span>swDataDef Props

of its functions is in the area of constraint violation, where it can be used from a certain level, to produce error

The lower the level, the more stringent the check.

domain (as opposed to the physical domain).

domain (as opposed to the internal domain).

Used to distinguish hard or soft limits. **Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

<span id="page-47-7"></span>*Class* **DataConstrRule**

*Aggregated by* [DataConstr](#page-46-3)[.dataConstrRule](#page-46-0)

*Base ARObject*

*Class* **Field**

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to express one specific data constraint rule.

constrLevel Integer 0..1 attr This attribute describes the category of a constraint. One

<span id="page-47-6"></span>internalConstrs InternalConstrs 0..1 aggr Describes the limitations applicable on the internal

<span id="page-47-5"></span>physConstrs PhysConstrs 0..1 aggr Describes the limitations applicable on the physical

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Aggregated by* [ApplicationInterface.](#page-30-0)[attribute,](#page-30-4) *AtpClassifier*.atpFeature, ServiceInterface.field

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*[Referrable](#page-50-1)*, *[Referrable](#page-51-0)*

*Class Identifiable* (abstract)

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[MultilanguageReferrable](#page-50-1)*, *[Referrable](#page-51-0)*

**Table B.8: DataConstrRule**

*Note* This meta-class represents the ability to define a piece of data that can be accessed with read and/or

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-47-0)*, *[Multilanguage](#page-50-1)*

<span id="page-47-2"></span>hasGetter Boolean 0..1 attr This attribute controls whether read access is foreseen to

<span id="page-47-4"></span>hasNotifier Boolean 0..1 attr This attribute controls whether a notification semantics is

<span id="page-47-3"></span>hasSetter Boolean 0..1 attr This attribute controls whether write access is foreseen to

**Table B.9: Field**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

48 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

<span id="page-47-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

<span id="page-47-1"></span>write semantics. It is also possible to generate a notification if the value of the data changes.

this field.

this field.

foreseen to this field.

messages.

4

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

Access, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-48-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

5

49 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

*Attribute Type Mult. Kind Note*

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, AppliedStandard, ArtifactChecksum, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BlockState, *Build ActionEntity*, BuildActionEnvironment, Chapter, ClassContentConditional, ClientIdDefinition, [ClientServer](#page-30-1) [Operation,](#page-30-1) Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *Communication Connector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, Coupling Port, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, CryptoKeySlot, *CryptoService Mapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, DataTransformation, DdsCp Domain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounce Algorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibitSource, DiagnosticParameter Element, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIp LogicAddress, DoIpRoutingActivation, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global TimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteral Def, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBusPart*, IPSecRule, IPv6ExtHeader FilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggering Point, Keyword, LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKay Participant, McDataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitch Point, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivation RoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, ResourceConsumption, [RootSwCompositionPrototype,](#page-18-1) RptComponent, Rpt Container, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptService Point, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobRequirement, SecureCommunication AuthenticationProps, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalService TranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, Static SocketConnection, [StructuredReq,](#page-51-2) SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronousTrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtension Resource, TimingModeInstance, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, Variable

*Class Identifiable* (abstract)

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

4

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-49-0"></span>**Table B.10: Identifiable**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *[AbstractImplementationDataType](#page-44-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

5

50 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

*AtpType*, *[AutosarDataType](#page-46-1)*, *CollectableElement*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract) desc MultiLanguageOverview Paragraph

*Class* **ImplementationDataType**

C-code.

*Aggregated by* ARPackage.element

dynamicArray SizeProfile

isStructWith Optional Element

*Element*, *[Referrable](#page-51-0)*

*Attribute Type Mult. Kind Note*

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=symbolProps.shortName

0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

AUTOSAR toolchain is supposed to trigger data type

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-50-1"></span>**Table B.11: ImplementationDataType**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

<span id="page-50-0"></span>**Table B.12: MultilanguageReferrable**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *[Referrable](#page-51-0)*

**Table B.13: PortPrototype**

51 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-47-0)*, SdgCaption, *TraceReferrable*, *Traceable*

also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

type.

**Tags:**

DataType.

definitions.

**Stereotypes:** atpSplitable

*Class* **ImplementationDataType**

ImplementationData TypeElement

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-22-1)*[.port](#page-23-1) *Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *[Referrable](#page-51-0)*

<span id="page-50-2"></span>longName MultilanguageLong Name

*Class PortPrototype* (abstract)

existence of ports.

subElement (ordered)

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.namePlural=APPLIES-TO-DEPENDENCIES

dependencies. Note that upstream tracing should be formalized in the property trace provided by the

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Class Referrable* (abstract)

*Base ARObject*

*Class* **StructuredReq**

shortName Fragment

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-51-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

Note that this can be rendered as a labeled list.

features are collected.

*Attribute Type Mult. Kind Note*

*Traceable Aggregated by* DocumentationBlock.structuredReq

<span id="page-51-0"></span>VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, ModeTransition, *[MultilanguageReferrable](#page-50-1)*, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-51-2"></span>**Table B.14: Referrable**

*Note* This represents a structured requirement. This is intended for a case where specific requirements for

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-47-0)*, *[MultilanguageReferrable](#page-50-1)*, *Paginateable*, *[Referrable](#page-51-0)*,

appliesTo StandardNameEnum \* attr This attribute represents the platform the requirement is

conflicts DocumentationBlock 0..1 aggr This represents an informal specification of conflicts.

date DateTime 1 attr This represents the date when the requirement was

dependencies DocumentationBlock 0..1 aggr This represents an informal specification of

description DocumentationBlock 0..1 aggr This represents the general description of the

5

52 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

assigned to. **Tags:**

initiated.

xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=5

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

superclass Traceable.

requirement.

4

requirement.

**Tags:** xml.sequenceOffset=8

which issued the requirement. **Tags:** xml.sequenceOffset=6

**Tags:** xml.sequenceOffset=20

essential part of the requirement. **Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=7

**Tags:** xml.sequenceOffset=35

supporting material.

acceptance tests.

modeled as annotation, since these remark is still

same specification level. This supports for example the of

denote for example is it an "enhancement", "new feature"

references to use cases should be done in the trace

importance String 1 attr This allows to represent the importance of the

issuedBy String 1 attr This represents the person, organization or authority

rationale DocumentationBlock 0..1 aggr This represents the rationale of the requirement.

remark DocumentationBlock 0..1 aggr This represents an informal remark. Note that this is not

testedItem Traceable \* ref This association represents the ability to trace on the

type String 1 attr This attribute allows to denote the type of requirement to

useCase DocumentationBlock 0..1 aggr This describes the relevant use cases. Note that formal

**Table B.15: StructuredReq**

53 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

DocumentationBlock 0..1 aggr This represents an informal specification of the

etc.

relation.

*Class* **StructuredReq**

supporting Material

This chapter contains a collection of examples that reflect concepts described in different chapters of this document. The content of the chapter provides mere explanation

The listing in [C.1](#page-53-3) illustrates the definition of a [System](#page-18-0) to describe an abstract platform.

**<SOFTWARE-COMPOSITION-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ARDesign/SystemDesign/MyTopLevelComposition**</SOFTWARE-**

**Listing C.1: Example ARXML for abstract platform system**

The listing in [C.2](#page-53-4) illustrates the usage of [CompositionSwComponentType](#page-21-0) to define

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ARDesign/Components/RadarFusionUnit/components/UnitRadar**</**

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ARDesign/Components/RadarFusionUnit/components/UnitCamera**</**

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ARDesign/Components/RadarFusionUnit/components/UnitRadarApp

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ARDesign/Components/RadarFusionUnit/components/

54 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

<span id="page-53-2"></span>**C.2 Example ARXML for Software Components**

<span id="page-53-0"></span>**C Examples**

**<SHORT-NAME>**MySystem**</SHORT-NAME>**

a hierarchy of components.

**<SHORT-NAME>**Components**</SHORT-NAME>**

**<COMPONENTS>**

**</COMPONENTS>**

**<COMPONENTS>**

**</COMPONENTS>**

**<COMPONENTS>**

**<SHORT-NAME>**RadarFusionUnit**</SHORT-NAME>**

**<SHORT-NAME>**components**</SHORT-NAME>**

**<COMPOSITION-SW-COMPONENT-TYPE> <SHORT-NAME>**Unit**</SHORT-NAME>**

> **<SW-COMPONENT-PROTOTYPE> <SHORT-NAME>**radar**</SHORT-NAME>**

**<SHORT-NAME>**camera**</SHORT-NAME>**

**TYPE-TREF> </SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**TYPE-TREF> </SW-COMPONENT-PROTOTYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE> <SHORT-NAME>**UnitRadar**</SHORT-NAME>**

> **<SW-COMPONENT-PROTOTYPE> <SHORT-NAME>**app**</SHORT-NAME>**

**</TYPE-TREF> </SW-COMPONENT-PROTOTYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE> <SHORT-NAME>**UnitCamera**</SHORT-NAME> <CATEGORY>**XP\_COMPONENT\_APPLICATION**</CATEGORY>**

**<SW-COMPONENT-PROTOTYPE> <SHORT-NAME>**app**</SHORT-NAME>**

**</SW-COMPONENT-PROTOTYPE>**

UnitCameraApp**</TYPE-TREF>**

**<ROOT-SOFTWARE-COMPOSITIONS> <ROOT-SW-COMPOSITION-PROTOTYPE>**

**COMPOSITION-TREF> </ROOT-SW-COMPOSITION-PROTOTYPE> </ROOT-SOFTWARE-COMPOSITIONS> <SYSTEM-VERSION>**0.1.0**</SYSTEM-VERSION>**

<span id="page-53-3"></span>**<SYSTEM>**

**</SYSTEM>**

<span id="page-53-4"></span>**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS>**

and does not add anything to the model semantics.

<span id="page-53-1"></span>**C.1 Example ARXML for a System**

**<CATEGORY>**ABSTRACT\_PLATFORM\_SYSTEM\_DESCRIPTION**</CATEGORY>**

**<SHORT-NAME>**MyRootSwComposition**</SHORT-NAME>**

**<SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE> <SHORT-NAME>**UnitRadarApp**</SHORT-NAME> <CATEGORY>**XP\_COMPONENT\_APPLICATION**</CATEGORY>**

**</COMPOSITION-SW-COMPONENT-TYPE>**

**</COMPONENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

<span id="page-54-0"></span>**C.3 Data type tracing**

CP/AP.

**<SHORT-NAME>**sensor**</SHORT-NAME>**

UnitCameraSensor**</TYPE-TREF>**

**<SHORT-NAME>**UnitCameraSensor**</SHORT-NAME> <CATEGORY>**XP\_COMPONENT\_APPLICATION**</CATEGORY>**

**<SHORT-NAME>**UnitCameraApp**</SHORT-NAME> <CATEGORY>**XP\_COMPONENT\_APPLICATION**</CATEGORY>**

Classic Platform

+swDataDefProps

AtpBlueprint AtpBlueprintable ApplicationDataType

+applicationDataType

DataTypeMap

1

ARElement AtpType AutosarDataType

«trace»

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ARDesign/Components/RadarFusionUnit/components/

**Listing C.2: Example ARXML for abstract software components**

The model example [C.1](#page-54-1) illustrates a meta-model view on tracing between an XP and a

Abstract Platform

«atpSplitable» +swDataDefProps

«trace»

0..1

«atpVariation» SwDataDefProps

AtpBlueprint AtpBlueprintable ApplicationDataType

1

<span id="page-54-1"></span>+applicationDataType

**Figure C.1: Data type tracing**

55 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

DataTypeMap

ARElement AtpType AutosarDataType

Adaptive Platform

+swDataDefProps

1

«atpVariation» SwDataDefProps

AtpBlueprint AtpBlueprintable

+implementationDataType

AbstractImplementationDataType

0..1

AtpBlueprint AtpBlueprintable ApplicationDataType

> «atpVariation» SwDataDefProps

AtpBlueprint AtpBlueprintable

AbstractImplementationDataType

+implementationDataType <sup>1</sup>

0..1

ARElement AtpType

AutosarDataType

<span id="page-55-0"></span>**D Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[4\]](#page-5-3).

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in the table consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

56 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

and the applicable value of the tagged value atp.Splitkey.

<span id="page-56-0"></span>**E Variation Points in the Scope of this Document**

applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[4\]](#page-5-3).

in the scope of this document.

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the table consists of the identification of the model element itself and the

For more information about the concept of variation points and how model elements

**Table E.1: Usage of variation points**

57 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

*Variation Point Latest Binding Time* [ApplicationInterface.](#page-30-0)[attribute](#page-30-4) blueprintDerivationTime [ApplicationInterface.](#page-30-0)[command](#page-30-2) blueprintDerivationTime [ApplicationInterface.](#page-30-0)[indication](#page-30-3) blueprintDerivationTime

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-57-1"></span>**F.1 Change History of this document according to AUTOSAR Re-**

specification items do not appear as hyperlinks in the document.

[\[TPS\\_APSD\\_01000\]](#page-15-3) Principle of an abstract platform system description

[\[TPS\\_APSD\\_01001\]](#page-15-4) Modeling of vehicle communications in an abstract platform

[\[TPS\\_APSD\\_01005\]](#page-21-1) Identification of component types in an abstract platform [\[TPS\\_APSD\\_01006\]](#page-19-5) Recursive component definition in an abstract platform

[\[TPS\\_APSD\\_01007\]](#page-24-3) Prototyping of ports in an abstract platform

[\[TPS\\_APSD\\_01009\]](#page-24-4) Grouping of ports in an abstract platform

[\[TPS\\_APSD\\_01008\]](#page-25-1) Generic typing of interfaces in an abstract platform

[\[TPS\\_APSD\\_01012\]](#page-23-2) Modeling of connectors in an abstract platform

[TPS\_APSD\_01017] The [category](#page-48-0) of a deferred type in an abstract platform

[TPS\_APSD\_01018] Exclusion of type mapping in an abstract platform [TPS\_APSD\_01100] Requirement annotation in an abstract platform [TPS\_APSD\_01101] Requirements tracing in an abstract platform [TPS\_APSD\_01102] Functional tracing in an abstract platform

[\[TPS\\_APSD\\_01014\]](#page-32-2) Allowed data types in an abstract platform

stract platform [\[TPS\\_APSD\\_01016\]](#page-41-1) Concrete definition of a deferred type

[\[TPS\\_APSD\\_01002\]](#page-15-5) Agnosticism of deployment modeling artifacts in an abstract platform [\[TPS\\_APSD\\_01003\]](#page-16-3) Exclusion of abstract platform artifacts to an AUTOSAR concrete platform [\[TPS\\_APSD\\_01004\]](#page-17-1) System [category](#page-48-0) for a system description with Abstract Platform content

[\[TPS\\_APSD\\_01010\]](#page-26-1) Agnosticism of abstract platform interfaces to middleware deployments [TPS\_APSD\_01011] Aggregation of interface elements in an abstract platform interface

[TPS\_APSD\_01013] Abstraction of implementation details of data types in an abstract platform

**Table F.1: Added Specification Items in R19-11**

58 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

Deferral of the [category](#page-48-0) of an [ApplicationDataType](#page-36-0) typing in an ab-

<span id="page-57-0"></span>**F Change History**

**lease R19-11**

**Number Heading**

[\[TPS\\_APSD\\_01015\]](#page-38-2)

<span id="page-57-2"></span>**F.1.1 Added Specification Items in R19-11**

<span id="page-58-0"></span>**F.1.2 Changed Specification Items in R19-11**

<span id="page-58-1"></span>**F.1.3 Deleted Specification Items in R19-11**

with Abstract Platform content

Abstract Platform content

[constr\_6800] Non-relevance of FibexElement and SystemMapping for a [System](#page-18-0) description

[constr\_6801] Non-relevance of the attributes System.pncVectorLength, Sys-

[constr\_6804] Non-relevance of ConstantSpecificationMappingSet and DataTypeMap-

[constr\_6805] Non-relevance of PRPortPrototype for a [System](#page-18-0) with Abstract Platform content

[constr\_6808] Non-relevance of the attribute ClientServerOperation.fireAndForget for a [ClientServerOperation](#page-30-1) used in a [ApplicationInterface](#page-30-0) [constr\_6809] Non-relevance of ApApplicationError and ApApplicationErrorSet for a

[constr\_6811] Exclusivity of [ApplicationDataType](#page-36-0).[category](#page-48-0) DEFERRED to the *abstract plat-*

**Table F.2: Added Constraints in R19-11**

59 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

[\[constr\\_6807\]](#page-26-2) Exclusivity of an [ApplicationInterface](#page-30-0) to an Abstract Platform

[\[constr\\_6810\]](#page-35-5) Applicable categories for data types in an abstract platform

[constr\_6813] Restriction of [SwComponentType](#page-22-1)s in an Abstract Platform

pingSet for a [CompositionSwComponentType](#page-21-0) in an Abstract Platform

[ClientServerOperation](#page-30-1) in the context of a [ApplicationInterface](#page-30-0)

tem.pncVectorOffset for a [System](#page-18-0) description with Abstract Platform content

Restriction of the [category](#page-48-0) of a [CompositionSwComponentType](#page-21-0) which types a [RootSwCompositionPrototype](#page-18-1) in a [System](#page-18-0) description with Abstract Platform

Restriction of the [category](#page-48-0) of a [CompositionSwComponentType](#page-21-0) which references a [SwComponentPrototype](#page-22-0) in a [System](#page-18-0) description with Abstract Platform

Restriction of the [category](#page-48-0) of a [PortInterface](#page-29-0) for a [System](#page-18-0) description with

[SwDataDefProps](#page-33-0) applicable to [ApplicationDataType](#page-36-0)s exclusive to the *abstract*

<span id="page-58-2"></span>**F.1.4 Added Constraints in R19-11**

content

content

*form*

*platform*

<span id="page-58-3"></span>**F.1.5 Changed Constraints in R19-11**

**Number Heading**

[constr\_6802]

[\[constr\\_6803\]](#page-21-3)

[\[constr\\_6806\]](#page-27-0)

[\[constr\\_6812\]](#page-32-1)

none

none

none

<span id="page-59-0"></span>**F.1.6 Deleted Constraints in R19-11**

<span id="page-59-2"></span>**F.2.1 Added Specification Items in R20-11**

**lease R20-11**

**Number Heading**

[\[TPS\\_APSD\\_01019\]](#page-19-4)

[\[TPS\\_APSD\\_01020\]](#page-21-5)

[\[TPS\\_APSD\\_01026\]](#page-28-5)

[\[TPS\\_APSD\\_01027\]](#page-28-6)

[\[TPS\\_APSD\\_01028\]](#page-28-7)

[\[TPS\\_APSD\\_01029\]](#page-28-8)

<span id="page-59-1"></span>**F.2 Change History of this document according to AUTOSAR Re-**

[nentType](#page-21-0) in an abstract platform

XP\_COMPONENT\_APPLICATION

[\[TPS\\_APSD\\_01024\]](#page-27-1) Semantics of a [ApplicationInterface](#page-30-0).[command](#page-30-2) [\[TPS\\_APSD\\_01025\]](#page-27-2) Semantics of a [ApplicationInterface](#page-30-0).[indication](#page-30-3)

XP\_PORT\_CTRL\_SECURITY

XP\_PORT\_CTRL\_TIMESYNC

XP\_PORT\_DATA\_STORAGE

[\[TPS\\_APSD\\_01032\]](#page-38-4) Semantics of an [ApplicationDeferredDataType](#page-39-1) [\[TPS\\_APSD\\_01033\]](#page-41-2) Traceability of an [ApplicationDeferredDataType](#page-39-1) [\[TPS\\_APSD\\_01034\]](#page-42-2) Requirement annotation and in an abstract platform

[\[TPS\\_APSD\\_01037\]](#page-41-3) Compatibility of an [ApplicationDeferredDataType](#page-39-1)

[\[TPS\\_APSD\\_01030\]](#page-32-3) Exclusion of implementation level data types

[\[TPS\\_APSD\\_01031\]](#page-38-3) Sub-classes of ApplicationDataType

[\[TPS\\_APSD\\_01035\]](#page-15-6) Placement of an abstract platform model

XP\_PORT\_DATA\_APPLICATION

[\[TPS\\_APSD\\_01036\]](#page-40-1) Data type tracing between abstract and concrete platform models

**Table F.3: Added Specification Items in R20-11**

60 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

[\[TPS\\_APSD\\_01022\]](#page-26-4) Semantics of a [ApplicationInterface](#page-30-0) [\[TPS\\_APSD\\_01023\]](#page-26-5) Elements of a [ApplicationInterface](#page-30-0)

Typing of [SwComponentPrototype](#page-22-0)s used in a [CompositionSwCompo-](#page-21-0)

Semantics of a [CompositionSwComponentType](#page-21-0) of [category](#page-48-0)

Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)

Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)

Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)

Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)

none

<span id="page-60-0"></span>**F.2.2 Changed Specification Items in R20-11**

[\[TPS\\_APSD\\_01000\]](#page-15-3) Principle of an abstract platform system description

[\[TPS\\_APSD\\_01005\]](#page-21-1) Identification of component types in an abstract platform

[\[TPS\\_APSD\\_01015\]](#page-38-2) Deferral of the [category](#page-48-0) of data type in an abstract platform

[TPS\_APSD\_01011] Aggregation of interface elements in an abstract platform interface

**Table F.5: Deleted Specification Items in R20-11**

**Table F.6: Added Constraints in R20-11**

61 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

[TPS\_APSD\_01017] The [category](#page-48-0) of a deferred type in an abstract platform

[\[constr\\_6814\]](#page-39-2) Restriction of [ApplicationDeferredDataType](#page-39-1).[category](#page-48-0)

[TPS\_APSD\_01018] Exclusion of type mapping in an abstract platform [TPS\_APSD\_01100] Requirement annotation in an abstract platform [TPS\_APSD\_01101] Requirements tracing in an abstract platform [TPS\_APSD\_01102] Functional tracing in an abstract platform

[\[TPS\\_APSD\\_01008\]](#page-25-1) Generic typing of interfaces in an abstract platform [\[TPS\\_APSD\\_01012\]](#page-23-2) Modeling of connectors in an abstract platform

[\[TPS\\_APSD\\_01003\]](#page-16-3) Exclusion of abstract platform artifacts to an AUTOSAR concrete platform

[\[TPS\\_APSD\\_01016\]](#page-41-1) Concrete data type resolution of an [ApplicationDeferredDataType](#page-39-1) **Table F.4: Changed Specification Items in R20-11**

[\[TPS\\_APSD\\_01001\]](#page-15-4) VFB level modeling of an abstract platform

[\[TPS\\_APSD\\_01002\]](#page-15-5) Agnosticism of deployment aspects

[TPS\_APSD\_01013] Usage of application level data types [\[TPS\\_APSD\\_01014\]](#page-32-2) Allowed data types in an abstract platform

<span id="page-60-1"></span>**F.2.3 Deleted Specification Items in R20-11**

**Number Heading**

<span id="page-60-2"></span>**F.2.4 Added Constraints in R20-11**

**Number Heading**

**Number Heading**

<span id="page-61-0"></span>**F.2.5 Changed Constraints in R20-11**

<span id="page-61-1"></span>**F.2.6 Deleted Constraints in R20-11**

content

*form*

**lease R21-11**

**Number Heading**

<span id="page-61-3"></span>**F.3.1 Added Specification Items in R21-11**

[\[constr\\_6803\]](#page-21-3) Standarized values of [CompositionSwComponentType](#page-21-0).[category](#page-48-0)

**Table F.7: Changed Constraints in R20-11**

[constr\_6800] Non-relevance of FibexElement and SystemMapping for a [System](#page-18-0) description

[constr\_6801] Non-relevance of the attributes System.pncVectorLength, Sys-

[constr\_6804] Non-relevance of ConstantSpecificationMappingSet and DataTypeMap-

[constr\_6805] Non-relevance of PRPortPrototype for a [System](#page-18-0) with Abstract Platform content [constr\_6808] Non-relevance of the attribute ClientServerOperation.fireAndForget for a [ClientServerOperation](#page-30-1) used in a [ApplicationInterface](#page-30-0) [constr\_6809] Non-relevance of ApApplicationError and ApApplicationErrorSet for a

[constr\_6811] Exclusivity of [ApplicationDataType](#page-36-0).[category](#page-48-0) DEFERRED to the *abstract plat-*

**Table F.8: Deleted Constraints in R20-11**

<span id="page-61-2"></span>**F.3 Change History of this document according to AUTOSAR Re-**

[\[TPS\\_APSD\\_01038\]](#page-28-9) Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0) XP\_PORT\_SAFETY

5

62 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

[constr\_6813] Restriction of [SwComponentType](#page-22-1)s in an Abstract Platform

[\[TPS\\_APSD\\_01039\]](#page-27-3) Semantics of a [ApplicationInterface](#page-30-0).[attribute](#page-30-4)

pingSet for a [CompositionSwComponentType](#page-21-0) in an Abstract Platform

[ClientServerOperation](#page-30-1) in the context of a [ApplicationInterface](#page-30-0)

tem.pncVectorOffset for a [System](#page-18-0) description with Abstract Platform content

Restriction of the [category](#page-48-0) of a [CompositionSwComponentType](#page-21-0) which types a [RootSwCompositionPrototype](#page-18-1) in a [System](#page-18-0) description with Abstract Platform

[\[constr\\_6806\]](#page-27-0) Standarized values of [ApplicationInterface](#page-30-0).[category](#page-48-0)

with Abstract Platform content

**Number Heading**

**Number Heading**

[constr\_6802]

4

**Table F.9: Added Specification Items in R21-11**

Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)

Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)

Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)

Semantics of a [ApplicationInterface](#page-30-0) of [category](#page-48-0)

**Table F.10: Changed Specification Items in R21-11**

**Table F.11: Deleted Specification Items in R21-11**

**Table F.12: Changed Constraints in R21-11**

63 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

**Number Heading**

**Number Heading**

**Number Heading**

<span id="page-62-2"></span>**F.3.4 Added Constraints in R21-11**

<span id="page-62-3"></span>**F.3.5 Changed Constraints in R21-11**

**Number Heading**

[\[TPS\\_APSD\\_01026\]](#page-28-5)

[\[TPS\\_APSD\\_01027\]](#page-28-6)

[\[TPS\\_APSD\\_01028\]](#page-28-7)

[\[TPS\\_APSD\\_01029\]](#page-28-8)

none

[\[TPS\\_APSD\\_01040\]](#page-27-4) Attributes of a [Field](#page-47-1)

<span id="page-62-0"></span>**F.3.2 Changed Specification Items in R21-11**

<span id="page-62-1"></span>**F.3.3 Deleted Specification Items in R21-11**

[TPS\_APSD\_01013] Usage of application level data types

[\[TPS\\_APSD\\_01023\]](#page-26-5) Elements of a [ApplicationInterface](#page-30-0)

XP\_PORT\_SECURITY

XP\_PORT\_TIMESYNC

XP\_PORT\_STORAGE

XP\_PORT\_APPLICATION

[\[constr\\_6806\]](#page-27-0) Standardized values of [ApplicationInterface](#page-30-0).[category](#page-48-0)

<span id="page-63-0"></span>**F.3.6 Deleted Constraints in R21-11**

<span id="page-63-2"></span>**F.4.1 Added Specification Items in R22-11**

<span id="page-63-3"></span>**F.4.2 Changed Specification Items in R22-11**

<span id="page-63-4"></span>**F.4.3 Deleted Specification Items in R22-11**

<span id="page-63-5"></span>**F.4.4 Added Constraints in R22-11**

<span id="page-63-6"></span>**F.4.5 Changed Constraints in R22-11**

<span id="page-63-7"></span>**F.4.6 Deleted Constraints in R22-11**

<span id="page-63-9"></span>**F.5.1 Added Specification Items in R23-11**

**lease R23-11**

**lease R22-11**

<span id="page-63-1"></span>**F.4 Change History of this document according to AUTOSAR Re-**

<span id="page-63-8"></span>**F.5 Change History of this document according to AUTOSAR Re-**

64 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

none

none

none

none

none

none

none

none

<span id="page-64-0"></span>**F.5.2 Changed Specification Items in R23-11**

<span id="page-64-1"></span>**F.5.3 Deleted Specification Items in R23-11**

<span id="page-64-2"></span>**F.5.4 Added Constraints in R23-11**

<span id="page-64-3"></span>**F.5.5 Changed Constraints in R23-11**

<span id="page-64-4"></span>**F.5.6 Deleted Constraints in R23-11**

<span id="page-64-6"></span>**F.6.1 Added Specification Items in R24-11**

<span id="page-64-7"></span>**F.6.2 Changed Specification Items in R24-11**

<span id="page-64-8"></span>**F.6.3 Deleted Specification Items in R24-11**

**lease R24-11**

[\[TPS\\_APSD\\_01003\]](#page-16-3) Exclusion of abstract platform artifacts to an AUTOSAR concrete platform **Table F.13: Changed Specification Items in R23-11**

<span id="page-64-5"></span>**F.6 Change History of this document according to AUTOSAR Re-**

65 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

**Number Heading**

none

none

none

none

none

none

none

<span id="page-65-0"></span>**F.6.4 Added Constraints in R24-11**

<span id="page-65-1"></span>**F.6.5 Changed Constraints in R24-11**

<span id="page-65-2"></span>**F.6.6 Deleted Constraints in R24-11**

66 of 66 Document ID 947: AUTOSAR\_FO\_TPS\_AbstractPlatformSpecification

none

none

none