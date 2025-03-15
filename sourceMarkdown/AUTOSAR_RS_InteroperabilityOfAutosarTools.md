**Document Title** Requirements on Interoperability

**Document Change History**

• editorial changes

• editorial changes

of the TR\_IOAT

points

Administration • Legal disclaimer revised

Administration • Legal disclaimer revised

— AUTOSAR CONFIDENTIAL —

extended

• added use case and requirements for the description of data exchange

• added use case section that was part

• added requirement for naming conventions [\[RS\\_IOAT\\_00003\]](#page-32-0)

• improved requirements traceability • harmonized document structure

• minor editorial changes

• Document meta information

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

• Small layout adaptations made

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

**Document Identification No** 101

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

1 of 39

2013-03-15 4.1.1 AUTOSAR

2011-05-13 3.2.1 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

of Autosar Tools

• "'Advice for users"' revised • "'Revision information"' added

Administration • Legal disclaimer revised

Administration • Initial release

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2 of 39

Administration

3 of 39

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

4 of 39

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Requirements Tracing](#page-10-0) 11

[3 Use-Cases \(non normative\)](#page-11-0) 12

[4 Requirements](#page-32-1) 33

[A Glossary](#page-35-0) 36

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

[\[RS\\_IOAT\\_00001\] Support data exchange](#page-32-2) . . . . . . . . . . . . . . . . . . . . 33 [\[RS\\_IOAT\\_00002\] Standardize the handling of errors in AUTOSAR models](#page-32-3) . 33 [\[RS\\_IOAT\\_00003\] Provide naming conventions](#page-32-0) . . . . . . . . . . . . . . . . . 33 [\[RS\\_IOAT\\_00004\] Standardized Authoring Support Data](#page-33-0) . . . . . . . . . . . . 34 [\[RS\\_IOAT\\_00007\] AUTOSAR Example Data Exchange Point Description](#page-33-1) . . 34 [\[RS\\_IOAT\\_00008\] AUTOSAR Baseline of Data Exchange Point](#page-33-2) . . . . . . . . 34

[3.1 Usage within the different steps of top-down functional development](#page-11-1) . 12 [3.2 Support for subcontracting](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.3 Support of different Versions of Meta-Model](#page-13-0) . . . . . . . . . . . . . . . 14 [3.4 Concurrent modeling](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.4.1 Renaming model elements](#page-14-0) . . . . . . . . . . . . . . . . . . . 15 [3.4.2 Updating of model elements](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [3.4.3 Moving of elements from one namespace to another](#page-16-0) . . . . . 17 [3.4.4 Parallel development of models](#page-16-1) . . . . . . . . . . . . . . . . . 17 [3.5 Direct exchange of AUTOSAR model in tool-chain](#page-16-2) . . . . . . . . . . . . 17 [3.6 Shipment of AUTOSAR models and related artifacts](#page-18-0) . . . . . . . . . . 19 [3.7 Filter and merge AUTOSAR models](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [3.8 Handling of identical double definitions](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [3.9 Description of Data Exchange Points](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 [3.9.1 Support for Detection of Incompatibilities](#page-21-0) . . . . . . . . . . . 22 [3.9.2 Validation of Models](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [3.9.3 Machine Readable Language](#page-25-0) . . . . . . . . . . . . . . . . . . 26 [3.9.4 Authoring and Lifecycle](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27

[1.1 Scope of this document](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Terminology](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3 Document Conventions](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.4 Guidelines](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

5 of 39

**References**

<span id="page-5-2"></span>[2] Meta Model

<span id="page-5-1"></span>[1] Interoperability of AUTOSAR Tools

AUTOSAR\_MMOD\_MetaModel

<span id="page-5-5"></span>[5] Requirements on AUTOSAR Features

<span id="page-5-3"></span>[3] Standardization Template

AUTOSAR\_RS\_Main

AUTOSAR\_RS\_Features

<span id="page-5-7"></span>[7] Generic Structure Template

<http://www.asam.net>

<span id="page-5-0"></span>**1 Introduction**

6 of 39

AUTOSAR\_TR\_Methodology

<span id="page-5-4"></span>[4] Main Requirements

<span id="page-5-6"></span>[6] Methodology

AUTOSAR\_TR\_InteroperabilityOfAutosarTools

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

<span id="page-5-8"></span>[8] Container Catalog XML Model Specification

<span id="page-5-9"></span>[9] Interoperability Of Autosar Tools Supplement

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_TR\_InteroperabilityOfAutosarToolsSupplement

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

<span id="page-5-10"></span>[10] Software Process Engineering Meta-Model Specification

This document collects the requirements on the Interoperability of Autosar

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

<span id="page-6-0"></span>**1.1 Scope of this document**

Tools specification (IAOT) [\[1\]](#page-5-1).

7 of 39

1. The AUTOSAR metamodel[\[2\]](#page-5-2) is a UML2.0 model that defines the language for describing AUTOSAR systems. The AUTOSAR metamodel is a graphical representation of a template. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes and OCL (object constraint

2. An AUTOSAR model is an instance of the AUTOSAR metamodel. The information contained in the AUTOSAR model can be anything that is representable according to the AUTOSAR metamodel. The AUTOSAR model can be stored in many different ways: it might be a set of files in a file system, an XML stream, a

3. The AUTOSAR XML Schema is a W3C XML schema that defines the language for exchanging AUTOSAR models. This Schema is derived from the AUTOSAR

4. An AUTOSAR XML description describes the XML representation of an AUTOSAR model. The AUTOSAR XML description can consist of several fragments (e.g. files). Each individual fragment must validate successfully against

5. An AUTOSAR tool is a software tool which supports interpreting, processing

6. An Metadata includes pertinent information about data, including information

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

language) are used for defining specific semantics and constraints.

database or memory used by some running software tools, etc.

and/or creating of AUTOSAR XML descriptions

metamodel and defines the AUTOSAR data exchange format.

about the authorship, versioning, access-rights, timestamps etc.

<span id="page-7-0"></span>**1.2 Terminology**

the AUTOSAR XML Schema.

8 of 39

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

<span id="page-8-0"></span>**1.3 Document Conventions**

([\[3\]](#page-5-3)).

9 of 39

Traceability ([\[3\]](#page-5-3)).

Existing specifications shall be referenced (in form of a single requirement). Differences to these specifications are specified as additional requirements. All Require-

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Used technical

Each Requirement shall only contain one requirement. A Requirement is atomic

<span id="page-9-0"></span>**1.4 Guidelines**

• Redundancy

ments.

• Clearness

• Atomicity

• Testability

• Traceability

10 of 39

ments shall have the following properties:

terms that are not in the glossary must be defined.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

if it cannot be split up in further requirements.

[\[RS\\_IOAT\\_00001\]](#page-32-2) [\[RS\\_IOAT\\_00002\]](#page-32-3)

[\[RS\\_IOAT\\_00004\]](#page-33-0) [\[RS\\_IOAT\\_00007\]](#page-33-1) [\[RS\\_IOAT\\_00008\]](#page-33-2) [\[UC\\_IOAT\\_00011\]](#page-21-1) [\[UC\\_IOAT\\_00012\]](#page-22-0) [\[UC\\_IOAT\\_00013\]](#page-22-1) [\[UC\\_IOAT\\_00014\]](#page-24-0) [\[UC\\_IOAT\\_00015\]](#page-29-0) [\[UC\\_IOAT\\_00018\]](#page-29-1) [\[UC\\_IOAT\\_00022\]](#page-28-0) [\[UC\\_IOAT\\_00030\]](#page-25-1) [\[UC\\_IOAT\\_00041\]](#page-25-2) [\[UC\\_IOAT\\_00090\]](#page-27-0) [\[UC\\_IOAT\\_00092\]](#page-28-1)

[\[RS\\_IOAT\\_00003\]](#page-32-0)

[\[UC\\_IOAT\\_00100\]](#page-30-0)

The following table references the requirements specified in [\[4\]](#page-5-4), [\[5\]](#page-5-5) and links to the

**Table 2.1: RequirementsTracing**

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

<span id="page-10-0"></span>**2 Requirements Tracing**

<span id="page-10-3"></span>**[RS\_BRF\_01028]** AUTOSAR shall provide

<span id="page-10-2"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

groups

<span id="page-10-1"></span>**[RS\_Main\_00301]** AUTOSAR shall specify

**Requirement Description Satisfied by**

naming conventions for symbols in its documentation

exchange formats to support work-share in large inter and intra company development

profiles for data exchange to support work-share in large inter- and intra-company development groups

fulfillments by this document.

11 of 39

<span id="page-11-0"></span>**3 Use-Cases (non normative)**

methodology must nonetheless be provided.

velopment process.

**AUTOSAR models**.

model (see [\[6\]](#page-5-6)).

listed below.

**opment**

ECUs progresses. c*()*

to tool interoperability:

12 of 39

This chapter describes use-cases for the interoperability of AUTOSAR tools. The intention of these use cases is to point out potential problems that might occur when exchanging AUTOSAR models (represented as AUTOSAR XML descriptions) in a de-

It is NOT intended to define a standardized AUTOSAR process. **The use-cases are EXAMPLES that are intended to highlight potential problems while exchanging**

Each use-case defined in this document has its unique identifier starting with the prefix

Please note the different levels between the use cases described here and the use cases (also called "capability patterns") described in the AUTOSAR methodology

The use cases in the methodology focus on the logical tasks and their work products and do not address the aspects of using different tools, as the use cases do which are

The same task of the methodology may be performed by various AUTOSAR tools. On the other hand one particular AUTOSAR tool may be used to perform several different tasks. When different tools are used in a project, the logical data flow described by the

<span id="page-11-1"></span>**3.1 Usage within the different steps of top-down functional devel-**

<span id="page-11-2"></span>**[UC\_IOAT\_00005] Usage within the different steps of top-down functional development** d When developing a system using the top-down approach, the AUTOSAR models are first initiated as outlines, then refined, and updated by the OEM or the supplier through successive iteration loops as the development of the network and the

This development process includes for example the following steps which are related

(Action: exchange of incomplete models between tools within a company)

— AUTOSAR CONFIDENTIAL —

• The AUTOSAR model may be created to a given level of granularity by the OEM

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

proprietary database or created manually from scratch.

• The incomplete result may be edited by another tool and/or person.

and then passed over to another department or to a supplier.

• The initial AUTOSAR model may be automatically generated out of an existing

(Action: conversion of data from a proprietary database to the AUTOSAR format)

"UC\_IOAT" (meaning Use Case - Interoperability of AUTOSAR Tools).

(Action: exchange of partial models between tools that are used in different com-

• It may be the case that only a subset of the whole AUTOSAR model is passed to a supplier. The supplier may need to make sure that all required information is available. The possible partitioning of an AUTOSAR model is defined using atpSplitable. Therefore AUTOSAR tools shall be able to handle partial

(Action: extraction of an AUTOSAR model out of the full AUTOSAR model, so that the extracted model only contains the information that is required by another

2. a subset of the specification of a particular model element (all components,

3. a combination of these two: Only some components with only a subset of

• A supplier may be contracted to implement an AUTOSAR software component. The supplier needs to return a complete AUTOSAR model for the implemented component. The OEM might need to evaluate if the AUTOSAR model is complete

(Action: check if a model that is returned from another party only contains valid changes. E.g. only the AUTOSAR software component was changed. The inter-

• At some point in time some AUTOSAR models may need to be integrated / merged. Potential collisions need to be resolved. Two cases need to be dis-

**–** "integrated" means that a component is incorporated into an existing system. Even if a component can be considered as a partial model of an system wide AUTOSAR model, there are still some tasks to be performed as defined in

**–** "merged" means that a partial model is integrated into an existing model. The main motivation for this is concurrent modeling, variant handling, differ-

ent responsibilities along e.g. a component development process.

**[UC\_IOAT\_00001] Integrate extracts from an AUTOSAR model of an OEM passed for further refinement and implementation to a supplier** d Automotive systems are

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

Please refer also to [\[UC\\_IOAT\\_00009\]](#page-19-2), [\[UC\\_IOAT\\_00004\]](#page-13-2), [\[UC\\_IOAT\\_00010\]](#page-19-3)

party; check if model was changed while it was sent to another party).

but not all data of the components e.g. not Internal Behavior)

This use-case has different aspects: partial model can mean:

1. a subset of model elements (e.g. only some components)

in order to facilitate further processing in the AUTOSAR tool chain

the AUTOSAR Methodology (e.g. define mappings). ([\[6\]](#page-5-6))

panies)

models (e.g. with dangling references)

the component description.

face descriptions were not changed).

<span id="page-12-0"></span>**3.2 Support for subcontracting**

tinguished:

13 of 39

developed by several companies. An OEM could develop a system until a given granularity is reached and then pass the further development to one or more suppliers. c

For example, an OEM defines a coarse-grained architecture of software components, their interfaces, and connectors between them. This architecture is refined and implemented by some suppliers. The suppliers are not allowed to change any interfaces

Otherwise this would lead to problems during the integration phase. The OEM needs to find out which changes have been made on the models by the suppliers. Therefore,

Additionally, a formal mechanism for explicitly describing which parts of a model may be modified or extended by suppliers could avoid misunderstandings and conflicts during

Authoring tools could evaluate the access rights and warn the user if he tries to modify

Such mechanisms can easily be based on proper distribution to sub-models (using the stereotype atpSplitable. In this case the meta data in the ASAM catalog

This use-case applies in particular to AUTOSAR authoring tools which are used to

<span id="page-13-3"></span>**[UC\_IOAT\_00002] Dealing with changes of the AUTOSAR meta model over time** d The AUTOSAR meta-model and the derived AUTOSAR data exchange format will change over time. It SHALL be predictable whether tools (potentially with different

<span id="page-13-2"></span>**[UC\_IOAT\_00004] Allowing for concurrent work on the same mode** d A complete system can be represented as a big AUTOSAR model. Several co-workers, departments or even companies are concurrently working on parts of the model. The follow-

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

*()*

c*()*

14 of 39

which were defined by the OEM.

(see [\[8\]](#page-5-8)) can indicate the changed artifacts.

<span id="page-13-1"></span>**3.4 Concurrent modeling**

create and maintain AUTOSAR XML descriptions.

integration of the results.

a tool that checks differences between models is required.

elements he is not allowed to edit (the details are explained in [\[7\]](#page-5-7)).

<span id="page-13-0"></span>**3.3 Support of different Versions of Meta-Model**

underlying meta model versions) can exchange AUTOSAR models.

ing sections describe some more detailed scenarios. c*()*

A more fine-grain control can be performed using specific Collections.

Concurrent development is restricted to PackageableElements. It should always be clear who is responsible for a particular PackageableElement. The representation of this responsibility is not in the scope of AUTOSAR. It could be handled in the catalog.

In addition to this, concurrent development can be handled by split the work into artifacts such that one party can handle the artifact on his own. This is supported by application of the stereotype atpSplitable. There is no more concurrency than

Parties X and Y work on model A. Elements of the model are connected to elements

• Model A is passed on to party Y for further refinement (indicated by the

• Party Y returns modified element to party X. Party X has to merge modified data. X faces a problem: Party X uses the element "BrakControl", which is no longer

If party X identifies elements by their name, party X has no way to decide if "BrakControl" was deleted and a completely new independent element "BrakeControl" has been

In the latter case, keeping all the original associations of "BrakControl" to other model

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

• Party Y modifies the model and renames "BrakControl" to "BrakeControl"

• Party X has model A, which contains an element "BrakControl"

provided by atpSplitable.

<span id="page-14-0"></span>**3.4.1 Renaming model elements**

of Model B, which is local to party X (see Figure [3.1\)](#page-15-1).

trace arrow in the diagram)

introduced or if "BrakControl" was renamed.

elements would make sense, in the former it would not.

existent in the new model.

15 of 39

Model A [updated]

BrakeControl [updated]

«trace»

Model A [merged]

BrakeControl [merged]

Rename

<span id="page-15-1"></span>**Figure 3.1: Concurrent modeling - renaming of elements**

This scenario is similar to the renaming scenario; it differs only in the workflow (see

• Model A is passed on to Party Y for further refinement (indicated by the

• Party Y uses the model and connects model elements to element of its own model

• While party Y is using model A, party X detects a problem in its model, fixes it

• Party Y has to merge the modified data. Y faces the same problems as in the first renaming scenario: Party Y uses the element "BrakControl", which is no longer

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

• Party X has the Model A, which contains an element "BrakControl"

and wants to provide the updated model to party Y.

Party Y

Figure [3.2\)](#page-16-3):

B

16 of 39

party X

Model A [source]

Model A [remote]

<span id="page-15-0"></span>**3.4.2 Updating of model elements**

trace arrow in the diagram

existent in the new model

BrakControl[source]

«trace»

BrakControl [remote]

Model B

X

Model A [updated]

BrakeControl [updated]

Update

«trace» «trace»

<span id="page-16-3"></span>X X [merged]

**Figure 3.2: Concurrent modeling - updating of elements**

If an element is moved from one AUTOSAR name space to another, this is basically the same as a rename, since model elements are identified by their fully qualified name

This scenario is basically similar to the scenarios described in sections [3.4.1](#page-14-0) and [3.4.2.](#page-15-0)

Several developers might create models in parallel. Each of them works on his local version of a model. At some point of time it turns out, that developer A needs some

It should be possible that developer A can create a reference to the elements of devel-

Another issue which might occur is that developer A and developer B both model the same content. The authoring tool should support merging the models of developer A

**[UC\_IOAT\_00006] Support for direct exchange of AUTOSAR models in a toolchain** d This use case describes how information could be exchanged between au-

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

which is the concatenation of all shortNames up to the root of the model.

Model A [merged]

Model B [merged]

BrakeControl [merged]

Party Y

party X

Model A [source]

BrakControl[source]

Model A [remote]

BrakControl [remote]

<span id="page-16-0"></span>**3.4.3 Moving of elements from one namespace to another**

model elements that are in the responsibility of developer B.

oper B, even if the content is not available in his local copy.

<span id="page-16-2"></span>**3.5 Direct exchange of AUTOSAR model in tool-chain**

and B. It should be able to detect potential conflicts.

17 of 39

Model B

<span id="page-16-1"></span>**3.4.4 Parallel development of models**

Supplier

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

implement and refine system description

**.XML** refined system description: System

**.XML** extract from OEM ssystem description: System

**.XML** extended system description: System

extract system description for supplier

thoring tools. In this use case each tool exports the AUTOSAR model to an XML

• An OEM might import some data from an existing database and create an initial

• An extract of the AUTOSAR model is passed to a supplier for further refinement.

This scenario implies that each tool in the tool chain is able to handle all information

This exchange is not limited to file exchange but can also be performed using cut and paste. Regardless of the physical level, AUTOSAR XML description is the only

OEM

edit system description

Extract Tool

Authoring Tool 3

**Figure 3.3: Tool Chain**

— AUTOSAR CONFIDENTIAL —

description which is then directly imported by the next tool. c*()*

AUTOSAR model using "Authoring tool 1".

standardized exchange format for model elements.

generate AUTOSAR model from existing data

existing data

18 of 39

• The result is extended by the "Authoring tool 2".

created by any other tool which was used in the chain before.

**.XML** initial system description: System

Authoring Tool 1 Authoring Tool 2

A scenario for a direct exchange is:

<span id="page-18-0"></span>**3.6 Shipment of AUTOSAR models and related artifacts**

needs to find out if all information has been transmitted correctly.

tional meta information for data exchange is available:

agreed between the involved parties.

behavior modeling tool.

catalog.

19 of 39

shared into the folder.

fied by AUTOSAR, e.g. specific model files of behavior modeling tools. c*()*

information and information about new / deleted artifacts.

correctly.

**[UC\_IOAT\_00008] An AUTOSAR model and related artifacts are shipped from one party to another.** d If two parties exchange an AUTOSAR model, the receiver needs to know the AUTOSAR model that can be shipped via several files has been received

As an example, OEM wants to send information to tier-1 supplier. OEM wants to lock certain model elements so that the tier-1 is not allowed to change them. The tier-1

The meta-data for data exchange could additionally list further files that are not speci-

The following work flow describes how an AUTOSAR model could be handled, if addi-

• In addition to the AUTOSAR model itself, additional artifacts in electronic form need to be shipped as well, e.g. the component's object code or a model of a

• The AUTOSAR model is very likely split into sub-models. The relevant artifacts and roles of the sub-model needs to be specified. This needs to be mutually

• In a collaborative exchange scenario, the sender also wants to submit version

• The sender might also want to add some meta-data that describes which parts of the AUTOSAR model may be changed and which are not allowed to be changed.

ments to be submitted to a supplier. The meta-data for data exchange is stored into a file when the collection is complete. This file could be called a manifest or

The OEM could create a specific folder in the model repository and names it after the characteristics of the information exchange. The catalog file is checked into this folder. Now, all versions of model files that are part of the exchange are

As a result, the OEM gets a comprehensive description of the model interchange without touching the model files themselves. The catalog file could contain information about which parts of the AUTOSAR model are allowed to be changed.

Now the OEM repeats the same activity for model interchange with a different supplier who is responsible for refinement of another part of the AUTOSAR model

Let's assume that the collection of model files submitted to the two suppliers is identical with respect to the version of the models. The OEM is now capable of

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

— AUTOSAR CONFIDENTIAL —

and therefore the access rights for the second supplier are different.

**Workflow at the OEM's site** In this case an OEM gathers a collection of model ele-

recognizing that model files submitted to different suppliers are exactly identical

the AUTOSAR authoring tool in use. The latter takes the catalog file as the basis for the actual import of AUTOSAR models. Access rights as well as other metainformation would most likely be taken over by the AUTOSAR authoring tool.

The supplier now implements the behavior of received AtomicSwComponent-Types. The implementation of the behavior has an impact on the Implementation description of AtomicSwComponentTypes. Therefore, the version of the Implementation must be changed. It is not subject of Interoperability to

The supplier then exports the work results to the common AUTOSAR model format. In addition, the AUTOSAR authoring tool would create a new catalog file that indicates which file contains the extended version of the Implementation.

Now the supplier submits catalog file in combination with model files back to the OEM. The latter takes the received catalog file and checks it for differences with the submitted file. Of course this only allows for checking of differences on filelevel. However the OEM does only have to check the parts of the AUTOSAR

<span id="page-19-2"></span>**[UC\_IOAT\_00009] Filter and merge AUTOSAR models** d A filtered subset of an AUTOSAR model is passed to a supplier. The modified model needs to be merged

If the model contains variants, it may not be possible that all variants can be bound before the merging, depending on the binding time. Hence, an AUTOSAR tool needs to be aware that the model that has been modified by the supplier contains variants

<span id="page-19-3"></span>**[UC\_IOAT\_00010] Handling of identical double definitions** d When working on one particular component, there are ARElements which need to be known but do not directly belong to the component. In this case the deliverable of the component develop-

By this, the component also documents how it was built. But in the integration step,

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

**Workflow at the supplier's site** The supplier receives the catalog file and feeds it to

although the access rights might be different.

determine how and by whom the version is changed.

model that is stored in changed files.

that need to be bound at a later time. c*()*

20 of 39

<span id="page-19-0"></span>**3.7 Filter and merge AUTOSAR models**

back into the original model after being modified by the supplier.

<span id="page-19-1"></span>**3.8 Handling of identical double definitions**

ment step may contain these objects such that it is "self contained".

this leads to duplicate elements which in fact are no duplicates. c*()*

The possible subsets are limited to the application of atpSplitable.

When integrating such self contained components, these definitions may appear in the deliverable of all these components. As long as they are identical this is not a problem per se. But it violates the constraint that only the atpSplitkeys and their containers may be repeated in the different partial models. Nevertheless this use case needs to

This use case relates to ARElement such as PortInterface, CompuMethod, SwBaseType, ApplicationDataType, ImplementationDataType, Unit,

The tools and guidelines that are referred in this section are described in chapter [Glos-](#page-35-0)

**Autosar Specification Author** An engineer that authors AUTOSAR standard spec-

**Tool Vendor of Producing Tool** The vendor of the AUTOSAR Tool that produces an

**Tool Vendor of Consuming Tool** The vendor of the AUTOSAR Tool that consumes

**Data Exchange Point Harmonization Group** A group of engineers and managers that is responsible for the harmonization of Data Exchange Points.

**Profile Analyzer** An engineer that analyzes profiles for data exchange points. He

**Group of Tool Vendors and Users** A group that discusses interoperability issues and

**Producer of AUTOSAR Model (M1)** An user that produces an AUTOSAR Model (M1)

**Consumer of AUTOSAR Model (M1)** An user that consumes an AUTOSAR Model

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

analyzes e.g. the consistency and completeness of a single profile or checks

ifications. E.g.: The author of the AUTOSAR Generec Structure Template or

PhysicalDimension, DataConstr, PortPrototypeBlueprint.

[sary.](#page-35-0) The following actors of use cases are referenced in this section:

**Profile Author** An engineer that authors profiles for data exchange points.

be handled properly.

Please refer also to [\[UC\\_IOAT\\_00005\]](#page-11-2).

AUTOSAR SWS COM.

AUTOSAR Model.

an AUTOSAR Model.

tries to jointly identify fixes.

using an AUTOSAR Tool.

21 of 39

(M1) using an AUTOSAR Tool.

<span id="page-20-0"></span>**3.9 Description of Data Exchange Points**

**Tool Vendor** The vendor of the AUTOSAR Tool

multiple profiles for potential incompatibilities.

<span id="page-21-0"></span>**3.9.1 Support for Detection of Incompatibilities**

to describe the provided and expected data.

voked by the aforementioned use cases)

the final AUTOSAR model is available.

Model of the consuming tool.

Model of the producing tool.

Invokes [\[UC\\_IOAT\\_00013\]](#page-22-1)

4. Analyze and discuss differences

Tool, Group of Tool Vendors and Users

Tools / Guidelines: Profile Authoring Tool

Tools / Guidelines: Profile Authoring Tool

3. Identify incompatibilities and unspecified aspects.

how to deal with the differences.

tools or tools and reference profiles:

a Reference

Tool

22 of 39

In early phases of a project it is often not yet possible to validate the interoperability between partners and tools by providing complete AUTOSAR models, which make use of all relevant features. The profile approach SHALL help identifying potential interoperability issues and responsibilities in early phases of the project. E.g. the profile approach could provide a checklist that can be filled in by the partners in order

This section describes use cases that illustrate how to identify incompatibilities between

• [\[UC\\_IOAT\\_00011\]](#page-21-1) Support for Detection of Incompatibilities between Tools

<span id="page-21-1"></span>**[UC\_IOAT\_00011] Support for Detection of Incompatibilities between Tools** d

**Description** Find potential interoperability issues between tools and organizations by

**Post Conditions** Risk of interoperability issues reduced. Differences in profiles of

**Actors** Tool Vendor of Consuming Tool, Tool Vendor of Producing

**Guidelines** Profile Authoring Tool, Profile Compatibility Checker

**Basic Flow** 1. Describe the profile that defines the requirements on the Autosar-

Tools / Guidelines: Profile Compatibility Checker Tool

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

2. Describe the profile that defines the assurance with regards to the Autosar

checking compatibility of their data exchange points. This is possible even before

producing and consuming tools have been identified, agreed-upon plan exists on

• [\[UC\\_IOAT\\_00012\]](#page-22-0) Support for Detection of Incompatibilities between a Tool and

• [\[UC\\_IOAT\\_00013\]](#page-22-1) Identify Incompatibilities of Profiles (sub use case that is in-

Goal: Get the tool chain running.

**[UC\_IOAT\_00012] Support for Detection of Incompatibilities between a Tool and**

**Description** Reduce risk of interoperability issues by identification of incompatibilities

Tool vendors can focus on the implementation of the harmonized aspects in order to ensure applicability in many tool chains. If multiple tools are compatible with a single reference profile, then it is more likely that they can successfully exchange

The reference profile can be created within the scope of the AUTOSAR standardization, a group of tool vendors and users or even within the scope of an individual

monized exchange points. Conformance of a tool w.r.t. a reference profile has been evaluated as OK or as failed. Incompatibilities have been identified and a decision has been made on where to adapt the tool and on where to adapt the

**Post Conditions** Risk of interoperability issues reduced by increased support for har-

**Actors** Data Exchange Point Harmonization Group, Tool Vendor of

2. Describe the data that can be produced or consumed by the tool.

**Description** Identify the incompatibilities between two profiles. Start comparison on

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

simple, high-level aspects of the profiles in order to find the conceptual incompatibilities first. If the profiles are incompatible on this level, then it is not required to spend effort for analysis of the details. If no severe incompatibilities are identified

Producing Tool, Tool Vendor of Consuming Tool

**Guidelines** Profile Compatibility Checker Tool

by GroupToolVendorsAndUsers

Invokes [\[UC\\_IOAT\\_00030\]](#page-25-1)

Invokes [\[UC\\_IOAT\\_00013\]](#page-22-1)

5. Fix incompatibilities

<span id="page-22-1"></span>c*[\(RS\\_Main\\_00301\)](#page-10-1)*

23 of 39

4. Analyze and Discuss Differences

**[UC\_IOAT\_00013] Identify Incompatibilities of Profiles** d

**Basic Flow** 1. Identify and agree on suitable reference profile

3. Identify incompatibilities and unspecified aspects.

on higher levels, then a more detailed analysis can follow.

5. Fix incompatibilities

of tool with a harmonized reference profile.

<span id="page-22-0"></span>c*[\(RS\\_Main\\_00301\)](#page-10-1)*

**a Reference Profile** d

data later on.

reference profile.

project.

It is assumed that the identification of incompatibilities involves manual as well as

As a side effect, this use case identifies parts of the profiles which are not comparable since essential information is missing and should be added by a ProfileAu-

E.g. Compare the step(s) in the methodology and the intended use and continue

2. The Profile Compatibility Checker Tool matches the various properties of the profiles. E.g. show the matching properties "methodology deliverable", "intended use" and "meta-classes" of the profiles side by

3. For formalized properties the Profile Compatibility Checker Tool calculates some analysis hints. E.g. it calculates, if the consuming tool

4. The ProfileAnalyzer starts visual inspection of the high-level descriptions.

6. He potentially request additional information from the tool vendors in order

**Post Conditions** Differences in profiles have been identified and parts of the profiles

are identified which are not comparable due to missing information.

requires data that is not produced by the producing tool.

Goal: Configure tool according to contract, continuously validate contract.

by a Port of a SoftwareComponent that is mapped to a specific ECU.

A profile for a specific data exchange point can describe the completeness and correctness of an AUTOSAR model. This includes the distinction between data that is relevant for the follow-up activities and data that might be in the model and can safely be ignored. E.g.: An RTE generator might require completeness of software components that are mapped to the current ECU while it may ignore incomplete software components that are mapped to other ECUs. The profile could declare a filter based on the used meta-class and additional queries that take the context within the AUTOSAR model into consideration. E.g.: A SenderReceiverInterface is relevant if it is referenced

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

automated steps.

**Actors** Profile Author

side.

c*[\(RS\\_Main\\_00301\)](#page-10-1)*

24 of 39

<span id="page-23-0"></span>**3.9.2 Validation of Models**

**Basic Flow** 1. Load the profiles

with required meta-model coverage, etc.

5. And continues with the details.

to be able to complete the analysis.

**Guidelines** Profile Compatibility Checker Tool

thor.

Additionally: If AUTOSAR allows different modeling patterns for describing the same semantics, the profile should be able select the recommended pattern(s). E.g.: The semantics of a linear compu method can be described using a CompuMethod with category "LINEAR" or category "RAT\_FUNC". The profile should that only one alternative

is allowed. E.g. never use "RAT\_FUNC" for linear CompuMethods.

tosarValidationTool. This validation can be used to e.g.:

produced AUTOSAR models against the profile.

AUTOSAR models against an agreed profile.

AUTOSAR models against an agreed profile.

the consumable AUTOSAR models against the profile.

• [\[UC\\_IOAT\\_00014\]](#page-24-0) Validate Compliance of Models with Respect to

• [\[UC\\_IOAT\\_00041\]](#page-25-2) Communicate Requirements on Data to Upstream Tool

**Description** AUTOSAR models are validated against a defined profile using the Au-

• Check if the produced data conforms to the data exchange point that was

• Test the data exchange point description of a producing tool by checking the

• Test the data exchange point description of a consuming tool by checking

• Test the producing tool by checking the conformance of the produced

• Test the consuming tool by checking the conformance of the consumable

profile. For rules that are not implemented by the tool or require visual inspection by an engineer, the AutosarValidationTool lists the locations in the AUTOSASR

2. Configure validation rules according to the profile (it is assumed that the actual implementation of the rules is provided by the AUTOSAR Validation

**Post Conditions** List of validation messages which describe violations with respect to

**Actors** Producer of AUTOSAR Model (M1), Consumer of AUTOSAR Model

6. List locations that require visual inspection by an engineer

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

<span id="page-24-0"></span>**[UC\_IOAT\_00014] Validate Compliance of Models with Respect to Profile** d

The following use cases are described in this section:

agreed between the partners

model that require manual analysis.

**Guidelines** AUTOSAR Validation Tool

3. Read AUTOSAR model

5. List violations against profile

**Basic Flow** 1. Read Profile for Data Exchange Point

(M1)

25 of 39

Tool)

4. Run validation

<span id="page-25-2"></span>**[UC\_IOAT\_00041] Communicate Requirements on Data to Upstream Tool** d

**Description** Make sure that the upstream tool knows what the downstream tool ex-

**Post Conditions** The upstream tool knows what is expected or not supported by the

**Basic Flow** 1. Read agreed Profile for Data Exchange Point that describes the ca-

of the rules is provided by the validation engine of the tool)

3. (optional) Configure UI in order to avoid not allowed patterns

rule was not implemented or it is not formalized)

2. Select / Deselect / Configure validation rules of AUTOSAR Authoring Tool according to the profile (it is assumed that the actual implementation

7. List locations that require visual inspection by an engineer (e.g. because a

The properties of the language for describing Data Exchange Points are related to

**Description** Machine readable language that allows the description of a data ex-

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

change point. This language essentially selects a subset of the AUTOSAR tem-

aspects of AUTOSAR descriptions that depend on the step in the methodology.

**Post Conditions** The description of a Data Exchange Point is available

that he knows what data to fill in and which modeling patterns to avoid.

**Actors** Producer of Autosar Model (M1)

pabilities of the consuming tool.

**Guidelines** AUTOSAR Authoring Tool

4. Read AUTOSAR model

<span id="page-25-0"></span>**3.9.3 Machine Readable Language**

plates for an intended use.

**Actors** Profile Author

26 of 39

6. List violations against the profile

The following use case is described in this section:

<span id="page-25-1"></span>**[UC\_IOAT\_00030] Describe Data Exchange Point** d

• [\[UC\\_IOAT\\_00030\]](#page-25-1) Describe Data Exchange Point

5. Run validation

c*[\(RS\\_Main\\_00301\)](#page-10-1)*

downstream tool. The Producer of the Autosar Model (M1) can get guidance so

c*[\(RS\\_Main\\_00301\)](#page-10-1)*

pects.

(e.g. tool, in/out, referenced assets, referenced AUTOSAR revision(s))

(e.g. informally describe as free text "Create an ECU Extract and configure the CAN Communication Stack for unsegmented sending and receiving")

(e.g. list of meta-class and meta-attribute names that might be relevant for

(e.g. identification of root elements and queries that show how to find the

(e.g. explicitly exclude meta-classes, meta-attributes, enumeration values,

(e.g. condition when to apply the AUTOSAR defined default value. "do not apply", "always apply if value is missing", "apply on revision update from

(e.g. via queries that identify the subset of the model the consumer guaran-

(e.g. a set of references to parts of the profile which belong together. The

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

(e.g. reference to artifact "ECU System Description")

**Guidelines** Profile Authoring Tool

3. Describe Intended Use

the intended use)

5. Describe relevant constraints

6. Describe relevant spec items

relevant parts of the model)

8. Describe excluded patterns

CATEGORYs, etc.)

9. Describe completeness

10. Describe default values

11. Describe responsibilities

c*[\(RS\\_Main\\_00301\)](#page-10-1)*

27 of 39

<span id="page-26-0"></span>**3.9.4 Authoring and Lifecycle**

tees completeness for)

(e.g. list of relevant constraint IDs)

(e.g. list of relevant spec item IDs)

7. Describe relevant subset of the model

(e.g. description of min multiplicities or constraints)

model that was not able to express the value", ...)

12. Document rationales of decisions for maintainability and reuse

group contains a documentation such as "required for feature a")

Goals: Simplify the authoring and maintenance of profiles for data exchange points

— AUTOSAR CONFIDENTIAL —

**Basic Flow** 1. Describe Overview and Admin Data

2. Describe Artifact in the Methodology

4. Describe relevant subset of the meta-model

[\[UC\\_IOAT\\_00030\]](#page-25-1) describes some parameters that can describe a data exchange point on different levels of abstraction. Especially the configuration of a data exchange point from scratch can be very time consuming. The following use cases address the

• [\[UC\\_IOAT\\_00090\]](#page-27-0) Authoring Support for Profile for Data Exchange Point

• [\[UC\\_IOAT\\_00092\]](#page-28-1) Validate Consistency of Profile. Support Quality

• [\[UC\\_IOAT\\_00018\]](#page-29-1) Gradual Refinement / Incomplete Descriptions

• [\[UC\\_IOAT\\_00100\]](#page-30-0) Cherry-Picking in newer AUTOSAR revisions

• [\[UC\\_IOAT\\_00015\]](#page-29-0) Support for Harmonization of Data Exchange Points

<span id="page-27-0"></span>**[UC\_IOAT\_00090] Authoring Support for Profile for Data Exchange Point** d

**Description** Support the authoring of profiles for data exchange points by e.g.:

references (TechnicalTerms) in descriptions of constraints.

**Post Conditions** Effort for creation of profiles reduced. Risk of incorrect descriptions

**Guidelines** Profile Authoring Tool, Profile Authoring Support Data

**Basic Flow** 1. Load Profile Authoring Support Data using Profile Au-

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

3. Search for existing assets that can be reused using Profile Authoring

2. Select the AUTOSAR revision which the profile is relates to

• Providing a list of referable constraints, names of meta-classes or meta-

• Providing guidance on how derive hints for parts of a profile description from existing .arxml test or example files (e.g. calculation of used meta classes

• Providing Reusable assets (Blueprints) from which a profile can be com-

• Providing hints on relevant constraints or meta-classes by leveraging cross-

• [\[UC\\_IOAT\\_00022\]](#page-28-0) Compose Existing Profiles

attributes, etc. per AUTOSAR Revision

and meta-attributes)

posed or derived.

thoring Tool

Support Data

4. Customize blueprints as needed

Invokes [\[UC\\_IOAT\\_00022\]](#page-28-0)

Invokes [\[UC\\_IOAT\\_00002\]](#page-13-3)

5. Compose assets to an overall profile.

6. Add additional description of the profile.

reduced by reuse

**Actors** Profile Author

28 of 39

topic of authoring and maintenance:

7. Validate the profile (e.g. check if references to meta-classes are valid in the

<span id="page-28-1"></span>**[UC\_IOAT\_00092] Validate Consistency of Profile. Support Quality Assurance** d

• Identify dangling references to not existing meta-classes, constraints

**Post Conditions** Inconsistencies in the profile are identified. Locations that require

**Guidelines** ProfileConsistencyCheckerTool (can also be a feature of a Profile Au-

thoring Tool), Profile Authoring Support Data

**Description** Compose two or more existing profiles to a new profile

4. List locations in the profile that might require manual review

3. List violations against consistency rules

<span id="page-28-0"></span>**[UC\_IOAT\_00022] Compose Existing Profiles** d

**Post Conditions** • New Composed profile.

manual interaction is required.

Tool, Profile Authoring Support Data

• Identify conflicting statements like "I need this meta-class" versus "this meta-

• Documentation its ancestry so that some hints are available that help redo-

• List of locations in the new profile where a composition was not possible or

ing the composition if new versions of existing profiles are released.

**Guidelines** Profile Authoring Tool, Profile Consistency Checker

2. Match the content of the profiles and show it side by side

3. For formal content calculate merged content or report conflicts

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

**Description** Ensure the quality of profile by running consistency checks. E. g.:

Invokes [\[UC\\_IOAT\\_00092\]](#page-28-1) Validate Consistency of Profile. Support Quality

configured AUTOSAR revision).

class is not supported"

**Actors** Profile Author, ProfileAnalyzer

manual review identified.

**Basic Flow** 1. Load profile

c*[\(RS\\_Main\\_00301\)](#page-10-1)*

**Actors** Profile Author

29 of 39

**Basic Flow** 1. Read the profiles

2. Run validation

Assurance

c*[\(RS\\_Main\\_00301\)](#page-10-1)*

4. For non formalized content list the locations that require manual interaction

5. Document the ancestry of the content of the new profile. E.g.: Document from which profile what content in the new profile came from. Document

locations where manual fixes or decisions were required.

**Description** In order to reduce the effort for discussion about interoperability issues

and responsibilities, the profile approach SHALL allow the reuse / refinement of already existing profiles and profile blueprints. This reuse SHALL be enabled for Profile Authors that create profiles and blueprints for the AUTOSAR standard as well as for Profile Authors that refine the AUTOSAR provided pro-

Thus, the tooling and Authoring support data that is used by AUTOSAR Specifi-

E.g. AUTOSAR could standardize some profiles that describe (at least partially) the data that is expected at some selected data exchange points. These harmonized and standardized profiles could be refined gradually by other organizations

ing Support Data available in AUTOSAR and in Real Life projects outside of

**Post Conditions** Refined profile. Initial Tooling Prototype and Profile Author-

**Guidelines** Profile Authoring Tool, Profile Authoring Support Data

3. Document that the profile is derived from a specific blueprint

<span id="page-29-0"></span>**[UC\_IOAT\_00015] Support for Harmonization of Data Exchange Points** d

**Description** Reduce the risk of tool interoperability issues by providing support for the

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

7. Save a list of locations that require manual interaction.

**[UC\_IOAT\_00018] Gradual Refinement / Incomplete Descriptions** d

files and blueprints for real life projects outside of AUTOSAR.

cation Authors should also be accessible in these real life projects.

6. Save the new profile

and the actual development projects.

**Basic Flow** 1. Load existing profile blueprint

<span id="page-29-1"></span>c*[\(RS\\_Main\\_00301\)](#page-10-1)*

AUTOSAR

c*[\(RS\\_Main\\_00301\)](#page-10-1)*

30 of 39

**Actors** Profile Author

2. Copy content

4. Tailor the new profile

5. Document the changes

6. Save the new refined profile

harmonization of data exchange points. E.g. by

• providing harmonized and standardized blueprints that can be reused and tailored to assemble the overall profile. These blueprints could e.g. document the meta-classes and meta-attributes that are required to be config-

• providing harmonized and standardized profiles for dedicated data exchange points. Tool vendors could first focus on the common features required by

• marking locations in the existing template specifications where multiple mod-

eling patterns can be used to describe the same semantics.

**Actors** AUTOSAR Specification Author, Profile Author

(by AUTOSAR Specification Author)

new or fixed functionality using the old data model.

and the "Schema" of the SDGs.

**Guidelines** Profile Authoring Tool

**Basic Flow** 1. Create new or open existing profile

**Actors** Profile Author

31 of 39

extension mechanisms SDGs and custom CATEGORYs.

2. Describe applicablility of new custom CATEGORY

2. Compose profile from blueprints (by Profile Author)

<span id="page-30-0"></span>**[UC\_IOAT\_00100] Cherry-Picking in newer AUTOSAR revisions** d

**Post Conditions** Harmonization of Data Exchange Points is supported. Effort for cre-

**Guidelines** Profile Authoring Tool, Profile Authoring Support Data

**Basic Flow** 1. Describe blueprints of partial profiles that e.g. show which meta-

**Description** In real life projects the customers often request compatibility of the ex-

changed AUTOSAR models with a specific (old) AUTOSAR revision. (E.g. because the selected tool chain is known to work best with e.g. AUTOSAR 4.0.3

However, some innovations require features or bug fixes that are only available in newer AUTOSAR revisions or are not yet standardized at all. This cherry-picking scenario requires means for exchanging data that is required for configuring the

The profile describes how to configure the new features using the AUTOSAR

**Post Conditions** A profile that describes the semantics of the custom CATEGORYs

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

classes and meta-attributes are involved in order to configure a given feature

ured for a new AUTOSAR concept.

the profile.

ation of profiles reduced.

c*[\(RS\\_Main\\_00301\)](#page-10-1)*

models)

3. Describe semantics and potentially additional constraints for new CATE-

5. Describe semantics and potentially additional constraints for the SDGs

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

4. Describe "Schema" and applicablility of SDGs

6. Save new or modified profile.

GORY

c*[\(RS\\_Main\\_00301\)](#page-10-1)*

32 of 39

AUTOSAR SHALL define requirements on AUTOSAR tools AND requirements on the data exchange format which allow for seamless exchange of data between different AUTOSAR tools. The concept SHALL allow for exchanging of AUTOSAR models even if the AUTOSAR tools do not support all features

Within the AUTOSAR methodology AUTOSAR models will be exchanged between different parties. Each party could use different AUTOSAR tools which best fit to the step in the methodology. In order to facilitate seamless exchange of AUTOSAR models, a standardized AUTOSAR data exchange format is required. Additionally further requirements need to be defined on the AUTOSAR tools in order to keep AUTOSAR models consistent.

AUTOSAR SHALL provide a concept for a standardized mechanism for handling errors in AUTOSAR models. This concept SHALL not only be implemented by all AUTOSAR tools which interpret, modify or create

tool in a tool-chain be reported later as fatal errors by another tool.

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

Without a standard collection of possible errors, each tool would have its own sets, but the difference between these could cause relations created by one

defined in the AUTOSAR metamodel or methodology.

<span id="page-32-3"></span>**[RS\_IOAT\_00002] Standardize the handling of errors in AUTOSAR models** d

<span id="page-32-1"></span>**4 Requirements**

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

33 of 39

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00300\)](#page-10-2)*

*Type:* valid

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00300\)](#page-10-2)*

–

–

AUTOSAR models.

<span id="page-32-0"></span>**[RS\_IOAT\_00003] Provide naming conventions** d

<span id="page-32-2"></span>This chapter provides a definition of the relevant requirements.

**[RS\_IOAT\_00001] Support data exchange** d

The TR\_IAOT shall provide naming conventions. This especially includes requirement ids, module abbreviations, meta data and configuration symbols

Avoid ambiguities and name clashes inside the specification and AUTOSAR models. Provide a consistent uniform presentation of meta data to the reader of

The Interoperability of AUTOSAR Tools Supplement [\[9\]](#page-5-9) SHALL provide Profile Authoring Support Data such as lists of referable constraints, spec items,

the specification. Allow automatic processing of specification elements.

used in the document of a release and in AUTOSAR models

Improve Interoperability between AUTOSAR tools.

requirements, meta-classes, meta-attributes, etc.

<span id="page-33-1"></span>**[RS\_IOAT\_00007] AUTOSAR Example Data Exchange Point Description** d

*Description:* The Interoperability of AUTOSAR Tools Supplement [\[9\]](#page-5-9) SHALL provide an example profile that illustrates the use of the profile language.

*Rationale:* Learn how to describe a profile by analyzing or extending an existing profile.

— AUTOSAR CONFIDENTIAL —

<span id="page-33-2"></span>**[RS\_IOAT\_00008] AUTOSAR Baseline of Data Exchange Point** d

[\[UC\\_IOAT\\_00011\]](#page-21-1), [\[UC\\_IOAT\\_00012\]](#page-22-0), [\[UC\\_IOAT\\_00013\]](#page-22-1), [\[UC\\_IOAT\\_00014\]](#page-24-0), [\[UC\\_IOAT\\_00015\]](#page-29-0), [\[UC\\_IOAT\\_00018\]](#page-29-1), [\[UC\\_IOAT\\_00100\]](#page-30-0), [\[UC\\_IOAT\\_00022\]](#page-28-0), [\[UC\\_IOAT\\_00030\]](#page-25-1), [\[UC\\_IOAT\\_00041\]](#page-25-2), [\[UC\\_IOAT\\_00090\]](#page-27-0), [\[UC\\_IOAT\\_00092\]](#page-28-1)

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

*Rationale:* Leverage existing information and make it easily accessible by profile authoring

*Use Case:* [\[UC\\_IOAT\\_00015\]](#page-29-0), [\[UC\\_IOAT\\_00030\]](#page-25-1), [\[UC\\_IOAT\\_00090\]](#page-27-0), [\[UC\\_IOAT\\_00092\]](#page-28-1),

**[RS\_IOAT\_00004] Standardized Authoring Support Data** d

*Type:* valid

*Dependencies:* – *Use Case:* –

<span id="page-33-0"></span>c*[\(RS\\_BRF\\_01028\)](#page-10-3)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00301\)](#page-10-1)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00301\)](#page-10-1)*

*Use Case:*

*Supporting Material:*

34 of 39

–

tools.

–

–

[\[UC\\_IOAT\\_00018\]](#page-29-1)

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

The Interoperability of AUTOSAR Tools Supplement [\[9\]](#page-5-9) SHALL provide a baseline of data exchange point that can be used as a starting point for further

Information such as the lower multiplicities can be reused

*Use Case:* [\[UC\\_IOAT\\_00015\]](#page-29-0), [\[UC\\_IOAT\\_00018\]](#page-29-1), [\[UC\\_IOAT\\_00022\]](#page-28-0), [\[UC\\_IOAT\\_00090\]](#page-27-0)

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

AUTOSAR already provides some valuable information that can be used as a starting point for a profile. Making this information available as a profile will most likely reduce the effort for the creation of customized profiles. E.g.:

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00301\)](#page-10-1)*

detailing.

–

*Description:*

*Rationale:*

*Supporting Material:*

35 of 39

**Artifact** This is a Work Product Definition that provides a description and definition for tangible work product types. Artifacts may be composed of other artifacts ([\[10\]](#page-5-10)).

**AUTOSAR Tool** This is a software tool which supports one or more tasks defined as

**AUTOSAR Authoring Tool** An AUTOSAR Tool used to create and modify AUTOSAR

**AUTOSAR Converter Tool** An AUTOSAR Tool used to create AUTOSAR XML files by

**AUTOSAR Definition** This is the definition of parameters which can have values. One

**AUTOSAR XML Description** In AUTOSAR this means "filled Template". In fact an AUTOSAR XML description is the XML representation of an AUTOSAR model.

**AUTOSAR Meta-Model** This is an UML2.0 model that defines the language for de-

**AUTOSAR Meta-Model Tool** The AUTOSAR Meta-Model Tool is the tool that gener-

**AUTOSAR Model** This is a representation of an AUTOSAR product. The AUTOSAR

— AUTOSAR CONFIDENTIAL —

ates different views (class tables, list of constraints, diagrams, XML Schema etc.)

model represents aspects suitable to the intended use according to the

Strictly speaking, this is an instance of the AUTOSAR meta-model. The information contained in the AUTOSAR model can be anything that is representable

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

The AUTOSAR XML description can consist of several files. Each individual file represents an AUTOSAR partial model and shall validate successfully against the

scribing AUTOSAR systems. The AUTOSAR meta-model is an UML representation of the AUTOSAR templates. UML2.0 class diagrams are used to describe the attributes and their interrelationships. Stereotypes, UML tags and OCL expressions (object constraint language) are used for defining specific semantics

converting information from other AUTOSAR XML files. Example: ECU Flattener

could say that the parameter values are Instances of the definitions. But in the meta model hierarchy of AUTOSAR, definitions are also instances of the meta model and therefore considered as a description. Examples for AUTOSAR definitions are: EcucParameterDef, PostBuildVariantCriterion, SwSys-

AUTOSAR tasks in the methodology. Depending on the supported tasks, an AUTOSAR tool can act as an authoring tool, a converter tool, a processor tool or

At a high level, an artifact is represented as a single conceptual file.

as a combination of those (see separate definitions).

XML Descriptions. Example: System Description Editor.

<span id="page-35-0"></span>**A Glossary**

temconst.

AUTOSAR XML schema.

on the AUTOSAR meta-model.

according to the AUTOSAR meta-model.

AUTOSAR methodology.

and constraints.

36 of 39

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

**Pattern in GST** : This is an approach to simplify the definition of the meta model by ap-

— AUTOSAR CONFIDENTIAL —

plying a model transformation. This transformation creates an enhanced model

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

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

37 of 39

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

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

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

38 of 39

Properties are made variant by the atpVariation.

**Type** A type provides features that can appear in various roles of this type.

checking the consistency of profiles.

profiles.

instantiated.

E.g. list of referable constraints, meta-classes, meta-attributes or other reusable

of profiles for data exchange points. It e.g. provides support for the creation of profiles from scratch, modification of existing profiles or composition of existing

checking the compatibility of profiles for data exchange. Note that this compatibility check includes manual compatibility checks by engineers and automated

This is implemented by vh.LatestBindingtime at the related properties .

**Variation Definition Time** The variation definition time determines the step in the

**Variation Point** A variation point indicates that a property is subject to variation. Fur-

— AUTOSAR CONFIDENTIAL —

Document ID 101: AUTOSAR\_RS\_InteroperabilityOfAutosarTools

thermore, it is associated with a condition and a binding time which define the

methodology at which the variation points are defined.

This is implemented by VariationPoint.

39 of 39

system context for the selection / setting of a concrete variant.