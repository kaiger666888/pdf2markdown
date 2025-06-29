• Initial release of the document

<span id="page-0-0"></span>**Document Title** Adaptive Platform Machine

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1112

Configuration

**Document Change History**

1 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Conceptual Aspects](#page-7-0) 8

[3 Overview](#page-15-0) 16

[4 Details](#page-32-0) 33

[4.1 Definition Side](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [4.1.1 Parameter](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [4.1.1.1 Enumeration Parameter](#page-32-3) . . . . . . . . . . . . . . . . . 33 [4.1.1.2 Boolean Parameter](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [4.1.1.3 Integer Parameter](#page-34-1) . . . . . . . . . . . . . . . . . . . . 35 [4.1.1.4 Float Parameter](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [4.1.1.5 String Parameter](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [4.1.2 Reference](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [4.1.2.1 Reference to Container](#page-37-0) . . . . . . . . . . . . . . . . . 38 [4.1.2.2 Foreign Reference](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [4.1.2.3 Instance Reference](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43

[4.2 Value Side](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [4.2.1 Parameter](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [4.2.1.1 Numerical Parameter Value](#page-46-0) . . . . . . . . . . . . . . . 47

3 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

[3.1 Abstract Structure](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.2 Definition Side](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.2.1 Definition Elements](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.2.2 Grouping of Configuration Elements](#page-21-0) . . . . . . . . . . . . . . . 22 [3.2.3 Emulation of Inheritance](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [3.2.4 Parameter](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.2.5 Reference](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [3.3 Value Side](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.3.1 Grouping of Configuration Values](#page-29-0) . . . . . . . . . . . . . . . . 30 [3.3.2 Parameter](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.3.3 Reference](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[1.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[2.1 Design and Target Configuration Models](#page-7-1) . . . . . . . . . . . . . . . . . . 8 [2.1.1 Design Model](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.1.2 Target Configuration Models](#page-8-0) . . . . . . . . . . . . . . . . . . . 9 [2.2 Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.3 Benefits of using an M1 model-based configuration approach](#page-10-0) . . . . . . 11 [2.4 Modeling Strategies for deriving M1 Model Content](#page-11-0) . . . . . . . . . . . . 12 [2.4.1 Only Design exists](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.4.2 Fully derive Design Model to Configuration Model](#page-11-2) . . . . . . . 12 [2.4.3 Partially derive Design Model to Configuration Model](#page-12-0) . . . . . 13 [2.4.4 Only Configuration exists](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [2.5 Vendor Specific Functional Cluster Definition](#page-13-1) . . . . . . . . . . . . . . . . 14

**Contents**

[4.2.1.2 Textual Parameter Value](#page-46-1) . . . . . . . . . . . . . . . . . 47 [4.2.2 Reference](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[A Reference Material](#page-55-0) 56

[B Examples](#page-57-0) 58

[C History of Constraints and Specification Items](#page-58-0) 59

[D Mentioned Class Tables](#page-61-0) 62

4 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

[to AUTOSAR R24-11](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [C.1.1 Added Specification Items in R24-11](#page-58-2) . . . . . . . . . . . . . . . 59 [C.1.2 Changed Specification Items in R24-11](#page-59-0) . . . . . . . . . . . . . 60 [C.1.3 Deleted Specification Items in R24-11](#page-59-1) . . . . . . . . . . . . . . 60 [C.1.4 Added Constraints in R24-11](#page-60-0) . . . . . . . . . . . . . . . . . . . 61 [C.1.5 Changed Constraints in R24-11](#page-60-1) . . . . . . . . . . . . . . . . . 61 [C.1.6 Deleted Constraints in R24-11](#page-60-2) . . . . . . . . . . . . . . . . . . 61

[C.1 Constraint and Specification Item History of this Document according](#page-58-1)

[A.1 Terms and Abbreviations](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [A.2 Imposition Times of Constraints](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . 56

**References**

<span id="page-4-1"></span>[2] Meta Model

<span id="page-4-3"></span>[4] Glossary

<span id="page-4-0"></span>[1] Specification of ECU Configuration

AUTOSAR\_CP\_TPS\_ECUConfiguration

5 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

AUTOSAR\_FO\_MMOD\_MetaModel

<span id="page-4-2"></span>[3] Meta Model-generated XML Schema AUTOSAR\_FO\_MMOD\_XMLSchema

AUTOSAR\_FO\_TR\_Glossary

This document describes the structure of the configuration (M2-level) model applicable to the creation of *target-configuration* (as opposed to *design-level*) content on the

The M2 model described in this document provides the structural basis for the creation

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-66-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-66-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AU-TOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

6 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

extract shall be applied when the Ecu configuration for the Com stack is created.

be violated because an incomplete model will obviously show inconsistencies.

of target-configuration (M1) models for individual functional clusters.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

<span id="page-5-0"></span>**1 Introduction**

*AUTOSAR adaptive platform*.

AUTOSAR XML Schema.

against misconfiguration.

for implementers of AUTOSAR authoring tools.

tool.

<span id="page-5-1"></span>**1.1 Document Conventions**

Let [AUTOSAR](#page-61-1) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

7 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

**Class**: The name of the class as defined in the UML model.

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

the following meaning:

field.

ventions of the standard.

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

<span id="page-7-0"></span>**2 Conceptual Aspects**

blurry.

*form*.

with many meanings.

<span id="page-7-2"></span>**2.1.1 Design Model**

(usually related to the OEM scope).

layer and the functional clusters.

*form*) or Dm (on the *AUTOSAR adaptive Platform*)".

[target-configuration](#page-7-3) phase, or else the system will break.

<span id="page-7-1"></span>**2.1 Design and Target Configuration Models**

identified: design models and [target-configuration](#page-7-3) models.

If you look at AUTOSAR Models from a high vantage point, two kinds of models can be

The purpose of this section is to give a rough intuition about the distinction between the two model flavors. It does not cover edge cases and messy details. While on first glance, this distinction is relatively obvious, there are also model elements that combine aspects of design and configuration. When looking at the details, the boundary is often

Please note that in the past, the term "deployment" was often used to refer to some aspects of "[target-configuration](#page-7-3)". "Deployment", however, is heavily overloaded

<span id="page-7-3"></span>To avoid confusion, it was decided to introduce the term "target-configuration". It refers to configuration whose scope is local to a target, like ECU Configuration (EcuC) for an [EcuInstance](#page-62-0) on the *AUTOSAR classic Platform*, and Adaptive Platform Machine Configuration ([APMC](#page-55-3)) for a [Machine](#page-65-0) on the *AUTOSAR adaptive Plat-*

A rough criterion for identifying a model element as design-related, is whether or not the creation of the model element would typically be done in a System Designer role

Related to this point of view, is the question whether the model element contributes to

In other words, a design-related model describes the external behavior, as in "the DEXT describes the external behavior of the Dcm/Dem/Fim (on the *AUTOSAR classic Plat-*

Examples for this perspective would be: the baud-rate of a network, or the definition of a CAN Id, or an application interface that acts as a contract between the application

As a consequence, many design-related model elements can't be changed during the

Another distinguishing characteristic of a design-related model element is that it is used to exchange information between different roles. For example between System Designer and Integrator, or between Application Developer and System Designer.

8 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

making the overall system (beyond the scope of a single compute node) work.

<span id="page-8-0"></span>**2.1.2 Target Configuration Models**

the [target-configuration](#page-7-3).

*TOSAR classic Platform*.

specific one).

<span id="page-8-1"></span>**2.2 Overview**

*AUTOSAR classic Platform*.

below (also known as the M1 model).

during integration.

The [target-configuration](#page-7-3) model contains model elements whose scope is mostly local to a given compute node. Therefore, these elements are usually created

Some [target-configuration](#page-7-3)-level model elements maintain a dedicated relation to design-level model elements, such that the [target-configuration](#page-7-3) can only be considered complete, if the information from the design perspective is considered for

There are also [target-configuration](#page-7-3) elements that are directly derived from the content of a design-level model element. This strategy is heavily used on the *AU-*

It is not yet clarified whether it will also be relevant on the *AUTOSAR adaptive Platform*.

In contrast to the *AUTOSAR classic Platform* ECU Configuration model (EcuC), which often aims for a standalone model containing the complete information required to configure the BSW Stack, the [APMC](#page-55-3) assumes that parts of the design model will be available on the target (usually not in ARXML format, but converted into a machine

For example, if a Service Interface can be used directly to configure an Adaptive Ser-

The big picture of the [target-configuration](#page-7-3) configuration on the *AUTOSAR adaptive Platform* looks very similar to the configuration on the *AUTOSAR classic Platform*,

The difference is that the approach on the *AUTOSAR adaptive Platform* is simpler because it is not constrained by some of the boundary conditions that apply for the

For example, [APMC](#page-55-3) does not have to provide support for code generation (e.g. symbolic names), because this is currently not standardized on AP. In addition, the application

From high above, the configuration model differs from the design model such that the design model is build based on the AUTOSAR meta-model [\[2\]](#page-4-1) (also known as the M2 model), whereas the configuration model follows the specification of the configuration parameters that in turn is also based on the AUTOSAR meta-model, but one meta-level

As depicted by Figure [2.1,](#page-9-0) the difference between the M2 and the M1 model is that the M2 model is the source for the definition of (and serialization to) the XML schema [\[3\]](#page-4-2).

9 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

vice, then there is no need to create a copy of that information in [APMC](#page-55-3).

of variation (let alone post-build variation) is not yet clarified on AP.

On the other hand, an M1 model is serialized to an ARXML file.

as described by the TPS ECU Configuration [\[1\]](#page-4-0).

Meta-Model Complies to Model

M2 M1

Serialized to Serialized to

XML Schema Complies to XML File

<span id="page-9-0"></span>**Figure 2.1: Visualization of different meta-levels from the serialization perspective**

As also depicted in Figure [2.1,](#page-9-0) the M2 model has the job to describe the "grammar" in which the M1 model is formulated. An M1 model is expected to follow the structure

On the serialization level, this means that the serialization of an M1 as an ARXML file shall validate against the serialization of the M2 model in the form of the AUTOSAR

M1 M1

Parameters Complies to XML Values

<span id="page-9-1"></span>**Figure 2.2: Visualization of the difference between parameter definition and parameter**

It is also possible to establish a relation between two models such that the first one establishes the "grammar" for the second model. This relation is depicted in Figure [2.2.](#page-9-1) On the file level, this means that the "value side" file shall follow the structure

10 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

Serialized to Serialized to

Parameter

*Value Side* Complies to

defined by the corresponding M2 model.

defined by the "definition side" file.

Parameter *Definition Side*

XML

XML schema.

**value**

Parameter *Value Side*

To summarize, the "value side" and the "definition side" on the M1 level have to follow the **structure** defined by the M2 model. In addition, the "value side" has to follow the

Parameters XML Values

<span id="page-10-1"></span>**Figure 2.3: Visualization of the overall relation between meta-levels and "definition" vs.**

<span id="page-10-0"></span>**2.3 Benefits of using an M1 model-based configuration approach**

In comparison to an equivalent implementation of the configuration model for the *AU-TOSAR adaptive Platform* on the M2 level, the chosen approach comes with the fol-

• Much simpler model structure (easier to translate into vendor-specific [target-](#page-7-3)

• Ability to define specific multiplicities (other than being restricted to 0..1 and 0..\*)

• Ability to respond to changing requirements without having to wait for a schema

• Ability to respond to changing requirements without consideration of backwards

• Clear separation between the design-workflow and configuration-workflow

11 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

• Ability to define default values for specific configuration parameters

• Ability to define vendor-specific extensions as first-class citizen

• Ability to create the model using the function-cluster-specific terminology

Serialized to Serialized to

M1 M1

follows follows

Complies to

Meta-Model M2

**structure** of "definition side". This aspect is depicted in Figure [2.3.](#page-10-1)

Parameter *Definition Side*

XML

[-configuration](#page-7-3) representations)

compatibility on schema level

**"value"**

lowing benefits:

change

<span id="page-11-0"></span>**2.4 Modeling Strategies for deriving M1 Model Content**

model in order to provide the complete picture.

<span id="page-11-1"></span>**2.4.1 Only Design exists**

The configuration of the *AUTOSAR adaptive Platform* is not a stand-alone approach. Configuration models in many[1](#page-11-3) cases need to refer to model elements from the design

In principle, different modeling strategies for combining the information from design

In some rare cases, it is possible to take the configuration of a functional cluster entirely

Design

**Figure 2.4: Visualization of the modeling strategy in which only a design model exists**

This modeling strategy is, to some extent, similar to the one described in section [2.4.4,](#page-13-0) as its goal is to derive all relevant information from the design model into a respective

After this derivation process completes, all relevant design information has become part of the configuration model. This means that the design model is no longer needed

This modeling strategy is very similar to the approach taken on the *AUTOSAR classic Platform* for the derivation of the configuration of the Com stack. While the derivation of the Com stack works very well, it has also been criticized for the amount of information

In other words, the configuration model tends to become big and complex if this mod-

12 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

<span id="page-11-2"></span>**2.4.2 Fully derive Design Model to Configuration Model**

representation in the configuration model.

and technically might just as well be deleted.

duplication.

eling strategy is applied.

<span id="page-11-3"></span><sup>1</sup>but most likely not all cases

model elements with the information on configuration level could be conceived.

from the design model, i.e. no configuration model is required in the first place.

Design Configration

**Figure 2.5: Visualization of the modeling strategy in which the design model is fully**

If the full derivation of the design model to the configuration model, as described in section [2.4.2](#page-11-2) is considered to produce too complex models, a possible alternative could be to just derive the design model partially[2](#page-12-1) and establish references to the still existing

r

Design Configuration Flat Ref back to Design

**Figure 2.6: Visualization of the modeling strategy in which the configuration model is partially derived out of the design model and maintains flat references into the design**

Consequently, the part of the design model that would require the creation of flat refer-

The alternative to using flat references would be the usage of instanceRefs. Again, the

The core characteristics of this modeling strategy is the utilization of instanceRefs, which also means that this modeling strategy is targeting the part of the meta-model

13 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

ences does not make use of the AUTOSAR type-prototype pattern.

<span id="page-12-1"></span>In the extreme case: not at all, but this is a question of principle.

derivation of the configuration model from the design model is optional.

where the type-prototype pattern has been used to create the meta-model.

design model wherever these references can be modeled as flat references.

<span id="page-12-0"></span>**2.4.3 Partially derive Design Model to Configuration Model**

**derived to the configuration**

**model**

2

r

Design Configuration InstanceRef back to Design

**Figure 2.7: Visualization of the modeling strategy in which the configuration model is partially derived out of the design model and maintains instanceRefs into the design**

This modeling strategy is based on the idea that there is no relevant design model, and all the configuration is exclusively done on the M1 level. Such a case is certainly

Configuration

**Figure 2.8: Visualization of the modeling strategy in which only a configuration model**

The Functional Cluster Definition that is standardized by AUTOSAR is the base for the configuration of the Functional Cluster. Out of the Standardized Functional Cluster

Such a Vendor-Specific Functional Cluster Definition is allowed to define additional vendor-specific extensions (e.g. additional containers, parameters or references) with the same set of language elements as the Standardized Functional Cluster Definition.

This eases the development of tools and introduces the possibility to standardize

14 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

Definition the Vendor-Specific Functional Cluster Definition can be derived.

**model**

**exists**

<span id="page-13-0"></span>**2.4.4 Only Configuration exists**

special and does not represent a mainstream possibility.

<span id="page-13-1"></span>**2.5 Vendor Specific Functional Cluster Definition**

vendor-specific parameters at a later point in time in AUTOSAR.

r

<span id="page-14-2"></span>**[AP\_TPS\_APMC\_01038] [ApmcFunctionalClusterDef](#page-17-1) categories**

<span id="page-14-3"></span>**[constr\_9322] [ApmcFunctionalClusterDef](#page-17-1) category restriction**

<span id="page-14-1"></span><span id="page-14-0"></span>standardized and released by AUTOSAR

dThe [category](#page-64-0) attribute of [ApmcFunctionalClusterDef](#page-17-1) defines the kind of the

• STANDARDIZED\_CLUSTER\_DEFINITION - Functional Cluster Definition that is

• VENDOR\_SPECIFIC\_CLUSTER\_DEFINITION - Vendor Specific Cluster Definition that refines a [STANDARDIZED\\_CLUSTER\\_DEFINITION](#page-14-0) with vendor specific

dThe following values for the attribute [category](#page-64-0) of [ApmcFunctionalClusterDef](#page-17-1)

Please note that custom values for attribute [category](#page-64-0) attribute of [ApmcFunction-](#page-17-1)

15 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*Status:* DRAFT

Functional Cluster Definition:

extensions

*Status:* DRAFT *Imposition time:* IT\_CfgFc

are reserved by the AUTOSAR Standard:

[alClusterDef](#page-17-1) are currently not supported.

• [STANDARDIZED\\_CLUSTER\\_DEFINITION](#page-14-0)

• [VENDOR\\_SPECIFIC\\_CLUSTER\\_DEFINITION](#page-14-1)

c

c

This chapter provides a description of the configuration elements with a focus on the

As already hinted, the modeling approach for the [target-configuration](#page-7-3) is split

• The "definition side" is used to define the structure of the configuration for specific parts of the [target-configuration](#page-7-3), e.g. the configuration of a specific

• The "value side" is used to create values for specific configuration items according

<span id="page-15-2"></span>**[AP\_TPS\_APMC\_01000] Abstract relation between the "value side" and the "def-**

dThe relation between the "value side" and the "definition side" is that the "value side"

The concrete relation between a value and the corresponding definition is defined by a reference from the "value side" model element to the "definition side" model element.

This reference is established on an abstract level by the reference in the role [Apm](#page-16-0)[cAbstractValue](#page-16-0).[definition](#page-16-1) to [ApmcAbstractDefinition](#page-16-2). This reference is inherited to the respective corresponding sub-classes of [ApmcAbstractValue](#page-16-0) and

«atpAbstract»

**Figure 3.1: Abstract structure of the [target-configuration](#page-7-3) configuration**

Please note that there is no 1:1 relation between an [ApmcAbstractValue](#page-16-0) and an [ApmcAbstractDefinition](#page-16-2). It is possible to create a collection with an upper multiplicity greater than 1 within the [APMC](#page-55-3) model and therefore the same [ApmcAbstract-](#page-16-2)

16 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

+definition 0..1

[Definition](#page-16-2) may be referenced by more than one [ApmcAbstractValue](#page-16-0).

ApmcAbstractValue

<span id="page-15-0"></span>**3 Overview**

into two parts:

**inition side"**

*Status:* DRAFT

functional cluster.

<span id="page-15-1"></span>**3.1 Abstract Structure**

[ApmcAbstractDefinition](#page-16-2).c

overview and general modeling strategy.

to the structure defined in the "definition side".

needs to follow the structure defined by the "definition side".

Identifiable ApmcAbstractDefinition

"definition" side in the abstract structure of the machine

*Class ApmcAbstractDefinition* (abstract)

<span id="page-16-2"></span>configuration.

*Class ApmcAbstractValue* (abstract)

configuration.

*Base ARObject*

*Status:* DRAFT *Imposition time:* IT\_CfgFc

• Functional cluster

• Container

• Parameter

• Reference

shall exist.c

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

<span id="page-16-3"></span>**[constr\_10579] Existence of [definition](#page-16-1)**

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

*Base ARObject*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Subclasses [ApmcContainerDef](#page-22-0)*, *[ApmcContainerElementDef](#page-22-1)*, [ApmcFunctionalClusterDef](#page-17-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::AbstractStructure *Note* This abstract meta-class implements the "definition" side of the abstract structure for the machine

<span id="page-16-0"></span>**Table 3.1: ApmcAbstractDefinition**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::AbstractStructure

<span id="page-16-1"></span>definition [ApmcAbstractDefinition](#page-16-2) 0..1 ref This reference implements the relation of "value" side to

**Table 3.2: ApmcAbstractValue**

dIn the context of an [ApmcAbstractValue](#page-16-0), the reference in the role [definition](#page-16-1)

An overview of the modeling on the "definition side" is given in section [3.2.](#page-17-0) On the

17 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

same level of detail, the modeling on the "value side" is described in section [3.3.](#page-26-0)

As a rough categorization, the following configuration elements are provided:

configuration model. **Stereotypes:** atpAbstract **Tags:** atp.Status=candidate

*Note* This abstract meta-class implements the "value" side of the abstract structure for the machine

*Subclasses [ApmcContainerElementValue](#page-30-2)*, [ApmcContainerValue,](#page-29-1) [ApmcFunctionalClusterValue](#page-28-0)

<span id="page-17-0"></span>**3.2 Definition Side**

*Status:* DRAFT

*Status:* DRAFT

<span id="page-17-4"></span>**[AP\_TPS\_APMC\_01001] Root element on the "definition side"**

<span id="page-17-5"></span>**[AP\_TPS\_APMC\_01002] Semantics of [ApmcDefinitionCollection](#page-17-2)**

[get-configuration](#page-7-3) configuration on the "definition side".c

[Def](#page-17-1)s in the role [functionalCluster](#page-17-3).c

atp.Status=candidate

*Attribute Type Mult. Kind Note*

adaptive platform on the "definition" side.

atp.recommendedPackage=FunctionalClusterDefinitions

[ApmcFunctionalCluster](#page-17-1)

*Class* **ApmcDefinitionCollection**

<span id="page-17-2"></span>**Tags:**

*Aggregated by* ARPackage.element

[Def](#page-17-1)

*Class* **ApmcFunctionalClusterDef**

**Tags:**

*Aggregated by* ARPackage.element

atp.Status=candidate

*PackageElement*

*Attribute Type Mult. Kind Note*

<span id="page-17-3"></span>functional Cluster

dMeta-class [ApmcFunctionalClusterDef](#page-17-1) represents the root element of the [tar-](#page-7-3)

dMeta-class [ApmcDefinitionCollection](#page-17-2) acts (as the name already suggests) as a collector, such that model elements that need to refer to a number of different [Apmc-](#page-17-1)[FunctionalClusterDef](#page-17-1)s can instead simply create one reference to the [ApmcDef](#page-17-2)[initionCollection](#page-17-2) that in turn refers to the affected [ApmcFunctionalCluster-](#page-17-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-63-0)*, *Multilanguage Referrable*, *PackageableElement*, *[Referrable](#page-67-0)*, *UploadablePackageElement*

<span id="page-17-1"></span>**Table 3.3: ApmcDefinitionCollection**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This class represents the entry point into the configuration of a single functional cluster on the AUTOSAR

*Base ARElement*, *ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcDefinitionElement](#page-18-1)*, *AtpBlueprint*, *AtpBlueprintable*,

5

18 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*CollectableElement*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-67-0)*, *Uploadable*

\* ref This reference identifies the collection of functional

AmpcSoftwareClusterDefinition. **Tags:** atp.Status=candidate

clusters that are configured (partially) in the enclosing

*Note* This class represents the entry point of the target-configuration on the "definition" side.

atp.recommendedPackage=SoftwareClusterDefinitions

aggregated directly by the functional cluster configuration

4

<span id="page-18-6"></span>container [ApmcContainerDef](#page-22-0) \* aggr This aggregation represents the collection of containers

**Table 3.4: ApmcFunctionalClusterDef**

Meta-class [ApmcDefinitionElement](#page-18-1) is used to inherit some essential and commonly used attributes to the various classes on the "definition side" of the [target-](#page-7-3)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This abstract class contributes basic properties to the modeling of classes on the "definition" side of the

lowerMultiplicity PositiveInteger 0..1 attr This attribute specifies the lower multiplicity of the

upperMultiplicity PositiveInteger 0..1 attr This attribute specifies the upper multiplicity of the

**Table 3.5: ApmcDefinitionElement**

<span id="page-18-7"></span>**[AP\_TPS\_APMC\_01003] Specification of element multiplicity on the "definition**

dContrary to the situation on the M2 model, multiplicities can't be defined on an asso-

19 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

ciation, but on the associated element itself. For this purpose, the attributes

• [ApmcDefinitionElement](#page-18-1).[lowerMultiplicity](#page-18-2)

*Subclasses [ApmcContainerDef](#page-22-0)*, *[ApmcContainerElementDef](#page-22-1)*, [ApmcFunctionalClusterDef](#page-17-1)

definition.

**Tags:**

**Stereotypes:** atpSplitable

atp.Status=candidate

atp.Splitkey=container.shortName

0..1 attr This attribute gives a hint about how (in terms of the

**Tags:** atp.Status=candidate

respective model element. **Tags:** atp.Status=candidate

respective model element. **Tags:** atp.Status=candidate

multiplicity is set to "infinite". **Tags:** atp.Status=candidate

existence.

<span id="page-18-3"></span>Boolean 0..1 attr This attribute indicates (if set to true) that the upper

AUTOSAR workflow) the model element comes into

*Class* **ApmcFunctionalClusterDef**

<span id="page-18-0"></span>**3.2.1 Definition Elements**

*Class ApmcDefinitionElement* (abstract)

<span id="page-18-1"></span>target-configuration. **Tags:** atp.Status=candidate

[ApmcElementCreation](#page-20-0)

<span id="page-18-2"></span>[Enum](#page-20-0)

*Attribute Type Mult. Kind Note*

[-configuration](#page-7-3).

*Base ARObject*

<span id="page-18-5"></span>element Creation

<span id="page-18-4"></span>upperMultiplicity IsInfinite

**side"**

*Status:* DRAFT

• [ApmcDefinitionElement](#page-18-1).[upperMultiplicity](#page-18-3)

subject to restrictions in terms of strict modeling patterns[1](#page-19-0)

are provided.

of the model element.

*Status:* DRAFT *Imposition time:* IT\_CfgFc

1

<span id="page-19-0"></span>like on the M2 model

cause the latter expects a concrete value.c

[lowerMultiplicity](#page-18-2) in the same context.c

AtpBlueprint AtpBlueprintable UploadablePackageElement ApmcDefinitionCollection

ApmcAbstractDefinition AtpBlueprint AtpBlueprintable UploadablePackageElement ApmcFunctionalClusterDef

+functionalCluster 0..\*

«atpSplitable» +container 0..\*

• [ApmcDefinitionElement](#page-18-1).[upperMultiplicityIsInfinite](#page-18-4)

The purpose of attribute [upperMultiplicityIsInfinite](#page-18-4) is to indicate that the upper multiplicity is not defined by the model element itself, but depends on the usage

This intention cannot be communicated by the attribute [upperMultiplicity](#page-18-3) be-

Please note that the definition of multiplicities on the [target-configuration](#page-7-3) is no

supported, as long as the value of [lowerMultiplicity](#page-18-2) is smaller of equal to the

<span id="page-19-2"></span>**[constr\_10580] Restriction regarding the value of [ApmcDefinitionElement](#page-18-1)[.](#page-18-2)**

dIn the context of any given [ApmcDefinitionElement](#page-18-1), if attribute [upperMulti](#page-18-3)[plicity](#page-18-3) exists, then its value shall be greater or equal to the value of the attribute

> ApmcDefinitionElement + elementCreation: ApmcElementCreationEnum [0..1] + lowerMultiplicity: PositiveInteger [0..1] + upperMultiplicity: PositiveInteger [0..1] + upperMultiplicityIsInfinite: Boolean [0..1]

> > ApmcConfigurationElementDef

+ origin: String [0..1] + requiresIndex: Boolean [0..1]

«atpSplitable» +container 0..\*

**Figure 3.2: Overview of the [target-configuration](#page-7-3) definition**

20 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

value [ApmcDefinitionElement](#page-18-1).[upperMultiplicity](#page-18-3) if this attribute exists.

**[lowerMultiplicity](#page-18-2) vs. [ApmcDefinitionElement](#page-18-1).[lowerMultiplicity](#page-18-2)**

ApmcAbstractDefinition

ApmcContainerDef

ApmcChoiceContainerDef ApmcParamConfContainerDef

+choice 0..\*

<span id="page-19-1"></span>«atpSplitable»

AUTOSAR AP R24-11

. Any constellations are

«enumeration» ApmcElementCreationEnum literals derivedFromDesign createdByIntegrator

ApmcAbstractDefinition ApmcContainerElementDef

ApmcParameterDef ApmcReferenceDef

Identifiable

«atpSplitable» +element 0..\*

<span id="page-20-3"></span>**[AP\_TPS\_APMC\_01004] Semantics of attribute [ApmcDefinitionElement](#page-18-1).[ele-](#page-18-5)**

dAttribute [ApmcDefinitionElement](#page-18-1).[elementCreation](#page-18-5) can be used to indicate the intended creation of the respective model element on the "definition side". The

• the model element is foreseen to be derived from an equivalent model element in the design domain (in which case the value [ApmcElementCreationEnum](#page-20-0)[.](#page-20-1)

• the model element is intended to be created by an integrator (in which case the value [ApmcElementCreationEnum](#page-20-0).[createdByIntegrator](#page-20-2) applies).

This information may be helpful for designers of tool workflow such that the handling

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This enumeration defines different approaches for the creation of a model element in the context of

derivedFromDesign This literal indicates that the model element is derived from information available in the design step of

**Table 3.6: ApmcElementCreationEnum**

<span id="page-20-4"></span>**[AP\_TPS\_APMC\_01005] Semantics of attribute [ApmcConfigurationElement-](#page-21-1)**

dAttribute [ApmcConfigurationElementDef](#page-21-1).[origin](#page-21-2) shall be used to indicate

• a part of the AUTOSAR standard (in which case the value of the attribute shall be

• as a vendor-specific configuration element (in which case the value of the attribute shall be clearly marked as vendor-specific by using the vendor name in

21 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

of the parameters in the configuration workflow can be properly considered.c

createdByIntegrator This literal indicates that the model element is explicitly created by an integrator during the

<span id="page-20-2"></span>deployment phase of the AUTOSAR workflow.

whether the respective model element has been defined as either

attribute allows for specifying the intention that either

[derivedFromDesign](#page-20-1) applies) or

*Enumeration* **ApmcElementCreationEnum**

**Tags:**

**Tags:**

*Literal Description*

**[Def](#page-21-1).[origin](#page-21-2)**

*Status:* DRAFT

AUTOSAR\_APMC) or

the value of the attribute).

<span id="page-20-0"></span>the target-configuration. **Tags:** atp.Status=candidate

atp.EnumerationLiteralIndex=1 atp.Status=candidate

atp.EnumerationLiteralIndex=0 atp.Status=candidate

<span id="page-20-1"></span>the AUTOSAR workflow.

*Aggregated by [ApmcDefinitionElement](#page-18-1)*[.elementCreation](#page-18-5)

**[mentCreation](#page-18-5)** *Status:* DRAFT

<span id="page-21-1"></span>definition of the configuration element is standardized by AUTOSAR or whether it represents a vendor-specific

collection of the enclosing model element carry an index

value to allow for the identification of order. In other words, the order is not established on the syntactical level by the appearance in the ARXML files but on a semantic level by evaluating the value of the index

configuration element. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

attribute.

c

*Class ApmcConfigurationElementDef* (abstract)

**Tags:** atp.Status=candidate

*Subclasses [ApmcContainerDef](#page-22-0)*, *[ApmcContainerElementDef](#page-22-1) Attribute Type Mult. Kind Note*

"ordered" at the definition of the collection.

<span id="page-21-0"></span>**3.2.2 Grouping of Configuration Elements**

**[Def](#page-21-1).[requiresIndex](#page-21-3)**

*Status:* DRAFT

also Figure [3.2\)](#page-19-1):

*Base ARObject*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This abstract class provides some attributes that are relevant as a contribution to the definition of meta-classes in the context the "definition" side of the target-configuration.

<span id="page-21-2"></span>origin String 0..1 attr This attribute provides the information whether the

<span id="page-21-3"></span>requiresIndex Boolean 0..1 attr This attribute indicates whether the elements of a

**Table 3.7: ApmcConfigurationElementDef**

In some cases, it is necessary to create collections where the order of elements in the collection is significant. On the M2 level, this can be achieved by using the qualifier

This ability does not exist on the M1 level and therefore the ordering is supported by

<span id="page-21-4"></span>**[AP\_TPS\_APMC\_01013] Semantics of attribute [ApmcConfigurationElement-](#page-21-1)**

dAttribute [ApmcConfigurationElementDef](#page-21-1).[requiresIndex](#page-21-3) has been defined to allow for the creation of *ordered collections*. The position of an element of the collection

The container level within the configuration approach exists for several purposes (see

22 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

the explicit definition of an index value for the elements of a collection.

within the collection is defined by an index value on the "value side".c

• Provide a simple grouping mechanism for other model elements, see [ApmcCon](#page-22-1)[tainerElementDef](#page-22-1), resp. the aggregation in the role [ApmcParamConfCon-](#page-23-1)

• Provide a way to create nested structures of such a grouping, see [ApmcParam-](#page-23-1)

• Provide the ability to become a target for references that create relation between

• Emulate "inheritance" by means of choice-containers, see [ApmcChoiceCon-](#page-24-1)

<span id="page-22-2"></span>**[AP\_TPS\_APMC\_01006] Grouping of configuration items on the level of a con-**

• [ApmcParamConfContainerDef](#page-23-1).[element](#page-23-2) for the aggregation of "primitive"

• [ApmcParamConfContainerDef](#page-23-1).[container](#page-23-3) for the creation of nested levels

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This abstract meta-class represents a container on the "definition" side of the target-configuration.

<span id="page-22-1"></span>**Table 3.8: ApmcContainerDef**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide

5

23 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*Note* This abstract meta-class represents an element of a container on the "definition" side of the

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcDefinitionElement](#page-18-1)*,

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcDefinitionElement](#page-18-1)*,

dThe grouping of configuration items is implemented by means of the roles:

[tainerDef](#page-23-1).[element](#page-23-2).

[tainerDef](#page-24-1).

configuration items.

*Class ApmcContainerDef* (abstract)

<span id="page-22-0"></span>**Tags:** atp.Status=candidate

*[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

*[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Aggregated by* [ApmcFunctionalClusterDef](#page-17-1)[.container,](#page-18-6) [ApmcParamConfContainerDef](#page-23-1)[.container](#page-23-3)

*Subclasses* [ApmcChoiceContainerDef,](#page-24-1) [ApmcParamConfContainerDef](#page-23-1)

*Attribute Type Mult. Kind Note* – – – – –

*Class ApmcContainerElementDef* (abstract)

target-configuration. **Tags:** atp.Status=candidate

*Subclasses [ApmcParameterDef](#page-25-1)*, *[ApmcReferenceDef](#page-26-1)*

of containers.

**tainer**

c

*Status:* DRAFT

[ConfContainerDef](#page-23-1).[container](#page-23-3).

containers on different nesting levels, see section [4.1.](#page-32-1)

sub-containers of the enclosing container. By using this aggregation arbitrary nested structures of containers can

4

<span id="page-23-1"></span>**Table 3.9: ApmcContainerElementDef**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents the definition of container (on the "definition" side of the target-configuration)

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerDef](#page-22-0)*, *[ApmcDefinition](#page-18-1)*

*Aggregated by* [ApmcChoiceContainerDef.](#page-24-1)[choice,](#page-24-2) [ApmcFunctionalClusterDef](#page-17-1)[.container,](#page-18-6) [ApmcParamConfContainerDef](#page-23-1)[.](#page-23-3)

be created.

the container.

**Tags:**

**Tags:**

**Table 3.10: ApmcParamConfContainerDef**

dThe existence of an [ApmcChoiceContainerDef](#page-24-1) implements a structural alternative in the [target-configuration](#page-7-3). The behavior of the [ApmcChoiceContainerDef](#page-24-1)

24 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

atp.Splitkey=element.shortName

atp.Status=candidate

atp.Status=candidate

atp.Splitkey=container.shortName

\* aggr This aggregation represents the collection of elements in

<span id="page-23-3"></span>container [ApmcContainerDef](#page-22-0) \* aggr This aggregation represents the collection of

that carries the definition of parameters and references.

*[Element](#page-18-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

<span id="page-23-4"></span>**[AP\_TPS\_APMC\_01007] Semantics of a choice container**

has a similar effect as the creation of sub-classes on the M2 model.c

*Class ApmcContainerElementDef* (abstract) *Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

*Class* **ApmcParamConfContainerDef**

[container](#page-23-3)

<span id="page-23-2"></span>element [ApmcContainerElement](#page-22-1) [Def](#page-22-1)

<span id="page-23-0"></span>**3.2.3 Emulation of Inheritance**

*Status:* DRAFT

*Attribute Type Mult. Kind Note* – – – – –

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

X: ApmcParamConf ContainerDef

X: ApmcChoiceContainerDef

choice choice

\* aggr This collection of containers represents the content of the

enclosing choice container. **Stereotypes:** atpSplitable

atp.Splitkey=choice.shortName atp.Status=candidate

**Tags:**

B: ApmcParamConf ContainerDef

**Figure 3.3: Visualization of the semantics of a choice container**

The statement made by [\[AP\\_TPS\\_APMC\\_01006\]](#page-22-2) is visualized in Figure [3.3,](#page-24-3) in which the equivalent of an inheritance relation in the M2 model (left part of Figure [3.3\)](#page-24-3) is created by means of the [target-configuration](#page-7-3) M1 model (right part of Figure

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents the ability to specify a choice-semantics on the container level (on the

The choice semantics can be utilized to emulate inheritance in the M1 model.

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerDef](#page-22-0)*, *[ApmcDefinition](#page-18-1)*

**Table 3.11: ApmcChoiceContainerDef**

dA configuration parameter is used to adjust a specific atomic aspect of the [tar](#page-7-3)[get-configuration](#page-7-3). Configuration parameters are available in different flavors, de-

25 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

M2 M1

container

C: ApmcParamConf ContainerDef

A

X

<span id="page-24-3"></span>B C

<span id="page-24-1"></span>"definition" side of the target-configuration).

*[Element](#page-18-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0) Aggregated by* [ApmcFunctionalClusterDef](#page-17-1)[.container,](#page-18-6) [ApmcParamConfContainerDef](#page-23-1)[.container](#page-23-3)

<span id="page-24-4"></span>**[AP\_TPS\_APMC\_01008] Definition of configuration parameter**

pending on the data type of the information they need to carry.

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Class* **ApmcChoiceContainerDef**

<span id="page-24-2"></span>choice [ApmcParamConf](#page-23-1)

<span id="page-24-0"></span>**3.2.4 Parameter**

*Status:* DRAFT

[ContainerDef](#page-23-1)

[3.3\)](#page-24-3).

For this purpose, different data-type-specific subclasses of the abstract class [Apmc-](#page-25-1)[ParameterDef](#page-25-1) exist on the "definition side" to describe the definition of a parameter

A Configuration parameter can only be defined in the context of a [ApmcParamConf-](#page-23-1)

The abstract meta-class [ApmcParameterDef](#page-25-1) acts as a base class for the specific

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents a parameter on the "definition" side of the adaptive platform. The concrete

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[Apmc](#page-18-1)*

*Subclasses* [ApmcBooleanParamDef,](#page-34-2) [ApmcEnumerationParamDef,](#page-33-0) [ApmcFloatParamDef,](#page-35-1) [ApmcIntegerParamDef,](#page-35-2)

**Table 3.12: ApmcParameterDef**

dIn the context of the [target-configuration](#page-7-3), references can be used to either create a semantical link between different parts of the [target-configuration](#page-7-3) or to associate a part of the [target-configuration](#page-7-3) with an element from the design

The abstract meta-class [ApmcReferenceDef](#page-26-1) acts as a base class for the specific

26 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*[DefinitionElement](#page-18-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

<span id="page-25-1"></span>nature of the parameter is clarified by a subclass.

of a certain nature.

[ContainerDef](#page-23-1).c

<span id="page-25-0"></span>**3.2.5 Reference**

*Status:* DRAFT

model.c

The details are explained in section [4.1.1.](#page-32-2)

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-25-2"></span>**[AP\_TPS\_APMC\_01009] Definition of reference**

The details are explained in section [4.1.2.](#page-36-1)

kinds of reference definition.

[ApmcStringParamDef](#page-36-2) *Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

kinds of parameter definition.

*Class ApmcParameterDef* (abstract)

*Class ApmcReferenceDef* (abstract)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents a reference on the "definition" side of the adaptive platform. The concrete

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[Apmc](#page-18-1)*

**Table 3.13: ApmcReferenceDef**

The value side of the [target-configuration](#page-7-3) is where the actual configuration values are provided. Each configuration value is required to refer to the accompanying

• can interpret the provided value correctly with respect to the definition of the value

• can check whether the nature of the provided value matches the expectation set

The concrete references from "value side" to "definition side" with the semantics of

<span id="page-26-2"></span>**[constr\_10581] Existence of reference in the role [ApmcFunctionalCluster-](#page-28-0)**

dFor each [ApmcFunctionalClusterValue](#page-28-0), the reference in the role [definition](#page-29-2)

27 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*Subclasses [ApmcAbstractForeignReferenceDef](#page-39-1)*, *[ApmcAbstractInstanceReferenceDef](#page-42-1)*, [ApmcChoiceContainer](#page-38-0)

*[DefinitionElement](#page-18-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

<span id="page-26-1"></span>nature of the reference is clarified by a subclass.

[ReferenceDef,](#page-38-0) [ApmcContainerReferenceDef](#page-38-1)

by the corresponding element on the definition side.

• [ApmcFunctionalClusterValue](#page-28-0).[definition](#page-29-2)

• [ApmcContainerElementValue](#page-30-2).[definition](#page-30-3)

referring to the defining configuration element are

• [ApmcContainerValue](#page-29-1).[definition](#page-29-3)

This modeling aspect is depicted in Figure [3.4.](#page-27-0)

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

<span id="page-26-0"></span>**3.3 Value Side**

definition such that tools

**[Value](#page-28-0).[definition](#page-29-2)** *Status:* DRAFT *Imposition time:* IT\_CfgFc

shall exist.c

and

ApmcAbstractValue UploadablePackageElement ApmcFunctionalClusterValue

> ApmcAbstractValue ApmcIndexableValue Identifiable

«atpSplitable» +container 0..\*

«atpSplitable» +container 0..\*

ApmcAbstractValue ApmcIndexableValue Identifiable

+element 0..\*

«atpSplitable»

ApmcContainerElementValue

ApmcParameterValue ApmcReferenceValue

ApmcContainerValue

<span id="page-27-2"></span>**[constr\_10582] Existence of reference in the role [ApmcContainerValue](#page-29-1).[defi-](#page-29-3)**

dFor each [ApmcContainerValue](#page-29-1), the reference in the role [definition](#page-29-3) shall exist.c

+definition 0..1 {redefines definition}

+definition 0..1 {redefines definition}

UploadablePackageElement ApmcValueCollection

+functionalCluster 0..\*

«atpUriDef» +design 0..1

**Figure 3.4: Overview of the [target-configuration](#page-7-3) values**

<span id="page-27-3"></span>**[constr\_10583] Existence of reference in the role [ApmcContainerElement-](#page-30-2)**

dFor each [ApmcContainerElementValue](#page-30-2), the reference in the role [definition](#page-30-3)

dThe root element of the [target-configuration](#page-7-3) on the "value side" is represented

28 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

+definition 0..1 {redefines definition}

ARElement AtpClassifier SoftwareClusterDesign

ApmcAbstractDefinition ApmcDefinitionElement AtpBlueprint AtpBlueprintable UploadablePackageElement ApmcFunctionalClusterDef

ApmcAbstractDefinition ApmcConfigurationElementDef ApmcDefinitionElement

<span id="page-27-1"></span>**[AP\_TPS\_APMC\_01010] Root element on the "value side"**

by meta-class [ApmcFunctionalClusterValue](#page-28-0).c

ApmcContainerElementDef

<span id="page-27-0"></span>ApmcParameterDef ApmcReferenceDef

ApmcAbstractDefinition ApmcConfigurationElementDef ApmcDefinitionElement ApmcContainerDef

«atpSplitable» +container 0..\*

ApmcParamConfContainerDef

«atpSplitable» 0..\* +container

> «atpSplitable» +element 0..\*

**[nition](#page-29-3)**

*Status:* DRAFT *Imposition time:* IT\_CfgFc

**[Value](#page-30-2).[definition](#page-30-3)** *Status:* DRAFT *Imposition time:* IT\_CfgFc

shall exist.c

*Status:* DRAFT

<span id="page-28-4"></span>**[AP\_TPS\_APMC\_01036] Semantics of [ApmcValueCollection](#page-28-1)**

dMeta-class [ApmcValueCollection](#page-28-1) acts (as the name already suggests) like a collector, such that model elements that need to refer to a number of different [ApmcFunc](#page-28-0)[tionalClusterValue](#page-28-0)s can instead simply create one reference to the [ApmcVal](#page-28-1)[ueCollection](#page-28-1) that in turn refers to the affected [ApmcFunctionalClusterValue](#page-28-0)s

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *Packageable*

design SoftwareClusterDesign 0..1 ref This reference identifies the corresponding Software

<span id="page-28-0"></span>**Table 3.14: ApmcValueCollection**

*Note* This class represents the entry point into the configuration of a single functional cluster on the AUTOSAR

*Base ARElement*, *ARObject*, *[ApmcAbstractValue](#page-16-0)*, *CollectableElement*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*,

<span id="page-28-3"></span>container [ApmcContainerValue](#page-29-1) \* aggr This aggregation represents the collection of containers

5

29 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

definition.

**Tags:**

**Stereotypes:** atpSplitable

atp.Status=candidate

atp.Splitkey=container.shortName

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide

ClusterDesign.

**Stereotypes:** atpUriDef **Tags:** atp.Status=candidate

AmpcValueCollection. **Tags:** atp.Status=candidate

\* ref This reference identifies the collection of functional

clusters that are configured (partially) in the enclosing

aggregated directly by the functional cluster configuration

*Note* This class represents the entry point of the target-configuration on the "value" side.

atp.recommendedPackage=SoftwareClusterValues

*Element*, *[Referrable](#page-67-0)*, *UploadablePackageElement*

*Status:* DRAFT

in the role [functionalCluster](#page-28-2).c

*Class* **ApmcValueCollection**

<span id="page-28-1"></span>**Tags:**

*Aggregated by* ARPackage.element

[Value](#page-28-0)

*Class* **ApmcFunctionalClusterValue**

**Tags:**

*Aggregated by* ARPackage.element

atp.Status=candidate

<span id="page-28-2"></span>functional Cluster

atp.Status=candidate

*Attribute Type Mult. Kind Note*

adaptive platform on the "value" side.

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=FunctionalClusterValues

*PackageableElement*, *[Referrable](#page-67-0)*, *UploadablePackageElement*

[ApmcFunctionalCluster](#page-28-0)

functional cluster configuration on the "value" side to functional cluster configuration on the "definition" side in the abstract structure of the machine configuration model.

sub-containers of the enclosing container. By using this aggregation arbitrary nested structures of containers can

container configuration on the "value" side to container configuration on the "definition" side in the abstract structure of the machine configuration model.

0..1 ref This reference implements the concrete relation of

4

**Table 3.15: ApmcFunctionalClusterValue**

The definition of grouping and nested structures of configuration elements, as described on the "definition side" in section [3.2.2](#page-21-0) is reflected in the "value side" as well.

For this purpose, meta-class [ApmcContainerValue](#page-29-1) has the ability to aggregate itself,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide

<span id="page-29-4"></span>container [ApmcContainerValue](#page-29-1) \* aggr This aggregation represents the collection of

<span id="page-29-3"></span>definition [ApmcContainerDef](#page-22-0) 0..1 ref This reference implements the concrete relation of

*Base ARObject*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcIndexableValue](#page-45-2)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

be created.

the container.

**Tags:**

**Table 3.16: ApmcContainerValue**

30 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

**Tags:**

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

atp.Status=candidate

atp.Splitkey=element.shortName

atp.Status=candidate

atp.Splitkey=container.shortName

\* aggr This aggregation represents the collection of elements in

*Note* This meta-class represents a container on the "value" side of the target-configuration.

*Aggregated by* [ApmcContainerValue](#page-29-1)[.container,](#page-29-4) [ApmcFunctionalClusterValue](#page-28-0)[.container](#page-28-3)

<span id="page-29-2"></span>*Class* **ApmcFunctionalClusterValue** definition [ApmcFunctionalCluster](#page-17-1) [Def](#page-17-1)

<span id="page-29-0"></span>**3.3.1 Grouping of Configuration Values**

<span id="page-29-1"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

see Figure [3.4.](#page-27-0)

*Class* **ApmcContainerValue**

<span id="page-29-5"></span>element [ApmcContainerElement](#page-30-2) [Value](#page-30-2)

0..1 ref This reference implements the concrete relation of

**Tags:** atp.Status=candidate

container element configuration on the "value" side to container element configuration on the "definition" side in the abstract structure of the machine configuration model.

*Class ApmcContainerElementValue* (abstract)

<span id="page-30-2"></span>target-configuration. **Tags:** atp.Status=candidate

*Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

<span id="page-30-3"></span>definition [ApmcContainerElement](#page-22-1) [Def](#page-22-1)

<span id="page-30-0"></span>**3.3.2 Parameter**

<span id="page-30-1"></span>**3.3.3 Reference**

[4.2.2.](#page-47-0)

*Subclasses [ApmcParameterValue](#page-30-4)*, *[ApmcReferenceValue](#page-31-0)*

stract base class [ApmcParameterValue](#page-30-4).

*Class ApmcParameterValue* (abstract)

*Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

Please find more information about the details in section [4.2.1.](#page-45-1)

<span id="page-30-4"></span>of the parameter is clarified by a subclass.

*MultilanguageReferrable*, *[Referrable](#page-67-0) Subclasses* [ApmcNumericalParamValue,](#page-46-2) [ApmcTextualParamValue](#page-47-1)

*Attribute Type Mult. Kind Note* – – – – –

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide

*Base ARObject*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcIndexableValue](#page-45-2)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

**Table 3.17: ApmcContainerElementValue**

As explained in section [3.2.4,](#page-24-0) configuration parameter can be defined in different flavors. These flavors are also represented on the value side, as subclasses of the ab-

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide

*Base ARObject*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*, *[ApmcIndexableValue](#page-45-2)*, *[Identifiable](#page-63-0)*,

*Note* This meta-class represents a parameter on the "value" side of the adaptive platform. The concrete nature

**Table 3.18: ApmcParameterValue**

References are also represented on the "value side" by means of abstract base class [ApmcReferenceValue](#page-31-0). Please find more information about the details in section

31 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*Note* This abstract meta-class represents an element of a container on the "value" side of the

*Class ApmcReferenceValue* (abstract)

*Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

<span id="page-31-0"></span>of the reference is clarified by a subclass.

*MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Attribute Type Mult. Kind Note* – – – – –

**Tags:** atp.Status=candidate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide

*Base ARObject*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*, *[ApmcIndexableValue](#page-45-2)*, *[Identifiable](#page-63-0)*,

*Note* This meta-class represents a reference on the "value" side of the adaptive platform. The concrete nature

*Subclasses [ApmcAbstractInstanceReferenceValue](#page-51-0)*, *[ApmcAbstractReferenceValue](#page-49-0)*, [ApmcContainerReferenceValue](#page-48-0)

**Table 3.19: ApmcReferenceValue**

32 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

ApmcAbstractDefinition ApmcDefinitionElement ApmcContainerElementDef

> ApmcFloatParamDef + defaultValue: Float [0..1] + max: Limit [0..1] + min: Limit [0..1]

Identifiable

ApmcStringParamDef + defaultValue: VerbatimString [0..1]

ApmcParameterDef

ApmcConfigurationElementDef

+ origin: String [0..1] + requiresIndex: Boolean [0..1]

ApmcIntegerParamDef + defaultValue: UnlimitedInteger [0..1] + max: Limit [0..1] + min: Limit [0..1]

«atpSplitable»

+element 0..\*

This chapter provides a description of the configuration elements with a focus on the

This section contains a detailed description of configuration elements on the "definition

The detailed definition of the modeling of parameter definitions is depicted in Figure

ApmcParamConfContainerDef

ApmcAbstractDefinition ApmcDefinitionElement ApmcContainerDef

«atpSplitable» +container 0..\*

ApmcBooleanParamDef + defaultValue: Boolean [0..1]

Identifiable

<span id="page-32-5"></span>**[AP\_TPS\_APMC\_01011] Definition of an enumeration-style parameter**

**Figure 4.1: Overview of the manifest parameter definition**

dThe definition of an enumeration-style parameter is done by means of meta-classes [ApmcEnumerationParamDef](#page-33-0) and [ApmcEnumerationLiteralDef](#page-34-3). The former

33 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

<span id="page-32-4"></span>ApmcEnumerationLiteralDef

«atpSplitable» +literal 0..\*

ApmcEnumerationParamDef

«primitive» Identifier + blueprintValue: String [0..1] + namePattern: String [0..1]

<span id="page-32-3"></span>**4.1.1.1 Enumeration Parameter**

*Status:* DRAFT

+defaultValue 0..1

<span id="page-32-0"></span>**4 Details**

<span id="page-32-1"></span>**4.1 Definition Side**

<span id="page-32-2"></span>**4.1.1 Parameter**

details.

side".

[4.1.](#page-32-4)

for the enclosing parameter. The default value applies if the parameter is instantiated on the "value" side without

assigning a dedicated value to it. **Tags:** atp.Status=candidate

atp.Splitkey=literal.shortName atp.Status=candidate

\* aggr This aggregation represents the collection of enumerators that are part of the enumeration. **Stereotypes:** atpSplitable

class is used to model the enumeration itself, while the latter class is used to model

<span id="page-33-3"></span>**[AP\_TPS\_APMC\_01012] Definition of default value for enumeration-style param-**

dIt is possible to define a default value for an [ApmcEnumerationParamDef](#page-33-0), such that any parameter value that is created with a reference in the role [definition](#page-30-3) can be created and immediately gets assigned a value taken from [ApmcEnumera-](#page-33-0)

The goal of the definition of a default value is to support a creation of a number of parameter values at a time that each are automatically assigned a value that reasonably approximates the final setting of the parameter in the sense that the user is "not wrong"

Of course, in the majority of cases, the default value will not remain and it will, at some point, be replaced by another value that is the result of the user's informed decision.c

Please note that [\[constr\\_10585\]](#page-47-2) also applies for the definition of the [ApmcEnumera-](#page-33-0)

Note further that the class that corresponds to [ApmcEnumerationParamDef](#page-33-0) on the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents an enumeration parameter on the "definition" side of the target-configuration.

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[Apmc](#page-18-1) [DefinitionElement](#page-18-1)*, *[ApmcParameterDef](#page-25-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

<span id="page-33-2"></span>defaultValue Identifier 0..1 attr This attribute represents the definition of the default value

**Table 4.1: ApmcEnumerationParamDef**

34 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

**Tags:**

if the parameter value is kept at the default value for the time being.

The literals that the enumeration can take are aggregated in the role [literal](#page-33-1).c

the specific values that the enumeration can take.

**eter**

*Status:* DRAFT

[tionParamDef](#page-33-0).[defaultValue](#page-33-2).

[tionParamDef](#page-33-0).[defaultValue](#page-33-2).

*Class* **ApmcEnumerationParamDef**

"value side" is [ApmcTextualParamValue](#page-47-1).

<span id="page-33-0"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

<span id="page-33-1"></span>literal [ApmcEnumeration](#page-34-3)

[LiteralDef](#page-34-3)

for the enclosing parameter. The default value applies if the parameter is instantiated on the "value" side without

assigning a dedicated value to it. **Tags:** atp.Status=candidate

*Class* **ApmcEnumerationLiteralDef**

<span id="page-34-3"></span>target-configuration. **Tags:** atp.Status=candidate

*Aggregated by* [ApmcEnumerationParamDef.](#page-33-0)[literal](#page-33-1)

<span id="page-34-0"></span>**4.1.1.2 Boolean Parameter**

carries a boolean value.

[NumericalParamValue](#page-46-2).

*Class* **ApmcBooleanParamDef**

<span id="page-34-1"></span>**4.1.1.3 Integer Parameter**

carries an integer value.

[NumericalParamValue](#page-46-2).

*Base ARObject*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Attribute Type Mult. Kind Note* – – – – –

shall follow the regulation imposed by [\[constr\\_10584\]](#page-46-3).

<span id="page-34-2"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents an enumerator (or enumeration literal) on the "definition" side of the

**Table 4.2: ApmcEnumerationLiteralDef**

Meta-class [ApmcBooleanParamDef](#page-34-2) is used to define a configuration parameter that

The class that corresponds to [ApmcBooleanParamDef](#page-34-2) on the "value side" is [Apmc-](#page-46-2)

For [ApmcBooleanParamDef](#page-34-2), it is possible to define a [defaultValue](#page-34-4), similar to [\[AP\\_TPS\\_APMC\\_01012\]](#page-33-3). The values used for the definition of the [defaultValue](#page-34-4)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents a boolean parameter on the "definition" side of the target-configuration.

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[Apmc](#page-18-1) [DefinitionElement](#page-18-1)*, *[ApmcParameterDef](#page-25-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

<span id="page-34-4"></span>defaultValue Boolean 0..1 attr This attribute represents the definition of the default value

**Table 4.3: ApmcBooleanParamDef**

Meta-class [ApmcIntegerParamDef](#page-35-2) is used to define a configuration parameter that

The class that corresponds to [ApmcIntegerParamDef](#page-35-2) on the "value side" is [Apmc-](#page-46-2)

35 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

for the enclosing parameter. The default value applies if the parameter is instantiated on the "value" side without

This means that the value of the parameter shall never be

This means that the value of the parameter shall never be

assigning a dedicated value to it. **Tags:** atp.Status=candidate

greater than the defined upper limit. **Tags:** atp.Status=candidate

less than the defined lower limit. **Tags:** atp.Status=candidate

For [ApmcIntegerParamDef](#page-35-2), it is possible to define a [defaultValue](#page-35-3).

by means of attributes [min](#page-35-4) and [max](#page-35-5).

<span id="page-35-2"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

*Class* **ApmcIntegerParamDef**

<span id="page-35-0"></span>**4.1.1.4 Float Parameter**

carries a floating-point value.

means of attributes [min](#page-36-4) and [max](#page-36-5).

<span id="page-35-1"></span>**Tags:** atp.Status=candidate

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

*Class* **ApmcFloatParamDef**

[mericalParamValue](#page-46-2).

It is also possible to define the allowed range of the specific [ApmcIntegerParamDef](#page-35-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents an integer parameter on the "definition" side of the target-configuration.

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[Apmc](#page-18-1) [DefinitionElement](#page-18-1)*, *[ApmcParameterDef](#page-25-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

<span id="page-35-3"></span>defaultValue UnlimitedInteger 0..1 attr This attribute represents the definition of the default value

<span id="page-35-5"></span>max Limit 0..1 attr This attribute defines the upper limit of the parameter.

<span id="page-35-4"></span>min Limit 0..1 attr This attribute defines the lower limit of the parameter.

**Table 4.4: ApmcIntegerParamDef**

Meta-class [ApmcFloatParamDef](#page-35-1) is used to define a configuration parameter that

The class that corresponds to [ApmcFloatParamDef](#page-35-1) on the "value side" is [ApmcNu-](#page-46-2)

It is also possible to define the allowed range of the specific [ApmcFloatParamDef](#page-35-1) by

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents a float parameter on the "definition" side of the target-configuration.

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[Apmc](#page-18-1) [DefinitionElement](#page-18-1)*, *[ApmcParameterDef](#page-25-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

5

36 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

For [ApmcFloatParamDef](#page-35-1), it is possible to define a [defaultValue](#page-36-3).

for the enclosing parameter. The default value applies if the parameter is instantiated on the "value" side without

This means that the value of the parameter shall never be

This means that the value of the parameter shall never be

for the enclosing parameter. The default value applies if the parameter is instantiated on the "value" side without

assigning a dedicated value to it. **Tags:** atp.Status=candidate

assigning a dedicated value to it. **Tags:** atp.Status=candidate

greater than the defined upper limit. **Tags:** atp.Status=candidate

less than the defined lower limit. **Tags:** atp.Status=candidate

4

<span id="page-36-3"></span>defaultValue Float 0..1 attr This attribute represents the definition of the default value

<span id="page-36-5"></span>max Limit 0..1 attr This attribute defines the upper limit of the parameter.

<span id="page-36-4"></span>min Limit 0..1 attr This attribute defines the lower limit of the parameter.

<span id="page-36-2"></span>**Table 4.5: ApmcFloatParamDef**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents an string parameter on the "definition" side of the target-configuration.

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[Apmc](#page-18-1) [DefinitionElement](#page-18-1)*, *[ApmcParameterDef](#page-25-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

<span id="page-36-6"></span>defaultValue VerbatimString 0..1 attr This attribute represents the definition of the default value

**Table 4.6: ApmcStringParamDef**

Meta-class [ApmcStringParamDef](#page-36-2) is used to define a configuration parameter that

The class that corresponds to [ApmcStringParamDef](#page-36-2) on the "value side" is [Apmc-](#page-47-1)

The detailed modeling of references on the definition side is depicted in Figure [4.2.](#page-37-1)

37 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

For [ApmcStringParamDef](#page-36-2), it is possible to define a [defaultValue](#page-36-6).

*Class* **ApmcFloatParamDef**

<span id="page-36-0"></span>**4.1.1.5 String Parameter**

carries a string value.

[TextualParamValue](#page-47-1).

<span id="page-36-1"></span>**4.1.2 Reference**

*Class* **ApmcStringParamDef**

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

The modeling supports three kinds of references:

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

*Attribute Type Mult. Kind Note*

ApmcAbstractDefinition ApmcDefinitionElement

ApmcReferenceDef

ApmcInstanceReferenceDef

ApmcAbstractInstanceReferenceDef + destinationContext: String [0..1] + destinationType: String [0..1]

ApmcContainerElementDef

Identifiable

• Reference to container (see section [4.1.2.1\)](#page-37-0)

ApmcAbstractDefinition ApmcDefinitionElement ApmcContainerDef

«atpSplitable» 0..\* +container

«atpSplitable»

+element 0..\*

ApmcForeignReferenceDef ApmcUpstreamDocForeignReferenceDef ApmcUriForeignReferenceDef

<span id="page-37-1"></span>ApmcUriInstanceReferenceDef

instance of abstract base class [ApmcContainerDef](#page-22-0).

[ApmcContainerDef](#page-22-0) needs to be modeled.

ApmcParamConfContainerDef

ApmcContainerReferenceDef ApmcChoiceContainerReferenceDef

<span id="page-37-0"></span>**4.1.2.1 Reference to Container**

**[enceDef](#page-38-1)**

*Status:* DRAFT

[ClusterDef](#page-17-1) or not.c

+destination 0..1 +destination 0..\*

[4.1.2.2\)](#page-39-0)

tion [4.1.2.3\)](#page-42-0)

• Reference to element of the M2 model (so-called *foreign* reference, see section

• Instance Reference to element of the M2 model (so-called *instanceRef*, see sec-

ApmcConfigurationElementDef + origin: String [0..1] + requiresIndex: Boolean [0..1]

ApmcAbstractForeignReferenceDef + destinationType: String [0..1]

ApmcUpstreamDocInstanceReferenceDef

**Figure 4.2: Overview of the manifest reference definition**

Within the M1 model, it is not possible to reference elements represented by abstract meta-class [ApmcContainerElementDef](#page-22-1). The only valid target of a reference is an

<span id="page-37-2"></span>**[AP\_TPS\_APMC\_01014] Semantics of meta-class [ApmcContainerRefer-](#page-38-1)**

dMeta-class [ApmcContainerReferenceDef](#page-38-1) shall be used if a reference to one

The usage of meta-class [ApmcContainerReferenceDef](#page-38-1) is independent of whether the target of the reference is defined in the scope of the same [ApmcFunctional-](#page-17-1)

38 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

AUTOSAR AP R24-11

ApmcAbstractDefinition ApmcDefinitionElement AtpBlueprint AtpBlueprintable UploadablePackageElement ApmcFunctionalClusterDef

<span id="page-38-3"></span>**[AP\_TPS\_APMC\_01015] Semantics of reference [ApmcContainerReferenceDef](#page-38-1)[.](#page-38-2)**

dAttribute [ApmcContainerReferenceDef](#page-38-1).[destination](#page-38-2) is supposed to be filled

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[Apmc](#page-18-1) [DefinitionElement](#page-18-1)*, *[ApmcReferenceDef](#page-26-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

**Table 4.7: ApmcContainerReferenceDef**

<span id="page-38-4"></span>**[AP\_TPS\_APMC\_01016] Semantics of meta-class [ApmcChoiceContainerRef-](#page-38-0)**

dMeta-class [ApmcContainerReferenceDef](#page-38-1) shall be used if a reference to more

The semantics of the collection of references is that finally only a single reference out

The usage of meta-class [ApmcChoiceContainerReferenceDef](#page-38-0) is independent of whether the target of the reference is defined in the scope of the same [ApmcFunc-](#page-17-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents the ability to establish a reference that points to a collection of targets, out of

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[Apmc](#page-18-1) [DefinitionElement](#page-18-1)*, *[ApmcReferenceDef](#page-26-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

<span id="page-38-0"></span>5

39 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

which only one element can be picked at any given time.

**Tags:** atp.Status=candidate

*Note* This meta-class represents a reference to another container of the target-configuration.

<span id="page-38-2"></span>destination [ApmcContainerDef](#page-22-0) 0..1 ref This reference identifies the target container.

with a fully-qualified [shortName](#page-67-1) of the reference target.c

*Class* **ApmcContainerReferenceDef**

<span id="page-38-1"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

than one [ApmcContainerDef](#page-22-0) needs to be modeled.

of the possible references shall exist on the "value side".

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

**[destination](#page-38-2)**

**[erenceDef](#page-38-0)**

*Status:* DRAFT

[tionalClusterDef](#page-17-1) or not.c

*Class* **ApmcChoiceContainerReferenceDef**

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Status:* DRAFT

4

**Table 4.8: ApmcChoiceContainerReferenceDef**

<span id="page-39-4"></span>**[AP\_TPS\_APMC\_01017] Semantics of attribute [ApmcAbstractForeignRefer-](#page-39-1)**

dAttribute [ApmcAbstractForeignReferenceDef](#page-39-1).[destinationType](#page-39-3) is supposed

The class name is suppose to be provided in "schema notation" (Example: use

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This abstract meta-class represents the ability to establish a flat (as opposed to an instanceRef)

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[Apmc](#page-18-1) [DefinitionElement](#page-18-1)*, *[ApmcReferenceDef](#page-26-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0) Subclasses* [ApmcForeignReferenceDef,](#page-40-0) [ApmcUpstreamDocForeignReferenceDef,](#page-41-0) [ApmcUriForeignReferenceDef](#page-41-1)

<span id="page-39-3"></span>destinationType String 0..1 attr This attribute carries the identification of the target's

**Table 4.9: ApmcAbstractForeignReferenceDef**

40 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

<span id="page-39-2"></span>in the sense that the target of the reference is not a part of the M1 model

<span id="page-39-1"></span>reference to model elements out of the context of target-configuration, i.e. in the design model.

to be filled with an Identification of the class of the reference target.

PROCESS-DESIGN as a representation of meta-class [ProcessDesign](#page-66-1)).c

targets.

**Tags:** atp.Status=candidate

reference is based on the definition of the abstract base-

class. This way, the possible reference targets can be

target-configuration. This is necessary to preserve the

restricted on the "definition" side of the

**Tags:** atp.Status=candidate

intended semantics of the foreign reference.

destination [ApmcContainerDef](#page-22-0) \* ref This represents the collection of potential reference

*Class* **ApmcChoiceContainerReferenceDef**

class [ApmcAbstractForeignReferenceDef](#page-39-1).

*Class ApmcAbstractForeignReferenceDef* (abstract)

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

<span id="page-39-0"></span>**4.1.2.2 Foreign Reference**

The modeling of a "foreign"[1](#page-39-2)

**[enceDef](#page-39-1).[destinationType](#page-39-3)**

*Status:* DRAFT

1

<span id="page-40-2"></span>**[AP\_TPS\_APMC\_01018] Semantics of [ApmcForeignReferenceDef](#page-40-0)**

dMeta-class [ApmcForeignReferenceDef](#page-40-0) is used to establish a **flat** reference to a

In the case of the [target-configuration](#page-7-3), the M2 model elements are used to define design-related model content and therefore the [ApmcForeignReferenceDef](#page-40-0) is factually used to **establish a reference from the configuration domain to the**

The target of the reference is expected to exist in the same model scope as the owner

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents the ability to establish a flat (as opposed to an instanceRef) reference to

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcAbstractForeignReferenceDef](#page-39-1)*, *[ApmcConfigurationElement](#page-21-1)*

**Table 4.10: ApmcForeignReferenceDef**

<span id="page-40-3"></span>**[AP\_TPS\_APMC\_01019] Semantics of meta-class [ApmcUriForeignRefer-](#page-41-1)**

dIn principle, a [ApmcUriForeignReferenceDef](#page-41-1) fulfills the same role as a [Apmc-](#page-40-0)

The difference is that in the case of the [ApmcUriForeignReferenceDef](#page-41-1), the target

On the "value side", if the target of the reference does not exist in the same model scope, then the existence of the [ApmcUriForeignReferenceDef](#page-41-1) can serve as an **additional identifying element** of the enclosing [ApmcContainerValue](#page-29-1) of the [Apm-](#page-41-1)

41 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

of the **flat** reference is **not** required to exist in the same model scope.

*[Def](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[ApmcDefinitionElement](#page-18-1)*, *[ApmcReferenceDef](#page-26-1)*, *[Identifiable](#page-63-0)*,

that contributes to the semantics of the target-configuration model.

<span id="page-40-0"></span>model elements out of the context of target-configuration, i.e. reference the element in the design model

*Status:* DRAFT

**design domain**.

**[enceDef](#page-41-1)**

2

*Status:* DRAFT

[ForeignReferenceDef](#page-40-0).

[cUriForeignReferenceDef](#page-41-1).c

<span id="page-40-1"></span>i.e. derived from meta-class [Referrable](#page-67-0)

referable[2](#page-40-1) model-element on the M2 level.

of the [ApmcForeignReferenceDef](#page-40-0).c

**Tags:** atp.Status=candidate

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

*MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Attribute Type Mult. Kind Note* – – – – –

*Class* **ApmcForeignReferenceDef**

*Class* **ApmcUriForeignReferenceDef**

identifying element.

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

**[ReferenceDef](#page-41-0)** *Status:* DRAFT

as pure meta-data.

tence.c

**Tags:** atp.Status=candidate

*MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Attribute Type Mult. Kind Note* – – – – –

**enclosing container was created by derivation**.

*Class* **ApmcUpstreamDocForeignReferenceDef**

**Tags:** atp.Status=candidate

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

*MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents the ability to establish a flat (as opposed to an instanceRef) reference to

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcAbstractForeignReferenceDef](#page-39-1)*, *[ApmcConfigurationElement](#page-21-1)*

**Table 4.11: ApmcUriForeignReferenceDef**

<span id="page-41-2"></span>**[AP\_TPS\_APMC\_01020] Semantics of meta-class [ApmcUpstreamDocForeign-](#page-41-0)**

dThe purpose of the [ApmcUpstreamDocForeignReferenceDef](#page-41-0) is to support the creation of a **flat** reference to a model **element in the design domain from which the**

The existence of [ApmcUpstreamDocForeignReferenceValue](#page-51-1) that refers to a [ApmcUpstreamDocForeignReferenceDef](#page-41-0) in the role [definition](#page-30-3) is considered

In contrast to [ApmcForeignReferenceDef](#page-40-0) and [ApmcUriForeignReferenceDef](#page-41-1), the [ApmcUpstreamDocForeignReferenceValue](#page-51-1) does not carry relevant model semantics and serves only as a protocol of how the enclosing container came into exis-

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents the ability to establish a flat (as opposed to an instanceRef) reference to

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcAbstractForeignReferenceDef](#page-39-1)*, *[ApmcConfigurationElement](#page-21-1)*

**Table 4.12: ApmcUpstreamDocForeignReferenceDef**

42 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*[Def](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[ApmcDefinitionElement](#page-18-1)*, *[ApmcReferenceDef](#page-26-1)*, *[Identifiable](#page-63-0)*,

that sparked the existence of the owner of the reference.

<span id="page-41-0"></span>model elements out of the context of target-configuration, i.e. reference the element in the design model

The target of the reference is not required to exist. The reference itself is already considered an

*[Def](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[ApmcDefinitionElement](#page-18-1)*, *[ApmcReferenceDef](#page-26-1)*, *[Identifiable](#page-63-0)*,

<span id="page-41-1"></span>model elements out of the context of target-configuration.

The instance references described in this chapter support the structured referencing to a model tree in which the AUTOSAR type-prototype is implemented. These instance references will be realized by meta-class [AnyInstanceRef](#page-61-2) in an AUTOSAR model.

<span id="page-42-4"></span>**[AP\_TPS\_APMC\_01021] Semantics of attribute [ApmcAbstractInstanceRefer-](#page-42-1)**

dThe attribute [destinationContext](#page-42-2) of meta-class [ApmcAbstractInstanceRef](#page-42-1)[erenceDef](#page-42-1) establishes the collection of context references used to define the [Apm-](#page-42-1)

<span id="page-42-5"></span>**[AP\_TPS\_APMC\_01022] Semantics of attribute [ApmcAbstractInstanceRefer-](#page-42-1)**

dThe attribute [destinationType](#page-42-3) of meta-class [ApmcAbstractInstanceRefer](#page-42-1)[enceDef](#page-42-1) establishes the target reference used to define the [ApmcAbstractIn-](#page-42-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This abstract meta-class represents the ability to establish a instanceRef (as opposed to flat) reference to

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[Apmc](#page-18-1) [DefinitionElement](#page-18-1)*, *[ApmcReferenceDef](#page-26-1)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0) Subclasses* [ApmcInstanceReferenceDef,](#page-43-0) [ApmcUpstreamDocInstanceReferenceDef,](#page-44-0) [ApmcUriInstanceReferenceDef](#page-44-1)

<span id="page-42-3"></span>destinationType String 0..1 attr This attribute carries the identification of the target's

**Table 4.13: ApmcAbstractInstanceReferenceDef**

43 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

String 0..1 attr This attribute carries the ordered list (separated by

instance reference.

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

restricted on the "definition" side of the

whitespace) of identification of context classes. This way, the possible reference targets can be restricted on the "definition" side of the target-configuration. This is necessary to preserve the intended semantics of the

class. This way, the possible reference targets can be

target-configuration. This is necessary to preserve the intended semantics of the instance reference.

<span id="page-42-1"></span>model elements. Subclasses clarify the specific semantics.

<span id="page-42-0"></span>**4.1.2.3 Instance Reference**

**[enceDef](#page-42-1).[destinationContext](#page-42-2)**

**[enceDef](#page-42-1).[destinationType](#page-42-3)**

[stanceReferenceDef](#page-42-1).c

[cAbstractInstanceReferenceDef](#page-42-1).c

*Class ApmcAbstractInstanceReferenceDef* (abstract)

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

*Status:* DRAFT

*Status:* DRAFT

<span id="page-42-2"></span>destination Context

<span id="page-43-2"></span>**[AP\_TPS\_APMC\_01023] Semantics of [ApmcInstanceReferenceDef](#page-43-0)**

ence to a referrable[3](#page-43-1) model-element on the M2 level.

scope as the owner of the [ApmcInstanceReferenceDef](#page-43-0).c

dMeta-class [ApmcInstanceReferenceDef](#page-43-0) is used to establish a **structured** refer-

In the case of the [target-configuration](#page-7-3), the M2 model elements are used to define design-related model content and therefore the [ApmcInstanceReferenceDef](#page-43-0) is factually used to **establish a reference from the configuration domain to the**

All context references and the target reference are expected to exist in the same model

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents the ability to establish a instanceRef (as opposed to flat) reference to model elements out of the context of target-configuration, i.e. in the design model.

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcAbstractInstanceReferenceDef](#page-42-1)*, *[ApmcConfigurationElement](#page-21-1)*

**Table 4.14: ApmcInstanceReferenceDef**

<span id="page-43-3"></span>**[AP\_TPS\_APMC\_01024] Semantics of meta-class [ApmcUriInstanceRefer-](#page-44-1)**

dIn principle, a [ApmcUriInstanceReferenceDef](#page-44-1) fulfills the same role as a [Apm-](#page-43-0)

The difference is that in the case of the [ApmcUriInstanceReferenceDef](#page-44-1) the target

On the "value side", if the target of the reference does not exist in the same model scope, then the existence of the [ApmcUriInstanceReferenceDef](#page-44-1) can serve as an **additional identifying element** of the enclosing [ApmcContainerValue](#page-29-1) of the

44 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

of the **structured** reference is **not** required to exist in the same model scope.

*[Def](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[ApmcDefinitionElement](#page-18-1)*, *[ApmcReferenceDef](#page-26-1)*, *[Identifiable](#page-63-0)*,

*Status:* DRAFT

**design domain**.

**[enceDef](#page-44-1)**

3

*Status:* DRAFT

[cInstanceReferenceDef](#page-43-0).

[ApmcUriInstanceReferenceDef](#page-44-1).c

<span id="page-43-1"></span>i.e. derived from meta-class [Referrable](#page-67-0)

*Class* **ApmcInstanceReferenceDef**

<span id="page-43-0"></span>**Tags:** atp.Status=candidate

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

*MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Attribute Type Mult. Kind Note* – – – – –

*Class* **ApmcUriInstanceReferenceDef**

**Tags:** atp.Status=candidate

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

*Class* **ApmcUpstreamDocInstanceReferenceDef**

**Tags:** atp.Status=candidate

*Aggregated by* [ApmcParamConfContainerDef](#page-23-1)[.element](#page-23-2)

**[stanceReferenceValue](#page-54-0)**

*Status:* DRAFT

pure meta-data.

came into existence.c

*MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Attribute Type Mult. Kind Note* – – – – –

**enclosing container was created by derivation**.

*MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents the ability to establish a flat (as opposed to an instanceRef) reference to

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcAbstractInstanceReferenceDef](#page-42-1)*, *[ApmcConfigurationElement](#page-21-1)*

<span id="page-44-0"></span>**Table 4.15: ApmcUriInstanceReferenceDef**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::DefinitionSide *Note* This meta-class represents the ability to establish a flat (as opposed to an instanceRef) reference to

*Base ARObject*, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcAbstractInstanceReferenceDef](#page-42-1)*, *[ApmcConfigurationElement](#page-21-1)*

**Table 4.16: ApmcUpstreamDocInstanceReferenceDef**

<span id="page-44-2"></span>**[AP\_TPS\_APMC\_01025] Semantics of meta-class [ApmcUpstreamDocIn-](#page-54-0)**

dThe purpose of the [ApmcUpstreamDocInstanceReferenceValue](#page-54-0) is to establish a **structured** reference to a model **element in the design domain from which the**

The existence of [ApmcUpstreamDocInstanceReferenceValue](#page-54-0) is considered as

In contrast to [ApmcInstanceReferenceDef](#page-43-0) and [ApmcUriInstanceRefer](#page-44-1)[enceDef](#page-44-1), the [ApmcUpstreamDocInstanceReferenceValue](#page-54-0) does not carry relevant model semantics and serves only as a protocol of how the enclosing container

45 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*[Def](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[ApmcDefinitionElement](#page-18-1)*, *[ApmcReferenceDef](#page-26-1)*, *[Identifiable](#page-63-0)*,

basis for the target-configuration model element that owns the reference.

*[Def](#page-21-1)*, *[ApmcContainerElementDef](#page-22-1)*, *[ApmcDefinitionElement](#page-18-1)*, *[ApmcReferenceDef](#page-26-1)*, *[Identifiable](#page-63-0)*,

<span id="page-44-1"></span>model elements on design level. In other words, it is possible to annotate which design element was taken as the basis for the target-configuration model element that owns the reference. The target of the reference is not required to exist. The reference itself is already considered an identifying element.

model elements on design level in order to identify a model element that sparked the existence of the owner of the reference. In other words, it is possible to annotate which design element was taken as the

This section contains a detailed description of configuration elements on the "value

<span id="page-45-3"></span>**[AP\_TPS\_APMC\_01026] Semantics of attribute [ApmcIndexableValue](#page-45-2).[index](#page-46-4)**

<span id="page-45-4"></span>**[AP\_TPS\_APMC\_01027] Gaps in the value range of an ordered collection**

ApmcAbstractValue Identifiable ApmcContainerValue

> «atpSplitable» +container 0..\*

«atpSplitable» +element 0..\*

ApmcAbstractValue Identifiable

[rationElementDef](#page-21-1).[requiresIndex](#page-21-3) has been set.c

interval, but on the numerical sorting of the index values.c

ApmcContainerElementValue

ApmcParameterValue

*Class ApmcIndexableValue* (abstract)

*Base ARObject*

ApmcNumericalParamValue + value: Numerical [0..1]

side of the target-configuration.

*Subclasses [ApmcContainerElementValue](#page-30-2)*, [ApmcContainerValue](#page-29-1) *Attribute Type Mult. Kind Note*

dThe value of the attribute [ApmcIndexableValue](#page-45-2).[index](#page-46-4) identifies the index of the element in a collection for which on the "definition side" the attribute [ApmcConfigu-](#page-21-1)

dThe values of the individual [index](#page-46-4) attributes within an ordered collection may have gaps.The ordering is not based on the usage of every single index value in the affected

> +definition 0..1

{redefines definition}

<span id="page-45-2"></span>ApmcTextualParamValue + value: VerbatimString [0..1]

**Figure 4.3: Overview of the manifest parameter values**

5

46 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide *Note* This abstract meta-class provides the ability to define model elements that carry an index on the "value"

ApmcIndexableValue + index: PositiveInteger [0..1]

ApmcAbstractDefinition ApmcConfigurationElementDef ApmcDefinitionElement ApmcContainerElementDef

<span id="page-45-0"></span>**4.2 Value Side**

<span id="page-45-1"></span>**4.2.1 Parameter**

*Status:* DRAFT

*Status:* DRAFT

side".

a collection where the "logical" position of the element in

the collection carries a dedicated semantics

4

<span id="page-46-4"></span>index PositiveInteger 0..1 attr This attribute represents the index value of an element of

**Table 4.17: ApmcIndexableValue**

<span id="page-46-3"></span>**[constr\_10584] Allowed [value](#page-46-5) for a [ApmcNumericalParamValue](#page-46-2) that imple-**

dFor any [ApmcNumericalParamValue](#page-46-2) that refers to an [ApmcBooleanParamDef](#page-34-2) in the role [definition](#page-30-3), the content of the [ApmcNumericalParamValue](#page-46-2).[value](#page-46-5) shall

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide *Note* This meta-class represents a numerical parameter on the "value" side of the target-configuration.

*[Value](#page-30-4)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Base ARObject*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*, *[ApmcIndexableValue](#page-45-2)*, *[ApmcParameter](#page-30-4)*

<span id="page-46-5"></span>value Numerical 0..1 attr This attribute represents the value of the numerical

**Table 4.18: ApmcNumericalParamValue**

According to its nature of being an enumeration-style parameter, any [ApmcEnumer](#page-33-0)[ationParamDef](#page-33-0) shall not accept any value that is not represented by any of the aggregated [ApmcEnumerationLiteralDef](#page-34-3)s. If it is intended to allow for assigning an arbitrary string value to the parameter, an [ApmcStringParamDef](#page-36-2) should be pre-

47 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

parameter.

**Tags:** atp.Status=candidate

*Class ApmcIndexableValue* (abstract)

<span id="page-46-0"></span>**4.2.1.1 Numerical Parameter Value**

**ments an boolean-style parameter**

*Class* **ApmcNumericalParamValue**

*Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

<span id="page-46-1"></span>**4.2.1.2 Textual Parameter Value**

ferred.

<span id="page-46-2"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Status:* DRAFT *Imposition time:* IT\_CfgFc

only be either 0 or 1.c

<span id="page-47-2"></span>**[constr\_10585] Allowed [value](#page-47-3) for a [ApmcTextualParamValue](#page-47-1) that implements**

dFor any [ApmcTextualParamValue](#page-47-1) that refers to an [ApmcEnumerationParamDef](#page-33-0) in the role [definition](#page-30-3), the content of the [ApmcTextualParamValue](#page-47-1).[value](#page-47-3) shall only be identical to the [shortName](#page-67-1) of one one the [ApmcEnumerationLiteralDef](#page-34-3)s that are aggregated by the applicable [ApmcEnumerationParamDef](#page-33-0) in the role [lit-](#page-33-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide *Note* This meta-class represents a textual parameter on the "value" side of the target-configuration.

<span id="page-47-3"></span>value VerbatimString 0..1 attr This attribute represents the value of the textual

*[Value](#page-30-4)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

side" inherit from abstract base-class [ApmcReferenceValue](#page-31-0).

ApmcIndexableValue + index: PositiveInteger [0..1]

ApmcAbstractValue Identifiable ApmcContainerValue

> «atpSplitable» +element 0..\*

ApmcContainerReferenceValue

+value 0..1

ApmcAbstractValue Identifiable

+definition 0..1

**Figure 4.4: Overview of the manifest reference values**

48 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

ApmcContainerElementValue

*Base ARObject*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*, *[ApmcIndexableValue](#page-45-2)*, *[ApmcParameter](#page-30-4)*

**Table 4.19: ApmcTextualParamValue**

As depicted in Figure [4.4,](#page-47-4) all meta-classes that implement references on the "value

parameter.

**Tags:** atp.Status=candidate

ApmcReferenceValue

{redefines definition}

<span id="page-47-4"></span>ApmcAbstractReferenceValue ApmcAbstractInstanceReferenceValue

ApmcContainerElementDef

ApmcReferenceDef

ApmcAbstractDefinition ApmcConfigurationElementDef ApmcDefinitionElement

**an enumeration-style parameter**

*Class* **ApmcTextualParamValue**

*Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

«atpSplitable» +container 0..\*

<span id="page-47-0"></span>**4.2.2 Reference**

<span id="page-47-1"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Status:* DRAFT *Imposition time:* IT\_CfgFc

[eral](#page-33-1).c

<span id="page-48-3"></span>**[AP\_TPS\_APMC\_01037] Semantics of meta-class [ApmcContainerReference-](#page-48-0)**

dMeta-class [ApmcContainerReferenceValue](#page-48-0) provides the ability to refer to an-

The target of this reference is required to exist in the scope of the M1 model, but does not necessarily have to be owned by the same [ApmcFunctionalClusterValue](#page-28-0) that also owns the [ApmcContainerValue](#page-29-1) in which said [ApmcContainerReference-](#page-48-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide

value [ApmcContainerValue](#page-29-1) 0..1 ref This referencce identifies the target container.

<span id="page-48-2"></span>**[AP\_TPS\_APMC\_01028] Semantics of [ApmcAbstractReferenceValue](#page-49-0)**

the creation of a **flat** reference to an element of the M2 design model.

<span id="page-48-1"></span>«atpUriDef» +value 0..1

*Base ARObject*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*, *[ApmcIndexableValue](#page-45-2)*, *[ApmcReference](#page-31-0)*

**Table 4.20: ApmcContainerReferenceValue**

dAbstract meta-class [ApmcAbstractReferenceValue](#page-49-0) is used as a base class for

In other words, all subclasses of [ApmcAbstractReferenceValue](#page-49-0) are used to establish a reference from the configuration model to the design model on the "value

The modeling of [ApmcAbstractReferenceValue](#page-49-0) and its sub-classes is sketched in

Referrable

+value 0..1 +value 0..1

«atpUriDef»

ApmcForeignReferenceValue

ApmcUpstreamDocForeignReferenceValue ApmcUriForeignReferenceValue

**Figure 4.5: Overview of the manifest foreign reference values**

49 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

ApmcReferenceValue ApmcAbstractReferenceValue

**Tags:** atp.Status=candidate

*Note* This meta-class represents a reference to another container of the target-configuration.

*[Value](#page-31-0)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

**[Value](#page-48-0)**

*Status:* DRAFT

other [ApmcContainerValue](#page-29-1).

*Class* **ApmcContainerReferenceValue**

*Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

<span id="page-48-0"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

[Value](#page-48-0) is aggregated.c

*Status:* DRAFT

side".c

Figure [4.5.](#page-48-1)

exists outside the target-configuration, i.e. in the design

*Class ApmcAbstractReferenceValue* (abstract)

<span id="page-49-0"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

[Value](#page-50-0) *Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

*Class* **ApmcForeignReferenceValue**

*Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

<span id="page-49-1"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

**[Value](#page-49-1)**

**[Value](#page-50-0)**

*Status:* DRAFT

*Status:* DRAFT

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide *Note* This abstract meta-class represents the ability to establish a flat (as opposed to an instanceRef) reference to model elements out of the context of target-configuration.

*Base ARObject*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*, *[ApmcIndexableValue](#page-45-2)*, *[ApmcReference](#page-31-0)*

*Subclasses* [ApmcForeignReferenceValue,](#page-49-1) [ApmcUpstreamDocForeignReferenceValue,](#page-51-1) [ApmcUriForeignReference](#page-50-0)

**Table 4.21: ApmcAbstractReferenceValue**

<span id="page-49-3"></span>**[AP\_TPS\_APMC\_01029] Semantics of meta-class [ApmcForeignReference-](#page-49-1)**

dMeta-class [ApmcForeignReferenceValue](#page-49-1) provides the ability to refer to a re-

The target of this reference is required to exist in the scope of the M2 model.c

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide *Note* This meta-class represents the ability to establish a flat (as opposed to an instanceRef) reference to model elements out of the context of target-configuration, i.e. in the design model.

*Base ARObject*, *[ApmcAbstractReferenceValue](#page-49-0)*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*, *[Apmc](#page-45-2) [IndexableValue](#page-45-2)*, *[ApmcReferenceValue](#page-31-0)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

<span id="page-49-2"></span>value [Referrable](#page-67-0) 0..1 ref This reference identifies the target model element that

**Table 4.22: ApmcForeignReferenceValue**

<span id="page-49-4"></span>**[AP\_TPS\_APMC\_01030] Semantics of meta-class [ApmcUriForeignReference-](#page-50-0)**

dMeta-class [ApmcUriForeignReferenceValue](#page-50-0) provides the ability to refer to a re-

The target of this reference is **not** required to exist in the scope of the M2 model. If the target does not exist, then the existence of the reference is taken as an identifying

50 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

ferrable element of the M2 model by means of the attribute [value](#page-49-2).

model.

**Tags:** atp.Status=candidate

*[Value](#page-31-0)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

ferrable element of the M2 model by means of the attribute [value](#page-49-2).

exists outside the target-configuration, i.e. in the design

The referenced model element does not need to exist in the current model scope. The reference itself carries a semantics of being an identifying factor, even without the

characteristic of the [ApmcContainerValue](#page-29-1) that owns the [ApmcUriForeignRefer-](#page-50-0)

<span id="page-50-0"></span>The referenced model element does not need to exist in the current model scope. The reference itself

model.

target element to exist. **Stereotypes:** atpUriDef **Tags:** atp.Status=candidate

carries a semantics of being an identifying factor, even without the target element to exist.

*Base ARObject*, *[ApmcAbstractReferenceValue](#page-49-0)*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*, *[Apmc](#page-45-2) [IndexableValue](#page-45-2)*, *[ApmcReferenceValue](#page-31-0)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

value [Referrable](#page-67-0) 0..1 ref This reference identifies the target model element that

**Table 4.23: ApmcUriForeignReferenceValue**

<span id="page-50-1"></span>**[AP\_TPS\_APMC\_01031] Semantics of meta-class [ApmcUpstreamDocForeign-](#page-51-1)**

dThe purpose of the [ApmcUpstreamDocForeignReferenceValue](#page-51-1) is to establish a **flat** reference to a **model element in the design domain from which the enclosing**

The existence of [ApmcUpstreamDocForeignReferenceValue](#page-51-1) is considered as

In contrast to [ApmcForeignReferenceDef](#page-40-0) and [ApmcUriForeignReferenceDef](#page-41-1), the [ApmcUpstreamDocForeignReferenceValue](#page-51-1) does not carry relevant model semantics and serves only as a protocol of how the enclosing container came into exis-

51 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide *Note* This meta-class represents the ability to establish a flat (as opposed to an instanceRef) reference to model elements out of the context of target-configuration, i.e. in the design model.

[enceValue](#page-50-0).c

**[ReferenceValue](#page-51-1)**

*Status:* DRAFT

pure meta-data.

tence.c

*Class* **ApmcUriForeignReferenceValue**

*Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

**container was created by derivation**.

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

<span id="page-51-1"></span>exists outside the target-configuration, i.e. in the design

*Class* **ApmcUpstreamDocForeignReferenceValue**

of the owner of the reference.

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Class ApmcAbstractInstanceReferenceValue* (abstract)

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

[Value](#page-53-0) *Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

*Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

**[Value](#page-51-0)**

*Status:* DRAFT

the "value side".c

sketched in Figure [4.6.](#page-52-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide *Note* This meta-class represents the ability to establish a flat (as opposed to an instanceRef) reference to

This reference does not carry semantics and is meant for documentation purposes only.

*Base ARObject*, *[ApmcAbstractReferenceValue](#page-49-0)*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*, *[Apmc](#page-45-2) [IndexableValue](#page-45-2)*, *[ApmcReferenceValue](#page-31-0)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

value [Referrable](#page-67-0) 0..1 ref This reference identifies the target model element that

**Table 4.24: ApmcUpstreamDocForeignReferenceValue**

<span id="page-51-2"></span>**[AP\_TPS\_APMC\_01032] Semantics of [ApmcAbstractInstanceReference-](#page-51-0)**

dAbstract meta-class [ApmcAbstractInstanceReferenceValue](#page-51-0) is used as a base class for the creation of a **structured** reference to an element of the M2 design model.

In other words, all subclasses of [ApmcAbstractInstanceReferenceValue](#page-51-0) are used to establish a reference from the configuration model to the design model on

The modeling of [ApmcAbstractInstanceReferenceValue](#page-51-0) and its sub-classes is

*Note* This abstract meta-class represents the ability to establish a instanceRef (as opposed to flat) reference to

*Base ARObject*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*, *[ApmcIndexableValue](#page-45-2)*, *[ApmcReference](#page-31-0)*

*Subclasses* [ApmcInstanceReferenceValue,](#page-52-1) [ApmcUpstreamDocInstanceReferenceValue,](#page-54-0) [ApmcUriInstanceReference](#page-53-0)

**Table 4.25: ApmcAbstractInstanceReferenceValue**

52 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide

<span id="page-51-0"></span>model elements out of the context of target-configuration.

*[Value](#page-31-0)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

model elements out of the context of target-configuration to the model element that sparked the existence

model.

**Stereotypes:** atpUriDef **Tags:** atp.Status=candidate

ApmcUriInstanceReferenceValue

Identifiable

«instanceRef,atpUriDef» +value 0..1

AtpFeature

ApmcUpstreamDocInstanceReferenceValue

«instanceRef,atpUriDef» +value 0..1

**Figure 4.6: Overview of the manifest instance reference values**

<span id="page-52-3"></span>**[AP\_TPS\_APMC\_01033] Semantics of meta-class [ApmcInstanceReference-](#page-52-1)**

dMeta-class [ApmcInstanceReferenceValue](#page-52-1) provides the ability to establish a **structured** reference to an [AtpFeature](#page-62-1) of the M2 model by means of the attribute

The target of this reference is required to exist in the scope of the M2 model.c

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide *Note* This meta-class represents the ability to establish a instanceRef (as opposed to flat) reference to model elements out of the context of target-configuration, i.e. in the design model.

*Base ARObject*, *[ApmcAbstractInstanceReferenceValue](#page-51-0)*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*,

<span id="page-52-2"></span>value [AtpFeature](#page-62-1) 0..1 iref This instanceRef identifies an AtpFeature outside of the

**Table 4.26: ApmcInstanceReferenceValue**

<span id="page-52-4"></span>**[AP\_TPS\_APMC\_01034] Semantics of meta-class [ApmcUriInstanceRefer-](#page-53-0)**

dMeta-class [ApmcUriInstanceReferenceValue](#page-53-0) provides the ability to establish a **structured** reference to an [AtpFeature](#page-62-1) of the M2 model by means of the attribute

The target of this reference is **not** required to exist in the scope of the M2 model. If the target does not exist, then the existence of the reference is taken as an identifying

53 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*[ApmcIndexableValue](#page-45-2)*, *[ApmcReferenceValue](#page-31-0)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

target-configuration. **Tags:** atp.Status=candidate

**InstanceRef implemented by:** [AnyInstanceRef](#page-61-2)

ApmcAbstractInstanceReferenceValue

ApmcReferenceValue

ApmcInstanceReferenceValue

*Class* **ApmcInstanceReferenceValue**

*Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

<span id="page-52-1"></span>**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

**[Value](#page-52-1)**

[value](#page-52-2).

**[enceValue](#page-53-0)**

[value](#page-52-2).

*Status:* DRAFT

*Status:* DRAFT

<span id="page-52-0"></span>«instanceRef» +value 0..1

target-configuration that sparked the existence of the

**InstanceRef implemented by:** [AnyInstanceRef](#page-61-2)

The referenced model element does not need to exist in the current model scope. The reference itself carries a semantics of being an identifying factor, even without the

characteristic of the [ApmcContainerValue](#page-29-1) that owns the [ApmcUriInstanceRef-](#page-53-0)

<span id="page-53-0"></span>The referenced model element does not need to exist in the current model scope. The reference itself

owner of the reference.

target element to exist. **Stereotypes:** atpUriDef **Tags:** atp.Status=candidate

carries a semantics of being an identifying factor, even without the target element to exist.

*[ApmcIndexableValue](#page-45-2)*, *[ApmcReferenceValue](#page-31-0)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

*Base ARObject*, *[ApmcAbstractInstanceReferenceValue](#page-51-0)*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*,

<span id="page-53-2"></span>value [AtpFeature](#page-62-1) 0..1 iref This instanceRef identifies an AtpFeature outside of the

**Table 4.27: ApmcUriInstanceReferenceValue**

<span id="page-53-1"></span>**[AP\_TPS\_APMC\_01035] Semantics of meta-class [ApmcUpstreamDocIn-](#page-54-0)**

dThe purpose of the [ApmcUpstreamDocInstanceReferenceValue](#page-54-0) is to establish a **structured** reference to a **model element in the design domain from which the**

The existence of [ApmcUpstreamDocInstanceReferenceValue](#page-54-0) is considered as

In contrast to [ApmcInstanceReferenceDef](#page-43-0) and [ApmcUriInstanceRefer](#page-44-1)[enceDef](#page-44-1), the [ApmcUpstreamDocInstanceReferenceValue](#page-54-0) does not carry relevant model semantics and serves only as a protocol of how the enclosing container

54 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide *Note* This meta-class represents the ability to establish a instanceRef (as opposed to flat) reference to model elements out of the context of target-configuration, i.e. in the design model.

[erenceValue](#page-53-0).c

*Class* **ApmcUriInstanceReferenceValue**

*Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

**[stanceReferenceValue](#page-54-0)**

*Status:* DRAFT

pure meta-data.

came into existence.c

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

**enclosing container was created by derivation**.

<span id="page-54-0"></span>target-configuration that sparked the existence of the

**InstanceRef implemented by:** [AnyInstanceRef](#page-61-2)

*Class* **ApmcUpstreamDocInstanceReferenceValue**

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

purposes only.

*Aggregated by* [ApmcContainerValue](#page-29-1)[.element](#page-29-5)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::AdaptivePlatformMachineConfiguration::ValueSide *Note* This meta-class represents the ability to establish a instanceRef (as opposed to flat) reference to model

*Base ARObject*, *[ApmcAbstractInstanceReferenceValue](#page-51-0)*, *[ApmcAbstractValue](#page-16-0)*, *[ApmcContainerElementValue](#page-30-2)*,

<span id="page-54-1"></span>value [AtpFeature](#page-62-1) 0..1 iref This instanceRef identifies an AtpFeature outside of the

**Table 4.28: ApmcUpstreamDocInstanceReferenceValue**

55 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*[ApmcIndexableValue](#page-45-2)*, *[ApmcReferenceValue](#page-31-0)*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

elements out of the context of target-configuration to the model element that sparked the existence of the owner of the reference. This reference does not carry semantics and is meant for documentation

> owner of the reference. **Stereotypes:** atpUriDef **Tags:** atp.Status=candidate

<span id="page-55-0"></span>**A Reference Material**

*Abbreviation Meaning*

ID Identifier

NV Non-Volatile

ROM Read-Only Memory SD Service Discovery SDG Special Data Group

SWC Software Component TLV Tag Length Value

VSA Variable Size Array

posed.

UDS Unified Diagnostic Services UML Unified Modeling Language URI Uniform Resource Identifier URL Uniform Resource Locator UUID Universally Unique Identifier

<span id="page-55-2"></span>**A.2 Imposition Times of Constraints**

ARXML AUTOSAR XML DM Diagnostic Manager

JSON JavaScript Object Notation NM Network Management

PHM Platform Health Management

POSIX Portable Operating System Interface

SOVD Service-Oriented Vehicle Diagnostics

SOME/IP Scalable service-Oriented MiddlewarE over IP

<span id="page-55-1"></span>**A.1 Terms and Abbreviations**

<span id="page-55-3"></span>APMC Adaptive Platform Machine Configuration

ISO International Standardization Organization

The main list of terms and abbreviations are defined in [\[4\]](#page-4-3). The following table contains the list of terms and abbreviations used in the scope of this document which are not already defined in [\[4\]](#page-4-3) along with the spelled-out meaning of each of the abbreviations.

**Table A.1: Terms and Abbreviations used in the scope of this Document**

The constraints formulated in this document have different *actual* imposition times which denote the steps in the workflow when the respective constraint has to be im-

56 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

The imposition times that are considered applicable in the scope of this document[1](#page-56-0) are

Please note that the imposition times are intentionally rendered as technical terms such that it is possible to link back from each constraint to the definition of the affected

This document has been created to apply primarily for the *AUTOSAR adaptive platform* and therefore the discussed imposition times also apply exclusively to the *AUTOSAR*

**Table A.2: Imposition Times considered in the scope of this document**

<span id="page-56-0"></span><sup>1</sup>Different imposition times may be defined in the context of other AUTOSAR standard documents

57 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

This imposition time denotes the step in the workflow, where the configuration of a functional cluster is considered complete such that the installation on a target platform can be started.

listed in Table [A.2.](#page-0-0)

*adaptive platform*.

**finished**

imposition time in Table [A.2.](#page-0-0)

**at the time when the configuration of the functional cluster is**

Imposition Time Description

<span id="page-57-0"></span>**B Examples**

There are no examples in this release.

58 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

<span id="page-58-0"></span>**C History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR R24-11**

[\[AP\\_TPS\\_APMC\\_01001\]](#page-17-4) Root element on the "definition side"

[\[AP\\_TPS\\_APMC\\_01007\]](#page-23-4) Semantics of a choice container [\[AP\\_TPS\\_APMC\\_01008\]](#page-24-4) Definition of configuration parameter

[\[AP\\_TPS\\_APMC\\_01010\]](#page-27-1) Root element on the "value side"

[\[AP\\_TPS\\_APMC\\_01011\]](#page-32-5) Definition of an enumeration-style parameter

[requiresIndex](#page-21-3)

[destination](#page-38-2)

[destinationType](#page-39-3) [\[AP\\_TPS\\_APMC\\_01018\]](#page-40-2) Semantics of [ApmcForeignReferenceDef](#page-40-0)

Semantics of meta-class

[destinationContext](#page-42-2)

[\[AP\\_TPS\\_APMC\\_01009\]](#page-25-2) Definition of reference

[\[AP\\_TPS\\_APMC\\_01002\]](#page-17-5) Semantics of [ApmcDefinitionCollection](#page-17-2)

[elementCreation](#page-18-5)

<span id="page-58-2"></span>**C.1.1 Added Specification Items in R24-11**

**Number Heading**

[\[AP\\_TPS\\_APMC\\_01004\]](#page-20-3)

[\[AP\\_TPS\\_APMC\\_01013\]](#page-21-4)

[\[AP\\_TPS\\_APMC\\_01015\]](#page-38-3)

[\[AP\\_TPS\\_APMC\\_01017\]](#page-39-4)

[\[AP\\_TPS\\_APMC\\_01020\]](#page-41-2)

[\[AP\\_TPS\\_APMC\\_01021\]](#page-42-4)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-58-1"></span>**C.1 Constraint and Specification Item History of this Document**

[\[AP\\_TPS\\_APMC\\_01000\]](#page-15-2) Abstract relation between the "value side" and the "definition side"

[\[AP\\_TPS\\_APMC\\_01005\]](#page-20-4) Semantics of attribute [ApmcConfigurationElementDef](#page-21-1).[origin](#page-21-2)

Semantics of attribute [ApmcDefinitionElement](#page-18-1)[.](#page-18-5)

Semantics of attribute [ApmcConfigurationElementDef](#page-21-1)[.](#page-21-3)

Semantics of reference [ApmcContainerReferenceDef](#page-38-1)[.](#page-38-2)

Semantics of attribute [ApmcAbstractForeignReferenceDef](#page-39-1)[.](#page-39-3)

Semantics of attribute [ApmcAbstractInstanceReferenceDef](#page-42-1)[.](#page-42-2)

[\[AP\\_TPS\\_APMC\\_01003\]](#page-18-7) Specification of element multiplicity on the "definition side"

[\[AP\\_TPS\\_APMC\\_01006\]](#page-22-2) Grouping of configuration items on the level of a container

[\[AP\\_TPS\\_APMC\\_01012\]](#page-33-3) Definition of default value for enumeration-style parameter

[\[AP\\_TPS\\_APMC\\_01014\]](#page-37-2) Semantics of meta-class [ApmcContainerReferenceDef](#page-38-1)

[\[AP\\_TPS\\_APMC\\_01019\]](#page-40-3) Semantics of meta-class [ApmcUriForeignReferenceDef](#page-41-1)

[\[AP\\_TPS\\_APMC\\_01016\]](#page-38-4) Semantics of meta-class [ApmcChoiceContainerReferenceDef](#page-38-0)

[ApmcUpstreamDocForeignReferenceDef](#page-41-0)

5

59 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

4

[ApmcUpstreamDocInstanceReferenceValue](#page-54-0)

[ApmcUpstreamDocForeignReferenceValue](#page-51-1)

[ApmcUpstreamDocInstanceReferenceValue](#page-54-0)

[\[AP\\_TPS\\_APMC\\_01024\]](#page-43-3) Semantics of meta-class [ApmcUriInstanceReferenceDef](#page-44-1)

[destinationType](#page-42-3) [\[AP\\_TPS\\_APMC\\_01023\]](#page-43-2) Semantics of [ApmcInstanceReferenceDef](#page-43-0)

Semantics of meta-class

[\[AP\\_TPS\\_APMC\\_01026\]](#page-45-3) Semantics of attribute [ApmcIndexableValue](#page-45-2).[index](#page-46-4)

Semantics of meta-class

Semantics of meta-class

[\[AP\\_TPS\\_APMC\\_01036\]](#page-28-4) Semantics of [ApmcValueCollection](#page-28-1)

<span id="page-59-0"></span>**C.1.2 Changed Specification Items in R24-11**

<span id="page-59-1"></span>**C.1.3 Deleted Specification Items in R24-11**

[\[AP\\_TPS\\_APMC\\_01038\]](#page-14-2) [ApmcFunctionalClusterDef](#page-17-1) categories

[\[AP\\_TPS\\_APMC\\_01029\]](#page-49-3) Semantics of meta-class [ApmcForeignReferenceValue](#page-49-1) [\[AP\\_TPS\\_APMC\\_01030\]](#page-49-4) Semantics of meta-class [ApmcUriForeignReferenceValue](#page-50-0)

[\[AP\\_TPS\\_APMC\\_01032\]](#page-51-2) Semantics of [ApmcAbstractInstanceReferenceValue](#page-51-0) [\[AP\\_TPS\\_APMC\\_01033\]](#page-52-3) Semantics of meta-class [ApmcInstanceReferenceValue](#page-52-1) [\[AP\\_TPS\\_APMC\\_01034\]](#page-52-4) Semantics of meta-class [ApmcUriInstanceReferenceValue](#page-53-0)

[\[AP\\_TPS\\_APMC\\_01037\]](#page-48-3) Semantics of meta-class [ApmcContainerReferenceValue](#page-48-0)

**Table C.1: Added Specification Items in R24-11**

60 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

[\[AP\\_TPS\\_APMC\\_01027\]](#page-45-4) Gaps in the value range of an ordered collection [\[AP\\_TPS\\_APMC\\_01028\]](#page-48-2) Semantics of [ApmcAbstractReferenceValue](#page-49-0)

Semantics of attribute [ApmcAbstractInstanceReferenceDef](#page-42-1)[.](#page-42-3)

**Number Heading**

[\[AP\\_TPS\\_APMC\\_01022\]](#page-42-5)

[\[AP\\_TPS\\_APMC\\_01025\]](#page-44-2)

[\[AP\\_TPS\\_APMC\\_01031\]](#page-50-1)

[\[AP\\_TPS\\_APMC\\_01035\]](#page-53-1)

none

none

<span id="page-60-0"></span>**C.1.4 Added Constraints in R24-11**

[\[constr\\_10579\]](#page-16-3) Existence of [definition](#page-16-1)

<span id="page-60-1"></span>**C.1.5 Changed Constraints in R24-11**

<span id="page-60-2"></span>**C.1.6 Deleted Constraints in R24-11**

boolean-style parameter

enumeration-style parameter [\[constr\\_9322\]](#page-14-3) [ApmcFunctionalClusterDef](#page-17-1) category restriction

Restriction regarding the value of [ApmcDefinitionElement](#page-18-1)[.](#page-18-2)

[\[constr\\_10581\]](#page-26-2) Existence of reference in the role [ApmcFunctionalClusterValue](#page-28-0).[definition](#page-29-2)

[\[constr\\_10583\]](#page-27-3) Existence of reference in the role [ApmcContainerElementValue](#page-30-2).[definition](#page-30-3)

Allowed [value](#page-46-5) for a [ApmcNumericalParamValue](#page-46-2) that implements an

Allowed [value](#page-47-3) for a [ApmcTextualParamValue](#page-47-1) that implements an

**Table C.2: Added Constraints in R24-11**

61 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

[\[constr\\_10582\]](#page-27-2) Existence of reference in the role [ApmcContainerValue](#page-29-1).[definition](#page-29-3)

[lowerMultiplicity](#page-18-2) vs. [ApmcDefinitionElement](#page-18-1).[lowerMultiplicity](#page-18-2)

**Number Heading**

[\[constr\\_10580\]](#page-19-2)

[\[constr\\_10584\]](#page-46-3)

[\[constr\\_10585\]](#page-47-2)

none

none

<span id="page-61-0"></span>**D Mentioned Class Tables**

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-61-1"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

*Class* **AUTOSAR**

*Base ARObject*

*Class* **AnyInstanceRef**

*Base ARObject*, *AtpInstanceRef*

*Attribute Type Mult. Kind Note*

fileInfo Comment

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

<span id="page-61-2"></span>**Table D.1: AUTOSAR**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::AnyInstanceRef

instance ref. Refer to the superclass notes for more details.

*Note* Describes a reference to any instance in an AUTOSAR model. This is the most generic form of an

*Aggregated by* [ApmcInstanceReferenceValue.](#page-52-1)[value,](#page-52-2) [ApmcUpstreamDocInstanceReferenceValue](#page-54-0)[.value,](#page-54-1) [ApmcUri](#page-53-0)

base AtpClassifier 1 ref This is the base from which navigation path begins.

5

62 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

**Tags:**

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

[InstanceReferenceValue.](#page-53-0)[value,](#page-53-2) Collection.collectedInstance, Collection.sourceInstance, Documentation Context.feature, EcucInstanceReferenceValue.value, FlatInstanceDescriptor.ecuExtractReference, Flat InstanceDescriptor.upstreamReference, RptContainer.byPassPoint, RptHook.rptArHook, SecurityEvent ReportInstanceValue.object, ViewMap.firstElementInstance, ViewMap.secondElementInstance

**Stereotypes:** atpDerived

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

4

<span id="page-62-1"></span>**Table D.2: AnyInstanceRef**

*Note* Features are properties via which a classifier classifies instances. Or: a classifier has features and every

<span id="page-62-0"></span>**Table D.3: AtpFeature**

*Note* ECUInstances are used to define the ECUs used in the topology. The type of the ECU is defined by a

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *Packageable*

\* ref With this reference it is possible to identify which

Group.variationPoint.shortLabel vh.latestBindingTime=postBuild

**Tags:**

PdurIPduGroup \* ref With this reference it is possible to identify which PduR

Boolean 0..1 attr If this parameter is available and set to true, then all

clientIdRange ClientIdRange 0..1 aggr Restriction of the Client Identifier for this Ecu to an

5

63 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

Connector/ ECU.

applicable for which ECUInstance. **Stereotypes:** atpSplitable; atpVariation

ConsumedProvidedServiceInstanceGroups are

atp.Splitkey=associatedConsumedProvidedService InstanceGroup.consumedProvidedServiceInstanceGroup,

IPdu Groups are applicable for which Communication

available channels will be woken up as soon as at least one channel wakeup occurs. If PNCs are configured, then all PNCs will be requested upon a channel wakeup.

allowed range of numerical values. The Client Identifier of the transaction handle is generated by the client RTE for

inter-Ecu Client/Server communication.

associatedConsumedProvidedServiceInstance

target [AtpFeature](#page-62-1) 1 ref This is the target of the instance ref.

*Package* M2::AUTOSARTemplates::GenericStructure::AbstractStructure

M0 instance of it will have those features. *Base ARObject*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0) Subclasses AtpPrototype*, *AtpStructureElement*, PhmCheckpoint

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

**Tags:** atp.recommendedPackage=EcuInstances

reference to an ECU specified with the ECU resource description.

*Attribute Type Mult. Kind Note* – – – – –

*Element*, *[Referrable](#page-67-0)*

ConsumedProvided ServiceInstanceGroup

*Attribute Type Mult. Kind Note*

[AtpFeature](#page-62-1) \* ref This is one step in the navigation path specified by the instance ref.

*Class* **AnyInstanceRef**

*Class AtpFeature* (abstract)

*Aggregated by AtpClassifier*.atpFeature

*Class* **EcuInstance**

*Aggregated by* ARPackage.element

associated Consumed Provided ServiceInstance Group

associatedPdur IPduGroup

channel Synchronous Wakeup

contextElement (ordered)

4

firewallRule StateDependentFirewall \* ref Firewall rules defined in the context of an EcuInstance.

pncNmRequest Boolean 0..1 attr Defines if this EcuInstance shall request Nm on all its

pnResetTime TimeValue 0..1 attr Specifies the runtime of the reset timer in seconds. This

**Table D.4: EcuInstance**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

64 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractFunctionalClusterDesign*,

<span id="page-63-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractImplementationDataTypeElement*, *AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstance Filter*, *AbstractServiceInstance*, *AbstractSignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternal Behavior, ApApplicationEndpoint, *[ApmcAbstractDefinition](#page-16-2)*, *[ApmcConfigurationElementDef](#page-21-1)*, *[Apmc](#page-30-2) [ContainerElementValue](#page-30-2)*, [ApmcContainerValue,](#page-29-1) [ApmcEnumerationLiteralDef,](#page-34-3) ApplicationEndpoint, ApplicationError, AppliedStandard, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *[AtpFeature](#page-62-1)*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoKeySlotDesign, CryptoKeySlotUsageDesign, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DdsDomainRange, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DiagnosticSovd MethodPrimitive, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp LogicalAddress, DoIpNetworkConfigurationDesign, DoIpRoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, Ethernet 5

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

\* aggr CommunicationControllers of the ECU.

**Tags:**

**Tags:**

TimeValue 0..1 attr Time in seconds the PNC state machine shall wait in

Boolean 0..1 attr If this parameter is available and set to true then all

Point.shortLabel

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Controller.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr All channels controlled by a single controller.

vh.latestBindingTime=postBuild

**Tags:** atp.Status=candidate

each time a PNC is requested.

PNC\_PREPARE\_SLEEP.

and in the ERA.

atp.Splitkey=commController.shortName, comm

atp.Splitkey=connector.shortName, connector.variation

PhysicalChannels which have Nm variant set to FULL

available PNCs will be woken up as soon as a channel wakeup occurs. This is ensured by adding all PNCs to all channel wakeup sources during upstream mapping.

reset time is valid for the reset of PN requests in the EIRA

*Class* **EcuInstance** commController Communication

connector Communication

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

pncPrepare SleepTimer

pnc Synchronous Wakeup

Controller

Connector

4

4 WakeupSleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForget MethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global Supervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBus Part*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, Method Mapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm*

*Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSwComposition Prototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecution Context, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronous TrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSync Accuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, Timing ModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, UcmStep, VariableAccess,

VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-64-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

5

65 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

0..1 aggr This represents a general but brief (one paragraph)

*Attribute Type Mult. Kind Note*

desc MultiLanguageOverview Paragraph

*Class Identifiable* (abstract)

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

of a given Machine with respect to the launching and

variables that shall be added to the environment defined

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

DocumentationBlock.

**Tags:** xml.sequenceOffset=-30

4

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-65-0"></span>**Table D.5: Identifiable**

*[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-67-0)*, *UploadableDeployment*

EnterExitTimeout 0..1 aggr This aggregation defines a default timeout in the context

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

implementing.

enclosing machine.

termination of applications.

**Stereotypes:** atpSplitable

are running on the machine. **Stereotypes:** atpSplitable

on the level of the enclosing Machine.

**Tags:** atp.Splitkey=environmentVariable

\* aggr Configuration of Adaptive Autosar module instances that

**Tags:** atp.Splitkey=moduleInstantiation.shortName

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SubSystemDesign::MachineManifest

*Base ARElement*, *ARObject*, *AtpClassifier*, *[AtpFeature](#page-62-1)*, *AtpStructureElement*, *CollectableElement*,

machineDesign MachineDesign 0..1 ref Reference to the MachineDesign this Machine is

processor Processor \* aggr This represents the collection of processors owned by the

5

66 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*Note* Machine that represents an Adaptive Autosar Software Stack. **Tags:** atp.recommendedPackage=Machines

*Element*, *UploadablePackageElement*

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> AdaptiveModule Instantiation

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

*Class* **Machine**

default Application Timeout

module Instantiation

environment Variable

\* aggr Target-configuration of secure communication protocol configuration settings to crypto module entities.

**Tags:** atp.Splitkey=secureCommunication

0..1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

**Stereotypes:** atpSplitable

Deployment.shortName

4

<span id="page-66-0"></span>**Table D.6: Machine**

*Base ARObject*, *AtpBlueprintable*, *[AtpFeature](#page-62-1)*, *AtpPrototype*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *[Referrable](#page-67-0)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ProcessDesign

**Tags:** atp.recommendedPackage=ProcessDesigns

<span id="page-66-1"></span>**Table D.7: PortPrototype**

*Note* This meta-class has the ability to stand in for a Process at the time when the Process does not yet exist.

5

67 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-63-0)*, *MultilanguageReferrable*, *Packageable*

But its future existence already needs to be considered during design phase and for that a dedicated

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

*Class* **Machine**

SecureCommunication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

Deployment

TrustedPlatform ExecutableLaunch BehaviorEnum

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

model element is required..

*Element*, *[Referrable](#page-67-0)*

*Class* **ProcessDesign**

*Aggregated by* ARPackage.element

Annotation

IoHwAbstractionServer

*Class PortPrototype* (abstract)

secure Communication Deployment

trustedPlatform Executable LaunchBehavior

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

triggerPort Annotation

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

4

executable Executable \* ref Reference to executable that is executed in the process. **Table D.8: ProcessDesign**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-67-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-67-0"></span>VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table D.9: Referrable**

68 of 68 Document ID 1112: AUTOSAR\_AP\_TPS\_MachineConfiguration

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Class* **ProcessDesign**

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*