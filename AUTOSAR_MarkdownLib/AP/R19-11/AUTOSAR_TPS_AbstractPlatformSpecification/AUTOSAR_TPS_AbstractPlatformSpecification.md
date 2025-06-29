**Document Title** Specification of Abstract Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

1 of 62

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 947

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 62

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Methodology](#page-9-0) 10

[3 Abstract System Design](#page-13-0) 14

[4 Requirements](#page-35-0) 36

[A Mentioned Class Tables](#page-40-0) 41

[B History of Constraints and Specification Items](#page-57-0) 58

[C Splitable Elements in the Scope of this Document](#page-60-0) 61

— AUTOSAR CONFIDENTIAL —

[to AUTOSAR Release 19-11](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . 59 [B.1.1 Added Traceables in 19-11](#page-58-1) . . . . . . . . . . . . . . . . . . . 59 [B.1.2 Changed Traceables in 19-11](#page-58-2) . . . . . . . . . . . . . . . . . . 59 [B.1.3 Deleted Traceables in 19-11](#page-58-3) . . . . . . . . . . . . . . . . . . 59 [B.1.4 Added Constraints in 19-11](#page-59-0) . . . . . . . . . . . . . . . . . . . 60 [B.1.5 Changed Constraints in 19-11](#page-59-1) . . . . . . . . . . . . . . . . . 60 [B.1.6 Deleted Constraints in 19-11](#page-59-2) . . . . . . . . . . . . . . . . . . 60

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

[B.1 Constraint and Specification Item History of this document according](#page-58-0)

[4.1 General](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [4.2 Requirement Annotation](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [4.3 Requirement Traceability](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 37

[3.1 Abstract Platform Design](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.2 System Description](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [3.3 Component Design](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.4 Port Design](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [3.5 Interface Design](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.6 Connector Design](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [3.7 Data Type Design](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [3.7.1 Deferred Data Type](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [3.7.2 Attributes of SwDataDefProps](#page-33-0) . . . . . . . . . . . . . . . . . 34

[2.1 Background](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2 Usage](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.3 Modeling Approach](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.3.1 Model Choice](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.3.2 Bottom-up vs Top-down](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [2.3.3 Meta-class selection](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . 12 [2.4 Model Creation](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[1.1 Document Structure](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Abbreviations](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Document Conventions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.4 Scope and Limitations](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.4.1 Caveats in 19-11](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

3 of 62

[D Variation Points in the Scope of this Document](#page-61-0) 62

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

4 of 62

**References**

5 of 62

<span id="page-4-0"></span>[1] Standardization Template

<span id="page-4-1"></span>[2] Software Component Template

<span id="page-4-2"></span>[3] Generic Structure Template

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_SoftwareComponentTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

AUTOSAR\_TPS\_GenericStructureTemplate

<span id="page-5-0"></span>**1 Introduction**

<span id="page-5-1"></span>**1.1 Document Structure**

*AUTOSAR classic platform*.

<span id="page-5-2"></span>**1.2 Abbreviations**

*Abbreviation Meaning*

AP Adaptive Platform

ARXML AutosarR XML

CP Classic Platform

<span id="page-5-4"></span>IO Input/Output

6 of 62

<span id="page-5-3"></span>ECU Electrical Control Unit

The document is structured in the following way:

limitations in the specification and requirement tracing.

classes to realize the design of an abstract platform and...

along with the spelled-out meaning of each of the abbreviations.

API Application Programming Interface

ASD Abstract System Description

GENIVI GENeva In-Vehicle Infotainment IO Interface Description Language

JSON JavaScript Object Notation

Section [4](#page-35-0) ...annotation and traceability of requirements.

This document contains the specification of the design of an *abstract platform*. The specification document (although currently placed in the *AUTOSAR adaptive platform* (See [1.4.1\)](#page-8-1)) should be seen as being *abstract* of the *AUTOSAR adaptive platform* and

Section [1](#page-5-0) (this chapter) documents the terms, abbreviations, conventions; scope and

Section [2](#page-9-0) provides a description of the big picture, sets the background reasons and motivation for the specification and usage principles for intended stakeholders. Addi-

Section [3](#page-13-0) dives into the design aspects of an *abstract platform*. The modeling is described along with constraints and requirement specifics. The sub-sections follow the main use-cases: introduction of new meta-classes and description of existing meta-

The following table contains a list of abbreviations used in the scope of this document

5

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

tionally, the general modeling approach and modeling decisions are described.

4

**Table 1.1: Abbreviations used in the scope of this Document**

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-21-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-21-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

*Abbreviation Meaning*

<span id="page-6-3"></span>NVM Non Volatile Memory

<span id="page-6-4"></span>RPC Remote Procedure Call

SWC Software Component

<span id="page-6-1"></span>VFB Virtual Functional Bus

W3C World Wide Consortium

XSD XML Schema Definition

<span id="page-6-0"></span>**1.3 Document Conventions**

AUTOSAR XML Schema.

tool.

7 of 62

OS Operating System

OEM Original Equipment Manufacturer

<span id="page-6-2"></span>SOA Service-Oriented Architecture

SYSML Systems Modelling Language

XML Extensible Markup Language

VISS Vehicle Information Service Specification

*Class* **AUTOSAR**

*Base ARObject*

fileInfo

field.

8 of 62

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

**Tags:**xml.globalElement=true

*Attribute Type Mult. Kind Note*

The first rows in the table have the following meaning:

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

**Tags:**

**Tags:**

notes.

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

Comment FileInfoComment 0..1 aggr This represents a possibility to provide a structured

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table 1.2: AUTOSAR**

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

**Tags:**xml.sequenceOffset=10

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

**Tags:**xml.sequenceOffset=20

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=shortName, variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

intended for example to rpresent disclaimers and legal

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding conventions of the standard. The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

An *abstract platform* description is purely functional description and not topological.

As with any system description using the AUTOSAR model, an *abstract platform* description has its natural borders. The base of an *abstract platform* description shall be an AUTOSAR [System](#page-15-0) description. The depth of the *abstract platform* description is

The effect of the UML Tag **"'mmt.RestrictToStandards"'** as specified in [TPS\_GST\_- 00372] in the context of an *abstract platform* shall be taken over provisionally. This specification is currently placed in the *AUTOSAR adaptive platform*, but shall in future

The reader should therefore be aware that the appearance and descriptions of some model elements in generated artifacts may be viewed as erroneous because they are tagged currently with "'AP"' (*meaning AUTOSAR adaptive platform*) with the caveat that this will in future changed to an *abstract platform* specific value for **"'mmt.RestrictToStandards"'**. Due to this caveat, it means there may not always be an AUTOSAR constraint to restrict the usage of the artifact to an as yet undefined platform as this is deemed to be a temporary case. This caveat is further grounded by the

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

and UML tags of the class are also denoted here.

Template, chapter Support for Traceability ([\[1\]](#page-4-0)).

down to the definition of application level data types.

releases be in an as yet undefined platform.

current status of this specification as *DRAFT*.

<span id="page-8-0"></span>**1.4 Scope and Limitations**

<span id="page-8-1"></span>**1.4.1 Caveats in 19-11**

([\[1\]](#page-4-0)).

9 of 62

The existing AUTOSAR meta-model provides a means to comprehensively design and deploy applications on *AUTOSAR classic platform* [ECU](#page-5-3)s and *AUTOSAR adaptive platform* Machines. Depending on the intended chosen platform for concrete deployment, the feature/function design model is (intentionally) tightly coupled to the choice of platform. A system designer is drawn *a priori* into a concrete decision whether to design and deploy on *AUTOSAR adaptive platform* or *AUTOSAR classic platform* or indeed non-AUTOSAR platform. The design choices become therefore biased by the intended

**Figure 2.1: Placement of an** *abstract platform*

An system designer at an early **software** design stage may not necessarily care about for example what type of concrete component shall implement the function, or, which type of concrete interface provides the required data; rather the designer just wants to model the interaction between the functional software blocks: i.e. the signal name carrying the data, the directional flow of the data (providers/consumers) and the physical unit of the data on a high level and leave the further refinement of the design or indeed

The specification aims to provide a software based system description of a functional model. It further allows requirement annotation and general traceability of model elements including requirements and functional elements. The abstract description may provide a higher level view of a system, to help a system designers "'step back"' from early decisions about deployment, or indeed whether to defer that decision to a down-

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

implementation details to a downstream stage, i.e. separation of concerns.

<span id="page-9-0"></span>**2 Methodology**

<span id="page-9-1"></span>**2.1 Background**

deployment platform.

<span id="page-9-2"></span>**2.2 Usage**

10 of 62

stream design step or to a supplier(s).

While the principal use-cases are founded for *AUTOSAR adaptive platform* and *AUTOSAR classic platform*, it is not (by design) intended to be exclusive to those platforms. Usage with *other* automotive or non-automotive domains should also be

<span id="page-10-2"></span>**Figure 2.2: Relationship to non-AUTOSAR systems**

There is not a *hard* modeling dependency between an *abstract platform* and a *AUTOSAR concrete platform* view in the sense that the concrete level depends on the abstract. The methodological approach does not forbid a system designer bypassing entirely an *abstract platform* model and designing only in an *AUTOSAR concrete platform* model to achieve the desired design and deployment. Nevertheless, with the support for traceability, it should be similarly entirely possible to create an *abstract*

If the goal is to allow design of an abstract platform, it could be argued that the chosen model should also be abstract (of AUTOSAR). However, while the abstract design should be open to designers of *non-AUTOSAR platform*s to utilize, the primary focus is usage within the AUTOSAR domain i.e. *AUTOSAR adaptive platform* and *AUTOSAR classic platform*s. For that reason, the argumentation of using the AUTOSAR metamodel as the basis for the modeling approach is solidified. The *abstract platform* is designed using the AUTOSAR meta-model, but should not restrict usage of abstract

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

*platform* out of an *AUTOSAR concrete platform* description.

<span id="page-10-0"></span>**2.3 Modeling Approach**

<span id="page-10-1"></span>**2.3.1 Model Choice**

designs to AUTOSAR.

11 of 62

possible as shown in Figure [2.2](#page-10-2)

<span id="page-11-0"></span>**2.3.2 Bottom-up vs Top-down**

*concrete platform*s.

<span id="page-11-1"></span>**2.3.3 Meta-class selection**

existing meta-classes or re-design new meta-classes.

be found in other more generic non-AUTOSAR component models.

or where applicable, constrain them to the *abstract platform*.

method.

12 of 62

Based on the assumption of the model choice in [2.3.1,](#page-10-1) the next point is how to approach the creation of an abstraction. In very general terms, there are two possible

A bottom-up approach essentially involves analyzing the existing *AUTOSAR adaptive platform*, *AUTOSAR classic platform* and those *non-AUTOSAR platform*s considered in the current scope and creating an *abstract platform* design based on (but not exclusive to) the needs of these *concrete platform*s. With this approach, the *abstract platform* design is better guaranteed to fit well with the existing platforms. A potential disadvantage is that the design is still somewhat coupled to the existing *AUTOSAR*

A top-down approach involves designing a new green-fields *abstract platform* and 'making it fit' with the existing *AUTOSAR adaptive platform*, *AUTOSAR classic platform* and those *non-AUTOSAR platform*s. While offering more freedom to design, there is a risk of specifying an *abstract platform* which, in the end, is too distant from the needs of the existing platforms. The general approach therefore is to favor the bottom-up

Having decided on the general approach for the design of the abstract platform, the next question is which approach to use regarding meta-class selection, i.e. re-use

While the *AUTOSAR adaptive platform* and *AUTOSAR classic platform* are based on different architecture principles, they mostly share the same modeling principles on VFB level and thus the [VFB](#page-6-1) modeling. The approach is therefore to examine the [VFB](#page-6-1) level model in both platforms as a primary basis and the non-AUTOSAR platforms as a secondary basis. The existing AUTOSAR meta-model, especially the specification of the AUTOSAR Software-Component Template [\[2\]](#page-4-1) already provides a good basis to comprehensively design a software component model. The principles therein may also

The conclusion is to opt for re-use in so far as it makes theoretical sense on a caseby-case basis. It may be that any given identical meta-class may be used in both the *abstract platform* and *AUTOSAR concrete platform*. This approach is similar to that used when designing the *AUTOSAR adaptive platform* meta-model, and similarly, it will then be necessary to either extend meta-classes with *abstract platform* specifics,

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

approaches to designing an abstraction layer: bottom-up and top-down.

An *abstract platform* description can either be created from scratch or by abstraction.

If an *abstract platform* description is created from scratch, then a designer has a free hand to model the vehicle communications using a *green fields* approach. Due to the manual overhead in creating such a description from scratch, this is perhaps less of a

If an *abstract platform* description is created by abstraction a designer could create it by taking an existing *concrete platform* model as a basis for the content. This in practice means that this form of *abstract platform* description is immediately *more* valid than the former approach because it already has a basis in a *concrete platform* description, the same holds for tracing between the *concrete platform* and *abstract platform* models. This approach would also allow for an automated creation of an *abstract platform*

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

<span id="page-12-0"></span>**2.4 Model Creation**

description.

13 of 62

likely scenario than the 2nd approach.

<span id="page-13-0"></span>**3 Abstract System Design**

type of downstream AUTOSAR system description to use.

needed to derive a vehicle communications abstraction.c*()*

An abstract platform system description provides the possibility to achieve a higherlevel software view on the system. An architect can decide during design time which

A level of architectural freedom through abstraction is attained by formally describing the functional interactions on a *component model* level, but without fixing details of any

**[TPS\_APSD\_01000]**{DRAFT} **Principle of an abstract platform system description** dThe content of an *abstract platform* system description shall allow a platform independent specification of the functional interactions of software components in the

<span id="page-13-3"></span>**[TPS\_APSD\_01001]**{DRAFT} **Modeling of vehicle communications in an abstract platform** dThe abstract platform description should encompass formal model elements

<span id="page-13-4"></span>**[TPS\_APSD\_01002]**{DRAFT} **Agnosticism of deployment modeling artifacts in an abstract platform** dThere shall be no architecture/platform specific modeling appear at this level, except when explicitly intended and annotated/described explicitly

**Figure 3.1: Abstract Platform System Description in Methodology**

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

<span id="page-13-1"></span>**3.1 Abstract Platform Design**

<span id="page-13-2"></span>downstream implementation platform.

vehicle communications matrix.c*()*

though model artifacts.c*()*

14 of 62

<span id="page-14-1"></span>**[TPS\_APSD\_01003]**{DRAFT} **Exclusion of abstract platform artifacts to an AUTOSAR concrete platform** dTo allow a completely independent design of an *AUTOSAR concrete platform*, it should be avoided that meta-model artifacts defined within the context of an *abstract platform* are used in a *AUTOSAR concrete platform*.c

As per existing system descriptions in *AUTOSAR adaptive platform* and *AUTOSAR classic platform*s, an *abstract platform* needs its own system description to distinguish *abstract platform* content from other types of system descriptions/extracts. The basis for all AUTOSAR system descriptions/extracts is the meta-class [System](#page-15-0) and as with other AUTOSAR system descriptions, the [category](#page-47-0) shall be used to identify the

**[TPS\_APSD\_01004]**{DRAFT} **System [category](#page-47-0) for a system description with Abstract Platform content** dThe [System](#page-15-0) element that contains design artifacts that are relevant for an Abstract Platform shall have the [category](#page-47-0) AB-

System

RootSwCompositionPrototype

«atpVariation,atpSplitable»

CompositionSwComponentType

«isOfType»

1

-

+softwareComposition

+rootSoftwareComposition 0..1

+ pncVectorLength: PositiveInteger [0..1] + pncVectorOffset: PositiveInteger [0..1]

-

ARElement AtpStructureElement

 

AtpPrototype Identifiable

---

%& '(-

 !" -#\$

##\*# ! \*

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

# !) ! \*

SwComponentType

{redefines atpType}

**Figure 3.2: Modeling of an Abstract Platform [System](#page-15-0)**

— AUTOSAR CONFIDENTIAL —

*()*

<span id="page-14-2"></span>content.

15 of 62

<span id="page-14-0"></span>**3.2 System Description**

STRACT\_PLATFORM\_SYSTEM\_DESCRIPTION.c*()*

*Class* **System**

<span id="page-15-2"></span>pncVector

rootSoftware Composition

c*()*

16 of 62

*Package* M2::AUTOSARTemplates::SystemTemplate *Note* The top level element of the System Description.

<span id="page-15-3"></span>[RootSwComposition](#page-16-1)

• aggregate a [SystemMapping](#page-57-1).

[Prototype](#page-16-1)

<span id="page-15-0"></span>**Tags:**atp.recommendedPackage=Systems

*Attribute Type Mult. Kind Note*

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*

<span id="page-15-1"></span>fibexElement [FibexElement](#page-46-1) \* ref Reference to ASAM FIBEX elements specifying

mapping [SystemMapping](#page-57-1) \* aggr Aggregation of all mapping aspects relevant in the

Length PositiveInteger 0..1 attr Length of the partial networking request release

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

Communication and Topology.

Elements can be optional. **Stereotypes:** atpVariation

System Description.

**Tags:**

**Tags:**

**Table 3.1: System**

<span id="page-15-4"></span>**[constr\_6800]**{DRAFT} **Non-relevance of [FibexElement](#page-46-1) and [SystemMapping](#page-57-1) for a [System](#page-15-0) description with Abstract Platform content** dAny [System](#page-15-0) with the

<span id="page-15-5"></span>**[constr\_6801]**{DRAFT} **Non-relevance of the attributes [pncVectorLength](#page-15-2), [pncVectorOffset](#page-15-3) for a [System](#page-15-0) description with Abstract Platform content** dAny [System](#page-15-0) with the [category](#page-47-0) set to ABSTRACT\_PLATFORM\_SYSTEM\_DESCRIPTION

— AUTOSAR CONFIDENTIAL —

[category](#page-47-0) set to ABSTRACT\_PLATFORM\_SYSTEM\_DESCRIPTION shall not:

• reference a [FibexElement](#page-46-1) in the role [fibexElement](#page-15-1).

shall ignore the attributes [pncVectorLength](#page-15-2), [pncVectorOffset](#page-15-3).c*()*

be referenced from the System Element.

**Tags:**vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

atp.Splitkey=shortName, variationPoint.shortLabel

is defined in bytes as an index starting with 0.

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

partial networking request release information vector that

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=shortName, variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

*Class* **RootSwCompositionPrototype**

*Package* M2::AUTOSARTemplates::SystemTemplate

only atomic SWCs.

interconnected using SwConnectorPrototypes.

[Type](#page-17-0) represents an actual root software composition.

<span id="page-16-2"></span>AUTOSAR [VFB](#page-6-1) level component model follows those basic principles.

means to optionally identify the intent behind the component.c*()*

*Attribute Type Mult. Kind Note*

[CompositionSw](#page-17-0) [ComponentType](#page-17-0)

have the [category](#page-47-0) set to:

<span id="page-16-0"></span>**3.3 Component Design**

<span id="page-16-3"></span>and typing of components.

software Composition

c*()*

nent.

17 of 62

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *[Referrable](#page-50-0)*

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within a

software composition will often contain empty compositions which represent subsystems.

**Table 3.2: RootSwCompositionPrototype**

<span id="page-16-5"></span>**[constr\_6802]**{DRAFT} **Restriction of the [category](#page-47-0) of a [CompositionSwCompo](#page-17-0)[nentType](#page-17-0) which types a [RootSwCompositionPrototype](#page-16-1) in a [System](#page-15-0) description with Abstract Platform content** dAny [System](#page-15-0) with the [category](#page-47-0) set to AB-STRACT\_PLATFORM\_SYSTEM\_DESCRIPTION which aggregates a [RootSwComposi](#page-16-1)[tionPrototype](#page-16-1) which in turn is typed by a [CompositionSwComponentType](#page-17-0) shall

• XP\_COMPONENT\_INTENT\_COMPOSITION: the [CompositionSwComponent-](#page-17-0)

Generic software component models are (generally) quite similar in nature. The

**[TPS\_APSD\_01005]**{DRAFT} **Identification of component types in an abstract platform** dThe *abstract platform* shall exploit the [category](#page-47-0) of the component as a

The abstract component design shall focus on allowing a component design which does not force any intended downstream usage to the designer, but nevertheless allows a limited set of indicators [\[TPS\\_APSD\\_01005\]](#page-16-2) to identify the intent of the compo-

There are two main areas to considered in an abstract component model: compositions

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

<span id="page-16-1"></span>given System. According to the use case of the System, this may for example be the a more or less complete VFB description, the software of a System Extract or the software of a flat ECU Extract with

Therefore the RootSwComposition will only occasionally contain all atomic software components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port Prototypes, PortInterfaces, VariableDataPrototypes, SwcInternalBehavior etc.), and their ports are

1 tref We assume that there is exactly one top-level composition

<span id="page-16-4"></span>**Stereotypes:** isOfType

that includes all Component instances of the system

**[TPS\_APSD\_01006]**{DRAFT} **Recursive component definition in an abstract platform** dAn abstract component design shall support recursive depth-wise definition of

This [\[TPS\\_APSD\\_01006\]](#page-16-3) is no different than in *AUTOSAR adaptive platform* and *AUTOSAR classic platform* which handle compositions the same. The *abstract platform* shall take over the existing meta-classes used in the AUTOSAR meta-model as

In an *AUTOSAR adaptive platform*, a designer should have the freedom to design recursive abstract components and defer decomposition to a later stage in the process. Unlike in an *AUTOSAR concrete platform*, components are always composite; atomic

SwComponentType

«atpVariation»

+outerPort 0..\*

AtpStructureElement Identifiable PortGroup

«atpVariation» +portGroup 0..\*

«instanceRef»

ComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means hierarchical

+innerGroup 0..\*

<span id="page-17-0"></span>

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by Sw

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

*[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*, *[SwComponentType](#page-52-0)*

**Figure 3.3: Modeling of Abstract Platform Components**

components (or meta-classes thereof) are not explicitly identifiable.

+type 1

components.c*()*

the basis for the abstract component model.

CompositionSwComponentType

«isOfType»

{redefines atpType}

-

-

-

*Class* **CompositionSwComponentType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Attribute Type Mult. Kind Note*

structures of software-components can be created. **Tags:**atp.recommendedPackage=SwComponentTypes

AtpPrototype SwComponentPrototype

AtpStructureElement SwConnector

+connector \* «atpVariation,atpSplitable»

18 of 62

+component 0..\*

«atpVariation,atpSplitable»

AUTOSAR AP R19-11

ARElement AtpBlueprint AtpBlueprintable AtpType

AtpBlueprintable AtpPrototype PortPrototype

+port 0..\* «atpVariation,atpSplitable»

4

connector [SwConnector](#page-28-1) \* aggr SwConnectors have the principal ability to establish a

\* aggr The instantiated components that are part of this

vh.latestBindingTime=postBuild

Details are refined by subclasses.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=shortName, variationPoint.shortLabel

connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType.

The aggregation of SwConnectors is subject to variability

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with AssemblySw Connectors between ApplicationSwComponentTypes and ServiceSwComponentTypes during the ECU integration.

atp.Splitkey=shortName, variationPoint.shortLabel

applied for initValues of PPortComSpecs and RPortCom

with the purpose to support variant data flow.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

\* ref Reference to the ConstantSpecificationMapping to be

**Tags:**atp.Splitkey=constantValueMapping

**Tags:**atp.Splitkey=dataTypeMapping

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

used ApplicationDataTypes in ServiceInterfaces.

composition.

**Tags:**

**Tags:**

Spec.

[DataTypeMappingSet](#page-45-0) \* ref Reference to the DataTypeMapping to be applied for the

**Table 3.3: CompositionSwComponentType**

<span id="page-18-3"></span>**[constr\_6813]**{DRAFT} **Restriction of [SwComponentType](#page-52-0)s in an Abstract Platform** dIn a [System](#page-15-0) with the [category](#page-47-0) set to AB-STRACT\_PLATFORM\_SYSTEM\_DESCRIPTION any [SwComponentPrototype](#page-52-1) shall

Such that these types are excluded from typing a [SwComponentPrototype](#page-52-1)c*()*

<span id="page-18-0"></span>**[constr\_6803]**{DRAFT} **Restriction of the [category](#page-47-0) of a [CompositionSwCom](#page-17-0)[ponentType](#page-17-0) which references a [SwComponentPrototype](#page-52-1) in a [System](#page-15-0) description with Abstract Platform content** dIn a [System](#page-15-0) with the [category](#page-47-0) set to ABSTRACT\_PLATFORM\_SYSTEM\_DESCRIPTION any [CompositionSwComponent-](#page-17-0)[Type](#page-17-0) which is referenced by a [SwComponentPrototype](#page-52-1) in the [type](#page-52-2) shall have the

• unspecified: the [CompositionSwComponentType](#page-17-0) represents an as yet un-

— AUTOSAR CONFIDENTIAL —

*Class* **CompositionSwComponentType**

[ConstantSpecification](#page-44-0) [MappingSet](#page-44-0)

• a [AtomicSwComponentType](#page-43-0) in the role [type](#page-52-2).

known or unspecified software component.

• a [ParameterSwComponentType](#page-49-1) in the role [type](#page-52-2).

[Prototype](#page-52-1)

component [SwComponent](#page-52-1)

<span id="page-18-1"></span>constantValue Mapping

<span id="page-18-2"></span>dataType Mapping

not reference:

[category](#page-47-0) set to:

19 of 62

• [XP\\_COMPONENT\\_INTENT\\_COMPOSITION](#page-16-4): the [CompositionSwComponent-](#page-17-0)

• XP\_COMPONENT\_INTENT\_APPLICATION: the [CompositionSwComponent-](#page-17-0)

• XP\_COMPONENT\_INTENT\_SENSORACTUATOR: the [CompositionSwCompo-](#page-17-0)

Rationale for the existence of [\[constr\\_6803\]](#page-18-0): Without such a indicator, it is very arbitrary how to trace between an *abstract platform* and *concrete platform* - foreseeably the abstract component could only be derived by default to say an arbitrary representation in a downstream platform and it would be a pure manual step and not allow for any future automation. The intent should therefore allow an architect to avoid specifics but

**[constr\_6804]**{DRAFT} **Non-relevance of [ConstantSpecificationMap](#page-44-0)[pingSet](#page-44-0) and [DataTypeMappingSet](#page-45-0) for a [CompositionSwComponent-](#page-17-0)[Type](#page-17-0) in an Abstract Platform** dIn a [System](#page-15-0) with the [category](#page-47-0) set to AB-STRACT\_PLATFORM\_SYSTEM\_DESCRIPTION any [CompositionSwComponent-](#page-17-0)[Type](#page-17-0) which is referenced by a [SwComponentPrototype](#page-52-1) in the role [type](#page-52-2) shall not

• a [ConstantSpecificationMappingSet](#page-44-0) in the role [constantValueMap-](#page-18-1)

Abstract ports shall follow the general rule of being designated input or output at design time. Assigning a port to be both input and output shall not be possible. Note: it would be still possible to group two ports (one input, one output) into a logical port grouping which could be represented as a single [IO](#page-5-4) port in a *concrete platform*. This

**[TPS\_APSD\_01007]**{DRAFT} **Prototyping of ports in an abstract platform** dAn ab-

One important difference with an abstract port in contrast to a concrete port is that of [\[TPS\\_APSD\\_01008\]](#page-20-0). It does not imply a [SOA](#page-6-2) as in a *AUTOSAR adaptive platform* [ServiceInterface](#page-51-0). Neither does it hard-type a particular functional usage to a peer

Nevertheless, it is important at an early abstract design stage to be able to model that a port at a later design stage is intended for a certain use. For this reason it is possible

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

stract level port is *either* in the role of consumer or provider but not both.c*()*

port as in for example a [PersistencyInterface](#page-50-1) or [NvDataInterface](#page-49-2).

• a [DataTypeMappingSet](#page-45-0) in the role [dataTypeMapping](#page-18-2).

<span id="page-19-1"></span>[\[TPS\\_APSD\\_01007\]](#page-19-1) may change in future releases.

[Type](#page-17-0) represents an actual composite software component.

[nentType](#page-17-0) represents a sensor or actuator software component.

[Type](#page-17-0) represents an application software component.

<span id="page-19-2"></span>facilitate automation of these decisions.

c*()*

reference:

c*()*

20 of 62

[ping](#page-18-1).

<span id="page-19-0"></span>**3.4 Port Design**

to optionally indicate the port intent via the [category](#page-47-0). This serves as a hint which may be optionally considered when deriving (if it has a semantical meaning on the

**[TPS\_APSD\_01008]**{DRAFT} **Generic typing of interfaces in an abstract platform**

Port grouping is fairly standard in component models, though it is really at the discretion of the model itself what the semantic meaning of a port group is. Several scenarios are possible such as limiting inclusion of discrete ports in discrete groups or allowing

Some models define an abstract port group as being a composition which may be further decomposed in a downstream platform. The AUTOSAR model allows ports to

**[TPS\_APSD\_01009]**{DRAFT} **Grouping of ports in an abstract platform**

Further rationale for [\[TPS\\_APSD\\_01009\]](#page-20-1) is that not only since this represents a logical grouping in the abstract level, but also to trace to a port grouping in a *concrete platform*

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

<span id="page-20-1"></span>be optionally contained in groups, and can be reused in an *abstract platform*.

dAssigning discrete ports to zero or more port groups shall be possible.c*()*

<span id="page-20-0"></span>downstream platform).

if it is supported.

21 of 62

dAn abstract level port interface shall be generic.c*()*

discrete ports to be mapped into different groups.

 -

ARElement AtpBlueprint AtpBlueprintable AtpType

> ---

-

AtpBlueprintable AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

{redefines atpType}

«isOfType»

1

+requiredInterface

<span id="page-21-0"></span>**Figure 3.4: Modeling of Abstract Platform Ports**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *[Referrable](#page-50-0)*

5

— AUTOSAR CONFIDENTIAL —

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

SwComponentType

PortPrototype

+port 0..\* «atpVariation,atpSplitable»

AbstractProvidedPortPrototype AbstractRequiredPortPrototype

PPortPrototype RPortPrototype

«isOfType»

1

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mult. Kind Note*

{redefines atpType}

+providedInterface

*Class PortPrototype* (abstract)

22 of 62

existence of ports.

PortInterface

CompositeInterface

4

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

**Tags:**atp.Status=draft

communication.

Annotation ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

Annotation ModePortAnnotation \* aggr Annotations on this mode port.

Annotation TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Attribute Type Mult. Kind Note*

Annotation NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

Props PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

<span id="page-22-1"></span>**Table 3.4: PortPrototype**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*

*Subclasses* [ClientServerInterface,](#page-44-1) [CompositeInterface,](#page-25-0) *DataInterface*, *DiagnosticPortInterface*, ModeSwitchInterface,

(ordered) SymbolProps \* aggr This represents the SymbolProps used for the definition

<span id="page-22-0"></span>**Table 3.5: PortInterface**

5

— AUTOSAR CONFIDENTIAL —

Interface, [ServiceInterface,](#page-51-0) *[TimeSynchronizationInterface](#page-57-2)*, TriggerInterface

*[PersistencyInterface](#page-50-1)*, *PlatformHealthManagementInterface*, RawDataStreamInterface, RestService

**Tags:**

**Stereotypes:** atpSplitable

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

atp.Splitkey=shortName atp.Status=draft

*Class PortPrototype* (abstract)

Annotation

Annotation

Annotation

Annotation

*Class PortInterface* (abstract)

IoHwAbstractionServer

Annotation DelegatedPort

Annotation ParameterPort

Annotation SenderReceiver

clientServer

delegatedPort

ioHwAbstraction Server Annotation

modePort

nvDataPort

parameterPort

portPrototype

senderReceiver

triggerPort

namespace

23 of 62

*Class* **PortGroup**

that is defined in a component which is part of this

**Tags:**vh.latestBindingTime=preCompileTime

which belongs to the group. A port can belong to several

CompositionSwComponentType.

groups or to no group at all. **Stereotypes:** atpVariation

4

information shall be available on the VFB level in order to delegate it properly via compositions. When propagated into the ECU extract, this information is used as input for the configuration of Services like the Communication Manager. A PortGroup is defined locally in a component (which can be a

composition) and refers to the "outer" ports belonging to the group as well as to the "inner" groups which propagate this group into the components which are part of a composition. A PortGroup within an atomic

*Note* Group of ports which share a common functionality, e.g. need specific network resources. This

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*,

innerGroup [PortGroup](#page-22-0) \* iref Links a PortGroup in a composition to another PortGroup,

outerPort [PortPrototype](#page-21-0) \* ref Outer PortPrototype of this AtomicSwComponentType

**Table 3.6: PortGroup**

<span id="page-23-0"></span>**[constr\_6805]**{DRAFT} **Non-relevance of [PRPortPrototype](#page-49-3) for a [System](#page-15-0) with Abstract Platform content** dAn [CompositeInterface](#page-25-0) shall not be referenced by a

Rationale for [\[constr\\_6805\]](#page-23-0): The usage of [PRPortPrototype](#page-49-3) is tightly coupled to

**[constr\_6806]**{DRAFT} **Restriction of the [category](#page-47-0) of a [PortInterface](#page-22-1) for a [System](#page-15-0) description with Abstract Platform content** dIn a [System](#page-15-0) with the [cat](#page-47-0)[egory](#page-47-0) set to ABSTRACT\_PLATFORM\_SYSTEM\_DESCRIPTION any [PortInterface](#page-22-1)

• unspecified: the precise usage of the [PortInterface](#page-22-1) is as yet unknown or

• XP\_PORT\_INTENT\_CTRL\_SECURITY: the [PortInterface](#page-22-1) represents a con-

• XP\_PORT\_INTENT\_CTRL\_TIMESYNC: the [PortInterface](#page-22-1) represents a control port to a time synchronization entity: e.g. an *AUTOSAR adaptive platform*

• XP\_PORT\_INTENT\_DATA\_STORAGE: the [PortInterface](#page-22-1) represents a port to a storage entity used to hold persistent data: e.g. an *AUTOSAR adaptive platform* [PersistencyInterface](#page-50-1) or *AUTOSAR classic platform* [NvDataInterface](#page-49-2)

• XP\_PORT\_INTENT\_DATA\_APPLICATION: the [PortInterface](#page-22-1) represents a

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

trol port to a security entity: e.g. a cryptographic or authentication entity.

<span id="page-23-1"></span>reading/writing to [NVM](#page-6-3) which is out of scope for an *abstract platform* description.

[PRPortPrototype](#page-49-3) in the role [providedRequiredInterface](#page-49-4).c*()*

SWC cannot be linked to inner groups.

*Attribute Type Mult. Kind Note*

*Class* **PortGroup**

*[Referrable](#page-50-0)*

may have one of the following categories:

[TimeSynchronizationInterface](#page-57-2)

general application data port.

unspecified.

c*()*

24 of 62

<span id="page-24-1"></span>**[TPS\_APSD\_01010]**{DRAFT} **Agnosticism of abstract platform interfaces to middleware deployments** dAn *abstract platform* interface shall be agnostic of both archi-

Unlike in an *AUTOSAR concrete platform* interface, the interface type shall not convey anything relating to the contractual port usage or about the underlying signaling

Nevertheless, in designing an *abstract platform* interface, it is prudent to be aware of design features from *concrete platform* interfaces which could benefit the design. One principal feature which shall be used is the composition/aggregation of elements within

**[TPS\_APSD\_01011]**{DRAFT} **Aggregation of interface elements in an abstract platform interface** dAn *abstract platform* interface shall aggregate all exchange ele-

This [\[TPS\\_APSD\\_01011\]](#page-24-2) is the design approach normally taken in [SOA](#page-6-2) and is in practice in *AUTOSAR adaptive platform* [ServiceInterface](#page-51-0) and shall form the basis of the design. An alternative approach would be to use *atomic* interfaces (an interface with only a singular message exchange element) as used in practice in the *AUTOSAR classic platform* [ClientServerInterface](#page-44-1) and [SenderReceiverIn](#page-51-1)[terface](#page-51-1). However, a *composite* interface is a super-set of the *atomic* in aggregation,

offers more flexibility and can be directly applied better to modern architectures.

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

<span id="page-24-0"></span>**3.5 Interface Design**

<span id="page-24-2"></span>the interface.

25 of 62

tecture and any middleware deployment options.c*()*

architecture between ports [\[TPS\\_APSD\\_01010\]](#page-24-1).

ments associated with that interface.c*()*

PortInterface

ARElement AtpType

{redefines atpType}

DataPrototype

AutosarDataType

+type 1

AutosarDataPrototype

«isOfType»

CompositeInterface

«atpVariation»

 -

 

 -

 -

VariableDataPrototype AtpStructureElement

ArgumentDataPrototype

*Note* This represents the ability to define a PortInterface that consists of a composition of commands and

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[PortInterface](#page-22-1)*, *[Referrable](#page-50-0)*

<span id="page-25-1"></span>command [ClientServerOperation](#page-26-0) \* aggr This represents the collection of methods defined in the

5

— AUTOSAR CONFIDENTIAL —

**Tags:**

atp.Status=draft

context of a ServiceInterface. **Stereotypes:** atpVariation

vh.latestBindingTime=blueprintDerivationTime

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

<span id="page-25-0"></span>**Figure 3.5: Modeling of Abstract Platform interfaces**

+indication 0..\*

Identifiable

--- 

--

-

-

 !-

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

atp.recommendedPackage=CompositeInterfaces

ClientServerOperation + fireAndForget: Boolean [0..1]

«atpVariation»

+command 0..\*

+ direction: ArgumentDirectionEnum

+argument \* {ordered} «atpVariation»

*Package* M2::AUTOSARTemplates::AbstractPlatform

*Attribute Type Mult. Kind Note*

*Class* **CompositeInterface**

26 of 62

indications. **Tags:**

atp.Status=draft

4

<span id="page-26-0"></span>**Table 3.7: CompositeInterface**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*,

<span id="page-26-3"></span>[ArgumentDataPrototype](#page-27-0) \* aggr An argument of this ClientServerOperation

fireAndForget Boolean 0..1 attr This attribute defines whether this method is a fire&forget

<span id="page-26-1"></span>**Table 3.8: ClientServerOperation**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-46-0)*, *[Multilanguage](#page-49-0)*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype

**Table 3.9: VariableDataPrototype**

— AUTOSAR CONFIDENTIAL —

might lead to a situation where the memory allocation can be avoided.

VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

possibleApError [ApApplicationError](#page-40-1) \* ref This reference identifies AdaptivePlatformApplication

**Tags:**

atp.Status=draft

context of a ServiceInterface. **Stereotypes:** atpVariation

**Stereotypes:** atpVariation

method (true) or not (false). **Tags:**atp.Status=draft

ApplicationErrors separately. **Tags:**atp.Status=draft

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

ServerOperation. **Tags:**atp.Status=draft

<span id="page-26-4"></span>[ApApplicationErrorSet](#page-40-2) \* ref This reference represents the ability to refer to an entire

vh.latestBindingTime=blueprintDerivationTime

**Tags:**vh.latestBindingTime=blueprintDerivationTime

Errors as a possible error raised by the enclosing Client

group of ApApplicationErrors as one model element instead of having to refer to all the represented Ap

<span id="page-26-2"></span>indication [VariableDataPrototype](#page-26-1) \* aggr This represents the collection of events defined in the

*Class* **CompositeInterface**

*Class* **ClientServerOperation**

argument (ordered)

<span id="page-26-5"></span>possibleApError

Set

27 of 62

*[Referrable](#page-50-0)*

*Class* **VariableDataPrototype**

executes.

*[Referrable](#page-49-0)*, *[Referrable](#page-50-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

*Class* **ArgumentDataPrototype**

direction ArgumentDirection Enum

ImplPolicy ServerArgumentImpl

optional arguments.

the attribute [fireAndForget](#page-26-3).c*()*

implementation in the respective middleware.

[terface](#page-25-0) with the role [command](#page-25-1) shall not:

ments.

PolicyEnum

serverArgument

ports:

c*()*

28 of 62

*[Referrable](#page-49-0)*, *[Referrable](#page-50-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

owned by a particular ClientServerOperation.

Rationale for [\[constr\\_6807\]](#page-27-1): is grounded in [\[TPS\\_APSD\\_01003\]](#page-14-1).

*Note* An argument of an operation, much like a data element, but also carries direction information and is

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-46-0)*, *[Multilanguage](#page-49-0)*

**Table 3.10: ArgumentDataPrototype**

<span id="page-27-1"></span>**[constr\_6807]**{DRAFT} **Exclusivity of an [CompositeInterface](#page-25-0) to an Abstract Platform** dA [CompositeInterface](#page-25-0) shall not type a [PortPrototype](#page-21-0) unless the [category](#page-47-0) of the [System](#page-15-0) is ABSTRACT\_PLATFORM\_SYSTEM\_DESCRIPTION.c*()*

Within an [CompositeInterface](#page-25-0) there shall be 2 forms of exchanging data between

• [command](#page-25-1): a message that shall be exchanged via a command call out ([RPC](#page-6-4)) with

• [indication](#page-26-2): a message that shall be exchanged (indicated) with optional argu-

Further exchange types may be added in future releases. There is no particular behavior associated with these exchange types in the abstract level, rather they are there to inform the *concrete platform* how to realize the modeling and more importantly the

<span id="page-27-2"></span>**[constr\_6808]**{DRAFT} **Non-relevance of the attribute [fireAndForget](#page-26-3) for a [ClientServerOperation](#page-26-0) used in a [CompositeInterface](#page-25-0)** dA [ClientServer-](#page-26-0)[Operation](#page-26-0) aggregated in a [CompositeInterface](#page-25-0) in the role [command](#page-25-1) shall ignore

<span id="page-27-3"></span>**[constr\_6809]**{DRAFT} **Non-relevance of [ApApplicationError](#page-40-1) and [ApAppli](#page-40-2)[cationErrorSet](#page-40-2) for a [ClientServerOperation](#page-26-0) in the context of a [Compos](#page-25-0)[iteInterface](#page-25-0)** dAny [ClientServerOperation](#page-26-0) aggregated in a [CompositeIn-](#page-25-0)

• reference a [ApApplicationErrorSet](#page-40-2) in the role [possibleApErrorSet](#page-26-5).

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

• reference a [ApApplicationError](#page-40-1) in the role [possibleApError](#page-26-4).

<span id="page-27-0"></span>1 attr This attribute specifies the direction of the argument

primitive arguments and structures.

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

prototype.

Note it is entirely possible that the downstream platform only supports atomic interface types, in this case, in the derivation engineering step the designer must take steps to decompose the composite interface to discrete atomic interfaces. Obviously this has an impact on ports which would need to be created or alternatively some facade

While support for modeling of port connectors in an *abstract platform* entirely makes sense for certain architectures in others it doesn't. Especially for [SOA](#page-6-2) based platforms it can be argued that they are superfluous - SOA middlewares typically only create the "'connection"' when the service provider is "'found"' during run time after the other side

The *abstract platform* model has connectors, though it does not imply that they must be relevant in a downstream platform. Theoretically the downstream platform may still not be decided, but a designer may wish to still model connectors for those downstream

**[TPS\_APSD\_01012]**{DRAFT} **Modeling of connectors in an abstract platform** dIt

The proviso for [\[TPS\\_APSD\\_01012\]](#page-28-2) is that, (as with any *abstract platform* element,) they can be ignored for downstream platforms which do not support them. The basis for connectors in an *abstract platform* model shall be the meta-class [SwConnector](#page-28-1).

*Note* The base class for connectors between ports. Connectors have to be identifiable to allow references from

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*,

mapping PortInterfaceMapping 0..1 ref Reference to a PortInterfaceMapping specifying the

**Table 3.11: SwConnector**

— AUTOSAR CONFIDENTIAL —

mapping of unequal named PortInterface elements of the two different PortInterfaces typing the two PortPrototypes which are referenced by the ConnectorPrototype.

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

shall be possible to model port connectors in the *abstract platform* model.c*()*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Subclasses* [AssemblySwConnector,](#page-29-1) [DelegationSwConnector,](#page-29-2) [PassThroughSwConnector](#page-29-3)

<span id="page-28-1"></span>the system constraint template.

*Attribute Type Mult. Kind Note*

pattern employed to aggregate the atomic interfaces.

<span id="page-28-0"></span>**3.6 Connector Design**

<span id="page-28-2"></span>platforms that do support connectors.

*Class SwConnector* (abstract)

*[Referrable](#page-50-0)*

29 of 62

has initiated a search.

*Class* **DelegationSwConnector**

*Class* **AssemblySwConnector**

provider AbstractProvidedPort Prototype

requester AbstractRequiredPort Prototype

*Class* **PassThroughSwConnector**

Port AbstractProvidedPort Prototype

Port AbstractRequiredPort Prototype

<span id="page-29-0"></span>**3.7 Data Type Design**

providedOuter

requiredOuter

30 of 62

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

CompositionSwComponentType.

*[Referrable](#page-50-0)*, *[SwConnector](#page-28-1) Attribute Type Mult. Kind Note*

delegation PortPrototypes.

*[Referrable](#page-50-0)*, *[SwConnector](#page-28-1) Attribute Type Mult. Kind Note*

that is owned by the composition).

*[Referrable](#page-50-0)*, *[SwConnector](#page-28-1) Attribute Type Mult. Kind Note*

*Note* A delegation connector delegates one inner PortPrototype (a port of a component that is used inside the

innerPort [PortPrototype](#page-21-0) 1 iref The port that belongs to the ComponentPrototype in the

outerPort [PortPrototype](#page-21-0) 1 ref The port that is located on the outside of the Composition

<span id="page-29-1"></span>**Table 3.12: DelegationSwConnector**

*Note* AssemblySwConnectors are exclusively used to connect SwComponentPrototypes in the context of a

<span id="page-29-3"></span>**Table 3.13: AssemblySwConnector**

*Note* This kind of SwConnector can be used inside a CompositionSwComponentType to connect two

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*,

**Table 3.14: PassThroughSwConnector**

With reference to [\[TPS\\_APSD\\_01013\]](#page-30-0), this is where any further description of types in the abstract view stops. Given the existing high-level nature of the AUTOSAR appli-

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*,

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*,

<span id="page-29-2"></span>composition) to a outer PortPrototype of compatible type that belongs directly to the composition (a port

composition

Type

0..1 iref Instance of providing port.

0..1 iref Instance of requiring port.

1 ref This represents the provided outer delegation Port

1 ref This represents the required outer delegation Port

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

Prototype of the PassThroughSwConnector.

Prototype of the PassThroughSwConnector.

**Tags:**xml.typeElement=true

cation types, it is possible to take over a limited model of the the existing AUTOSAR meta-classes as the basis for a model of data type definition in an *abstract platform*.

<span id="page-30-0"></span>**[TPS\_APSD\_01013]**{DRAFT} **Abstraction of implementation details of data types in an abstract platform** dData types in the abstract level should be concerned with at most a high-level typing of identifiers and the physical meaning behind them and not in

The AUTOSAR data type model starts with [AutosarDataType](#page-31-0). The meta-class [AutosarDataType](#page-31-0) inherits from [Identifiable](#page-46-0) which provides the identifying attributes needed: [longName](#page-49-5), [shortName](#page-51-2). The [category](#page-47-0) is then used to indicate the

**[TPS\_APSD\_01014]**{DRAFT} **Allowed data types in an abstract platform** dThe *ab-*

The basis for allowed data types in an *abstract platform* are those application data types cited in AUTOSAR Software-Component Template [\[2\]](#page-4-1) chapter "'Data Categories"'. [category](#page-47-0). It is necessary to lock out the other unsupported data types

> ARElement AtpType AutosarDataType

«atpVariation» SwDataDefProps

AtpBlueprint AtpBlueprintable ApplicationDataType

ApplicationPrimitiveDataType ApplicationCompositeDataType

**Figure 3.6: Modeling of Abstract Platform data types**

— AUTOSAR CONFIDENTIAL —

ApplicationRecordDataType ApplicationArrayDataType

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

+swDataDefProps

0..1

*stract platform* shall support a high-level specification of data typing of:

• single values in the form of [category](#page-47-0) [VALUE](#page-32-1)

«isOfType» +type

{redefines atpType}

1

• structures in the form of [category](#page-47-0) [ARRAY](#page-32-2)

• arrays in the form of [category](#page-47-0) [ARRAY](#page-32-2)

DataPrototype AutosarDataPrototype

any way convey implementation details.c*()*

<span id="page-30-1"></span>application level data type.

c*()*

via constraints.

31 of 62

*Class AutosarDataType* (abstract)

*Class ApplicationDataType* (abstract)

Types only.

swDataDef Props

classes.c*()*

32 of 62

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for ECU software.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, [ApplicationPrimitiveDataType](#page-41-0)

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-31-0"></span>*[Referrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*

*Subclasses AbstractImplementationDataType*, *[ApplicationDataType](#page-31-1) Attribute Type Mult. Kind Note*

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[Multilanguage](#page-49-0)*

[SwDataDefProps](#page-53-0) 0..1 aggr The properties of this AutosarDataType.

<span id="page-31-1"></span>**Table 3.15: AutosarDataType**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-31-0)*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*

**Table 3.16: ApplicationDataType**

<span id="page-31-2"></span>**[constr\_6810] Applicable categories for data types in an abstract platform** dTable [3.17](#page-32-3) defines the applicable data type [category](#page-47-0)s relating to applicable meta-model

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

Holds one or several further elements which can have different [AutosarDataType](#page-31-0)s.

Can hold values of different data types. A [UNION](#page-32-4) data prototype can contain only one of its elements at a time. The size of the [UNION](#page-32-4) is at least the size of the largest member.

An as yet unspecified type, to be defined before, or latest during, an implementation stage.

<span id="page-32-3"></span>**Category Applicable to ... Description**

**[ApplicationDataType](#page-31-1)**

<span id="page-32-7"></span>**STRUCTURE** x x x

<span id="page-32-4"></span>**UNION**

<span id="page-32-5"></span>**DEFERRED** x

*concrete platform*.

stream stage.

33 of 62

<span id="page-32-0"></span>**3.7.1 Deferred Data Type**

**[ApplicationArrayDataType](#page-40-3)**

**[ApplicationRecordDataType](#page-42-0)**

**[ApplicationPrimitiveDataType](#page-41-0)**

[ApplicationDataType](#page-31-1) to a later design stage.c*()*

**[ApplicationRecordElement](#page-42-1)**

**[ApplicationArrayElement](#page-41-1)**

**[ApplicationValueSpecification](#page-42-2)**

<span id="page-32-1"></span>**VALUE** x x x x Contains a single value.

<span id="page-32-2"></span>**ARRAY** x x x A fixed-sized array of sub-elements of the same type.

**Table 3.17: Usage of [category](#page-47-0) for Data Types**

Further to the data types taken over from the AUTOSAR Software-Component Template [\[2\]](#page-4-1) chapter "'Data Categories"', the *abstract platform* introduces a further exclusive type called [DEFERRED](#page-32-5). Due to the fact that a data type may not yet be known in the *abstract platform* or shall be defined later in the design in a downstream stage, the typing shall be deferred with the proviso that it shall be defined during derivation to a

This allows an extra level of flexibility in abstract modeling just the signals between ports and any for example a [unit](#page-57-3), but leaving the implementation details to the down-

<span id="page-32-8"></span>**[TPS\_APSD\_01015]**{DRAFT} **Deferral of the [category](#page-47-0) of an [Application-](#page-31-1)[DataType](#page-31-1) typing in an abstract platform** dIt shall be possible to defer typing of an

<span id="page-32-9"></span>**[TPS\_APSD\_01016]**{DRAFT} **Concrete definition of a deferred type** dDeferred [Ap](#page-31-1)[plicationDataType](#page-31-1)s should be defined before or latest during data type mapping

<span id="page-32-10"></span>**[TPS\_APSD\_01017]**{DRAFT} **The [category](#page-47-0) of a deferred type in an abstract plat-**

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

to an [ImplementationDataType](#page-48-0) in an *AUTOSAR concrete platform*.c*()*

<span id="page-32-6"></span>**form** dThe value [ApplicationDataType](#page-31-1).[category](#page-47-0) shall be [DEFERRED](#page-32-5).c*()*

**[constr\_6811]**{DRAFT} **Exclusivity of [ApplicationDataType](#page-31-1).[category](#page-47-0) [DE-](#page-32-5)[FERRED](#page-32-5) to the** *abstract platform* dUsage of [ApplicationDataType](#page-31-1).[category](#page-47-0)

Currently those [category](#page-47-0)s taken over from the AUTOSAR Software-Component Template [\[2\]](#page-4-1) chapter "'Data Categories"' have retained their attributes in the *abstract plat-*

**[constr\_6812]**{DRAFT} **[SwDataDefProps](#page-53-0) applicable to [ApplicationDataType](#page-31-1)s exclusive to the** *abstract platform* dA complete list of the allowed [SwDataDefProps](#page-53-0) attributes and their multiplicities which are allowed for a given [category](#page-47-0) is shown in

**Attributes of SwDataDefProps Root Elem. Attribute Existence**

**[ApplicationDataType](#page-31-1)**

**[annotation](#page-54-0)** x x x \* \* \* \*

**[physConstrs](#page-45-2)** <sup>x</sup> <sup>x</sup> <sup>x</sup> 0..1 0..1

**[ternalConstrs](#page-45-3)** <sup>x</sup> <sup>x</sup> <sup>x</sup> d/c[1](#page-33-2) d/c **[displayFormat](#page-54-3)** x x x 0..1 0..1

**[swImplPolicy](#page-55-0)** x 0..1 0..1 0..1

**[compuMethod](#page-54-1)** x 0..1

**[invalidValue](#page-54-4)** x 0..1

**[swIntendedResolution](#page-55-1)** x x x 0..1

**[unit](#page-57-3)** x 0..1 0..1

**[ApplicationRecordElement](#page-42-1)** <sup>x</sup> <sup>x</sup> <sup>x</sup> 1..\*

**[ApplicationArrayElement](#page-41-1)** <sup>x</sup> <sup>x</sup> <sup>x</sup> <sup>1</sup>

**[maxNumberOfElements](#page-41-3)** <sup>x</sup> <sup>1</sup>

**Table 3.18: Allowed Attributes vs. [category](#page-47-0) for [Appli-](#page-31-1)**

— AUTOSAR CONFIDENTIAL —

**[dataConstr](#page-54-2).[dataConstrRule](#page-45-1)[.](#page-45-2)**

**[dataConstr](#page-54-2).[dataConstrRule](#page-45-1).[in-](#page-45-3)**

**[swTextProps](#page-56-0)** x

**Other Attributes below the Root Element**

**[ApplicationArrayElement](#page-41-1)[.](#page-41-3)**

**[cationDataType](#page-31-1)s**

**[element](#page-42-3):**

**[element](#page-41-2):**

<span id="page-33-2"></span><sup>1</sup>don't care

34 of 62

**[ApplicationRecordElement](#page-42-1)**

**[ApplicationArrayElement](#page-41-1)**

**[VALUE](#page-32-1)**

**[DEFERRED](#page-32-5)**

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

**[STRUCTURE](#page-32-7)**

**[ARRAY](#page-32-2)**

**per Category**

[DEFERRED](#page-32-5) shall be limited to the *abstract platform*.c*()*

<span id="page-33-0"></span>**3.7.2 Attributes of SwDataDefProps**

<span id="page-33-3"></span>*form*, this is subject to change in the future.

<span id="page-33-1"></span>table [3.18.](#page-33-1)c*()*

Rationale for [\[constr\\_6811\]](#page-32-6): is grounded in [\[TPS\\_APSD\\_01003\]](#page-14-1).

<span id="page-34-0"></span>**[TPS\_APSD\_01018]**{DRAFT} **Exclusion of type mapping in an abstract platform** dSince the *abstract platform* shall work only with types on the level of [Applica](#page-31-1)[tionDataType](#page-31-1)s, there shall be no type mapping in an *abstract platform* (see [\[con-](#page-19-2)

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

[str\\_6804\]](#page-19-2)).c*()*

35 of 62

The AUTOSAR meta-model already provides a healthy set of meta-classes for the topic of requirements in the AUTOSAR Standardization Template [\[1\]](#page-4-0) [TPS\_STDT\_00060]. For requirements engineering (annotation, documentation, rationalization, traceability)

The intent of [\[TPS\\_APSD\\_01100\]](#page-35-3) is to allow (during the design of an *abstract platform*) a designer to early annotate an *abstract platform* description with requirements. During any time in the design stage, a parent requirement can be recursively broken-down (decomposed) into N x *child* level requirements and annotated to an *abstract platform*

**[TPS\_APSD\_01100]**{DRAFT} **Requirement annotation in an abstract platform** dIt shall be possible to specify any number of levels of engineering requirements and

It is at the discretion of the designer how and when to do this step and to decide when the current decomposition level is sufficient. During the *concrete platform* implementa-

There are no restrictions on what a requirement is, nor on the number of decompositions of a requirement. The meta-class [StructuredReq](#page-35-4) may be reused directly for

*Note* This represents a structured requirement. This is intended for a case where specific requirements for

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *Paginateable*, *[Referrable](#page-50-0)*,

appliesTo standardNameEnum \* attr This attribute represents the platform the requirement is

conflicts DocumentationBlock 0..1 aggr This represents an informal specification of conflicts.

5

— AUTOSAR CONFIDENTIAL —

assigned to. **Tags:**

xml.sequenceOffset=25

**Tags:**xml.sequenceOffset=40

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

xml.namePlural=APPLIES-TO-DEPENDENCIES

tion stage a developer would then implement according to the requirements.

annotate those to an *abstract platform* description accordingly.c*()*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

Note that this can be rendered as a labeled list.

<span id="page-35-4"></span>features are collected.

*Attribute Type Mult. Kind Note*

*[Traceable](#page-39-0)*

<span id="page-35-0"></span>**4 Requirements**

in an *abstract platform*, they can be directly applied.

<span id="page-35-2"></span>**4.2 Requirement Annotation**

<span id="page-35-1"></span>**4.1 General**

<span id="page-35-3"></span>description.

36 of 62

requirement specification.

*Class* **StructuredReq**

4

initiated.

**Tags:**xml.sequenceOffset=5

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=8

which issued the requirement. **Tags:**xml.sequenceOffset=6

**Tags:**xml.sequenceOffset=20

essential part of the requirement. **Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=7

**Tags:**xml.sequenceOffset=35

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

supporting material.

acceptance tests.

modeled as annotation, since these remark is still

same specification level. This supports for example the of

denote for example is it an "enhancement", "new feature"

references to use cases should be done in the trace

superclass Traceable. **Tags:**xml.sequenceOffset=30

requirement.

requirement.

dependencies. Note that upstream tracing should be formalized in the property trace provided by the

date DateTime <sup>1</sup> attr This represents the date when the requirement was

dependencies DocumentationBlock 0..1 aggr This represents an informal specifiaction of

description DocumentationBlock 0..1 aggr Ths represents the general description of the

importance String <sup>1</sup> attr This allows to represent the importance of the

issuedBy String <sup>1</sup> attr This represents the person, organization or authority

rationale DocumentationBlock 0..1 aggr This represents the rationale of the requirement.

Material DocumentationBlock 0..1 aggr This represents an informal specifiaction of the

testedItem [Traceable](#page-39-0) \* ref This assocation represents the ability to trace on the

type String <sup>1</sup> attr This attribute allows to denote the type of requirement to

useCase DocumentationBlock 0..1 aggr This describes the relevant use cases. Note that formal

**Table 4.1: StructuredReq**

• functional tracing: See [\[TPS\\_APSD\\_01102\]](#page-37-1). Here there are 2 possibilities:

— AUTOSAR CONFIDENTIAL —

etc.

relation.

remark DocumentationBlock 0..1 aggr This represents an informal remark. Note that this is not

*Class* **StructuredReq**

supporting

37 of 62

<span id="page-36-0"></span>**4.3 Requirement Traceability**

Tracing in a *abstract platform* description is relevant in 2 forms:

• engineering requirements tracing: See [\[TPS\\_APSD\\_01101\]](#page-37-0).

**–** If an existing *abstract platform* description is used to derive parts of an existing *concrete platform* description (e.g: [VFB](#page-6-1) level elements in a *AUTOSAR classic platform* model), those elements 'derived from' or 'related to' can be

**–** Inversely, if a *abstract platform* shall be created out of an existing *concrete platform* description (e.g: *adaptive platform* ApplicationManifest level elements in a *AUTOSAR adaptive platform* model), those elements 'ab-

stracted out of' or 'related to' can be traced between the models.

<span id="page-37-0"></span>**[TPS\_APSD\_01101]**{DRAFT} **Requirements tracing in an abstract platform** dDecomposed requirements specified as part of the requirements annotation engineering step may be traced within the model description to their composite source.c

**[TPS\_APSD\_01102]**{DRAFT} **Functional tracing in an abstract platform** dIt shall be possible to utilize two way tracing between an *abstract platform* description and

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

traced between the models.

*concrete platform* description.c*()*

<span id="page-37-1"></span>*()*

38 of 62

«invariant» {These elements shall not be nested recursively}

-

+useCase 0..1

+conflicts 0..1

+supportingMaterial

+dependencies 0..1

+rationale 0..1

+description 0..1

> +remark 0..1

0..1

-

+text 1

 

 

 

 

«atpMixed» DocumentationBlock

Identifiable Paginateable

- - 

 

«atpVariation»

«atpVariation»

+trace 0..1

+structuredReq 0..1

-- 

-

- - 

-

Identifiable Paginateable

Identifiable Paginateable

<span id="page-38-0"></span>Even if the model seems to be a bit awkward, it ensures backwards compatibility of the schema. This approach allows to have subclasses of Traceable which are either Identifiable or only Referrable

TraceableText

Referrable

StructuredReq + appliesTo: standardNameEnum [0..\*]

TraceableTable

**Figure 4.1: Requirements and Tracing model in an Abstract Platform**

while still maintaining the consistent sequence of shortName, longName, category.

5

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

+ date: DateTime + importance: String + issuedBy: String + type: String

«enumeration» standardNameEnum

 AP CP FO TA TC

Traceable

+trace 0..\*

MultilanguageReferrable

+testedItem 0..\*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Base ARObject*, *[MultilanguageReferrable](#page-49-0)*, *[Referrable](#page-50-0)*

*Attribute Type Mult. Kind Note*

*Note* This meta class is intended to add the category to the subclasses of Traceable.

*Class TraceReferrable* (abstract)

*Subclasses*

39 of 62

AUTOSAR AP R19-11

 

 

requirements / constraints. This supports for example the

ProjectObjectives <- MainRequirements <- Features <-

4

<span id="page-39-0"></span>**Table 4.2: TraceReferrable**

Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

trace [Traceable](#page-39-0) \* ref This assocation represents the ability to trace to upstream

**Table 4.3: Traceable**

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

bottom up tracing

RequirementSpecs <- BSW/AI **Tags:**xml.sequenceOffset=20

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

*Class TraceReferrable* (abstract)

*Class Traceable* (abstract)

40 of 62

– – – – –

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Subclasses* [StructuredReq,](#page-35-4) *TimingConstraint*, TraceableTable, TraceableText

reference target for all Traceables.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[MultilanguageReferrable](#page-49-0)*, *[Referrable](#page-50-0)*

value within the enclosing AdaptivePlatformApplication

Error represented by the enclosing ApApplicationErrorSet

1 ref This reference represents the error domain of the Ap

<span id="page-40-0"></span>**A Mentioned Class Tables**

<span id="page-40-1"></span>AUTOSAR adaptive platform

*Attribute Type Mult. Kind Note*

*Class* **ApApplicationError**

**Tags:**

errorDomain ApApplicationError Domain

*Class* **ApApplicationErrorSet**

Errors. **Tags:**

*Class* **ApplicationArrayDataType**

apApplication Error

41 of 62

atp.Status=draft

atp.Status=draft

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class represents the ability to formally specify the semantics of an application error on the

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *Packageable*

errorCode Integer <sup>1</sup> attr This attribute has the ability to specify the error code

<span id="page-40-2"></span>**Table A.1: ApApplicationError**

*Note* This meta-class acts as a reference target that represents an entire collection of APApplicationErrors.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *Packageable*

<span id="page-40-3"></span>**Table A.2: ApApplicationErrorSet**

5

— AUTOSAR CONFIDENTIAL —

*Note* An application data type which is an array, each element is of the same application data type.

Error.

This takes the burden from ClientServerOperations that reference a larger number of ApApplication

[ApApplicationError](#page-40-1) \* ref Thi reference represents the collection of ApApplication

**Tags:**atp.Status=draft

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

ApplicationError. **Tags:**atp.Status=draft

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ApplicationErrors

*Element*, *[Referrable](#page-50-0)*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ApplicationErrorSets

*Element*, *[Referrable](#page-50-0)*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=ApplicationDataTypes

*Attribute Type Mult. Kind Note*

4

*Blueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-31-0)*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[Multilanguage](#page-49-0)*

variable size array.

an interpolation routine.

0..1 attr The way how the size of the array is handled.

size shall be interpreted.

**Stereotypes:** atpVariation

symbolic name.

contain.

*[AutosarDataType](#page-31-0)*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*,

0..1 attr This attribute controls how the information about the array

0..1 ref This reference can be taken to assign a CompuMethod of

**Tags:**vh.latestBindingTime=preCompileTime

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

category TEXTTABLE to the array. The texttable entries associate a textual value to an index number such that the element with that index number is represented by a

1 aggr This association implements the concept of an array

element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *[ApplicationDataType](#page-31-1)*, *AtpBlueprint*, *Atp*

SizeProfile String 0..1 attr Specifies the profile which the array will follow if it is a

<span id="page-41-1"></span>**Table A.3: ApplicationArrayDataType**

*Base ARObject*, *ApplicationCompositeElementDataPrototype*, *AtpFeature*, *AtpPrototype*, *DataPrototype*,

Elements PositiveInteger 0..1 attr The maximum number of elements that the array can

<span id="page-41-0"></span>**Table A.4: ApplicationArrayElement**

*Base ARElement*, *ARObject*, *[ApplicationDataType](#page-31-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

**Table A.5: ApplicationPrimitiveDataType**

— AUTOSAR CONFIDENTIAL —

*[Referrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of the elements of an application array data type.

*[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *[Referrable](#page-50-0)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=ApplicationDataTypes

*Note* A primitive data type defines a set of allowed values.

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Class* **ApplicationArrayDataType**

[Element](#page-41-1)

*Class* **ApplicationArrayElement**

Handling ArraySizeHandling Enum

Semantics ArraySizeSemantics Enum

indexDataType [ApplicationPrimitive](#page-41-0) [DataType](#page-41-0)

*Class* **ApplicationPrimitiveDataType**

*[Referrable](#page-50-0)*

<span id="page-41-2"></span>element [ApplicationArray](#page-41-1)

dynamicArray

arraySize

arraySize

<span id="page-41-3"></span>maxNumberOf

42 of 62

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a ApplicationrecordData

enclosing ApplicationRecordElement as optional. This means the that, at runtime, the ApplicationRecord Element may or may not have a valid value and shall

The underlying runtime software provides means to set the ApplicationRecordElement as not valid at the sending end of a communication and determine its validity at the

ApplicationValueSpecification can be applied (e.g. as an initial value), thus imposing constraints on the structure and semantics of the contained values, see [constr\_1006]

**Tags:**vh.latestBindingTime=preCompileTime

*Class* **ApplicationRecordDataType**

<span id="page-42-3"></span>element (ordered)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=ApplicationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of one particular element of an application record data type.

*[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *[Referrable](#page-50-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

particular compound primitives).

SW-INSTANCE in ASAM CDF 2.0.

*Attribute Type Mult. Kind Note*

*[Referrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*

*Attribute Type Mult. Kind Note*

[ApplicationRecord](#page-42-1)

[Element](#page-42-1)

*Class* **ApplicationRecordElement**

*Class* **ApplicationValueSpecification**

*Base ARObject*, *ValueSpecification*

43 of 62

*Note* An application data type which can be decomposed into prototypes of other application data types.

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *[ApplicationDataType](#page-31-1)*, *AtpBlueprint*, *Atp*

*Blueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-31-0)*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[Multilanguage](#page-49-0)*

Type.

<span id="page-42-1"></span>**Table A.6: ApplicationRecordDataType**

*Base ARObject*, *ApplicationCompositeElementDataPrototype*, *AtpFeature*, *AtpPrototype*, *DataPrototype*,

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

<span id="page-42-2"></span>**Table A.7: ApplicationRecordElement**

*Note* This meta-class represents values for DataPrototypes typed by ApplicationDataTypes (this includes in

category Identifier <sup>1</sup> attr Specifies to which category of ApplicationDataType this

5

— AUTOSAR CONFIDENTIAL —

For further details refer to ASAM CDF 2.0. This meta-class corresponds to some extent with

<span id="page-42-0"></span>1..\* aggr Specifies an element of a record.

**Stereotypes:** atpVariation

therefore be ignored.

receiving end.

and [constr\_2051].

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

The first swAxisCont describes the x-axis, the second sw AxisCont describes the y-axis, the third swAxisCont describes the z-axis. In addition to this, the axis can be

ComponentType can be located in a different physical file.

atp.Splitkey=internalBehavior, variationPoint.shortLabel

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

4

(ordered) SwAxisCont \* aggr This represents the axis values of a Compound Primitive

swValueCont SwValueCont 0..1 aggr This represents the values of a Compound Primitive Data

<span id="page-43-0"></span>**Table A.8: ApplicationValueSpecification**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior SwcInternalBehavior 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Note* Set of Client Identifiers that are used for inter-ECU client-server communication in the System.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *Packageable*

5

— AUTOSAR CONFIDENTIAL —

**Tags:**atp.recommendedPackage=ClientIdDefinitionSets

**Table A.9: AtomicSwComponentType**

*Subclasses* ApplicationSwComponentType, ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

*[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*, *[SwComponentType](#page-52-0)*

Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

ComponentType.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=shortName

Type.

Data Type (curve or map).

denoted in swAxisIndex.

*Class* **ApplicationValueSpecification**

*Class AtomicSwComponentType* (abstract)

*Class* **ClientIdDefinitionSet**

44 of 62

*Package* M2::AUTOSARTemplates::SystemTemplate

*Element*, *[Referrable](#page-50-0)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

distributed across multiple ECUs.

Type, ServiceSwComponentType *Attribute Type Mult. Kind Note*

swAxisCont

RTE in a inter-ECU client-server communication.

atp.Splitkey=shortName, variationPoint.shortLabel

<span id="page-44-0"></span>**Tags:**vh.latestBindingTime=blueprintDerivationTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

1..\* aggr ConstantSpecificationMappings owned by the Constant

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

SpecificationMappingSet.

4

<span id="page-44-1"></span>**Table A.10: ClientIdDefinitionSet**

*Note* A client/server interface declares a number of operations that can be invoked on a server by a client.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[PortInterface](#page-22-1)*, *[Referrable](#page-50-0)*

operation [ClientServerOperation](#page-26-0) 1..\* aggr ClientServerOperation(s) of this ClientServerInterface.

possibleError ApplicationError \* aggr Application errors that are defined as part of this interface. **Table A.11: ClientServerInterface**

*Note* This meta-class represents the ability to map two ConstantSpecifications to each others. One Constant

<span id="page-44-2"></span>**Table A.12: ConstantSpecificationMappingSet**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[Multilanguage](#page-49-0)*

5

— AUTOSAR CONFIDENTIAL —

**Tags:**atp.recommendedPackage=ConstantSpecificationMappingSets

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *Packageable*

Specification is supposed to be described in the application domain and the other should be described in

**Tags:**

Definition ClientIdDefinition \* aggr Definition of a Client Identifier that will be used by the

*Class* **ClientIdDefinitionSet**

*Class* **ClientServerInterface**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

the implementation domain.

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to specify constraints on data. **Tags:**atp.recommendedPackage=DataConstrs

*[Referrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*

*Element*, *[Referrable](#page-50-0)*

mapping ConstantSpecification Mapping

*Class* **DataConstr**

45 of 62

*Class* **ConstantSpecificationMappingSet**

clientId

of its functions is in the area of constraint violation, where it can be used from a certain level, to produce error

The lower the level, the more stringent the check.

domain (as opposed to the physical domain).

domain (as opposed to the internal domain).

DataType and its AbstractImplementationDataType.

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

DeclarationGroup and its AbstractImplementationData

Used to distinguish hard or soft limits. **Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=30

4

<span id="page-45-4"></span>**Table A.13: DataConstr**

constrLevel Integer 0..1 attr This attribute describes the category of a constraint. One

<span id="page-45-3"></span>internalConstrs InternalConstrs 0..1 aggr Describes the limitations applicable on the internal

<span id="page-45-2"></span>physConstrs PhysConstrs 0..1 aggr Describes the limitations applicable on the physical

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=DataTypeMappingSets

*[Referrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*

*Attribute Type Mult. Kind Note*

<span id="page-45-0"></span>**Table A.14: DataConstrRule**

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[Multilanguage](#page-49-0)*

dataTypeMap DataTypeMap \* aggr This is one particular association between an Application

**Table A.15: DataTypeMappingSet**

— AUTOSAR CONFIDENTIAL —

TypeMap ModeRequestTypeMap \* aggr This is one particular association between an Mode

In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

Type.

messages.

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

<span id="page-45-1"></span>dataConstrRule [DataConstrRule](#page-45-4) \* aggr This is one particular rule within the data constraints.

*Class* **DataConstr**

*Class* **DataConstrRule**

*Class* **DataTypeMappingSet**

modeRequest

46 of 62

*Base ARObject*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to express one specific data constraint rule.

*Class FibexElement* (abstract)

*Class Identifiable* (abstract)

47 of 62

IdentifierSet, *TpConfig*

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *[MultilanguageReferrable](#page-49-0)*, *[Referrable](#page-50-0)*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore *Note* ASAM FIBEX elements specifying Communication and Topology.

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*

<span id="page-46-0"></span>**Table A.16: FibexElement**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

*Subclasses* ARPackage, *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSignalBasedToISignalTriggeringMapping*, *AdaptiveModuleInstantiation*, AdaptiveSwcInternal Behavior, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping,

AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, Autosar OperationArgumentInstance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModule Dependency, *BuildActionEntity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, CheckpointTransition, ClassContentConditional, ClientIdDefinition, [ClientServerOperation,](#page-26-0) Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *Communication Connector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, Coupling Port, *CouplingPortStructuralElement*, CryptoKeySlot, *CryptoServiceMapping*, DataPrototypeGroup, Data Transformation, DdsRpcServiceDeployment, DependencyOnArtifact, DeterministicClientResourceNeeds, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, Diagnostic FunctionInhibitSource, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutineSubfunction*, Dlt Argument, DltLogChannel, DltMessage, DoIpInterface, DoIpLogicAddress, E2EProfileConfiguration, EC UMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinition Element*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, End2EndEventProtectionProps, EndToEndProtection, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForget Mapping, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPin Group, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InterfaceMapping, InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, Keyword, Life CycleState, LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, McDataInstance, Memory Section, MethodMapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, Network Endpoint, *NmCluster*, *NmNode*, NvBlockDescriptor, *PackageableElement*, ParameterAccess, PduTo FrameMapping, PduTriggering, PerInstanceMemory, PersistencyFileProxy, PersistencyKeyValuePair, *PhmActionItem*, PhmActionList, PhmLogicalExpression, PhmRule, *PhmSupervision*, *PhysicalChannel*, [PortGroup,](#page-22-0) *PortInterfaceMapping*, PossibleErrorReaction, ProcessDesignToMachineDesignMapping, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, RawDataStream MethodDeployment, ResourceConsumption, ResourceGroup, *RestAbstractEndpoint*, RestElementDef, RestResourceDef, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, [RootSw](#page-16-1) [CompositionPrototype,](#page-16-1) RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec 5

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

ISignalGroup, ISignalIPduGroup, MachineDesign, NmConfig, *Pdu*, PdurIPduGroup, Secure CommunicationPropsSet, ServiceInstanceCollectionSet, SoAdRoutingGroup, SocketConnectionIpdu

<span id="page-46-1"></span>CouplingElement, DltMessageCollectionSet, EcuInstance, *Frame*, Gateway, GlobalTimeDomain, ISignal,

*Subclasses BusMirrorChannelMapping*, *CommunicationCluster*, ConsumedProvidedServiceInstanceGroup,

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-47-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

5

— AUTOSAR CONFIDENTIAL —

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**xml.sequenceOffset=-40

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

are mere design notes. **Tags:**xml.sequenceOffset=-25

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is 5

question is built or is used. Therefore it is a

4 OcJobMapping, SecOcJobRequirement, *SecureComProps*, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, *ServerCallPoint*, *Service EventDeployment*, *ServiceFieldDeployment*, ServiceInstanceToSignalMapping, *ServiceInterfaceElement Mapping*, ServiceInterfaceElementSecureComConfig, ServiceInterfaceMapping, *ServiceMethod Deployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTp Channel, *SpecElementReference*, *StackUsage*, StartupConfig, StaticSocketConnection, [StructuredReq,](#page-35-4) SupervisionCheckpoint, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcTo ApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, [SystemMapping,](#page-57-1) SystemMemory Usage, TcpOptionFilterList, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsJobMapping, Topic1, Tp Address, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationPropsTo ServiceInterfaceElementMapping, TransformationTechnology, Trigger, UcmDescription, UcmStep, VariableAccess, VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

48 of 62

*Attribute Type Mult. Kind Note*

4

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

data type is a variable size array.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

AUTOSAR toolchain is supposed to trigger data type

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=shortName

4

<span id="page-48-0"></span>**Table A.17: Identifiable**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

SizeProfile String 0..1 attr Specifies the profile which the array will follow in case this

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.18: ImplementationDataType**

— AUTOSAR CONFIDENTIAL —

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*AtpType*, *[AutosarDataType](#page-31-0)*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *Packageable*

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

DataType.

definitions.

type.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

*Class Identifiable* (abstract)

*Class* **ImplementationDataType**

C-code.

(ordered) ImplementationData

TypeElement

dynamicArray

isStructWith Optional Element

subElement

49 of 62

*Element*, *[Referrable](#page-50-0)*

*Attribute Type Mult. Kind Note*

*Class MultilanguageReferrable* (abstract)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Class* **ParameterSwComponentType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:**atp.recommendedPackage=SwComponentTypes

volatile block components and atomic software components.

*Base ARObject*, *[Referrable](#page-50-0)*

<span id="page-49-5"></span>longName MultilanguageLong Name

*Class* **NvDataInterface**

*Class* **PRPortPrototype**

<span id="page-49-4"></span>provided Required Interface

50 of 62

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders). They

<span id="page-49-2"></span>**Table A.19: MultilanguageReferrable**

*Note* A non volatile data interface declares a number of VariableDataPrototypes to be exchanged between non

*DataInterface*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[PortInterface](#page-22-1)*, *[Referrable](#page-50-0)*

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

nvData [VariableDataPrototype](#page-26-1) 1..\* aggr The VariableDataPrototype of this nv data interface. **Table A.20: NvDataInterface**

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *Atp*

<span id="page-49-3"></span>*Feature*, *AtpPrototype*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *[PortPrototype](#page-21-0)*, *[Referrable](#page-50-0)*

<span id="page-49-1"></span>**Table A.21: PRPortPrototype**

*Note* The ParameterSwComponentType defines parameters and characteristic values accessible via provided Ports. The provided values are the same for all connected SwComponentPrototypes

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

— AUTOSAR CONFIDENTIAL —

*[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*, *[SwComponentType](#page-52-0)*

[PortInterface](#page-22-1) 1 tref This represents the PortInterface used to type the PRPort Prototype

**Stereotypes:** isOfType

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

*Subclasses* Caption, DefItem, DocumentationContext, *[Identifiable](#page-46-0)*, SdgCaption, *[TraceReferrable](#page-38-0)*, *[Traceable](#page-39-0)*

<span id="page-49-0"></span>also may have a longName. But they are not considered to contribute substantially to the overall structure of an AUTOSAR description. In particular it does not contain other Referrables.

0..1 aggr This specifies the long name of the object. Long name is

targeted to human readers and acts like a headline.

\* ref Reference to the ConstanSpecificationMapping to be

particular ParameterSwComponentType

**Tags:**atp.Splitkey=dataTypeMapping

\* aggr The purpose of this is that within the context of a given

**Tags:**vh.latestBindingTime=preCompileTime

required at design time for the enclosing Persistency

of the respective PersistencyInterface as a whole.

0..1 attr This attribute represents a requirement towards the

0..1 attr This attribute can be used to specify the update strategy

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

redundancy of storage.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=constantMapping

**Stereotypes:** atpSplitable

instantiations can be modified.

existence of PortPrototypes **Stereotypes:** atpVariation

[DataTypeMappingSet](#page-45-0) \* ref Reference to the DataTypeMapping to be applied for the

applied for the particular ParameterSwComponentType

SwComponentType some data def properties of individual

The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional

4

<span id="page-50-1"></span>**Table A.22: ParameterSwComponentType**

*Note* This meta-class provides the abstract ability to define a PortInterface for the support of persistency use

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[PortInterface](#page-22-1)*, *[Referrable](#page-50-0)*

SustainedSize PositiveInteger 0..1 attr The value of this attribute represents the minimum size

<span id="page-50-0"></span>**Table A.23: PersistencyInterface**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

Interface.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Subclasses* PersistencyFileProxyInterface, PersistencyKeyValueDatabaseInterface

*Class* **ParameterSwComponentType**

DataDefProps InstantiationDataDef Props

*Class PersistencyInterface* (abstract)

**Tags:**atp.Status=draft

LevelUpdateStrategy

*Attribute Type Mult. Kind Note*

cases.

redundancy PersistencyRedundancy Enum

updateStrategy PersistencyCollection

*Class Referrable* (abstract)

*Base ARObject*

Enum

[ConstantSpecification](#page-44-0) [MappingSet](#page-44-0)

constant Mapping

dataType Mapping

instantiation

minimum

51 of 62

needs to be unique within its context and is intended for humans but even more for technical reference.

associated with dataElements of the enclosing Sender

4

Bundle, SomeipRequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-51-2"></span>shortName Identifier <sup>1</sup> attr This specifies an identifying shortName for the object. It

<span id="page-51-1"></span>**Table A.24: Referrable**

Fragment ShortNameFragment \* aggr This specifies how the Referrable.shortName is

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-26-1) 1..\* aggr The data elements of this SenderReceiverInterface.

Set MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[PortInterface](#page-22-1)*, *[Referrable](#page-50-0)*

5

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

<span id="page-51-0"></span>**Table A.25: SenderReceiverInterface**

Policy InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ServiceInterfaces

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, DiagnosticDebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, Event Handler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *[MultilanguageReferrable](#page-49-0)*, *NetworkConfiguration*, NmNetworkHandle, PduActivation RoutingGroup, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnection

**Tags:**

*DataInterface*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[PortInterface](#page-22-1)*, *[Referrable](#page-50-0)*

ReceiverInterface

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

composed of several shortNameFragments.

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

*Class Referrable* (abstract)

*Class* **SenderReceiverInterface**

shortName

invalidation

52 of 62

metaDataItem

*Class* **ServiceInterface**

**Tags:**

atp.Status=draft

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

methods, events and fields.

*Attribute Type Mult. Kind Note*

4

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

atp.Status=draft xml.sequenceOffset=10

atp.Status=draft

atp.Status=draft xml.sequenceOffset=20

xml.sequenceOffset=50

**Stereotypes:** isOfType

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

xml.sequenceOffset=30

xml.sequenceOffset=40

context of a ServiceInterface. **Stereotypes:** atpVariation

context of a ServiceInterface. **Stereotypes:** atpVariation

context of a ServiceInterface. **Stereotypes:** atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

event [VariableDataPrototype](#page-26-1) \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

method [ClientServerOperation](#page-26-0) \* aggr This represents the collection of methods defined in the

<span id="page-52-1"></span>**Table A.26: ServiceInterface**

<span id="page-52-0"></span>**Table A.27: SwComponentPrototype**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[Referrable](#page-50-0)*

5

— AUTOSAR CONFIDENTIAL —

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *[Referrable](#page-50-0)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

<span id="page-52-2"></span>type [SwComponentType](#page-52-0) 1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

*Class* **ServiceInterface**

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

53 of 62

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=shortName, variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

atp.Splitkey=swComponentDocumentation, variation

4

*Subclasses* AdaptiveApplicationSwComponentType, *[AtomicSwComponentType](#page-43-0)*, [CompositionSwComponentType,](#page-17-0)

port [PortPrototype](#page-21-0) \* aggr The PortPrototypes through which this SwComponent

portGroup [PortGroup](#page-22-0) \* aggr A port group being part of this component.

Type can communicate.

**Stereotypes:** atpVariation

PortPrototypes.

**Tags:**

**Tags:**

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

5

— AUTOSAR CONFIDENTIAL —

**Table A.28: SwComponentType**

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

• Code generation policy provided by swRecordLayout

**Tags:**vh.latestBindingTime=codeGenerationTime

Point.shortLabel

<span id="page-53-0"></span>xml.sequenceOffset=-10

*Class SwComponentType* (abstract)

swComponent

Documentation SwComponent

Documentation

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

TypeQualifier

invalidValue

*Attribute Type Mult. Kind Note*

*Base ARObject*

54 of 62

SwDataDefProps covers various aspects:

[ParameterSwComponentType](#page-49-1) *Attribute Type Mult. Kind Note*

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

**Tags:**xml.sequenceOffset=235

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=180

**Tags:**xml.sequenceOffset=190

**Tags:**xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

a base type directly

**Tags:**xml.sequenceOffset=215

**Tags:**xml.sequenceOffset=255

refer to a base type directly

when using up/down keys while calibrating.

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

added to or subtracted from the value of a DataPrototype

...) related to the current data object.

4

TypeQualifier NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

<span id="page-54-0"></span>annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

<span id="page-54-1"></span>compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

<span id="page-54-3"></span>displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

<span id="page-54-4"></span>invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

5

— AUTOSAR CONFIDENTIAL —

element.

<span id="page-54-2"></span>dataConstr [DataConstr](#page-44-2) 0..1 ref Data constraint for this data object.

**Tags:**

*Class* <<atpVariation>> **SwDataDefProps**

additionalNative

display

55 of 62

implementation

Presentation DisplayPresentation Enum

DataType AbstractImplementation DataType

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memory AllocationKeywordPolicy of the referenced SwAddr

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

5

4

section itself.

Method.

variable.

data object.

parameters.

MCD system).

objects. **Tags:**

process.

**Tags:**

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=33

**Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=200

xml.sequenceOffset=220 xml.typeElement=false

**Tags:**xml.sequenceOffset=230

implicitly in the conversion formula).

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

xml.sequenceOffset=170 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended alignment of the

Representation SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit

Set SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

Variable SwVariableRefProxy \* aggr Variables used for comparison in an MCD process.

Dependency SwDataDependency 0..1 aggr Describes how the value of the data object has to be

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

<span id="page-55-1"></span>Resolution Numerical 0..1 attr The purpose of this element is to describe the requested

5

— AUTOSAR CONFIDENTIAL —

<span id="page-55-0"></span>swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

*Class* <<atpVariation>> **SwDataDefProps**

swBit

swCalibration

swCalprmAxis

swComparison

swData

swIntended

56 of 62

Access SwCalibrationAccess Enum

4 In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

swIntendedResolution.

according to the property "unit". **Tags:**xml.sequenceOffset=240

**Tags:**xml.sequenceOffset=250

have a swDataDependency . **Tags:**xml.sequenceOffset=260

**Tags:**xml.sequenceOffset=280

**Tags:**xml.sequenceOffset=290

**Tags:**xml.sequenceOffset=300

**Tags:**xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:**vh.latestBindingTime=preCompileTime

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

another data object.

the MCD system.

refresh timing.

**Tags:**

on.

5

— AUTOSAR CONFIDENTIAL —

Numerical \* attr This attribute is used to specify the dimensions of a value

4

Method Identifier 0..1 attr This is a keyword identifying the mathematical method to

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

Props SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

Timing MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

<span id="page-56-0"></span>swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Size Numerical 0..1 attr This represents the size of a Value Block

Layout SwRecordLayout 0..1 ref Record layout for this data object.

invoked.

*Class* <<atpVariation>> **SwDataDefProps**

swInterpolation

swPointerTarget

swRecord

swRefresh

swValueBlock

swValueBlock SizeMult (ordered)

57 of 62

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:**xml.sequenceOffset=355

**Tags:**xml.sequenceOffset=350

4

<span id="page-57-3"></span>unit Unit 0..1 ref Physical unit associated with the semantics of this data

<span id="page-57-1"></span>**Table A.29: SwDataDefProps**

*Note* The system mapping aggregates all mapping aspects that are relevant in the System Description.

pncMapping PncMapping \* aggr Mappings between Virtual Function Clusters and Partial

<span id="page-57-2"></span>**Table A.30: SystemMapping**

*Note* This meta-class provides the abstract ability to define a PortInterface for the interaction with Time

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *PackageableElement*, *[PortInterface](#page-22-1)*, *[Referrable](#page-50-0) Subclasses* TimeSynchronizationMasterInterface, TimeSynchronizationPureLocalInterface, TimeSynchronization

**Table A.31: TimeSynchronizationInterface**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

<span id="page-57-0"></span>**B History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

Network Clusters.

**Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=systemDesignTime

*Class* <<atpVariation>> **SwDataDefProps**

[ApplicationPrimitive](#page-41-0)

*Package* M2::AUTOSARTemplates::SystemTemplate

*Class TimeSynchronizationInterface* (abstract)

Synchronization. **Tags:**atp.Status=draft

SlaveInterface

58 of 62

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *[Identifiable](#page-46-0)*, *[MultilanguageReferrable](#page-49-0)*, *[Referrable](#page-50-0)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Attribute Type Mult. Kind Note*

[DataType](#page-41-0)

*Class* **SystemMapping**

valueAxisData Type

<span id="page-58-0"></span>**B.1 Constraint and Specification Item History of this document**

**according to AUTOSAR Release 19-11**

[\[TPS\\_APSD\\_01000\]](#page-13-2) Principle of an abstract platform system description

[\[TPS\\_APSD\\_01001\]](#page-13-3) Modeling of vehicle communications in an abstract platform

[\[TPS\\_APSD\\_01005\]](#page-16-2) Identification of component types in an abstract platform [\[TPS\\_APSD\\_01006\]](#page-16-3) Recursive component definition in an abstract platform

[\[TPS\\_APSD\\_01007\]](#page-19-1) Prototyping of ports in an abstract platform

[\[TPS\\_APSD\\_01009\]](#page-20-1) Grouping of ports in an abstract platform

[\[TPS\\_APSD\\_01008\]](#page-20-0) Generic typing of interfaces in an abstract platform

[\[TPS\\_APSD\\_01012\]](#page-28-2) Modeling of connectors in an abstract platform

[\[TPS\\_APSD\\_01017\]](#page-32-10) The [category](#page-47-0) of a deferred type in an abstract platform

[\[TPS\\_APSD\\_01018\]](#page-34-0) Exclusion of type mapping in an abstract platform [\[TPS\\_APSD\\_01100\]](#page-35-3) Requirement annotation in an abstract platform [\[TPS\\_APSD\\_01101\]](#page-37-0) Requirements tracing in an abstract platform [\[TPS\\_APSD\\_01102\]](#page-37-1) Functional tracing in an abstract platform

[\[TPS\\_APSD\\_01014\]](#page-30-1) Allowed data types in an abstract platform

stract platform [\[TPS\\_APSD\\_01016\]](#page-32-9) Concrete definition of a deferred type

<span id="page-58-2"></span>**B.1.2 Changed Traceables in 19-11**

<span id="page-58-3"></span>**B.1.3 Deleted Traceables in 19-11**

[\[TPS\\_APSD\\_01002\]](#page-13-4) Agnosticism of deployment modeling artifacts in an abstract platform [\[TPS\\_APSD\\_01003\]](#page-14-1) Exclusion of abstract platform artifacts to an AUTOSAR concrete platform [\[TPS\\_APSD\\_01004\]](#page-14-2) System [category](#page-47-0) for a system description with Abstract Platform content

[\[TPS\\_APSD\\_01010\]](#page-24-1) Agnosticism of abstract platform interfaces to middleware deployments [\[TPS\\_APSD\\_01011\]](#page-24-2) Aggregation of interface elements in an abstract platform interface

[\[TPS\\_APSD\\_01013\]](#page-30-0) Abstraction of implementation details of data types in an abstract platform

**Table B.1: Added Traceables in 19-11**

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

Deferral of the [category](#page-47-0) of an [ApplicationDataType](#page-31-1) typing in an ab-

<span id="page-58-1"></span>**B.1.1 Added Traceables in 19-11**

**Number Heading**

[\[TPS\\_APSD\\_01015\]](#page-32-8)

none

none

59 of 62

Non-relevance of [FibexElement](#page-46-1) and [SystemMapping](#page-57-1) for a [System](#page-15-0) description

Non-relevance of the attributes [pncVectorLength](#page-15-2), [pncVectorOffset](#page-15-3) for a [Sys-](#page-15-0)

Restriction of the [category](#page-47-0) of a [CompositionSwComponentType](#page-17-0) which types a [RootSwCompositionPrototype](#page-16-1) in a [System](#page-15-0) description with Abstract Platform

Restriction of the [category](#page-47-0) of a [CompositionSwComponentType](#page-17-0) which references a [SwComponentPrototype](#page-52-1) in a [System](#page-15-0) description with Abstract Platform

Non-relevance of [ConstantSpecificationMappingSet](#page-44-0) and [DataTypeMap-](#page-45-0)

Restriction of the [category](#page-47-0) of a [PortInterface](#page-22-1) for a [System](#page-15-0) description with

Non-relevance of the attribute [fireAndForget](#page-26-3) for a [ClientServerOperation](#page-26-0)

Non-relevance of [ApApplicationError](#page-40-1) and [ApApplicationErrorSet](#page-40-2) for a

Exclusivity of [ApplicationDataType](#page-31-1).[category](#page-47-0) [DEFERRED](#page-32-5) to the *abstract plat-*

[SwDataDefProps](#page-53-0) applicable to [ApplicationDataType](#page-31-1)s exclusive to the *abstract*

[ClientServerOperation](#page-26-0) in the context of a [CompositeInterface](#page-25-0)

**Table B.2: Added Constraints in 19-11**

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

[pingSet](#page-45-0) for a [CompositionSwComponentType](#page-17-0) in an Abstract Platform

[\[constr\\_6805\]](#page-23-0) Non-relevance of [PRPortPrototype](#page-49-3) for a [System](#page-15-0) with Abstract Platform content

<span id="page-59-0"></span>**B.1.4 Added Constraints in 19-11**

content

content

*form*

*platform*

<span id="page-59-1"></span>**B.1.5 Changed Constraints in 19-11**

<span id="page-59-2"></span>**B.1.6 Deleted Constraints in 19-11**

with Abstract Platform content

Abstract Platform content

used in a [CompositeInterface](#page-25-0)

[\[constr\\_6810\]](#page-31-2) Applicable categories for data types in an abstract platform

[\[constr\\_6813\]](#page-18-3) Restriction of [SwComponentType](#page-52-0)s in an Abstract Platform

[tem](#page-15-0) description with Abstract Platform content

[\[constr\\_6807\]](#page-27-1) Exclusivity of an [CompositeInterface](#page-25-0) to an Abstract Platform

**Number Heading**

[\[constr\\_6800\]](#page-15-4)

[\[constr\\_6801\]](#page-15-5)

[\[constr\\_6802\]](#page-16-5)

[\[constr\\_6803\]](#page-18-0)

[\[constr\\_6804\]](#page-19-2)

[\[constr\\_6806\]](#page-23-1)

[\[constr\\_6808\]](#page-27-2)

[\[constr\\_6809\]](#page-27-3)

[\[constr\\_6811\]](#page-32-6)

[\[constr\\_6812\]](#page-33-3)

none

none

60 of 62

<span id="page-60-0"></span>**C Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[3\]](#page-4-2).

61 of 62

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in the table consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

and the applicable value of the tagged value atp.Splitkey.

<span id="page-61-0"></span>**D Variation Points in the Scope of this Document**

applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[3\]](#page-4-2).

in the scope of this document.

62 of 62

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the table consists of the identification of the model element itself and the

For more information about the concept of variation points and how model elements

[CompositeInterface](#page-25-0).[command](#page-25-1) blueprintDerivationTime [CompositeInterface](#page-25-0).[indication](#page-26-2) blueprintDerivationTime

**Table D.1: Usage of variation points**

— AUTOSAR CONFIDENTIAL —

Document ID 947: AUTOSAR\_TPS\_AbstractPlatformSpecification

**Variation Point Latest Binding Time**