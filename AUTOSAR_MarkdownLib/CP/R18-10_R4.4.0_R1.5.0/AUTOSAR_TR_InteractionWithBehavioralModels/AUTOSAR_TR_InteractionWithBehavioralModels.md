Marked the specification as obsolete

TOSAR\_TR\_Methodology.pdf cor-

Long name of document changed

Editorial changes

Reference to AU-

Editorial changes

Finalized for Release 4.1

Legal disclaimer revised

Legal disclaimer revised

Document meta information extend-

Small layout adaptations made

 "Advice for users" revised "Revision Information" added

Add figures

ed

rected

1 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**Document Title** Interaction with Behavioral

Models

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

Administration

Administration

**Document Identification No** 205

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

Legal disclaimer revised

Initial release

2 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

28.11.2006 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

3 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

4 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

5 [Requirements for the Interaction of SW-C descriptions with Behavior Models.](#page-36-0) 37

5.1 [Conversion SW-C and Behavior Models](#page-36-1) .................................................... 37 5.1.1 [Tasks of the Converter.............................................................................37](#page-36-2) 5.1.2 [Directions of the Conversion....................................................................38](#page-37-0) 5.1.3 Round-trip Issue –Type concept [..............................................................38](#page-37-1) 5.1.4 [Generation of the Software Component Environment by the Converter](#page-39-0) ..40 5.2 [Creation of functional behavior models](#page-39-1) ...................................................... 40 5.2.1 [\[TR\\_ATBM\\_00001\] Creation of functional behavior model frames](#page-40-0) ..........41

1 Introduction [........................................................................................................](#page-5-0) 6

2 [Requirements Tracing......................................................................................](#page-10-0) 11

3 [Use-Cases for Behavior Modeling within AUTOSAR](#page-11-0) ....................................... 12

4 [Parts of the AUTOSAR Meta Model Relevant for Behavior Modeling](#page-15-0) .............. 16

4.1 [Introduction.................................................................................................](#page-15-1) 16 4.1.1 [Separation of Feature Categories of the Software Component](#page-15-2) 

4.1.2 Modeling Distributed Systems [.................................................................18](#page-17-0) 4.2 [Software Components................................................................................](#page-17-1) 18 4.2.1 [Atomic Software Component and Ports](#page-17-2) ...................................................18 4.2.2 [Interface...................................................................................................19](#page-18-0) 4.2.3 [Sensors and Actuators.............................................................................21](#page-20-0) 4.2.4 [Composition.............................................................................................22](#page-21-0) 4.2.5 [Datatypes.................................................................................................23](#page-22-0) 4.2.6 [Constants.................................................................................................24](#page-23-0) 4.2.7 Sender Receiver Annotation [....................................................................25](#page-24-0) 4.2.8 Services [...................................................................................................27](#page-26-0) 4.2.9 [Runnable Entities.....................................................................................28](#page-27-0) 4.2.10 Inter Runnable Communication [...............................................................29](#page-28-0) 4.3 [Software Component Environment.............................................................](#page-29-0) 30 4.3.1 ComSpec [.................................................................................................30](#page-29-1) 4.3.2 [RTEEvents...............................................................................................34](#page-33-0) 4.3.3 [Execution Constraints..............................................................................35](#page-34-0) 4.3.4 Services [...................................................................................................36](#page-35-0)

[Template..................................................................................................16](#page-15-2)

3.1 [Behavior Modeling of Software Components](#page-11-1) ............................................. 12 3.2 [Software Component Description to Behavior Model](#page-11-2) ................................. 12 3.2.1 [Atomic Software Component to Behavior Model](#page-12-0) .....................................13 3.2.2 [Several atomic Software Components to Behavior Model](#page-12-1) .......................13 3.3 [Behavior model to Software Component Description](#page-13-0) ................................. 14 3.3.1 [AUTOSAR conform Behavior Model to Software Component](#page-13-1) .................14 3.3.2 [Legacy Behavior Model to Software Component.....................................14](#page-13-2) 3.4 Combined Use-cases [.................................................................................](#page-14-0) 15 3.4.1 [Behavior Authoring within BMTs..............................................................15](#page-14-1)

1.1 [Aspects of AUTOSAR Authoring Tools \(non-normative\)](#page-5-1) .............................. 6 1.2 [Origins and Goals \(non-normative\)...............................................................](#page-8-0) 9 1.3 [Terminology..................................................................................................](#page-8-1) 9

**Table of Contents**

5.2.2 [\[TR\\_ATBM\\_00005\] Update of functional behavior model frames](#page-41-0) ............42 5.3 [Conversion of Software Components](#page-41-1) ......................................................... 42 5.3.1 [\[TR\\_ATBM\\_00003\] Creation of behavior model frames of an atomic](#page-42-0) 

5.3.2 [\[TR\\_ATBM\\_00030\] Creation of behavior model frames of a selection of](#page-43-0) 

5.4.2 [\[TR\\_ATBM\\_00032\] Update of interface description of software](#page-45-2) 

5.5 [Creation of the Software Component Environment](#page-50-0) .................................... 51 5.5.1 [\[TR\\_ATBM\\_00025\] Creation of the Software Component Environment](#page-50-1) 

6 Appendix [..........................................................................................................](#page-51-0) 52

6.1 References [.................................................................................................](#page-51-1) 52 6.1.1 Normative References [.............................................................................52](#page-51-2) 6.1.2 [Normative References to External Documents](#page-52-0) ........................................53

5.4.3 [Legacy Models.........................................................................................47](#page-46-0) 5.4.4 [AUTOSAR conform behavior models](#page-48-0) ......................................................49 5.4.5 [\[TR\\_ATBM\\_00031\] Creation of runnable description from an](#page-49-0) 

5.3.3 [\[TR\\_ATBM\\_00004\] Creation of a hierarchical model frame structure......45](#page-44-0) 5.4 [Creation of software component descriptions.............................................](#page-45-0) 46 5.4.1 [\[TR\\_ATBM\\_00002\] Creation of interface description of software](#page-45-1) 

[software component.................................................................................43](#page-42-0)

atomic software components [...................................................................44](#page-43-0)

components [.............................................................................................46](#page-45-1)

components [.............................................................................................46](#page-45-2)

AUTOSAR conform behavior model [........................................................50](#page-49-0)

[Model.......................................................................................................51](#page-50-1)

5 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

6 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

In the domain of automotive electronics, the development of control functions is increasingly determined by design methods based on mathematical models – usually called "model based design". Mathematical models are formal descriptions and are thus associated with various advantages. They improve the expressiveness of function designs, the degree of automation of single development steps, the quality of development results and much more. Tools supporting this approach have become commonplace in automotive industry and should therefore be considered in the

This document provides general use cases and requirements for mapping AUTOSAR modeling elements to functional behavior models and vice versa. The specifications are independent of particular functional behavior modeling tools. Tool specific instan-

This specification is obsolete and will be removed from the standard in an upcoming

The AUTOSAR methodology document [\[2\]](#page-51-3) describes the major steps of a development of system with AUTOSAR: from the system level to the generation of an ECU executable. It describes the dependencies of work-products and activities. Each au-

The term *AUTOSAR authoring tool* refers to all tools that support the activities of interpretation, modification and creation of AUTOSAR models which describe a system

In particular, AUTOSAR authoring tools are required to be able to interpret, create or modify AUTOSAR XML descriptions (i.e. the XML representation of AUTOSAR mod-

[Figure 1](#page-6-0) sketches the descriptions that can be maintained by AUTOSAR authoring tools within the AUTOSAR methodology (for a detailed description of the notation see [\[2\]\)](#page-51-3). According to the AUTOSAR methodology, the System Configuration Input consists of models describing software-components, ECU hardware and some system

The formal description of AUTOSAR software-components does not include a complete formal description of the behavior of the software-component. The latter is intentionally left to dedicate Behavior Modeling Tools (BMT). It is therefore necessary to bridge the gap between a software-component model and the corresponding be-

**1.1 Aspects of AUTOSAR Authoring Tools (non-normative)**

tiations are addressed in further AUTOSAR deliverables.

thoring tool can support one or more activities.

Software-Component Template [\[3\],](#page-51-4)

ECU Resource Template [\[4\],](#page-51-5)

and System Template [\[5\].](#page-51-6)

<span id="page-5-0"></span>**1 Introduction**

scope of AUTOSAR.

as defined in e.g. the

els, see [\[14\]\)](#page-52-1).

constraints.

<span id="page-5-1"></span>release.

> The activity "Configure System" can be performed manually within an authoring tool. Therefore it can be regarded as a manual System Configuration Tool

> > **.XML**

**System Configuration Description : System**

7 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-6-0"></span>**Figure 1: Descriptions which can be created and modified by AUTOSAR authoring tools**

**AUTOSAR System Configuration Tool**

**Configure System**

A further aspect of AUTOSAR authoring tools is the configuration of the System that (as sketched in [Figure 1\)](#page-6-0) produces the System Configuration Description as an output. Please note that this task can be carried out manually or (to some extent) auto-

havior model created by a particular BMT. This task is carried out by the "Coupling

**Translation of Behavioral Model into SW-C Description**

Tool" mentioned in [Figure 1.](#page-6-0)

**Translation of SW-C Description into Behavioral Model** 

**Coupling Tool**

**Behavioral Model**

**.XML**

**System Configuration Input :System**

covered by AUTOSAR authoring tools

matically.

> Requirements

> Requirements

Graphical Notation

8 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

of software component descriptions with behavior models are derived.

**Figure 2: Aspects of AUTOSAR authoring tools**

<span id="page-7-0"></span>Definition Interoperability

AUTOSAR Authoring Tools

The description of AUTOSAR authoring tools covers several important aspects as depicted in [Figure 2.](#page-7-0) Please note that the description of all these aspects results in

Each aspect as depicted in [Figure 2](#page-7-0) is described in a separate AUTOSAR document. In other words: beyond the scope of this document at hand, a separate discussion of specific aspects of AUTOSAR authoring tools (as depicted in [Figure 2\)](#page-7-0) is available (in

 **Specification of Feature Definition of Authoring Tools [\[11\]](#page-51-7)** The document gives a recommendation for a stepwise implementation of the overall AUTOSAR concept with respect to the interchange descriptions, namely the Software-Component Template, the ECU Resource Template and the System Template. As the basis for a first implementation, a subset (corresponding to the definition of features) of the AUTOSAR templates mentioned above for a first im-

This document emphasizes on issues that might come up when exchanging AU-TOSAR models between different tools. After describing some basic concepts of data exchange this document sketches strategies on how these issues can be resolved. Requirements on AUTOSAR authoring tools for ensuring interoperability

The document "AUTOSAR Interaction with Behavioral Models" lists use-cases for behavior modeling within AUTOSAR. Parts of the AUTOSAR meta model which are relevant for behavior modeling are identified. Requirements for the interaction

the formulation of requirements on AUTOSAR authoring tools.

plementation of AUTOSAR authoring tools is defined.

**Interaction with Behavioral Models (this document)**

**Interoperability of Authoring Tools [\[12\]](#page-51-8)**

are defined.

Behavior Modeling Tools

Feature

a separate document for each aspect):

Requirements

Requirements

9 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**Specification of Graphical Notation [\[13\]](#page-52-2)**

**1.2 Origins and Goals (non-normative)**

proach of the AUTOSAR methodology.

be orthogonal to this document structure.

<span id="page-8-1"></span>**1.3 Terminology**

possible.

of AUTOSAR authoring tools.

The "Graphical Notation" document defines the graphical AUTOSAR notation for AUTOSAR authoring tools. For example, the document provides a comprehensive schema for graphically modeling CompositionTypes. The graphical notation should be used as a guideline for implementing AUTOSAR authoring tools.

It is advised to read all of these documents in order to understand the overall concept

Please note that other tasks within the AUTOSAR concept, for example the creation

Automotive developers are used to the so-called model based design of control functions and plant models. There are sophisticated tools that support the development of functional behavior models using simulation, automatic code generation and validation methods. Thus, model based design complements the structural design ap-

The distinction between model based and structural design, however, is not always clear. These design approaches may overlap regarding the capabilities of the used models and their supporting tools. In order to have the deliverables as introduced in section [1.1](#page-5-1) consistent and free of redundant information, this deliverable mainly addresses use cases and requirements for mapping of AUTOSAR elements to functional behavior models and vice versa. Requirements that are related to authoring tools have been collected in [\[11\],](#page-51-7) including e.g. requirements that would be fulfilled by a functional behavior modeling tool used as an authoring tool to edit a functional behavior model according to the AUTOSAR meta model. This distinction has been considered for editorial issues. The descriptions of real uses cases, however, might

Reasoning about "interaction with behavior models" shows that this interaction is neither obvious nor self-explanatory. The terms behavior and model are used both within AUTOSAR and by automotive function developers without being directly interchangeable. In this document, the terminology as defined in section [1.3](#page-8-1) will be used.

In this section the terminology as used throughout this document is defined. The definitions are to some extend specific for the scope of AUTOSAR and especially for this deliverable. Common use of these terms, however, is taken into account as far as

 An **Authoring Tool** is an AUTOSAR tool operating on any form of AUTOSAR models describing systems (software component, ECU hardware, network topology and system constraint descriptions). It is regarded to be a design entry tool for AUTOSAR descriptions according to the respective templates. Typical functions may include creating, retrieving, modifying, validating and storing such descriptions. An authoring tool may provide a tool specific language or notations for the design entry, typically used as the expressive language at the tool's user in-

<span id="page-8-0"></span>of an ECU Configuration, are not in the scope of AUTOSAR authoring tools.

terface. These languages might differ from those used for AUTOSAR standard description formats. E.g. a graphical behavior modeling tool could be used to edit a software component description using a behavior modeling language, stored as an XML file according to the software component template. Being an authoring

tool is thus more a dedicated role of a tool than a classification of a tool itself.

 **AUTOSAR Model** is a generic expression for any kind of representation of instances of the AUTOSAR meta model. It might be a set of files in a file system, an

 **AUTOSAR Tools** are software tools that may occur within the AUTOSAR methodology and support interpreting, processing and/or creating of AUTOSAR mod-

 **AUTOSAR Authoring Tools** are AUTOSAR tools operating on any form of AU-TOSAR models describing systems (software component, ECU hardware, net-

 **Behavior** is used in two major variants. On the one hand, behavior is used as an abbreviation for InternalBehavior – as part of a description of a software component template. On the other hand, behavior is a common control engineering term used to identify the functional input/output relation of a control design over time. Throughout this document the term behavior and combinations of this term like behavior models should be understood in this control engineering interpretation. To avoid any misunderstandings the term functional behavior will be

A **Behavior Model (BM)** is a specification or design model expressed in a func-

 A **Behavior Modeling Language (BML)** is a (often graphical) notation primarily used to capture a functional behavior specification or design of a function or system. Usually, a functional behavior modeling language is regarded to be executable, i.e. its semantics is sufficiently precise to execute functional behavior models by means of a simulation engine. Furthermore, the precision in its semantics then allows the transformation of a functional behavior model into a source code of in a programming language like C. Many functional behavior modeling languages are

A **Behavior Modeling Tool (BMT)** is used to edit a functional behavior model in a

 A **Model Frame** is a container for a functional behavior model consisting of structural building blocks, usually called subsystems or modules. A model frame is a contract of the functional behavior model with its environment, thus it can be regarded as the counterpart of a software component template as introduced by

work topology and system constraint descriptions).

used – opposed to InternalBehavior.

based on finite state machine or data flow semantics.

tional behavior modeling language.

functional behavior modeling language.

AUTOSAR.

XML stream, a database or memory used by some running software, etc.

els

10 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

11 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

The requirements on this document are described in the document "Requirements on Interaction with Behavioral Models" [\[6\].](#page-51-9) This document contains a requirements trace

**ID Requirement Section**

**Table 1: Requirements trace matrix**

matrix that indicates where these requirements are covered in this document.

RS\_ATBM\_015 Define interaction [5](#page-36-0)

<span id="page-10-0"></span>**2 Requirements Tracing**

12 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-11-0"></span>**3 Use-Cases for Behavior Modeling within AUTOSAR**

**3.1 Behavior Modeling of Software Components**

implementations can be generated.

charts, mathematical blocks etc.

<span id="page-11-1"></span>Modeling Use Case").

nents.

<span id="page-11-2"></span>*these use cases.*

The AUTOSAR Software Component Templates [\[2\]](#page-51-3) covers interface descriptions of software components. According to the AUTOSAR methodology, the behavior of software components is implemented in one of the supported programming languages C, C++ or Java. Optionally, it can be modeled with BMTs from which these

To support model driven approaches, use-cases are developed in this section that explains the interaction between AUTOSAR interface descriptions of software components and functional behavior models. For better readability AUTOSAR meta model [\[5\]](#page-51-6) terminology is avoided in this section. Each use case receives a unique identifier starting with the prefix "UC\_ATBM\_" (meaning "Authoring Tool Behavioral

**[UC\_ATBM\_00013]:** The user aims to have modeling elements provided by specific BMTs, which represent the structure and interfaces of AUTOSAR software compo-

**[UC\_ATBM\_00014]:** The user aims to model the functional behavior of atomic software components in BMT, using model building blocks of the BMT like e.g. state

*Please note: A BMT can be enabled to become an authoring tool for AUTOSAR descriptions. Although this deliverable is addressing BMTs the main documents for requirements regarding authoring tools are [\[11\]](#page-51-7) and [\[12\].](#page-51-8) The same holds for use case descriptions. In this respect, UC\_ATBM\_0013 states that it is desirable to have modeling elements in a BMT to represent AUTOSAR elements, e.g. as a result from a conversion from an authoring tool. Implicitly, this does imply the means to do some kind of structure modeling within such a tool, but this is not explicitly addressed in* 

<span id="page-11-5"></span><span id="page-11-3"></span>**[UC\_ATBM\_00001]:** The user aims to have a software component description being converted into a functional behavior model. The structural elements of a software component description need to be translated into corresponding modeling elements

<span id="page-11-6"></span><span id="page-11-4"></span>**[UC\_ATBM\_00018]:** The user wants to update functional behavior models according

**3.2 Software Component Description to Behavior Model**

which reflect the same structural information in a BMT.

Based on **[\[UC\\_ATBM\\_00001\]](#page-11-3)** different use-cases are possible:

to changes in the software component definition.

13 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-12-0"></span>**3.2.1 Atomic Software Component to Behavior Model**

**3.2.2 Several atomic Software Components to Behavior Model**

<span id="page-12-1"></span>means of a BMT.

<span id="page-12-11"></span><span id="page-12-8"></span>structured behavior model.

<span id="page-12-9"></span>composition.

<span id="page-12-4"></span><span id="page-12-3"></span>**[UC\_ATBM\_00002]:** The user aims to model and simulate the functional behavior of one selected atomic software component in combination with an internal behavior by

<span id="page-12-6"></span><span id="page-12-5"></span>**[UC\_ATBM\_00003]:** The user aims to model and simulate the functional behavior of several atomic software components together in a BMT, in order to do simulation experiments, where the interaction of the functional behavior of different atomic-

<span id="page-12-10"></span> **[UC\_ATBM\_00004]:** The user wants to model and simulate the functional behavior of the atomic software components of a selected composition by means of BMTs, where the hierarchical structure of the composition is converted into a

<span id="page-12-7"></span> **[UC\_ATBM\_00005]:** The user wants to model and simulate the functional behavior of selected atomic software components, which need not to belong to one

<span id="page-12-2"></span> **[UC\_ATBM\_00006]:** The user wants to model and simulate the functional behavior of all or a set of atomic software components, which are allocated on the same ECU but do not necessarily belong to the same composition, in order to evaluate

 **[UC\_ATBM\_00016]:** The user aims to model and simulate the functional behavior of "distributed functions" realized by compositions, where the atomic software

 **[UC\_ATBM\_00017]:** The user wants to model and simulate the functional behavior of selected atomic software components, where the underlying topology as-

*Please note: This use-case is not covered within this document (see also section* 

the interoperability of "functions" that will be mapped to the same ECU.

pects like network communication latencies are taken into account.

components will be mapped to different ECUs.

*[4.1.2](#page-17-0) "*[Modeling Distributed Systems](#page-17-0)*").* 

software components can be evaluated. Different sub-use-cases are possible:

14 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-13-0"></span>**3.3 Behavior model to Software Component Description**

<span id="page-13-6"></span>ponent description.

TOSAR templates.

<span id="page-13-3"></span> **[UC\_ATBM\_00007]:** The user aims to convert a functional behavior model to a software component description. The structural elements of a software model need to be translated into corresponding modeling elements of a software com-

<span id="page-13-5"></span>**[UC\_ATBM\_00020]:** The user aims to update a software component description

<span id="page-13-14"></span><span id="page-13-4"></span>**[UC\_ATBM\_00008]:** The user aims to convert a functional behavior model with BMT specific model elements that correspond to AUTOSAR modeling concepts to a structured software component composition, i.e. the original structure of the functional behavior model is conserved by converting all structural elements of the functional be-

<span id="page-13-9"></span><span id="page-13-8"></span>**[UC\_ATBM\_00009]:** The user aims to take an existing legacy functional behavior model, which does not necessarily correspond to the AUTOSAR modeling concepts,

<span id="page-13-11"></span><span id="page-13-10"></span> **[UC\_ATBM\_00010]:** The user aims to convert the legacy functional behavior model to only one atomic software component in combination with one component functional behavior. The structure of the functional behavior model is flattened.

<span id="page-13-13"></span><span id="page-13-12"></span> **[UC\_ATBM\_00011]:** The user aims to convert a hierarchical legacy functional behavior model to a composition, i.e. the original structure of the functional behavior model is conserved by converting all structural elements of the functional behavior model to AUTOSAR software components. In general, this conversion requires a correspondence between the modeling concepts of the underlying BMT with AU-

 **[UC\_ATBM\_00012]:** The user aims to convert the legacy functional behavior model to an AUTOSAR software component description by first introducing AU-TOSAR conform functional behavior model elements and then converting the func-

tional behavior model according to use-case **[\[UC\\_ATBM\\_00008\]](#page-13-4)**.

<span id="page-13-7"></span>which has already been converted according to **[\[UC\\_ATBM\\_00007\]](#page-13-3)**.

<span id="page-13-1"></span>Based on **[\[UC\\_ATBM\\_00007\]](#page-13-3)** different sub-use-cases are possible:

<span id="page-13-2"></span>havior model to AUTOSAR software components.

**3.3.2 Legacy Behavior Model to Software Component**

and attempts to create the description of components.

Different sub-use-cases can be derived from this use case:

**3.3.1 AUTOSAR conform Behavior Model to Software Component**

15 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-14-0"></span>**3.4 Combined Use-cases**

SW-C description.

*authoring tools [\[12\].](#page-51-8)*

<span id="page-14-1"></span>**3.4.1 Behavior Authoring within BMTs**

**[UC\_ATBM\_00021]:** The user wants to create an AUTOSAR conform functional behavioral model from the scratch for simulation purposes without basing it on a given

<span id="page-14-3"></span><span id="page-14-2"></span>**[UC\_ATBM\_00019]:** The user wants to have an interface description of software components converted to a functional behavior model frame (see **[\[UC\\_ATBM\\_00001\]](#page-11-3)**). Then he wants to e.g. define the internal behavior (runnables) in the BMT based on simulation experiments. From the resulting functional behavior model a description of the functional behavior shall be converted **[\[UC\\_ATBM\\_00007\]](#page-13-3)**

*Please Note: This use-case also covers the merging aspects of the interoperability of* 

and merged with the interface description of software components.

16 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-15-0"></span>**4 Parts of the AUTOSAR Meta Model Relevant for Behav-**

In this chapter parts of the AUTOSAR meta model which are relevant for functional behavior modeling are identified. Modeling features are described as combinations of meta-classes contained in the selected parts. The selection is driven by common experience in using tools for functional behavior modeling of automotive control functions and by the use cases as stated in chapter [3.](#page-11-0) The result is a restricted but first reasonable step. Any changes in the AUTOSAR meta model and new requirements derived from e.g. advanced processes and methodologies might lead to a revision of

**4.1.1 Separation of Feature Categories of the Software Component Template**

Within the software component template, two main categories of classes in the meta

 Meta model classes which are relevant for functional behavior modeling of a software component itself. The resulting functional behavior model might also be the basis for automatic code generation for the software component implementation.

 Meta model classes which are relevant for modeling a software component environment. The resulting model is not used for automatic code generation for the

An example may clarify this topic. The reaction to an RTEEvent is part of the software component and thus belongs to the model of the software component. The generation of the RTEEvent in the real ECU software is realized by the RTE together with the operating system. The generation of RTEEvents is not part of the software component's functional behavior model, which might be the basis for code generation, thus for simulation purposes it is done in the software component environment.

**ior Modeling**

<span id="page-15-1"></span>**4.1 Introduction**

<span id="page-15-2"></span>this first step.

model can be distinguished:

software component implementation.

17 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

Behavior Model of Software Component

Software Component Enviroment in order to simulate the software component e.g. model of parts of the RTE

**Figure 3: Distinction between functional behavior modeling of the software component and software component environment**

The following features are identified, based on the software component template. The identified features are listed in section [4.2](#page-17-1) and [4.3,](#page-29-0) by annotating the AUTOSAR

meta model following the principles in [\[7\].](#page-51-10)

- [Atomic Software Component and Ports](#page-17-2)

[Software Component](#page-17-1)

- [Sensors and Actuators](#page-20-0)

- [Sender Receiver Annotation](#page-24-0)

- [Inter Runnable Communication](#page-28-0)

[Software Component Environment](#page-29-0)

- [Interface](#page-18-0)

- [Composition](#page-21-0)

- [Datatypes](#page-22-0)

- [Constants](#page-23-0)

- [Services](#page-26-0)

- ComSpec

- [RTEEvents](#page-33-0)

- [Services](#page-35-0)

- [Execution Constraints](#page-34-0)

- [Runnable Entities](#page-27-0)

18 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-17-0"></span>**4.1.2 Modeling Distributed Systems**

a single ECU.

<span id="page-17-1"></span>behavior will be defined.

type (see [Figure 4\)](#page-18-1).

**4.2 Software Components**

<span id="page-17-2"></span>**4.2.1 Atomic Software Component and Ports**

tics by, for example, end of line programming.

Section 4.1.1 introduces the approach concerning the functional behavior modeling of software components which are not mapped to ECUs, or which are in the scope of

As listed in the use-case [UC\_ATBM\_00017] the functional behavior of software components, which are mapped to a networked system, communicating via different communication channels and protocols, is of significant interest. The simulation of networked systems in combination with well defined timing information and constraints can be used to capture high-level requirements and to do a formal analysis of whether or not the designed system can meet the defined requirements. Therefore we consider that in a later stage there may be the need for guidelines, where the parts of the AUTOSAR metamodel relevant for modeling distributed systems (mainly meta classes of the system template [\[5\]\)](#page-51-6) will be identified. Also several levels of abstraction regarding modeling and simulation of distributed systems and their timing

Software Components are the essential part modeled within BMTs. Relevant metaclasses are mainly AtomicSoftwareComponentType, Characteristic and PortPrototype as well as its subclasses RPortPrototype and PPortProto-

The meta class Characteristic is used to describe constant parameters or lookup-tables of behavior models. Thus by including this meta class, the user of a BMT is able to provide the functional behavior model internal parameters and lookup tables in the AUTOSAR description. And the other way round, the defined Charac-

If the attribute isInVariantTable is true it is possible to change this Characteris-

teristic of software components can be accessed by modeling with BMTs.

19 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

In other words, the representation of an AUTOSAR Port in these BMTs contains both the information of Port and PortInterface. Consequently, it is not easily possible to implement a way back from the functional behavior model to the AU-TOSAR description in these cases. Of course, it would technically be feasible to separate the information appropriately during the process of converting the model frame

**Figure 4: Atomic Software Component and Ports**

For modeling interfaces within BMTs the meta model object DataElementPrototype is regarded to be sufficient (see [Figure 5\)](#page-19-0). Application ClientServerInterface will be considered in a next version. Furthermore, the meta class PortInterface is not imported into the package because the Port-PortInterface-pattern implemented in the AUTOSAR meta-model will most likely only be available in some of eligible BMTs. However, it can safely be assumed that a port concept is available to some extent. As the consequence, for BMTs not supporting the Port-PortInterface concept, the information gathered in a PortInterface and a Port typed by the PortInterface should be merged in the process of creating or updating a func-

<span id="page-18-1"></span><span id="page-18-0"></span>**4.2.2 Interface**

tional behavior model frame.

back to a ComponentType description.

<span id="page-19-0"></span>20 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**Figure 5: Interface**

But since the type contract of Port and PortInterface has been cancelled in the process of merging Port and PortInterface for behavior modeling, it is difficult (in terms of implementation effort and risk) to observe whether information regarding the PortInterface have been changed in one of the Ports typed by a specific Port-

In addition, the compatibility rules for connecting Ports with each others must be observed especially if the connection of Ports is created or maintained within a functional behavior model consisting of several connected ComponentPrototypes. A change of the connection of ComponentPrototypes without a strict observation of compatibility rules (which might or might not be difficult to implement in an arbitrary BMT) especially in combination with an attempt to feed back the change to the AU-

Therefore, the existing concept for the interaction with functional behavior models (as described in this document) does not necessarily require an explicit support for PortInterfaces. As reasoned before, the information attached to Ports and PortInterfaces can also be merged in the process of creating or updating the

Interface.

TOSAR description is potentially hazardous.

functional behavior model frame under certain conditions.

21 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

SensorActuatorSoftwareComponentType defines the mapping (link or interface) to physical world. Modeling of SensorActuatorSoftwareComponentType within BMTs is a key feature. The reference to SensorActuatorHW is not consid-

**Figure 6: Sensors and Actuators**

<span id="page-20-0"></span>**4.2.3 Sensors and Actuators**

ered necessary within the BM.

<span id="page-21-1"></span>22 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**Figure 7: Composition**

For modeling compositions within a BMT, the AssemblyConnectorPrototype is also required (see [Figure 7\)](#page-21-1) to connect a p-port to an r-port. When modeling a Composition within a BMT it has to preserve typing constraints. The Assembly-ConnectorPrototype does not contain any information about the execution behavior of the underlying communication, e.g. blocking/non-blocking, synchronous/asynchronous etc., nor about the underlying communication characteristics, e.g. the bus protocol, bus bandwidth, etc. In some BMTs the port connectors may contain information and refinement regarding different layers of communication. In this case the relevant elements of the AUTOSAR description should be used to retrieve the required information for the BMT or to import the information from the BMT to the AUTOSAR description. On the other hand AssemblyConnectorPrototype may contain some data to exchange attributes concerning the communication between sender and receiver ports, e.g. encryption of the transmitted information, maximum transfer time for DataElementPrototypes, etc., these attributes should be considered with care for proper exchange between the BMT and the AUTOSAR de-

<span id="page-21-0"></span>**4.2.4 Composition**

scription.

<span id="page-22-1"></span>23 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**Figure 8: Datatypes**

Primitive DataTypes like BooleanType, IntegerType, RealType and primitive type with associated semantics (PrimitiveTypeWithSemantics) should be real-

 The meta class PrimitiveTypeWithSemantics provides the link to physical world. This meta class includes MSR definitions. These are not considered in the first step, except for SW-COMPU-METHOD, LOWER-LIMIT and UPPER-LIMIT

The datatype OpaqueType represents an array of exactly numberOfBits bits.

 Whether the datatypes StringType and CharType are required for functional behavior modeling depends on use-cases. In this document version they are not

 CompositeTypes are not considered. It can be noted that there is a distinction between CompositeTypes which do not exceed 8 bytes and CompositeTypes which

exceed 8 bytes, since there is no transport protocol defined for COM.

<span id="page-22-0"></span>**4.2.5 Datatypes**

[\[15\].](#page-52-3)

considered.

ized within the BMTs (see [Figure 8\)](#page-22-1).

This datatype is not considered in the first step.

24 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-23-1"></span>**Figure 9: Constants**

According to the Datatypes, the corresponding Constants should be modeled within BMTs (see [Figure 9\)](#page-23-1). Please note that the data type float is regarded to be more capable than e.g. the data type integer, thus numeric constants of type integer

<span id="page-23-0"></span>**4.2.6 Constants**

are implicitly covered as well.

25 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-24-0"></span>**4.2.7 Sender Receiver Annotation**

rithm in the software has to provide filters.

"none" is specified if none of the previous two options apply.

value, thereby limiting the current range of another value.

software components by using filters.

[10\)](#page-25-0). Attributes are [Figure 10:](#page-25-0)

values.

The SenderReceiverAnnotation is driven by the application. The SenderReceiverAnnotation annotates data elements in a port that realizes a sender receiver interface. The attributes ProcessingType, Computed and LimitType may provide the user of the BMT with additional information about data elements [\(Figure](#page-25-0) 

ProcessingType indicates the kind of processing applied to the data element.

 "raw" specifies that a signal is taken directly from the basic software modules, i.e. from the ECU abstraction layer. It indicates to a developer that the control algo-

"filtered" indicates that a raw signal has been manipulated by some application

 The Flag Computed indicates that this data element was not measured directly but instead was calculated from possibly several other measured or calculated

LimitType indicates whether the data element carries a minimum or maximum

 The relevance for ReceiverAnnotation and the usage of the attribute SignalAge is not finally clear. The attribute SignalAge is a requirement specified on the receiver side. It might be used to inform the user of the BMT about the max-

imum allowed age of the signal since it was originally detected by a sensor.

26 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-25-0"></span>**Figure 10: Sender Receiver Annotation**

27 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-26-1"></span>**Figure 11: Services**

Software components can use services provided by the basic software via RTE. It should be especially possible within the BMT to model synchronous and asynchronous ServerCallPoint (see [Figure 11\)](#page-26-1), as this latter provides an interface mech-

The interaction of the software component with the service may be represented with-

As a generic service, where one modeling block is used to represent all required

A unique modeling block for each operation of a service (e.g. NvM\_ReadBlock)

anism for the interaction of the software components with the basic software.

services (e.g. NVRAM-Manager and ECU-State-Manager, …)

A unique modeling block for each service (e.g. NVRAM-Manager)

in the BMT with different levels of granularity:

<span id="page-26-0"></span>**4.2.8 Services**

<span id="page-27-1"></span>28 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**Figure 12: Runnable Entities**

The runnable entities represent the smallest code-fragments that are provided by the component and are executed in the RTE. RunnableEntity is the key feature to be

For communication the following classes need to be modeled within BMTs (see [Fig](#page-27-1)[ure 12\)](#page-27-1): DataWriteAccess, DataReadAccess, DataSendPoint, DataReceive-

 ModeDisablingDependency is not regarded as long as this concept is not fully developed. As it is a key concept for runnables it has to be regarded, as soon as

 The support for Waitpoints within a BMT strongly depends on its modelling capabilities. This document version therefore does not not strictly consider Wait-Points and thus no category 2 runnables. These concepts are related to the class of application level client server communication which is not assumed for the

<span id="page-27-0"></span>**4.2.9 Runnable Entities**

modeled within BMTs.

first version.

its definition is complete.

Point.

29 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**Figure 13: Inter Runnable Communication**

<span id="page-28-0"></span>**4.2.10 Inter Runnable Communication**

the BMT.

Inter runnable communication is an important communication concept on its own. A specific use of InterRunnableVariables as well as ExclusiveAreas is to ensure data consistency. For inter runnable communication both concepts are included. The decision to use one or the other concept, highly depends on the capabilities of

30 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-29-0"></span>**4.3 Software Component Environment**

In the ComSpec all communication relevant attributes are defined. These are application independent attributes opposite to the application dependent attributes which are defined in ApplicationAttributes in the feature Sender Receiver Attributes. These attributes are not considered to be part of the application and can be changed

RPortComSpec defines communication attributes of an R-Port (see [Figure 14](#page-30-0) and [Figure 16\)](#page-32-0). This class contains attributes that are valid for all kinds of required ports,

The InitValue attribute of DataReceiverComSpec can be used within an envi-

PPortComSpec defines communication attributes of a P-Port (see [Figure 15](#page-31-0) and [Fig](#page-33-1)[ure 17\)](#page-33-1). This class contains attributes that are valid for all kinds of provided ports,

 The ServerComSpec provides the attribute queueLength, and since the queue is realized by the RTE, ServerComSpec is part of the environment (see [Figure 17\)](#page-33-1).

The InitValue attribute of DataSenderComSpec can be used within an envi-

 The class AcknowledgementRequest acknowledges that data has been sent successfully. The success or failure of data transfer is reported via the SendPoints of the Runnables. The AcknowledgementRequest could be part of the environment

independent of client-server or sender-receiver communication patterns.

independent of client-server or sender-receiver communication patterns.

ronment model for communication modeling (see [Figure 14\)](#page-30-0).

ronment model for communication modeling (see [Figure 15\)](#page-31-0).

for simulation, to specify a communication timeout (see [Figure 17\)](#page-33-1).

<span id="page-29-1"></span>**4.3.1 ComSpec**

without effecting the application.

31 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-30-0"></span>**Figure 14: ReceiverComSpec**

32 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-31-0"></span>**Figure 15: SenderComSpec**

33 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-32-0"></span>**Figure 16: ClientComSpec**

34 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**Figure 17: ServerComSpec**

RTE events implement execution triggers for runnables. The generation of RTE events within a BMT, for simulation purposes or other use, is seen to be part of the software component environment. The RunnableEntity, which reacts on the RTEEvent is part of the behavior model of the software component (see [Figure 18\)](#page-34-1). This distinction is made since the RTEEvent has no impact on the generated code of the software component. The OperationINvokedEvent references the operation invoked by the client and is required for client server communication. The ModeSwitchEvent is listening to mode changes notified by the StateManager. It

<span id="page-33-1"></span><span id="page-33-0"></span>**4.3.2 RTEEvents**

35 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**Figure 18: RTEEvents**

Execution constraints may be used for the modeling and configuration of the software component environment, to coordinate the activation of runnable entities for simulation purposes. The ExecutionConstraints specifies the execution order of the runnables. The allowed and not allowed execution behaviors can be formulated by

For example it can be specified that a runnable can only execute if all other runnables have completed their execution. It is not intended for cyclic activation con-

straints. This concepts has some overlapping with the mode concept.

can be considered in a future document version when the Mode Management con-

cept is finalized.

<span id="page-34-1"></span><span id="page-34-0"></span>**4.3.3 Execution Constraints**

using the ordered-reference (see [Figure 19\)](#page-35-1).

36 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**Figure 19: Execution Constraints**

Simulating the environment of a software component, may require the modelling of services. The environment simulation may provide the possibility of interaction between the software component and the service. For more information on the services

<span id="page-35-1"></span><span id="page-35-0"></span>**4.3.4 Services**

see [4.2.8](#page-26-0) and [Figure 11](#page-26-1).

37 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-36-0"></span>**5 Requirements for the Interaction of SW-C descriptions** 

Based on the use-cases, and identified parts of the AUTOSAR meta model relevant for functional behavior modeling, in this chapter requirements for the conversion of

It is important to note, that the subject is about the conversion of SW-C descriptions and functional behavior models, not the coupling of the tools, like coupling of an authoring tool with a BMT. Thus the requirements in section [5.2](#page-39-1) and the following sec-

The conversion will be done by a tool, so called **"Converter"** (see **[Figure](#page-37-2) 20**). The

In this document it is assumed, that there are two different tools, an authoring tool, where the structure of the software component is defined and a BMT where the func-

It might be the case that an authoring tool additionally offers functional behavior modeling capabilities. In this case, the conversion is implicitly covered by the tool.

SW-C descriptions to functional behavior models (and vise versa) are derived.

**with Behavior Models**

<span id="page-36-2"></span>**5.1.1 Tasks of the Converter**

part of an authoring tool,

tional behavior is modeled.

part of a BMT,

a stand-alone tool.

<span id="page-36-1"></span>**5.1 Conversion SW-C and Behavior Models**

tions, are independent of a specific tool realization.

converter can be realized in different ways e.g., it could be

Behavior

behavior of software components

38 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-37-0"></span>**5.1.2 Directions of the Conversion**

components.

interface descriptions of software components

sion.

**[Figure](#page-37-2) 20** also outlines, that there are two directions of the conversion:

From software component description to the functional behavior model of software

The converter may need additional configuration or user information for the conver-

**Figure 20: Coupling of SW-C with Functional Behavior Models by the Converter**

Converter

creation / update of interface descriptions of software components

Model SW-C

Converter

creation / update of behavior model frames

 The initial creation of an empty functional behavior model (so called model frame), based on a software component description, and the update of an already existing functional behavior model (model frame including already model functional behavior) according to the changes in the software component description (see e.g.

 The initial creation of a software component description, based on a legacy functional behavior model and the update of a software component description according to changes in the functional behavior model. (see e.g. **[\[UC\\_ATBM\\_00007\]](#page-13-3)**

The requirement [\[TR\\_ATBM\\_00005\]](#page-41-2) allows for a model-driven, forward-engineering iterative development process. The AUTOSAR model is considered as the master

If the requirement [\[TR\\_ATBM\\_00032\]](#page-45-3) is fulfilled, then backward or reverse engineer-

A combination of both engineering steps yields in round-trip engineering. The roundtrip engineering is not a necessity for the successful implementation of AUTOSAR.

ing is also possible. This is most often used to get started with legacy systems.

<span id="page-37-2"></span>For each direction the following different cases can be distinguished.

**[\[UC\\_ATBM\\_00001\]](#page-11-3)** and **[\[UC\\_ATBM\\_00018\]](#page-11-4)**).

SW-C

and the functional behavior model is derived from that.

<span id="page-37-1"></span>and**[\[UC\\_ATBM\\_00020\]](#page-13-5)**).

**5.1.3 Round-trip Issue –Type concept**

Form the functional behavior model to the software component description.

39 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

feed back this functional behavior model into the CompositionType again.

**[Figure](#page-37-2) 20** outlines that there are two directions of conversion. However performing a round-trip with 1) creation of a functional behavior model frame based on a SW-C description and 2) feed this functional behavior model back to the converter for creat-

If the BMT does not support a proper type concept for software components the resulting SW-C description after the round-trip is different to the original SW-C, since Prototypes will be changed in types after the round-trip. Consequently inconsistencies would exist, which have to be avoided. Thus two different cases can be distin-

**Restriction [to Modeling Atomic Software components, export simulation ex-](#page-38-1)**

Descriptions of use-cases and requirements in this document show that unlimited round-trip engineering capabilities between different authoring tools and BMTs are

Due to the complexity of the AUTOSAR meta model and the fact that most of the involved tools will probably only cover parts of the meta model (and thus will be specialized for certain purposes), the tasks of converting and merging model parts from the different sources appropriately may become very complex. For this reason, tool support will most likely be feasible (or economically justifiable) only for some of the

When modeling compositions, a BMT has to ensure, that a structural model building block representing a ComponentPrototype MUST NOT be changed without taking all other structural model building blocks representing ComponentPrototyes typed by the same ComponentType into account. In other words: the structural model building blocks representing the ComponentPrototypes typed by the same ComponentType MUST NOT implement different behavior. This contract must be kept

Please note that the only case where the structural model building blocks would be allowed to implement a different functional behavior would obviously be the case where more than one InternalBehavior references a specific AtomicSoft-

The design contract must be kept for variants of this use case (e.g. functional behavior modeling of all software-components mapped to a single ECU

<span id="page-38-1"></span>**Restriction to Modeling Atomic Software components, export simulation exper-**

If a BMT cannot ensure the above design contract the modeling of functional behavior has to be limited to AtomicSoftwareComponentTypes. For creating simulation experiments the functional behavior of a composition can be derived by (automatically) creating a functional behavior model on the basis of the topology of the CompositionType. Please note that this is a one-way-approach: it would not be possible to

during the mapping of the CompositionType to a functional behavior model.

ing of a SW-C description has to be handled with special care.

**[Modeling Compositions: Design contract ensured by the BMT](#page-38-0)**

<span id="page-38-0"></span>**Modeling Compositions: Design contract ensured by the BMT**

guished (see below):

**[periments](#page-38-1)**

desired by many users.

above-mentioned use-cases.

wareComponentType.

**iments**

**[\[UC\\_ATBM\\_00006\]](#page-12-2)**, etc.) as well.

> Behavior Model environment

component environment

40 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-39-0"></span>**5.1.4 Generation of the Software Component Environment by the Converter**

system signals.

interface descriptions of software

e.g. mapping information of SW-C

Optionally the converter should generate the software component environment for simulation purposes (see **[Figure](#page-39-2) 21**). Optionally the converter can use system configuration information to perform additional tasks, e.g. the mapping of data elements to

<span id="page-39-2"></span>**Figure 21: Generation of the Software Component Environment by the Converter**

Converter

creation of Behavior Model environment

components software

The remainder of this chapter contains the requirements on interaction with functional behavior models. Some of the requirement specifications are further illustrated with graphical descriptions. For these figures only simple and abstract graphical elements are used – instead of any specific AUTOSAR graphical notation. Thus, the figures are intentionally not precise, but they have the same expressive style for both, AU-

<span id="page-39-1"></span>**5.2 Creation of functional behavior models**

SW-C SW-C

system config.

TOSAR models and functional behavior models.

41 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-40-1"></span><span id="page-40-0"></span>**5.2.1 [TR\_ATBM\_00001] Creation of functional behavior model frames**

*Description:* The **converter** shall create model frames for a specific BMT based on the

components to the software environment model.

*Rationale:* AUTOSAR templates cover interface descriptions of software components.

*Use Case:* **[\[UC\\_ATBM\\_00001\]](#page-11-3)**: [The user aims to have a software component description](#page-11-5)  [being converted into a functional behavior model.](#page-11-5)

*Dependencies:* [TR\\_ATBM\\_00003,](#page-42-1) [TR\\_ATBM\\_00004,](#page-44-1) [TR\\_ATBM\\_00005,](#page-41-2) [TR\\_ATBM\\_00030](#page-43-1)

*Comment:* This requirement captures the conversion of all the meta classes defined in

In some cases BMTs are not able to provide a proper type-instance-pattern, as used in the AUTOSAR meta model. The lack of this pattern has influence on the mapping of AUTOSAR software components to functional behavior models. The following is-

ties in order to satisfy use-case [**[UC\\_ATBM\\_00019](#page-14-2)**].

AUTOSAR meta model classes, defined in the parts of the AUTOSAR meta

The meta model classes should be mapped to a functional behavior model, according to the modeling heuristics of the underlying BMT and depending on

 The converter shall link different modeling elements together: e.g. the converter shall link the representation of ports to the representation of software

 The converter should link the VFB-view with the RTE-view: The representation of Runnable Entities should to be linked to the representation of their

The converter shall connect the functional behavior model of the software

The converter should allow to create a model frame without runnable enti-

According to the AUTOSAR methodology, the behavior of software components is implemented in one of the supported programming languages C, C++ or Java. Optionally, it can be modeled with BMTs from which these implemen-

[**[UC\\_ATBM\\_00019](#page-14-2)**]: [The user wants to have an interface description of soft](#page-14-3)[ware components converted to a functional behavior](#page-14-3) model frame (see **[UC\_ATBM\_00001]**[\). Then he wants to e.g. define the internal behavior \(run](#page-14-3)[nables\) in the BMT based on simulation experiments. From the resulting func](#page-14-3)tional behavior [model a description of the functional behavior](#page-14-3) shall be converted **[UC\_ATBM\_00007]** [and merged with the interface description of soft-](#page-14-3)

model relevant for functional behavior modeling (see chapter [4\)](#page-15-0).

*Requirement:* Creation of functional behavior model frames

the capabilities of the BMT.

software components.

tations can be generated.

[ware components.](#page-14-3)

chapter [4.](#page-15-0)

sues address some limitations of existing BMTs:

**Conversion in case of BMT-Limitations**

*Conflicts:* -- *Supporting Material:* -- components.

*Initiator:* DC

*Date:* 23.06.2005 *Importance:* High

42 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

III. conversion of hierarchically structured software components by means of com-

Regarding the conversion of software components by the converter the following dis-

II. conversion of a flat user-defined selection of atomic software components, in this case the atomic software components are not grouped in an hierarchical

If the BMT does not provide for PortInterface:

<span id="page-41-2"></span>ware component together with its internal behavior.

*Requirement:* Update of functional behavior model frames

*Dependencies:* [TR\\_ATBM\\_00001,](#page-40-1) [TR\\_ATBM\\_00003](#page-42-1)

<span id="page-41-1"></span>**5.3 Conversion of Software Components**

tinct cases are identified and explained in this section:

I. conversion of one atomic software component

tal creation of model frames.

<span id="page-41-0"></span>**5.2.2 [TR\_ATBM\_00005] Update of functional behavior model frames**

atomic software component:

Behavior.

*Initiator:* BMW *Date:* 06.09.2005 *Importance:* High

*Conflicts:* -- *Supporting Material:* -- *Comment:* --

manner

positions

- The **converter** shall eliminate the PortInterface and shall directly map data elements to the inputs and outputs of the software component representations.

If the BMT does not support multiple internal behaviors which reference the same

- The **converter** shall only convert the software component description of a specific combination of an AtomicSoftwareComponentType and an Internal-

- The **converter** shall support selecting specific combinations of an atomic soft-

*Description:* The **converter** should update model frames for a specific BMT based on the

*Use Case:* **[\[UC\\_ATBM\\_00018\]](#page-11-4)**: [The user wants to update functional behavior models](#page-11-6) 

[according to changes in the software component definition.](#page-11-6)

[TR\_ATBM\_00001] still hold after the update. *Rationale:* It is likely that the software development process is not sequential but itera-

update the functional behavior model so that all conditions of

changes in the linked AUTOSAR meta model classes. The converter should

tive. To avoid that the user needs to build the functional behavior model from scratch for each iteration, the converter should be able to deal with incremen-

43 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-42-0"></span>**5.3.1 [TR\_ATBM\_00003] Creation of behavior model frames of an atomic soft-**

*Requirement:* Creation of behavior model frames of an atomic software component

[internal behavior by means of a BMT.](#page-12-4)

*Dependencies:* [TR\\_ATBM\\_00001,](#page-40-1) [TR\\_ATBM\\_00005](#page-41-2)

the BMT.

Atomic software component

SW-C i

*Description:* The **converter** shall convert the AtomicSoftwareComponentType

*Rationale:* As a minimum requirement the **converter** shall convert one atomic software

*Use Case:* **[\[UC\\_ATBM\\_00001\]](#page-11-3)**: [The user aims to have a software component description](#page-11-5)  [being converted into a functional behavior model.](#page-11-5)

*Comment:* The goal here is to create the equivalent of a software component type within

SW-C Description Behavioral Model

<span id="page-42-2"></span>**Figure 22: Creation of functional behavior model frames of an atomic software component** 

in combination with a specific InternalBehavior into structural model building blocks according to the modeling heuristics of the underlying BMT.

**[\[UC\\_ATBM\\_00002\]](#page-12-3)**: [The user aims to model and simulate the functional be](#page-12-4)[havior of one selected atomic software component in combination with an](#page-12-4) 

> Behavior Model Frame i

component into a functional behavior model frame (see [Figure](#page-42-2) 22).

<span id="page-42-1"></span>**ware component**

*Date:* 20.01.05, update: 13.05.05

*Initiator:* DC

*Importance:* high

*Conflicts:* -- *Supporting Material:* --

44 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**5.3.2 [TR\_ATBM\_00030] Creation of behavior model frames of a selection of** 

*Requirement:* Creation of behavior model frames of a selection of atomic software compo-

*Use Case:* **[\[UC\\_ATBM\\_00003\]](#page-12-5)**: [The user aims to model and simulate the functional be-](#page-12-6)

*Comment:* Compared to [TR\\_ATBM\\_00003](#page-42-1) this requirement is about component proto-

SW-C Description Behavioral Model

<span id="page-43-2"></span>**Figure 23: Creation of functional behavior model frame for a selection of atomic software components**

[different atomic-software components can be evaluated.](#page-12-6)

 The **converter** should create functional behavior model frames as parts of one functional behavior model, where each software component is repre-

sented as a functional behavior model frame (see [Figure](#page-43-2) 23).

 The **converter** should inter-connect the software components, through their r- and p-ports, according to the software component description.

[havior of several atomic software components together in a BMT, in order to](#page-12-6)  [do simulation experiments, where the interaction of the functional behavior of](#page-12-6) 

**[\[UC\\_ATBM\\_00005\]](#page-12-7)**: [The user wants to model and simulate the functional](#page-12-8)  [behavior of selected atomic software components, which need not to belong](#page-12-8) 

**[\[UC\\_ATBM\\_00006\]](#page-12-2)**: [The user wants to model and simulate the functional](#page-12-9)  [behavior of all or a set of atomic software components, which are allocated on](#page-12-9)  [the same ECU but do not necessarily belong to the same composition, in or](#page-12-9)[der to evaluate the interoperability of "functions"](#page-12-9) that will be mapped to the

types because only component prototypes can be interconnected. Please refer also to section [0](#page-38-0) on design constraints and to section [4.2.2](#page-18-0) on restraints

> Behavior Model Frame i

Behavior Model Frame j

Behavior Model Frame k

selection of behavioral model frames

*Description:* In the case of a defined selection of atomic software components:

<span id="page-43-1"></span><span id="page-43-0"></span>**atomic software components** 

nents

[to one composition.](#page-12-8)

about type concepts.

SW-C k

*Dependencies:* [TR\\_ATBM\\_00001,](#page-40-1) [TR\\_ATBM\\_00003,](#page-42-1) [TR\\_ATBM\\_00004](#page-44-1)

[same ECU.](#page-12-9)

SW-C j

*Initiator:* DC

*Rationale:* --

*Conflicts:* -- *Supporting Material:* --

selection of component prototypes

SW-C i

*Date:* 20.07.2005 *Importance:* High

45 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

SW-C Description Behavioral Model

<span id="page-44-2"></span>**Figure 24: Creation of a hierarchical model frame structure**

Atomic software component

<span id="page-44-1"></span><span id="page-44-0"></span>**5.3.3 [TR\_ATBM\_00004] Creation of a hierarchical model frame structure**

**Description:** The **converter** should create a structured functional behavior model based on

*Use Case:* **[\[UC\\_ATBM\\_00004\]](#page-12-10)**: [The user wants to model and simulate the functional](#page-12-11) 

*Comment:* As for any other requirements dealing with prototypes the conversion should

In the case of compositions the **converter** shall conserve the structure of the composition within the functional behavior model: There is no use-case in which a hierarchically composed software component structure is transformed to a flat functional be-

[verted into a structured behavior model.](#page-12-11) *Dependencies:* [TR\\_ATBM\\_00001,](#page-40-1) [TR\\_ATBM\\_00003,](#page-42-1) [TR\\_ATBM\\_00030](#page-43-1)

the hierarchical description of a CompositionType with its contained ComponentPrototypes, where the hierarchical structure of the Composition-Type is converted into a structured functional behavior model (see [Fig-](#page-44-2)

[behavior of the atomic software components of a selected composition by](#page-12-11)  [means of BMTs, where the hierarchical structure of the composition is con-](#page-12-11)

not break the design contract while creating hierarchical compositions, see

with a specific InternalBehavior see also TR\_ATBM\_00003.

For the conversion of an AtomicSoftwareComponentType in combination

hierarchical model frame structure

Model Frame i

Model Frame l

Model Frame k

> Model Frame n

Model Frame j

*Initiator:* DC

*Rationale:* --

*Conflicts:* -- *Supporting Material:* --

havior model (see [Figure](#page-44-2) 24):

Composition

Atomic software component

Atomic software component

SW-C j

*Importance:* Medium

*Date:* 20.01.05, update: 13.05.05

[ure](#page-44-2) 24).

also section [0.](#page-38-0)

SW-C i

SW-C l

SW-C k

hierarchical SW-C structure

> SW-C m

Composition

*Requirement:* Creation of a hierarchical model frame structure

46 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-45-0"></span>**5.4 Creation of software component descriptions**

*Requirement:* Creation of interface description of software components

[a software component description.](#page-13-6)

*Requirement:* Update of interface description of software components

ing, as defined in chapter [4.](#page-15-0)

**[\[UC\\_ATBM\\_00007\]](#page-13-7)**.

*Dependencies:* [TR\_ATBM\_00001]

*Conflicts:* -- *Supporting Material:* -- *Comment:* --

as defined in chapter [4.](#page-15-0)

chapter [4.](#page-15-0)

models.

<span id="page-45-4"></span>**nents**

*Initiator:* DC

*Rationale:* --

*Conflicts:* -- *Supporting Material:* --

<span id="page-45-3"></span>**nents**

*Initiator:* BMW *Date:* 06.09.2005 *Importance:* Medium

*Date:* 23.06.2005 *Importance:* high

<span id="page-45-1"></span>**5.4.1 [TR\_ATBM\_00002] Creation of interface description of software compo-**

*Description:* The **converter** shall create an interface description of a software component

*Use Case:* **[\[UC\\_ATBM\\_00007\]](#page-13-3)**: [The user aims to convert a functional behavior model to](#page-13-6) 

*Dependencies:* [TR\\_ATBM\\_00007,](#page-46-1) [TR\\_ATBM\\_00008,](#page-47-0) [TR\\_ATBM\\_00028,](#page-48-1) [TR\\_ATBM\\_00031](#page-49-1)

*Comment:* This requirement captures the conversion of all the meta classes defined in

<span id="page-45-2"></span>**5.4.2 [TR\_ATBM\_00032] Update of interface description of software compo-**

*Description:* The **converter** should update an existing software component description

*Rationale:* It is likely that the software development process is not sequential but itera-

nents from the functional behavior model should exist. *Use Case:* **[\[UC\\_ATBM\\_00020\]](#page-13-5)**: [The user aims to update a software compo-](#page-13-7)

from a functional behavior model, modeled in a specific BMT, based on the parts of the AUTOSAR meta model relevant for functional behavior modeling,

Conversion in case of limitations of the BMT: Some BMTs only support the port concept, but not the concept of PortInterfaces. In this case the converter shall create the required PortInterfaces when importing functional behavior

from a linked functional behavior model, modeled in a specific BMT, based on the parts of the AUTOSAR meta model relevant for functional behavior model-

tive. During functional behavior modeling the software component might have to be restructured. To facilitate the process, an update of the software compo-

nent description [which has already been converted according to](#page-13-7) 

47 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-46-2"></span>**Figure 25: Creation of an encapsulated atomic software component description**

SW-C Description Behavioral Model

The creation of software component descriptions from functional behavior models depends on the functional behavior model. Either it is a legacy model which shall be transferred to an AUTOSAR description, or it already conforms to AUTOSAR behavior model building blocks, and shall be transferred to an AUTOSAR software compo-

**5.4.3.1 [TR\_ATBM\_00007] Creation of an encapsulated atomic software com-**

*Requirement:* Creation of an encapsulated atomic software component description from

*Description:* The **converter** should create an encapsulated atomic software component

*Use Case:* **[\[UC\\_ATBM\\_00009\]](#page-13-8)**: [The user aims to take an existing legacy functional be-](#page-13-9)

*Comment:* As a result of the conversion a software component type is created.

SW-C is encapsulation of the full behavioral

description based on a structured legacy functional behavior model, modeled by a specific BMT. The interfaces from the top level functional behavior model should be used as the interfaces of the AtomicSoftwareComponentType

[havior model, which does not necessarily correspond to the AUTOSAR mod](#page-13-9)[eling concepts, and attempts to create the description of components.](#page-13-9)

**[\[UC\\_ATBM\\_00010\]](#page-13-10)**: [The user aims to convert the legacy functional behavior](#page-13-11)  [model to only one atomic software component in](#page-13-11) combination with one com[ponent functional behavior. The structure](#page-13-11) of the functional behavior model is

> Behav. Model i

> > Behav. Model k

Behav. Model j

hierarchical behavioral model structure

<span id="page-46-1"></span>**ponent description from legacy models**

*Date:* 20.01.05, update: 13.05.05

legacy models

(see [Figure](#page-46-2) 25).

[flattened.](#page-13-11) *Dependencies:* [TR\\_ATBM\\_00002,](#page-45-4) [TR\\_ATBM\\_00008](#page-47-0)

> SW-C l

model Atomic

software component

<span id="page-46-0"></span>**5.4.3 Legacy Models**

nent description.

*Initiator:* DC

*Importance:* High

*Rationale:* --

*Conflicts:* -- *Supporting Material:* --

<span id="page-47-1"></span>48 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

**Figure 26: Creation of hierarchical SW-C descriptions**

SW-C Description Behavioral Model

Atomic software component

**5.4.3.2 [TR\_ATBM\_00008] Creation of hierarchical software component de-**

*Requirement:* Creation of hierarchical software component descriptions from legacy models *Description:* The **converter** should create a hierarchical software component description

which a subset of the hierarchy tree needs to be imported.

tional behavior [model to AUTOSAR software components.](#page-13-13)

*Comment:* As a result of the conversion both component types and component pro-

*Use Case:* **[\[UC\\_ATBM\\_00009\]](#page-13-8)**: [The user aims to take an existing legacy functional be-](#page-13-9)

by a specific BMT (see [Figure](#page-47-1) 26).

and atomic software components.

from a hierarchically decomposed legacy functional behavior model, modeled

The **converter** should transform the hierarchical functional behavior model structure into a software component description consisting of compositions

The **converter** should allow the user to specify the depth of the hierarchy, at

[havior model, which does not necessarily correspond to the AUTOSAR mod](#page-13-9)[eling concepts, and attempts to create the description of components.](#page-13-9)

**[\[UC\\_ATBM\\_00011\]](#page-13-12)**: [The user aims to convert a hierarchical legacy functional](#page-13-13)  behavior [model to a composition, i.e. the original structure of the functional](#page-13-13)  behavior [model is conserved by converting all structural elements of the func-](#page-13-13)

totoypes have to be created. Should the BMT offer a type concepts for functional behavior models, this should be taken into account for the conversion,

> hierarchical model frame structure

Behav. Model i

Behav. Model l

Behav. Model k

> Behav. Model n

Behav. Model j

see also the related explanation on type concepts in section [4.2.2.](#page-18-0)

<span id="page-47-0"></span>**scriptions from legacy models**

*Dependencies:* [TR\\_ATBM\\_00002,](#page-45-4) [TR\\_ATBM\\_00007](#page-46-1)

SW-C i

SW-C l

SW-C k

hierarchical SW-C structure

> SW-C m

Composition

SW-C j

Composition

Atomic software component

*Date:* 20.01.05, update: 13.05.05

*Initiator:* DC

*Rationale:* --

*Conflicts:* -- *Supporting Material:* --

> Atomic software component

*Importance:* Medium

49 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-48-0"></span>**5.4.4 AUTOSAR conform behavior models**

<span id="page-48-1"></span>**AUTOSAR conform behavior models**

**5.4.4.1 [TR\_ATBM\_00028] Creation of software component descriptions from** 

50 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

*Initiator:* DC

*Conflicts:* -- *Supporting Material:* -- *Comment:* --

*Importance:* Medium

*Date:* 20.01.05, update: 20.07.05

ior models

[ponents.](#page-13-14)

*Dependencies:* [TR\\_ATBM\\_00002,](#page-45-4) [TR\\_ATBM\\_00031](#page-49-1)

[ware components.](#page-14-3) *Dependencies:* [TR\\_ATBM\\_00002,](#page-45-4) [TR\\_ATBM\\_00028](#page-48-1)

*Comment:* The merging itself is outside the scope of this requirement.

<span id="page-49-1"></span>**conform behavior model**

*Initiator:* WP Authoring Tools

*Date:* 06.09.2005 *Importance:* Medium

*Rationale:* --

*Conflicts:* -- *Supporting Material:* --

*Requirement:* Creation of software component descriptions from AUTOSAR conform behav-

*Description:* The **converter** should convert a functional behavior model that contains BMT-

to a structured composition of atomic SWC types. *Rationale:* The converter should be able to conserve the structure for the functional be-

*Use Case:* **[\[UC\\_ATBM\\_00008\]](#page-13-4)**: The user aims to convert [a functional behavior model](#page-13-14) 

<span id="page-49-0"></span>**5.4.5 [TR\_ATBM\_00031] Creation of runnable description from an AUTOSAR** 

*Requirement:* Creation of runnable description from an AUTOSAR conform behavior model *Description:* The **converter** should create a description of runnables from an AUTOSAR

*Use Case:* [**[UC\\_ATBM\\_00019](#page-14-2)**]: [The user wants to have an interface description of soft-](#page-14-3)

ing it on a given SW-C description.

specific model elements, which correspond to AUTOSAR modeling concepts

havior model, since the structure has already been defined in the functional

[with BMT specific model elements that correspond to AUTOSAR modeling](#page-13-14)  [concepts to a structured software component composition, i.e. the original](#page-13-14)  [structure of the functional behavior model is conserved by converting all struc](#page-13-14)[tural elements of the functional behavior model to AUTOSAR software com-](#page-13-14)

[**UC\_ATBM\_00021**]: The user wants to create an AUTOSAR conform functional behavioral model from the scratch for simulation purposes without bas-

conform functional behavior model, in order to allow the merge of interface description provided by authoring tool with runnable description from BMT.

[ware components converted to a functional behavior](#page-14-3) model frame (see **[UC\_ATBM\_00001]**[\). Then he wants to e.g. define the internal behavior \(run](#page-14-3)[nables\) in the BMT based on simulation experiments. From the resulting func](#page-14-3)tional behavior [model a description of the functional behavior](#page-14-3) shall be converted **[UC\_ATBM\_00007]** [and merged with the interface description of soft-](#page-14-3)

behavior model according to the AUTOSAR modeling concepts.

51 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-50-0"></span>**5.5 Creation of the Software Component Environment**

**Model**

*Initiator:* DC *Date:* 20.07.05 *Importance:* Medium *Requirement:* --

*Dependencies:* [TR\\_ATBM\\_00001](#page-40-1)

ComSpec.

*Conflicts:* -- *Supporting Material:* --

<span id="page-50-1"></span>**5.5.1 [TR\_ATBM\_00025] Creation of the Software Component Environment** 

**Description:** The converter should create a software component environment model based

*Rationale:* As written in chapter 4 there is a distinction between meta model classes of

*Use Case:* **[\[UC\\_ATBM\\_00001\]](#page-11-3)**: [The user aims to have a software component description](#page-11-5)  [being converted into a functional behavior model.](#page-11-5)

[different atomic-software components can be evaluated.](#page-12-6)

*Comment:* This requirement captures the conversion of all the meta classes defined in

tures the classes for the second case.

[internal behavior by means of a BMT.](#page-12-4)

on the AUTOSAR meta model classes, defined in the parts of the AUTOSAR

the software component template which are relevant for functional behavior modeling and classes that are relevant for modeling the software component environment, used to perform simulation experiments. This requirement cap-

**[\[UC\\_ATBM\\_00002\]](#page-12-3)**: [The user aims to model and simulate the functional be](#page-12-4)[havior of one selected atomic software component in combination with an](#page-12-4) 

**[\[UC\\_ATBM\\_00003\]](#page-12-5)**: [The user aims to model and simulate the functional be](#page-12-6)[havior of several atomic software components together in a BMT, in order to](#page-12-6)  [do simulation experiments, where the interaction of the functional behavior of](#page-12-6) 

chapter [4.](#page-15-0) As a result of the conversion a model frame for the environment model is being created containing information about RTEEvents and

meta model relevant for functional behavior modeling (see chapter 4).

52 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-51-0"></span>**6 Appendix**

<span id="page-51-2"></span><span id="page-51-1"></span>**6.1 References**

[1] Glossary

<span id="page-51-3"></span>[2] Methodology

<span id="page-51-9"></span>[6] Metamodel

**6.1.1 Normative References**

AUTOSAR\_TR\_Glossary.pdf

AUTOSAR\_TR\_Methodology.pdf

<span id="page-51-5"></span>[4] Specification of ECU Resource Template

AUTOSAR\_TPS\_SystemTemplate.pdf

AUTOSAR\_MMOD\_MetaModel.eap

<span id="page-51-10"></span>[7] Template UML Profile and Modeling Guide AUTOSAR\_TemplateModelingGuide.pdf

[9] Specification of the Virtual Function Bus

AUTOSAR\_FeatureDefinition.pdf

<span id="page-51-8"></span>[12] Interoperability of Authoring Tools

AUTOSAR\_TemplateFormalizationGuide.pdf

[10] Requirements on Interaction with Behavioral Models,

<span id="page-51-7"></span>[11] Specification of Feature Definition of Authoring Tools

AUTOSAR\_TR\_InteroperabilityOfAutosarTools.pdf

AUTOSAR\_RS\_InteractionWithBehavioralModels.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

AUTOSAR\_TPS\_ECUResourceTemplate.pdf

<span id="page-51-4"></span>[3] Software Component Template

<span id="page-51-6"></span>[5] Specification of System Template

[8] Template Formalization Guide

AUTOSAR\_EXP\_VFB.pdf

53 of 53 Document ID 205: AUTOSAR\_TR\_InteractionWithBehavioralModels - AUTOSAR Confidential -

<span id="page-52-2"></span>[13] Specification of Graphical Notation

<span id="page-52-1"></span>[14] Model Persistence Rules for XML

[intro.pdf](http://www.msr-wg.de/%20medoc/download/msrsw%1f/v222%1f/%1fmsrsw-tr-intro/msrsw-tr-intro.pdf)

AUTOSAR\_TR\_GraphicalNotation.pdf

AUTOSAR\_TR\_XMLPersistenceRules.pdf

<span id="page-52-3"></span><span id="page-52-0"></span>**6.1.2 Normative References to External Documents** [15] ASAM-MCD-2MC V2.0 / MSRSW V2.2.0. 2001.

http://www.msr-wg.de/ [medoc/download/msrsw/v222/msrsw-tr-intro/msrsw-tr-](http://www.msr-wg.de/%20medoc/download/msrsw%1f/v222%1f/%1fmsrsw-tr-intro/msrsw-tr-intro.pdf)