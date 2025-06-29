Extensions for Adaptive Platform

• No content changes

• Added SL-LET feature

• Corrected spelling errors

• Initial release

1 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

• See Disclaimer note in "AP TR

AdaptivePlatformReleaseOverview"

• Corrected specification item numbers and constraint identifier numbers to make the number unique and indicated correct status by setting it to DRAFT

• Editorial changes

<span id="page-0-0"></span>**Document Title** Specification of Timing

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 968

Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Platform

[1 Introduction](#page-6-0) 7

[2 Fundamentals](#page-10-0) 11

[3 Modeling](#page-12-0) 13

[3.1 TimingExtensions](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.1.1 VfbTiming](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.1.2 ExecutableTiming](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.1.3 SystemTiming](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.1.4 ServiceTiming](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.1.5 MachineTiming](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [3.2 Formal specification of timing behavior](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [3.3 Specifying Time Sets](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [3.4 Timing Conditions](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [3.5 TimingDescription](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [3.5.1 TimingDescriptionEventChain](#page-21-0) . . . . . . . . . . . . . . . . . 22 [3.5.1.1 Segments](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.5.1.2 Approach](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24

> [3.5.1.2.1 Decomposition](#page-23-1) . . . . . . . . . . . . . . . . . . 24 [3.5.1.2.2 Composition](#page-24-0) . . . . . . . . . . . . . . . . . . . 25

> [3.5.1.3.1 Sequence](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27 [3.5.1.3.2 Fork](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.5.1.3.3 Join](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.5.1.3.4 Alternative](#page-27-2) . . . . . . . . . . . . . . . . . . . . 28 [3.5.1.3.5 Cycle](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30

> [3.5.2.5.1 Specifying an Occurrence Expression](#page-50-0) . . . . . 51

[3.5.2.6.1 Interpreting an Occurrence Expression](#page-57-1) . . . . 58 [3.5.2.6.1.1 Interpreting a Content Filter](#page-58-0) . . . . . . . 59 [3.5.2.6.1.2 Interpreting a Complex Event](#page-59-0) . . . . . . 60

[3.5.2.6 Occurrence Expression Language Syntax](#page-57-0) . . . . . . 58

[3.5.2.7 Time Base Referencing for Timing Description Events](#page-61-0) 62

[3.6 TimingConstraint](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [3.6.1 EventTriggeringConstraint](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64

3 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

[3.5.1.3 Patterns](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26

[3.5.2 TimingDescriptionEvent](#page-29-1) . . . . . . . . . . . . . . . . . . . . . 30 [3.5.2.1 TDEventVfb](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [3.5.2.2 TDEventServiceInstance](#page-39-0) . . . . . . . . . . . . . . . . 40 [3.5.2.3 TDEventComplex](#page-48-0) . . . . . . . . . . . . . . . . . . . . 49 [3.5.2.4 TDEventSLLET](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [3.5.2.5 Occurrence Expression Language for Timing Events](#page-49-1) 50

[1.1 Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Template implications](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Scope](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.4 Document Conventions](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

Platform

[3.6.1.1 PeriodicEventTriggering](#page-63-1) . . . . . . . . . . . . . . . . 64

[3.6.1.2 SporadicEventTriggering](#page-69-0) . . . . . . . . . . . . . . . . 70 [3.6.1.3 ConcretePatternEventTriggering](#page-71-0) . . . . . . . . . . . 72 [3.6.1.4 BurstPatternEventTriggering](#page-74-0) . . . . . . . . . . . . . . 75 [3.6.1.5 ArbitraryEventTriggering](#page-78-0) . . . . . . . . . . . . . . . . 79 [3.6.2 LatencyTimingConstraint](#page-80-0) . . . . . . . . . . . . . . . . . . . . 81 [3.6.3 AgeConstraint](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [3.6.4 SynchronizationTimingConstraint](#page-85-0) . . . . . . . . . . . . . . . 86 [3.6.4.1 SynchronizationTimingConstraint on Event Chains](#page-87-0) . 88 [3.6.4.2 SynchronizationTimingConstraint on Events](#page-89-0) . . . . . 90 [3.6.5 OffsetTimingConstraint](#page-91-0) . . . . . . . . . . . . . . . . . . . . . 92 [3.6.6 Traceability of Constraints](#page-93-0) . . . . . . . . . . . . . . . . . . . . 94 [3.7 Logical Execution Time](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [3.8 System Level Logical Execution Time](#page-95-0) . . . . . . . . . . . . . . . . . . . 96 [3.9 Blueprinting](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [3.10 Methodology](#page-95-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96

[A Reference Material](#page-96-0) 97

[B Mentioned Class Tables](#page-99-0) 100

[C Splitable Elements in the Scope of this Document](#page-116-0) 117

[D Variation Points in the Scope of this Document](#page-117-0) 118

[E Change History](#page-118-0) 119

[R20-11](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [E.1.1 Added Specification Items in R20-11](#page-118-2) . . . . . . . . . . . . . . 119 [E.1.2 Changed Specification Items in R20-11](#page-119-0) . . . . . . . . . . . . 120 [E.1.3 Deleted Specification Items in R20-11](#page-119-1) . . . . . . . . . . . . . 120 [E.1.4 Added Constraints in R20-11](#page-119-2) . . . . . . . . . . . . . . . . . . 120 [E.1.5 Changed Constraints in R20-11](#page-120-0) . . . . . . . . . . . . . . . . 121 [E.1.6 Deleted Constraints in R20-11](#page-120-1) . . . . . . . . . . . . . . . . . 121

[R21-11](#page-120-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [E.2.1 Added Specification Items in R21-11](#page-120-3) . . . . . . . . . . . . . . 121 [E.2.2 Changed Specification Items in R21-11](#page-121-0) . . . . . . . . . . . . 122 [E.2.3 Deleted Specification Items in R21-11](#page-121-1) . . . . . . . . . . . . . 122 [E.2.4 Added Constraints in R21-11](#page-122-0) . . . . . . . . . . . . . . . . . . 123 [E.2.5 Changed Constraints in R21-11](#page-123-0) . . . . . . . . . . . . . . . . 124 [E.2.6 Deleted Constraints in R21-11](#page-123-1) . . . . . . . . . . . . . . . . . 124

[E.1 Change History of this document according to AUTOSAR Release](#page-118-1)

[E.2 Change History of this document according to AUTOSAR Release](#page-120-2)

4 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

[A.1 Terms and Abbreviations](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [A.2 Imposition Times of Constraints](#page-96-2) . . . . . . . . . . . . . . . . . . . . . . 97 [A.3 Requirements Traceability](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . 98

[3.6.1.1.1 Examples](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67

Platform

[E.3 Change History of this document according to AUTOSAR Release](#page-124-0)

[E.4 Change History of this document according to AUTOSAR Release](#page-125-3)

[E.5 Change History of this document according to AUTOSAR Release](#page-126-2)

5 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

[R22-11](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [E.3.1 Added Specification Items in R22-11](#page-124-1) . . . . . . . . . . . . . . 125 [E.3.2 Changed Specification Items in R22-11](#page-124-2) . . . . . . . . . . . . 125 [E.3.3 Deleted Specification Items in R22-11](#page-124-3) . . . . . . . . . . . . . 125 [E.3.4 Added Constraints in R22-11](#page-125-0) . . . . . . . . . . . . . . . . . . 126 [E.3.5 Changed Constraints in R22-11](#page-125-1) . . . . . . . . . . . . . . . . 126 [E.3.6 Deleted Constraints in R22-11](#page-125-2) . . . . . . . . . . . . . . . . . 126

[R23-11](#page-125-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [E.4.1 Added Specification Items in R23-11](#page-125-4) . . . . . . . . . . . . . . 126 [E.4.2 Changed Specification Items in R23-11](#page-125-5) . . . . . . . . . . . . 126 [E.4.3 Deleted Specification Items in R23-11](#page-125-6) . . . . . . . . . . . . . 126 [E.4.4 Added Constraints in R23-11](#page-125-7) . . . . . . . . . . . . . . . . . . 126 [E.4.5 Changed Constraints in R23-11](#page-126-0) . . . . . . . . . . . . . . . . 127 [E.4.6 Deleted Constraints in R23-11](#page-126-1) . . . . . . . . . . . . . . . . . 127

[R24-11](#page-126-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [E.5.1 Added Specification Items in R24-11](#page-126-3) . . . . . . . . . . . . . . 127 [E.5.2 Changed Specification Items in R24-11](#page-126-4) . . . . . . . . . . . . 127 [E.5.3 Deleted Specification Items in R24-11](#page-126-5) . . . . . . . . . . . . . 127 [E.5.4 Added Constraints in R24-11](#page-126-6) . . . . . . . . . . . . . . . . . . 127 [E.5.5 Changed Constraints in R24-11](#page-127-0) . . . . . . . . . . . . . . . . 128 [E.5.6 Deleted Constraints in R24-11](#page-127-1) . . . . . . . . . . . . . . . . . 128

Platform

**References**

<span id="page-5-0"></span>[1] Meta Model

<span id="page-5-7"></span>[8] Glossary

AUTOSAR\_FO\_MMOD\_MetaModel

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-5-6"></span>[7] Methodology for Adaptive Platform AUTOSAR\_AP\_TR\_Methodology

AUTOSAR\_FO\_TR\_Glossary

<span id="page-5-8"></span>[9] Requirements on Timing Extensions

AUTOSAR\_FO\_RS\_TimingExtensions

<span id="page-5-5"></span>[6] Specification of Timing Extensions for Classic Platform

6 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-5-1"></span>[2] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<span id="page-5-2"></span>[3] Standardization Template

AUTOSAR\_CP\_EXP\_VFB

<span id="page-5-4"></span>[5] Generic Structure Template

<span id="page-5-3"></span>[4] Virtual Functional Bus

Platform

This AUTOSAR document contains the specification of the AUTOSAR Timing Extensions and describes the elements of the AUTOSAR meta-model [\[1\]](#page-5-0) used for creating timing models for the respective AUTOSAR Platform. It is a supplement to the formal definition of the Timing Extensions by means of the AUTOSAR meta-model. In other words, this document in addition to the formal definition provides introductory description and rationale for the part of the AUTOSAR meta-model relevant for the creation of

All AUTOSAR templates use a common meta-model which is defined by using the Unified Modeling Language (UML). For the integration of timing information into the AUTOSAR meta-model we have to decide between two viable alternatives: on the one hand the extension of existing templates, and on the other hand the definition of a

Several discussions lead to the decision to explicitly NOT defining a separate timing template. The most valuable advantage of such an approach is addressed by the idea behind the current template composition. They are highly adapted to the AUTOSAR methodology (see [\[2\]](#page-5-1) for more details about the AUTOSAR methodology) and the several templates handle specific process steps in the methodology. Since it is not our scope to provide a proposal for a timing augmented development process, it is as well not in our scope to define an isolated, new process step (e.g. a timing process step). For this reason, our project result has an impact to some of the existing templates. Therefore, the augmentation of the existing templates instead of the creation of a new

timing template reduces dependencies in the meta-model among templates.

sis/validations of those systems once they have built up.

The primary purpose of the timing extensions is to support constructing embedded real-time systems that satisfy given timing requirements and to perform timing analy-

The AUTOSAR Timing Extensions provide a timing model as specification basis for a contract based development process, in which the development is carried out by different organizations in different locations and time frames. The constraints entered in the early phase of the project (when corresponding solutions are not developed yet) shall be seen as extra-functional requirements agreed between the development partners. In such way the timing specification supports a top-down design methodology. However, due to the fact that a pure top-down design is not feasible in most of the cases

7 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-6-0"></span>**1 Introduction**

<span id="page-6-1"></span>**1.1 Overview**

timing models.

<span id="page-6-3"></span>**1.3 Scope**

<span id="page-6-2"></span>**1.2 Template implications**

separate timing template.

Platform

(e.g. because of legacy code), the timing specification allows the bottom-up design

The resulting overall specification (AUTOSAR Model *and* Timing Extensions) shall enable the analysis of a system's timing behavior and the validation of the analysis results against timing constraints. Thus, timing properties required for the analysis shall be contained in the timing augmented system model. Such timing properties can be found all across AUTOSAR. For example the System Template provides means to configure and specify the timing behavior of the communication stack. Furthermore the execution time of an executable can be specified. In addition, the overall specification shall provide means to describe timing constraints. A timing constraint defines a restriction for the timing behavior of the system (e.g. bounding the maximum latency from sensor sampling to actuator access). Timing constraints are added to the system model using the AUTOSAR Timing Extensions. Constraints, together with the result of timing analysis, are considered during the validation of a system's timing behavior, when a

Note: The timing specification shall enable the analysis and validation of an AUTOSAR system's timing behavior. However, the specification of analysis and validation **results** (e.g. the maximum resource load of an ECU, etc.) is not addressed in this document.

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-107-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-107-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

8 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

be violated because an incomplete model will obviously show inconsistencies.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

methodology as well.

nominal/actual value comparison is performed.

<span id="page-7-0"></span>**1.4 Document Conventions**

AUTOSAR XML Schema.

tool.

Platform

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-99-1) be an example of a typical class table. The first rows in the table have

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

9 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

extract shall be applied when the Ecu configuration for the Com stack is created.

against misconfiguration.

the following meaning:

field.

ventions of the standard.

Traceability ([\[3\]](#page-5-2)).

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

Platform

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

10 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

([\[3\]](#page-5-2)).

Platform

The AUTOSAR Timing Extensions provide some basic means to describe and specify timing information: Timing descriptions, expressed by *events* and *event chains*, and *timing constraints* that are imposed on these events and event chains. Both means, timing descriptions and timing constraints, are organized in *timing views* for specific purposes. By and large, the purpose of the Timing Extensions are two fold: The first purpose is to provide timing requirements that guide the construction of systems which eventually shall satisfy those timing requirements. And the second purpose is to provide sufficient timing information to analyze and validate the temporal behavior of a

**Events:** Events refer to locations in systems at which the *occurrences* of events are observed. The AUTOSAR Specification of Timing Extensions defines a set of predefined event types for such *observable locations*. Those event types are used in different *timing views* and each of these timing views correspond to one of the AUTOSAR platform

• the usage and operation of services in timing views such VFB, System, Machine,

**Event Chains:** Event chains specify a causal relationship between events and their temporal occurrences. The notion of event chain enables one to specify the relationship between two events, for example when an event A occurs then the event B occurs, or in other words, the event B occurs if and only if the event A occurred before. In the context of an event chain the event A plays the role of the *stimulus* and the event B plays the role of the *response*. Event chains can be composed of existing event chains and decomposed into further event chains — in both cases the event chains play the

**Timing Constraints imposed on Events:** The notion of *Event* is used to describe that in a system, specific events occur and also at which locations in this system the occurrences are observed. In addition, an Event Triggering Constraint imposes a constraint on the occurrences of an event, which means that the event triggering constraint specifies the way an event occurs in the temporal space. The AUTOSAR Specification of Timing Extensions provides means to specify periodic and sporadic event occurrences, as well as event occurrences that follow a specific pattern (burst, concrete,

11 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

views: *VFB Timing* and Virtual Functional Bus (VFB) View:

• *System Timing* and System View

• *Service Timing* and Service View

Executable and Service Timing.

role of *event chain segments*.

and arbitrary pattern).

In particular, these events are used to specify:

• *Machine Timing* and Machine View

• *Executable Timing* and Executable View

<span id="page-10-0"></span>**2 Fundamentals**

system.

Platform

**Timing Constraints imposed on Event Chains:** Like event triggering constraints impose timing constraints on events and their occurrences; the latency and synchronization timing constraints impose constraints on event chains. In the former case, a constraint is used to specify a reaction and age, for example if a stimulus event occurs then the corresponding response event shall occur not later than a given amount of time. And in the latter case, the constraint is used to specify that stimuli or response events shall occur within a given time interval (tolerance) to be said to occur simulta-

**Additional Timing Constraints:** In addition to the timing constraints that are imposed on events and event chains, the AUTOSAR Timing Extensions provide timing constraints which are imposed on *Executable Entities*, namely the *Execution Order Con-*

These fundamental concepts sketch the representation in the meta-model and form

12 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

neous and synchronous respectively.

*straint* and *Execution Time Constraint*.

the basis of the descriptions in the subsequent sections.

Platform

This chapter shall walk through the meta-model representation of the timing extensions

An AUTOSAR Timing Extension model starts with the meta-class [TimingExtension](#page-112-0) or rather, one of the sub-classes of [TimingExtension](#page-112-0) as the top-level element. This is the owning element for all other related elements. The sub-classes of [TimingEx](#page-112-0)[tension](#page-112-0) define a set of timing views as shown in Figure [3.1](#page-13-1) and detailed in the next

• **VfbTiming**: timing information related to the interaction of [AdaptiveApplica-](#page-100-0)

• **SystemTiming**: timing information related to a [System](#page-110-0), utilizing information

• **ServiceTiming**: timing information related to a *service*, specifically [Adaptive-](#page-100-1)

13 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

• **ExecutableTiming**: timing information related to an [Executable](#page-103-0) [\(3.1.2\)](#page-15-0)

about topology, software deployment, and signal mapping [\(3.1.3\)](#page-16-0)

• **MachineTiming**: timing information related to a [Machine](#page-106-0) [\(3.1.5\)](#page-19-0)

<span id="page-12-0"></span>**3 Modeling**

in the following sub-sections.

<span id="page-12-1"></span>**3.1 TimingExtensions**

sub-sections. The timing views are:

[tionSwComponentType](#page-100-0)s at VFB level [\(3.1.1\)](#page-13-0)

[PlatformServiceInstance](#page-100-1) [\(3.1.4\)](#page-18-0)

Platform

+timingGuarantee «atpVariation,atpSplitable» 0..\*

+timingRequirement «atpVariation,atpSplitable» 0..\*

+timingCondition

+timingDescription «atpVariation,atpSplitable» 0..\*

«atpVariation,atpSplitable» 0..\*

ARElement TimingExtension

> ARElement AtpBlueprint AtpBlueprintable AtpType

> > AtpStructureElement UploadableDeploymentElement

AtpClassifier

UploadableDesignElement AdaptivePlatformServiceInstance

+serviceInstance 0..\*

UploadableDesignElement

ServiceTiming

AtpBlueprint AtpBlueprintable VfbTiming

SwComponentType

+component 0..1

Executable

+ reportingBehavior: ExecutionStateReportingBehaviorEnum [0..1]

Machine + trustedPlatformExecutableLaunchBehavior: TrustedPlatformExecutableLaunchBehaviorEnum [0..1]

<span id="page-13-1"></span>**Figure 3.1: Timing Extensions top-level view**

AUTOSAR defines the *Virtual Functional Bus* [\[4\]](#page-5-3) as a composition of [SwComponent-](#page-109-0)[Prototype](#page-109-0)s at a logical level, regardless of their physical distribution. On this logical level a special view can be applied for timing specification. This section describes what kind of timing specification can be applied at VFB level for a system or sub-system. Typically, end-to-end timing constraints, including (physical) sensors and actuators, shall

14 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

be captured in this view, allowing an early formalization of those constraints.

+ buildType: BuildTypeEnum [0..1] + minimumTimerGranularity: TimeValue [0..1]

+ version: StrongRevisionLabelString [0..1]

ARElement AtpStructureElement UploadableDesignElement System

Identifiable

Identifiable

Identifiable

+lower 0..1

MachineTiming

+machine 0..1

0..\*

+timingClock 0..\*

+timingResource 0..1 «atpSplitable»

ExecutableTiming

+executable 0..\*

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+timingClockSyncAccuracy

TimingExtensionResource

TimingClock

+upper 0..1

TimingClockSyncAccuracy

SystemTiming

+system 0..1

<span id="page-13-0"></span>**3.1.1 VfbTiming**

Platform

Identifiable Traceable TimingConstraint

Identifiable TimingDescription

Identifiable TimingCondition

AUTOSAR AP R24-11

+timingCondition 0..1

Neglecting the physical distribution means that the [VfbTiming](#page-15-1) view does not deal with the question, in which system context the prototype of a [CompositionSwCom](#page-102-0)[ponentType](#page-102-0) shall be implemented. An additional restriction of the [VfbTiming](#page-15-1) view is present due to the black box treatment of software components. For these mentioned restrictions (irrelevance of the physical distribution, black box view), [TimingDescrip](#page-111-0)[tion](#page-111-0)s at VFB level should only refer to [SwComponentType](#page-109-1)s, [PortPrototype](#page-107-0)s and

**Figure 3.2: Example: Data flow in the scope of the VfbTiming view**

The [VfbTiming](#page-15-1) view is applicable for different system granularities. The smallest granularity is the investigation of a single [SwComponentType](#page-109-1) without any contextual embedding. Here, a timing description can only refer to relations between a compo-

<span id="page-14-0"></span>**Figure 3.3: Example: Latency requirement**

15 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

nent's [RPortPrototype](#page-108-0)s and the same component's [PPortPrototype](#page-107-1)s.

their connections.

Platform

As an example, consider the timing constraint illustrated in Figure [3.3:](#page-14-0) "From the point in time, where the value is received by AA named *Swc1*, until the point in time, where the newly calculated data value is sent via the provided service port, there shall be a maximum latency of 2 ms". This would be attached to the timing description that refers

In case of a [CompositionSwComponentType](#page-102-0) that itself contains other [SwCom](#page-109-0)[ponentPrototype](#page-109-0)s, the timing interrelation between different components, e.g. from one component's [PPortPrototype](#page-107-1) to another component's [RPortPrototype](#page-108-0),

dThe element [VfbTiming](#page-15-1) aggregates all timing information, timing descriptions and

*Base [ARElement](#page-99-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-104-0)*, *Multilanguage*

component [SwComponentType](#page-109-1) 0..1 ref This defines the scope of a VfbTiming. All corresponding

**Table 3.1: VfbTiming**

dThe element [ExecutableTiming](#page-16-1) aggregates all timing information, timing descrip-

<span id="page-15-4"></span>**[constr\_6902] Existence of [ExecutableTiming](#page-16-1).[executable](#page-16-2)** dFor each [ExecutableTiming](#page-16-1), the reference to a [Executable](#page-103-0) in the role [exe-](#page-16-2)

16 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-15-1"></span>TimingDescriptions aggregated by VfbTiming are restricted to event chains referring to events which are

this scope.

timing descriptions and constraints shall be defined within

to an [AdaptiveApplicationSwComponentType](#page-100-0) called *Swc1*.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:** atp.recommendedPackage=TimingExtensions

derived from the class TDEventVfb.

*Attribute Type Mult. Kind Note*

<span id="page-15-2"></span>**[TPS\_TIMEX\_00064] Purpose of [ExecutableTiming](#page-16-1)**

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00024](#page-98-0)

tions and timing constraints, that is related to the Executable View.c

*Note* A model element used to define timing descriptions and constraints at VFB level.

*Referrable*, *PackageableElement*, *Referrable*, *[TimingExtension](#page-112-0)*

<span id="page-15-3"></span>**[TPS\_TIMEX\_00087] Purpose of [VfbTiming](#page-15-1)**

*Upstream requirements:* [RS\\_TIMEX\\_00001](#page-97-1)

timing constraints related to the VFB View.c

could be of interest.

*Class* **VfbTiming**

*Aggregated by* ARPackage.element

<span id="page-15-0"></span>**3.1.2 ExecutableTiming**

*Status:* DRAFT

*Status:* DRAFT

Platform

corresponding timing descriptions and constraints shall

be defined within this scope. **Tags:** atp.Status=draft

[cutable](#page-16-2) shall exist **[at the time when the Executable Timing Descrip-](#page-96-3)**

*Base [ARElement](#page-99-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-16-2"></span>executable [Executable](#page-103-0) \* ref This defines the scope of a ExecutableTiming. All

**Table 3.2: ExecutableTiming**

At system level a special prototype of a [CompositionSwComponentType](#page-102-0)—the [RootSwCompositionPrototype](#page-108-1)—is instantiated. This prototype, the chosen hardware topology and other artifacts are used as input to the task dealing with the deployment of software components onto machines in order to configure the system. The main configuration result is the mapping of software components to Machines and in further steps the resulting communication matrix is created. This information is aggre-

The [SystemTiming](#page-17-0) view is used to provide timing information at system level. As an extension, it can be attached to a [System](#page-110-0). As the [System](#page-110-0) description aggregates all the information about [AdaptiveApplicationSwComponentType](#page-100-0)s, it is possible to use the same concepts that are available in the view [VfbTiming](#page-15-1) also in this timing view. The difference is the specific system context that defines the validity of timing information at system level. Without knowledge of the mapping of software components to a target hardware respectively ECU, only a generic platform independent description

17 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingExtensions *Note* This meta-class represents the timing view for one or more executables.

atp.recommendedPackage=TimingExtensions

*Element*, *Referrable*, *[TimingExtension](#page-112-0)*

*Attribute Type Mult. Kind Note*

**[tion is complete](#page-96-3)**.c

*Class* **ExecutableTiming**

<span id="page-16-1"></span>**Tags:**

*Aggregated by* ARPackage.element

<span id="page-16-0"></span>**3.1.3 SystemTiming**

can be provided.

gated in the [System](#page-110-0) description.

atp.Status=draft

Platform

**Figure 3.4: Example: Data flow in the scope of System Timing view**

In addition, a timing description in system view refers to the concrete communication of software components that only was represented as abstract connectors in [VfbTiming](#page-15-1) view. Due to the software mapping, now communication is either local communication within a machine, or remote communication between machines across a communication bus. A system-specific timing description thus can refer to signals and frames sent

dThe element [SystemTiming](#page-17-0) aggregates all timing information, timing descriptions

*Note* A model element used to refine timing descriptions and constraints (from a VfbTiming) at System level,

class TDEventVfb, TDEventSwcInternalBehavior and TDEventCom.

*Base [ARElement](#page-99-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Packageable*

5

18 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-17-0"></span>utilizing information about topology, software deployment, and signal mapping described in the System

TimingDescriptions aggregated by SystemTiming are restricted to events which are derived from the

across a physical network.

*Class* **SystemTiming**

Template.

*Aggregated by* ARPackage.element

*Status:* DRAFT

*Upstream requirements:* [RS\\_TIMEX\\_00001](#page-97-1)

<span id="page-17-1"></span>**[TPS\_TIMEX\_00088] Purpose of [SystemTiming](#page-17-0)**

and timing constraints, that is related to the System View.c

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:** atp.recommendedPackage=TimingExtensions

*Element*, *Referrable*, *[TimingExtension](#page-112-0)*

Platform

corresponding timing descriptions and constraints shall

be defined within this scope.

\* ref This defines the scope of a ServiceTiming. All

be defined within this scope. **Tags:** atp.Status=draft

corresponding timing descriptions and constraints shall

4

**Table 3.3: SystemTiming**

dThe element [ServiceTiming](#page-18-1) aggregates all timing information, timing descriptions

<span id="page-18-4"></span>**[constr\_6903] Existence of [ServiceTiming](#page-18-1).[serviceInstance](#page-18-2)** dFor each [Ser](#page-18-1)[viceTiming](#page-18-1), the reference to a [AdaptivePlatformServiceInstance](#page-100-1) in the role [serviceInstance](#page-18-2) shall exist **[at the time when the Service Timing De-](#page-96-4)**

*Base [ARElement](#page-99-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Packageable*

**Table 3.4: ServiceTiming**

19 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

system [System](#page-110-0) 0..1 ref This defines the scope of a SystemTiming. All

*Class* **SystemTiming**

<span id="page-18-0"></span>**3.1.4 ServiceTiming**

*Status:* DRAFT

**[scription is complete](#page-96-4)**.c

<span id="page-18-1"></span>**Tags:**

*Aggregated by* ARPackage.element

serviceInstance [AdaptivePlatform](#page-100-1)

atp.Status=draft

<span id="page-18-2"></span>[ServiceInstance](#page-100-1)

*Class* **ServiceTiming**

*Attribute Type Mult. Kind Note*

<span id="page-18-3"></span>**[TPS\_TIMEX\_00065] Purpose of [ServiceTiming](#page-18-1)**

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00024](#page-98-0)

and timing constraints, that is related to the Service View.c

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingExtensions *Note* This meta-class represents the timing view for one or more service instances.

atp.recommendedPackage=TimingExtensions

*Element*, *Referrable*, *[TimingExtension](#page-112-0)*

*Attribute Type Mult. Kind Note*

Platform

corresponding timing descriptions and constraints shall

be defined within this scope. **Tags:** atp.Status=draft

<span id="page-19-0"></span>**3.1.5 MachineTiming**

*Status:* DRAFT

*Class* **MachineTiming**

<span id="page-19-2"></span>**Tags:**

*Aggregated by* ARPackage.element

a system at a certain point in time.

atp.Status=draft

<span id="page-19-4"></span>**[TPS\_TIMEX\_00063] Purpose of [MachineTiming](#page-19-2)**

**[Machine Timing Description is complete](#page-96-5)**.c

*Note* This meta-class represents the timing view for a machine.

*Element*, *Referrable*, *[TimingExtension](#page-112-0)*

<span id="page-19-1"></span>**3.2 Formal specification of timing behavior**

specific timing events are defined and linked to the different views.

*Attribute Type Mult. Kind Note*

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00024](#page-98-0)

and timing constraints, that is related to the Machine View.c

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingExtensions

atp.recommendedPackage=TimingExtensions

dThe element [MachineTiming](#page-19-2) aggregates all timing information, timing descriptions

<span id="page-19-5"></span>**[constr\_6904] Existence of [MachineTiming](#page-19-2).[machine](#page-19-3)** dFor each [MachineTiming](#page-19-2), the reference to a [Machine](#page-106-0) in the role [machine](#page-19-3) shall exist **[at the time when the](#page-96-5)**

*Base [ARElement](#page-99-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-19-3"></span>machine [Machine](#page-106-0) 0..1 ref This defines the scope of a MachineTiming. All

**Table 3.5: MachineTiming**

Compared to the specification of a system's functional behavior, the specification of its timing behavior requires additional information to be captured. Not only the eventual occurrence of events but also their exact timing or the concurrency of various events become important. Therefore, in the specification of timing extensions for AUTOSAR, the *event* is the basic entity. This event is used to refer to an observable behavior within

Having to deal with different abstraction levels and views (see chapter [3.1\)](#page-12-1), and in order to avoid semantic confusion with existing concepts, a new abstract type [TimingDe](#page-111-1)[scriptionEvent](#page-111-1) (see section [3.5.2\)](#page-29-1) is introduced as a formal basis for the timing extensions. Depending on the model entity and the associated observable behavior,

20 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

Platform

For the analysis of a system's timing behavior usually not only single events but also the correlation of different events is of fundamental importance. To relate timing events to each other, a further concept called [TimingDescriptionEventChain](#page-112-1) (see section [3.5.1\)](#page-21-0) is introduced. Hereby, it is important to note that for the referenced events of an event chain a functional dependency is implicitly assumed. This means that an event

Based on events and event chains, it is possible to express various specific timing constraints derived from the abstract type [TimingConstraint](#page-111-2). These timing constraints specify the expected timing behavior. As timing constraints shall be valid independently from implementation details, they are also expressed on a abstract level by referencing the above introduced formal basis of [TimingDescriptionEvent](#page-111-1)s and [TimingDe-](#page-112-1)

Thus, by means of events, event chains and timing constraints defined on top of these, a separate central timing specification can be provided, decoupling the expected timing behavior from the actually implemented behavior. This approach supports timing

Sometimes it is necessary to specify that there are several alternatives with regard to timing requirements. For example, quite often it is reasonable to specify that a process shall be periodically activated either at 1ms, 2ms, 5ms, 8ms, or 10ms. In other words, it is perfectly fine to decide that the process is activated every 8ms. Indeed, it is allowed to activate the process either at 1ms, 2ms, 5ms, 8ms, or 10ms. Hence, there should be a means to specify such time sets which contain all allowed timings, like in case of

For the purpose of specifying time sets the timing extensions utilize the "Variant Han-

The [TimingDescription](#page-111-0) is an abstract class which provides the base for the two abstract sub-classes [TimingDescriptionEventChain](#page-112-1) and [TimingDescription-](#page-111-1)[Event](#page-111-1) - which further provide the base for the respective concrete event types as

21 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

contracts for AUTOSAR systems in a top-down as well as bottom-up approach.

of a chain somehow causes subsequent chain events.

[scriptionEventChain](#page-112-1)s.

<span id="page-20-0"></span>**3.3 Specifying Time Sets**

activating a process at {1, 2, 5, 8, 10} ms.

<span id="page-20-1"></span>**3.4 Timing Conditions**

<span id="page-20-2"></span>**3.5 TimingDescription**

dling" capabilities specified and described in [\[5\]](#page-5-4).

Please refer to [\[6\]](#page-5-5) chapter "Timing Conditions".

shown in Figure [3.5.](#page-21-1) These are detailed in the next sections.

Platform

TimingDescriptionEvent

Identifiable

TimingDescription

+stimulus

<span id="page-21-1"></span>+response

**Figure 3.5: TimingDescription**

A timing event chain describes a causal order for a set of functionally dependent timing events. Each event chain defines at least the relationship between two differing events,

This means that if the stimulus event occurs then the response event occurs after or in other words the response event follows if and only if the stimulus event occurred

dThe element [TimingDescriptionEventChain](#page-112-1) is used to specify a causal relationship between timing description events and their occurrences during the runtime of a

Thus, by means of an event chain, the correlation between a stimulation of a system and its corresponding response can be explicitly described, and used as a formalized definition of the scope for timing constraints. This is important, because timing constraints refer to a specific part of the overall system's timing and need clear validity

<span id="page-21-2"></span>**[constr\_4581] Specifying stimulus and response in [TimingDescription-](#page-112-1)**

dThe references between [TimingDescriptionEventChain](#page-112-1) and [TimingDe](#page-111-1)[scriptionEvent](#page-111-1) playing the role [stimulus](#page-112-2) and [response](#page-112-3) shall not reference the

22 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-21-3"></span>**[TPS\_TIMEX\_00070] Purpose of [TimingDescriptionEventChain](#page-112-1)**

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00004,](#page-97-2) [RS\\_TIMEX\\_00005](#page-97-3)

0..1

0..1

TimingDescriptionEventChain + isPipeliningPermitted: Boolean [0..1]

<span id="page-21-0"></span>**3.5.1 TimingDescriptionEventChain**

its *stimulus* and *response* [constr\_4515].

*Status:* DRAFT

before.

system.c

semantics.

**[EventChain](#page-112-1)**

*Status:* DRAFT

same [TimingDescriptionEvent](#page-111-1).c

+segment 0..\*

Platform

Depending on the value of the [category](#page-105-0)s of the [TimingDescriptionEventChain](#page-112-1),

<span id="page-22-5"></span>**[TPS\_TIMEX\_00095] Standardized [category](#page-105-0)s of [TimingDescription-](#page-112-1)**

dAUTOSAR standardizes the following [category](#page-105-0)s of [TimingDescription-](#page-112-1)

<span id="page-22-1"></span>• [STANDARD](#page-22-1): No specific semantics are imposed on the [TimingDescription-](#page-112-1)

<span id="page-22-2"></span>• [SL\\_LET\\_INTERVAL](#page-22-2): The [TimingDescriptionEventChain](#page-112-1) represents a SL-

Please note constraint: [constr\_4515] and specification items: [TPS\_TIMEX\_00111],

dIf a [TimingDescriptionEventChain](#page-112-1) consists of further event chain [segment](#page-112-4)s then at least one sequence of event chain [segment](#page-112-4)s shall exist from the event chain's

dIf a [TimingDescriptionEventChain](#page-112-1) is not subdivided in further event chain [seg](#page-112-4)[ment](#page-112-4)s, then the reference playing the role of [segment](#page-112-4) shall reference this [TimingDe](#page-112-1)[scriptionEventChain](#page-112-1). In other words, an event chain without any event chain

23 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

it may be used in different use-cases.

**[EventChain](#page-112-1) in Adaptive Platform**

[EventChain](#page-112-1) and their semantics:

• undefined: as per [STANDARD](#page-22-1)

[EventChain](#page-112-1). It indicates the standard behavior.

[TPS\_TIMEX\_00114] in [\[6\]](#page-5-5) shall apply here also.

<span id="page-22-3"></span>**[constr\_4582] Specifying event chain [segment](#page-112-4)s**

<span id="page-22-4"></span>**[constr\_4583] Referencing no further event chain [segment](#page-112-4)s**

*Status:* DRAFT

LET interval

<span id="page-22-0"></span>**3.5.1.1 Segments**

*Status:* DRAFT

*Status:* DRAFT

[stimulus](#page-112-2) to the [response](#page-112-3).c

[segment](#page-112-4)s shall reference itself.c

c

Platform

<span id="page-23-2"></span>**[constr\_4584] Specifying [stimulus](#page-112-2) event and [response](#page-112-3) event of first and last**

dThe [stimulus](#page-112-2) event of the first event chain segment and the [response](#page-112-3) event of the last event chain segment shall reference the [stimulus](#page-112-2) and [response](#page-112-3) of the parent

The following subsections describe how to structure event chains for systems. Depending on the pre-conditions two different approaches can be distinguished: top-down

The decomposition respectively composition of event chains can be performed according to the software component hierarchy, but does not necessarily have to follow this hierarchy. The primary purpose is to increase respectively decrease granularity of the

Note that event chains are used in all AUTOSAR timing views and any composition and decomposition of event chains can be done across various AUTOSAR timing views.

In a first step the time critical path in the system is identified. This means that a causal relationship between a stimulus event and response event is described by an event chain. For this event chain a timing constraint is specified describing the time budget. The second step is to decompose this event chain into event chain segments which

Since event chain segments are event chains as well, these event chain segments can

Figure [3.6](#page-25-1) shows a time critical path between the event "requesting the brake pedal position" (*Stimulus*) and the event "making available the determined vehicle speed" (*Response*). This event chain (*EC*) is subject to a timing constraint, namely a [Laten](#page-82-0)[cyTimingConstraint](#page-82-0), and is budgeted accordingly. For example, the time budget

In subsequent steps of the development and with deeper knowledge about the system's dynamics, this event chain and its time budget can be split across the system's components. This results in the event chain segments *EC1*, *EC2* and *EC3* and their appropriate time budgets. The sum of these time budgets shall not exceed the given

24 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

implies that the given time budget gets split — decomposed —, too.

for the event chain *EC* is constrained by a maximum latency of 2 ms.

event chain the event chain segments directly belong to.c

(decomposition) and bottom-up (composition).

**event chain segment**

*Status:* DRAFT

<span id="page-23-0"></span>**3.5.1.2 Approach**

timing descriptions.

<span id="page-23-1"></span>**3.5.1.2.1 Decomposition**

be subject to further decomposition.

time budget of 2 ms.

Platform

In the first step the system is build up based on available software components including timing descriptions. In the second step available event chains are connected with each other. This results in a sequence of event chains where the response event of one event chain plays the role of the stimulus event of the subsequent event chain. In the third step, a high-level event chain is specified based on a sequence of available event chains which play the role of event chain *segments*. For this high-level event chain a time budget shall be specified. Finally, the aggregated time budget needs to be assessed if acceptable which means that the aggregated time budget shall be equal or

Figure [3.6](#page-25-1) shows the connected event chains *EC1*, *EC2* and *EC3*. For each event chain a time budget, using a [LatencyTimingConstraint](#page-82-0), is specified: The time budget of event chain *EC1* is 0.5 ms, of event chain *EC2* is 0.6 ms and of event chain *EC3* is 0.7 ms. The high-level event chain *EC* is a composition of the event chains *EC1*, *EC2* and *EC3*. The stimulus event of the high-level event chain is the event "requesting the brake pedal position" (*Stimulus*) and the response event of the high-level event chain is the event "making available the determined vehicle speed" (*Response*). Eventually, a time budget is assigned to the high-level event chain using a [Latency-](#page-82-0)[TimingConstraint](#page-82-0), for example 2 ms. This value is consistent with the aggregated

time budget of the event chain segments (0.5 ms + 0.6 ms + 0.7 ms = 1.8 ms).

25 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

less than the time budget of the high-level event chain.

<span id="page-24-0"></span>**3.5.1.2.2 Composition**

Platform

<span id="page-25-1"></span>**Figure 3.6: Example of a composed and decomposed event chain**

A sequence or hierarchy of event chains can form complex structures. However, if one of the aforementioned approaches is correctly followed then there is only a handful of patterns applicable. These patterns are introduced in the following with a simple

26 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-25-0"></span>**3.5.1.3 Patterns**

example.

Platform

The most frequently used pattern is the sequence of events. Such a sequence de-

<span id="page-26-1"></span>**Figure 3.7: Example of the "Sequence" pattern**

An example for this pattern is depicted in Figure [3.7.](#page-26-1) The event chains *EC1* through *EC3* define a causal relationship of events observed at a port of the AA called *Brake*

27 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Pedal* and a port of the AA called *Vehicle Speed Determination*.

scribes a succession of causally related events without an alternative path.

<span id="page-26-0"></span>**3.5.1.3.1 Sequence**

Platform

The "Fork" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [3.8,](#page-27-3) which shows a path that forks because the AA *Brake Controller* calculates the brake force value for each wheel (*EC5* through *EC8*).

<span id="page-27-3"></span>**Figure 3.8: Example of the "Fork" and "Join" pattern**

The "Join" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [3.8](#page-27-3) which shows a path that joins because the AA *Vehicle Speed Determination* aggregates the wheel speed values from individual wheels

The "Alternative" pattern describes the constellation where more than one path between a stimulus and response event exists. This implies that at least one "Fork" is

The pattern is illustrated in Figure [3.9](#page-28-0) which shows that an event observed at a required port of the AA *Motion Arbiter* leads to an occurrence of an event either at the port called

28 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

common stimulus event and different response events.

common response event and different stimulus events.

<span id="page-27-0"></span>**3.5.1.3.2 Fork**

<span id="page-27-1"></span>**3.5.1.3.3 Join**

(*EC13* through *EC16*).

<span id="page-27-2"></span>**3.5.1.3.4 Alternative**

followed by at least one "Join".

Platform

*Deceleration* of the AA *Brake Controller*, or at the port called *Acceleration* of the AA *Engine*. These alternative causal relationships are described by the event chains *EC2* and *EC4* in this figure. In either case, the deceleration or acceleration of the vehicle leads to the occurrence of an event at the provided port called *Vehicle Speed* of the AA *Vehicle Speed Determination* reporting the vehicle's speed. These alternative causal relationships are described by the event chains *EC3* and *EC5* which both reference the same response event. To fulfill the overall event chain, only one of the alternative

<span id="page-28-0"></span>**Figure 3.9: Example of the "Alternative" pattern**

29 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

paths shall have been occurred.

Platform

The "Cycle" pattern describes the constellation where a path from the response event

The pattern is illustrated in Figure [3.10](#page-29-2) which shows three event chains *EC8*, *EC12* and *EC17* forming a cycle. The stimulus event of event chain *EC8* is the response event of event chain *EC17*; and the response event of event chain *EC12* is the stimulus event of event chain *EC17*. Event chain *EC8* and *EC12* reference the same event in different roles, namely response event from event chain *EC8* perspective and stimulus event

Note that an event chain referencing the same event for its stimulus and its response is forbidden according to the constraint [\[constr\\_4581\]](#page-21-2). As a consequence a cycle con-

<span id="page-29-2"></span>**Figure 3.10: Example of the "Cycle" pattern**

dThe element [TimingDescriptionEvent](#page-111-1) and its specializations are used to describe the occurrences of an event which are observed at a specific location in a system

30 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-29-3"></span>**[TPS\_TIMEX\_00069] Purpose of [TimingDescriptionEvent](#page-111-1)**

during runtime respectively the operation of the system.c

of an event chain leads to the stimulus of this event chain.

from the event chain *EC12* perspective.

sists of at least two event chains.

<span id="page-29-1"></span>**3.5.2 TimingDescriptionEvent**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TIMEX\\_00001](#page-97-1)

<span id="page-29-0"></span>**3.5.1.3.5 Cycle**

Platform

TimingDescription

TimingDescriptionEvent

TDEventServiceInstance TDEventComplex

For example, this can be the start of a service or the different steps in executing an

An overview of the different event types is given in Figure [3.11.](#page-30-0) These are described

<span id="page-30-0"></span>**Figure 3.11: Overview of the different types of timing events**

Depending on the value of the [category](#page-105-0) of the [TimingDescriptionEvent](#page-111-1), it may

<span id="page-30-4"></span>**[TPS\_TIMEX\_00094] Standardized [category](#page-105-0)s of [TimingDescriptionEvent](#page-111-1) in**

dAUTOSAR standardizes the following [category](#page-105-0)s of [TimingDescriptionEvent](#page-111-1)

<span id="page-30-1"></span>• [STANDARD](#page-30-1): No specific semantics are imposed on the [TimingDescription-](#page-111-1)

<span id="page-30-2"></span>• [SL\\_LET\\_RELEASE](#page-30-2): The [TimingDescriptionEvent](#page-111-1) represents the release/s-

<span id="page-30-3"></span>• [SL\\_LET\\_TERMINATE](#page-30-3): The [TimingDescriptionEvent](#page-111-1) represents the termi-

Also note that information regarding the occurrence of a [TimingDescriptionEvent](#page-111-1)

31 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

+occurrenceExpression

0..1

executable.

in more detail in the following sub-sections.

TDEventOccurrenceExpression

be used in different use-cases.

• undefined: as per [STANDARD](#page-30-1)

tart point of an SL-LET interval

is described separately in [3.6.1.](#page-63-0)

[Event](#page-111-1). It indicates the standard behavior.

nation/end point of an SL-LET interval

Please note constraint: [constr\_4559] in [\[6\]](#page-5-5) shall apply here also.

**Adaptive Platform** *Status:* DRAFT

and their semantics:

c

Platform

<span id="page-31-0"></span>**3.5.2.1 TDEventVfb**

*Status:* DRAFT

• [VfbTiming](#page-15-1) [3.1.1](#page-13-0)

component [SwComponent](#page-109-0)

• [SystemTiming](#page-17-0) [3.1.3](#page-16-0)

*Class TDEventVfb* (abstract)

<span id="page-31-1"></span>Events::TDEventVfb

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

[Prototype](#page-109-0)

*Status:* DRAFT

*Class TDEventVfbPort* (abstract)

<span id="page-31-2"></span>Events::TDEventVfb

*[DescriptionEvent](#page-111-1)*

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

*Attribute Type Mult. Kind Note*

<span id="page-31-3"></span>**[TPS\_TIMEX\_00082] Purpose of [TDEventVfb](#page-31-1)**

dThe element [TDEventVfb](#page-31-1) and its specializations are used to describe the occur-

rences of an event which are observed at a specific location in the VFB view.c

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* A [TimingDescriptionEvent](#page-111-1) occuring on a Virtual Functional Bus (VFB) [PortPrototype](#page-107-0).

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-111-0)*, *[TimingDescriptionEvent](#page-111-1)*

**Table 3.6: TDEventVfb**

dThe element [TDEventVfbPort](#page-31-2) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the VFB view.c

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-31-1)*, *[TimingDescription](#page-111-0)*, *[Timing](#page-111-1)*

5

32 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Subclasses* [TDEventModeDeclaration,](#page-37-0) [TDEventOperation,](#page-35-0) [TDEventTrigger,](#page-38-0) [TDEventVariableDataPrototype](#page-33-0)

0..1 iref The context for the scope of this timing event.

CompositionInstanceRef

**InstanceRef implemented by:** ComponentIn

Events related to the VFB can be used during the specification of:

*Subclasses [TDEventVfbPort](#page-31-2)*, TDEventVfbPortGroup, [TDEventVfbReference](#page-32-0)

*Attribute Type Mult. Kind Note*

<span id="page-31-4"></span>**[TPS\_TIMEX\_00092] Purpose of [TDEventVfbPort](#page-31-2)**

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00019](#page-97-4)

*Note* A [TimingDescriptionEvent](#page-111-1) occuring on a [PortPrototype](#page-107-0).

*Upstream requirements:* [RS\\_TIMEX\\_00001](#page-97-1)

Platform

**InstanceRef implemented by:** PortInCompositionType

**Tags:** atp.Status=obsolete

of an AUTOSAR blueprint)

4

port [PortPrototype](#page-107-0) 0..1 ref port on which the TimingEvent shall apply

<span id="page-32-2"></span>**[TPS\_TIMEX\_00093] Purpose of [TDEventVfbReference](#page-32-0)**

specified in other views and re-used in this view.

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00019](#page-97-4)

portPrototype [PortPrototype](#page-107-0) 0..1 iref [PortPrototype](#page-107-0) on which the TimingEvent occurs

**Table 3.7: TDEventVfbPort**

dThe element [TDEventVfbReference](#page-32-0) is used to reference timing description events already specified in other timing views. In other words, it enables one to re-use existing

*Note* Reference to "other" [TimingDescriptionEvent](#page-111-1)s. These other [TimingDescriptionEvent](#page-111-1)s may be

[TDEventVfb](#page-31-1) 0..1 ref The referenced timing description event.

**Table 3.8: TDEventVfbReference**

<span id="page-32-1"></span>**[TPS\_TIMEX\_00083] [TDEventVariableDataPrototype](#page-33-0) specifies events ob-**

dThe element [TDEventVariableDataPrototype](#page-33-0) is used to specify events, namely the receipt and sending of variable data prototypes, observable at required and pro-

33 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-31-1)*, *[TimingDescription](#page-111-0)*, *[Timing](#page-111-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

**Tags:**

atp.Status=draft xml.typeElement=true

InstanceRef

PortPrototypeBlueprint 0..1 ref port on which the TimingEvent shall apply (in the context

*Class TDEventVfbPort* (abstract)

*Status:* DRAFT

*Class* **TDEventVfbReference**

<span id="page-32-0"></span>Events::TDEventVfb

*[DescriptionEvent](#page-111-1) Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

**servable at sender/receiver ports** *Status:* DRAFT

vided sender/receiver ports.c

*Upstream requirements:* [RS\\_TIMEX\\_00001](#page-97-1)

*Attribute Type Mult. Kind Note*

portPrototype Blueprint

timing models.c

referenced TDEventVfb Platform

TDEventVfb

«enumeration» TDEventVariableDataPrototypeTypeEnum literals

 variableDataPrototypeSent variableDataPrototypeReceived

[SenderReceiverInterface](#page-109-2).

«instanceRef»

+tdEventVfbPort

0..\*

<span id="page-33-0"></span>**Figure 3.12: Variable Data Prototype**

*Note* A [TimingDescriptionEvent](#page-111-1) triggered by the sending/receiving of a [VariableDataPrototype](#page-114-0) in a

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-31-1)*, *[TDEventVfbPort](#page-31-2)*, *[Timing](#page-111-0)*

dataElement [VariableDataPrototype](#page-114-0) 0..1 ref The referenced [VariableDataPrototype](#page-114-0) from a

5

34 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

+portPrototype

+port

0..1

0..1

TDEventVariableDataPrototype

TDEventVfbPort

TDEventVariableDataPrototypeTypeEnum [0..1]

AutosarDataPrototype VariableDataPrototype

+ tdEventVariableDataPrototypeType:

+dataElement 0..1

*Class* **TDEventVariableDataPrototype**

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

Events::TDEventVfb

[SenderReceiverInterface](#page-109-2) on VFB level.

*[Description](#page-111-0)*, *[TimingDescriptionEvent](#page-111-1)*

*Attribute Type Mult. Kind Note*

Platform

AUTOSAR AP R24-11

AtpBlueprintable AtpPrototype

PortPrototype

TDEventVfbPortGroup

TimingDescriptionEvent

4

**Table 3.9: TDEventVariableDataPrototype**

available in the related communication buffer (of the RTE) for the receiving SWC.

**Table 3.10: TDEventVariableDataPrototypeTypeEnum**

<span id="page-34-2"></span>**[TPS\_TIMEX\_00084] [TDEventOperation](#page-35-0) specifies events observable at clien-**

dThe element [TDEventOperation](#page-35-0) is used to specify events, namely the invocation of operations and their completion, observable at required and provided client/server

35 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventVariableDataPrototype

*Aggregated by* [TDEventVariableDataPrototype.](#page-33-0)[tdEventVariableDataPrototypeType](#page-34-1)

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

<span id="page-34-0"></span>0..1 attr The specific type of this timing event.

A point in time where the referenced variable data prototype has been successfully transmitted and is

A point in time where the referenced variable data prototype has been successfully sent out by the sending SWC, so that it is available in the related communication buffer (of the RTE) for transmission.

*Class* **TDEventVariableDataPrototype**

*Literal Description*

[TDEventVariableData](#page-34-0) [PrototypeTypeEnum](#page-34-0)

*Enumeration* **TDEventVariableDataPrototypeTypeEnum**

Events::TDEventVfb

<span id="page-34-1"></span>tdEventVariable DataPrototype Type

variableData PrototypeReceived

variableData PrototypeSent

**t/server ports.**

ports.c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TIMEX\\_00001](#page-97-1)

Platform

«enumeration» TDEventOperationTypeEnum literals

 operationCalled operationCallReceived operationCallResponseSent operationCallResponseReceived

ClientServerInterface.

0..1 attr The specific type of this timing event.

AtpPrototype PortPrototype

TimingDescriptionEvent TDEventVfb

TDEventVfbPort AtpBlueprintable

«instanceRef»

<span id="page-35-0"></span>**Figure 3.13: Operation**

*Note* A [TimingDescriptionEvent](#page-111-1) triggered by the sending/receiving of a [ClientServerOperation](#page-101-0) in a

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-31-1)*, *[TDEventVfbPort](#page-31-2)*, *[Timing](#page-111-0)*

operation [ClientServerOperation](#page-101-0) 0..1 ref The referenced [ClientServerOperation](#page-101-0) from a

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventOperation.

operationCalled A point in time where the referenced operation is called by the client SWC.

**Tags:** atp.EnumerationLiteralIndex=0

<span id="page-35-1"></span>**Table 3.11: TDEventOperation**

5

36 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

+portPrototype

0..1

+port 0..1

TDEventOperation + tdEventOperationType: TDEventOperationTypeEnum [0..1]

> ClientServerOperation + fireAndForget: Boolean [0..1]

ClientServerInterface on VFB level.

*[Description](#page-111-0)*, *[TimingDescriptionEvent](#page-111-1)*

*Attribute Type Mult. Kind Note*

[TDEventOperationType](#page-35-1)

Events::TDEventVfb

*Aggregated by* [TDEventOperation.](#page-35-0)[tdEventOperationType](#page-35-2)

+operation 0..1

*Class* **TDEventOperation**

tdEvent OperationType Events::TDEventVfb

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

*Enumeration* **TDEventOperationTypeEnum**

<span id="page-35-2"></span>[Enum](#page-35-1)

*Literal Description*

AtpStructureElement Identifiable Platform

4

**Table 3.12: TDEventOperationTypeEnum**

<span id="page-36-0"></span>**[TPS\_TIMEX\_00085] [TDEventModeDeclaration](#page-37-0) specifies events observable at**

dThe element [TDEventModeDeclaration](#page-37-0) is used to specify events, namely initiation and propagation of mode changes, observable at required and provided mode ports.c

> TimingDescriptionEvent TDEventVfb

TDEventModeDeclaration + tdEventModeDeclarationType: TDEventModeDeclarationTypeEnum [0..1]

**Figure 3.14: Mode Declaration**

37 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

AtpPrototype

ModeDeclarationGroupPrototype

+modeDeclaration 0..1

«enumeration» TDEventModeDeclarationTypeEnum literals modeDeclarationSwitchInitiated modeDeclarationSwitchCompleted

+port

0..1

0..1

+portPrototype

AtpPrototype PortPrototype

TDEventVfbPort AtpBlueprintable

«instanceRef»

A point in time where the call of the referenced operation is received by the server SWC.

A point in time where the client SWC has received the response of the referenced operation call.

A point in time where the server SWC has terminated with the execution of the referenced operation,

*Enumeration* **TDEventOperationTypeEnum**

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=3

and has sent out a response.

operationCall Received

operationCall ResponseReceived

operationCall ResponseSent

**mode ports.**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TIMEX\\_00001](#page-97-1)

Platform

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the referenced ModeDeclaration.

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the referenced ModeDeclaration.

0..1 ref The referenced ModeDeclarationGroupPrototype from a{ModeSwitchInterface}].

<span id="page-37-1"></span>0..1 attr The specific type of this timing event.

*Class* **TDEventModeDeclaration**

<span id="page-37-0"></span>Events::TDEventVfb

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

entryMode Declaration

exitMode Declaration

mode Declaration

tdEventMode DeclarationType

modeDeclaration SwitchCompleted

modeDeclaration SwitchInitiated

**ports**

*[Description](#page-111-0)*, *[TimingDescriptionEvent](#page-111-1)*

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

*Enumeration* **TDEventModeDeclarationTypeEnum**

completed.

initiated.

*Upstream requirements:* [RS\\_TIMEX\\_00001](#page-97-1)

*Status:* DRAFT

Events::TDEventVfb

*Aggregated by* [TDEventModeDeclaration](#page-37-0)[.tdEventModeDeclarationType](#page-37-2)

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

Prototype

*Literal Description*

<span id="page-37-2"></span>[TDEventMode](#page-37-1) [DeclarationTypeEnum](#page-37-1)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* A [TimingDescriptionEvent](#page-111-1) triggered by a mode switch in a ModeSwitchInterface on VFB level. *Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-31-1)*, *[TDEventVfbPort](#page-31-2)*, *[Timing](#page-111-0)*

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

**Table 3.14: TDEventModeDeclarationTypeEnum**

<span id="page-37-3"></span>**[TPS\_TIMEX\_00090] [TDEventTrigger](#page-38-0) specifies events observable at trigger**

dThe element [TDEventTrigger](#page-38-0) is used to specify events, namely the activation and

38 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

release of triggers, observable at required and provided trigger ports.c

**Table 3.13: TDEventModeDeclaration**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventModeDeclaration

Platform

«enumeration» TDEventTriggerTypeEnum literals

AtpPrototype PortPrototype

 triggerReleased triggerActivated

TDEventTrigger + tdEventTriggerType: TDEventTriggerTypeEnum [0..1]

> AtpStructureElement Identifiable

> > Trigger

*Class* **TDEventTrigger**

<span id="page-38-2"></span>tdEventTrigger Type

Events::TDEventVfb

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

[Enum](#page-38-1)

*Enumeration* **TDEventTriggerTypeEnum**

*Literal Description*

[TDEventTriggerType](#page-38-1)

*[Description](#page-111-0)*, *[TimingDescriptionEvent](#page-111-1)*

*Attribute Type Mult. Kind Note*

Events::TDEventVfb

*Aggregated by* [TDEventTrigger.](#page-38-0)[tdEventTriggerType](#page-38-2)

*Note* This is used to describe the specific event type of a TDEventTrigger.

runnable entities of the receiving SW-C. **Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

+trigger 0..1

TimingDescriptionEvent TDEventVfb

TDEventVfbPort AtpBlueprintable

<span id="page-38-0"></span>**Figure 3.15: Trigger**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* A [TimingDescriptionEvent](#page-111-1) triggered by a Trigger in a TriggerInterface on VFB level. *Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-31-1)*, *[TDEventVfbPort](#page-31-2)*, *[Timing](#page-111-0)*

trigger Trigger 0..1 ref The referenced Trigger from a TriggerInterface. **Table 3.15: TDEventTrigger**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

triggerActivated A point in time where the referenced trigger has been successfully released and is activating

triggerReleased A point in time where the referenced trigger has been successfully released by the emitting SW-C.

**Table 3.16: TDEventTriggerTypeEnum**

39 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

«instanceRef» +portPrototype

+port

0..1

0..1

<span id="page-38-1"></span>0..1 attr The specific type of this timing event.

Platform

<span id="page-39-0"></span>**3.5.2.2 TDEventServiceInstance**

*Status:* DRAFT

• [VfbTiming](#page-15-1) [3.1.1](#page-13-0)

• [SystemTiming](#page-17-0) [3.1.3](#page-16-0)

• [ServiceTiming](#page-18-1) [3.1.4](#page-18-0)

Service view.c

<span id="page-39-1"></span>**[TPS\_TIMEX\_00058] Purpose of [TDEventServiceInstance](#page-40-0)**

dThe element [TDEventServiceInstance](#page-40-0) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the

40 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

Events related to the adaptive service can be used during the specification of:

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00024](#page-98-0)

Platform

+portPrototype 0..1

+processDesign

0..1

«instanceRef,atpUriDef»

«atpUriDef»

PortInterface

AtpStructureElement Identifiable

ClientServerOperation + fireAndForget: Boolean [0..1]

> «atpVariation,atpSplitable» +method 0..\*

+method 0..1

UploadableDesignElement

ServiceInstanceToPortPrototypeMapping

TimingDescriptionEvent TDEventServiceInstance

ServiceInterface

«atpUriDef»

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription

<span id="page-40-0"></span>**Figure 3.16: Adaptive Service events**

*Note* This is the abstract parent class to describe specific timing description event types for service-oriented

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-111-0)*, *[TimingDescriptionEvent](#page-111-1) Subclasses* [TDEventServiceInstanceDiscovery,](#page-47-0) [TDEventServiceInstanceEvent,](#page-41-0) [TDEventServiceInstanceField,](#page-43-0) [TD](#page-45-0)

5

41 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

+serviceInterface 0..1

«atpVariation,atpSplitable» +field 0..\*

TDEventServiceInstanceEvent TDEventServiceInstanceField TDEventServiceInstanceMethod

+field 0..1

AutosarDataPrototype Field + hasGetter: Boolean [0..1] + hasNotifier: Boolean [0..1] + hasSetter: Boolean [0..1]

UploadableDesignElement AdaptivePlatformServiceInstance

+serviceInstance

+serviceInstanceToPortPrototypeMapping 0..1

0..1

+ majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger [0..1]

*Class TDEventServiceInstance* (abstract)

communication. **Tags:** atp.Status=draft

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

Events::TDEventServiceInstance

[EventServiceInstanceMethod](#page-45-0)

*Attribute Type Mult. Kind Note*

AutosarDataPrototype VariableDataPrototype

+event 0..1

«atpVariation,atpSplitable» +event 0..\*

UploadableDesignElement ServiceInterfaceDeployment

+serviceInterfaceDeployment 0..1

Platform

AtpBlueprintable AtpPrototype

ARElement

PortPrototype

AbstractExecutionContext Process

ProcessDesign

+design 0..1

TDEventServiceInstanceDiscovery

0..1 ref The service and the port this service is provided.

0..1

**Tags:** atp.Status=draft

4

**Table 3.17: TDEventServiceInstance**

dThe element [TDEventServiceInstanceEvent](#page-41-0) is used to describe the occurrences of an event which are observed at a specific location in the Service view.c

+serviceInstanceToPortPrototypeMapping

<span id="page-41-1"></span>**[TPS\_TIMEX\_00059] Purpose of [TDEventServiceInstanceEvent](#page-41-0)**

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00024](#page-98-0)

TimingDescriptionEvent TDEventServiceInstance

TDEventServiceInstanceEvent + tdEventServiceInstanceEventType: TDEventServiceInstanceEventTypeEnum

> AutosarDataPrototype VariableDataPrototype

+event 0..1

ServiceInterface + majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger [0..1]

«atpVariation,atpSplitable»

*Class* **TDEventServiceInstanceEvent**

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

**Tags:** atp.Status=draft

*[Description](#page-111-0)*, *[TimingDescriptionEvent](#page-111-1)*

*Attribute Type Mult. Kind Note*

+event 0..\*

PortInterface

<span id="page-41-0"></span>**Figure 3.17: Adaptive Service Event**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceEvent *Note* This is used to describe timing description events related to events of a service.

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventServiceInstance](#page-40-0)*, *[Timing](#page-111-0)*

5

42 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Class TDEventServiceInstance* (abstract)

*Status:* DRAFT

ServiceInstanceToPort PrototypeMapping

serviceInstance ToPortPrototype Mapping

Platform

AUTOSAR AP R24-11

«enumeration» TDEventServiceInstanceEventTypeEnum literals

ServiceInstanceToPortPrototypeMapping

UploadableDesignElement

 adaptiveEventReceived adaptiveEventSent

4

**Table 3.18: TDEventServiceInstanceEvent**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceEvent *Note* This is used to describe the specific event type of a TDEventServiceInstanceEvent.

adaptiveEventSent A point in time where an event provided by a service is sent through the service port of the service

**Table 3.19: TDEventServiceInstanceEventTypeEnum**

dThe element [TDEventServiceInstanceField](#page-43-0) is used to describe the occurrences of an event which are observed at a specific location in the Service view.c

43 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-42-2"></span>**[TPS\_TIMEX\_00060] Purpose of [TDEventServiceInstanceField](#page-43-0)**

<span id="page-42-0"></span>**Tags:** atp.Status=draft

1 attr The specific type of this timing event. **Tags:** atp.Status=draft

A point in time where an event required by a service subscriber is received through the service port of

event [VariableDataPrototype](#page-114-0) 0..1 ref The event provided by the service.

*Class* **TDEventServiceInstanceEvent**

[TDEventService](#page-42-0) [InstanceEventType](#page-42-0)

*Enumeration* **TDEventServiceInstanceEventTypeEnum**

**Tags:** atp.Status=draft

the service subscriber.

atp.Status=draft

atp.Status=draft

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=0

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00024](#page-98-0)

**Tags:**

provider. **Tags:**

*Status:* DRAFT

*Aggregated by* [TDEventServiceInstanceEvent](#page-41-0)[.tdEventServiceInstanceEventType](#page-42-1)

[Enum](#page-42-0)

*Literal Description*

<span id="page-42-1"></span>tdEventService InstanceEvent Type

adaptiveEvent Received

Platform

0..1

+serviceInstanceToPortPrototypeMapping

TDEventServiceInstanceField

+field 0..1

AutosarDataPrototype Field + hasGetter: Boolean [0..1] + hasNotifier: Boolean [0..1] + hasSetter: Boolean [0..1]

ServiceInterface + majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger [0..1]

*Class* **TDEventServiceInstanceField**

**Tags:** atp.Status=draft

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

[TDEventService](#page-43-1) [InstanceFieldTypeEnum](#page-43-1)

<span id="page-43-2"></span>tdEventService InstanceField Type

*[Description](#page-111-0)*, *[TimingDescriptionEvent](#page-111-1)*

*Attribute Type Mult. Kind Note*

*Enumeration* **TDEventServiceInstanceFieldTypeEnum**

**Tags:** atp.Status=draft

*Aggregated by* [TDEventServiceInstanceField](#page-43-0)[.tdEventServiceInstanceFieldType](#page-43-2)

«atpVariation,atpSplitable» +field 0..\*

PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceField *Note* This is used to describe timing description events related to fields of a service.

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventServiceInstance](#page-40-0)*, *[Timing](#page-111-0)*

**Table 3.20: TDEventServiceInstanceField**

<span id="page-43-1"></span>5

44 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceField *Note* This is used to describe the specific event type of a TDEventServiceInstanceField.

**Tags:** atp.Status=draft

1 attr The specific type of this timing event. **Tags:** atp.Status=draft

field Field 0..1 ref The field provided by the service.

<span id="page-43-0"></span>**Figure 3.18: Adaptive Service Field**

TimingDescriptionEvent TDEventServiceInstance

+ tdEventServiceInstanceFieldType: TDEventServiceInstanceFieldTypeEnum

Platform

AUTOSAR AP R24-11

UploadableDesignElement

«enumeration» TDEventServiceInstanceFieldTypeEnum literals adaptiveFieldNotificationSent adaptiveFieldNotificationReceived adaptiveFieldGetterCalled adaptiveFieldGetterCompleted adaptiveFieldSetterCalled adaptiveFieldSetterCompleted

ServiceInstanceToPortPrototypeMapping

4

A point in time where a field getter of a service is called by a service subscriber through the service

A point in time where a field getter of a service is completed and the result of the field getter is

A point in time where a field notification required by a service subscriber is received through the

A point in time where a field notification provided by a service is sent through the service port of the

A point in time where a field setter of a service is called by a service subscriber through the service

A point in time where a field setter of a service is completed and the result of the field setter is

**Table 3.21: TDEventServiceInstanceFieldTypeEnum**

dThe element [TDEventServiceInstanceMethod](#page-45-0) is used to describe the occurrences of an event which are observed at a specific location in the Service view.c

45 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Enumeration* **TDEventServiceInstanceFieldTypeEnum**

atp.Status=draft

atp.Status=draft

atp.Status=draft

service provider.

atp.Status=draft

atp.Status=draft

atp.Status=draft

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

*Status:* DRAFT

port of the service subscriber.

atp.EnumerationLiteralIndex=2

atp.EnumerationLiteralIndex=3

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=0

port of the service subscriber.

atp.EnumerationLiteralIndex=4

atp.EnumerationLiteralIndex=5

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00024](#page-98-0)

service port of the service subscriber.

received through the service subscriber's service port.

received through the service subscriber's service port.

<span id="page-44-0"></span>**[TPS\_TIMEX\_00061] Purpose of [TDEventServiceInstanceMethod](#page-45-0)**

*Literal Description*

adaptiveFieldGetter

adaptiveFieldGetter Completed

adaptiveField Notification Received

adaptiveField NotificationSent

adaptiveFieldSetter

adaptiveFieldSetter Completed

Called

Called

Platform

0..1

+serviceInstanceToPortPrototypeMapping

TDEventServiceInstanceMethod + tdEventServiceInstanceMethodType: TDEventServiceInstanceMethodTypeEnum

+method 0..1

ClientServerOperation + fireAndForget: Boolean [0..1]

ServiceInterface + majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger [0..1]

*Class* **TDEventServiceInstanceMethod**

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

[TDEventService](#page-45-1) [InstanceMethodType](#page-45-1)

[Enum](#page-45-1)

tdEventService InstanceMethod

<span id="page-45-2"></span>Type

**Tags:** atp.Status=draft

*[Description](#page-111-0)*, *[TimingDescriptionEvent](#page-111-1)*

*Attribute Type Mult. Kind Note*

*Enumeration* **TDEventServiceInstanceMethodTypeEnum**

**Tags:** atp.Status=draft

*Aggregated by* [TDEventServiceInstanceMethod](#page-45-0)[.tdEventServiceInstanceMethodType](#page-45-2)

«atpVariation,atpSplitable»

+method 0..\*

AtpStructureElement Identifiable

PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceMethod *Note* This is used to describe timing description events related to methods of a service.

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventServiceInstance](#page-40-0)*, *[Timing](#page-111-0)*

**Table 3.22: TDEventServiceInstanceMethod**

5

46 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceMethod *Note* This is used to describe the specific event type of a TDEventServiceInstanceMethod.

<span id="page-45-1"></span>**Tags:** atp.Status=draft

1 attr The specific type of this timing event. **Tags:** atp.Status=draft

method [ClientServerOperation](#page-101-0) 0..1 ref The method provided by the service.

<span id="page-45-0"></span>**Figure 3.19: Adaptive Service Method**

TimingDescriptionEvent TDEventServiceInstance

Platform

AUTOSAR AP R24-11

UploadableDesignElement

«enumeration» TDEventServiceInstanceMethodTypeEnum literals

ServiceInstanceToPortPrototypeMapping

 adaptiveMethodCalled adaptiveMethodCallReceived adaptiveMethodResponseSent adaptiveMethodResponseReceived

4

A point in time where a method of a service is called through the service subscriber's service port.

A point in time where a method call of a service is received through the service provider's service port.

A point in time where a response of a method call of a service is received through the service

A point in time where a response of a method call of a service is sent through the service provider's

**Table 3.23: TDEventServiceInstanceMethodTypeEnum**

dThe element [TDEventServiceInstanceDiscovery](#page-47-0) is used to describe the occurrences of an event which are observed at a specific location in the Service view.c

+serviceInstanceToPortPrototypeMapping

**Figure 3.20: Adaptive Service Discovery**

47 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

0..1

<span id="page-46-0"></span>**[TPS\_TIMEX\_00062] Purpose of [TDEventServiceInstanceDiscovery](#page-47-0)**

*Enumeration* **TDEventServiceInstanceMethodTypeEnum**

atp.EnumerationLiteralIndex=0

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=3

atp.EnumerationLiteralIndex=2

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00024](#page-98-0)

TDEventServiceInstanceDiscovery + tdEventServiceInstanceDiscoveryType: TDEventServiceInstanceDiscoveryTypeEnum

TimingDescriptionEvent TDEventServiceInstance

subscribers's service port.

*Literal Description*

**Tags:**

**Tags:**

**Tags:**

*Status:* DRAFT

atp.Status=draft

atp.Status=draft

atp.Status=draft

atp.Status=draft

service port. **Tags:**

adaptiveMethod Called

adaptiveMethodCall

adaptiveMethod ResponseReceived

adaptiveMethod ResponseSent

Received

Platform

AUTOSAR AP R24-11

UploadableDesignElement

ServiceInstanceToPortPrototypeMapping

 adaptiveServiceOfferStarted adaptiveServiceOfferCompleted adaptiveServiceFindStarted adaptiveServiceFindCompleted adaptiveServiceStopSubscriptionStarted adaptiveServiceStopSubscriptionCompleted adaptiveServiceSubscriptionStarted adaptiveServiceSubscriptionCompleted adaptiveServiceSubscriptionAcknowledgeCompleted adaptiveServiceSubscriptionAcknowledgeStarted

«enumeration» TDEventServiceInstanceDiscoveryTypeEnum literals

*Class* **TDEventServiceInstanceDiscovery**

**Tags:** atp.Status=draft

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

[TDEventService](#page-47-1) [InstanceDiscoveryType](#page-47-1)

<span id="page-47-2"></span>[Enum](#page-47-1)

*Literal Description*

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

atp.Status=draft

atp.Status=draft

atp.Status=draft

atp.Status=draft

atp.Status=draft

tdEventService Instance DiscoveryType

adaptiveService FindCompleted

adaptiveService FindStarted

adaptiveService OfferCompleted

adaptiveService OfferStarted

adaptiveService StopSubscription Completed

adaptiveService StopSubscription Started

adaptiveService Subscription Acknowledge Completed

*[Description](#page-111-0)*, *[TimingDescriptionEvent](#page-111-1)*

*Attribute Type Mult. Kind Note*

*Enumeration* **TDEventServiceInstanceDiscoveryTypeEnum**

**Tags:** atp.Status=draft

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=0

atp.EnumerationLiteralIndex=3

atp.EnumerationLiteralIndex=2

atp.EnumerationLiteralIndex=9

atp.EnumerationLiteralIndex=8

atp.EnumerationLiteralIndex=7

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceService

*Note* This is used to describe timing description events related to different phases of service discovery.

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventServiceInstance](#page-40-0)*, *[Timing](#page-111-0)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceService *Note* This is used to describe the specific event type of a TDEventServiceInstanceDiscovery.

*Aggregated by* [TDEventServiceInstanceDiscovery.](#page-47-0)[tdEventServiceInstanceDiscoveryType](#page-47-2)

**Table 3.24: TDEventServiceInstanceDiscovery**

A point in time where a service subscriber completes to find a needed service.

A point in time where a service subscriber starts to find a needed service.

A point in time where a service provider completes to offer a needed service.

A point in time where a service provider starts to offer a needed service.

A point in time where a service subscriber completes to stop subscribing to a needed service.

A point in time where a service subscriber starts to stop subscribing to a needed service.

5

48 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

A point in time where a service provider completes to acknowledge subscription to a needed service.

<span id="page-47-1"></span><span id="page-47-0"></span>1 attr The specific type of this timing event. **Tags:** atp.Status=draft

Platform

4

A point in time where a service provider starts to acknowledge subscription to a needed service.

A point in time where a service subscriber completes to subscribe to a needed service.

A point in time where a service subscriber starts to subscribe to a needed service.

**Table 3.25: TDEventServiceInstanceDiscoveryTypeEnum**

dThe element [TDEventComplex](#page-49-2) is used to specify relationships between occurrences

**Figure 3.21: Complex timing event**

49 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

TDEventOccurrenceExpression

«atpMixedString» TDEventOccurrenceExpressionFormula

+formula 0..1

FormulaExpression

*Enumeration* **TDEventServiceInstanceDiscoveryTypeEnum**

atp.EnumerationLiteralIndex=6

atp.EnumerationLiteralIndex=5

atp.EnumerationLiteralIndex=4

<span id="page-48-1"></span>**[TPS\_TIMEX\_00086] Purpose of [TDEventComplex](#page-49-2)**

Complex timing events can be used during the specification of:

+occurrenceExpression

0..1

**Tags:**

**Tags:**

**Tags:**

<span id="page-48-0"></span>**3.5.2.3 TDEventComplex**

*Status:* DRAFT

• [VfbTiming](#page-15-1) [3.1.1](#page-13-0)

• [SystemTiming](#page-17-0) [3.1.3](#page-16-0)

TDEventComplex

TimingDescription TimingDescriptionEvent

+event 0..1

{subsets atpReference}

*Upstream requirements:* [RS\\_TIMEX\\_00001](#page-97-1)

atp.Status=draft

atp.Status=draft

atp.Status=draft

adaptiveService Subscription Acknowledge Started

adaptiveService Subscription Completed

adaptiveService SubscriptionStarted

of events.c

Platform

*Class* **TDEventComplex**

the following section.

<span id="page-49-0"></span>**3.5.2.4 TDEventSLLET**

• [VfbTiming](#page-15-1) [3.1.1](#page-13-0)

Time".

• [ExecutableTiming](#page-16-1) [3.1.2](#page-15-0)

• [SystemTiming](#page-17-0) [3.1.3](#page-16-0)

• [MachineTiming](#page-19-2) [3.1.5](#page-19-0)

Events::TDEventComplex *Note* This is used to describe complex timing events.

*Attribute Type Mult. Kind Note* – – – – –

SL-LET timing events can be used during the specification of:

<span id="page-49-1"></span>**3.5.2.5 Occurrence Expression Language for Timing Events**

means to overcome the limitations of atomic events.

timing event for the following cases:

data or operation arguments.

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

or is described formally by the associated TDEventOccurrenceExpression.

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-111-0)*, *[TimingDescriptionEvent](#page-111-1)*

**Table 3.26: TDEventComplex**

A complex timing event is a special observable event. In comparison to the "atomic" events described above a complex event does not contain information about the context it references, like [VariableDataPrototype](#page-114-0) in [TDEventVariableDataPro](#page-33-0)[totype](#page-33-0). Instead, a complex event uses the occurrence expression to specify the context with regard to occurrences of [TimingDescriptionEvent](#page-111-1)s as describe in

For the remaining aspects, please refer to [\[6\]](#page-5-5) chapter "System Level Logical Execution

The [TimingDescriptionEvent](#page-111-1)s mentioned in the previous sections allow to specify observable events with a well-defined context. However, sometimes the context information of the events is not sufficient, because additional conditions, like a value filter or additional stimuli, influence the occurrence. Thus, the occurrence expression provides

The occurrence expression provides the ability to refine the context specification of a

**Content Filter** filters occurrences of an atomic event based on the *value* of exchanged

50 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-49-2"></span>The context of a complex timing event either is described informally, e.g. using the documentation block,

Platform

**Complex Event** combines any number of atomic and complex events to specify a new

TDEventOccurrenceExpression

timing event.

TimingDescription TimingDescriptionEvent

> {subsets atpReference}

+event 0..1

<span id="page-50-0"></span>**3.5.2.5.1 Specifying an Occurrence Expression**

0..1

+occurrenceExpression

Platform

FormulaExpression

«atpMixedString» TDEventOccurrenceExpressionFormula

Identifiable

Identifiable

Identifiable

+argument 0..1 {subsets atpReference}

+variable 0..1 {subsets atpReference}

AutosarVariableInstance

AutosarOperationArgumentInstance

TimingModeInstance

+mode 0..1

+mode 0..\*

+formula 0..1

<span id="page-50-1"></span>**Figure 3.22: The occurrence expression**

As shown in Figure [3.22,](#page-50-1) each [TimingDescriptionEvent](#page-111-1) aggregates a [TDEven](#page-54-0)[tOccurrenceExpression](#page-54-0) as an optional parameter. A [TDEventOccurrenceEx](#page-54-0)[pression](#page-54-0) is a container for all information required to formulate the expression. The expression itself is defined via [TDEventOccurrenceExpressionFormula](#page-54-1) which is derived from [FormulaExpression](#page-104-1) (see Generic Structure Template [\[5\]](#page-5-4)). The [TDE](#page-54-1)[ventOccurrenceExpressionFormula](#page-54-1) uses the capabilities of the [FormulaEx-](#page-104-1)

**–** a reference to an [AutosarOperationArgumentInstance](#page-55-1) whose value

The return type of this function is [Numerical](#page-107-2) (see constraint [constr\_4551]).

• The function *TIMEX\_occurs*, which requires as operand a reference to the [Tim](#page-111-1)[ingDescriptionEvent](#page-111-1) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-101-1). It returns TRUE if the referenced timing event occurs

• The function *TIMEX\_hasOccurred*, which requires as operand a reference to the [TimingDescriptionEvent](#page-111-1) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-101-1). It returns TRUE if the referenced timing event

51 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

[pression](#page-104-1) and adds the following functions to the expression language:

• The function *TIMEX\_value*, which requires as operand either:

**–** a reference to an [AutosarVariableInstance](#page-55-0) or

at the point in time the expression is evaluated.

shall be evaluated.

+variable 0..\*

+argument 0..\*

has occurred *at least once* before or at the same point in time the expression is

• The function *TIMEX\_timeSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-111-1) whose occurrence shall be evaluated. The return type of this function is [Float](#page-103-1) and the unit is seconds. It returns the time difference between the point in time of the last occurrence of the refer-

• The function *TIMEX\_angleSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-111-1) whose occurrence shall be evaluated. The return type of this function is [Float](#page-103-1) and the unit is degree. It returns the angle of the crank shaft between the point in time of the last occurrence of

• The function *TIMEX\_modeActive* queries the [TimingModeInstance](#page-114-1) specified as argument. The return type of this function is [Boolean](#page-101-1). It returns TRUE if the specified mode declaration is *active* at the point in time the expression is

The starting point of the time interval considered by the TIMEX functions is the point in

All operands required by the functions are references to model elements. Thus, [TDEventOccurrenceExpressionFormula](#page-54-1) requires references to the respective elements of type [TimingDescriptionEvent](#page-111-1), [AutosarVariableInstance](#page-55-0), [Au](#page-55-1)[tosarOperationArgumentInstance](#page-55-1), and [TimingModeInstance](#page-114-1). Due to the atpMixedString nature of the [TDEventOccurrenceExpressionFormula](#page-54-1) several

the referenced event and the point in time the expression is evaluated.

enced event and the point in time the expression is evaluated.

evaluated, otherwise it returns FALSE.

time the measurement of the event occurrences has been started.

<span id="page-51-0"></span>**[constr\_4569] Restricted usage of Occurence Expression functions**

shall only be used for an occurrence expression applied to a [TDEventComplex](#page-49-2).c

52 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

references can be used within the occurrence expression.

evaluated.

*Status:* DRAFT dThe functions:

• *TIMEX\_occurs*,

• *TIMEX\_hasOccurred*,

• *TIMEX\_modeActive*

• *TIMEX\_timeSinceLastOccurrence*,

• *TIMEX\_angleSinceLastOccurrence*,

Platform

<span id="page-52-0"></span>**[constr\_4570] Application rule for the occurrence expression in [TDEventCom-](#page-49-2)**

dThe occurrence expression shall be specified such that it describes an *event* rather than a state. As a consequence the occurrence expression shall ensure that a complex timing event *could* only occur at the occurrence time of one of the referenced

dThe references to model elements (e.g. the *timing event* reference targeting [Tim](#page-111-1)[ingDescriptionEvent](#page-111-1)) do have specific semantics. The usage of these references within the expression is *only* allowed as operand of the functions mentioned above.c

dThe target data prototype of the instance references of [variable](#page-54-2) and [argument](#page-54-3)

The example given below shows how to combine the functions introduced above in

A software component named *Swc1* has a required port, called *RequiredPort*, and a provided port, called *ProvidedPort*. Both ports are sender-receiver ports. The senderreceiver port interface of the required port is called *SenderReceiverInterface1*, and consists of three data elements: The first data element is called *DE1*, the second data element is called *DE2*, and the third data element is called *DE3*. Note, that alternatively it would be also possible to define three required sender-receiver ports and the port

53 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

Figure [3.23](#page-53-0) sketches the AUTOSAR software component model of this example.

<span id="page-52-2"></span>**[constr\_4591] Use only Numericals in [TDEventOccurrenceExpression](#page-54-0)**

order to specify an occurrence expression for a complex event called *EC*.

interface of each of those ports consists of one of the data elements.

**[plex](#page-49-2)**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

shall be [Numerical](#page-107-2).c

[TimingDescriptionEvent](#page-111-1)s.c

<span id="page-52-1"></span>**[constr\_4571] Use references only as function operands**

Platform

<span id="page-53-0"></span>**Figure 3.23: The SWC used by the Occurrence Expression Example**

Since the timing is described for a software component in the Virtual Functional Bus view, the [VfbTiming](#page-15-1) is used for specifying the corresponding timing model, namely the Virtual Functional Bus Timing View. And this timing model shall only contain timing description events related to the Virtual Functional Bus as described in section [3.5.2.1.](#page-31-0)

**Condition1** Either atomic timing event *E1* or *E2* shall occur. In this example, *E1* and

**Condition2** The value of the [VariableDataPrototype](#page-114-0) called *DE3* shall be greater

**Condition3** The [VariableDataPrototype](#page-114-0)s called *DE1* and *DE2* shall become

The complex event *EC* would be described by the following occurrence expression:

<sup>7</sup> && abs( TIMEX\_timeSinceLastOccurrence( /example/expression/E1 ) - <sup>8</sup> TIMEX\_timeSinceLastOccurrence( /example/expression/E2 ) ) <= 0.0005 **Listing 3.1: Event Occurrence Filter**

54 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

available at the *required* [PortPrototype](#page-107-0) called *RequiredPort* within a time in-

[PortPrototype](#page-107-0) called *Required Port* of the component called *Swc1*.

*E2* are atomic timing events [TDEventVariableDataPrototype](#page-33-0) which occur when the [VariableDataPrototype](#page-114-0)s called *DE1* and *DE2* are received on

The complex event *EC* occurs when the following conditions are fulfilled:

than 3.

<sup>1</sup> // Condition 1

<sup>4</sup> // Condition 2

<sup>6</sup> // Condition 3

terval of maximum 0.5 milliseconds.

<sup>2</sup> ( TIMEX\_occurs( /example/expression/E1 ) <sup>3</sup> || TIMEX\_occurs( /example/expression/E2 ) )

<sup>5</sup> && TIMEX\_value( /example/expression/EC/DE3 ) > 3

Platform

Due to the first condition the complex event *EC* can only occur when one of the atomic timing events *E1* or *E2* occurs at the point in time of evaluation. Thus, this expression satisfies the semantics constraint defined in [\[constr\\_4570\]](#page-52-0). Figure [3.26](#page-60-0) shows a

The corresponding AUTOSAR ARXML file fragment for the complex event *EC* has the

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to specify a filter on the occurrences of [TimingDescriptionEvent](#page-111-1)s by means of a

<span id="page-54-5"></span>mode [TimingModeInstance](#page-114-1) \* aggr An occurrence expression can reference an arbitrary

**Table 3.27: TDEventOccurrenceExpression**

timing event occurrences in correlation with specific variable and argument values.

event [TimingDescriptionEvent](#page-111-1) 0..1 ref This is one particular timing description event used in the

5

55 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is an extension of the FormulaExpression for the AUTOSAR Timing Extensions.

TDEventOccurrenceExpressionFormula. Filter criteria can be [variable](#page-54-2) and [argument](#page-54-3) values, i.e. the timing event only occurs for specific values, as well as the temporal characteristics of the occurrences of

\* aggr An occurrence expression can reference an arbitrary

be referenced in the expression.

the occurrence expression.

<span id="page-54-1"></span>expression.

A TDEventOccurrenceExpressionFormula provides the means to express the temporal characteristics of

0..1 ref This is one particular argument value used in the

expression formula.

expression formula.

The formal definition of the extended functions (ExtUnaryFunctions) is described in detail in the

0..1 aggr This is the expression formula which is used to describe

\* aggr An occurrence expression can reference an arbitrary

number of OperationArgumentPrototypes in its expression. This association aggregates instance references to OperationArgumentPrototypes which can

number of TimingModeInstances in its expression. This association aggregates instance references to Mode Declaration which can be referenced in the expression.

number of VariableDataPrototypes in its expression. This association aggregates instance references to Variable DataPrototypes which can be referenced in the

measurement of the event occurrences.

*Class* **TDEventOccurrenceExpression**

arbitrary timing events.

[ArgumentInstance](#page-55-1)

[ExpressionFormula](#page-54-1)

*Aggregated by [TimingDescriptionEvent](#page-111-1)*[.occurrenceExpression](#page-112-5) *Attribute Type Mult. Kind Note*

<span id="page-54-0"></span>Events::TDEventOccurrenceExpression

*Class* «atpMixedString» **TDEventOccurrenceExpressionFormula**

Events::TDEventOccurrenceExpression

AUTOSAR Timing Extensions.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[FormulaExpression](#page-104-1)*

argument [AutosarOperation](#page-55-1)

*Aggregated by* [TDEventOccurrenceExpression](#page-54-0)[.formula](#page-54-4)

[ArgumentInstance](#page-55-1)

following appearance:

*Base ARObject*

<span id="page-54-3"></span>argument [AutosarOperation](#page-55-1)

<span id="page-54-4"></span>formula [TDEventOccurrence](#page-54-1)

<span id="page-54-2"></span>variable [AutosarVariable](#page-55-0)

[Instance](#page-55-0)

Platform

**InstanceRef implemented by:** VariableInComponent

**InstanceRef implemented by:** OperationArgumentIn

4

**Table 3.28: TDEventOccurrenceExpressionFormula**

formula.

reference a variable instance in the occurrence expression formula. The variable instance can target to

<span id="page-55-1"></span>InstanceRef

argument instance in the occurrence expression formula. The argument instance can target to one of the

• an element inside of a composite argument used in an operation of a PortPrototype with ClientServer

DataPrototype 0..1 iref This is the reference to the instanceRef definition.

ComponentInstanceRef

<span id="page-55-0"></span>0..1 ref This is one particular variable value used in the expression formula.

mode [TimingModeInstance](#page-114-1) 0..1 ref This is one particular mode used in the expression

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

• an element inside of a composite variable provided via a PortPrototype

variableInstance DataPrototype 0..1 iref This is the reference to the instanceRef definition.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Aggregated by* [TDEventOccurrenceExpression](#page-54-0)[.argument,](#page-54-3) TimingExtensionResource.timingArgument

*Note* This class represents a reference to an argument instance. This way it is possible to reference an

• a whole argument used in an operation of a PortPrototype with ClientServerInterface

**Table 3.30: AutosarOperationArgumentInstance**

56 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**Table 3.29: AutosarVariableInstance**

*Aggregated by* [TDEventOccurrenceExpression](#page-54-0)[.variable,](#page-54-2) TimingExtensionResource.timingVariable

*Note* This class represents a reference to a variable instance within AUTOSAR. This way it is possible to

*Class* «atpMixedString» **TDEventOccurrenceExpressionFormula**

Events::TDEventOccurrenceExpression

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*

Events::TDEventOccurrenceExpression

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

• a variable provided via a PortPrototype as whole

one of the following variables:

*Attribute Type Mult. Kind Note*

*Class* **AutosarOperationArgumentInstance**

following arguments:

Interface

operation Argument Instance

variable [AutosarVariable](#page-55-0)

[Instance](#page-55-0)

*Class* **AutosarVariableInstance**

Platform

«isOfType» +type

«atpDerived» +base

1 {redefines atpBase}

+contextPortPrototype

1 {subsets atpContextElement}

0..1 {redefines

Identifiable

VariableInComponentInstanceRef

AutosarDataPrototype ApplicationCompositeElementDataPrototype

+contextDataPrototype

AtpPrototype

DataPrototype

1 {redefines

+targetDataProtoype

**AUTOSAR.**

AtpInstanceRef

{ordered, subsets atpContextElement}

+contextComponent 0..\*

atpType} +variableInstance 0..1

0..\* {ordered, subsets atpContextElement}

+rootVariableDataPrototype

VariableDataPrototype

**Figure 3.24: The required context information to reference a variable instance within**

57 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

0..1 {subsets atpContextElement}

AtpPrototype SwComponentPrototype

atpTarget} «atpVariation,atpSplitable»

AutosarVariableInstance

Platform

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

AtpBlueprintable AtpPrototype PortPrototype

+port 0..\*

«isOfType»

0..1 {redefines atpType}

+contextOperation 1 {subsets atpContextElement}

+contextPortPrototype

0..\* {ordered}

1 {subsets atpContextElement}

+type

Identifiable

OperationArgumentInComponentInstanceRef

AutosarDataPrototype ApplicationCompositeElementDataPrototype

+contextDataPrototype

<span id="page-57-0"></span>**3.5.2.6 Occurrence Expression Language Syntax**

<span id="page-57-1"></span>**3.5.2.6.1 Interpreting an Occurrence Expression**

AtpPrototype

DataPrototype

1 {redefines atpTarget}

0..1

+targetDataPrototype

**stance within AUTOSAR.**

functions and references.

+operationArgumentInstance

AutosarOperationArgumentInstance AtpPrototype

+contextComponent 0..\*

SwComponentPrototype

{ordered, subsets atpContextElement}

AtpInstanceRef

ArgumentDataPrototype

0..1 {subsets atpContextElement}

+rootArgumentDataPrototype

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

**Figure 3.25: The required context information to reference an operation argument in-**

The occurrence expression language is based on the syntax of the formula language defined in the Generic Structure Template [\[5\]](#page-5-4). It extends the language by additional functions and additional references to model elements. In the following, the implications of the extensions to the syntax are presented based on the grammar definition.

Note: The grammar defined for the formula language is not part of the listing below. It presents only the timing specific extensions of the formula language and the enhanced

Based on the specification mechanism described in the previous sections it is possible to use the occurrence expression formula to refine the timing specification to the intended precision. This section describes how such an occurrence expression has to [b](#page-111-1)e interpreted. The duty of the interpreter is to determine the occurrences of the [Tim-](#page-111-1)

58 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

+ direction: ArgumentDirectionEnum [0..1]

0..\* {ordered, subsets atpContextElement} Platform

ARElement AtpBlueprint AtpBlueprintable AtpType

AUTOSAR AP R24-11

SwComponentType

AtpBlueprintable AtpPrototype PortPrototype

«atpVariation,atpSplitable» +port 0..\*

> AtpStructureElement Identifiable

ClientServerOperation + fireAndForget: Boolean [0..1]

«atpVariation,atpSplitable» +argument

[ingDescriptionEvent](#page-111-1) for which the occurrence expression is defined. This is done in two ways, depending on whether the occurrence expression is used as a content

In this case, the occurrence expression is defined for an atomic event. Only the unary timing function *TIMEX\_value(<reference to argument or variable>)* is allowed to be used for the content filter. On each occurrence of the atomic event the interpreter checks whether the content filter defined by the expression is fulfilled. This is done by

**AutosarVariableInstance** the value of the referenced variable is evaluated at the point

**AutosarOperationArgumentInstance** the value of the referenced argument is evalu-

<span id="page-58-2"></span>**[constr\_4592] Restricted usage of [AutosarVariableInstance](#page-55-0) for Content Fil-**

dIf a content filter is defined for an atomic event then references to [AutosarVari](#page-55-0)[ableInstance](#page-55-0)s are only allowed if the atomic event is of type [TDEventVariable-](#page-33-0)[DataPrototype](#page-33-0). Only if such an atomic event occurs, the value of the variables can be evaluated. Thus, also the scope of the atomic event shall be the same as the [AutosarVariableInstance](#page-55-0), meaning that they shall point to the same [Variable-](#page-114-0)

<span id="page-58-1"></span>**[constr\_4572] Restricted usage of [AutosarOperationArgumentInstance](#page-55-1) for**

dIf a content filter is defined for an atomic event then references to [AutosarOpera](#page-55-1)[tionArgumentInstance](#page-55-1)s are only allowed if the atomic event is of type [TDEven](#page-35-0)[tOperation](#page-35-0). Only if such an atomic event occurs, the value of the operation arguments can be evaluated. Thus, also the scope of the atomic event shall be the same as the [AutosarOperationArgumentInstance](#page-55-1), meaning that they shall point to the same [ClientServerOperation](#page-101-0). Finally, references to an [AutosarOpera](#page-55-1)[tionArgumentInstance](#page-55-1) with argument direction "out" are only allowed, if the atomic event of type [TDEventOperation](#page-35-0) refers either to the point in time when the operation call response has been sent (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-SENT) or to the point in time when the operation call response has been received (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-

59 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

evaluating the function *TIMEX\_value* based on its operand type:

ated at the point in time the atomic event occurs.

filter or as a complex event.

**ter**

*Status:* DRAFT

[DataPrototype](#page-114-0).c

**Content Filter** *Status:* DRAFT

RECEIVED).c

<span id="page-58-0"></span>**3.5.2.6.1.1 Interpreting a Content Filter**

in time the atomic event occurs.

Platform

<span id="page-59-0"></span>**3.5.2.6.1.2 Interpreting a Complex Event**

( TIMEX\_occurs( t, /Example/Expression/E1 )

|| TIMEX\_occurs( t, /Example/Expression/E2 ) ) && TIMEX\_value( t, /Example/Expression/EC/DE3 ) > 3

event has occurred.

sion can return TRUE.

tevaluate respectively tE1, is FALSE.

EC(t) =

plex event EC occurs at time *t*:

In this case, the occurrence expression is defined for a complex event. All features of the occurrence expression language can be used for this expression type. At a specific point in time *t*, the interpreter evaluates the expression to determine if the complex

Considering the occurrence expression defined for the example given in Section [3.5.2.5.1,](#page-50-0) the interpreter "implements" a function *EC(t)* which returns TRUE, if the com-

&& abs( TIMEX\_timeSinceLastOccurrence( t, /Example/Expression/E1 ) -

TIMEX\_timeSinceLastOccurrence( t, /Example/Expression/E2 ) ) <= 0.0005

Since the expression satisfies [\[constr\\_4570\]](#page-52-0), it shall only be evaluated at occurrence times of *E1* or *E2*, because only then the complex event *EC* can occur and the expres-

As shown in the sketched trace in Figure [3.26](#page-60-0) the timing description events called *E1* and *E2* occur at different times. On the left hand side of this figure the two events occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E2* occurs. The result of the occurrence expression at this point in time, tevaluate respectively tE2, is TRUE. On the right hand side of this figure the two events do not occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E1* occurs. The result of the occurrence expression at this point in time,

60 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

Platform

<span id="page-60-0"></span>**Figure 3.26: Trace showing various occurrences of the timing description events** *E1* **and**

Based on the several functions provided by the occurrence expression language, the

• the value of a referenced [AutosarOperationArgumentInstance](#page-55-1) at time *t*.

• the occurrences of a referenced [TimingDescriptionEvent](#page-111-1) at time *t* and be-

• Model analysis and simulation: In a deterministic system environment, occurrences of [TimingDescriptionEvent](#page-111-1)s can be determined offline, for example the point in time a frame will be transmitted in the static segment of a FlexRay

• Target trace: The required information can be gathered from a running system by recording the points in time a [TimingDescriptionEvent](#page-111-1) has occurred.

• TIMEX\_value(t, <reference to an [AutosarVariableInstance](#page-55-0)>) returns the

• TIMEX\_value(t, <reference to an [AutosarOperationArgumentInstance](#page-55-1)>)

• TIMEX\_occurs(t, <reference to a [TimingDescriptionEvent](#page-111-1)>) returns TRUE (or 1) if the referenced event has occurred at time *t*, else it returns FALSE (or 0).

61 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

If the interpreter has the required information as input, the different functions provided

by the occurrence expression language can be interpreted as follows:

returns the operation argument value at time *t*.

• the value of a referenced [AutosarVariableInstance](#page-55-0) at time *t*.

*E2***, as well as the value of the variable** *DE3***.**

fore.

network.

variable value at time *t*.

interpreter requires the following information from the system:

There are different ways to gather the required information:

Platform

• TIMEX\_hasOccurred(t, <reference to a [TimingDescriptionEvent](#page-111-1)>) returns TRUE (or 1) if the referenced event has occurred *at least once* before or at time

• TIMEX\_timeSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-111-1)[Event](#page-111-1)>) returns the time difference between *t* and the point in time of the last

• TIMEX\_angleSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-111-1)[Event](#page-111-1)>) returns the angle difference between *t* and the point in time of the last

• TIMEX\_modeActive(t, <reference to a [TimingModeInstance](#page-114-1)>) returns TRUE (or 1) if the referenced mode is active at time *t*, else it returns FALSE (or 0).

Please refer to [\[6\]](#page-5-5) chapter "Time Base Referencing for Timing Description Events".

• [TimingDescriptionEvent](#page-111-1): classifies a single event or a group of events with a temporal restriction, for example a period, a latency or a time interval considered as synchronous. Also the direction has to be considered, which means in the semantics of the constraint it matters whether an event source (forward se-

• [TimingDescriptionEventChain](#page-112-1): a condition or property for this event chain is set. As the event chain has a semantic of a directed acyclic graph, the direction is obvious, but it matters whether a single event chain or a group of event chains

62 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

mantics) or an event sink (backward semantics) is considered.

occurrence of the referenced event. The unit of time is seconds.

occurrence of the referenced event. The unit of angle is degree.

<span id="page-61-0"></span>**3.5.2.7 Time Base Referencing for Timing Description Events**

*t*.

<span id="page-61-1"></span>**3.6 TimingConstraint**

are constrained.

Timing constraints can be applied either on:

Platform

+patternLength 0..1

+minimumDistance 0..\*

+maximumDistance 0..\*

+patternPeriod 0..1

+offset 0..\*

+patternJitter 0..1

+lowerBound 0..1

+upperBound 0..1

+patternLength 0..1

+patternPeriod 0..1

+minimumInterArrivalTime 0..1

+minimumInterArrivalTime 0..1

+minimumInterArrivalTime 0..1

+maximumInterArrivalTime 0..1

+jitter 0..1

+jitter 0..1

+period 0..1

+patternJitter 0..1

+minimum 0..1

+period 0..1

+minimum 0..1

+maximum 0..1

+maximum 0..1

+tolerance 0..1

TimingDescription

TimingConstraint EventTriggeringConstraint

TimingDescription TimingDescriptionEvent

PeriodicEventTriggering

ConcretePatternEventTriggering

BurstPatternEventTriggering + maxNumberOfOccurrences: PositiveInteger [0..1] + minNumberOfOccurrences: PositiveInteger [0..1]

ArbitraryEventTriggering

ConfidenceInterval + propability: Float [0..1]

+confidenceInterval 0..\*

SporadicEventTriggering

SynchronizationTimingConstraint + eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum [0..1]

> «enumeration» EventOccurrenceKindEnum literals singleOccurrence multipleOccurrences

**Figure 3.27: [TimingConstraint](#page-111-2) vs [TimingDescriptionEvent](#page-111-1)**

TimingDescriptionEventChain

**Figure 3.28: [TimingConstraint](#page-111-2) vs [TimingDescriptionEventChain](#page-112-1)**

Mentioned in context of a requirement specification, Timing Constraints can be used as functional requirements and therefore can be tested. For usage in context of a

63 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

+segment 0..\*

TimingConstraint OffsetTimingConstraint

«enumeration» SynchronizationTypeEnum literals stimulusSynchronization responseSynchronization

TimingConstraint LatencyTimingConstraint

+scopeEvent 0..\*

TimingConstraint

+scope 0..\* +scope 0..1

+ isPipeliningPermitted: Boolean [0..1]

SynchronizationTimingConstraint

+target 0..1

+source 0..1

+scope 0..1

+event 0..1

> TimingConstraint AgeConstraint

> > TimingConstraint

Platform

AUTOSAR AP R24-11

MultidimensionalTime + cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

performance specification, Timing Constraints can be used as system properties or

Table "Constraints" in [\[6\]](#page-5-5) gives an overview over scope and usage of the different types

<span id="page-63-3"></span>**[TPS\_TIMEX\_00071] [EventTriggeringConstraint](#page-63-2) specifies occurrence be-**

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00002,](#page-97-5) [RS\\_TIMEX\\_00006,](#page-97-6) [RS\\_-](#page-97-7)

dThe element [EventTriggeringConstraint](#page-63-2) is used to specify the particular oc-

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

modeler as an assumption or as a requirement about the occurrence of the event.

*Subclasses* [ArbitraryEventTriggering,](#page-79-0) [BurstPatternEventTriggering,](#page-75-0) [ConcretePatternEventTriggering,](#page-71-1) [PeriodicEvent](#page-64-0)

**Table 3.31: EventTriggeringConstraint**

<span id="page-63-4"></span>**[TPS\_TIMEX\_00076] [PeriodicEventTriggering](#page-64-0) specifies periodic occur-**

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00002,](#page-97-5) [RS\\_TIMEX\\_00006,](#page-97-6) [RS\\_-](#page-97-7)

dThe element [PeriodicEventTriggering](#page-64-0) is used to specify the characteristics of

64 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-111-2)*, *[Traceable](#page-114-2)*

The occurrence behavior can only be determined when a mapping from the timing events to the implementation can be obtained. However, such an occurrence behavior can also be described by the

of Timing Constraints described in the following chapters:

<span id="page-63-2"></span>[TIMEX\\_00008](#page-97-7)

*Note* Describes the occurrence behavior of the referenced timing event.

*Aggregated by [TimingExtension](#page-112-0)*[.timingGuarantee,](#page-113-1) *[TimingExtension](#page-112-0)*[.timingRequirement](#page-113-2)

[TIMEX\\_00008](#page-97-7)

a timing description event which occurs periodically.c

event [TimingDescriptionEvent](#page-111-1) 0..1 ref The referenced timing event

[Triggering,](#page-64-0) [SporadicEventTriggering](#page-69-1)

*Attribute Type Mult. Kind Note*

<span id="page-63-1"></span>**3.6.1.1 PeriodicEventTriggering**

*Status:* DRAFT

**rences of events**

currences of a given timing description event.c

*Class EventTriggeringConstraint* (abstract)

timing guarantees.

<span id="page-63-0"></span>**3.6.1 EventTriggeringConstraint**

**havior respectively model** *Status:* DRAFT Platform

EventTriggeringConstraint

PeriodicEventTriggering

MultidimensionalTime

<span id="page-64-0"></span>**Figure 3.29: PeriodicEventTriggering**

Additionally, it is possible to soften the strictness of the periodic occurrence behavior by specifying a

**Tags:** xml.sequenceOffset=20

properties of the constraint. **Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=30

of the event.

[period](#page-64-1) minus the [jitter](#page-64-2), then the

consecutive occurrences of the associated event. If the [minimumInterArrivalTime](#page-64-3) is less than the

[minimumInterArrivalTime](#page-64-3) has no effect on the

[jitter](#page-64-2), so that there can be a deviation from the [period](#page-64-1) up to the size of the [jitter](#page-64-2).

<span id="page-64-2"></span>jitter MultidimensionalTime 0..1 aggr The maximum deviation of the periodic event occurrence.

<span id="page-64-1"></span>period MultidimensionalTime 0..1 aggr The periodic distance between subsequent occurrences

**Table 3.32: PeriodicEventTriggering**

**Period** This parameter [period](#page-64-1) specifies the periodic distance between subsequent

65 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**Jitter** This parameter [jitter](#page-64-2) specifies the maximum deviation from the period.

The Periodic Event Triggering is characterized by the following parameters:

The listed parameters are required ones and are described in the following.

<span id="page-64-3"></span>MultidimensionalTime 0..1 aggr The minimum time distance between subsequent

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* Describes the behavior of an event with a strict periodic occurrence pattern, given by [period](#page-64-1).

*Base ARObject*, *[EventTriggeringConstraint](#page-63-2)*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-111-2)*

*Aggregated by [TimingExtension](#page-112-0)*[.timingGuarantee,](#page-113-1) *[TimingExtension](#page-112-0)*[.timingRequirement](#page-113-2)

+period 0..1 +jitter 0..1 +minimumInterArrivalTime 0..1

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*Class* **PeriodicEventTriggering**

minimumInter ArrivalTime

• Period

• Jitter

• Minimum Inter-Arrival Time

occurrences of the event.

*[Constraint](#page-111-2)*, *[Traceable](#page-114-2)*

*Attribute Type Mult. Kind Note*

Platform

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-64-3) speci-

<span id="page-65-0"></span>**[constr\_4589] Maximum value of the parameter [minimumInterArrivalTime](#page-64-3)**

dThe value of the parameter [minimumInterArrivalTime](#page-64-3) shall be less than or equal

Let t<sup>n</sup> be the point-in-time of the n-th occurrence of the event. A Periodic Event Triggering Constraint is satisfied if, and only if at least one reference point-in-time treference exists such that for every occurrence of the event at t<sup>n</sup> the following holds true: treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter and for all of those event occurrences the minimum distance shall be less than or equal to [mini-](#page-64-3)

∃treference | ∀n : treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter

value of [jitter](#page-64-2) is greater than or equal the value of the parameter [period](#page-64-1).

Figure [3.30](#page-66-1) illustrates the parameters of the [PeriodicEventTriggering](#page-64-0). The upper part of this figure shows the case that the value of [jitter](#page-64-2) is less than the value of the parameter [period](#page-64-1); whereas the lower part of this figure shows the case that the

66 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

the periodic event triggering constraints.

AND ∀n : tn+1 − t<sup>n</sup> ≤ minimumInterArrivalT ime

the value of the parameter [period](#page-64-1).c

[mumInterArrivalTime](#page-64-3).

*Status:* DRAFT

fies the minimum distance between subsequent occurrences of the event. Note, that if the value of the parameter [minimumInterArrivalTime](#page-64-3) is less than the value of the parameter [period](#page-64-1) minus the value of the parameter [jitter](#page-64-2), then the parameter [minimumInterArrivalTime](#page-64-3) has no effect on the properties of

Platform

<span id="page-66-1"></span>**Figure 3.30: Parameters characterizing the Periodic Event Triggering**

A Periodic Event Triggering Constraint is specified with the following parameters: [pe](#page-64-1)[riod](#page-64-1) is six milliseconds (6ms) and [jitter](#page-64-2) is two milliseconds (2ms). In other words, one imposes a timing constraint on an event to occur every six milliseconds and specifies that a deviation of two milliseconds is tolerable. In addition, it is assumed that the [minimumInterArrivalTime](#page-64-3) is one millisecond (1ms) and therefore has no impact on the timing of the event's occurrences. This timing constraint is shown in Figure [3.31.](#page-66-2) The repeating gray-colored rectangles in this figure indicate the time intervals during which the event may occur; in other words it marks the subsequent time intervals the

<span id="page-66-2"></span>**Figure 3.31: Example of a Periodic Event Triggering Constraint**

67 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-66-0"></span>**3.6.1.1.1 Examples**

event is expected to occur.

Platform

The following figures show various event occurrences recorded during the observation of a system subject to analysis. The time interval for the observation is given by tend−observation−tstart−observation. In the given example the system is observed for a period

The subsequent event occurrences shown in Figure [3.32](#page-67-0) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-64-1)

<span id="page-67-0"></span>**Figure 3.32: Event occurrences satisfying the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [3.33](#page-67-1) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-64-1) and [jitter](#page-64-2). In contrast to the example shown in Figure [3.32](#page-67-0) the reference point-in-

<span id="page-67-1"></span>**Figure 3.33: Event occurrences satisfying the given Period Event Triggering Constraint shown in the example at the beginning of this subsection, but with another reference**

68 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**shown in the example at the beginning of this subsection.**

of 33.6 milliseconds.

time is another one.

**point-in-time** treference**.**

and [jitter](#page-64-2).

Platform

The subsequent event occurrences shown in Figure [3.34](#page-68-0) violate the given periodic event triggering constraint, because the fifth occurrence of the event does not happen in its corresponding time interval given by [period](#page-64-1) and [jitter](#page-64-2). In other words, there does not exist a reference point-in-time that ensures that all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-64-1) and [jitter](#page-64-2). And this results in a violation of the parameters

<span id="page-68-0"></span>**Figure 3.34: Event occurrences violating the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [3.35](#page-68-1) violate the given periodic event triggering constraint, because the fourth occurrence of the event does not happen in its corresponding time interval given by [period](#page-64-1) and [jitter](#page-64-2). In other words, the fourth occurrence of the event happens in the time interval the fifth occurrence of

<span id="page-68-1"></span>**Figure 3.35: Event occurrences satisfying the given Period Event Triggering Constraint**

69 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**shown in the example at the beginning of this subsection.**

**shown in the example at the beginning of this subsection.**

the event happens and therefore violates the specified [jitter](#page-64-2).

[period](#page-64-1) and [jitter](#page-64-2).

Platform

EventTriggeringConstraint

<span id="page-69-6"></span>**[TPS\_TIMEX\_00077] [SporadicEventTriggering](#page-69-1) specifies sporadic occur-**

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00002,](#page-97-5) [RS\\_TIMEX\\_00006,](#page-97-6) [RS\\_-](#page-97-7)

dThe element [SporadicEventTriggering](#page-69-1) is used to specify the characteristics of

SporadicEventTriggering

MultidimensionalTime

<span id="page-69-1"></span>**Figure 3.36: SporadicEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

<span id="page-69-5"></span>jitter MultidimensionalTime 0..1 aggr The maximum devation of the sporadic event occurrence.

<span id="page-69-4"></span>period MultidimensionalTime 0..1 aggr The periodic distance between subsequent occurrences

**Table 3.33: SporadicEventTriggering**

This is a generalization of the periodic event triggering described in subsection [3.6.1.1.](#page-63-1) The difference is that the event can, but not necessarily shall occur. For this rea-

70 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-69-2"></span>MultidimensionalTime 0..1 aggr The maximum time distance between two consecutive

<span id="page-69-3"></span>MultidimensionalTime 0..1 aggr The minimum time distance between two consecutive

of the event.

Jitter=max |nthPeriod - standardPeriod|

(subsequent) occurrences of the associated event.

(subsequent) occurrences of the associated event.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=40

*Base ARObject*, *[EventTriggeringConstraint](#page-63-2)*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-111-2)*

*Note* Describes the behavior of an event which occurs occasionally or singularly.

*Aggregated by [TimingExtension](#page-112-0)*[.timingGuarantee,](#page-113-1) *[TimingExtension](#page-112-0)*[.timingRequirement](#page-113-2)

+jitter 0..1 +minimumInterArrivalTime 0..1 +maximumInterArrivalTime 0..1 +period 0..1

[TIMEX\\_00008](#page-97-7)

a timing description event which occurs sporadically.c

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*[Constraint](#page-111-2)*, *[Traceable](#page-114-2)*

*Attribute Type Mult. Kind Note*

*Class* **SporadicEventTriggering**

maximumInter ArrivalTime

minimumInter ArrivalTime

<span id="page-69-0"></span>**3.6.1.2 SporadicEventTriggering**

*Status:* DRAFT

**rences of events**

Platform

son, there is one additional parameter required for the specification of the [Spo](#page-69-1)[radicEventTriggering](#page-69-1), namely the [maximumInterArrivalTime](#page-69-2), which spec-

The first two parameters are required ones and the last two parameters are optional. These parameters are described in the following and Figure [3.37](#page-70-0) illustrates the param-

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-69-3) specifies the minimum distance between subsequent occurrences of the event.

**Maximum Inter-Arrival Time** This parameter [maximumInterArrivalTime](#page-69-2) specifies the maximum distance between subsequent occurrences of the event.

**Period** This optional parameter [period](#page-69-4) specifies the periodic distance between sub-

**Jitter** This optional parameter [jitter](#page-69-5) specifies the maximum deviation from the pe-

<span id="page-70-0"></span>**Figure 3.37: Parameters characterizing the Sporadic Event Triggering**

71 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

ifies the largest possible time distance between two event occurrences.

• Minimum Inter-Arrival Time

• Maximum Inter-Arrival Time

eters of the [SporadicEventTriggering](#page-69-1).

sequent occurrences of the event.

• Period

• Jitter

riod.

The Sporadic Event Triggering is characterized by the following parameters:

Platform

EventTriggeringConstraint

specified time interval. A list of point-in-times in the time interval given by the parameter patternLength at which

point from the beginning of the given period. This parameter is only applicable in conjunction with the

<span id="page-71-0"></span>**3.6.1.3 ConcretePatternEventTriggering**

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*Class* **ConcretePatternEventTriggering**

*[Constraint](#page-111-2)*, *[Traceable](#page-114-2)*

*Attribute Type Mult. Kind Note*

[TIMEX\\_00008](#page-97-7)

This describes events which occur following a known pattern.

**pattern of occurrences of events** *Status:* DRAFT

<span id="page-71-4"></span>**[TPS\_TIMEX\_00078] [ConcretePatternEventTriggering](#page-71-1) specifies concrete**

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00002,](#page-97-5) [RS\\_TIMEX\\_00006,](#page-97-6) [RS\\_-](#page-97-7)

dThe element [ConcretePatternEventTriggering](#page-71-1) is used to specify the charac-

ConcretePatternEventTriggering

<span id="page-71-1"></span>MultidimensionalTime

**Figure 3.38: ConcretePatternEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

*Base ARObject*, *[EventTriggeringConstraint](#page-63-2)*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-111-2)*

<span id="page-71-2"></span>offset MultidimensionalTime \* aggr The offset for each occurrence of the event in the

<span id="page-71-3"></span>patternJitter MultidimensionalTime 0..1 aggr The maximum deviation of the time interval's starting

5

72 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

the event occurs.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=10 xml.typeElement=false

parameter [patternPeriod](#page-72-0).

**Tags:**

*Note* Describes the behavior of an event that occurs according to a precisely known pattern.

*Aggregated by [TimingExtension](#page-112-0)*[.timingGuarantee,](#page-113-1) *[TimingExtension](#page-112-0)*[.timingRequirement](#page-113-2)

+offset 0..\* +patternLength 0..1 +patternPeriod 0..1 +patternJitter 0..1

teristics of a timing description event which occurs as a concrete pattern.c

Platform

repeatedly occurs. The event occurs at concrete points in

time within the given time interval. **Tags:** xml.sequenceOffset=20

repetitions of the given concrete pattern.

4

<span id="page-72-1"></span>patternLength MultidimensionalTime 0..1 aggr The duration of the time interval within which the event

<span id="page-72-0"></span>patternPeriod MultidimensionalTime 0..1 aggr The time distance between the beginnings of subsequent

**Table 3.34: ConcretePatternEventTriggering**

The Concrete Pattern Event Triggering is characterized by the following parameters:

The first two parameters are required ones, whereas the two last parameters are optional. The parameters are described in the following and are illustrated in Figure [3.39](#page-73-0)

**Pattern Length** This parameter [patternLength](#page-72-1) specifies the time interval the pat-

**Offset** This parameter [offset](#page-71-2) specifies a list of point-in-times in the time interval

**Pattern Period** This optional parameter [patternPeriod](#page-72-0) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-71-3) specifies the maximum devi-

The constraints listed below apply to the [ConcretePatternEventTriggering](#page-71-1) and

dThe [patternLength](#page-72-1) shall be specified such that the following holds: 0 ≤

73 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

shall be considered when using this event triggering constraint.

<span id="page-72-2"></span>**[constr\_4585] Specifying [patternLength](#page-72-1)**

max([offset](#page-71-2)) ≤ [patternLength](#page-72-1).c

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-72-0)

given by the parameter [patternLength](#page-72-1) at which the event occurs.

*Class* **ConcretePatternEventTriggering**

• Pattern Length

• Pattern Period

• Pattern Jitter

tern occurs in.

• Offset

and Figure [3.40.](#page-74-1)

[riod](#page-72-0).

*Status:* DRAFT

Platform

<span id="page-73-1"></span>**[constr\_4590] Specifying [patternLength](#page-72-1), [patternJitter](#page-71-3) and [patternPe-](#page-72-0)**

dThe pattern length, pattern jitter and pattern period shall be specified such that the

<span id="page-73-0"></span>**Figure 3.39: Parameters characterizing the Concrete Pattern Event Triggering**

74 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

following holds: [patternLength](#page-72-1) + [patternJitter](#page-71-3) < [patternPeriod](#page-72-0).c

**[riod](#page-72-0)**

*Status:* DRAFT

Platform

<span id="page-74-1"></span>**Figure 3.40: Parameters characterizing the Concrete Pattern Event Triggering when pe-**

<span id="page-74-2"></span>**[TPS\_TIMEX\_00079] [BurstPatternEventTriggering](#page-75-0) specifies burst of occur-**

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00002,](#page-97-5) [RS\\_TIMEX\\_00006,](#page-97-6) [RS\\_-](#page-97-7)

dThe element [BurstPatternEventTriggering](#page-75-0) is used to specify the characteris-

The purpose of the [BurstPatternEventTriggering](#page-75-0) is to describe a burst of occurrences of one and the same event. The Burst Pattern Event Triggering is characterized

75 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**riodically being repeated**

**rences of events**

<span id="page-74-0"></span>**3.6.1.4 BurstPatternEventTriggering**

[TIMEX\\_00008](#page-97-7)

tics of a timing description event which occurs as a burst.c

*Status:* DRAFT

by the following parameters:

• Minimum Inter Arrival Time

• Maximum Number of Occurrences

• Minimum Number of Occurrences

• Pattern Length

• Pattern Period

Platform

EventTriggeringConstraint

+patternJitter 0..1

given time interval. The event may never occur, or may

occurrences of the event within the given time interval.

point from the beginning of the given period. This parameter is only applicable in conjunction with the

repeatedly occurs. The event occurs at arbitrary points in

[maxNumberOfOccurrences](#page-75-1). If the parameter [minNumberOfOccurrences](#page-75-2) is specified then the event occurs at least the number of times specified by [minNumberOfOccurrences](#page-75-2) and at maximum by

+patternPeriod 0..1

The first three parameters are required ones, whereas the last three parameters are

BurstPatternEventTriggering

MultidimensionalTime

<span id="page-75-0"></span>**Figure 3.41: BurstPatternEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* Describes the maximum number of occurrences of the same event in a given time interval. Typically used

*Base ARObject*, *[EventTriggeringConstraint](#page-63-2)*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-111-2)*

<span id="page-75-1"></span>PositiveInteger 0..1 attr The maximum number of event occurrences within the

<span id="page-75-5"></span>MultidimensionalTime 0..1 aggr Specifies the minimum distance between subsequent

<span id="page-75-2"></span>PositiveInteger 0..1 attr The minimum number of event occurrences within the

<span id="page-75-6"></span>patternJitter MultidimensionalTime 0..1 aggr The maximum deviation of the time interval's starting

<span id="page-75-4"></span>patternLength MultidimensionalTime 0..1 aggr The duration of the time interval within which the event

<span id="page-75-3"></span>patternPeriod MultidimensionalTime 0..1 aggr The time distance between the beginnings of subsequent

**Table 3.35: BurstPatternEventTriggering**

The parameters are described in the following and are illustrated in Figure [3.42](#page-77-0) and

76 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

given time interval.

occur N times between 1 and

[maxNumberOfOccurrences](#page-75-1).

**Tags:** xml.sequenceOffset=10

parameter [patternPeriod](#page-75-3)

time within the given time interval.

repetitions of the given burst pattern.

+minimumInterArrivalTime 0..1

+ maxNumberOfOccurrences: PositiveInteger [0..1] + minNumberOfOccurrences: PositiveInteger [0..1]

to model a worst case activation scenario.

*Aggregated by [TimingExtension](#page-112-0)*[.timingGuarantee,](#page-113-1) *[TimingExtension](#page-112-0)*[.timingRequirement](#page-113-2)

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*[Constraint](#page-111-2)*, *[Traceable](#page-114-2)*

*Attribute Type Mult. Kind Note*

+patternLength 0..1

*Class* **BurstPatternEventTriggering**

• Pattern Jitter

optional.

maxNumberOf Occurrences

minimumInter ArrivalTime

minNumberOf Occurrences

Figure [3.43.](#page-78-1)

Platform

**Pattern Length** This parameter [patternLength](#page-75-4) specifies the duration of the time

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-75-5) speci-

**Maximum Number of Occurrences** This parameter [maxNumberOfOccurrences](#page-75-1)

**Minimum Number of Occurrences** This optional parameter [minNumberOfOccur-](#page-75-2)

**Pattern Period** This optional parameter [patternPeriod](#page-75-3) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-75-6) specifies the maximum devi-

The constraints listed below apply to the [BurstPatternEventTriggering](#page-75-0) and shall

dThe minimum and maximum number of occurrences shall be specified such that the following holds: 0 ≤ [minNumberOfOccurrences](#page-75-2) ≤ [maxNumberOfOccurrences](#page-75-1).c

dThe minimum inter-arrival time and pattern length shall be specified such that the

77 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-76-0"></span>**[constr\_4574] Specifying minimum and maximum number of occurrences**

<span id="page-76-1"></span>**[constr\_4575] Specifying minimum inter-arrival time and pattern length**

following holds: 0 < [minimumInterArrivalTime](#page-75-5) ≤ [patternLength](#page-75-4).c

be considered when using this event triggering constraint.

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-75-3)

[rences](#page-75-2) specifies the minimum number of times the event occurs within the given time interval. In other words, this parameter specifies the minimum number of times the event occurs in the given time interval. The value zero (0) for this pa-

points in time within the given time interval.

the given time interval.

[maxNumberOfOccurrences](#page-75-1).

rameter is permitted.

[riod](#page-75-3).

*Status:* DRAFT

*Status:* DRAFT

interval within which the event repeatedly occurs. The event occurs at arbitrary

fies the minimum distance between subsequent occurrences of the event within

specifies the maximum number of times the event can occur within the time interval. In other words, the event may never occur or any number of times between one (1) and the specified maximum number of occurrences. If the parameter [minNumberOfOccurrences](#page-75-2) is specified then the event occurs at least the number of times specified by [minNumberOfOccurrences](#page-75-2) and at maximum by

Platform

<span id="page-77-1"></span>**[constr\_4576] Specifying pattern length, pattern jitter and patter period**

following holds: [patternLength](#page-75-4) + [patternJitter](#page-75-6) < [patternPeriod](#page-75-3).c

dThe pattern length, pattern jitter and pattern period shall be specified such that the

<span id="page-77-0"></span>**Figure 3.42: Parameters characterizing the Burst Pattern Event Triggering**

78 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Status:* DRAFT

Platform

<span id="page-78-1"></span>**Figure 3.43: Parameters characterizing the Burst Pattern Event Triggering when periodi-**

<span id="page-78-2"></span>**[TPS\_TIMEX\_00080] [ArbitraryEventTriggering](#page-79-0) specifies arbitrary occur-**

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00002,](#page-97-5) [RS\\_TIMEX\\_00006,](#page-97-6) [RS\\_-](#page-97-7)

dThe element [ArbitraryEventTriggering](#page-79-0) is used to specify the characteristics of

MultidimensionalTime

+minimumDistance 0..\* +maximumDistance 0..\* +lowerBound 0..1 +upperBound 0..1

**Figure 3.44: ArbitraryEventTriggering**

79 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

+confidenceInterval

0..\*

[TIMEX\\_00008](#page-97-7)

This describes the occasional occurrence of a timing event.

EventTriggeringConstraint

a timing description event which occurs arbitrarily.c

ArbitraryEventTriggering

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

**cally being repeated**

**rences of an event**

<span id="page-78-0"></span>**3.6.1.5 ArbitraryEventTriggering**

*Status:* DRAFT

Platform

AUTOSAR AP R24-11

ConfidenceInterval

+ propability: Float [0..1]

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

tools (background debugger, trace analyzer, etc.) during system runtime. *Base ARObject*, *[EventTriggeringConstraint](#page-63-2)*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-111-2)*

[ConfidenceInterval](#page-79-1) \* aggr List of confidence intervals.

<span id="page-79-0"></span>The primary purpose of this event triggering is to abstract event occurrences captured by data acquisition

MultidimensionalTime \* aggr The nth array element describes the maximum distance

**Tags:**

MultidimensionalTime \* aggr The nth array element describes the minimum distance

**Tags:**

<span id="page-79-1"></span>**Table 3.36: ArbitraryEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* Additionally to the list of measured distances of event occurrences, a confidence interval can be specified for the expected distance of two consecutive event occurrences with a given probability.

lowerBound MultidimensionalTime 0..1 aggr The lower bound of the expected distance of two

upperBound MultidimensionalTime 0..1 aggr The upper bound of the expected distance of two

The Arbitrary Event Triggering is characterized by the following parameters:

propability [Float](#page-103-1) 0..1 attr The probability for the measured lower and upper bound

**Table 3.37: ConfidenceInterval**

In contrast to the [ConcretePatternEventTriggering](#page-71-1), this event triggering is not as strict to the occurrence of an event, but generally describes event occurrences.

80 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

occurrences.

occurrences.

**Tags:** xml.sequenceOffset=30

for the minimumDistance.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=20 xml.typeElement=false

for the maximumDistance.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=10 xml.typeElement=false

consecutive event occurrences.

consecutive event occurrences.

of the confidence interval.

that can be observed for a sample of n+1 event

that can be observed for a sample of n+1 event

This is an array with an identical number of elements as

This is an array with an identical number of elements as

*Note* Describes that an event occurs occasionally, singly, irregularly or randomly.

*Aggregated by [TimingExtension](#page-112-0)*[.timingGuarantee,](#page-113-1) *[TimingExtension](#page-112-0)*[.timingRequirement](#page-113-2)

*Class* **ArbitraryEventTriggering**

<span id="page-79-2"></span>confidence Interval

<span id="page-79-4"></span>maximum Distance

<span id="page-79-3"></span>minimum Distance

*Class* **ConfidenceInterval**

*Aggregated by* [ArbitraryEventTriggering](#page-79-0)[.confidenceInterval](#page-79-2)

*Attribute Type Mult. Kind Note*

*Base ARObject*

• Minimum Distance

*[Constraint](#page-111-2)*, *[Traceable](#page-114-2)*

*Attribute Type Mult. Kind Note*

Platform

is used to specify the amount of time

These parameters are required ones and are described in the following. Figure [3.45](#page-80-1)

**Minimum Distance** The parameter [minimumDistance](#page-79-3) specifies the minimum dis-

**Maximum Distance** The parameter [maximumDistance](#page-79-4) specifies the maximum dis-

<span id="page-80-1"></span>**Figure 3.45: Parameters characterizing the Arbitrary Event Triggering**

<span id="page-80-3"></span>**[TPS\_TIMEX\_00072] [LatencyTimingConstraint](#page-82-0) specifies latency constraints**

For example, this can be the time it takes for a packet of data on a bus network to get from one designated point to another, or the time it takes for a function/task to be

In the timing specification a [LatencyTimingConstraint](#page-82-0) is associated with one [TimingDescriptionEventChain](#page-112-1), and specifies the minimum and/or maximum time duration between the occurrence of the stimulus and the occurrence of the corresponding response of that chain. However, in multi-rate networks, data can get lost

81 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00002,](#page-97-5) [RS\\_TIMEX\\_00012](#page-97-8)

that elapses between the occurrence of any two timing description events.c

tance between n subsequent event occurrences, and n = 2, 3, 4, ...

tance between n subsequent event occurrences, and n = 2, 3, 4, ...

illustrates the parameters of the [ArbitraryEventTriggering](#page-79-0).

• Maximum Distance

<span id="page-80-0"></span>**3.6.2 LatencyTimingConstraint**

*Status:* DRAFT

executed on a processor.

<span id="page-80-2"></span><sup>1</sup>A synonym for delay

dThe element [LatencyTimingConstraint](#page-82-0)[1](#page-80-2)

Platform

or get duplicated because of potential different producer and consumer periods. Data loss occurs, if the consumer's period is greater than the producer's period (undersampling). Accordingly, data duplication occurs, if the consumer's period is smaller than

<span id="page-81-0"></span>**Figure 3.46: Loss and duplication of data due to under- and oversampling.**

Considering under- and oversampling, two end-to-end latency semantics are of interest for automotive systems and can thus be expressed with the AUTOSAR timing extensions. These are the *age* of a certain response and the *reaction* to a certain stimulus.

The *data age timing constraint* is mainly important in control engineering, but may appear in all domains. Here the focus is from the response perspective rather than from the stimulus perspective. In other words, the assumption is that last is best, i.e., it is accepted/tolerated that a value is overwritten along the path from stimulus to response. When for example an actuator value is periodically updated, it is of importance that the corresponding input values are not too old. In this case the constrained time of

The *reaction time constraint* is utilized when the first reaction to a stimulus is of importance. This is usually the case in body electronics, but may also be the case in other domains. One example is the time it takes from a button is pressed to the light is switched on. Another example, from the chassis domain, is the time from the brake pedal is pressed until the brakes are activated. In both cases the constrained time of importance is the delay from a given stimulus to the first corresponding response.

82 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

importance is the delay from the latest stimulus to a given response.

the producer's period (oversampling). This is depicted in figure [3.46.](#page-81-0)

Platform

TimingDescriptionEventChain + isPipeliningPermitted: Boolean [0..1]

TimingDescriptionEvent

TimingConstraint

+maximum 0..1 +nominal 0..1 +stimulus 0..1 +response 0..1

<span id="page-82-0"></span>**Figure 3.47: Latency constraint**

In contrast to scope, a causal dependency between the [stimulus](#page-112-2) and the corresponding [response](#page-112-3) of

0..1 attr The specific type of this latency constraint.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=30

0..1 ref The event chain that defines the scope of the constraint.

stimulus and the occurrence of the corresponding response of the associated event chain.

stimulus and the occurrence of the corresponding response of the associated event chain.

stimulus and the occurrence of the corresponding response of the associated event chain.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint *Note* Constrains the time duration between the occurrence of the [stimulus](#page-112-2) and the occurrence of the

<span id="page-82-4"></span>maximum MultidimensionalTime 0..1 aggr The maximum latency between the occurrence of the

<span id="page-82-3"></span>minimum MultidimensionalTime 0..1 aggr The minimum latency between the occurrence of the

<span id="page-82-5"></span>nominal MultidimensionalTime 0..1 aggr The nominal latency between the occurrence of the

**Table 3.38: LatencyTimingConstraint**

83 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-111-2)*, *[Traceable](#page-114-2)*

+scope 0..1

LatencyTimingConstraint + latencyConstraintType: LatencyConstraintTypeEnum [0..1]

MultidimensionalTime

«enumeration» LatencyConstraintTypeEnum literals

*Class* **LatencyTimingConstraint**

<span id="page-82-2"></span>[Enum](#page-83-1)

<span id="page-82-1"></span>scope [TimingDescriptionEvent](#page-112-1) [Chain](#page-112-1)

corresponding [response](#page-112-3) of that [scope](#page-82-1).

*Aggregated by [TimingExtension](#page-112-0)*[.timingGuarantee,](#page-113-1) *[TimingExtension](#page-112-0)*[.timingRequirement](#page-113-2)

the [scope](#page-82-1) is required.

[LatencyConstraintType](#page-83-1)

*Attribute Type Mult. Kind Note*

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

 reaction age

latency ConstraintType

+minimum 0..1 Platform

+segment 0..\*

AUTOSAR AP R24-11

TimingDescription

TimingDescription

*Enumeration* **LatencyConstraintTypeEnum**

latency of the event chain in the scope.

semantics has to be specified.

equal.

<span id="page-83-0"></span>**3.6.3 AgeConstraint**

*Status:* DRAFT

shall have the specified data age.

*Upstream requirements:* [RS\\_TIMEX\\_00001](#page-97-1)

*Literal Description*

*Aggregated by* [LatencyTimingConstraint](#page-82-0)[.latencyConstraintType](#page-82-2)

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint

age The [LatencyTimingConstraint](#page-82-0) is seen from the perspective of the [response](#page-112-3) event of the

reaction The [LatencyTimingConstraint](#page-82-0) is seen from the perspective of the [stimulus](#page-112-2) event of the

**Table 3.39: LatencyConstraintTypeEnum**

The attributes [minimum](#page-82-3), [maximum](#page-82-4), and [nominal](#page-82-5) of a [LatencyTimingConstraint](#page-82-0) can be used to define a lower and upper bound, as well as a nominal value for the

• In systems without over- and under-sampling, *age* and *reaction* are the same. But timing constraints are implementation-independent. Thus, at specification time when the implementation is not necessarily known, the correct latency constraint

• The minimum reaction and the minimum age latency of an event chain are always

Sometimes it is necessary to specify the age of data, when it arrives at a component on its required port with [SenderReceiverInterface](#page-109-2). If the sender of the data is known, a [TimingDescriptionEventChain](#page-112-1) can be defined from the sender to the receiver port and a [LatencyTimingConstraint](#page-82-0) with *age* semantic represents the specification of the data age. However, the actual sender of the data may be unknown. In this case the definition of a [TimingDescriptionEventChain](#page-112-1) is not possible.

dThe element [AgeConstraint](#page-84-0) is used to specify a minimum and maximum age that

Instead of an event chain, the scope of an age constraint is a [TDEventVariableDat](#page-33-0)[aPrototype](#page-33-0). Every time the scoped event occurs, the [VariableDataPrototype](#page-114-0)

84 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-83-2"></span>**[TPS\_TIMEX\_00073] [AgeConstraint](#page-84-0) to specify age constraints**

is tolerated when a variable data prototypes is received.c

The application of latency constraints leads to some interesting observations:

<span id="page-83-1"></span>[scope](#page-82-1). Given a certain [response](#page-112-3) event, the age interval of the latest [stimulus](#page-112-2) is constrained.

[scope](#page-82-1). Given a certain [stimulus](#page-112-2) event, the reaction interval of the first [response](#page-112-3) is constrained.

*Note* Specifies the [latencyConstraintType](#page-82-2) for a [LatencyTimingConstraint](#page-82-0).

Platform

TimingDescription

TimingDescriptionEvent

At a later stage during the development, when the refined software architecture exposes the relation between the actual sender of the data and the receiver, an event chain between the sending and receiving point in time shall be defined and associated with a [LatencyTimingConstraint](#page-82-0) (see [3.6.2\)](#page-80-0) in order to refine the previous

Typically, the age constraint restricts the time interval between the physical creation of the original sensor data by the corresponding sensor hardware and the availability of

**Figure 3.48: Age constraint**

An [AgeConstraint](#page-84-0) can define a minimum and maximum age for the [VariableDat-](#page-114-0)

dAn [AgeConstraint](#page-84-0) shall only be defined for events of type [TimingDescription-](#page-111-1)

[aPrototype](#page-114-0) referenced by the [TDEventVariableDataPrototype](#page-33-0) scope.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::AgeConstraint

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-111-2)*, *[Traceable](#page-114-2)*

<span id="page-84-3"></span>maximum MultidimensionalTime 0..1 aggr The received event referenced by [scope](#page-84-1) should not

<span id="page-84-2"></span>minimum MultidimensionalTime 0..1 aggr The received event referenced by [scope](#page-84-1) should not

**Table 3.40: AgeConstraint**

85 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-84-1"></span>scope [TimingDescriptionEvent](#page-111-1) 0..1 ref [TimingDescriptionEvent](#page-111-1) to be constrained.

exceed this upper bound.

precede this lower bound.

+scope 0..1

the data in the communication buffer (of the RTE) of the receiving SWC.

TimingConstraint

AgeConstraint

MultidimensionalTime

<span id="page-84-4"></span>**[constr\_4573] Restricted usage of [AgeConstraint](#page-84-0)**

[Event](#page-111-1) associated with the receipt and reading of data.c

*Note* Constrains the [scope](#page-84-1) by a [minimum](#page-84-2) and [maximum](#page-84-3) time boundary.

*Attribute Type Mult. Kind Note*

*Aggregated by [TimingExtension](#page-112-0)*[.timingGuarantee,](#page-113-1) *[TimingExtension](#page-112-0)*[.timingRequirement](#page-113-2)

+maximum 0..1

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

+minimum 0..1

*Status:* DRAFT

<span id="page-84-0"></span>*Class* **AgeConstraint**

defined age constraint.

Platform

<span id="page-85-0"></span>**3.6.4 SynchronizationTimingConstraint**

synchronization constraints are used.

**chronicity constraints**

on event chains [\(3.6.4.1\)](#page-87-0).

*Class* **SynchronizationTimingConstraint**

<span id="page-85-1"></span>Constraint

*Status:* DRAFT

The objective of synchronization in a distributed environment is to establish and maintain a consistent time base for the interaction between different subsystems, in order to obtain correct runtime order and avoid unexpected race conditions. While mechanisms to establish synchronization need to be provided at the implementation level, the necessity for synchronization needs to be expressed at design level. For this purpose,

<span id="page-85-2"></span>**[TPS\_TIMEX\_00074] [SynchronizationTimingConstraint](#page-85-1) specifies syn-**

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00002,](#page-97-5) [RS\\_TIMEX\\_00007,](#page-97-9) [RS\\_-](#page-97-7)

dThe element [SynchronizationTimingConstraint](#page-85-1) is used to specify a synchronization constraint among the occurrences of two or more timing description events.c

A [SynchronizationTimingConstraint](#page-85-1) is imposed either on events [\(3.6.4.2\)](#page-89-0) or

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

with regard to synchronization. Two scenarios are supported:

respect to a predefined tolerance.

predefined tolerance.

given time interval.

interval are permitted.

*Attribute Type Mult. Kind Note*

*Note* This constraint is used to restrict the timing behavior of different, but correlated events or event chains,

• If ([synchronizationConstraintType](#page-86-0)==[responseSynchronization](#page-86-1))

• If ([synchronizationConstraintType](#page-86-0)==[stimulusSynchronization](#page-87-1))

In case the constraint is imposed on events the following two scenarios are supported:

5

86 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

shall occur synchronously with respect to a predefined tolerance.

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-111-2)*, *[Traceable](#page-114-2)*

*Aggregated by [TimingExtension](#page-112-0)*[.timingGuarantee,](#page-113-1) *[TimingExtension](#page-112-0)*[.timingRequirement](#page-113-2)

responses shall occur synchronously with respect to a predefined tolerance.

**–** [TimingDescriptionEvent](#page-111-1)s: An arbitrary number of correlated events which play the role of

**–** [TimingDescriptionEventChain](#page-112-1)s: An arbitrary number of correlated event chains with a common stimulus, but different responses, where the responses shall occur synchronously with

**–** [TimingDescriptionEventChain](#page-112-1)s: An arbitrary number of correlated event chains with a

• If ([eventOccurrenceKind](#page-86-2)==singleOccurrence): any of the events shall occur only once in the

• If ([eventOccurrenceKind](#page-86-2)==multipleOccurrences): any of the events may occur more than once in the given time interval. In other words multiple occurrences of an event within the given time

**–** [TimingDescriptionEvent](#page-111-1)s:An arbitrary number of correlated events which play the role of stimuli

common response, but different stimuli, where the stimuli shall occur synchronously with respect to a

[TIMEX\\_00008,](#page-97-7) [RS\\_TIMEX\\_00017](#page-97-10)

Platform

0..1 attr Indicates whether the referenced events shall occur only

occurrences) in the given time interval.

\* ref The event chains that are in the scope of the constraint.

0..1 attr Indicates whether the associated events of the

stimulus or response.

<span id="page-86-3"></span>occurs.

Indicates whether the referenced events shall occur only once (single occurrence) or multiple times

<span id="page-86-1"></span>In case that the Synchronization Timing Constraint is specified for event chains, the response events of the associated event chains shall occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events shall occur synchronously with respect to the specified tolerance. All associated events represent the response events of a common stimulus event, even such a stimulus event is not known yet or not

**Table 3.41: SynchronizationTimingConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

Specifies that an event may occur more than once in a given time interval.

<span id="page-86-6"></span>**Table 3.42: EventOccurrenceKindEnum**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

associated event chains shall have the same stimulus event.

*Note* Specifies the [synchronizationConstraintType](#page-86-0) for a [SynchronizationTimingConstraint](#page-85-1).

5

87 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Note* Specifies the [eventOccurrenceKind](#page-86-2) for a [SynchronizationTimingConstraint](#page-85-1).

once (single occurrence) or multiple times (multiple

Mutually exclusive to [scope](#page-86-5), see ([constr\_4522])

SynchronizationTimingConstraint have a common

Mutually exclusive to [scopeEvent](#page-86-4), see ([constr\_4522]).

synchronized events shall occur. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of the referenced events

4

scopeEvent [TimingDescriptionEvent](#page-111-1) \* ref The events that are in the scope of the constraint.

<span id="page-86-7"></span>tolerance MultidimensionalTime 0..1 aggr The maximum time interval, within which the

*Class* **SynchronizationTimingConstraint**

<span id="page-86-2"></span>[Enum](#page-86-3)

<span id="page-86-5"></span>scope [TimingDescriptionEvent](#page-112-1) [Chain](#page-112-1)

<span id="page-86-0"></span>[Enum](#page-86-6)

*Enumeration* **EventOccurrenceKindEnum**

*Enumeration* **SynchronizationTypeEnum**

Constraint

*Literal Description*

*Literal Description*

multiple Occurrences

response Synchronization Constraint

*Aggregated by* [SynchronizationTimingConstraint](#page-85-1)[.eventOccurrenceKind](#page-86-2)

**Tags:** atp.EnumerationLiteralIndex=0 singleOccurrence The referenced event shall occur only once in a given time interval.

**Tags:** atp.EnumerationLiteralIndex=1

*Aggregated by* [SynchronizationTimingConstraint](#page-85-1)[.synchronizationConstraintType](#page-86-0)

available in the scope of the model. **Tags:** atp.EnumerationLiteralIndex=0

(multiple occurrences) in the given time interval.

[EventOccurrenceKind](#page-86-3)

<span id="page-86-4"></span>[SynchronizationType](#page-86-6)

event

OccurrenceKind

synchronization ConstraintType

Platform

4

**Table 3.43: SynchronizationTypeEnum**

<span id="page-87-2"></span>**[constr\_4588] [SynchronizationTimingConstraint](#page-85-1) shall either reference**

dThe [SynchronizationTimingConstraint](#page-85-1) shall either reference timing descrip-

The purpose of the [SynchronizationTimingConstraint](#page-85-1) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. In the former case (stimulus synchronization) the referenced event chains shall have the same response event (join), or in the latter case (response

The [SynchronizationTimingConstraint](#page-85-1) is characterized by the following pa-

The parameters are described in the following and are illustrated in Figure [3.49](#page-88-0) and

**Tolerance** The parameter [tolerance](#page-86-7) specifies the time interval within which the ref-

**Event Occurrence Kind** The optional parameter [eventOccurrenceKind](#page-86-2) specifies

88 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

occur multiple times (multiple occurrences) in the given time interval.

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

whether the referenced events shall occur only once (single occurrence) or may

tion events or timing description event chains, but not both at the same time.c

<span id="page-87-0"></span>**3.6.4.1 SynchronizationTimingConstraint on Event Chains**

synchronization) they shall have the same stimulus event (fork).

associated event chains shall have the same response event.

available in the scope of the model. **Tags:** atp.EnumerationLiteralIndex=1

<span id="page-87-1"></span>In case that the Synchronization Timing Constraint is specified for event chains, the stimulus events of the associated event chains shall occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events shall occur synchronously with respect to the specified tolerance. All associated events represent the stimulus events of a common response event, even such a response event is not known yet or not

*Enumeration* **SynchronizationTypeEnum**

**events or event chains**

*Status:* DRAFT

rameters:

Figure [3.50.](#page-88-1)

• Tolerance

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

stimulus Synchronization Platform

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-86-0)

<span id="page-88-2"></span>**[constr\_4580] [SynchronizationTimingConstraint](#page-85-1) shall reference at least**

dIn the case, that the [SynchronizationTimingConstraint](#page-85-1) is imposed on event

dThe attribute [synchronizationConstraintType](#page-86-0) shall be specified if the [Syn-](#page-85-1)

<span id="page-88-0"></span>**Figure 3.49: Parameters characterizing the Synchronization Timing Constraint imposed**

<span id="page-88-1"></span>**Figure 3.50: Parameters characterizing the Synchronization Timing Constraint imposed**

89 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

chains then at least two (2) timing description event chains shall be referenced.c

<span id="page-88-3"></span>**[constr\_4587] Specifying attribute [synchronizationConstraintType](#page-86-0)**

[chronizationTimingConstraint](#page-85-1) is imposed on event chains.c

**two event chains** *Status:* DRAFT

*Status:* DRAFT

**on the stimulus events of event chains.**

**on the response events of event chains.**

[straintType](#page-86-0) specifies whether the [SynchronizationTimingConstraint](#page-85-1) is imposed on the stimulus or response events of the referenced event chains.

Platform

An example for synchronizing on *stimuli* of event chains would be an adaptive cruise control that expects data from different sensors, which shall be sampled (quasi) simul-

An example for synchronizing on *responses* of event chains would be the blinking of different indicator lights, which shall occur (quasi) simultaneously with respect to a

As mentioned above, the purpose of the [SynchronizationTimingConstraint](#page-85-1) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. However, in some cases the complete event chains are not entirely known, or not available in the scope of the model, at the point in time the timing constraint shall be specified. For this purpose, the AUTOSAR Timing Extensions allow the specification of synchronization constraints on events. In this case, the events referenced by the constraint are related implicitly, because they have a common stimulus (in case of constraint type [responseSynchronization](#page-86-1) or a common response (in case of constraint type [stimulusSynchronization](#page-87-1) not known

At a later stage during the development, when the refined software architecture exposes the complete event chains (e.g. because the common stimulus gets known), the respective event chains shall be specified and associated with a [Synchronization-](#page-85-1)[TimingConstraint](#page-85-1) on event chains (see [3.6.4.1\)](#page-87-0) in order to refine the previously

taneously with respect to a predefined tolerance.

yet, or not available in the scope of the model.

defined [SynchronizationTimingConstraint](#page-85-1) on events.

«enumeration» EventOccurrenceKindEnum literals singleOccurrence multipleOccurrences

**Figure 3.51: Synchronization Timing Constraint on Events**

90 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

Identifiable Traceable

TimingConstraint

SynchronizationTimingConstraint

+ eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum [0..1]

MultidimensionalTime + cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

+tolerance 0..1

<span id="page-89-0"></span>**3.6.4.2 SynchronizationTimingConstraint on Events**

predefined tolerance.

Platform

AUTOSAR AP R24-11

TimingDescription

+response 0..1

TimingDescription

TimingDescriptionEvent

+stimulus 0..1

TimingDescriptionEventChain + isPipeliningPermitted: Boolean [0..1]

«enumeration» SynchronizationTypeEnum literals stimulusSynchronization responseSynchronization

+scope

0..\*

+scopeEvent

0..\*

The purpose of the [SynchronizationTimingConstraint](#page-85-1) is to impose a synchronization constraint among the occurrences of two or more events. The [Synchroniza-](#page-85-1)

[tionTimingConstraint](#page-85-1) is characterized by the following parameters:

The parameters are described in the following and are illustrated in Figure [3.52.](#page-91-1)

**Tolerance** The parameter [tolerance](#page-86-7) specifies the time interval within which the ref-

**Event Occurrence Kind** The parameter [eventOccurrenceKind](#page-86-2) specifies whether

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-86-0)

<span id="page-90-0"></span>**[constr\_4579] [SynchronizationTimingConstraint](#page-85-1) shall reference at least**

dIn the case, that the [SynchronizationTimingConstraint](#page-85-1) is imposed on events

dThe attribute [synchronizationConstraintType](#page-86-0) shall be specified if the [Syn-](#page-85-1)

91 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

[nizationTimingConstraint](#page-85-1) have a common stimulus or response.

multiple times (multiple occurrences) in the given time interval.

then at least two (2) timing description events shall be referenced.c

[chronizationTimingConstraint](#page-85-1) is imposed on events.c

<span id="page-90-1"></span>**[constr\_4586] Specifying attribute [synchronizationConstraintType](#page-86-0)**

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

the referenced events shall occur only once (single occurrence) or may occur

[straintType](#page-86-0) specifies whether the associated events of the [Synchro-](#page-85-1)

• Tolerance

**two events**

*Status:* DRAFT

*Status:* DRAFT

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

Platform

<span id="page-91-1"></span>**Figure 3.52: Parameter characterizing the Synchronization Constraint**

<span id="page-91-2"></span>**[TPS\_TIMEX\_00081] [OffsetTimingConstraint](#page-92-0) specifies offset between occur-**

dThe element [OffsetTimingConstraint](#page-92-0) is used to specify an offset between the

An [OffsetTimingConstraint](#page-92-0) bounds the time offset between the occurrence of two timing events, without requiring a direct functional dependency between the source

92 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Upstream requirements:* [RS\\_TIMEX\\_00001,](#page-97-1) [RS\\_TIMEX\\_00002,](#page-97-5) [RS\\_TIMEX\\_00008](#page-97-7)

<span id="page-91-0"></span>**3.6.5 OffsetTimingConstraint**

*Status:* DRAFT

occurrences of two timing description events.c

**rences of events**

and the target.

Platform

+source 0..1 +target 0..1

<span id="page-92-0"></span>**Figure 3.53: Offset Timing Constraint**

*Note* Bounds the time offset between the occurrence of two timing events, without requiring a direct functional

If the [target](#page-92-2) event occurs, it is expected to occur earliest with the [minimum](#page-92-3), and latest with the

after the occurrence of the source event.

**Tags:** xml.sequenceOffset=20

synchronized with.

the source event.

the occurrence of the source event. **Tags:** xml.sequenceOffset=10

Note: not every [source](#page-92-1) event occurrence shall be followed by a [target](#page-92-2) event occurrence. In contrast to [LatencyTimingConstraint](#page-82-0), there shall not necessarily be a causal dependency

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::OffsetConstraint

[maximum](#page-92-4) offset relatively after the occurrence of the [source](#page-92-1) event.

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-111-2)*, *[Traceable](#page-114-2)*

<span id="page-92-4"></span>maximum MultidimensionalTime 0..1 aggr The maximum offset the target event occurs relatively

<span id="page-92-3"></span>minimum MultidimensionalTime 0..1 aggr The mimum offset the target event occurs relatively after

<span id="page-92-2"></span>target [TimingDescriptionEvent](#page-111-1) 0..1 ref The timing event which is expected to occur timely after

**Table 3.44: OffsetTimingConstraint**

93 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-92-1"></span>source [TimingDescriptionEvent](#page-111-1) 0..1 ref The timing event that the target event is to be

dependency between the [source](#page-92-1) and the [target](#page-92-2).

*Aggregated by [TimingExtension](#page-112-0)*[.timingGuarantee,](#page-113-1) *[TimingExtension](#page-112-0)*[.timingRequirement](#page-113-2)

between the [source](#page-92-1) and [target](#page-92-2) event.

*Attribute Type Mult. Kind Note*

OffsetTimingConstraint

Identifiable Traceable TimingConstraint

MultidimensionalTime

+minimum 0..1 +maximum 0..1

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*Class* **OffsetTimingConstraint**

Platform

AUTOSAR AP R24-11

TimingDescription

TimingDescriptionEvent

<span id="page-93-0"></span>**3.6.6 Traceability of Constraints**

*Upstream requirements:* [RS\\_TIMEX\\_00010](#page-97-11)

*Status:* DRAFT

ing constraints, are traceable.c

ments.

<span id="page-93-1"></span>**[TPS\_TIMEX\_00089] [TimingConstraint](#page-111-2) is a [Traceable](#page-114-2)**

dThe element [TimingConstraint](#page-111-2) and all of its specializations, commonly called tim-

The support for traceability [\[3\]](#page-5-2) enables one to specify relationships between timing constraints and corresponding AUTOSAR elements that satisfy those timing require-

94 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

Platform

<span id="page-94-0"></span>**3.7 Logical Execution Time**

Logical Execution Time (LET) is currently restricted to CP.

95 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

Platform

<span id="page-95-0"></span>**3.8 System Level Logical Execution Time**

the development phase, which is associated with the view.

<span id="page-95-3"></span>**[TPS\_TIMEX\_00075] Optional use of timing extensions**

<span id="page-95-1"></span>**3.9 Blueprinting**

<span id="page-95-2"></span>**3.10 Methodology**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TIMEX\\_00003](#page-97-12)

steps.

Please refer to [\[6\]](#page-5-5) chapter "Blueprinting".

Please refer to [\[6\]](#page-5-5) chapter "System Level Logical Execution Time".

The AUTOSAR methodology (see [\[7\]](#page-5-6) for a general introduction) provides several welldefined process steps, and furthermore artifacts that are provided or needed by these

For each of these views a special focus of timing specification can be applied, depending on the availability of necessary information, the role a certain artifact is playing and

dThe elements [TimingExtension](#page-112-0), [TimingDescription](#page-111-0), and [TimingCon](#page-111-2)[straint](#page-111-2) of the timing extensions are derived from the element [ARElement](#page-99-2). This enables one to deliver timing extensions in a separate document. In addition, there are no external references from any template that point to timing extensions elements.c

96 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

Platform

<span id="page-96-0"></span>**A Reference Material**

posed.

discussed in the table [A.1.](#page-0-0)

imposition time in Table [A.1.](#page-0-0)

**at the time when the VFB Timing Description is**

**at the time when the Executable Timing**

**at the time when the**

**at the time when the**

**at the time when the**

**Description is complete**

**Description is complete**

**Description is complete**

**System Timing Description**

listed in Table [A.1.](#page-0-0)

**complete**

**is complete**

**Machine Timing**

**Service Timing**

<span id="page-96-1"></span>**A.1 Terms and Abbreviations**

<span id="page-96-2"></span>**A.2 Imposition Times of Constraints**

times, applicable for other *AUTOSAR platforms*.

Imposition Time Description

The main list of terms and abbreviations are defined in [\[8\]](#page-5-7) and [\[6\]](#page-5-5).

The constraints formulated in this document have different *actual* imposition times which denote the steps in the workflow when the respective constraint has to be im-

Some imposition times "include" other imposition times, an example for this relation is

The imposition times that are considered applicable in the scope of this document[1](#page-96-6) are

Please note that the imposition times are intentionally rendered as technical terms such that it is possible to link back from each constraint to the definition of the affected

Some constraints, however, *may* also be meaningful in the context of other imposition

VFB Timing is complete.

<span id="page-96-3"></span>Executable Timing is complete.

System Timing is complete.

<span id="page-96-5"></span>Machine Timing is complete.

<span id="page-96-4"></span>Service Timing is complete.

5

<span id="page-96-6"></span><sup>1</sup>Different imposition times may be defined in the context of other AUTOSAR standard documents

97 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

This imposition time is aimed at the time when a

This imposition time is aimed at the time when a

This imposition time is aimed at the time when a

This imposition time is aimed at the time when a

This imposition time is aimed at the time when a

Platform

This means that the constraint is invariant of the imposition time and therefore universally applicable.

until some step in the workflow.

cleaning up the model.

**Table A.1: Imposition Times considered in the scope of this document**

The following table references the requirements specified in AUTOSAR RS Timing

<span id="page-97-1"></span>**[RS\_TIMEX\_00001]** Timing properties [\[TPS\\_TIMEX\\_00058\]](#page-39-1) [\[TPS\\_TIMEX\\_00059\]](#page-41-1) [\[TPS\\_TIMEX\\_00060\]](#page-42-2)

<span id="page-97-5"></span>**[RS\_TIMEX\_00002]** Timing constraints [\[TPS\\_TIMEX\\_00071\]](#page-63-3) [\[TPS\\_TIMEX\\_00072\]](#page-80-3) [\[TPS\\_TIMEX\\_00074\]](#page-85-2)

[\[TPS\\_TIMEX\\_00074\]](#page-85-2)

[\[TPS\\_TIMEX\\_00089\]](#page-93-1)

[\[TPS\\_TIMEX\\_00074\]](#page-85-2)

5

98 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

Extensions [\[9\]](#page-5-8) and denotes how each of them are satisfied by the meta-model.

Some model configurations *never* make sense and therefore need to be restricted as early as possible in order to avoid the situation where obviously non-sensical model content is unjustifiably tolerated

And then (considerable) effort has to be spent for

[\[TPS\\_TIMEX\\_00061\]](#page-44-0) [\[TPS\\_TIMEX\\_00062\]](#page-46-0) [\[TPS\\_TIMEX\\_00063\]](#page-19-4) [\[TPS\\_TIMEX\\_00064\]](#page-15-2) [\[TPS\\_TIMEX\\_00065\]](#page-18-3) [\[TPS\\_TIMEX\\_00069\]](#page-29-3) [\[TPS\\_TIMEX\\_00070\]](#page-21-3) [\[TPS\\_TIMEX\\_00071\]](#page-63-3) [\[TPS\\_TIMEX\\_00072\]](#page-80-3) [\[TPS\\_TIMEX\\_00073\]](#page-83-2) [\[TPS\\_TIMEX\\_00074\]](#page-85-2) [\[TPS\\_TIMEX\\_00076\]](#page-63-4) [\[TPS\\_TIMEX\\_00077\]](#page-69-6) [\[TPS\\_TIMEX\\_00078\]](#page-71-4) [\[TPS\\_TIMEX\\_00079\]](#page-74-2) [\[TPS\\_TIMEX\\_00080\]](#page-78-2) [\[TPS\\_TIMEX\\_00081\]](#page-91-2) [\[TPS\\_TIMEX\\_00082\]](#page-31-3) [\[TPS\\_TIMEX\\_00083\]](#page-32-1) [\[TPS\\_TIMEX\\_00084\]](#page-34-2) [\[TPS\\_TIMEX\\_00085\]](#page-36-0) [\[TPS\\_TIMEX\\_00086\]](#page-48-1) [\[TPS\\_TIMEX\\_00087\]](#page-15-3) [\[TPS\\_TIMEX\\_00088\]](#page-17-1) [\[TPS\\_TIMEX\\_00090\]](#page-37-3) [\[TPS\\_TIMEX\\_00092\]](#page-31-4) [\[TPS\\_TIMEX\\_00093\]](#page-32-2)

[\[TPS\\_TIMEX\\_00076\]](#page-63-4) [\[TPS\\_TIMEX\\_00077\]](#page-69-6) [\[TPS\\_TIMEX\\_00078\]](#page-71-4) [\[TPS\\_TIMEX\\_00079\]](#page-74-2) [\[TPS\\_TIMEX\\_00080\]](#page-78-2) [\[TPS\\_TIMEX\\_00081\]](#page-91-2)

[\[TPS\\_TIMEX\\_00071\]](#page-63-3) [\[TPS\\_TIMEX\\_00076\]](#page-63-4) [\[TPS\\_TIMEX\\_00077\]](#page-69-6) [\[TPS\\_TIMEX\\_00078\]](#page-71-4) [\[TPS\\_TIMEX\\_00079\]](#page-74-2) [\[TPS\\_TIMEX\\_00080\]](#page-78-2)

[\[TPS\\_TIMEX\\_00071\]](#page-63-3) [\[TPS\\_TIMEX\\_00074\]](#page-85-2) [\[TPS\\_TIMEX\\_00076\]](#page-63-4) [\[TPS\\_TIMEX\\_00077\]](#page-69-6) [\[TPS\\_TIMEX\\_00078\]](#page-71-4) [\[TPS\\_TIMEX\\_00079\]](#page-74-2)

[\[TPS\\_TIMEX\\_00080\]](#page-78-2) [\[TPS\\_TIMEX\\_00081\]](#page-91-2)

[\[TPS\\_TIMEX\\_00092\]](#page-31-4) [\[TPS\\_TIMEX\\_00093\]](#page-32-2)

4

**at anyTime in the**

<span id="page-97-0"></span>**A.3 Requirements Traceability**

**Requirement Description Satisfied by**

<span id="page-97-12"></span><span id="page-97-2"></span>**[RS\_TIMEX\_00003]** Optionality of timing constraints [\[TPS\\_TIMEX\\_00075\]](#page-95-3) **[RS\_TIMEX\_00004]** Event chains [\[TPS\\_TIMEX\\_00070\]](#page-21-3) **[RS\_TIMEX\_00005]** Structure of event chains [\[TPS\\_TIMEX\\_00070\]](#page-21-3)

<span id="page-97-8"></span>**[RS\_TIMEX\_00012]** Sensor/actuator delay [\[TPS\\_TIMEX\\_00072\]](#page-80-3)

<span id="page-97-6"></span><span id="page-97-3"></span>**[RS\_TIMEX\_00006]** Triggering behavior of event chains

<span id="page-97-9"></span>**[RS\_TIMEX\_00007]** Synchronization of event chains

<span id="page-97-7"></span>**[RS\_TIMEX\_00008]** Multiple asynchronous time bases

<span id="page-97-11"></span>**[RS\_TIMEX\_00010]** Validity of timing properties

<span id="page-97-10"></span>**[RS\_TIMEX\_00017]** Synchronization constraint on events

<span id="page-97-4"></span>**[RS\_TIMEX\_00019]** AUTOSAR Methodology support

and constraints

**workflow**

Platform

[\[TPS\\_TIMEX\\_00058\]](#page-39-1) [\[TPS\\_TIMEX\\_00059\]](#page-41-1) [\[TPS\\_TIMEX\\_00060\]](#page-42-2) [\[TPS\\_TIMEX\\_00061\]](#page-44-0) [\[TPS\\_TIMEX\\_00062\]](#page-46-0) [\[TPS\\_TIMEX\\_00063\]](#page-19-4)

[\[TPS\\_TIMEX\\_00064\]](#page-15-2) [\[TPS\\_TIMEX\\_00065\]](#page-18-3)

4

**Table A.2: Requirements Tracing**

99 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**Requirement Description Satisfied by**

Communication

<span id="page-98-0"></span>**[RS\_TIMEX\_00024]** Support for Service Oriented

Platform

<span id="page-99-0"></span>**B Mentioned Class Tables**

<span id="page-99-2"></span>packages of course).

*Class ARElement* (abstract)

*Aggregated by* ARPackage.element

*Class* **AUTOSAR**

*Base ARObject*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*UploadablePackageElement*, ViewMapSet

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-99-1"></span>**Tags:** xml.globalElement=true

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet, Allocator, ApApplicationError, Ap

**Table B.1: ARElement**

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

5

100 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

ApplicationErrorDomain, ApApplicationErrorSet, ApplicabilityInfoSet, *AutosarDataType*, *BaseType*, BlueprintMappingSet, BuildActionManifest, CalibrationParameterValueSet, CanXlProps, ClientId DefinitionSet, Collection, *CompositionPortToExecutablePortMapping*, CompuMethod, ConsistencyNeeds BlueprintSet, ConstantSpecification, ConstantSpecificationMappingSet, CryptoEllipticCurveProps, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, Crypto SignatureScheme, DataConstr, DataExchangePoint, DataTransformationSet, DataTypeMappingSet, Dds CpConfig, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2EProfileCompatibilityProps, E2EProfileConfigurationSet, EndToEndProtection Set, EthIpProps, EthTcpIpIcmpProps, EthTcpIpProps, EvaluatedVariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, FirewallRule, GeneralPurposeConnection, *GrantDesign*, Hw Category, HwElement, HwType, *IEEE1722TpConnection*, IPSecConfigProps, *IdsCommonElement*, Ids Design, ImpositionTimeDefinitionGroup, InterfaceMapping, InterpolationRoutineMappingSet, Keyword Set, LTMessageCollectionToPortPrototypeMapping, LifeCycleInfoSet, LifeCycleStateDefinitionGroup, LogAndTraceMessageCollectionSet, MacSecGlobalKayProps, MacSecParticipantSet, McFunction, Mc Group, ModeDeclarationGroup, ModeDeclarationMappingSet, PhysicalDimension, PhysicalDimension MappingSet, *PlatformModuleEndpointConfiguration*, *PortInterface*, PortInterfaceMappingSet, Port InterfaceToDataTypeMapping, PortPrototypeBlueprint, PostBuildVariantCriterion, PostBuildVariant CriterionValueSet, PredefinedVariant, ProcessDesign, ProcessDesignToMachineDesignMapping, Rapid PrototypingScenario, SdgDef, *SecureComProps*, *ServiceInstanceToSwClusterDesignPortPrototype Mapping*, *ServiceInterfaceElementMapping*, ServiceInterfacePedigree, SignalServiceTranslationProps Set, SoftwareClusterDesign, SomeipDataPrototypeTransformationProps, SomeipRemoteUnicastConfig, SomeipSdClientEventGroupTimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServer EventGroupTimingConfig, SomeipSdServerServiceInstanceConfig, SwAddrMethod, SwAxisType, *[Sw](#page-109-1) [ComponentType](#page-109-1)*, SwRecordLayout, SwSystemconst, SwSystemconstantValueSet, [System,](#page-110-0) System Signal, SystemSignalGroup, *[TimingExtension](#page-112-0)*, TlsConnectionGroup, TlvDataIdDefinitionSet, TransformationPropsSet, TransformationPropsToServiceInterfaceElementMapping, Unit, UnitGroup,

Platform

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

intended for example to represent disclaimers and legal

atp.Splitkey=adminData xml.sequenceOffset=10

4

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table B.2: AUTOSAR**

*Note* This meta-class represents the ability to support the formal modeling of application software on the

**Tags:** atp.recommendedPackage=AdaptiveApplicationSwComponentTypes *Base [ARElement](#page-99-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Class* **AdaptiveApplicationSwComponentType**

*Attribute Type Mult. Kind Note*

*Class AdaptivePlatformServiceInstance* (abstract)

an abstract way.

*Aggregated by* ARPackage.element

internalBehavior AdaptiveSwcInternal Behavior

**Tags:**

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

adaptive platform.

**Tags:**

**Table B.3: AdaptiveApplicationSwComponentType**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a service instance in

*Base [ARElement](#page-99-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement* 5

101 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-109-1)*

Point.shortLabel

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

<span id="page-100-0"></span>**Tags:** xml.sequenceOffset=20

0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

<span id="page-100-1"></span>Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalBehavior.shortName, internal

AdaptiveApplicationSwComponentType for the AUTOSAR

*Class* **AUTOSAR**

fileInfo Comment Platform

\* aggr This aggregation allows to protect an event or a field

\* aggr This aggregation allows to protect a method or a field

\* aggr Configuration settings to secure the communication of

0..1 ref Reference to a ServiceInterfaceDeployment that identifies

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

Errors as a possible error raised by the enclosing Client

vh.latestBindingTime=blueprintDerivationTime

Interface.

Instance.

<span id="page-101-1"></span>**Table B.4: AdaptivePlatformServiceInstance**

*Note* A Boolean value denotes a logical condition that is either 'true' or 'false'. It can be one of "0", "1", "true",

<span id="page-101-0"></span>**Table B.5: Boolean**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*,

*Aggregated by* ApplicationInterface.command, *AtpClassifier*.atpFeature, ClientServerInterface.operation, Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, ServiceInterface.method

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

fireAndForget [Boolean](#page-101-1) 0..1 attr This attribute defines whether this method is a fire&forget

5

102 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

possibleApError ApApplicationError \* ref This reference identifies AdaptivePlatformApplication

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

**Tags:**

Point.shortLabel

ServerOperation.

method (true) or not (false).

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

role serviceInterface

ServiceInterface elements.

notifier that is defined inside of the ServiceInterface that is referenced by the ServiceInstance in the role service

getter or a field setter that is defined inside of the Service Interface that is referenced by the ServiceInstance in the

the ServiceInterface that is represented by the Service

4

*Class AdaptivePlatformServiceInstance* (abstract)

End2EndEvent ProtectionProps

End2EndMethod ProtectionProps

ServiceInterface ElementSecureCom

ServiceInterface Deployment

Config

"false" **Tags:**

*Class* **ClientServerOperation**

*Referrable*

xml.xsd.customType=BOOLEAN xml.xsd.pattern=0|1|true|false

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

xml.xsd.type=string

*Aggregated by* ARPackage.element

e2eEvent ProtectionProps

e2eMethod ProtectionProps

secureCom Config

argument (ordered)

serviceInterface Deployment

*Primitive* **Boolean**

*Subclasses ProvidedApServiceInstance*, *RequiredApServiceInstance*

*Attribute Type Mult. Kind Note*

Platform

group of ApApplicationErrors as one model element instead of having to refer to all the represented Ap

4

<span id="page-102-0"></span>**Table B.6: ClientServerOperation**

*Note* A CompositionSwComponentType aggregates [SwComponentPrototype](#page-109-0)s (that in turn are typed by

*Base [ARElement](#page-99-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

*[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-109-1)*

ApApplicationErrorSet \* ref This reference represents the ability to refer to an entire

SwComponentTypes) as well as SwConnectors for primarily connecting [SwComponentPrototype](#page-109-0)s among each others and towards the surface of the CompositionSwComponentType. By this means, a

composition.

Point.shortLabel

by subclasses.

integration.

Point.shortLabel

RPortComSpec.

**Tags:**

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for

5

103 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**Tags:**

ApplicationErrors separately.

\* aggr The instantiated components that are part of this

vh.latestBindingTime=postBuild

many roles in the context of a

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=component.shortName, component.variation

connection among [PortPrototype](#page-107-0)s. They can have

[CompositionSwComponentType](#page-102-0). Details are refined

atp.Splitkey=connector.shortName, connector.variation

The aggregation of SwConnectors is subject to variability with the purpose to support variant data flow. The aggregation is marked as atpSplitable in order to

allow the extension of the ECU extract with AssemblySwConnectors between ApplicationSwComponentTypes and ServiceSwComponentTypes during the ECU

**Stereotypes:** atpSplitable; atpVariation

\* ref Reference to the ConstantSpecificationMapping to be applied for initValues of PPortComSpecs and

**Tags:** atp.Splitkey=constantValueMapping

the used ApplicationDataTypes in

**Tags:** atp.Splitkey=dataTypeMapping

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

ServiceInterfaces. **Stereotypes:** atpSplitable

*Class* **ClientServerOperation**

*Class* **CompositionSwComponentType**

*Aggregated by* ARPackage.element

<span id="page-102-1"></span>[Prototype](#page-109-0)

ConstantSpecification MappingSet

component [SwComponent](#page-109-0)

constantValue Mapping

dataType Mapping

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Attribute Type Mult. Kind Note*

hierarchical structures of software-components can be created. **Tags:** atp.recommendedPackage=SwComponentTypes

possibleApError

Set

Platform

PhysicalDimensionMappingSet that is applicable in

implementation-specific properties necessary to properly

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

4

<span id="page-103-0"></span>**Table B.7: CompositionSwComponentType**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base [ARElement](#page-99-2)*, *ARObject*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*,

*PackageableElement*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

**Table B.8: Executable**

**Table B.9: Float**

104 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Note* An instance of Float is an element from the set of real numbers.

xml.xsd.customType=FLOAT xml.xsd.type=double

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

0..1 ref This reference identifies the

the context of the enclosing

platform implementation.

\* aggr This aggregation contains the collection of

build the enclosing Executable.

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

\* aggr Configuration of the MsgId based trace switch **Tags:** atp.Status=draft

0..1 aggr This represents the root SwCompositionPrototype of the

[CompositionSwComponentType](#page-102-0). The PhysicalDimensionMappings contained in the PhysicalDimensionMappingSet shall be taken into account for the assessment of the compatibility of PhysicalDimensions in the context of creation of a PortInterfaceMapping in the scope of the

[CompositionSwComponentType](#page-102-0).

*Class* **CompositionSwComponentType**

PhysicalDimension MappingSet

*Note* This meta-class represents an executable program.

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=Executables

physical Dimension Mapping

*Class* **Executable**

*Aggregated by* ARPackage.element

Executable

ExecutionState ReportingBehavior

TraceSwitch Configuration

version StrongRevisionLabel String

<span id="page-103-1"></span>**Tags:**

*Primitive* **Float**

RootSwComponent Prototype

Enum

ImplementationProps

implementation Props

minimumTimer Granularity

reporting Behavior

rootSw Component Prototype

traceSwitch Configuration Platform

*Class* «atpMixedString» *FormulaExpression* (abstract)

specified in the specialization.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

*Base ARObject*

*Class Identifiable* (abstract)

atpString Reference

*Package* M2::AUTOSARTemplates::GenericStructure::FormulaLanguage

[OccurrenceExpressionFormula,](#page-54-1) TimingConditionFormula

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* This class represents the syntax of the formula language. The class is modeled as an abstract class in

*Subclasses* CompuGenericMath, *FMFormulaByFeaturesAndAttributes*, *SwSystemconstDependentFormula*, [TDEvent](#page-54-1)

atpReference Referrable \* ref The referable object shall yield a numerical / boolean

order to be specialized into particular use cases. For each use case the referable objects might be

<span id="page-104-1"></span>value.

Referrable \* ref The referable object shall yield a string value.

<span id="page-104-0"></span>**Table B.10: FormulaExpression**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractFunctionalClusterDesign*,

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractImplementationDataTypeElement*, *AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstance Filter*, *AbstractServiceInstance*, *AbstractSignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternal Behavior, ApApplicationEndpoint, *ApmcAbstractDefinition*, *ApmcConfigurationElementDef*, *Apmc ContainerElementValue*, ApmcContainerValue, ApmcEnumerationLiteralDef, ApplicationEndpoint, ApplicationError, AppliedStandard, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, [AutosarOperationArgumentInstance,](#page-55-1) [AutosarVariableInstance,](#page-55-0) *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, [ClientServerOperation,](#page-101-0) Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoKeySlotDesign, CryptoKeySlotUsageDesign, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DdsDomainRange, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DiagnosticSovd MethodPrimitive, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp LogicalAddress, DoIpNetworkConfigurationDesign, DoIpRoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, Ethernet WakeupSleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForget MethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global Supervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBus Part*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, Method Mapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm*

*Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, [RootSwComposition](#page-108-1) 5

5

105 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

Platform

4

VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-105-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

5

106 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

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

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

0..1 aggr This represents a general but brief (one paragraph)

*Attribute Type Mult. Kind Note*

4 [Prototype,](#page-108-1) RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecution Context, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronous TrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSync Accuracy, TimingCondition, *[TimingConstraint](#page-111-2)*, *[TimingDescription](#page-111-0)*, TimingExtensionResource, [Timing](#page-114-1) [ModeInstance,](#page-114-1) TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, UcmStep, VariableAccess,

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

Platform

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

of a given Machine with respect to the launching and

variables that shall be added to the environment defined

4

<span id="page-106-0"></span>**Table B.11: Identifiable**

*[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeployment*

EnterExitTimeout 0..1 aggr This aggregation defines a default timeout in the context

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

implementing.

enclosing machine.

**Stereotypes:** atpSplitable

Deployment.shortName

termination of applications.

**Stereotypes:** atpSplitable

are running on the machine. **Stereotypes:** atpSplitable

on the level of the enclosing Machine.

**Tags:** atp.Splitkey=environmentVariable

\* aggr Configuration of Adaptive Autosar module instances that

\* aggr Target-configuration of secure communication protocol configuration settings to crypto module entities.

**Tags:** atp.Splitkey=secureCommunication

**Tags:** atp.Splitkey=moduleInstantiation.shortName

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SubSystemDesign::MachineManifest

*Base [ARElement](#page-99-2)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*,

machineDesign MachineDesign 0..1 ref Reference to the MachineDesign this Machine is

processor Processor \* aggr This represents the collection of processors owned by the

5

107 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Note* Machine that represents an Adaptive Autosar Software Stack. **Tags:** atp.recommendedPackage=Machines

*Element*, *UploadablePackageElement*

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> AdaptiveModule Instantiation

SecureCommunication

Deployment

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

*Class* **Machine**

default Application Timeout

module Instantiation

secure Communication Deployment

environment Variable

Platform

0..1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

4

**Table B.12: Machine**

*Note* This primitive specifies a numerical value. It can be denoted in different formats such as Decimal, Octal,

<span id="page-107-1"></span>**Table B.13: Numerical**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-104-0)*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-107-0"></span>**Table B.14: PPortPrototype**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*

ModePortAnnotation \* aggr Annotations on this mode port.

5

108 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 aggr Annotations on this delegated port.

**Stereotypes:** isOfType

The value can be expressed in octal, hexadecimal, binary representation. Negative numbers can only be

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

<span id="page-107-2"></span>Hexadecimal, Float. See the xsd pattern for details.

expressed in decimal or float notation.

xml.xsd.customType=NUMERICAL-VALUE

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-109-1)*[.port](#page-109-3) *Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *[PortPrototype](#page-107-0)*, *Referrable*

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-109-1)*[.port](#page-109-3) *Attribute Type Mult. Kind Note*

*Class* **Machine**

*Primitive* **Numerical**

**Tags:**

*Class* **PPortPrototype**

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

Annotation

IoHwAbstractionServer

provided Interface

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation xml.xsd.type=string

TrustedPlatform ExecutableLaunch BehaviorEnum

trustedPlatform Executable LaunchBehavior Platform

qualification of the semantics of a PortPrototype.

\* aggr Collection of annotations of this ports sender/receiver

4

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-104-0)*,

PortInterface 0..1 tref The interface that this port requires.

<span id="page-108-1"></span>**Table B.16: RPortPrototype**

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within a

According to the use case of the System, this may for example be a more or less complete VFB description, the software of a System Extract or the software of a flat ECU Extract with only atomic SWCs. Therefore the RootSwComposition will only occasionally contain all atomic software components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level

software composition will often contain empty compositions which represent subsystems.

**Table B.17: RootSwCompositionPrototype**

109 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port Prototypes, PortInterfaces, VariableDataPrototypes, SwcInternalBehavior etc.), and their ports are

0..1 tref We assume that there is exactly one top-level composition

**Stereotypes:** isOfType

that includes all Component instances of the system.

<span id="page-108-0"></span>**Table B.15: PortPrototype**

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

\* aggr Annotations on this parameter port.

communication.

**Stereotypes:** isOfType

*Class PortPrototype* (abstract)

*Class* **RPortPrototype**

ParameterPort Annotation

SenderReceiver Annotation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-107-0)*, *Referrable*

interconnected using SwConnectorPrototypes.

*Aggregated by AtpClassifier*.atpFeature, [System.](#page-110-0)[rootSoftwareComposition](#page-111-3) *Attribute Type Mult. Kind Note*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-109-1)*[.port](#page-109-3) *Attribute Type Mult. Kind Note*

*Class* **RootSwCompositionPrototype**

given System.

[CompositionSw](#page-102-0) [ComponentType](#page-102-0)

*Package* M2::AUTOSARTemplates::SystemTemplate

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

triggerPort Annotation

required Interface

software Composition Platform

associated with dataElements of the enclosing Sender

*Class* **SenderReceiverInterface**

*Aggregated by* ARPackage.element

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

*Aggregated by* ARPackage.element

invalidation Policy

Set

metaDataItem

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-102-0)[component](#page-102-1)

type [SwComponentType](#page-109-1) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

ParameterSwComponentType

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

<span id="page-109-2"></span>**Tags:** atp.recommendedPackage=PortInterfaces

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-99-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-114-0) \* aggr The data elements of this SenderReceiverInterface.

*DataInterface*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

ReceiverInterface

**Stereotypes:** isOfType

Type can communicate.

PortPrototypes.

**Tags:**

Label

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

<span id="page-109-4"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

<span id="page-109-0"></span>**Table B.18: SenderReceiverInterface**

<span id="page-109-1"></span>**Table B.19: SwComponentPrototype**

*Base [ARElement](#page-99-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Subclasses* [AdaptiveApplicationSwComponentType,](#page-100-0) *AtomicSwComponentType*, [CompositionSwComponentType,](#page-102-0)

<span id="page-109-3"></span>port [PortPrototype](#page-107-0) \* aggr The PortPrototypes through which this SwComponent

5

110 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

Platform

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=-10

Communication and Topology.

Elements can be optional.

be referenced from the System Element.

**Stereotypes:** atpSplitable; atpVariation

\* ref This reference identifies the InterpolationRoutineMapping

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

Element.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=fibexElement.fibexElement, fibex

Sets that are relevant in the context of the enclosing

atp.Splitkey=mapping.shortName, mapping.variation

partial networking request release information vector that

is defined in bytes as an index starting with 0.

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=portGroup.shortName, portGroup.variation

4

**Table B.20: SwComponentType**

*Base [ARElement](#page-99-2)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*,

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

mapping SystemMapping \* aggr Aggregation of all mapping aspects relevant in the

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

5

111 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**Tags:**

**Tags:**

*[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDesignElement*,

**Tags:**

System.

**Tags:**

PositiveInteger 0..1 attr Length of the partial networking request release

System Description.

Point.shortLabel

Point.shortLabel

portGroup PortGroup \* aggr A port group being part of this component.

*Class SwComponentType* (abstract)

SwComponent Documentation

*Package* M2::AUTOSARTemplates::SystemTemplate *Note* The top level element of the System Description.

*UploadablePackageElement Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> InterpolationRoutine MappingSet

<span id="page-110-0"></span>**Tags:** atp.recommendedPackage=Systems

swComponent Documentation

interpolation Routine MappingSet

pncVector Length

*Class* **System**

Platform

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

other words it specifies the condition the timing constraint

4

systemVersion RevisionLabelString 0..1 attr Version number of the System Description.

*Note* The abstract parent class of different timing constraints supported by the Timing extension.

*Subclasses* [AgeConstraint,](#page-84-0) *[EventTriggeringConstraint](#page-63-2)*, [LatencyTimingConstraint,](#page-82-0) [OffsetTimingConstraint,](#page-92-0)

timingCondition TimingCondition 0..1 ref A timing condition the timing constraint depends on. In

<span id="page-111-0"></span>**Table B.22: TimingConstraint**

*Note* The abstract parent class of the model elements that are used to define the scope of a timing constraint.

<span id="page-111-1"></span>**Table B.23: TimingDescription**

*Note* A timing event is the abstract representation of a specific system behavior -- that can be observed at

5

112 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

runtime -- in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on the system, and the level of abstraction

In order to avoid confusion with existing event descriptions in the AUTOSAR templates the timing specific

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[Traceable](#page-114-2)*

*Aggregated by [TimingExtension](#page-112-0)*[.timingGuarantee,](#page-113-1) *[TimingExtension](#page-112-0)*[.timingRequirement](#page-113-2)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable Subclasses [TimingDescriptionEvent](#page-111-1)*, [TimingDescriptionEventChain](#page-112-1)

*Attribute Type Mult. Kind Note* – – – – –

different types of events are defined.

event types use the prefix TD.

[SynchronizationTimingConstraint](#page-85-1)

*Attribute Type Mult. Kind Note*

<span id="page-111-2"></span>**Table B.21: System**

**Tags:**

A concrete timing constraint is used to bound the timing behavior of the model elements in its scope.

holds.

*Class* **System**

[RootSwComposition](#page-108-1)

<span id="page-111-3"></span>[Prototype](#page-108-1)

*Class TimingConstraint* (abstract)

*Class TimingDescription* (abstract)

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

*Class TimingDescriptionEvent* (abstract)

rootSoftware Composition

Platform

4

clockReference TimingClock 0..1 ref Optional reference to a clock that holds the time base for

**Table B.24: TimingDescriptionEvent**

*Note* An event chain describes the causal order for a set of functionally dependent timing events. Each event

<span id="page-112-3"></span>response [TimingDescriptionEvent](#page-111-1) 0..1 ref The response event representing the point in time where

<span id="page-112-2"></span>stimulus [TimingDescriptionEvent](#page-111-1) 0..1 ref The stimulus event representing the point in time where

<span id="page-112-0"></span>**Table B.25: TimingDescriptionEventChain**

*Base [ARElement](#page-99-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Packageable*

5

113 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

an TD event.

chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically decomposed into an arbitrary number of sub-chains, so called *event chain*

[Boolean](#page-101-1) 0..1 attr States whether the scheduled entities in an LET interval

pipelining applies. **Tags:** atp.Status=draft

of sub-chains.

Depending on the specific timing extension the timing descriptions and timing constraints, that can be

the event chain is terminated. **Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

the event chain is activated. **Tags:** xml.sequenceOffset=10

\* ref A composed event chain consists of an arbitrary number

shall use pipelined execution or not i.e. "permitted pipelining property" If TRUE, then the scheduled entities must implement pipelining. If FALSE or undefined, no

**Tags:** atp.Status=draft

<span id="page-112-1"></span>0..1 aggr The occurrence expression for this event.

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-111-0) Subclasses TDEventCom*, [TDEventComplex,](#page-49-2) *[TDEventServiceInstance](#page-40-0)*, *[TDEventVfb](#page-31-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions *Note* The abstract parent class of the different template specific timing extensions.

used to specify the timing behavior, are restricted.

*Subclasses* [ExecutableTiming,](#page-16-1) [MachineTiming,](#page-19-2) [ServiceTiming,](#page-18-1) [SystemTiming,](#page-17-0) [VfbTiming](#page-15-1)

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-111-0)*

*Class TimingDescriptionEvent* (abstract)

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

<span id="page-112-5"></span>[TDEventOccurrence](#page-54-0) [Expression](#page-54-0)

*Class* **TimingDescriptionEventChain**

*segments*.

<span id="page-112-4"></span>segment [TimingDescriptionEvent](#page-112-1) [Chain](#page-112-1)

*Class TimingExtension* (abstract)

*Aggregated by* ARPackage.element

*Element*, *Referrable*

*Aggregated by [TimingExtension](#page-112-0)*[.timingDescription](#page-113-0)

*Attribute Type Mult. Kind Note*

occurrence Expression

isPipelining Permitted

*Attribute Type Mult. Kind Note*

Platform

**Stereotypes:** atpSplitable; atpVariation

Clock.variationPoint.shortLabel

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

\* aggr A list of accuracies - which may be used to specify

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Condition.variationPoint.shortLabel vh.latestBindingTime=postBuild

with the stereotype "atpVariation". **Stereotypes:** atpSplitable; atpVariation

Description.variationPoint.shortLabel vh.latestBindingTime=postBuild

with the stereotype "atpVariation". **Stereotypes:** atpSplitable; atpVariation

Guarantee.variationPoint.shortLabel vh.latestBindingTime=postBuild

with the stereotype "atpVariation". **Stereotypes:** atpSplitable; atpVariation

Requirement.variationPoint.shortLabel vh.latestBindingTime=postBuild

ClockSyncAccuracy.variationPoint.shortLabel

atp.Splitkey=timingCondition.shortName, timing

In order to support different timing description variants within a timing specification, the aggregation is marked

atp.Splitkey=timingDescription.shortName, timing

specification in the role of a timing guarantee. In order to support different timing constraint variants within a timing specification, the aggregation is marked

atp.Splitkey=timingGuarantee.shortName, timing

specification in the role of a timing requirement. In order to support different timing constraint variants within a timing specification, the aggregation is marked

atp.Splitkey=timingRequirement.shortName, timing

atp.Splitkey=timingClock.shortName, timing

synchronizations from one model clock to another model

atp.Splitkey=timingClockSyncAccuracy.shortName, timing

4

**Tags:**

clock.

**Tags:**

**Tags:**

<span id="page-113-0"></span>[TimingDescription](#page-111-0) \* aggr The timing descriptions that belong to a specific timing specification.

**Tags:**

<span id="page-113-1"></span>[TimingConstraint](#page-111-2) \* aggr The timing constraints that belong to a specific timing

**Tags:**

<span id="page-113-2"></span>[TimingConstraint](#page-111-2) \* aggr The timing constraints that belong to a specific timing

**Tags:**

5

114 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

<span id="page-113-5"></span>timingCondition TimingCondition \* aggr The timing condition specifies a specific condition.

atp.Status=draft

atp.Status=draft

*Class TimingExtension* (abstract)

<span id="page-113-4"></span>TimingClockSync Accuracy

timingClock SyncAccuracy

timing Description

timing Guarantee

timing Requirement

*Attribute Type Mult. Kind Note*

<span id="page-113-3"></span>timingClock TimingClock \* aggr A list of abstract model Clocks.

Platform

referred from within a timing condition formula of a timing

**Tags:** atp.Splitkey=timingResource.shortName

0..1 aggr The timing resource contains all instance references

0..1 aggr This refers to a specific mode declaration in the given

upstream requirements / constraints. This supports for

ProjectObjectives <- MainRequirements <- Features <-

example the bottom up tracing

RequirementSpecs <- BSW/AI **Tags:** xml.sequenceOffset=20

**Stereotypes:** atpSplitable

4

<span id="page-114-1"></span>**Table B.26: TimingExtension**

*Note* This class specifies the mode declaration to be checked in a specific instance of a mode declaration

<span id="page-114-2"></span>**Table B.27: TimingModeInstance**

Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

trace [Traceable](#page-114-2) \* ref This association represents the ability to trace to

<span id="page-114-0"></span>**Table B.28: Traceable**

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-104-0)*, *Multilanguage*

5

115 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

gives the otherwise generic VariableDataPrototype a dedicated semantics.

the application software layer. VariableDataPrototype is used in various contexts and the specific context

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

*Aggregated by* [TDEventOccurrenceExpression](#page-54-0)[.mode,](#page-54-5) TimingExtensionResource.timingMode

*Base ARObject*, *[Identifiable](#page-104-0)*, *MultilanguageReferrable*, *Referrable*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Subclasses* StructuredReq, *[TimingConstraint](#page-111-2)*, TraceableTable, TraceableText

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

reference target for all Traceables. *Base ARObject*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

view.

group. This is used in a timing condition formula as an operand of the unary timing function TIMEX\_mode Active to check whether the mode declaration is active at the point in time this expression is evaluated.

context.

*Class TimingExtension* (abstract)

<span id="page-114-3"></span>Resource

timingResource TimingExtension

*Class* **TimingModeInstance**

modeInstance ModeInSwcBsw

*Class Traceable* (abstract)

*Class* **VariableDataPrototype**

*Referrable*, *Referrable*

InstanceRef

Platform

4

Memory, BswModuleDescription.providedData, BswModuleDescription.requiredData, BulkNvData Descriptor.bulkNvBlock, *InternalBehavior*.staticMemory, NvBlockDescriptor.ramBlock, NvDataInterface. nvData, [SenderReceiverInterface](#page-109-2)[.dataElement,](#page-109-4) ServiceInterface.event, SwcInternalBehavior.arTypedPer InstanceMemory, SwcInternalBehavior.explicitInterRunnableVariable, SwcInternalBehavior.implicitInter

*Aggregated by* ApplicationInterface.indication, *AtpClassifier*.atpFeature, BswInternalBehavior.arTypedPerInstance

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table B.29: VariableDataPrototype**

116 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Class* **VariableDataPrototype**

RunnableVariable

*Attribute Type Mult. Kind Note*

Platform

Base.variationPoint.shortLabel

SyncAccuracy.variationPoint.shortLabel

Condition.variationPoint.shortLabel

Description.variationPoint.shortLabel

Guarantee.variationPoint.shortLabel

Requirement.variationPoint.shortLabel

Argument.variationPoint.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

<span id="page-116-0"></span>**C Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[5\]](#page-5-4).

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in the following table consists of the identification of the specific model

For more information about the concept of splitable model elements and how these

TimingClock.platformTimeBase platformTimeBase.globalTimeDomain, platformTime

[TimingExtension](#page-112-0)[.timingClockSyncAccuracy](#page-113-4) timingClockSyncAccuracy.shortName, timingClock

[TimingExtension](#page-112-0)[.timingClock](#page-113-3) timingClock.shortName, timingClock.variation

[TimingExtension](#page-112-0)[.timingCondition](#page-113-5) timingCondition.shortName, timing

[TimingExtension](#page-112-0)[.timingDescription](#page-113-0) timingDescription.shortName, timing

[TimingExtension](#page-112-0)[.timingGuarantee](#page-113-1) timingGuarantee.shortName, timing

[TimingExtension](#page-112-0)[.timingRequirement](#page-113-2) timingRequirement.shortName, timing

TimingExtensionResource.timingMode timingMode.shortName, timingMode.variation

TimingExtensionResource.timingVariable timingVariable.shortName, timingVariable.variation

**Table C.1: Usage of splitable elements**

117 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

[TimingExtension](#page-112-0)[.timingResource](#page-114-3) timingResource.shortName TimingExtensionResource.timingArgument timingArgument.shortName, timing

element itself and the applicable value of the tagged value atp.Splitkey.

*Name of splitable element Splitkey*

Platform

<span id="page-117-0"></span>**D Variation Points in the Scope of this Document**

and the applicable value of the tagged value vh.latestBindingTime.

TimingClock.platformTimeBase postBuild [TimingExtension](#page-112-0)[.timingClock](#page-113-3) postBuild [TimingExtension](#page-112-0)[.timingClockSyncAccuracy](#page-113-4) postBuild [TimingExtension](#page-112-0)[.timingCondition](#page-113-5) postBuild [TimingExtension](#page-112-0)[.timingDescription](#page-113-0) postBuild [TimingExtension](#page-112-0)[.timingGuarantee](#page-113-1) postBuild [TimingExtension](#page-112-0)[.timingRequirement](#page-113-2) postBuild TimingExtensionResource.timingArgument postBuild TimingExtensionResource.timingMode postBuild TimingExtensionResource.timingVariable postBuild

that contain variation points shall be treated please refer to [\[5\]](#page-5-4).

in the scope of this document.

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the following table consists of the identification of the model element itself

For more information about the concept of variation points and how model elements

**Table D.1: Usage of variation points**

118 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

*Variation Point Latest Binding Time*

Platform

<span id="page-118-1"></span>**E.1 Change History of this document according to AUTOSAR Re-**

[TPS\_TIMEX\_00003] [EventTriggeringConstraint](#page-63-2) specifies occurrence behavior respectively

[TPS\_TIMEX\_00006] [SynchronizationTimingConstraint](#page-85-1) specifies synchronicity constraints

[TPS\_TIMEX\_00012] [ConcretePatternEventTriggering](#page-71-1) specifies concrete pattern of occur-

[TPS\_TIMEX\_00013] [BurstPatternEventTriggering](#page-75-0) specifies burst of occurrences of events [TPS\_TIMEX\_00014] [ArbitraryEventTriggering](#page-79-0) specifies arbitrary occurrences of an event [TPS\_TIMEX\_00015] [OffsetTimingConstraint](#page-92-0) specifies offset between occurrences of events

[TPS\_TIMEX\_00017] [TDEventVariableDataPrototype](#page-33-0) specifies events observable at

5

119 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

[TPS\_TIMEX\_00018] [TDEventOperation](#page-35-0) specifies events observable at client/server ports. [TPS\_TIMEX\_00019] [TDEventModeDeclaration](#page-37-0) specifies events observable at mode ports.

[TPS\_TIMEX\_00039] [TDEventTrigger](#page-38-0) specifies events observable at trigger ports

[TPS\_TIMEX\_00010] [PeriodicEventTriggering](#page-64-0) specifies periodic occurrences of events [TPS\_TIMEX\_00011] [SporadicEventTriggering](#page-69-1) specifies sporadic occurrences of events

<span id="page-118-0"></span>**E Change History**

**lease R20-11**

**Number Heading**

<span id="page-118-2"></span>**E.1.1 Added Specification Items in R20-11**

model

[TPS\_TIMEX\_00009] Optional use of timing extensions

[TPS\_TIMEX\_00016] Purpose of [TDEventVfb](#page-31-1)

[TPS\_TIMEX\_00027] Purpose of [TDEventComplex](#page-49-2)

[TPS\_TIMEX\_00037] [TimingConstraint](#page-111-2) is a [Traceable](#page-114-2)

[TPS\_TIMEX\_00043] Purpose of [TDEventVfbReference](#page-32-0) [\[TPS\\_TIMEX\\_00058\]](#page-39-1) Purpose of [TDEventServiceInstance](#page-40-0)

[\[TPS\\_TIMEX\\_00059\]](#page-41-1) Purpose of [TDEventServiceInstanceEvent](#page-41-0) [\[TPS\\_TIMEX\\_00060\]](#page-42-2) Purpose of [TDEventServiceInstanceField](#page-43-0) [\[TPS\\_TIMEX\\_00061\]](#page-44-0) Purpose of [TDEventServiceInstanceMethod](#page-45-0) [\[TPS\\_TIMEX\\_00062\]](#page-46-0) Purpose of [TDEventServiceInstanceDiscovery](#page-47-0)

[TPS\_TIMEX\_00032] Purpose of [VfbTiming](#page-15-1) [TPS\_TIMEX\_00034] Purpose of [SystemTiming](#page-17-0)

[TPS\_TIMEX\_00040] Blueprinting [VfbTiming](#page-15-1)

[TPS\_TIMEX\_00042] Purpose of [TDEventVfbPort](#page-31-2)

[TPS\_TIMEX\_00001] Purpose of [TimingDescriptionEvent](#page-111-1)

[TPS\_TIMEX\_00005] [AgeConstraint](#page-84-0) to specify age constraints

rences of events

sender/receiver ports

[TPS\_TIMEX\_00002] Purpose of [TimingDescriptionEventChain](#page-112-1)

[TPS\_TIMEX\_00004] [LatencyTimingConstraint](#page-82-0) specifies latency constraints

Platform

4

**Table E.1: Added Specification Items in R20-11**

**Number Heading**

none

none

[\[TPS\\_TIMEX\\_00063\]](#page-19-4) Purpose of [MachineTiming](#page-19-2) [\[TPS\\_TIMEX\\_00064\]](#page-15-2) Purpose of [ExecutableTiming](#page-16-1) [\[TPS\\_TIMEX\\_00065\]](#page-18-3) Purpose of [ServiceTiming](#page-18-1)

<span id="page-119-0"></span>**E.1.2 Changed Specification Items in R20-11**

<span id="page-119-1"></span>**E.1.3 Deleted Specification Items in R20-11**

<span id="page-119-2"></span>**E.1.4 Added Constraints in R20-11**

[constr\_4500] Restricted usage of functions

[constr\_4502] Use references only as function operands

[constr\_4504] Restricted usage of [AgeConstraint](#page-84-0)

[constr\_4509] Only [VfbTiming](#page-15-1) shall be a Blueprint

[constr\_4516] Specifying event chain segments

ment [constr\_4519] Specifying [patternLength](#page-72-1)

[constr\_4517] Referencing no further event chain segments

[constr\_4501] Application rule for the occurrence expression in [TDEventComplex](#page-49-2)

[constr\_4505] Specifying minimum and maximum number of occurrences [constr\_4506] Specifying minimum inter-arrival time and pattern length [constr\_4507] Specifying pattern length, pattern jitter and patter period

[constr\_4520] Specifying attribute [synchronizationConstraintType](#page-86-0)

[constr\_4503] Restricted usage of [AutosarOperationArgumentInstance](#page-55-1) for Content Filter

[constr\_4508] [TDEventVfb](#page-31-1) shall reference PortPrototypeBlueprint only in Blueprints

[constr\_4513] [SynchronizationTimingConstraint](#page-85-1) shall reference at least two events

[constr\_4515] Specifying stimulus and response in [TimingDescriptionEventChain](#page-112-1)

[constr\_4514] [SynchronizationTimingConstraint](#page-85-1) shall reference at least two event chains

[constr\_4518] Specifying [stimulus](#page-112-2) event and [response](#page-112-3) event of first and last event chain seg-

5

120 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**Number Heading**

Platform

4

[constr\_4522] [SynchronizationTimingConstraint](#page-85-1) shall either reference events or event

**Table E.2: Added Constraints in R20-11**

<span id="page-120-2"></span>**E.2 Change History of this document according to AUTOSAR Re-**

[EventTriggeringConstraint](#page-63-2) specifies occurrence behavior

[SynchronizationTimingConstraint](#page-85-1) specifies synchronicity

[ConcretePatternEventTriggering](#page-71-1) specifies concrete pattern of

[constr\_4521] Specifying attribute [synchronizationConstraintType](#page-86-0)

[constr\_4543] Maximum value of the parameter [minimumInterArrivalTime](#page-64-3)

[constr\_4551] Use only Numericals in [TDEventOccurrenceExpression](#page-54-0)

[constr\_4544] Specifying [patternLength](#page-72-1), [patternJitter](#page-71-3) and [patternPeriod](#page-72-0)

[constr\_4552] Restricted usage of [AutosarVariableInstance](#page-55-0) for Content Filter

**Number Heading**

none

none

chains

<span id="page-120-0"></span>**E.1.5 Changed Constraints in R20-11**

<span id="page-120-1"></span>**E.1.6 Deleted Constraints in R20-11**

<span id="page-120-3"></span>**E.2.1 Added Specification Items in R21-11**

[\[TPS\\_TIMEX\\_00069\]](#page-29-3) Purpose of [TimingDescriptionEvent](#page-111-1)

respectively model

[\[TPS\\_TIMEX\\_00073\]](#page-83-2) [AgeConstraint](#page-84-0) to specify age constraints

occurrences of events

constraints [\[TPS\\_TIMEX\\_00075\]](#page-95-3) Optional use of timing extensions

[\[TPS\\_TIMEX\\_00070\]](#page-21-3) Purpose of [TimingDescriptionEventChain](#page-112-1)

[\[TPS\\_TIMEX\\_00072\]](#page-80-3) [LatencyTimingConstraint](#page-82-0) specifies latency constraints

[\[TPS\\_TIMEX\\_00076\]](#page-63-4) [PeriodicEventTriggering](#page-64-0) specifies periodic occurrences of events [\[TPS\\_TIMEX\\_00077\]](#page-69-6) [SporadicEventTriggering](#page-69-1) specifies sporadic occurrences of events

5

121 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**lease R21-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00071\]](#page-63-3)

[\[TPS\\_TIMEX\\_00074\]](#page-85-2)

[\[TPS\\_TIMEX\\_00078\]](#page-71-4)

Platform

4

[\[TPS\\_TIMEX\\_00079\]](#page-74-2) [BurstPatternEventTriggering](#page-75-0) specifies burst of occurrences of events [\[TPS\\_TIMEX\\_00080\]](#page-78-2) [ArbitraryEventTriggering](#page-79-0) specifies arbitrary occurrences of an event

[\[TPS\\_TIMEX\\_00084\]](#page-34-2) [TDEventOperation](#page-35-0) specifies events observable at client/server ports. [\[TPS\\_TIMEX\\_00085\]](#page-36-0) [TDEventModeDeclaration](#page-37-0) specifies events observable at mode ports.

**Table E.3: Added Specification Items in R21-11**

[\[TPS\\_TIMEX\\_00090\]](#page-37-3) [TDEventTrigger](#page-38-0) specifies events observable at trigger ports

[OffsetTimingConstraint](#page-92-0) specifies offset between occurrences of

[TDEventVariableDataPrototype](#page-33-0) specifies events observable at

**Number Heading**

events

[\[TPS\\_TIMEX\\_00086\]](#page-48-1) Purpose of [TDEventComplex](#page-49-2)

[\[TPS\\_TIMEX\\_00089\]](#page-93-1) [TimingConstraint](#page-111-2) is a [Traceable](#page-114-2)

[\[TPS\\_TIMEX\\_00093\]](#page-32-2) Purpose of [TDEventVfbReference](#page-32-0)

[\[TPS\\_TIMEX\\_00087\]](#page-15-3) Purpose of [VfbTiming](#page-15-1) [\[TPS\\_TIMEX\\_00088\]](#page-17-1) Purpose of [SystemTiming](#page-17-0)

[TPS\_TIMEX\_00091] Blueprinting [VfbTiming](#page-15-1)

[\[TPS\\_TIMEX\\_00092\]](#page-31-4) Purpose of [TDEventVfbPort](#page-31-2)

<span id="page-121-0"></span>**E.2.2 Changed Specification Items in R21-11**

<span id="page-121-1"></span>**E.2.3 Deleted Specification Items in R21-11**

[TPS\_TIMEX\_00001] Purpose of [TimingDescriptionEvent](#page-111-1)

respectively model

[TPS\_TIMEX\_00005] [AgeConstraint](#page-84-0) to specify age constraints

constraints [TPS\_TIMEX\_00009] Optional use of timing extensions

[TPS\_TIMEX\_00002] Purpose of [TimingDescriptionEventChain](#page-112-1)

[TPS\_TIMEX\_00003] [EventTriggeringConstraint](#page-63-2) specifies occurrence behavior

[TPS\_TIMEX\_00006] [SynchronizationTimingConstraint](#page-85-1) specifies synchronicity

[TPS\_TIMEX\_00010] [PeriodicEventTriggering](#page-64-0) specifies periodic occurrences of events 5

122 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

[TPS\_TIMEX\_00004] [LatencyTimingConstraint](#page-82-0) specifies latency constraints

**Number Heading**

sender/receiver ports

[\[TPS\\_TIMEX\\_00082\]](#page-31-3) Purpose of [TDEventVfb](#page-31-1)

[\[TPS\\_TIMEX\\_00081\]](#page-91-2)

[\[TPS\\_TIMEX\\_00083\]](#page-32-1)

none

Platform

4

[TPS\_TIMEX\_00013] [BurstPatternEventTriggering](#page-75-0) specifies burst of occurrences of events [TPS\_TIMEX\_00014] [ArbitraryEventTriggering](#page-79-0) specifies arbitrary occurrences of an event

[TPS\_TIMEX\_00011] [SporadicEventTriggering](#page-69-1) specifies sporadic occurrences of events [TPS\_TIMEX\_00012] [ConcretePatternEventTriggering](#page-71-1) specifies concrete pattern of

[TPS\_TIMEX\_00015] [OffsetTimingConstraint](#page-92-0) specifies offset between occurrences of

[TPS\_TIMEX\_00017] [TDEventVariableDataPrototype](#page-33-0) specifies events observable at

[TPS\_TIMEX\_00039] [TDEventTrigger](#page-38-0) specifies events observable at trigger ports

[\[constr\\_4570\]](#page-52-0) Application rule for the occurrence expression in [TDEventComplex](#page-49-2)

[\[constr\\_4574\]](#page-76-0) Specifying minimum and maximum number of occurrences [\[constr\\_4575\]](#page-76-1) Specifying minimum inter-arrival time and pattern length [\[constr\\_4576\]](#page-77-1) Specifying pattern length, pattern jitter and patter period

[\[constr\\_4572\]](#page-58-1) Restricted usage of [AutosarOperationArgumentInstance](#page-55-1) for Content Filter

[constr\_4577] [TDEventVfb](#page-31-1) shall reference PortPrototypeBlueprint only in Blueprints

[\[constr\\_4579\]](#page-90-0) [SynchronizationTimingConstraint](#page-85-1) shall reference at least two events

[\[constr\\_4580\]](#page-88-2) [SynchronizationTimingConstraint](#page-85-1) shall reference at least two event chains 5

123 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

[TPS\_TIMEX\_00018] [TDEventOperation](#page-35-0) specifies events observable at client/server ports. [TPS\_TIMEX\_00019] [TDEventModeDeclaration](#page-37-0) specifies events observable at mode ports.

**Table E.4: Deleted Specification Items in R21-11**

occurrences of events

sender/receiver ports

events

[TPS\_TIMEX\_00027] Purpose of [TDEventComplex](#page-49-2)

[TPS\_TIMEX\_00037] [TimingConstraint](#page-111-2) is a [Traceable](#page-114-2)

[TPS\_TIMEX\_00043] Purpose of [TDEventVfbReference](#page-32-0)

[TPS\_TIMEX\_00032] Purpose of [VfbTiming](#page-15-1) [TPS\_TIMEX\_00034] Purpose of [SystemTiming](#page-17-0)

[TPS\_TIMEX\_00040] Blueprinting [VfbTiming](#page-15-1)

<span id="page-122-0"></span>**E.2.4 Added Constraints in R21-11**

[\[constr\\_4569\]](#page-51-0) Restricted usage of functions

[\[constr\\_4571\]](#page-52-1) Use references only as function operands

[\[constr\\_4573\]](#page-84-4) Restricted usage of [AgeConstraint](#page-84-0)

[constr\_4578] Only [VfbTiming](#page-15-1) shall be a Blueprint

**Number Heading**

[TPS\_TIMEX\_00042] Purpose of [TDEventVfbPort](#page-31-2)

[TPS\_TIMEX\_00016] Purpose of [TDEventVfb](#page-31-1)

**Number Heading**

Platform

4

Specifying [stimulus](#page-112-2) event and [response](#page-112-3) event of first and last event chain

[SynchronizationTimingConstraint](#page-85-1) shall either reference events or event

[\[constr\\_4581\]](#page-21-2) Specifying stimulus and response in [TimingDescriptionEventChain](#page-112-1)

**Number Heading**

[\[constr\\_4584\]](#page-23-2)

[\[constr\\_4588\]](#page-87-2)

none

[\[constr\\_4582\]](#page-22-3) Specifying event chain segments

segment [\[constr\\_4585\]](#page-72-2) Specifying [patternLength](#page-72-1)

chains

<span id="page-123-0"></span>**E.2.5 Changed Constraints in R21-11**

<span id="page-123-1"></span>**E.2.6 Deleted Constraints in R21-11**

[constr\_4500] Restricted usage of functions

[constr\_4502] Use references only as function operands

[constr\_4504] Restricted usage of [AgeConstraint](#page-84-0)

[constr\_4509] Only [VfbTiming](#page-15-1) shall be a Blueprint

**Number Heading**

[\[constr\\_4583\]](#page-22-4) Referencing no further event chain segments

[\[constr\\_4586\]](#page-90-1) Specifying attribute [synchronizationConstraintType](#page-86-0) [\[constr\\_4587\]](#page-88-3) Specifying attribute [synchronizationConstraintType](#page-86-0)

[\[constr\\_4589\]](#page-65-0) Maximum value of the parameter [minimumInterArrivalTime](#page-64-3)

[\[constr\\_4591\]](#page-52-2) Use only Numericals in [TDEventOccurrenceExpression](#page-54-0)

[\[constr\\_4590\]](#page-73-1) Specifying [patternLength](#page-72-1), [patternJitter](#page-71-3) and [patternPeriod](#page-72-0)

[\[constr\\_4592\]](#page-58-2) Restricted usage of [AutosarVariableInstance](#page-55-0) for Content Filter

[constr\_4501] Application rule for the occurrence expression in [TDEventComplex](#page-49-2)

[constr\_4505] Specifying minimum and maximum number of occurrences [constr\_4506] Specifying minimum inter-arrival time and pattern length [constr\_4507] Specifying pattern length, pattern jitter and patter period

[constr\_4503] Restricted usage of [AutosarOperationArgumentInstance](#page-55-1) for Content Filter

[constr\_4508] [TDEventVfb](#page-31-1) shall reference PortPrototypeBlueprint only in Blueprints

[constr\_4513] [SynchronizationTimingConstraint](#page-85-1) shall reference at least two events

[constr\_4515] Specifying stimulus and response in [TimingDescriptionEventChain](#page-112-1)

[constr\_4514] [SynchronizationTimingConstraint](#page-85-1) shall reference at least two event chains

5

124 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**Table E.5: Added Constraints in R21-11**

Platform

4

[constr\_4518] Specifying [stimulus](#page-112-2) event and [response](#page-112-3) event of first and last event chain

[constr\_4522] [SynchronizationTimingConstraint](#page-85-1) shall either reference events or event

**Table E.6: Deleted Constraints in R21-11**

<span id="page-124-0"></span>**E.3 Change History of this document according to AUTOSAR Re-**

**Table E.7: Added Specification Items in R22-11**

125 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

Standardized [category](#page-105-0)s of [TimingDescriptionEvent](#page-111-1) in Adaptive

Standardized [category](#page-105-0)s of [TimingDescriptionEventChain](#page-112-1) in

**Number Heading**

[constr\_4516] Specifying event chain segments

segment [constr\_4519] Specifying [patternLength](#page-72-1)

chains

**lease R22-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00094\]](#page-30-4)

[\[TPS\\_TIMEX\\_00095\]](#page-22-5)

none

none

<span id="page-124-1"></span>**E.3.1 Added Specification Items in R22-11**

Platform

<span id="page-124-2"></span>**E.3.2 Changed Specification Items in R22-11**

<span id="page-124-3"></span>**E.3.3 Deleted Specification Items in R22-11**

Adaptive Platform

[constr\_4517] Referencing no further event chain segments

[constr\_4520] Specifying attribute [synchronizationConstraintType](#page-86-0) [constr\_4521] Specifying attribute [synchronizationConstraintType](#page-86-0)

[constr\_4543] Maximum value of the parameter [minimumInterArrivalTime](#page-64-3)

[constr\_4551] Use only Numericals in [TDEventOccurrenceExpression](#page-54-0)

[constr\_4544] Specifying [patternLength](#page-72-1), [patternJitter](#page-71-3) and [patternPeriod](#page-72-0)

[constr\_4552] Restricted usage of [AutosarVariableInstance](#page-55-0) for Content Filter

Platform

<span id="page-125-0"></span>**E.3.4 Added Constraints in R22-11**

<span id="page-125-1"></span>**E.3.5 Changed Constraints in R22-11**

<span id="page-125-2"></span>**E.3.6 Deleted Constraints in R22-11**

<span id="page-125-4"></span>**E.4.1 Added Specification Items in R23-11**

<span id="page-125-5"></span>**E.4.2 Changed Specification Items in R23-11**

<span id="page-125-6"></span>**E.4.3 Deleted Specification Items in R23-11**

[TPS\_TIMEX\_00091] Blueprinting [VfbTiming](#page-15-1)

<span id="page-125-7"></span>**E.4.4 Added Constraints in R23-11**

[\[constr\\_6902\]](#page-15-4) Existence of [ExecutableTiming](#page-16-1).[executable](#page-16-2) [\[constr\\_6903\]](#page-18-4) Existence of [ServiceTiming](#page-18-1).[serviceInstance](#page-18-2)

**lease R23-11**

**Number Heading**

**Number Heading**

<span id="page-125-3"></span>**E.4 Change History of this document according to AUTOSAR Re-**

**Table E.8: Deleted Specification Items in R23-11**

5

126 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

none

none

none

none

none

Platform

4

**Table E.9: Added Constraints in R23-11**

[constr\_4577] [TDEventVfb](#page-31-1) shall reference PortPrototypeBlueprint only in Blueprints

**Table E.10: Deleted Constraints in R23-11**

<span id="page-126-2"></span>**E.5 Change History of this document according to AUTOSAR Re-**

127 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

**Number Heading**

**Number Heading**

**lease R24-11**

none

none

none

none

none

[\[constr\\_6904\]](#page-19-5) Existence of [MachineTiming](#page-19-2).[machine](#page-19-3)

<span id="page-126-0"></span>**E.4.5 Changed Constraints in R23-11**

<span id="page-126-1"></span>**E.4.6 Deleted Constraints in R23-11**

[constr\_4578] Only [VfbTiming](#page-15-1) shall be a Blueprint

<span id="page-126-3"></span>**E.5.1 Added Specification Items in R24-11**

<span id="page-126-4"></span>**E.5.2 Changed Specification Items in R24-11**

<span id="page-126-5"></span>**E.5.3 Deleted Specification Items in R24-11**

<span id="page-126-6"></span>**E.5.4 Added Constraints in R24-11**

Platform

<span id="page-127-0"></span>**E.5.5 Changed Constraints in R24-11**

<span id="page-127-1"></span>**E.5.6 Deleted Constraints in R24-11**

128 of 128 Document ID 968: AUTOSAR\_AP\_TPS\_TimingExtensions

none

none

Platform