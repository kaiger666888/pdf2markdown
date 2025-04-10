with Behavioral Models

**Document Title** Requirements on Interaction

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

Administration

**Document Identification No** 102

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

1 of 9 Document ID 102: AUTOSAR\_RS\_InteractionWithBehavioralModels - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

Marked the specification as obsolete

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Finalized for Release 4.1

Legal disclaimer revised

Legal disclaimer revised

extended

Initial release

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

Small layout adaptations made

2 of 9 Document ID 102: AUTOSAR\_RS\_InteractionWithBehavioralModels - AUTOSAR confidential -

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

3 of 9 Document ID 102: AUTOSAR\_RS\_InteractionWithBehavioralModels - AUTOSAR confidential -

This document defines requirements on the deliverable "Specification of Interaction

This specification is obsolete and will be removed from the standard in an upcoming

In this section the terminology as used throughout this document is defined. The definitions are to some extend specific for the scope of AUTOSAR and especially for this deliverable. Common use of these terms, however, is taken into account as far

 An **Authoring Tool** is an AUTOSAR tool operating on any form of AUTOSAR models describing systems (software component, ECU hardware, network topology and system constraint descriptions). It is regarded to be a design entry tool for AUTOSAR descriptions according to the respective templates. Typical functions may include creating, retrieving, modifying, validating and storing such descriptions. An authoring tool may provide a tool specific language or notations for the design entry, typically used as the expressive language at the tool's user interface. These languages might differ from those used for AUTOSAR standard description formats. E.g. a graphical behavior modeling tool could be used to edit a software component description using a behavior modeling language, stored as an XML file according to the software component template. Being an authoring

tool is thus more a dedicated role of a tool than a classification of a tool itself.

an XML stream, a database or memory used by some running software, etc.

 **AUTOSAR Model** is a generic expression for any kind of representation of instances of the AUTOSAR meta model. It might be a set of files in a file system,

 **AUTOSAR Tools** are software tools that may occur within the AUTOSAR methodology and support interpreting, processing and/or creating of AUTOSAR

 **AUTOSAR Authoring Tools** are AUTOSAR tools operating on any form of AUTOSAR models describing systems (software component, ECU hardware,

 **Behavior** is used in two major variants. On the one hand, behavior is used as an abbreviation for InternalBehavior – as part of a description of a software component template. On the other hand, behavior is a common control engineering term used to identify the functional input/output relation of a control design over time. Throughout this document the term behavior and combinations

network topology and system constraint descriptions).

<span id="page-4-0"></span>**1 About this document**

<span id="page-4-1"></span>**1.1 Introduction**

**1.2 Terminology**

<span id="page-4-2"></span>release.

as possible.

models

with Behavioral Models".

5 of 9 Document ID 102: AUTOSAR\_RS\_InteractionWithBehavioralModels - AUTOSAR confidential -

of this term like behavior models should be understood in this control engineering interpretation. To avoid any misunderstandings the term functional behavior will

A **Behavior Model (BM)** is a specification or design model expressed in a

 A **Behavior Modeling Language (BML)** is a (often graphical) notation primarily used to capture a functional behavior specification or design of a function or system. Usually, a functional behavior modeling language is regarded to be executable, i.e. its semantics is sufficiently precise to execute functional behavior models by means of a simulation engine. Furthermore, the precision in its semantics then allows the transformation of a functional behavior model into a source code of in a programming language like C. Many functional behavior modeling languages are based on finite state machine or data flow semantics.

A **Behavior Modeling Tool (BMT)** is used to edit a functional behavior model in a

 A **Model Frame** is a container for a functional behavior model consisting of structural building blocks, usually called subsystems or modules. A model frame is a contract of the functional behavior model with its environment, thus it can be regarded as the counterpart of a software component template as introduced by

Each requirement has its unique identifier starting with the prefix "RS\_ATBM\_"

Each requirement is defined as a table. The structure of the tables is as follows:

*Use Case:* < example to a scenario that makes the requirement necessary or useful >

*Initiator:* < number of originating work package, company, etc >

*Rationale:* < why is this necessary, what its omission could cause >

< links to other documents >

*Dependencies:* < reference to depending and depended-on requirements >

*Requirement:* < the normative text of the requirement > *Description:* < detailed description of the requirement >

*Conflicts:* < reference to conflicting requirement >

be used – opposed to InternalBehavior.

functional behavior modeling language.

functional behavior modeling language.

<span id="page-5-1"></span>(meaning **REQ**uirement **of A**uthoring **T**ool).

*Date:* < date of last change >

*Comment:* < additional remarks >

<span id="page-5-0"></span>AUTOSAR.

**1.3.1 Structure**

*Supporting Material:*

**1.3 About Requirements**

6 of 9 Document ID 102: AUTOSAR\_RS\_InteractionWithBehavioralModels - AUTOSAR confidential -

In requirements, the following specific semantics are used (taken from Request for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted as described in RFC 2119. Note that the requirement

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

level of the document in which they are used modifies the force of these words.

Comment RFC 2119 from the Internet Engineering Task Force IETF):

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

choosing a different course.

feature the option provides.)

All Requirements shall have the following properties:

<span id="page-6-1"></span>**1.3.3 Guidelines**

Redundancy

requirements

any behavior described with this label.

<span id="page-6-0"></span>**1.3.2 Conventions used**

7 of 9 Document ID 102: AUTOSAR\_RS\_InteractionWithBehavioralModels - AUTOSAR confidential -

Existing specifications shall be referenced (in form of a single requirement).

Requirements shall not be repeated within one requirement or in other

Differences to these specifications are specified as additional requirements.

All requirements shall allow one possibility of interpretation only. Used

Each Requirement shall only contain one requirement. A Requirement is

technical terms that are not in the glossary must be defined.

atomic if it cannot be split up in further requirements.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

Clearness

Atomicity

Testability

Traceability

8 of 9 Document ID 102: AUTOSAR\_RS\_InteractionWithBehavioralModels - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Requirements**

*ID:* RS\_ATBM\_00015 *Initiator:* WP Authoring Tools

--

*Date:* 04.02.2005 *Requirement:* Define interaction

*Dependencies:* -- *Conflicts:* --

*Comment:* -- *Contributes to:* --

*Supporting Material:*

<span id="page-8-1"></span>This chapter provides a definition of the relevant requirements.

*Description:* Concept for interaction between behavior models and AUTOSAR descriptions

*Rationale:* To support model driven approaches, the coupling between AUTOSAR interface

*Use Case:* Modeling of the behavior of software components with behavior modeling tools, based on the interface description of the software component.

the structure of the behavioral model.

descriptions of software components and behavioral models, modeled in behavior

Take an existing behavioral model and create a software-component according to

modeling tools like Simulink, TargetLink, ASCET-SD, have to be defined.

**2.1 [RS\_ATBM\_00015] Define interaction**

have to be provided.

9 of 9 Document ID 102: AUTOSAR\_RS\_InteractionWithBehavioralModels - AUTOSAR confidential -