**Document Title** Specification of Timing Extension

**Document Change History**

1 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 968

for Adaptive Platform

• Added SL-LET feature

to DRAFT

Initial release

• Corrected specification item numbers and constraint identifier numbers to

indicated correct status by setting it

make the number unique and

• Corrected spelling errors

Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Platform

[1 Introduction](#page-6-0) 7

[2 Fundamentals](#page-13-0) 14

[3 Modeling](#page-15-0) 16

[3.1 TimingExtensions](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.1.1 VfbTiming](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.1.2 ExecutableTiming](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [3.1.3 SystemTiming](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [3.1.4 ServiceTiming](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [3.1.5 MachineTiming](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [3.2 Formal specification of timing behavior](#page-21-1) . . . . . . . . . . . . . . . . . . 22 [3.3 Specifying Time Sets](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.4 Timing Conditions](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.5 TimingDescription](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.5.1 TimingDescriptionEventChain](#page-23-0) . . . . . . . . . . . . . . . . . 24 [3.5.1.1 Segments](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.5.1.2 Approach](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25

> [3.5.1.2.1 Decomposition](#page-25-0) . . . . . . . . . . . . . . . . . . 26 [3.5.1.2.2 Composition](#page-25-1) . . . . . . . . . . . . . . . . . . . 26

> [3.5.1.3.1 Sequence](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28 [3.5.1.3.2 Fork](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29 [3.5.1.3.3 Join](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . 29 [3.5.1.3.4 Alternative](#page-28-2) . . . . . . . . . . . . . . . . . . . . 29 [3.5.1.3.5 Cycle](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31

> [3.5.2.5.1 Specifying an Occurrence Expression](#page-49-0) . . . . . 50

[3.5.2.6.1 Interpreting an Occurrence Expression](#page-55-1) . . . . 56

[3.5.2.6 Occurrence Expression Language Syntax](#page-55-0) . . . . . . 56

[3.5.2.7 Time Base Referencing for Timing Description Events](#page-58-0) 59

[3.6 TimingConstraint](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60

3 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[3.5.1.3 Patterns](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27

[3.5.2 TimingDescriptionEvent](#page-30-1) . . . . . . . . . . . . . . . . . . . . . 31 [3.5.2.1 TDEventVfb](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [3.5.2.2 TDEventServiceInstance](#page-38-0) . . . . . . . . . . . . . . . . 39 [3.5.2.3 TDEventComplex](#page-47-0) . . . . . . . . . . . . . . . . . . . . 48 [3.5.2.4 TDEventSLLET](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [3.5.2.5 Occurrence Expression Language for Timing Events](#page-48-1) 49

[1.1 Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Terms and Abbreviations](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Glossary of terms](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.4 Template implications](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.5 Scope](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.6 Document Conventions](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.7 Requirements Traceability](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

Platform

[3.6.1 EventTriggeringConstraint](#page-60-0) . . . . . . . . . . . . . . . . . . . . 61 [3.6.1.1 PeriodicEventTriggering](#page-61-0) . . . . . . . . . . . . . . . . 62

[A Mentioned Class Tables](#page-92-0) 93

[B Splitable Elements in the Scope of this Document](#page-110-0) 111

[C Variation Points in the Scope of this Document](#page-111-0) 112

[D Change History](#page-112-0) 113

[R20-11](#page-112-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [D.1.1 Added Traceables in R20-11](#page-112-2) . . . . . . . . . . . . . . . . . . 113 [D.1.2 Changed Traceables in R20-11](#page-113-0) . . . . . . . . . . . . . . . . . 114 [D.1.3 Deleted Traceables in R20-11](#page-113-1) . . . . . . . . . . . . . . . . . 114 [D.1.4 Added Constraints in R20-11](#page-113-2) . . . . . . . . . . . . . . . . . . 114 [D.1.5 Changed Constraints in R20-11](#page-114-0) . . . . . . . . . . . . . . . . 115 [D.1.6 Deleted Constraints in R20-11](#page-114-1) . . . . . . . . . . . . . . . . . 115

[R21-11](#page-114-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [D.2.1 Added Traceables in R21-11](#page-114-3) . . . . . . . . . . . . . . . . . . 115 [D.2.2 Changed Traceables in R21-11](#page-115-0) . . . . . . . . . . . . . . . . . 116 [D.2.3 Deleted Traceables in R21-11](#page-115-1) . . . . . . . . . . . . . . . . . 116 [D.2.4 Added Constraints in R21-11](#page-116-0) . . . . . . . . . . . . . . . . . . 117 [D.2.5 Changed Constraints in R21-11](#page-117-0) . . . . . . . . . . . . . . . . 118 [D.2.6 Deleted Constraints in R21-11](#page-117-1) . . . . . . . . . . . . . . . . . 118

[R22-11](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [D.3.1 Added Traceables in R22-11](#page-118-1) . . . . . . . . . . . . . . . . . . 119 [D.3.2 Changed Traceables in R22-11](#page-118-2) . . . . . . . . . . . . . . . . . 119 [D.3.3 Deleted Traceables in R22-11](#page-118-3) . . . . . . . . . . . . . . . . . 119

[D.1 Change History of this document according to AUTOSAR Release](#page-112-1)

[D.2 Change History of this document according to AUTOSAR Release](#page-114-2)

[D.3 Change History of this document according to AUTOSAR Release](#page-118-0)

4 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[3.6.1.2 SporadicEventTriggering](#page-66-0) . . . . . . . . . . . . . . . . 67 [3.6.1.3 ConcretePatternEventTriggering](#page-67-0) . . . . . . . . . . . 68 [3.6.1.4 BurstPatternEventTriggering](#page-70-0) . . . . . . . . . . . . . . 71 [3.6.1.5 ArbitraryEventTriggering](#page-74-0) . . . . . . . . . . . . . . . . 75 [3.6.2 LatencyTimingConstraint](#page-76-0) . . . . . . . . . . . . . . . . . . . . 77 [3.6.3 AgeConstraint](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [3.6.4 SynchronizationTimingConstraint](#page-81-0) . . . . . . . . . . . . . . . 82 [3.6.4.1 SynchronizationTimingConstraint on Event Chains](#page-83-0) . 84 [3.6.4.2 SynchronizationTimingConstraint on Events](#page-85-0) . . . . . 86 [3.6.5 OffsetTimingConstraint](#page-87-0) . . . . . . . . . . . . . . . . . . . . . 88 [3.6.6 Traceability of Constraints](#page-88-0) . . . . . . . . . . . . . . . . . . . . 89 [3.7 Logical Execution Time](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [3.8 System Level Logical Execution Time](#page-90-0) . . . . . . . . . . . . . . . . . . . 91 [3.9 Blueprinting](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [3.10 Methodology](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92

[3.6.1.1.1 Examples](#page-63-0) . . . . . . . . . . . . . . . . . . . . . 64

Platform

[D.3.4 Added Constraints in R22-11](#page-119-0) . . . . . . . . . . . . . . . . . . 120 [D.3.5 Changed Constraints in R22-11](#page-119-1) . . . . . . . . . . . . . . . . 120 [D.3.6 Deleted Constraints in R22-11](#page-119-2) . . . . . . . . . . . . . . . . . 120

5 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Platform

**References**

<span id="page-5-0"></span>[1] Meta Model

<span id="page-5-1"></span>[2] Glossary

AUTOSAR\_MMOD\_MetaModel

AUTOSAR\_TR\_Glossary

<span id="page-5-3"></span>[4] Standardization Template

<span id="page-5-5"></span>[6] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-5-6"></span>[7] Generic Structure Template

<span id="page-5-7"></span>[8] Specification of Timing Extensions AUTOSAR\_TPS\_TimingExtensions

<span id="page-5-8"></span>[9] Methodology for Adaptive Platform

AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-5-2"></span>[3] Methodology for Classic Platform AUTOSAR\_TR\_Methodology

<span id="page-5-4"></span>[5] Requirements on Timing Extensions AUTOSAR\_RS\_TimingExtensions

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

6 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Platform

This AUTOSAR document contains the specification of the AUTOSAR Timing Extensions and describes the elements of the AUTOSAR meta-model [\[1\]](#page-5-0) used for creating timing models for the respective AUTOSAR Platform. It is a supplement to the formal definition of the Timing Extensions by means of the AUTOSAR meta-model. In other words, this document in addition to the formal definition provides introductory description and rationale for the part of the AUTOSAR meta-model relevant for the creation of

The main list of terms and abbreviations are defined in [\[2\]](#page-5-1). The following table contains the list of terms and abbreviations used in the scope of this document which are not already defined in [\[2\]](#page-5-1) along with the spelled-out meaning of each of the abbreviations.

**Table 1.1: Abbreviations used in the scope of this Document**

Jitter For a periodically occurring timing event, the jitter is defined as

Latency The latency of a timing event chain describes the time duration

Minimum interarrival time Describes the minimum time interval between two consecutive

Period Describes the expected time interval between two consecutive

5

7 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Maximum interarrival time Describes the maximum time interval between two

Response End point of an event chain.

the maximum variation of its period with respect to a

between the occurrence of the stimulus and the occurrence of

consecutive event occurrences. In the more general case, this attribute is an array of the maximum latency between two,

event occurrences. In the more general case, this attribute is an array of the minimum latency between two, three, four, ...

event occurrences, neglecting variation (jitter).

predefined standard period.

the corresponding response.

three, four, ... event occurrences.

event occurrences.

<span id="page-6-0"></span>**1 Introduction**

<span id="page-6-1"></span>**1.1 Overview**

timing models.

<span id="page-6-2"></span>**1.2 Terms and Abbreviations**

<span id="page-6-3"></span>**1.3 Glossary of terms**

Abbreviation Meaning

Term Meaning

TD Timing Description

Platform

events. Synchronization of timing events means that they shall occur simultaneously within a certain tolerance interval.

of the system. This includes consideration of timing relevant system behavior like task preemptions, interrupt handling,

alternatives. On the one hand, it may define a restriction for the timing behavior of the system (e.g. minimum (maximum) latency bound for a certain event sequence). In this case, a timing constraint is a requirement which the system shall fulfill. On the other hand, a timing constraint may define a guarantee for the timing behavior of the system. In this case, the system developer guarantees that the system has a certain behavior with respect to timing (e.g. a timing event is guaranteed to occur periodically with a certain maximum variation).

component consists of events and event chains. The former one describes events that can be observed and the latter one

system behavior – that can be observed at runtime – in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on the system, and the level of abstraction different

functionally dependent timing events. Each event chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically

decomposed into an arbitrary number of sub-chains, so called

behavior – represented by the timing event – can be observed.

computation activities of the system, whose timing behavior shall be examined. Timing paths can be expressed by event

aspect within the system. Thus, a property does not represent a constraint for the system, but a somehow gathered (e.g. measured, estimated or determined) or defined attribute of the

be fulfilled to ensure proper operation of the system. Timing requirements can be expressed by using timing constraints.

[analysis](#page-7-1) with the expected behavior defined by See

4

Synchronization Synchronization focuses on the occurrence of different timing

<span id="page-7-1"></span>Timing analysis Timing analysis is a method of determining the timing behavior

<span id="page-7-0"></span>Timing constraint A timing constraint may have two different interpretation

Timing description The timing description of a system, subsystem or software

Timing event A timing event is the abstract representation of a specific

Timing event chain A timing event chain describes the causal order for a set of

Timing event occurrence A timing event is said to "occur", when a specific system

Timing information Superordinate concept for timing properties and timing

Timing path A timing path defines a sequence of communication or

Timing guarantee See [Timing constraint](#page-7-0).

resource blocking, etc.

describe their causal relationship.

types of events are defined.

"event chain segments".

constraints.

chains.

system.

[Timing constraint](#page-7-0)s.

Timing property A timing property defines the state or value of a timing relevant

Timing requirement A timing requirement defines a restriction on timing that shall

**Table 1.2: Terms used in the scope of this Document**

8 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Timing validation Timing validation compares the result of See [Timing](#page-7-1)

Term Meaning

Stimulus Start point of an event chain.

Platform

All AUTOSAR templates use a common meta-model which is defined by using the Unified Modeling Language (UML). For the integration of timing information into the AUTOSAR meta-model we have to decide between two viable alternatives: on the one hand the extension of existing templates, and on the other hand the definition of a

Several discussions lead to the decision to explicitly NOT defining a separate timing template. The most valuable advantage of such an approach is addressed by the idea behind the current template composition. They are highly adapted to the AUTOSAR methodology (see [\[3\]](#page-5-2) for more details about the AUTOSAR methodology) and the several templates handle specific process steps in the methodology. Since it is not our scope to provide a proposal for a timing augmented development process, it is as well not in our scope to define an isolated, new process step (e.g. a timing process step). For this reason, our project result has an impact to some of the existing templates. Therefore, the augmentation of the existing templates instead of the creation of a new

timing template reduces dependencies in the meta-model among templates.

sis/validations of those systems once they have built up.

The primary purpose of the timing extensions is to support constructing embedded real-time systems that satisfy given timing requirements and to perform timing analy-

The AUTOSAR Timing Extensions provide a timing model as specification basis for a contract based development process, in which the development is carried out by different organizations in different locations and time frames. The constraints entered in the early phase of the project (when corresponding solutions are not developed yet) shall be seen as extra-functional requirements agreed between the development partners. In such way the timing specification supports a top-down design methodology. However, due to the fact that a pure top-down design is not feasible in most of the cases (e.g. because of legacy code), the timing specification allows the bottom-up design

The resulting overall specification (AUTOSAR Model *and* Timing Extensions) shall enable the analysis of a system's timing behavior and the validation of the analysis results against timing constraints. Thus, timing properties required for the analysis shall be contained in the timing augmented system model. Such timing properties can be found all across AUTOSAR. For example the System Template provides means to configure and specify the timing behavior of the communication stack. Furthermore the execution time of an executable can be specified. In addition, the overall specification shall provide means to describe timing constraints. A timing constraint defines a restriction for the timing behavior of the system (e.g. bounding the maximum latency from sensor sampling to actuator access). Timing constraints are added to the system model using the AUTOSAR Timing Extensions. Constraints, together with the result of timing

9 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-8-0"></span>**1.4 Template implications**

separate timing template.

<span id="page-8-1"></span>**1.5 Scope**

methodology as well.

Platform

analysis, are considered during the validation of a system's timing behavior, when a

Note: The timing specification shall enable the analysis and validation of an AUTOSAR system's timing behavior. However, the specification of analysis and validation **results** (e.g. the maximum resource load of an ECU, etc.) is not addressed in this document.

Technical terms are typeset in mono spaced font, e.g. [PortPrototype](#page-100-0). As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g. [PortPrototype](#page-100-0)s. By this means the document resembles terminology used in the

This document contains constraints in textual form that are distinguished from the rest of the text by a unique numerical constraint ID, a headline, and the actual constraint

The purpose of these constraints is to literally constrain the interpretation of the AUTOSAR meta-model such that it is possible to detect violations of the standardized

Makers of AUTOSAR tools are encouraged to add the numerical ID of a constraint that corresponds to an M1 modeling issue as part of the diagnostic message issued by the

The attributes of the classes introduced in this document are listed in form of class tables. They have the form shown in the example of the top-level element AUTOSAR:

Please note that constraints are not supposed to be enforceable at any given time in an AUTOSAR workflow. During the development of a model, constraints may legitimately

However, at specific points in the workflow, constraints shall be enforced as a safeguard

The points in the workflow where constraints shall be enforced, sometimes also known as the "binding time" of the constraint, are different for each model category, e.g. on the classic platform, the constraints defined for software-components are typically enforced prior to the generation of the RTE while the constraints against the definition of an Ecu

For each document, possible binding times of constraints are defined and the binding times are typically mentioned in the constraint themselves to give a proper orientation

Let [AUTOSAR](#page-92-1) be an example of a typical class table. The first rows in the table have

10 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

extract shall be applied when the Ecu configuration for the Com stack is created.

be violated because an incomplete model will obviously show inconsistencies.

text starting after the d character and terminated by the c character.

behavior implemented in an instance of the meta-model (i.e. on M1 level).

nominal/actual value comparison is performed.

<span id="page-9-0"></span>**1.6 Document Conventions**

AUTOSAR XML Schema.

against misconfiguration.

the following meaning:

for implementers of AUTOSAR authoring tools.

**Class**: The name of the class as defined in the UML model.

tool.

Platform

**Package**: The UML package the class is defined in. This is only listed to help locating

**Note**: The comment the modeler gave for the class (class note). Stereotypes and UML

**Attribute**: The name of an attribute of the class. Note that AUTOSAR does not distin-

**Mul.**: The assigned multiplicity of the attribute, i.e. how many instances of the given

**Kind**: Specifies, whether the attribute is aggregated in the class (aggr aggregation), an UML attribute in the class (attr primitive attribute), or just referenced by it (ref reference). Instance references are also indicated (iref instance reference) in this

**Note**: The comment the modeler gave for the class attribute (role note). Stereotypes

Please note that the chapters that start with a letter instead of a numerical value represent the appendix of the document. The purpose of the appendix is to support the explanation of certain aspects of the document and does not represent binding con-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

11 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

the class in the overall meta model.

tags of the class are also denoted here.

**Type**: The type of an attribute of the class.

data type are associated with the attribute.

and UML tags of the class are also denoted here.

field.

([\[4\]](#page-5-3)).

ventions of the standard.

Traceability ([\[4\]](#page-5-3)).

**Base Classes**: If applicable, the list of direct base classes.

guish between class attributes and owned association ends.

The headers in the table have the following meaning:

Platform

The following table references the requirements specified in AUTOSAR RS Timing

Extensions [\[5\]](#page-5-4) and denotes how each of them are satisfied by the meta-model.

<span id="page-11-1"></span>**[RS\_TIMEX\_00001]** Timing properties [\[TPS\\_TIMEX\\_00058\]](#page-38-1)

<span id="page-11-4"></span>**[RS\_TIMEX\_00002]** Timing constraints [\[TPS\\_TIMEX\\_00071\]](#page-60-1)

<span id="page-11-7"></span><span id="page-11-5"></span><span id="page-11-3"></span><span id="page-11-2"></span>**[RS\_TIMEX\_00003]** Optionality of timing constraints [\[TPS\\_TIMEX\\_00075\]](#page-91-1) **[RS\_TIMEX\_00004]** Event chains [\[TPS\\_TIMEX\\_00070\]](#page-23-1) **[RS\_TIMEX\_00005]** Structure of event chains [\[TPS\\_TIMEX\\_00070\]](#page-23-1) **[RS\_TIMEX\_00006]** Triggering behavior of event chains [\[TPS\\_TIMEX\\_00071\]](#page-60-1)

<span id="page-11-6"></span>**[RS\_TIMEX\_00007]** Synchronization of event chains [\[TPS\\_TIMEX\\_00074\]](#page-81-1)

12 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Requirement Description Satisfied by**

<span id="page-11-0"></span>**1.7 Requirements Traceability**

Platform

AUTOSAR AP R22-11

[\[TPS\\_TIMEX\\_00059\]](#page-40-0) [\[TPS\\_TIMEX\\_00060\]](#page-41-0) [\[TPS\\_TIMEX\\_00061\]](#page-43-0) [\[TPS\\_TIMEX\\_00062\]](#page-45-0) [\[TPS\\_TIMEX\\_00063\]](#page-21-2) [\[TPS\\_TIMEX\\_00064\]](#page-18-1) [\[TPS\\_TIMEX\\_00065\]](#page-20-1) [\[TPS\\_TIMEX\\_00069\]](#page-30-2) [\[TPS\\_TIMEX\\_00070\]](#page-23-1) [\[TPS\\_TIMEX\\_00071\]](#page-60-1) [\[TPS\\_TIMEX\\_00072\]](#page-76-1) [\[TPS\\_TIMEX\\_00073\]](#page-79-1) [\[TPS\\_TIMEX\\_00074\]](#page-81-1) [\[TPS\\_TIMEX\\_00076\]](#page-61-1) [\[TPS\\_TIMEX\\_00077\]](#page-66-1) [\[TPS\\_TIMEX\\_00078\]](#page-67-1) [\[TPS\\_TIMEX\\_00079\]](#page-70-1) [\[TPS\\_TIMEX\\_00080\]](#page-74-1) [\[TPS\\_TIMEX\\_00081\]](#page-87-1) [\[TPS\\_TIMEX\\_00082\]](#page-31-1) [\[TPS\\_TIMEX\\_00083\]](#page-33-0) [\[TPS\\_TIMEX\\_00084\]](#page-34-0) [\[TPS\\_TIMEX\\_00085\]](#page-35-0) [\[TPS\\_TIMEX\\_00086\]](#page-47-1) [\[TPS\\_TIMEX\\_00087\]](#page-18-2) [\[TPS\\_TIMEX\\_00088\]](#page-20-2) [\[TPS\\_TIMEX\\_00090\]](#page-37-0) [\[TPS\\_TIMEX\\_00092\]](#page-32-0) [\[TPS\\_TIMEX\\_00093\]](#page-32-1)

[\[TPS\\_TIMEX\\_00072\]](#page-76-1) [\[TPS\\_TIMEX\\_00074\]](#page-81-1) [\[TPS\\_TIMEX\\_00076\]](#page-61-1) [\[TPS\\_TIMEX\\_00077\]](#page-66-1) [\[TPS\\_TIMEX\\_00078\]](#page-67-1) [\[TPS\\_TIMEX\\_00079\]](#page-70-1) [\[TPS\\_TIMEX\\_00080\]](#page-74-1) [\[TPS\\_TIMEX\\_00081\]](#page-87-1)

[\[TPS\\_TIMEX\\_00076\]](#page-61-1) [\[TPS\\_TIMEX\\_00077\]](#page-66-1) [\[TPS\\_TIMEX\\_00078\]](#page-67-1) [\[TPS\\_TIMEX\\_00079\]](#page-70-1) [\[TPS\\_TIMEX\\_00080\]](#page-74-1)

<span id="page-12-2"></span>**[RS\_TIMEX\_00008]** Multiple asynchronous time bases [\[TPS\\_TIMEX\\_00071\]](#page-60-1)

<span id="page-12-5"></span><span id="page-12-3"></span>**[RS\_TIMEX\_00010]** Validity of timing properties and constraints [\[TPS\\_TIMEX\\_00089\]](#page-88-1) **[RS\_TIMEX\_00012]** Sensor/actuator delay [\[TPS\\_TIMEX\\_00072\]](#page-76-1)

<span id="page-12-4"></span><span id="page-12-1"></span>**[RS\_TIMEX\_00017]** Synchronization constraint on events [\[TPS\\_TIMEX\\_00074\]](#page-81-1) **[RS\_TIMEX\_00019]** AUTOSAR Methodology support [\[TPS\\_TIMEX\\_00092\]](#page-32-0)

**Table 1.3: RequirementsTracing**

13 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-12-6"></span>**[RS\_TIMEX\_00016]** Some elements of the Timing Extensions

Communication

<span id="page-12-0"></span>**[RS\_TIMEX\_00024]** Support for Service Oriented

shall be blueprintable

Platform

AUTOSAR AP R22-11

[\[TPS\\_TIMEX\\_00074\]](#page-81-1) [\[TPS\\_TIMEX\\_00076\]](#page-61-1) [\[TPS\\_TIMEX\\_00077\]](#page-66-1) [\[TPS\\_TIMEX\\_00078\]](#page-67-1) [\[TPS\\_TIMEX\\_00079\]](#page-70-1) [\[TPS\\_TIMEX\\_00080\]](#page-74-1) [\[TPS\\_TIMEX\\_00081\]](#page-87-1)

[\[TPS\\_TIMEX\\_00091\]](#page-90-2)

[\[TPS\\_TIMEX\\_00093\]](#page-32-1)

[\[TPS\\_TIMEX\\_00058\]](#page-38-1) [\[TPS\\_TIMEX\\_00059\]](#page-40-0) [\[TPS\\_TIMEX\\_00060\]](#page-41-0) [\[TPS\\_TIMEX\\_00061\]](#page-43-0) [\[TPS\\_TIMEX\\_00062\]](#page-45-0) [\[TPS\\_TIMEX\\_00063\]](#page-21-2) [\[TPS\\_TIMEX\\_00064\]](#page-18-1) [\[TPS\\_TIMEX\\_00065\]](#page-20-1)

The AUTOSAR Timing Extensions provide some basic means to describe and specify timing information: Timing descriptions, expressed by *events* and *event chains*, and *timing constraints* that are imposed on these events and event chains. Both means, timing descriptions and timing constraints, are organized in *timing views* for specific purposes. By and large, the purpose of the Timing Extensions are two fold: The first purpose is to provide timing requirements that guide the construction of systems which eventually shall satisfy those timing requirements. And the second purpose is to provide sufficient timing information to analyze and validate the temporal behavior of a

**Events:** Events refer to locations in systems at which the *occurrences* of events are observed. The AUTOSAR Specification of Timing Extensions defines a set of predefined event types for such *observable locations*. Those event types are used in different *timing views* and each of these timing views correspond to one of the AUTOSAR platform

• the usage and operation of services in timing views such VFB, System, Machine,

**Event Chains:** Event chains specify a causal relationship between events and their temporal occurrences. The notion of event chain enables one to specify the relationship between two events, for example when an event A occurs then the event B occurs, or in other words, the event B occurs if and only if the event A occurred before. In the context of an event chain the event A plays the role of the *stimulus* and the event B plays the role of the *response*. Event chains can be composed of existing event chains and decomposed into further event chains — in both cases the event chains play the

**Timing Constraints imposed on Events:** The notion of *Event* is used to describe that in a system, specific events occur and also at which locations in this system the occurrences are observed. In addition, an Event Triggering Constraint imposes a constraint on the occurrences of an event, which means that the event triggering constraint specifies the way an event occurs in the temporal space. The AUTOSAR Specification of Timing Extensions provides means to specify periodic and sporadic event occurrences, as well as event occurrences that follow a specific pattern (burst, concrete,

14 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

views: *VFB Timing* and Virtual Functional Bus (VFB) View:

• *System Timing* and System View

• *Service Timing* and Service View

Executable and Service Timing.

role of *event chain segments*.

and arbitrary pattern).

In particular, these events are used to specify:

• *Machine Timing* and Machine View

• *Executable Timing* and Executable View

<span id="page-13-0"></span>**2 Fundamentals**

system.

Platform

**Timing Constraints imposed on Event Chains:** Like event triggering constraints impose timing constraints on events and their occurrences; the latency and synchronization timing constraints impose constraints on event chains. In the former case, a constraint is used to specify a reaction and age, for example if a stimulus event occurs then the corresponding response event shall occur not later than a given amount of time. And in the latter case, the constraint is used to specify that stimuli or response events shall occur within a given time interval (tolerance) to be said to occur simulta-

**Additional Timing Constraints:** In addition to the timing constraints that are imposed on events and event chains, the AUTOSAR Timing Extensions provide timing constraints which are imposed on *Executable Entities*, namely the *Execution Order Con-*

These fundamental concepts sketch the representation in the meta-model and form

15 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

neous and synchronous respectively.

*straint* and *Execution Time Constraint*.

the basis of the descriptions in the subsequent sections.

Platform

This chapter shall walk through the meta-model representation of the timing extensions

An AUTOSAR Timing Extension model starts with the meta-class [TimingExtension](#page-106-0) or rather, one of the sub-classes of [TimingExtension](#page-106-0) as the top-level element. This is the owning element for all other related elements. The sub-classes of [TimingEx](#page-106-0)[tension](#page-106-0) define a set of timing views as shown in Figure [3.1](#page-16-1) and detailed in the next

• **VfbTiming**: timing information related to the interaction of [AdaptiveApplica-](#page-93-0)

• **SystemTiming**: timing information related to a [System](#page-103-0), utilizing information

• **ServiceTiming**: timing information related to a *service*, specifically [Adaptive-](#page-93-1)

16 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

• **ExecutableTiming**: timing information related to an [Executable](#page-96-0) [\(3.1.2\)](#page-18-0)

about topology, software deployment, and signal mapping [\(3.1.3\)](#page-19-0)

• **MachineTiming**: timing information related to a [Machine](#page-99-0) [\(3.1.5\)](#page-21-0)

<span id="page-15-0"></span>**3 Modeling**

in the following sub-sections.

<span id="page-15-1"></span>**3.1 TimingExtensions**

sub-sections. The timing views are:

[tionSwComponentType](#page-93-0)s at VFB level [\(3.1.1\)](#page-16-0)

[PlatformServiceInstance](#page-93-1) [\(3.1.4\)](#page-20-0)

Platform

+timingDescription «atpVariation,atpSplitable» 0..\*

+timingCondition

+timingGuarantee «atpVariation,atpSplitable» 0..\*

+timingRequirement «atpVariation,atpSplitable» 0..\*

«atpVariation,atpSplitable» 0..\*

ARElement TimingExtension

> ARElement AtpBlueprint AtpBlueprintable AtpType

AtpBlueprint AtpBlueprintable VfbTiming

SwComponentType

+component 0..1

<span id="page-16-1"></span>**Figure 3.1: Timing Extensions top-level view**

AUTOSAR defines the *Virtual Functional Bus* [\[6\]](#page-5-5) as a composition of [SwComponent-](#page-103-1)[Prototype](#page-103-1)s at a logical level, regardless of their physical distribution. On this logical level a special view can be applied for timing specification. This section describes what kind of timing specification can be applied at VFB level for a system or sub-system. Typically, end-to-end timing constraints, including (physical) sensors and actuators, shall

Neglecting the physical distribution means that the [VfbTiming](#page-18-3) view does not deal with the question, in which system context the prototype of a [CompositionSwCom](#page-95-0)[ponentType](#page-95-0) shall be implemented. An additional restriction of the [VfbTiming](#page-18-3) view is present due to the black box treatment of software components. For these mentioned [r](#page-105-0)estrictions (irrelevance of the physical distribution, black box view), [TimingDescrip-](#page-105-0)

17 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

be captured in this view, allowing an early formalization of those constraints.

InternalBehavior SwcInternalBehavior

ARElement AtpStructureElement System

Identifiable

+timingResource 0..1 «atpSplitable»

+timingClock 0..\*

«atpVariation,atpSplitable»

Identifiable

+lower 0..1

+timingClockSyncAccuracy 0..\*

Identifiable

«atpVariation,atpSplitable»

TimingExtensionResource

TimingClock

+upper 0..1

TimingClockSyncAccuracy + accuracy: MultidimensionalTime [0..1]

SystemTiming

+system 0..1

<span id="page-16-0"></span>**3.1.1 VfbTiming**

Platform

Identifiable Traceable TimingConstraint

Identifiable TimingDescription

Identifiable TimingCondition

InternalBehavior BswInternalBehavior

AUTOSAR AP R22-11

+timingCondition 0..1

[tion](#page-105-0)s at VFB level should only refer to [SwComponentType](#page-103-2)s, [PortPrototype](#page-100-0)s and

**Figure 3.2: Example: Data flow in the scope of the VfbTiming view**

The [VfbTiming](#page-18-3) view is applicable for different system granularities. The smallest granularity is the investigation of a single [SwComponentType](#page-103-2) without any contextual embedding. Here, a timing description can only refer to relations between a compo-

<span id="page-17-0"></span>**Figure 3.3: Example: Latency requirement**

As an example, consider the timing constraint illustrated in Figure [3.3:](#page-17-0) "From the point in time, where the value is received by AA named *Swc1*, until the point in time, where the newly calculated data value is sent via the provided service port, there shall be a

18 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

nent's [RPortPrototype](#page-102-0)s and the same component's [PPortPrototype](#page-100-1)s.

their connections.

Platform

timing descriptions and constraints shall be defined within

maximum latency of 2 ms". This would be attached to the timing description that refers

In case of a [CompositionSwComponentType](#page-95-0) that itself contains other [SwCom](#page-103-1)[ponentPrototype](#page-103-1)s, the timing interrelation between different components, e.g. from one component's [PPortPrototype](#page-100-1) to another component's [RPortPrototype](#page-102-0),

<span id="page-18-2"></span>**[TPS\_TIMEX\_00087]**{DRAFT} **Purpose of [VfbTiming](#page-18-3)** dThe element [VfbTiming](#page-18-3) aggregates all timing information, timing descriptions and timing constraints related to

*Base [ARElement](#page-92-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-97-0)*, *Multilanguage*

component [SwComponentType](#page-103-2) 0..1 ref This defines the scope of a VfbTiming. All corresponding

**Table 3.1: VfbTiming**

<span id="page-18-1"></span>**[TPS\_TIMEX\_00064]**{DRAFT} **Purpose of [ExecutableTiming](#page-18-4)** dThe element [Ex](#page-18-4)[ecutableTiming](#page-18-4) aggregates all timing information, timing descriptions and timing constraints, that is related to the Executable View.c*[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_-](#page-12-0)*

*Base [ARElement](#page-92-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Packageable*

5

19 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-18-3"></span>TimingDescriptions aggregated by VfbTiming are restricted to event chains referring to events which are

this scope.

to an [AdaptiveApplicationSwComponentType](#page-93-0) called *Swc1*.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:**atp.recommendedPackage=TimingExtensions

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingExtensions *Note* This meta-class represents the timing view for one or more executables.

atp.recommendedPackage=TimingExtensions

*Element*, *Referrable*, *[TimingExtension](#page-106-0)*

*Attribute Type Mult. Kind Note*

derived from the class TDEventVfb.

*Attribute Type Mult. Kind Note*

*Note* A model element used to define timing descriptions and constraints at VFB level.

*Referrable*, *PackageableElement*, *Referrable*, *[TimingExtension](#page-106-0)*

could be of interest.

*Class* **VfbTiming**

*Aggregated by* ARPackage.element

<span id="page-18-0"></span>**3.1.2 ExecutableTiming**

*Class* **ExecutableTiming**

<span id="page-18-4"></span>**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

*[00024\)](#page-12-0)*

the VFB View.c*[\(RS\\_TIMEX\\_00001\)](#page-11-1)*

Platform

corresponding timing descriptions and constraints shall

be defined within this scope. **Tags:**atp.Status=draft

4

**Table 3.2: ExecutableTiming**

At system level a special prototype of a [CompositionSwComponentType](#page-95-0)—the [RootSwCompositionPrototype](#page-102-1)—is instantiated. This prototype, the chosen hardware topology and other artifacts are used as input to the task dealing with the deployment of software components onto machines in order to configure the system. The main configuration result is the mapping of software components to Machines and in further steps the resulting communication matrix is created. This information is aggre-

The [SystemTiming](#page-20-3) view is used to provide timing information at system level. As an extension, it can be attached to a [System](#page-103-0). As the [System](#page-103-0) description aggregates all the information about [AdaptiveApplicationSwComponentType](#page-93-0)s, it is possible to use the same concepts that are available in the view [VfbTiming](#page-18-3) also in this timing view. The difference is the specific system context that defines the validity of timing information at system level. Without knowledge of the mapping of software components to a target hardware respectively ECU, only a generic platform independent description

**Figure 3.4: Example: Data flow in the scope of System Timing view**

20 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

executable [Executable](#page-96-0) 1..\* ref This defines the scope of a ExecutableTiming. All

*Class* **ExecutableTiming**

<span id="page-19-0"></span>**3.1.3 SystemTiming**

can be provided.

gated in the [System](#page-103-0) description.

Platform

corresponding timing descriptions and constraints shall

be defined within this scope.

In addition, a timing description in system view refers to the concrete communication of software components that only was represented as abstract connectors in [VfbTiming](#page-18-3) view. Due to the software mapping, now communication is either local communication within a machine, or remote communication between machines across a communication bus. A system-specific timing description thus can refer to signals and frames sent

<span id="page-20-2"></span>**[TPS\_TIMEX\_00088]**{DRAFT} **Purpose of [SystemTiming](#page-20-3)** dThe element [System-](#page-20-3)[Timing](#page-20-3) aggregates all timing information, timing descriptions and timing constraints,

*Note* A model element used to refine timing descriptions and constraints (from a VfbTiming) at System level,

class TDEventVfb, TDEventSwcInternalBehavior and TDEventCom.

*Base [ARElement](#page-92-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Packageable*

system [System](#page-103-0) 0..1 ref This defines the scope of a SystemTiming. All

**Table 3.3: SystemTiming**

<span id="page-20-1"></span>**[TPS\_TIMEX\_00065]**{DRAFT} **Purpose of [ServiceTiming](#page-20-4)** dThe element [Ser](#page-20-4)[viceTiming](#page-20-4) aggregates all timing information, timing descriptions and timing constraints, that is related to the Service View.c*[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00024\)](#page-12-0)*

*Base [ARElement](#page-92-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Packageable*

5

21 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-20-3"></span>utilizing information about topology, software deployment, and signal mapping described in the System

TimingDescriptions aggregated by SystemTiming are restricted to events which are derived from the

that is related to the System View.c*[\(RS\\_TIMEX\\_00001\)](#page-11-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions

**Tags:**atp.recommendedPackage=TimingExtensions

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingExtensions *Note* This meta-class represents the timing view for one or more service instances.

atp.recommendedPackage=TimingExtensions

*Element*, *Referrable*, *[TimingExtension](#page-106-0)*

*Attribute Type Mult. Kind Note*

*Element*, *Referrable*, *[TimingExtension](#page-106-0)*

*Attribute Type Mult. Kind Note*

across a physical network.

*Class* **SystemTiming**

Template.

*Aggregated by* ARPackage.element

<span id="page-20-0"></span>**3.1.4 ServiceTiming**

*Class* **ServiceTiming**

<span id="page-20-4"></span>**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

Platform

corresponding timing descriptions and constraints shall

corresponding timing descriptions and constraints shall

be defined within this scope. **Tags:**atp.Status=draft

1..\* ref This defines the scope of a ServiceTiming. All

be defined within this scope. **Tags:**atp.Status=draft

4

**Table 3.4: ServiceTiming**

<span id="page-21-2"></span>**[TPS\_TIMEX\_00063]**{DRAFT} **Purpose of [MachineTiming](#page-21-3)** dThe element [Ma](#page-21-3)[chineTiming](#page-21-3) aggregates all timing information, timing descriptions and timing constraints, that is related to the Machine View.c*[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00024\)](#page-12-0)*

*Base [ARElement](#page-92-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Packageable*

machine [Machine](#page-99-0) 1 ref This defines the scope of a MachineTiming. All

**Table 3.5: MachineTiming**

Compared to the specification of a system's functional behavior, the specification of its timing behavior requires additional information to be captured. Not only the eventual occurrence of events but also their exact timing or the concurrency of various events become important. Therefore, in the specification of timing extensions for AUTOSAR, the *event* is the basic entity. This event is used to refer to an observable behavior within

Having to deal with different abstraction levels and views (see chapter [3.1\)](#page-15-1), and in order to avoid semantic confusion with existing concepts, a new abstract type [TimingDe](#page-105-1)[scriptionEvent](#page-105-1) (see section [3.5.2\)](#page-30-1) is introduced as a formal basis for the timing extensions. Depending on the model entity and the associated observable behavior,

22 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingExtensions

atp.recommendedPackage=TimingExtensions

*Note* This meta-class represents the timing view for a machine.

*Element*, *Referrable*, *[TimingExtension](#page-106-0)*

<span id="page-21-1"></span>**3.2 Formal specification of timing behavior**

specific timing events are defined and linked to the different views.

*Attribute Type Mult. Kind Note*

*Class* **ServiceTiming** serviceInstance [AdaptivePlatform](#page-93-1)

<span id="page-21-0"></span>**3.1.5 MachineTiming**

*Class* **MachineTiming**

<span id="page-21-3"></span>**Tags:**

*Aggregated by* ARPackage.element

a system at a certain point in time.

atp.Status=draft

[ServiceInstance](#page-93-1)

Platform

For the analysis of a system's timing behavior usually not only single events but also the correlation of different events is of fundamental importance. To relate timing events to each other, a further concept called [TimingDescriptionEventChain](#page-106-1) (see section [3.5.1\)](#page-23-0) is introduced. Hereby, it is important to note that for the referenced events of an event chain a functional dependency is implicitly assumed. This means that an event

Based on events and event chains, it is possible to express various specific timing constraints derived from the abstract type [TimingConstraint](#page-105-2). These timing constraints specify the expected timing behavior. As timing constraints shall be valid independently from implementation details, they are also expressed on a abstract level by referencing the above introduced formal basis of [TimingDescriptionEvent](#page-105-1)s and [TimingDe-](#page-106-1)

Thus, by means of events, event chains and timing constraints defined on top of these, a separate central timing specification can be provided, decoupling the expected timing behavior from the actually implemented behavior. This approach supports timing

Sometimes it is necessary to specify that there are several alternatives with regard to timing requirements. For example, quite often it is reasonable to specify that a process shall be periodically activated either at 1ms, 2ms, 5ms, 8ms, or 10ms. In other words, it is perfectly fine to decide that the process is activated every 8ms. Indeed, it is allowed to activate the process either at 1ms, 2ms, 5ms, 8ms, or 10ms. Hence, there should be a means to specify such time sets which contain all allowed timings, like in case of

For the purpose of specifying time sets the timing extensions utilize the "Variant Han-

The [TimingDescription](#page-105-0) is an abstract class which provides the base for the two abstract sub-classes [TimingDescriptionEventChain](#page-106-1) and [TimingDescription-](#page-105-1)[Event](#page-105-1) - which further provide the base for the respective concrete event types as

23 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

contracts for AUTOSAR systems in a top-down as well as bottom-up approach.

of a chain somehow causes subsequent chain events.

[scriptionEventChain](#page-106-1)s.

<span id="page-22-0"></span>**3.3 Specifying Time Sets**

activating a process at {1, 2, 5, 8, 10} ms.

<span id="page-22-1"></span>**3.4 Timing Conditions**

<span id="page-22-2"></span>**3.5 TimingDescription**

dling" capabilities specified and described in [\[7\]](#page-5-6).

Please refer to [\[8\]](#page-5-7) chapter "Timing Conditions".

shown in Figure [3.5.](#page-23-2) These are detailed in the next sections.

Platform

TimingDescriptionEvent

Identifiable

TimingDescription

+stimulus

**Figure 3.5: TimingDescription**

A timing event chain describes a causal order for a set of functionally dependent timing events. Each event chain defines at least the relationship between two differing events,

This means that if the stimulus event occurs then the response event occurs after or in other words the response event follows if and only if the stimulus event occurred

<span id="page-23-1"></span>**[TPS\_TIMEX\_00070]**{DRAFT} **Purpose of [TimingDescriptionEventChain](#page-106-1)** dThe element [TimingDescriptionEventChain](#page-106-1) is used to specify a causal relationship between timing description events and their occurrences during the runtime of a sys-

Thus, by means of an event chain, the correlation between a stimulation of a system and its corresponding response can be explicitly described, and used as a formalized definition of the scope for timing constraints. This is important, because timing constraints refer to a specific part of the overall system's timing and need clear validity

<span id="page-23-3"></span>**[constr\_4581]**{DRAFT} **Specifying stimulus and response in [TimingDescrip](#page-106-1)[tionEventChain](#page-106-1)** dThe references between [TimingDescriptionEventChain](#page-106-1) and [TimingDescriptionEvent](#page-105-1) playing the role [stimulus](#page-106-2) and [response](#page-106-3) shall not

Depending on the value of the [category](#page-98-0)s of the [TimingDescriptionEventChain](#page-106-1),

<span id="page-23-4"></span>**[TPS\_TIMEX\_00095]**{DRAFT} **Standardized [category](#page-98-0)s of [TimingDescription-](#page-106-1)[EventChain](#page-106-1) in Adaptive Platform** dAUTOSAR standardizes the following [cate-](#page-98-0)

24 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

tem.c*[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00004,](#page-11-2) [RS\\_TIMEX\\_00005\)](#page-11-3)*

[gory](#page-98-0)s of [TimingDescriptionEventChain](#page-106-1) and their semantics:

reference the same [TimingDescriptionEvent](#page-105-1).c*()*

it may be used in different use-cases.

0..1 +response

<span id="page-23-2"></span>0..1

TimingDescriptionEventChain + isPipeliningPermitted: Boolean [0..1]

<span id="page-23-0"></span>**3.5.1 TimingDescriptionEventChain**

its *stimulus* and *response* [constr\_4515].

before.

semantics.

+segment 0..\*

Platform

<span id="page-24-2"></span>• [STANDARD](#page-24-2): No specific semantics are imposed on the [TimingDescription-](#page-106-1)

<span id="page-24-3"></span>• [SL\\_LET\\_INTERVAL](#page-24-3): The [TimingDescriptionEventChain](#page-106-1) represents a SL-

Please note constraints: [constr\_4515], [constr\_4560] and specification items: [TPS\_-

<span id="page-24-4"></span>**[constr\_4582]**{DRAFT} **Specifying event chain [segment](#page-106-4)s** dIf a [TimingDescrip](#page-106-1)[tionEventChain](#page-106-1) consists of further event chain [segment](#page-106-4)s then at least one sequence of event chain [segment](#page-106-4)s shall exist from the event chain's [stimulus](#page-106-2) to the

<span id="page-24-5"></span>**[constr\_4583]**{DRAFT} **Referencing no further event chain [segment](#page-106-4)s** dIf a [Tim](#page-106-1)[ingDescriptionEventChain](#page-106-1) is not subdivided in further event chain [segment](#page-106-4)s, then the reference playing the role of [segment](#page-106-4) shall reference this [TimingDescrip](#page-106-1)[tionEventChain](#page-106-1). In other words, an event chain without any event chain [segment](#page-106-4)s

<span id="page-24-6"></span>**[constr\_4584]**{DRAFT} **Specifying [stimulus](#page-106-2) event and [response](#page-106-3) event of first and last event chain segment** dThe [stimulus](#page-106-2) event of the first event chain segment and the [response](#page-106-3) event of the last event chain segment shall reference the [stimulus](#page-106-2) and [response](#page-106-3) of the parent event chain the event chain segments directly belong to.c

The following subsections describe how to structure event chains for systems. Depending on the pre-conditions two different approaches can be distinguished: top-down

The decomposition respectively composition of event chains can be performed according to the software component hierarchy, but does not necessarily have to follow this hierarchy. The primary purpose is to increase respectively decrease granularity of the

Note that event chains are used in all AUTOSAR timing views and any composition and decomposition of event chains can be done across various AUTOSAR timing views.

25 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

• undefined: as per [STANDARD](#page-24-2)

LET interval

<span id="page-24-0"></span>**3.5.1.1 Segments**

shall reference itself.c*()*

<span id="page-24-1"></span>**3.5.1.2 Approach**

timing descriptions.

(decomposition) and bottom-up (composition).

[response](#page-106-3).c*()*

*()*

c*()*

[EventChain](#page-106-1). It indicates the standard behavior.

TIMEX\_00111], [TPS\_TIMEX\_00114] in [\[8\]](#page-5-7) shall apply here also.

Platform

In a first step the time critical path in the system is identified. This means that a causal relationship between a stimulus event and response event is described by an event chain. For this event chain a timing constraint is specified describing the time budget. The second step is to decompose this event chain into event chain segments which

Since event chain segments are event chains as well, these event chain segments can

Figure [3.6](#page-26-1) shows a time critical path between the event "requesting the brake pedal position" (*Stimulus*) and the event "making available the determined vehicle speed" (*Response*). This event chain (*EC*) is subject to a timing constraint, namely a [Laten](#page-78-0)[cyTimingConstraint](#page-78-0), and is budgeted accordingly. For example, the time budget

In subsequent steps of the development and with deeper knowledge about the system's dynamics, this event chain and its time budget can be split across the system's components. This results in the event chain segments *EC1*, *EC2* and *EC3* and their appropriate time budgets. The sum of these time budgets shall not exceed the given

In the first step the system is build up based on available software components including timing descriptions. In the second step available event chains are connected with each other. This results in a sequence of event chains where the response event of one event chain plays the role of the stimulus event of the subsequent event chain. In the third step, a high-level event chain is specified based on a sequence of available event chains which play the role of event chain *segments*. For this high-level event chain a time budget shall be specified. Finally, the aggregated time budget needs to be assessed if acceptable which means that the aggregated time budget shall be equal or

Figure [3.6](#page-26-1) shows the connected event chains *EC1*, *EC2* and *EC3*. For each event chain a time budget, using a [LatencyTimingConstraint](#page-78-0), is specified: The time budget of event chain *EC1* is 0.5 ms, of event chain *EC2* is 0.6 ms and of event chain *EC3* is 0.7 ms. The high-level event chain *EC* is a composition of the event chains *EC1*, *EC2* and *EC3*. The stimulus event of the high-level event chain is the event "requesting the brake pedal position" (*Stimulus*) and the response event of the high-level event chain is the event "making available the determined vehicle speed" (*Response*). Eventually, a time budget is assigned to the high-level event chain using a [Latency-](#page-78-0)[TimingConstraint](#page-78-0), for example 2 ms. This value is consistent with the aggregated

time budget of the event chain segments (0.5 ms + 0.6 ms + 0.7 ms = 1.8 ms).

26 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

implies that the given time budget gets split — decomposed —, too.

for the event chain *EC* is constrained by a maximum latency of 2 ms.

less than the time budget of the high-level event chain.

<span id="page-25-0"></span>**3.5.1.2.1 Decomposition**

be subject to further decomposition.

time budget of 2 ms.

<span id="page-25-1"></span>**3.5.1.2.2 Composition**

Platform

<span id="page-26-1"></span>**Figure 3.6: Example of a composed and decomposed event chain**

A sequence or hierarchy of event chains can form complex structures. However, if one of the aforementioned approaches is correctly followed then there is only a handful of patterns applicable. These patterns are introduced in the following with a simple

27 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-26-0"></span>**3.5.1.3 Patterns**

example.

Platform

The most frequently used pattern is the sequence of events. Such a sequence de-

<span id="page-27-1"></span>**Figure 3.7: Example of the "Sequence" pattern**

An example for this pattern is depicted in Figure [3.7.](#page-27-1) The event chains *EC1* through *EC3* define a causal relationship of events observed at a port of the AA called *Brake*

28 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Pedal* and a port of the AA called *Vehicle Speed Determination*.

scribes a succession of causally related events without an alternative path.

<span id="page-27-0"></span>**3.5.1.3.1 Sequence**

Platform

The "Fork" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [3.8,](#page-28-3) which shows a path that forks because the AA *Brake Controller* calculates the brake force value for each wheel (*EC5* through *EC8*).

<span id="page-28-3"></span>**Figure 3.8: Example of the "Fork" and "Join" pattern**

The "Join" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [3.8](#page-28-3) which shows a path that joins because the AA *Vehicle Speed Determination* aggregates the wheel speed values from individual wheels

The "Alternative" pattern describes the constellation where more than one path between a stimulus and response event exists. This implies that at least one "Fork" is

The pattern is illustrated in Figure [3.9](#page-29-0) which shows that an event observed at a required port of the AA *Motion Arbiter* leads to an occurrence of an event either at the port called

29 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

common stimulus event and different response events.

common response event and different stimulus events.

<span id="page-28-0"></span>**3.5.1.3.2 Fork**

<span id="page-28-1"></span>**3.5.1.3.3 Join**

(*EC13* through *EC16*).

<span id="page-28-2"></span>**3.5.1.3.4 Alternative**

followed by at least one "Join".

Platform

*Deceleration* of the AA *Brake Controller*, or at the port called *Acceleration* of the AA *Engine*. These alternative causal relationships are described by the event chains *EC2* and *EC4* in this figure. In either case, the deceleration or acceleration of the vehicle leads to the occurrence of an event at the provided port called *Vehicle Speed* of the AA *Vehicle Speed Determination* reporting the vehicle's speed. These alternative causal relationships are described by the event chains *EC3* and *EC5* which both reference the same response event. To fulfill the overall event chain, only one of the alternative

<span id="page-29-0"></span>**Figure 3.9: Example of the "Alternative" pattern**

30 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

paths shall have been occurred.

Platform

The "Cycle" pattern describes the constellation where a path from the response event

The pattern is illustrated in Figure [3.10](#page-30-3) which shows three event chains *EC8*, *EC12* and *EC17* forming a cycle. The stimulus event of event chain *EC8* is the response event of event chain *EC17*; and the response event of event chain *EC12* is the stimulus event of event chain *EC17*. Event chain *EC8* and *EC12* reference the same event in different roles, namely response event from event chain *EC8* perspective and stimulus event

Note that an event chain referencing the same event for its stimulus and its response is forbidden according to the constraint [\[constr\\_4581\]](#page-23-3). As a consequence a cycle con-

<span id="page-30-3"></span>**Figure 3.10: Example of the "Cycle" pattern**

<span id="page-30-2"></span>**[TPS\_TIMEX\_00069]**{DRAFT} **Purpose of [TimingDescriptionEvent](#page-105-1)** dThe element [TimingDescriptionEvent](#page-105-1) and its specializations are used to describe the occurrences of an event which are observed at a specific location in a system during

For example, this can be the start of a service or the different steps in executing an

31 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

runtime respectively the operation of the system.c*[\(RS\\_TIMEX\\_00001\)](#page-11-1)*

of an event chain leads to the stimulus of this event chain.

from the event chain *EC12* perspective.

sists of at least two event chains.

<span id="page-30-1"></span>**3.5.2 TimingDescriptionEvent**

executable.

<span id="page-30-0"></span>**3.5.1.3.5 Cycle**

Platform

TimingDescription TimingDescriptionEvent

TDEventServiceInstance TDEventComplex

An overview of the different event types is given in Figure [3.11.](#page-31-2) These are described

<span id="page-31-2"></span>**Figure 3.11: Overview of the different types of timing events**

Depending on the value of the [category](#page-98-0) of the [TimingDescriptionEvent](#page-105-1), it may

<span id="page-31-6"></span>**[TPS\_TIMEX\_00094]**{DRAFT} **Standardized [category](#page-98-0)s of [TimingDescription-](#page-105-1)[Event](#page-105-1) in Adaptive Platform** dAUTOSAR standardizes the following [category](#page-98-0)s of

<span id="page-31-3"></span>• [STANDARD](#page-31-3): No specific semantics are imposed on the [TimingDescription-](#page-105-1)

<span id="page-31-4"></span>• [SL\\_LET\\_RELEASE](#page-31-4): The [TimingDescriptionEvent](#page-105-1) represents the release/s-

<span id="page-31-5"></span>• [SL\\_LET\\_TERMINATE](#page-31-5): The [TimingDescriptionEvent](#page-105-1) represents the termi-

Also note that information regarding the occurrence of a [TimingDescriptionEvent](#page-105-1)

<span id="page-31-1"></span>**[TPS\_TIMEX\_00082]**{DRAFT} **Purpose of [TDEventVfb](#page-32-2)** dThe element [TDEventVfb](#page-32-2) and its specializations are used to describe the occurrences of an event which are

32 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

+occurrenceExpression

0..1

in more detail in the following sub-sections.

TDEventOccurrenceExpression

be used in different use-cases.

[TimingDescriptionEvent](#page-105-1) and their semantics:

[Event](#page-105-1). It indicates the standard behavior.

nation/end point of an SL-LET interval

Please note constraint: [constr\_4559] in [\[8\]](#page-5-7) shall apply here also.

observed at a specific location in the VFB view.c*[\(RS\\_TIMEX\\_00001\)](#page-11-1)*

Events related to the VFB can be used during the specification of:

• undefined: as per [STANDARD](#page-31-3)

tart point of an SL-LET interval

is described separately in [3.6.1.](#page-60-0)

<span id="page-31-0"></span>**3.5.2.1 TDEventVfb**

c*()*

Platform

• [VfbTiming](#page-18-3) [3.1.1](#page-16-0)

component [SwComponent](#page-103-1)

*[TIMEX\\_00019\)](#page-12-1)*

portPrototype Blueprint

[Prototype](#page-103-1)

*Class TDEventVfbPort* (abstract)

level.

*Class* **TDEventVfbReference**

<span id="page-32-3"></span>Events::TDEventVfb

*[DescriptionEvent](#page-105-1)*

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

*Attribute Type Mult. Kind Note*

models.c*[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00019\)](#page-12-1)*

are specified in other timing views.

Events::TDEventVfb

• [SystemTiming](#page-20-3) [3.1.3](#page-19-0)

*Class TDEventVfb* (abstract)

<span id="page-32-2"></span>Events::TDEventVfb

*Subclasses [TDEventVfbPort](#page-32-3)*, [TDEventVfbReference](#page-32-4) *Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events at Virtual Functional Bus (VFB) level.

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-105-0)*, *[TimingDescriptionEvent](#page-105-1)*

**Table 3.6: TDEventVfb**

<span id="page-32-0"></span>**[TPS\_TIMEX\_00092]**{DRAFT} **Purpose of [TDEventVfbPort](#page-32-3)** dThe element [TDE](#page-32-3)[ventVfbPort](#page-32-3) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the VFB view.c*[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_-](#page-12-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe specific timing event types at Virtual Functional Bus (VFB)

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-32-2)*, *[TimingDescription](#page-105-0)*, *[Timing](#page-105-1)*

**Table 3.7: TDEventVfbPort**

<span id="page-32-1"></span>**[TPS\_TIMEX\_00093]**{DRAFT} **Purpose of [TDEventVfbReference](#page-32-4)** dThe element [TDEventVfbReference](#page-32-4) is used to reference timing description events already specified in other timing views. In other words, it enables one to re-use existing timing

*Note* This is used to reference timing description events related to the Virtual Functional Bus (VFB) view which

<span id="page-32-4"></span>5

33 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

[PortPrototypeBlueprint](#page-101-0) 0..1 ref The PortPrototypeBlueprint is the scope of the timing event.

*Subclasses* [TDEventModeDeclaration,](#page-36-0) [TDEventOperation,](#page-35-1) [TDEventTrigger,](#page-37-1) [TDEventVariableDataPrototype](#page-33-1)

port [PortPrototype](#page-100-0) 0..1 ref The port scope of the timing event.

0..1 iref The context for the scope of this timing event.

InstanceRef

**InstanceRef implemented by:**ComponentInComposition

Platform

4

[TDEventVfb](#page-32-2) 0..1 ref The referenced timing description event.

**Table 3.8: TDEventVfbReference**

<span id="page-33-0"></span>**[TPS\_TIMEX\_00083]**{DRAFT} **[TDEventVariableDataPrototype](#page-33-1) specifies events observable at sender/receiver ports** dThe element [TDEventVariable-](#page-33-1)[DataPrototype](#page-33-1) is used to specify events, namely the receipt and sending of variable data prototypes, observable at required and provided sender/receiver ports.c

TDEventVfbPort AtpBlueprintable

<span id="page-33-1"></span>**Figure 3.12: Variable Data Prototype**

5

34 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to sender-receiver communication at VFB level. *Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-32-2)*, *[TDEventVfbPort](#page-32-3)*, *[Timing](#page-105-0)*

dataElement [VariableDataPrototype](#page-109-0) 0..1 ref The referenced VariableDataPrototype

+port 0..1

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-32-2)*, *[TimingDescription](#page-105-0)*, *[Timing](#page-105-1)*

*Class* **TDEventVfbReference**

referenced TDEventVfb

*[\(RS\\_TIMEX\\_00001\)](#page-11-1)*

*[DescriptionEvent](#page-105-1) Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

*Attribute Type Mult. Kind Note*

TDEventVariableDataPrototype + tdEventVariableDataPrototypeType: TDEventVariableDataPrototypeTypeEnum [0..1]

> AutosarDataPrototype VariableDataPrototype

Events::TDEventVfb::VariableDataPrototype

*[Description](#page-105-0)*, *[TimingDescriptionEvent](#page-105-1)*

*Attribute Type Mult. Kind Note*

+dataElement 0..1

*Class* **TDEventVariableDataPrototype**

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

TimingDescriptionEvent TDEventVfb

Platform

AUTOSAR AP R22-11

«enumeration» TDEventVariableDataPrototypeTypeEnum

 variableDataPrototypeSent variableDataPrototypeReceived

AtpPrototype PortPrototype

«enumeration» TDEventOperationTypeEnum

 operationCalled operationCallReceived operationCallResponseSent operationCallResponseReceived

AtpPrototype PortPrototype

4

**Table 3.9: TDEventVariableDataPrototype**

available in the related communication buffer (of the RTE) for the receiving SWC.

**Table 3.10: TDEventVariableDataPrototypeTypeEnum**

<span id="page-34-0"></span>**[TPS\_TIMEX\_00084]**{DRAFT} **[TDEventOperation](#page-35-1) specifies events observable at client/server ports.** dThe element [TDEventOperation](#page-35-1) is used to specify events, namely the invocation of operations and their completion, observable at required and

TDEventVfbPort AtpBlueprintable

+port 0..1

**Figure 3.13: Operation**

35 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventVariableDataPrototype

Events::TDEventVfb::VariableDataPrototype

*Aggregated by* [TDEventVariableDataPrototype.](#page-33-1)[tdEventVariableDataPrototypeType](#page-34-2)

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

provided client/server ports.c*[\(RS\\_TIMEX\\_00001\)](#page-11-1)*

TimingDescriptionEvent TDEventVfb

TDEventOperation + tdEventOperationType: TDEventOperationTypeEnum [0..1]

> ClientServerOperation + fireAndForget: Boolean [0..1]

+operation 0..1

AtpStructureElement Identifiable

<span id="page-34-1"></span>0..1 attr The specific type of this timing event.

A point in time where the referenced variable data prototype has been successfully transmitted and is

A point in time where the referenced variable data prototype has been successfully sent out by the sending SWC, so that it is available in the related communication buffer (of the RTE) for transmission.

*Class* **TDEventVariableDataPrototype**

*Literal Description*

[TDEventVariableData](#page-34-1) [PrototypeTypeEnum](#page-34-1)

*Enumeration* **TDEventVariableDataPrototypeTypeEnum**

<span id="page-34-2"></span>tdEventVariable DataPrototype Type

variableData PrototypeReceived

variableData PrototypeSent Platform

*Class* **TDEventOperation**

tdEvent OperationType

operationCall Received

operationCall ResponseReceived

operationCall ResponseSent <span id="page-35-1"></span>Events::TDEventVfb::Operation

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

*Enumeration* **TDEventOperationTypeEnum**

<span id="page-35-3"></span>[Enum](#page-35-2)

*Literal Description*

*[Description](#page-105-0)*, *[TimingDescriptionEvent](#page-105-1)*

Events::TDEventVfb::Operation

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

and has sent out a response. **Tags:**atp.EnumerationLiteralIndex=3

and provided mode ports.c*[\(RS\\_TIMEX\\_00001\)](#page-11-1)*

operation [ClientServerOperation](#page-94-0) 0..1 ref The referenced operation.

*Note* This is used to describe the specific event type of a TDEventOperation.

operationCalled A point in time where the referenced operation is called by the client SWC.

*Attribute Type Mult. Kind Note*

[TDEventOperationType](#page-35-2)

*Aggregated by* [TDEventOperation.](#page-35-1)[tdEventOperationType](#page-35-3)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to client-server communication at VFB level.

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-32-2)*, *[TDEventVfbPort](#page-32-3)*, *[Timing](#page-105-0)*

<span id="page-35-2"></span>**Table 3.11: TDEventOperation**

A point in time where the call of the referenced operation is received by the server SWC.

**Table 3.12: TDEventOperationTypeEnum**

<span id="page-35-0"></span>**[TPS\_TIMEX\_00085]**{DRAFT} **[TDEventModeDeclaration](#page-36-0) specifies events observable at mode ports.** dThe element [TDEventModeDeclaration](#page-36-0) is used to specify events, namely initiation and propagation of mode changes, observable at required

36 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

A point in time where the client SWC has received the response of the referenced operation call.

A point in time where the server SWC has terminated with the execution of the referenced operation,

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

0..1 attr The specific type of this timing event.

Platform

AtpPrototype PortPrototype

«enumeration» TDEventModeDeclarationTypeEnum modeDeclarationSwitchInitiated modeDeclarationSwitchCompleted

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the referenced ModeDeclaration.

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the referenced ModeDeclaration.

0..1 ref The referenced mode declaration group prototype.

0..1 attr The specific type of this timing event.

TDEventVfbPort AtpBlueprintable

+port

0..1

TimingDescriptionEvent TDEventVfb

TDEventModeDeclaration + tdEventModeDeclarationType: TDEventModeDeclarationTypeEnum [0..1]

<span id="page-36-0"></span>**Figure 3.14: Mode Declaration**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to mode switch communication at VFB level.

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-32-2)*, *[TDEventVfbPort](#page-32-3)*, *[Timing](#page-105-0)*

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

**Table 3.13: TDEventModeDeclaration**

37 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

AtpPrototype

ModeDeclarationGroupPrototype

Events::TDEventVfb::ModeDeclaration

*[Description](#page-105-0)*, *[TimingDescriptionEvent](#page-105-1)*

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

Prototype

<span id="page-36-1"></span>[TDEventMode](#page-37-2) [DeclarationTypeEnum](#page-37-2)

+modeDeclaration 0..1

*Class* **TDEventModeDeclaration**

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

entryMode Declaration

exitMode Declaration

mode Declaration

tdEventMode DeclarationType Platform

«enumeration» TDEventTriggerTypeEnum

 triggerReleased triggerActivated

AtpPrototype PortPrototype

*Enumeration* **TDEventModeDeclarationTypeEnum**

completed.

initiated.

*Literal Description*

modeDeclaration SwitchCompleted

modeDeclaration SwitchInitiated

*[\(RS\\_TIMEX\\_00001\)](#page-11-1)*

*Class* **TDEventTrigger**

<span id="page-37-2"></span>Events::TDEventVfb::ModeDeclaration

*Aggregated by* [TDEventModeDeclaration](#page-36-0)[.tdEventModeDeclarationType](#page-36-1)

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

TimingDescriptionEvent TDEventVfb

TDEventTrigger + tdEventTriggerType: TDEventTriggerTypeEnum [0..1]

> AtpStructureElement Identifiable

*Note* This is used to describe timing events related to triggers at VFB level.

Trigger

Events::TDEventVfb::Trigger

*[Description](#page-105-0)*, *[TimingDescriptionEvent](#page-105-1)*

+trigger 0..1

*Note* This is used to describe the specific event type of a TDEventModeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

**Table 3.14: TDEventModeDeclarationTypeEnum**

<span id="page-37-0"></span>**[TPS\_TIMEX\_00090]**{DRAFT} **[TDEventTrigger](#page-37-1) specifies events observable at trigger ports** dThe element [TDEventTrigger](#page-37-1) is used to specify events, namely the activation and release of triggers, observable at required and provided trigger ports.c

TDEventVfbPort AtpBlueprintable

<span id="page-37-1"></span>**Figure 3.15: Trigger**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-32-2)*, *[TDEventVfbPort](#page-32-3)*, *[Timing](#page-105-0)*

5

38 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

+port

0..1

Platform

4

trigger Trigger 0..1 ref The trigger which is provided (released) or required

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

triggerActivated A point in time where the referenced trigger has been successfully released and is activating

triggerReleased A point in time where the referenced trigger has been successfully released by the emitting SW-C.

**Table 3.16: TDEventTriggerTypeEnum**

<span id="page-38-1"></span>**[TPS\_TIMEX\_00058]**{DRAFT} **Purpose of [TDEventServiceInstance](#page-39-0)** dThe element [TDEventServiceInstance](#page-39-0) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the Service view.c

39 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Events related to the adaptive service can be used during the specification of:

<span id="page-38-2"></span>**Table 3.15: TDEventTrigger**

0..1 attr The specific type of this timing event.

(activate) in the given context.

*Class* **TDEventTrigger**

*Literal Description*

<span id="page-38-3"></span>tdEventTrigger Type

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

[Enum](#page-38-2)

*Enumeration* **TDEventTriggerTypeEnum**

<span id="page-38-0"></span>**3.5.2.2 TDEventServiceInstance**

*[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00024\)](#page-12-0)*

• [VfbTiming](#page-18-3) [3.1.1](#page-16-0)

• [SystemTiming](#page-20-3) [3.1.3](#page-19-0)

• [ServiceTiming](#page-20-4) [3.1.4](#page-20-0)

*Aggregated by* [TDEventTrigger.](#page-37-1)[tdEventTriggerType](#page-38-3)

[TDEventTriggerType](#page-38-2)

*Attribute Type Mult. Kind Note*

Events::TDEventVfb::Trigger

*Note* This is used to describe the specific event type of a TDEventTrigger.

runnable entities of the receiving SW-C. **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

Platform

+portPrototype 0..1

«atpUriDef»

«instanceRef,atpUriDef»

+processDesign

0..1

PortInterface

AtpStructureElement Identifiable

ClientServerOperation + fireAndForget: Boolean [0..1]

> «atpVariation,atpSplitable» +method 0..\*

+method 0..1

UploadablePackageElement

ServiceInstanceToPortPrototypeMapping

TimingDescriptionEvent TDEventServiceInstance

ServiceInterface

«atpVariation,atpSplitable» +field 0..\*

«atpUriDef»

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription

<span id="page-39-0"></span>**Figure 3.16: Adaptive Service events**

*Note* This is the abstract parent class to describe specific timing description event types for service-oriented

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-105-0)*, *[TimingDescriptionEvent](#page-105-1) Subclasses* [TDEventServiceInstanceDiscovery,](#page-45-1) [TDEventServiceInstanceEvent,](#page-40-1) [TDEventServiceInstanceField,](#page-42-0) [TD](#page-44-0)

5

40 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

+serviceInterface 0..1

TDEventServiceInstanceEvent TDEventServiceInstanceField TDEventServiceInstanceMethod

+serviceInstanceToPortPrototypeMapping 0..1

+serviceInstance

0..1

AutosarDataPrototype Field + hasGetter: Boolean [0..1] + hasNotifier: Boolean [0..1] + hasSetter: Boolean [0..1]

UploadablePackageElement AdaptivePlatformServiceInstance

> + majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger [0..1]

*Class TDEventServiceInstance* (abstract)

communication. **Tags:**atp.Status=draft

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

Events::TDEventServiceInstance

[EventServiceInstanceMethod](#page-44-0)

*Attribute Type Mult. Kind Note*

«atpVariation,atpSplitable» +event 0..\*

AutosarDataPrototype VariableDataPrototype

+event 0..1 +field 0..1

UploadablePackageElement ServiceInterfaceDeployment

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

**Tags:**atp.Status=draft

4

**Table 3.17: TDEventServiceInstance**

<span id="page-40-0"></span>**[TPS\_TIMEX\_00059]**{DRAFT} **Purpose of [TDEventServiceInstanceEvent](#page-40-1)** dThe element [TDEventServiceInstanceEvent](#page-40-1) is used to describe the occurrences of an event which are observed at a specific location in the Service view.c*[\(RS\\_TIMEX\\_-](#page-11-1)*

+serviceInstanceToPortPrototypeMapping

*Class TDEventServiceInstance* (abstract)

*[00001,](#page-11-1) [RS\\_TIMEX\\_00024\)](#page-12-0)*

ServiceInstanceToPort PrototypeMapping

> TimingDescriptionEvent TDEventServiceInstance

TDEventServiceInstanceEvent + tdEventServiceInstanceEventType: TDEventServiceInstanceEventTypeEnum

> AutosarDataPrototype VariableDataPrototype

+event 0..1

ServiceInterface + majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger [0..1]

*[Description](#page-105-0)*, *[TimingDescriptionEvent](#page-105-1)*

*Attribute Type Mult. Kind Note*

«atpVariation,atpSplitable»

*Class* **TDEventServiceInstanceEvent**

**Tags:**atp.Status=draft

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

+event 0..\*

PortInterface

<span id="page-40-1"></span>**Figure 3.17: Adaptive Service Event**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceEvent *Note* This is used to describe timing description events related to events of a service.

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventServiceInstance](#page-39-0)*, *[Timing](#page-105-0)*

5

41 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Tags:**atp.Status=draft

event [VariableDataPrototype](#page-109-0) 0..1 ref The event provided by the service.

serviceInstance ToPortPrototype Mapping

Platform

AUTOSAR AP R22-11

«enumeration» TDEventServiceInstanceEventTypeEnum

UploadablePackageElement

ServiceInstanceToPortPrototypeMapping

 adaptiveEventReceived adaptiveEventSent

4

**Table 3.18: TDEventServiceInstanceEvent**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceEvent *Note* This is used to describe the specific event type of a TDEventServiceInstanceEvent.

adaptiveEventSent A point in time where an event provided by a service is sent through the service port of the service

**Table 3.19: TDEventServiceInstanceEventTypeEnum**

<span id="page-41-0"></span>**[TPS\_TIMEX\_00060]**{DRAFT} **Purpose of [TDEventServiceInstanceField](#page-42-0)** dThe element [TDEventServiceInstanceField](#page-42-0) is used to describe the occurrences of an event which are observed at a specific location in the Service view.c*[\(RS\\_TIMEX\\_-](#page-11-1)*

42 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-41-1"></span>1 attr The specific type of this timing event. **Tags:**atp.Status=draft

A point in time where an event required by a service subscriber is received through the service port of

*Class* **TDEventServiceInstanceEvent**

[Enum](#page-41-1)

*Literal Description*

*[00001,](#page-11-1) [RS\\_TIMEX\\_00024\)](#page-12-0)*

[TDEventService](#page-41-1) [InstanceEventType](#page-41-1)

*Enumeration* **TDEventServiceInstanceEventTypeEnum**

**Tags:**atp.Status=draft

the service subscriber.

atp.Status=draft

atp.Status=draft

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=0

**Tags:**

provider. **Tags:**

*Aggregated by* [TDEventServiceInstanceEvent](#page-40-1)[.tdEventServiceInstanceEventType](#page-41-2)

<span id="page-41-2"></span>tdEventService InstanceEvent Type

adaptiveEvent Received

Platform

0..1

+serviceInstanceToPortPrototypeMapping

TDEventServiceInstanceField

+field 0..1

AutosarDataPrototype Field + hasGetter: Boolean [0..1] + hasNotifier: Boolean [0..1] + hasSetter: Boolean [0..1]

ServiceInterface + majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger [0..1]

*Class* **TDEventServiceInstanceField**

**Tags:**atp.Status=draft

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

[TDEventService](#page-42-1) [InstanceFieldTypeEnum](#page-42-1)

<span id="page-42-2"></span>tdEventService InstanceField Type

*[Description](#page-105-0)*, *[TimingDescriptionEvent](#page-105-1)*

*Attribute Type Mult. Kind Note*

*Enumeration* **TDEventServiceInstanceFieldTypeEnum**

**Tags:**atp.Status=draft

*Aggregated by* [TDEventServiceInstanceField](#page-42-0)[.tdEventServiceInstanceFieldType](#page-42-2)

«atpVariation,atpSplitable» +field 0..\*

PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceField *Note* This is used to describe timing description events related to fields of a service.

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventServiceInstance](#page-39-0)*, *[Timing](#page-105-0)*

**Table 3.20: TDEventServiceInstanceField**

<span id="page-42-1"></span>5

43 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceField *Note* This is used to describe the specific event type of a TDEventServiceInstanceField.

**Tags:**atp.Status=draft

1 attr The specific type of this timing event. **Tags:**atp.Status=draft

field Field 0..1 ref The field provided by the service.

<span id="page-42-0"></span>**Figure 3.18: Adaptive Service Field**

TimingDescriptionEvent TDEventServiceInstance

+ tdEventServiceInstanceFieldType: TDEventServiceInstanceFieldTypeEnum

Platform

AUTOSAR AP R22-11

UploadablePackageElement

«enumeration» TDEventServiceInstanceFieldTypeEnum adaptiveFieldNotificationSent adaptiveFieldNotificationReceived adaptiveFieldGetterCalled adaptiveFieldGetterCompleted adaptiveFieldSetterCalled adaptiveFieldSetterCompleted

ServiceInstanceToPortPrototypeMapping

4

A point in time where a field getter of a service is called by a service subscriber through the service

A point in time where a field getter of a service is completed and the result of the field getter is

A point in time where a field notification required by a service subscriber is received through the

A point in time where a field notification provided by a service is sent through the service port of the

A point in time where a field setter of a service is called by a service subscriber through the service

A point in time where a field setter of a service is completed and the result of the field setter is

**Table 3.21: TDEventServiceInstanceFieldTypeEnum**

<span id="page-43-0"></span>**[TPS\_TIMEX\_00061]**{DRAFT} **Purpose of [TDEventServiceInstanceMethod](#page-44-0)** dThe element [TDEventServiceInstanceMethod](#page-44-0) is used to describe the occurrences of an event which are observed at a specific location in the Service view.c

44 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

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

*[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00024\)](#page-12-0)*

port of the service subscriber.

atp.EnumerationLiteralIndex=2

atp.EnumerationLiteralIndex=3

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=0

port of the service subscriber.

atp.EnumerationLiteralIndex=4

atp.EnumerationLiteralIndex=5

service port of the service subscriber.

received through the service subscriber's service port.

received through the service subscriber's service port.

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

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

[TDEventService](#page-44-1) [InstanceMethodType](#page-44-1)

[Enum](#page-44-1)

tdEventService InstanceMethod

<span id="page-44-2"></span>Type

**Tags:**atp.Status=draft

*[Description](#page-105-0)*, *[TimingDescriptionEvent](#page-105-1)*

*Attribute Type Mult. Kind Note*

*Enumeration* **TDEventServiceInstanceMethodTypeEnum**

**Tags:**atp.Status=draft

*Aggregated by* [TDEventServiceInstanceMethod](#page-44-0)[.tdEventServiceInstanceMethodType](#page-44-2)

«atpVariation,atpSplitable»

+method 0..\*

AtpStructureElement Identifiable

PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceMethod *Note* This is used to describe timing description events related to methods of a service.

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventServiceInstance](#page-39-0)*, *[Timing](#page-105-0)*

**Table 3.22: TDEventServiceInstanceMethod**

5

45 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceMethod *Note* This is used to describe the specific event type of a TDEventServiceInstanceMethod.

<span id="page-44-1"></span>**Tags:**atp.Status=draft

1 attr The specific type of this timing event. **Tags:**atp.Status=draft

method [ClientServerOperation](#page-94-0) 0..1 ref The method provided by the service.

<span id="page-44-0"></span>**Figure 3.19: Adaptive Service Method**

TimingDescriptionEvent TDEventServiceInstance

Platform

AUTOSAR AP R22-11

UploadablePackageElement

«enumeration» TDEventServiceInstanceMethodTypeEnum

ServiceInstanceToPortPrototypeMapping

 adaptiveMethodCalled adaptiveMethodCallReceived adaptiveMethodResponseSent adaptiveMethodResponseReceived

4

A point in time where a method of a service is called through the service subscriber's service port.

A point in time where a method call of a service is received through the service provider's service port.

A point in time where a response of a method call of a service is received through the service

A point in time where a response of a method call of a service is sent through the service provider's

0..1

**Table 3.23: TDEventServiceInstanceMethodTypeEnum**

<span id="page-45-0"></span>**[TPS\_TIMEX\_00062]**{DRAFT} **Purpose of [TDEventServiceInstanceDiscovery](#page-45-1)** dThe element [TDEventServiceInstanceDiscovery](#page-45-1) is used to describe the occurrences of an event which are observed at a specific location in the Service view.c

+serviceInstanceToPortPrototypeMapping

**Figure 3.20: Adaptive Service Discovery**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceService

*Note* This is used to describe timing description events related to different phases of service discovery.

<span id="page-45-1"></span>5

46 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Enumeration* **TDEventServiceInstanceMethodTypeEnum**

atp.EnumerationLiteralIndex=0

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=3

atp.EnumerationLiteralIndex=2

subscribers's service port.

*Literal Description*

**Tags:**

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

atp.Status=draft

atp.Status=draft

*[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00024\)](#page-12-0)*

*Class* **TDEventServiceInstanceDiscovery**

**Tags:**atp.Status=draft

TDEventServiceInstanceDiscovery + tdEventServiceInstanceDiscoveryType: TDEventServiceInstanceDiscoveryTypeEnum

TimingDescriptionEvent TDEventServiceInstance

service port. **Tags:**

adaptiveMethod Called

adaptiveMethodCall

adaptiveMethod ResponseReceived

adaptiveMethod ResponseSent

Received

Platform

AUTOSAR AP R22-11

UploadablePackageElement

«enumeration» TDEventServiceInstanceDiscoveryTypeEnum

ServiceInstanceToPortPrototypeMapping

 adaptiveServiceOfferStarted adaptiveServiceOfferCompleted adaptiveServiceFindStarted adaptiveServiceFindCompleted adaptiveServiceStopSubscriptionStarted adaptiveServiceStopSubscriptionCompleted adaptiveServiceSubscriptionStarted adaptiveServiceSubscriptionCompleted adaptiveServiceSubscriptionAcknowledgeCompleted adaptiveServiceSubscriptionAcknowledgeStarted

4

**Table 3.24: TDEventServiceInstanceDiscovery**

A point in time where a service subscriber completes to find a needed service.

A point in time where a service subscriber starts to find a needed service.

A point in time where a service provider completes to offer a needed service.

A point in time where a service provider starts to offer a needed service.

A point in time where a service subscriber completes to stop subscribing to a needed service.

A point in time where a service subscriber starts to stop subscribing to a needed service.

A point in time where a service provider completes to acknowledge subscription to a needed service.

A point in time where a service provider starts to acknowledge subscription to a needed service.

5

47 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-46-0"></span>1 attr The specific type of this timing event. **Tags:**atp.Status=draft

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TDEventServiceInstance](#page-39-0)*, *[Timing](#page-105-0)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Timing::TimingDescription::TimingDescription Events::TDEventServiceInstance::TDEventServiceInstanceService *Note* This is used to describe the specific event type of a TDEventServiceInstanceDiscovery.

*Aggregated by* [TDEventServiceInstanceDiscovery.](#page-45-1)[tdEventServiceInstanceDiscoveryType](#page-46-1)

*Class* **TDEventServiceInstanceDiscovery**

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

[TDEventService](#page-46-0) [InstanceDiscoveryType](#page-46-0)

<span id="page-46-1"></span>[Enum](#page-46-0)

*Literal Description*

**Tags:**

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

atp.Status=draft

tdEventService Instance DiscoveryType

adaptiveService FindCompleted

adaptiveService FindStarted

adaptiveService OfferCompleted

adaptiveService OfferStarted

adaptiveService StopSubscription Completed

adaptiveService StopSubscription Started

adaptiveService Subscription Acknowledge Completed

adaptiveService Subscription Acknowledge Started

*[Description](#page-105-0)*, *[TimingDescriptionEvent](#page-105-1)*

*Attribute Type Mult. Kind Note*

*Enumeration* **TDEventServiceInstanceDiscoveryTypeEnum**

**Tags:**atp.Status=draft

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=0

atp.EnumerationLiteralIndex=3

atp.EnumerationLiteralIndex=2

atp.EnumerationLiteralIndex=9

atp.EnumerationLiteralIndex=8

atp.EnumerationLiteralIndex=7

atp.EnumerationLiteralIndex=6

Platform

TDEventOccurrenceExpression

«atpMixedString» TDEventOccurrenceExpressionFormula

+formula 0..1

FormulaExpression

4

A point in time where a service subscriber completes to subscribe to a needed service.

A point in time where a service subscriber starts to subscribe to a needed service.

**Table 3.25: TDEventServiceInstanceDiscoveryTypeEnum**

<span id="page-47-1"></span>**[TPS\_TIMEX\_00086]**{DRAFT} **Purpose of [TDEventComplex](#page-48-2)** dThe element [TDE](#page-48-2)[ventComplex](#page-48-2) is used to specify relationships between occurrences of events.c*[\(RS\\_-](#page-11-1)*

**Figure 3.21: Complex timing event**

48 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Enumeration* **TDEventServiceInstanceDiscoveryTypeEnum**

atp.EnumerationLiteralIndex=5

atp.EnumerationLiteralIndex=4

Complex timing events can be used during the specification of:

+occurrenceExpression

0..1

**Tags:**

**Tags:**

<span id="page-47-0"></span>**3.5.2.3 TDEventComplex**

• [VfbTiming](#page-18-3) [3.1.1](#page-16-0)

• [SystemTiming](#page-20-3) [3.1.3](#page-19-0)

TDEventComplex

TimingDescription TimingDescriptionEvent

+event 0..1

{subsets atpReference}

atp.Status=draft

atp.Status=draft

adaptiveService Subscription Completed

adaptiveService SubscriptionStarted

*[TIMEX\\_00001\)](#page-11-1)*

Platform

*Class* **TDEventComplex**

the following section.

<span id="page-48-0"></span>**3.5.2.4 TDEventSLLET**

• [VfbTiming](#page-18-3) [3.1.1](#page-16-0)

• [ExecutableTiming](#page-18-4) [3.1.2](#page-18-0)

• [SystemTiming](#page-20-3) [3.1.3](#page-19-0)

• [MachineTiming](#page-21-3) [3.1.5](#page-21-0)

Events::TDEventComplex *Note* This is used to describe complex timing events.

*Attribute Type Mult. Kind Note* – – – – –

SL-LET timing events can be used during the specification of:

[TPS\_TIMEX\_00120] and [TPS\_TIMEX\_00124] apply.

means to overcome the limitations of atomic events.

timing event for the following cases:

data or operation arguments.

<span id="page-48-1"></span>**3.5.2.5 Occurrence Expression Language for Timing Events**

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

or is described formally by the associated TDEventOccurrenceExpression.

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-105-0)*, *[TimingDescriptionEvent](#page-105-1)*

**Table 3.26: TDEventComplex**

A complex timing event is a special observable event. In comparison to the "atomic" events described above a complex event does not contain information about the context it references, like [VariableDataPrototype](#page-109-0) in [TDEventVariableDataPro](#page-33-1)[totype](#page-33-1). Instead, a complex event uses the occurrence expression to specify the context with regard to occurrences of [TimingDescriptionEvent](#page-105-1)s as describe in

For the remaining aspects, please refer to [\[8\]](#page-5-7) chapter "TDEventSLLET". Specifically

The [TimingDescriptionEvent](#page-105-1)s mentioned in the previous sections allow to specify observable events with a well-defined context. However, sometimes the context information of the events is not sufficient, because additional conditions, like a value filter or additional stimuli, influence the occurrence. Thus, the occurrence expression provides

The occurrence expression provides the ability to refine the context specification of a

**Content Filter** filters occurrences of an atomic event based on the *value* of exchanged

49 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-48-2"></span>The context of a complex timing event either is described informally, e.g. using the documentation block,

Platform

**Complex Event** combines any number of atomic and complex event to specify a new

+variable 0..\*

+argument 0..\*

> +mode 0..\*

+formula 0..1

<span id="page-49-1"></span>**Figure 3.22: The occurrence expression**

As shown in Figure [3.22,](#page-49-1) each [TimingDescriptionEvent](#page-105-1) aggregates a [TDE](#page-52-0)[ventOccurrenceExpression](#page-52-0) as optional parameter. A [TDEventOccurrenceEx](#page-52-0)[pression](#page-52-0) is a container for all information required to formulate the expression. The expression itself is defined via [TDEventOccurrenceExpressionFormula](#page-53-0) which is derived from [FormulaExpression](#page-97-1) (see Generic Structure Template [\[7\]](#page-5-6)). The [TDE](#page-53-0)[ventOccurrenceExpressionFormula](#page-53-0) uses the capabilities of the [FormulaEx-](#page-97-1)

• The function *TIMEX\_value*, which requires as operand either a reference to an [AutosarVariableInstance](#page-53-1) or a reference to an [AutosarOperationArgu](#page-53-2)[mentInstance](#page-53-2) whose value shall be evaluated. The return type of this function

• The function *TIMEX\_occurs*, which requires as operand a reference to the [Tim](#page-105-1)[ingDescriptionEvent](#page-105-1) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-94-1). It returns TRUE if the referenced timing event occurs

• The function *TIMEX\_hasOccurred*, which requires as operand a reference to the [TimingDescriptionEvent](#page-105-1) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-94-1). It returns TRUE if the referenced timing event has occurred *at least once* before or at the same point in time the expression is

50 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[pression](#page-97-1) and adds the following functions to the expression language:

is [Numerical](#page-100-2) (see constraint [\[constr\\_4591\]](#page-50-0)).

at the point in time the expression is evaluated.

TDEventOccurrenceExpression

timing event.

TimingDescription TimingDescriptionEvent

> {subsets atpReference}

evaluated.

+event 0..1

<span id="page-49-0"></span>**3.5.2.5.1 Specifying an Occurrence Expression**

0..1

+occurrenceExpression

Platform

FormulaExpression

«atpMixedString» TDEventOccurrenceExpressionFormula

Identifiable

+variable 0..1 {subsets atpReference}

> +argument 0..1 {subsets atpReference}

Identifiable

Identifiable

AutosarVariableInstance

AutosarOperationArgumentInstance

TimingModeInstance

+mode 0..1

• The function *TIMEX\_timeSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-105-1) whose occurrence shall be evaluated. The return type of this function is [Float](#page-97-2) and the unit is seconds. It returns the time difference between the point in time of the last occurrence of the refer-

• The function *TIMEX\_angleSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-105-1) whose occurrence shall be evaluated. The return type of this function is [Float](#page-97-2) and the unit is degree. It returns the angle of the crank shaft between the point in time of the last occurrence of

• The function *TIMEX\_modeActive* queries the [TimingModeInstance](#page-108-0) specified as argument. The return type of this function is [Boolean](#page-94-1). It returns TRUE if the specified mode declaration is *active* at the point in time the expression is

The starting point of the time interval considered by the TIMEX functions is the point in

All operands required by the functions are references to model elements. Thus, [TDEventOccurrenceExpressionFormula](#page-53-0) requires references to the respective elements of type [TimingDescriptionEvent](#page-105-1), [AutosarVariableInstance](#page-53-1), [Au](#page-53-2)[tosarOperationArgumentInstance](#page-53-2). Due to the atpMixedString nature of the [TDEventOccurrenceExpressionFormula](#page-53-0) several references can be used within

<span id="page-50-2"></span>**[constr\_4569]**{DRAFT} **Restricted usage of functions** dThe functions *TIMEX\_occurs*, *TIMEX\_hasOccurred*, *TIMEX\_timeSinceLastOccurrence*, *TIMEX\_angleSinceLastOccurrence*, and *TIMEX\_modeActive* can only be used for occurrence expressions, which are applied to events of type [TDEventComplex](#page-48-2).c*()*

<span id="page-50-1"></span>**[constr\_4570]**{DRAFT} **Application rule for the occurrence expression in [TDE](#page-48-2)[ventComplex](#page-48-2)** dThe occurrence expression shall be specified such that it describes an *event* rather than a state. As a consequence the occurrence expression shall ensure that a complex timing event *could* only occur at the occurrence time of one of the

<span id="page-50-3"></span>**[constr\_4571]**{DRAFT} **Use references only as function operands** dThe references to model elements (e.g. the *timing event* reference targeting [TimingDescription-](#page-105-1)[Event](#page-105-1)) do have specific semantics. The usage of these references within the expres-

<span id="page-50-0"></span>**[constr\_4591]**{DRAFT} **Use only Numericals in [TDEventOccurrenceExpression](#page-52-0)** dThe target data prototype of the instance references of [variable](#page-52-1) and [argument](#page-52-2)

The example given below shows how to combine the functions introduced above in

51 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Figure [3.23](#page-51-0) sketches the AUTOSAR software component model of this example.

sion is *only* allowed as operand of the functions mentioned above.c*()*

order to specify an occurrence expression for a complex event called *EC*.

the referenced event and the point in time the expression is evaluated.

enced event and the point in time the expression is evaluated.

evaluated, otherwise it returns FALSE.

referenced [TimingDescriptionEvent](#page-105-1)s.c*()*

the occurrence expression.

shall be [Numerical](#page-100-2).c*()*

time the measurement of the event occurrences has been started.

Platform

A software component named *Swc1* has a required port, called *RequiredPort*, and a provided port, called *ProvidedPort*. Both ports are sender-receiver ports. The senderreceiver port interface of the required port is called *SenderReceiverInterface1*, and consists of three data elements: The first data element is called *DE1*, the second data element is called *DE2*, and the third data element is called *DE3*. Note, that alternatively it would be also possible to define three required sender-receiver ports and the port

<span id="page-51-0"></span>**Figure 3.23: The SWC used by the Occurrence Expression Example**

Since the timing is described for a software component in the Virtual Functional Bus view, the [VfbTiming](#page-18-3) is used for specifying the corresponding timing model, namely the Virtual Functional Bus Timing View. And this timing model shall only contain timing description events related to the Virtual Functional Bus as described in section [3.5.2.1.](#page-31-0)

**Condition1** Either atomic timing event *E1* or *E2* shall occur. In this example, *E1* and

**Condition2** The value of the [VariableDataPrototype](#page-109-0) called *DE3* shall be greater

**Condition3** The [VariableDataPrototype](#page-109-0)s called *DE1* and *DE2* shall become

The complex event *EC* would be described by the following occurrence expression:

52 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

available at the *required* [PortPrototype](#page-100-0) called *RequiredPort* within a time in-

[PortPrototype](#page-100-0) called *Required Port* of the component called *Swc1*.

*E2* are atomic timing events [TDEventVariableDataPrototype](#page-33-1) which occur when the [VariableDataPrototype](#page-109-0)s called *DE1* and *DE2* are received on

The complex event *EC* occurs when the following conditions are fulfilled:

than 3.

<sup>1</sup> // Condition 1

terval of maximum 0.5 milliseconds.

<sup>2</sup> ( TIMEX\_occurs( /example/expression/E1 )

interface of each of those ports consists of one of the data elements.

Platform

<sup>3</sup> || TIMEX\_occurs( /example/expression/E2 ) )

<sup>5</sup> && TIMEX\_value( /example/expression/EC/DE3 ) > 3

<sup>7</sup> && abs( TIMEX\_timeSinceLastOccurrence( /example/expression/E1 ) - <sup>8</sup> TIMEX\_timeSinceLastOccurrence( /example/expression/E2 ) ) <= 0.0005

**Listing 3.1: Event Occurrence Filter**

Due to the first condition the complex event *EC* can only occur when one of the atomic timing events *E1* or *E2* occurs at the point in time of evaluation. Thus, this expression satisfies the semantics constraint defined in [\[constr\\_4570\]](#page-50-1). Figure [3.26](#page-57-0) shows a

The corresponding AUTOSAR ARXML file fragment for the complex event *EC* has the

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to specify a filter on the occurrences of TimingDescriptionEvents by means of a TDEvent

<span id="page-52-4"></span>mode [TimingModeInstance](#page-108-0) \* aggr An occurrence expression can reference an arbitrary

**Table 3.27: TDEventOccurrenceExpression**

53 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

OccurrenceExpressionFormula. Filter criteria can be variable and argument values, i.e. the timing event only occurs for specific values, as well as the temporal characteristics of the occurrences of arbitrary

\* aggr An occurrence expression can reference an arbitrary

be referenced in the expression.

the occurrence expression.

expression.

0..1 aggr This is the expression formula which is used to describe

\* aggr An occurrence expression can reference an arbitrary

number of OperationArgumentPrototypes in its expression. This association aggregates instance references to OperationArgumentPrototypes which can

number of TimingModeInstances in its expression. This association aggregates instance references to Mode Declaration which can be referenced in the expression.

number of VariableDataPrototypes in its expression. This association aggregates instance references to Variable DataPrototypes which can be referenced in the

<sup>4</sup> // Condition 2

<sup>6</sup> // Condition 3

following appearance:

*Base ARObject*

<span id="page-52-2"></span>argument [AutosarOperation](#page-53-2)

<span id="page-52-3"></span>formula [TDEventOccurrence](#page-53-0)

<span id="page-52-1"></span>variable [AutosarVariable](#page-53-1)

[Instance](#page-53-1)

measurement of the event occurrences.

*Class* **TDEventOccurrenceExpression**

timing events.

[ArgumentInstance](#page-53-2)

[ExpressionFormula](#page-53-0)

*Aggregated by [TimingDescriptionEvent](#page-105-1)*[.occurrenceExpression](#page-106-5) *Attribute Type Mult. Kind Note*

<span id="page-52-0"></span>Events::TDEventOccurrenceExpression

Platform

*Class* <<atpMixedString>> **TDEventOccurrenceExpressionFormula**

Events::TDEventOccurrenceExpression

AUTOSAR Timing Extensions.

*Attribute Type Mult. Kind Note*

one of the following variables:

*Attribute Type Mult. Kind Note*

*Class* **AutosarOperationArgumentInstance**

following arguments:

ServerInterface *Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*

*Base ARObject*, *[FormulaExpression](#page-97-1)*

argument [AutosarOperation](#page-53-2)

variable [AutosarVariable](#page-53-1)

[Instance](#page-53-1)

*Class* **AutosarVariableInstance**

*Aggregated by* [TDEventOccurrenceExpression](#page-52-0)[.formula](#page-52-3)

[ArgumentInstance](#page-53-2)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

timing event occurrences in correlation with specific variable and argument values.

event [TimingDescriptionEvent](#page-105-1) 0..1 ref This is one particular timing description event used in the

**Table 3.28: TDEventOccurrenceExpressionFormula**

mode [TimingModeInstance](#page-108-0) 0..1 ref This is one particular mode used in the expression

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This class represents a reference to a variable instance within AUTOSAR. This way it is possible to

variableInstance DataPrototype 0..1 iref This is the reference to the instanceRef definition.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This class represents a reference to an argument instance. This way it is possible to reference an

5

54 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Events::TDEventOccurrenceExpression::InstanceRefsUsage

*Aggregated by* [TDEventOccurrenceExpression](#page-52-0)[.argument,](#page-52-2) [TimingExtensionResource](#page-108-1)[.timingArgument](#page-108-3)

• an element inside of a composite variable provided via a PortPrototype

**Table 3.29: AutosarVariableInstance**

Events::TDEventOccurrenceExpression::InstanceRefsUsage

• a variable provided via a PortPrototype as whole

*Aggregated by* [TDEventOccurrenceExpression](#page-52-0)[.variable,](#page-52-1) [TimingExtensionResource](#page-108-1)[.timingVariable](#page-108-2)

A TDEventOccurrenceExpressionFormula provides the means to express the temporal characteristics of

0..1 ref This is one particular argument value used in the

<span id="page-53-1"></span>0..1 ref This is one particular variable value used in the expression formula.

**InstanceRef implemented by:**VariableInComponent

expression formula.

expression formula.

formula.

reference a variable instance in the occurrence expression formula. The variable instance can target to

<span id="page-53-2"></span>InstanceRef

argument instance in the occurrence expression formula. The argument instance can target to one of the

• an element inside of a composite argument used in an operation of a PortPrototype with Client

• a whole argument used in an operation of a PortPrototype with ClientServerInterface

The formal definition of the extended functions (ExtUnaryFunctions) is described in detail in the

*Note* This is an extension of the FormulaExpression for the AUTOSAR Timing Extensions.

<span id="page-53-0"></span>Platform

**InstanceRef implemented by:**OperationArgumentIn

«isOfType» +type

«atpDerived» +base 1 {redefines atpBase}

0..1 {redefines atpType}

+contextPortPrototype

1 {subsets atpContextElement}

4

**Table 3.30: AutosarOperationArgumentInstance**

AtpInstanceRef

{ordered, subsets atpContextElement}

+contextComponent 0..\*

DataPrototype 0..1 iref This is the reference to the instanceRef definition.

AtpPrototype SwComponentPrototype

VariableDataPrototype

**Figure 3.24: The required context information to reference a variable instance within**

55 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

0..1 {subsets atpContextElement}

ComponentInstanceRef

*Class* **AutosarOperationArgumentInstance**

AutosarVariableInstance

Identifiable

VariableInComponentInstanceRef

AutosarDataPrototype ApplicationCompositeElementDataPrototype

+contextDataPrototype

0..\* {ordered, subsets atpContextElement}

+rootVariableDataPrototype

AtpPrototype

DataPrototype

1 {redefines atpTarget}

+variableInstance 0..1

+targetDataProtoype

**AUTOSAR.**

operation Argument Instance

Platform

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

AtpBlueprintable AtpPrototype PortPrototype

+port 0..\*

«atpVariation,atpSplitable»

«isOfType»

+contextPortPrototype

0..\* {ordered}

1 {subsets atpContextElement}

0..1 {redefines atpType}

+contextOperation 1 {subsets atpContextElement}

+type

Identifiable

OperationArgumentInComponentInstanceRef

AutosarDataPrototype ApplicationCompositeElementDataPrototype

+contextDataPrototype

<span id="page-55-0"></span>**3.5.2.6 Occurrence Expression Language Syntax**

<span id="page-55-1"></span>**3.5.2.6.1 Interpreting an Occurrence Expression**

AtpPrototype

DataPrototype

1 {redefines atpTarget}

0..1

+operationArgumentInstance

+targetDataPrototype

**stance within AUTOSAR.**

functions and references.

AutosarOperationArgumentInstance AtpPrototype

SwComponentPrototype

{ordered, subsets atpContextElement}

AtpInstanceRef

ArgumentDataPrototype

0..1 {subsets atpContextElement}

+rootArgumentDataPrototype

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

**Figure 3.25: The required context information to reference an operation argument in-**

The occurrence expression language is based on the syntax of the formula language defined in the Generic Structure Template [\[7\]](#page-5-6). It extends the language by additional functions and additional references to model elements. In the following, the implications of the extensions to the syntax are presented based on the grammar definition.

Note: The grammar defined for the formula language is not part of the listing below. It presents only the timing specific extensions of the formula language and the enhanced

Based on the specification mechanism described in the previous sections it is possible to use the occurrence expression formula to refine the timing specification to the intended precision. This section describes how such an occurrence expression has to [b](#page-105-1)e interpreted. The duty of the interpreter is to determine the occurrences of the [Tim-](#page-105-1)

56 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

+ direction: ArgumentDirectionEnum [0..1]

0..\* {ordered, subsets atpContextElement}

+contextComponent 0..\*

Platform

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

AtpBlueprintable AtpPrototype PortPrototype

«atpVariation,atpSplitable» +port 0..\*

> AtpStructureElement Identifiable

ClientServerOperation + fireAndForget: Boolean [0..1]

«atpVariation,atpSplitable» +argument

[ingDescriptionEvent](#page-105-1) for which the occurrence expression is defined. This is done in two ways, depending on whether the occurrence expression is used as a content

In this case, the occurrence expression is defined for an atomic event. Only the unary timing function *TIMEX\_value(<reference to argument or variable>)* is allowed to be used for the content filter. On each occurrence of the atomic event the interpreter checks whether the content filter defined by the expression is fulfilled. This is done by

**AutosarVariableInstance** the value of the referenced variable is evaluated at the point

**AutosarOperationArgumentInstance** the value of the referenced argument is evalu-

<span id="page-56-1"></span>**[constr\_4592]**{DRAFT} **Restricted usage of [AutosarVariableInstance](#page-53-1) for Content Filter** dIf a content filter is defined for an atomic event then references to [Au](#page-53-1)[tosarVariableInstance](#page-53-1)s are only allowed if the atomic event is of type [TDEvent-](#page-33-1)[VariableDataPrototype](#page-33-1). Only if such an atomic event occurs, the value of the variables can be evaluated. Thus, also the scope of the atomic event shall be the same as the [AutosarVariableInstance](#page-53-1), meaning that they shall point to the same

<span id="page-56-0"></span>**[constr\_4572]**{DRAFT} **Restricted usage of [AutosarOperationArgumentIn](#page-53-2)[stance](#page-53-2) for Content Filter** dIf a content filter is defined for an atomic event then references to [AutosarOperationArgumentInstance](#page-53-2)s are only allowed if the atomic event is of type [TDEventOperation](#page-35-1). Only if such an atomic event occurs, the value of the operation arguments can be evaluated. Thus, also the scope of the atomic event shall be the same as the [AutosarOperationArgumentInstance](#page-53-2), meaning that they shall point to the same [ClientServerOperation](#page-94-0). Finally, references to an [AutosarOperationArgumentInstance](#page-53-2) with argument direction "out" are only allowed, if the atomic event of type [TDEventOperation](#page-35-1) refers either to the point in time when the operation call response has been sent (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-SENT) or to the point in time when the operation call response has been received (TD-EVENT-OPERATION-TYPE=OPERATION-

In this case, the occurrence expression is defined for a complex event. All features of the occurrence expression language can be used for this expression type. At a specific

57 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

evaluating the function *TIMEX\_value* based on its operand type:

ated at the point in time the atomic event occurs.

filter or as a complex event.

**3.5.2.6.1.1 Interpreting a Content Filter**

in time the atomic event occurs.

[VariableDataPrototype](#page-109-0).c*()*

CALL-RESPONSE-RECEIVED).c*()*

**3.5.2.6.1.2 Interpreting a Complex Event**

Platform

point in time *t*, the interpreter evaluates the expression to determine if the complex

Considering the occurrence expression defined for the example given in Section [3.5.2.5.1,](#page-49-0) the interpreter "implements" a function *EC(t)* which returns TRUE, if the com-

&& abs( TIMEX\_timeSinceLastOccurrence( t, /Example/Expression/E1 ) -

TIMEX\_timeSinceLastOccurrence( t, /Example/Expression/E2 ) ) <= 0.0005

Since the expression satisfies [\[constr\\_4570\]](#page-50-1), it shall only be evaluated at occurrence times of *E1* or *E2*, because only then the complex event *EC* can occur and the expres-

As shown in the sketched trace in Figure [3.26](#page-57-0) the timing description events called *E1* and *E2* occur at different times. On the left hand side of this figure the two events occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E2* occurs. The result of the occurrence expression at this point in time, tevaluate respectively tE2, is TRUE. On the right hand side of this figure the two events do not occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E1* occurs. The result of the occurrence expression at this point in time,

<span id="page-57-0"></span>**Figure 3.26: Trace showing various occurrences of the timing description events** *E1* **and**

Based on the several functions provided by the occurrence expression language, the

58 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

event has occurred.

sion can return TRUE.

tevaluate respectively tE1, is FALSE.

*E2***, as well as the value of the variable** *DE3***.**

interpreter requires the following information from the system:

EC(t) =

plex event EC occurs at time *t*:

( TIMEX\_occurs( t, /Example/Expression/E1 )

|| TIMEX\_occurs( t, /Example/Expression/E2 ) ) && TIMEX\_value( t, /Example/Expression/EC/DE3 ) > 3 Platform

• the value of a referenced [AutosarOperationArgumentInstance](#page-53-2) at time *t*.

• the occurrences of a referenced [TimingDescriptionEvent](#page-105-1) at time *t* and be-

• Model analysis and simulation: In a deterministic system environment, occurrences of [TimingDescriptionEvent](#page-105-1)s can be determined offline, for example the point in time a frame will be transmitted in the static segment of a FlexRay

• Target trace: The required information can be gathered from a running system by recording the points in time a [TimingDescriptionEvent](#page-105-1) has occurred.

• TIMEX\_value(t, <reference to an [AutosarVariableInstance](#page-53-1)>) returns the

• TIMEX\_value(t, <reference to an [AutosarOperationArgumentInstance](#page-53-2)>)

• TIMEX\_occurs(t, <reference to a [TimingDescriptionEvent](#page-105-1)>) returns TRUE (or 1) if the referenced event has occurred at time *t*, else it returns FALSE (or 0).

• TIMEX\_hasOccurred(t, <reference to a [TimingDescriptionEvent](#page-105-1)>) returns TRUE (or 1) if the referenced event has occurred *at least once* before or at time

• TIMEX\_timeSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-105-1)[Event](#page-105-1)>) returns the time difference between *t* and the point in time of the last

• TIMEX\_angleSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-105-1)[Event](#page-105-1)>) returns the angle difference between *t* and the point in time of the last

• TIMEX\_modeActive(t, <reference to a [TimingModeInstance](#page-108-0)>) returns TRUE (or 1) if the referenced mode is active at time *t*, else it returns FALSE (or 0).

Please refer to [\[8\]](#page-5-7) chapter "Time Base Referencing for Timing Description Events".

59 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

occurrence of the referenced event. The unit of time is seconds.

occurrence of the referenced event. The unit of angle is degree.

<span id="page-58-0"></span>**3.5.2.7 Time Base Referencing for Timing Description Events**

If the interpreter has the required information as input, the different functions provided

by the occurrence expression language can be interpreted as follows:

returns the operation argument value at time *t*.

• the value of a referenced [AutosarVariableInstance](#page-53-1) at time *t*.

There are different ways to gather the required information:

fore.

network.

*t*.

variable value at time *t*.

Platform

• [TimingDescriptionEvent](#page-105-1): classifies a single event or a group of events with a temporal restriction, for example a period, a latency or a time interval considered as synchronous. Also the direction has to be considered, which means in the semantics of the constraint it matters whether an event source (forward se-

• [TimingDescriptionEventChain](#page-106-1): a condition or property for this event chain is set. As the event chain has a semantic of a directed acyclic graph, the direction is obvious, but it matters whether a single event chain or a group of event chains

TimingDescriptionEvent

0..1

+event

TimingConstraint

PeriodicEventTriggering

+target

0..1

TimingConstraint OffsetTimingConstraint

+source

0..1

ConcretePatternEventTriggering

TimingConstraint AgeConstraint

TimingDescription

0..1

+scope

TimingDescription

mantics) or an event sink (backward semantics) is considered.

EventTriggeringConstraint

BurstPatternEventTriggering + maxNumberOfOccurrences: PositiveInteger [0..1] + minNumberOfOccurrences: PositiveInteger [0..1]

TimingConstraint LatencyTimingConstraint

+scope 0..1

**Figure 3.27: [TimingConstraint](#page-105-2) vs [TimingDescriptionEvent](#page-105-1)**

TimingDescriptionEventChain

**Figure 3.28: [TimingConstraint](#page-105-2) vs [TimingDescriptionEventChain](#page-106-1)**

Mentioned in context of a requirement specification, Timing Constraints can be used as functional requirements and therefore can be tested. For usage in context of a performance specification, Timing Constraints can be used as system properties or

The following table gives an overview over scope and usage of the different types of

60 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

+segment 0..\*

<span id="page-59-0"></span>**3.6 TimingConstraint**

are constrained.

+scopeEvent

0..\*

Timing constraints can be applied either on:

TimingConstraint SynchronizationTimingConstraint

ArbitraryEventTriggering

TimingConstraint

Timing Constraints described in the following chapters:

+ isPipeliningPermitted: Boolean [0..1]

SynchronizationTimingConstraint

timing guarantees.

+scope 0..\*

SporadicEventTriggering

Platform

max age semantics)

chains

**Constraint Imposed On Use Case**

Age [TimingDescriptionEvent](#page-105-1) Restriction

Synchronization Timing [TimingDescriptionEvent](#page-105-1) Restriction Offset Timing [TimingDescriptionEvent](#page-105-1) Restriction

<span id="page-60-0"></span>**3.6.1 EventTriggeringConstraint**

*Class EventTriggeringConstraint* (abstract)

*Note* Describes the occurrence behavior of the referenced timing event.

Event Triggering [TimingDescriptionEvent](#page-105-1) Specification of an activation Model Latency Timing [TimingDescriptionEventChain](#page-106-1) End-to-End path latency (in reaction or

Synchronization Timing [TimingDescriptionEventChain](#page-106-1) Restrictions for forks and joins of event

**Table 3.31: Constraints**

<span id="page-60-1"></span>**[TPS\_TIMEX\_00071]**{DRAFT} **[EventTriggeringConstraint](#page-60-2) specifies occurrence behavior respectively model** dThe element [EventTriggeringConstraint](#page-60-2) is used to specify the particular occurrences of a given timing description event.c*[\(RS\\_-](#page-11-1)*

EventTriggeringConstraint

Identifiable Traceable TimingConstraint

PeriodicEventTriggering SporadicEventTriggering ConcretePatternEventTriggering ArbitraryEventTriggering

**Figure 3.29: The different types of event triggerings**

The occurrence behavior can only be determined when a mapping from the timing events to the implementation can be obtained. However, such an occurrence behavior can also be described by the

<span id="page-60-3"></span><span id="page-60-2"></span>BurstPatternEventTriggering

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

modeler as an assumption or as a requirement about the occurrence of the event.

5

61 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-105-2)*, *[Traceable](#page-109-1)*

*[TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00002,](#page-11-4) [RS\\_TIMEX\\_00006,](#page-11-5) [RS\\_TIMEX\\_00008\)](#page-12-2)*

AUTOSAR offers five basic types of event triggering as depicted in Figure [3.29.](#page-60-3)

Platform

AUTOSAR AP R22-11

TimingDescription TimingDescriptionEvent

+event 0..1

EventTriggeringConstraint

4

*Subclasses* [ArbitraryEventTriggering,](#page-74-2) [BurstPatternEventTriggering,](#page-71-0) [ConcretePatternEventTriggering,](#page-68-0) [PeriodicEvent](#page-61-2)

**Table 3.32: EventTriggeringConstraint**

<span id="page-61-1"></span>**[TPS\_TIMEX\_00076]**{DRAFT} **[PeriodicEventTriggering](#page-61-2) specifies periodic occurrences of events** dThe element [PeriodicEventTriggering](#page-61-2) is used to specify the characteristics of a timing description event which occurs periodically.c*[\(RS\\_-](#page-11-1)*

PeriodicEventTriggering

MultidimensionalTime

<span id="page-61-2"></span>**Figure 3.30: PeriodicEventTriggering**

Additionally, it is possible to soften the strictness of the periodic occurrence behavior by specifying a jitter,

**Tags:**xml.sequenceOffset=20

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The PeriodicEventTriggering describes the behavior of an event with a strict periodic occurrence pattern,

<span id="page-61-3"></span>jitter MultidimensionalTime 0..1 aggr The maximum jitter of the periodic event occurrence.

5

62 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

so that there can be a deviation from the period up to the size of the jitter. *Base ARObject*, *[EventTriggeringConstraint](#page-60-2)*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-105-2)*

*Aggregated by [TimingExtension](#page-106-0)*[.timingGuarantee,](#page-107-1) *[TimingExtension](#page-106-0)*[.timingRequirement](#page-107-2)

+period 0..1 +jitter 0..1 +minimumInterArrivalTime 0..1

*[TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00002,](#page-11-4) [RS\\_TIMEX\\_00006,](#page-11-5) [RS\\_TIMEX\\_00008\)](#page-12-2)*

*Class EventTriggeringConstraint* (abstract)

<span id="page-61-0"></span>**3.6.1.1 PeriodicEventTriggering**

[Triggering,](#page-61-2) [SporadicEventTriggering](#page-66-2)

*Attribute Type Mult. Kind Note*

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

given by the period attribute.

*Attribute Type Mult. Kind Note*

*[Constraint](#page-105-2)*, *[Traceable](#page-109-1)*

*Class* **PeriodicEventTriggering**

*Aggregated by [TimingExtension](#page-106-0)*[.timingGuarantee,](#page-107-1) *[TimingExtension](#page-106-0)*[.timingRequirement](#page-107-2)

event [TimingDescriptionEvent](#page-105-1) 0..1 ref The referenced timing event

Platform

occurrences of the associated event. **Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=30

4

**Table 3.33: PeriodicEventTriggering**

**Period** This parameter [period](#page-62-0) specifies the periodic distance between subsequent

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-62-1) speci-

<span id="page-62-2"></span>**[constr\_4589]**{DRAFT} **Maximum value of the parameter [minimumInterAr](#page-62-1)[rivalTime](#page-62-1)** dThe value of the parameter [minimumInterArrivalTime](#page-62-1) shall be less

Let t<sup>n</sup> be the point-in-time of the n-th occurrence of the event. A Periodic Event Triggering Constraint is satisfied if, and only if at least one reference point-in-time treference exists such that for every occurrence of the event at t<sup>n</sup> the following holds true: treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter and for all of those event occurrences the minimum distance shall be less than or equal to [mini-](#page-62-1)

∃treference | ∀n : treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter

value of [jitter](#page-61-3) is greater than or equal the value of the parameter [period](#page-62-0).

Figure [3.31](#page-63-1) illustrates the parameters of the [PeriodicEventTriggering](#page-61-2). The upper part of this figure shows the case that the value of [jitter](#page-61-3) is less than the value of the parameter [period](#page-62-0); whereas the lower part of this figure shows the case that the

63 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

fies the minimum distance between subsequent occurrences of the event. Note, that if the value of the parameter [minimumInterArrivalTime](#page-62-1) is less than the value of the parameter [period](#page-62-0) minus the value of the parameter [jitter](#page-61-3), then the parameter [minimumInterArrivalTime](#page-62-1) has no effect on the properties of

**Jitter** This parameter [jitter](#page-61-3) specifies the maximum deviation from the period.

<span id="page-62-0"></span>period MultidimensionalTime 0..1 aggr The period of the event occurrence.

The Periodic Event Triggering is characterized by the following parameters:

The listed parameters are required ones and are described in the following.

<span id="page-62-1"></span>MultidimensionalTime 0..1 aggr The minimum time distance between two consecutive

*Class* **PeriodicEventTriggering**

• Minimum Inter-Arrival Time

occurrences of the event.

[mumInterArrivalTime](#page-62-1).

the periodic event triggering constraints.

than or equal the value of the parameter [period](#page-62-0).c*()*

AND ∀n : tn+1 − t<sup>n</sup> ≤ minimumInterArrivalT ime

minimumInter ArrivalTime

• Period

• Jitter

Platform

<span id="page-63-1"></span>**Figure 3.31: Parameters characterizing the Periodic Event Triggering**

A Periodic Event Triggering Constraint is specified with the following parameters: [pe](#page-62-0)[riod](#page-62-0) is six milliseconds (6ms) and [jitter](#page-61-3) is two milliseconds (2ms). In other words, one imposes a timing constraint on an event to occur every six milliseconds and specifies that a deviation of two milliseconds is tolerable. In addition, it is assumed that the [minimumInterArrivalTime](#page-62-1) is one millisecond (1ms) and therefore has no impact on the timing of the event's occurrences. This timing constraint is shown in Figure [3.32.](#page-63-2) The repeating gray-colored rectangles in this figure indicate the time intervals during which the event may occur; in other words it marks the subsequent time intervals the

<span id="page-63-2"></span>**Figure 3.32: Example of a Periodic Event Triggering Constraint**

64 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-63-0"></span>**3.6.1.1.1 Examples**

event is expected to occur.

Platform

The following figures show various event occurrences recorded during the observation of a system subject to analysis. The time interval for the observation is given by tend−observation−tstart−observation. In the given example the system is observed for a period

The subsequent event occurrences shown in Figure [3.33](#page-64-0) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-62-0)

<span id="page-64-0"></span>**Figure 3.33: Event occurrences satisfying the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [3.34](#page-64-1) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-62-0) and [jitter](#page-61-3). In contrast to the example shown in Figure [3.33](#page-64-0) the reference point-in-

<span id="page-64-1"></span>**Figure 3.34: Event occurrences satisfying the given Period Event Triggering Constraint shown in the example at the beginning of this subsection, but with another reference**

65 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**shown in the example at the beginning of this subsection.**

of 33.6 milliseconds.

time is another one.

**point-in-time** treference**.**

and [jitter](#page-61-3).

Platform

The subsequent event occurrences shown in Figure [3.35](#page-65-0) violate the given periodic event triggering constraint, because the fifth occurrence of the event does not happen in its corresponding time interval given by [period](#page-62-0) and [jitter](#page-61-3). In other words, there does not exist a reference point-in-time that ensures that all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-62-0) and [jitter](#page-61-3). And this results in a violation of the parameters

<span id="page-65-0"></span>**Figure 3.35: Event occurrences violating the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [3.36](#page-65-1) violate the given periodic event triggering constraint, because the fourth occurrence of the event does not happen in its corresponding time interval given by [period](#page-62-0) and [jitter](#page-61-3). In other words, the fourth occurrence of the event happens in the time interval the fifth occurrence of

<span id="page-65-1"></span>**Figure 3.36: Event occurrences satisfying the given Period Event Triggering Constraint**

66 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**shown in the example at the beginning of this subsection.**

**shown in the example at the beginning of this subsection.**

the event happens and therefore violates the specified [jitter](#page-61-3).

[period](#page-62-0) and [jitter](#page-61-3).

Platform

EventTriggeringConstraint

Jitter=max |nthPeriod - standardPeriod|

occurrences of the associated event. **Tags:**xml.sequenceOffset=20

occurrences of the associated event. **Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=40

<span id="page-66-3"></span>MultidimensionalTime 0..1 aggr The maximum time distance between two consecutive

<span id="page-66-4"></span>MultidimensionalTime 0..1 aggr The minimum time distance between two consecutive

<span id="page-66-1"></span>**[TPS\_TIMEX\_00077]**{DRAFT} **[SporadicEventTriggering](#page-66-2) specifies sporadic occurrences of events** dThe element [SporadicEventTriggering](#page-66-2) is used to specify the characteristics of a timing description event which occurs sporadically.c*[\(RS\\_-](#page-11-1)*

SporadicEventTriggering

MultidimensionalTime

<span id="page-66-2"></span>**Figure 3.37: SporadicEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The SporadicEventTriggering describes the behavior of an event which occurs occasionally or singly. *Base ARObject*, *[EventTriggeringConstraint](#page-60-2)*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-105-2)*

<span id="page-66-6"></span>jitter MultidimensionalTime 0..1 aggr The maximum jitter of the sporadic event occurrence.

**Table 3.34: SporadicEventTriggering**

This is a generalization of the periodic event triggering described in subsection [3.6.1.1.](#page-61-0) The difference is that the event can, but not necessarily shall occur. For this reason, there is one additional parameter required for the specification of the [Spo](#page-66-2)[radicEventTriggering](#page-66-2), namely the [maximumInterArrivalTime](#page-66-3), which spec-

67 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

+jitter 0..1 +minimumInterArrivalTime 0..1 +maximumInterArrivalTime 0..1 +period 0..1

*[TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00002,](#page-11-4) [RS\\_TIMEX\\_00006,](#page-11-5) [RS\\_TIMEX\\_00008\)](#page-12-2)*

<span id="page-66-0"></span>**3.6.1.2 SporadicEventTriggering**

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*[Constraint](#page-105-2)*, *[Traceable](#page-109-1)*

*Attribute Type Mult. Kind Note*

*Aggregated by [TimingExtension](#page-106-0)*[.timingGuarantee,](#page-107-1) *[TimingExtension](#page-106-0)*[.timingRequirement](#page-107-2)

<span id="page-66-5"></span>period MultidimensionalTime 0..1 aggr The period of the event occurrence.

ifies the largest possible time distance between two event occurrences.

The Sporadic Event Triggering is characterized by the following parameters:

*Class* **SporadicEventTriggering**

• Minimum Inter-Arrival Time

maximumInter ArrivalTime

minimumInter ArrivalTime

Platform

The first two parameters are required ones and the last two parameters are optional. These parameters are described in the following and Figure [3.38](#page-67-2) illustrates the param-

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-66-4) specifies the minimum distance between subsequent occurrences of the event.

**Maximum Inter-Arrival Time** This parameter [maximumInterArrivalTime](#page-66-3) specifies the maximum distance between subsequent occurrences of the event.

**Period** This optional parameter [period](#page-66-5) specifies the periodic distance between sub-

**Jitter** This optional parameter [jitter](#page-66-6) specifies the maximum deviation from the pe-

<span id="page-67-2"></span>**Figure 3.38: Parameters characterizing the Sporadic Event Triggering**

<span id="page-67-1"></span>**[TPS\_TIMEX\_00078]**{DRAFT} **[ConcretePatternEventTriggering](#page-68-0) specifies concrete pattern of occurrences of events** dThe element [ConcretePattern-](#page-68-0)[EventTriggering](#page-68-0) is used to specify the characteristics of a timing description event which occurs as a concrete pattern.c*[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00002,](#page-11-4) [RS\\_-](#page-11-5)*

68 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

• Maximum Inter-Arrival Time

eters of the [SporadicEventTriggering](#page-66-2).

sequent occurrences of the event.

<span id="page-67-0"></span>**3.6.1.3 ConcretePatternEventTriggering**

This describes events which occur following a known pattern.

*[TIMEX\\_00006,](#page-11-5) [RS\\_TIMEX\\_00008\)](#page-12-2)*

• Period

• Jitter

riod.

Platform

ConcretePatternEventTriggering

<span id="page-68-0"></span>MultidimensionalTime

**Figure 3.39: ConcretePatternEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The ConcretePatternEventTriggering describes the behavior of an event, which occurs following a

*Base ARObject*, *[EventTriggeringConstraint](#page-60-2)*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-105-2)*

<span id="page-68-2"></span>offset MultidimensionalTime \* aggr The offset for each occurrence of the event in the

<span id="page-68-4"></span>patternJitter MultidimensionalTime 0..1 aggr The optional parameter "Pattern Jitter" specifies the

<span id="page-68-3"></span>patternPeriod MultidimensionalTime 0..1 aggr The optional parameter "Pattern Period" specifies the

**Table 3.35: ConcretePatternEventTriggering**

The Concrete Pattern Event Triggering is characterized by the following parameters:

The first two parameters are required ones, whereas the two last parameters are optional. The parameters are described in the following and are illustrated in Figure [3.40](#page-69-0)

69 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-68-1"></span>patternLength MultidimensionalTime 0..1 aggr The length of the observed time interval.

specified time interval.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=10 xml.typeElement=false

**Tags:**xml.sequenceOffset=20

deviation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter "Pattern

time distance between the beginnings of subsequent

repetitions of the given concrete pattern.

**Tags:**

Period".

*Aggregated by [TimingExtension](#page-106-0)*[.timingGuarantee,](#page-107-1) *[TimingExtension](#page-106-0)*[.timingRequirement](#page-107-2)

+offset 0..\* +patternLength 0..1 +patternPeriod 0..1 +patternJitter 0..1

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

precisely known pattern.

*Attribute Type Mult. Kind Note*

*[Constraint](#page-105-2)*, *[Traceable](#page-109-1)*

• Pattern Length

• Pattern Period

• Pattern Jitter

• Offset

and Figure [3.41.](#page-70-2)

*Class* **ConcretePatternEventTriggering**

EventTriggeringConstraint

Platform

**Pattern Length** This parameter [patternLength](#page-68-1) specifies the time interval the pat-

**Offset** This parameter [offset](#page-68-2) specifies a list of point-in-times in the time interval

**Pattern Period** This optional parameter [patternPeriod](#page-68-3) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-68-4) specifies the maximum devi-

The constraints listed below apply to the [ConcretePatternEventTriggering](#page-68-0) and

<span id="page-69-1"></span>**[constr\_4585]**{DRAFT} **Specifying [patternLength](#page-68-1)** dThe [patternLength](#page-68-1) shall be specified such that the following holds: 0 ≤ max([offset](#page-68-2)) ≤ [patternLength](#page-68-1).c*()*

<span id="page-69-2"></span>**[constr\_4590]**{DRAFT} **Specifying [patternLength](#page-68-1), [patternJitter](#page-68-4) and [pat](#page-68-3)[ternPeriod](#page-68-3)** dThe pattern length, pattern jitter and pattern period shall be specified such that the following holds: [patternLength](#page-68-1) + [patternJitter](#page-68-4) <

<span id="page-69-0"></span>**Figure 3.40: Parameters characterizing the Concrete Pattern Event Triggering**

70 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

shall be considered when using this event triggering constraint.

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-68-3)

given by the parameter [patternLength](#page-68-1) at which the event occurs.

tern occurs in.

[riod](#page-68-3).

[patternPeriod](#page-68-3).c*()*

Platform

<span id="page-70-2"></span>**Figure 3.41: Parameters characterizing the Concrete Pattern Event Triggering when pe-**

<span id="page-70-1"></span>**[TPS\_TIMEX\_00079]**{DRAFT} **[BurstPatternEventTriggering](#page-71-0) specifies burst of occurrences of events** dThe element [BurstPatternEventTriggering](#page-71-0) is used to specify the characteristics of a timing description event which occurs as a burst.c *[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00002,](#page-11-4) [RS\\_TIMEX\\_00006,](#page-11-5) [RS\\_TIMEX\\_00008\)](#page-12-2)*

The purpose of the [BurstPatternEventTriggering](#page-71-0) is to describe a burst of occurrences of one and the same event. The Burst Pattern Event Triggering is characterized

The first three parameters are required ones, whereas the last three parameters are

71 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**riodically being repeated**

by the following parameters:

• Minimum Inter Arrival Time

• Maximum Number of Occurrences

• Minimum Number of Occurrences

• Pattern Length

• Pattern Period

• Pattern Jitter

optional.

<span id="page-70-0"></span>**3.6.1.4 BurstPatternEventTriggering**

Platform

BurstPatternEventTriggering

MultidimensionalTime

<span id="page-71-0"></span>**Figure 3.42: BurstPatternEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* A BurstPatternEventTriggering describes the maximum number of occurrences of the same event in a given time interval. This is typically used to model a worst case activation scenario. *Base ARObject*, *[EventTriggeringConstraint](#page-60-2)*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-105-2)*

<span id="page-71-6"></span>patternJitter MultidimensionalTime 0..1 aggr The optional parameter "Pattern Jitter" specifies the

<span id="page-71-1"></span>patternLength MultidimensionalTime 0..1 aggr Specifies the duration of the time interval within which the

**Table 3.36: BurstPatternEventTriggering**

The parameters are described in the following and are illustrated in Figure [3.43](#page-73-0) and

**Pattern Length** This parameter [patternLength](#page-71-1) specifies the duration of the time

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-71-2) speci-

72 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

interval within which the event repeatedly occurs. The event occurs at arbitrary

fies the minimum distance between subsequent occurrences of the event within

<span id="page-71-5"></span>patternPeriod MultidimensionalTime 0..1 aggr The optional parameter "Pattern Period" specifies the

+patternPeriod

<span id="page-71-3"></span>PositiveInteger 0..1 attr The maximum number of event occurrences within the

<span id="page-71-2"></span>MultidimensionalTime 0..1 aggr Specifies the minimum distance between subsequent

<span id="page-71-4"></span>PositiveInteger 0..1 attr The minimum number of event occurrences within the

Period".

given time interval.

given time interval.

**Tags:**xml.sequenceOffset=10

0..1

+ maxNumberOfOccurrences: PositiveInteger [0..1] + minNumberOfOccurrences: PositiveInteger [0..1]

+minimumInterArrivalTime

+patternLength 0..1 0..1

*Aggregated by [TimingExtension](#page-106-0)*[.timingGuarantee,](#page-107-1) *[TimingExtension](#page-106-0)*[.timingRequirement](#page-107-2)

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*Class* **BurstPatternEventTriggering**

maxNumberOf Occurrences

minimumInter ArrivalTime

minNumberOf Occurrences

Figure [3.44.](#page-73-1)

*[Constraint](#page-105-2)*, *[Traceable](#page-109-1)*

*Attribute Type Mult. Kind Note*

points in time within the given time interval.

the given time interval.

EventTriggeringConstraint

+patternJitter

occurrences of the event within the given time interval.

deviation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter "Pattern

event repeatedly occurs. The event occurs at arbitrary

time distance between the beginnings of subsequent

points in time within the given time interval.

repetitions of the given burst pattern.

0..1

Platform

**Maximum Number of Occurrences** This parameter [maxNumberOfOccurrences](#page-71-3)

**Minimum Number of Occurrences** This optional parameter [minNumberOfOccur-](#page-71-4)

**Pattern Period** This optional parameter [patternPeriod](#page-71-5) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-71-6) specifies the maximum devi-

The constraints listed below apply to the [BurstPatternEventTriggering](#page-71-0) and shall

<span id="page-72-0"></span>**[constr\_4574]**{DRAFT} **Specifying minimum and maximum number of occurrences** dThe minimum and maximum number of occurrences shall be specified such that the following holds: 0 ≤ [minNumberOfOccurrences](#page-71-4) ≤

<span id="page-72-1"></span>**[constr\_4575]**{DRAFT} **Specifying minimum inter-arrival time and pattern length** dThe minimum inter-arrival time and pattern length shall be specified such that the

<span id="page-72-2"></span>**[constr\_4576]**{DRAFT} **Specifying pattern length, pattern jitter and patter period** dThe pattern length, pattern jitter and pattern period shall be specified such that the

73 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

following holds: 0 < [minimumInterArrivalTime](#page-71-2) ≤ [patternLength](#page-71-1).c*()*

following holds: [patternLength](#page-71-1) + [patternJitter](#page-71-6) < [patternPeriod](#page-71-5).c*()*

be considered when using this event triggering constraint.

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-71-5)

[rences](#page-71-4) specifies the minimum number of times the event occurs within the given time interval. In other words, this parameter specifies the minimum number of times the event occurs in the given time interval. The value zero (0) for this pa-

[maxNumberOfOccurrences](#page-71-3).

rameter is permitted.

[maxNumberOfOccurrences](#page-71-3).c*()*

[riod](#page-71-5).

specifies the maximum number of times the event can occur within the time interval. In other words, the event may never occur or any number of times between one (1) and the specified maximum number of occurrences. If the parameter [minNumberOfOccurrences](#page-71-4) is specified then the event occurs at least the number of times specified by [minNumberOfOccurrences](#page-71-4) and at maximum by

Platform

<span id="page-73-0"></span>**Figure 3.43: Parameters characterizing the Burst Pattern Event Triggering**

<span id="page-73-1"></span>**Figure 3.44: Parameters characterizing the Burst Pattern Event Triggering when periodi-**

74 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**cally being repeated**

Platform

<span id="page-74-1"></span>**[TPS\_TIMEX\_00080]**{DRAFT} **[ArbitraryEventTriggering](#page-74-2) specifies arbitrary occurrences of an event** dThe element [ArbitraryEventTriggering](#page-74-2) is used to specify the characteristics of a timing description event which occurs arbitrarily.c*[\(RS\\_-](#page-11-1)*

MultidimensionalTime

The primary purpose of this event triggering is to abstract event occurrences captured by data acquisition

MultidimensionalTime \* aggr The nth array element describes the maximum distance

**Tags:**

5

75 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

occurrences.

**Tags:**xml.sequenceOffset=30

for the minimumDistance.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=20 xml.typeElement=false

that can be observed for a sample of n+1 event

This is an array with an identical number of elements as

+minimumDistance 0..\* +lowerBound 0..1 +upperBound 0..1

<span id="page-74-2"></span>**Figure 3.45: ArbitraryEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The ArbitraryEventTriggering describes that an event occurs occasionally, singly, irregularly or randomly.

tools (background debugger, trace analyzer, etc.) during system runtime. *Base ARObject*, *[EventTriggeringConstraint](#page-60-2)*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-105-2)*

[ConfidenceInterval](#page-75-0) \* aggr List of confidence intervals.

*Aggregated by [TimingExtension](#page-106-0)*[.timingGuarantee,](#page-107-1) *[TimingExtension](#page-106-0)*[.timingRequirement](#page-107-2)

+confidenceInterval

0..\*

*[TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00002,](#page-11-4) [RS\\_TIMEX\\_00006,](#page-11-5) [RS\\_TIMEX\\_00008\)](#page-12-2)*

EventTriggeringConstraint

+maximumDistance 0..\*

This describes the occasional occurrence of a timing event.

ArbitraryEventTriggering

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*[Constraint](#page-105-2)*, *[Traceable](#page-109-1)*

*Attribute Type Mult. Kind Note*

*Class* **ArbitraryEventTriggering**

<span id="page-74-3"></span>confidence Interval

<span id="page-74-4"></span>maximum Distance

<span id="page-74-0"></span>**3.6.1.5 ArbitraryEventTriggering**

Platform

AUTOSAR AP R22-11

ConfidenceInterval

+ propability: Float [0..1]

that can be observed for a sample of n+1 event

This is an array with an identical number of elements as

4

<span id="page-75-0"></span>**Table 3.37: ArbitraryEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* Additionally to the list of measured distances of event occurrences, a confidence interval can be specified for the expected distance of two consecutive event occurrences with a given probability.

lowerBound MultidimensionalTime 0..1 aggr The lower bound of the expected distance of two

upperBound MultidimensionalTime 0..1 aggr The upper bound of the expected distance of two

The Arbitrary Event Triggering is characterized by the following parameters:

illustrates the parameters of the [ArbitraryEventTriggering](#page-74-2).

propability [Float](#page-97-2) 0..1 attr The probability for the measured lower and upper bound

**Table 3.38: ConfidenceInterval**

In contrast to the [ConcretePatternEventTriggering](#page-68-0), this event triggering is not as strict to the occurrence of an event, but generally describes event occurrences.

These parameters are required ones and are described in the following. Figure [3.46](#page-76-2)

**Minimum Distance** The parameter [minimumDistance](#page-75-1) specifies the minimum dis-

**Maximum Distance** The parameter [maximumDistance](#page-74-4) specifies the maximum dis-

76 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

tance between n subsequent event occurrences, and n = 2, 3, 4, ...

tance between n subsequent event occurrences, and n = 2, 3, 4, ...

MultidimensionalTime \* aggr The nth array element describes the minimum distance

**Tags:**

occurrences.

for the maximumDistance.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=10 xml.typeElement=false

consecutive event occurrences.

consecutive event occurrences.

of the confidence interval.

*Class* **ArbitraryEventTriggering**

*Class* **ConfidenceInterval**

*Aggregated by* [ArbitraryEventTriggering](#page-74-2)[.confidenceInterval](#page-74-3)

*Attribute Type Mult. Kind Note*

*Base ARObject*

• Minimum Distance

• Maximum Distance

<span id="page-75-1"></span>minimum Distance

Platform

<span id="page-76-2"></span>**Figure 3.46: Parameters characterizing the Arbitrary Event Triggering**

<span id="page-76-1"></span>**[TPS\_TIMEX\_00072]**{DRAFT} **[LatencyTimingConstraint](#page-78-0) specifies latency**

amount of time that elapses between the occurrence of any two timing description

For example, this can be the time it takes for a packet of data on a bus network to get from one designated point to another, or the time it takes for a function/task to be

In the timing specification a [LatencyTimingConstraint](#page-78-0) is associated with one [TimingDescriptionEventChain](#page-106-1), and specifies the minimum and/or maximum time duration between the occurrence of the stimulus and the occurrence of the corresponding response of that chain. However, in multi-rate networks, data can get lost or get duplicated because of potential different producer and consumer periods. Data loss occurs, if the consumer's period is greater than the producer's period (undersampling). Accordingly, data duplication occurs, if the consumer's period is smaller than

77 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**constraints** dThe element [LatencyTimingConstraint](#page-78-0)[1](#page-76-3)

events.c*[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00002,](#page-11-4) [RS\\_TIMEX\\_00012\)](#page-12-3)*

the producer's period (oversampling). This is depicted in figure [3.47.](#page-77-0)

<span id="page-76-0"></span>**3.6.2 LatencyTimingConstraint**

executed on a processor.

<span id="page-76-3"></span><sup>1</sup>A synonym for delay

Platform

AUTOSAR AP R22-11

is used to specify the

<span id="page-77-0"></span>**Figure 3.47: Loss and duplication of data due to under- and oversampling.**

Considering under- and oversampling, two end-to-end latency semantics are of interest for automotive systems and can thus be expressed with the AUTOSAR timing extensions. These are the *age* of a certain response and the *reaction* to a certain stimulus.

The *data age timing constraint* is mainly important in control engineering, but may appear in all domains. Here the focus is from the response perspective rather than from the stimulus perspective. In other words, the assumption is that last is best, i.e., it is accepted/tolerated that a value is overwritten along the path from stimulus to response. When for example an actuator value is periodically updated, it is of importance that the corresponding input values are not too old. In this case the constrained time of

The *reaction time constraint* is utilized when the first reaction to a stimulus is of importance. This is usually the case in body electronics, but may also be the case in other domains. One example is the time it takes from a button is pressed to the light is switched on. Another example, from the chassis domain, is the time from the brake pedal is pressed until the brakes are activated. In both cases the constrained time of importance is the delay from a given stimulus to the first corresponding response.

78 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

importance is the delay from the latest stimulus to a given response.

Platform

+scope 0..1

+maximum 0..1 +nominal 0..1 +stimulus 0..1 +response 0..1

Two latency constraint types are of interest for automotive systems. These are the age of a certain

In contrast to OffsetTimingConstraint, a causal dependency between the stimulus and response event of

0..1 attr The specific type of this latency constraint.

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=30

0..1 ref The event chain that defines the scope of the constraint.

stimulus and the occurrence of the corresponding response of the associated event chain.

stimulus and the occurrence of the corresponding response of the associated event chain.

stimulus and the occurrence of the corresponding response of the associated event chain.

<span id="page-78-0"></span>**Figure 3.48: Latency constraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint *Note* This constraint type restricts the time duration between the occurrence of the stimulus and the

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-105-2)*, *[Traceable](#page-109-1)*

<span id="page-78-3"></span>maximum MultidimensionalTime 0..1 aggr The maximum latency between the occurrence of the

<span id="page-78-2"></span>minimum MultidimensionalTime 0..1 aggr The minimum latency between the occurrence of the

<span id="page-78-4"></span>nominal MultidimensionalTime 0..1 aggr The nominal latency between the occurrence of the

**Table 3.39: LatencyTimingConstraint**

79 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

occurrence of the corresponding response of that chain.

response and the reaction to a certain stimulus.

*Aggregated by [TimingExtension](#page-106-0)*[.timingGuarantee,](#page-107-1) *[TimingExtension](#page-106-0)*[.timingRequirement](#page-107-2)

the associated event chain is required.

*Attribute Type Mult. Kind Note*

<span id="page-78-1"></span>[LatencyConstraintType](#page-79-2)

[Enum](#page-79-2)

scope [TimingDescriptionEvent](#page-106-1) [Chain](#page-106-1)

Identifiable Traceable TimingConstraint

LatencyTimingConstraint + latencyConstraintType: LatencyConstraintTypeEnum [0..1]

MultidimensionalTime

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*Class* **LatencyTimingConstraint**

+minimum 0..1

latency ConstraintType

«enumeration» LatencyConstraintTypeEnum

 reaction age

Platform

AUTOSAR AP R22-11

TimingDescription

TimingDescription

TimingDescriptionEventChain + isPipeliningPermitted: Boolean [0..1]

+segment 0..\*

TimingDescriptionEvent

*Enumeration* **LatencyConstraintTypeEnum**

constrained.

latency of the event chain in the scope.

semantics has to be specified.

equal.

<span id="page-79-0"></span>**3.6.3 AgeConstraint**

shall have the specified data age.

*Literal Description*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint

age In this case, the latency constraint is seen from the perspective of the response event of the

reaction In this case, the latency constraint is seen from the perspective of the stimulus event of the associated

**Table 3.40: LatencyConstraintTypeEnum**

The attributes [minimum](#page-78-2), [maximum](#page-78-3), and [nominal](#page-78-4) of a [LatencyTimingConstraint](#page-78-0) can be used to define a lower and upper bound, as well as a nominal value for the

• In systems without over- and under-sampling, *age* and *reaction* are the same. But timing constraints are implementation-independent. Thus, at specification time when the implementation is not necessarily known, the correct latency constraint

• The minimum reaction and the minimum age latency of an event chain are always

Sometimes it is necessary to specify the age of data, when it arrives at a component on its required port with [SenderReceiverInterface](#page-102-2). If the sender of the data is known, a [TimingDescriptionEventChain](#page-106-1) can be defined from the sender to the receiver port and a [LatencyTimingConstraint](#page-78-0) with *age* semantic represents the specification of the data age. However, the actual sender of the data may be unknown. In this case the definition of a [TimingDescriptionEventChain](#page-106-1) is not possible.

<span id="page-79-1"></span>**[TPS\_TIMEX\_00073]**{DRAFT} **[AgeConstraint](#page-80-0) to specify age constraints** dThe element [AgeConstraint](#page-80-0) is used to specify a minimum and maximum age that is

Instead of an event chain, the scope of an age constraint is a [TDEventVariableDat](#page-33-1)[aPrototype](#page-33-1). Every time the scoped event occurs, the [VariableDataPrototype](#page-109-0)

At a later stage during the development, when the refined software architecture exposes the relation between the actual sender of the data and the receiver, an event chain between the sending and receiving point in time shall be defined and associ-

80 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

tolerated when a variable data prototypes is received.c*[\(RS\\_TIMEX\\_00001\)](#page-11-1)*

The application of latency constraints leads to some interesting observations:

<span id="page-79-2"></span>associated event chain. Given a certain response event, the age interval of the latest stimulus is

event chain. Given a certain stimulus event, the reaction interval of the first response is constrained.

*Note* This is used to describe the type of the latency timing constraint.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Aggregated by* [LatencyTimingConstraint](#page-78-0)[.latencyConstraintType](#page-78-1)

Platform

ated with a [LatencyTimingConstraint](#page-78-0) (see [3.6.2\)](#page-76-0) in order to refine the previous

Typically, the age constraint restricts the time interval between the physical creation of the original sensor data by the corresponding sensor hardware and the availability of

**Figure 3.49: Age constraint**

An [AgeConstraint](#page-80-0) can define a minimum and maximum age for the [VariableDat-](#page-109-0)

<span id="page-80-1"></span>**[constr\_4573]**{DRAFT} **Restricted usage of [AgeConstraint](#page-80-0)** dAn [AgeConstraint](#page-80-0) shall only be defined for events of type [TimingDescriptionEvent](#page-105-1) associated with

[aPrototype](#page-109-0) referenced by the [TDEventVariableDataPrototype](#page-33-1) scope.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::AgeConstraint

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-105-2)*, *[Traceable](#page-109-1)*

A minimum and a maximum age can be specified.

*Aggregated by [TimingExtension](#page-106-0)*[.timingGuarantee,](#page-107-1) *[TimingExtension](#page-106-0)*[.timingRequirement](#page-107-2)

maximum MultidimensionalTime 0..1 aggr The maximum age. minimum MultidimensionalTime 0..1 aggr The minimum age.

*Attribute Type Mult. Kind Note*

*Note* The AgeConstraint is used to impose a constraint on an Timing Description Event referenced by the

scope [TimingDescriptionEvent](#page-105-1) 0..1 ref The scope of an AgeConstraint is any TimingDescription

**Table 3.41: AgeConstraint**

81 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Event that indicates any receipt of data.

the data in the communication buffer (of the RTE) of the receiving SWC.

Identifiable Traceable

TimingConstraint

AgeConstraint

MultidimensionalTime

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

the receipt and reading of data.c*()*

<span id="page-80-0"></span>scope.

*Class* **AgeConstraint**

+minimum 0..1 +maximum 0..1

defined age constraint.

Platform

AUTOSAR AP R22-11

TimingDescription

TimingDescriptionEvent

+scope 0..1

<span id="page-81-0"></span>**3.6.4 SynchronizationTimingConstraint**

synchronization constraints are used.

on event chains [\(3.6.4.1\)](#page-83-0).

*[00007,](#page-11-6) [RS\\_TIMEX\\_00008,](#page-12-2) [RS\\_TIMEX\\_00017\)](#page-12-4)*

with regard to synchronization.

two scenarios are supported:

*Class* **SynchronizationTimingConstraint**

<span id="page-81-2"></span>Constraint

supported:

interval.

<span id="page-81-3"></span>[Enum](#page-82-0)

[Enum](#page-82-1)

scope [TimingDescriptionEvent](#page-106-1) [Chain](#page-106-1)

event

OccurrenceKind

synchronization ConstraintType

The objective of synchronization in a distributed environment is to establish and maintain a consistent time base for the interaction between different subsystems, in order to obtain correct runtime order and avoid unexpected race conditions. While mechanisms to establish synchronization need to be provided at the implementation level, the necessity for synchronization needs to be expressed at design level. For this purpose,

<span id="page-81-1"></span>**[TPS\_TIMEX\_00074]**{DRAFT} **[SynchronizationTimingConstraint](#page-81-2) specifies synchronicity constraints** dThe element [SynchronizationTimingConstraint](#page-81-2) is used to specify a synchronization constraint among the occurrences of two or more timing description events.c*[\(RS\\_TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00002,](#page-11-4) [RS\\_TIMEX\\_-](#page-11-6)*

A [SynchronizationTimingConstraint](#page-81-2) is imposed either on events [\(3.6.4.2\)](#page-85-0) or

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

*Note* This constraint is used to restrict the timing behavior of different, but correlated events or event chains,

stimuli, where the stimuli shall occur synchronously with respect to a predefined tolerance. In case of imposing a synchronization timing constraint on events the following two scenarios are

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-105-2)*, *[Traceable](#page-109-1)*

scopeEvent [TimingDescriptionEvent](#page-105-1) \* ref The events that are in the scope of the constraint.

**Table 3.42: SynchronizationTimingConstraint**

82 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-81-5"></span>tolerance MultidimensionalTime 0..1 aggr The maximum time interval, within which the

*Aggregated by [TimingExtension](#page-106-0)*[.timingGuarantee,](#page-107-1) *[TimingExtension](#page-106-0)*[.timingRequirement](#page-107-2)

*Attribute Type Mult. Kind Note*

[EventOccurrenceKind](#page-82-0)

<span id="page-81-4"></span>[SynchronizationType](#page-82-1)

Thereby, in case of imposing a synchronization timing constraint on events or event chains the following

1) [synchronizationConstraintType=responseSynchronization] Events: An arbitrary number of correlated events which play the role of responses shall occur synchronously with respect to a predefined tolerance. Event Chains: An arbitrary number of correlated event chains with a common stimulus, but different responses, where the responses shall occur synchronously with respect to a predefined tolerance. 2) [synchronizationConstraintType=stimulusSynchronization] Events: An arbitrary number of correlated events which play the role of stimuli shall occur synchronously with respect to a predefined tolerance. Event Chains: An arbitrary number of correlated event chains with a common response, but different

1) [eventOccurrenceKind=singleOccurrence] Any of the events shall occur only once in the given time

2) [eventOccurrenceKind=multipleOccurrences] Any of the events may occur more than once in the given time interval. In other words multiple occurrences of an event within the given time interval are permitted.

0..1 attr The specific occurrence kind of an event occurring within

\* ref The event chains that are in the scope of the constraint.

0..1 attr The specific type of this synchronization constraint.

synchronized events shall occur.

the given time interval.

Platform

*Enumeration* **EventOccurrenceKindEnum**

*Enumeration* **SynchronizationTypeEnum**

Constraint

*Literal Description*

*Literal Description*

both at the same time.c*()*

multiple Occurrences

response Synchronization

stimulus Synchronization <span id="page-82-0"></span>Constraint

*Aggregated by* [SynchronizationTimingConstraint](#page-81-2)[.eventOccurrenceKind](#page-81-3)

**Tags:**atp.EnumerationLiteralIndex=0 singleOccurrence Specifies that an event shall occur only once in a given time interval. **Tags:**atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

Specifies that an event may occur more than once in a given time interval.

<span id="page-82-1"></span>**Table 3.43: EventOccurrenceKindEnum**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

<span id="page-82-2"></span>In case that the Synchronization Timing Constraint is specified for event chains, the response events of the associated event chains shall occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events shall occur synchronously with respect to the specified tolerance. All associated events represent the response events of a common stimulus event, even such a stimulus event is not known yet or not

<span id="page-82-3"></span>In case that the Synchronization Timing Constraint is specified for event chains, the stimulus events of the associated event chains shall occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events shall occur synchronously with respect to the specified tolerance. All associated events represent the stimulus events of a common response event, even such a response event is not known yet or not

*Note* This is used to describe the type of the synchronization timing constraint.

associated event chains shall have the same stimulus event.

associated event chains shall have the same response event.

**Table 3.44: SynchronizationTypeEnum**

<span id="page-82-4"></span>**[constr\_4588]**{DRAFT} **[SynchronizationTimingConstraint](#page-81-2) shall either reference events or event chains** dThe [SynchronizationTimingConstraint](#page-81-2) shall either reference timing description events or timing description event chains, but not

83 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Aggregated by* [SynchronizationTimingConstraint](#page-81-2)[.synchronizationConstraintType](#page-81-4)

available in the scope of the model. **Tags:**atp.EnumerationLiteralIndex=0

available in the scope of the model. **Tags:**atp.EnumerationLiteralIndex=1

*Note* This is used to describe the type of the occurrence of an event within a given time interval.

Platform

<span id="page-83-0"></span>**3.6.4.1 SynchronizationTimingConstraint on Event Chains**

Identifiable Traceable TimingConstraint

SynchronizationTimingConstraint + eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum [0..1]

> MultidimensionalTime + cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

synchronization) they shall have the same stimulus event (fork).

**Figure 3.50: Synchronization Timing Constraint on Event Chains**

The purpose of the [SynchronizationTimingConstraint](#page-81-2) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. In the former case (stimulus synchronization) the referenced event chains shall have the same response event (join), or in the latter case (response

The [SynchronizationTimingConstraint](#page-81-2) is characterized by the following pa-

The parameters are described in the following and are illustrated in Figure [3.51](#page-84-0) and

**Tolerance** The parameter [tolerance](#page-81-5) specifies the time interval within which the ref-

**Event Occurrence Kind** The optional parameter [eventOccurrenceKind](#page-81-3) specifies

84 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

occur multiple times (multiple occurrences) in the given time interval.

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

whether the referenced events shall occur only once (single occurrence) or may

+tolerance 0..1

«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

rameters:

Figure [3.52.](#page-84-1)

• Tolerance

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

«enumeration» EventOccurrenceKindEnum singleOccurrence multipleOccurrences

Platform

AUTOSAR AP R22-11

TimingDescription

TimingDescriptionEventChain + isPipeliningPermitted: Boolean [0..1]

+scope 0..\*

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-81-4)

<span id="page-84-2"></span>**[constr\_4580]**{DRAFT} **[SynchronizationTimingConstraint](#page-81-2) shall reference at least two event chains** dIn the case, that the [SynchronizationTimingCon](#page-81-2)[straint](#page-81-2) is imposed on event chains then at least two (2) timing description event

<span id="page-84-3"></span>**[constr\_4587]**{DRAFT} **Specifying attribute [synchronizationConstraintType](#page-81-4)** dThe attribute [synchronizationConstraintType](#page-81-4) shall be specified if the [Syn-](#page-81-2)

<span id="page-84-0"></span>**Figure 3.51: Parameters characterizing the Synchronization Timing Constraint imposed**

<span id="page-84-1"></span>**Figure 3.52: Parameters characterizing the Synchronization Timing Constraint imposed**

An example for synchronizing on *stimuli* of event chains would be an adaptive cruise control that expects data from different sensors, which shall be sampled (quasi) simul-

85 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[chronizationTimingConstraint](#page-81-2) is imposed on event chains.c*()*

chains shall be referenced.c*()*

**on the stimulus events of event chains.**

**on the response events of event chains.**

taneously with respect to a predefined tolerance.

[straintType](#page-81-4) specifies whether the [SynchronizationTimingConstraint](#page-81-2) is imposed on the stimulus or response events of the referenced event chains.

Platform

An example for synchronizing on *responses* of event chains would be the blinking of different indicator lights, which shall occur (quasi) simultaneously with respect to a

As mentioned above, the purpose of the [SynchronizationTimingConstraint](#page-81-2) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. However, in some cases the complete event chains are not entirely known, or not available in the scope of the model, at the point in time the timing constraint shall be specified. For this purpose, the AUTOSAR Timing Extensions allow the specification of synchronization constraints on events. In this case, the events referenced by the constraint are related implicitly, because they have a common stimulus (in case of constraint type [responseSynchronization](#page-82-2) or a common response (in case of constraint type [stimulusSynchronization](#page-82-3) not known

At a later stage during the development, when the refined software architecture exposes the complete event chains (e.g. because the common stimulus gets known), the respective event chains shall be specified and associated with a [Synchronization-](#page-81-2)[TimingConstraint](#page-81-2) on event chains (see [3.6.4.1\)](#page-83-0) in order to refine the previously

**Figure 3.53: Synchronization Timing Constraint on Events**

86 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-85-0"></span>**3.6.4.2 SynchronizationTimingConstraint on Events**

yet, or not available in the scope of the model.

defined [SynchronizationTimingConstraint](#page-81-2) on events.

SynchronizationTimingConstraint

MultidimensionalTime + cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

+ eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum [0..1]

+tolerance 0..1

Identifiable Traceable TimingConstraint

predefined tolerance.

«enumeration» EventOccurrenceKindEnum

«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

 singleOccurrence multipleOccurrences Platform

AUTOSAR AP R22-11

TimingDescription

TimingDescriptionEvent

+scopeEvent

0..\*

The purpose of the [SynchronizationTimingConstraint](#page-81-2) is to impose a synchronization constraint among the occurrences of two or more events. The [Synchroniza-](#page-81-2)

[tionTimingConstraint](#page-81-2) is characterized by the following parameters:

The parameters are described in the following and are illustrated in Figure [3.54.](#page-86-0)

**Tolerance** The parameter [tolerance](#page-81-5) specifies the time interval within which the ref-

**Event Occurrence Kind** The parameter [eventOccurrenceKind](#page-81-3) specifies whether

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-81-4)

<span id="page-86-1"></span>**[constr\_4579]**{DRAFT} **[SynchronizationTimingConstraint](#page-81-2) shall reference at least two events** dIn the case, that the [SynchronizationTimingConstraint](#page-81-2) is imposed on events then at least two (2) timing description events shall be referenced.c

<span id="page-86-2"></span>**[constr\_4586]**{DRAFT} **Specifying attribute [synchronizationConstraintType](#page-81-4)** dThe attribute [synchronizationConstraintType](#page-81-4) shall be specified if the [Syn-](#page-81-2)

<span id="page-86-0"></span>**Figure 3.54: Parameter characterizing the Synchronization Constraint**

87 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[nizationTimingConstraint](#page-81-2) have a common stimulus or response.

multiple times (multiple occurrences) in the given time interval.

[chronizationTimingConstraint](#page-81-2) is imposed on events.c*()*

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

the referenced events shall occur only once (single occurrence) or may occur

[straintType](#page-81-4) specifies whether the associated events of the [Synchro-](#page-81-2)

• Tolerance

*()*

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

Platform

<span id="page-87-1"></span>**[TPS\_TIMEX\_00081]**{DRAFT} **[OffsetTimingConstraint](#page-87-2) specifies offset between occurrences of events** dThe element [OffsetTimingConstraint](#page-87-2) is used to specify an offset between the occurrences of two timing description events.c*[\(RS\\_-](#page-11-1)*

An [OffsetTimingConstraint](#page-87-2) bounds the time offset between the occurrence of two timing events, without requiring a direct functional dependency between the source

<span id="page-87-2"></span>**Figure 3.55: Offset Timing Constraint**

*Note* Bounds the time offset between the occurrence of two timing events, without requiring a direct functional

If the target event occurs, it is expected to occur earliest with the minimum, and latest with the maximum offset relatively after the occurrence of the source event. Note: not every source event occurrence shall

In contrast to LatencyTimingConstraint, there shall not necessarily be a causal dependency between the

after the occurrence of the source event.

**Tags:**xml.sequenceOffset=20

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::OffsetConstraint

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-105-2)*, *[Traceable](#page-109-1)*

maximum MultidimensionalTime 0..1 aggr The maximum offset the target event occurs relatively

5

88 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

+source 0..1

+target 0..1

<span id="page-87-0"></span>**3.6.5 OffsetTimingConstraint**

OffsetTimingConstraint

Identifiable Traceable TimingConstraint

MultidimensionalTime

+maximum 0..1

dependency between the source and the target.

*Aggregated by [TimingExtension](#page-106-0)*[.timingGuarantee,](#page-107-1) *[TimingExtension](#page-106-0)*[.timingRequirement](#page-107-2)

be followed by a target event occurrence.

source and target event.

*Attribute Type Mult. Kind Note*

+ cseCode: CseCodeType [0..1] + cseCodeFactor: Integer [0..1]

*Class* **OffsetTimingConstraint**

+minimum 0..1

and the target.

*[TIMEX\\_00001,](#page-11-1) [RS\\_TIMEX\\_00002,](#page-11-4) [RS\\_TIMEX\\_00008\)](#page-12-2)*

Platform

AUTOSAR AP R22-11

TimingDescription

TimingDescriptionEvent

the occurrence of the source event. **Tags:**xml.sequenceOffset=10

synchronized with.

the source event.

4

minimum MultidimensionalTime 0..1 aggr The mimum offset the target event occurs relatively after

target [TimingDescriptionEvent](#page-105-1) 0..1 ref The timing event which is expected to occur timely after

**Table 3.45: OffsetTimingConstraint**

<span id="page-88-1"></span>**[TPS\_TIMEX\_00089]**{DRAFT} **[TimingConstraint](#page-105-2) is a [Traceable](#page-109-1)** dThe element [TimingConstraint](#page-105-2) and all of its specializations, commonly called timing constraints,

The support for traceability [\[4\]](#page-5-3) enables one to specify relationships between timing constraints and corresponding AUTOSAR elements that satisfy those timing require-

89 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

source [TimingDescriptionEvent](#page-105-1) 0..1 ref The timing event that the target event is to be

*Class* **OffsetTimingConstraint**

<span id="page-88-0"></span>**3.6.6 Traceability of Constraints**

are traceable.c*[\(RS\\_TIMEX\\_00010\)](#page-12-5)*

ments.

Platform

<span id="page-89-0"></span>**3.7 Logical Execution Time**

Logical Execution Time (LET) is currently restricted to CP.

90 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Platform

TimingDescription

TimingConstraint

Identifiable Traceable

<span id="page-90-0"></span>**3.8 System Level Logical Execution Time**

<span id="page-90-1"></span>**3.9 Blueprinting**

blueprinted.c*[\(RS\\_TIMEX\\_00016\)](#page-12-6)*

Blueprints and its details are described in [\[4\]](#page-5-3).

PackageableElement ARElement

> AtpBlueprint AtpBlueprintable VfbTiming

AtpBlueprint AtpBlueprintable AtpType

SwComponentType

+component 0..1

Please refer to [\[8\]](#page-5-7) chapter "System Level Logical Execution Time".

<span id="page-90-2"></span>**[TPS\_TIMEX\_00091]**{DRAFT} **Blueprinting [VfbTiming](#page-18-3)** d[VfbTiming](#page-18-3) can be

The primary purpose of blueprinting [VfbTiming](#page-18-3) is to annotate Application Interfaces and attach timing constraints, like age- and periodic event triggering constraints, to events of type [TDEventVfb](#page-32-2) which reference port prototype blueprints. The concept of

TimingExtension Identifiable

«atpVariation,atpSplitable» 0..\*

0..\* «atpVariation,atpSplitable»

**Figure 3.56: VFB Timing Blueprint**

91 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

«atpVariation,atpSplitable» 0..\*

+timingDescription

+timingGuarantee

+timingRequirement

Platform

AtpInstanceRef

ARElement AtpBlueprint AtpStructureElement PortPrototypeBlueprint

ComponentInCompositionInstanceRef

AtpBlueprintable AtpPrototype

PortPrototype

+port 0..1

**Figure 3.57: [TDEventVfb](#page-32-2) Blueprint**

<span id="page-91-2"></span>**[constr\_4577]**{DRAFT} **[TDEventVfb](#page-32-2) shall reference [PortPrototypeBlueprint](#page-101-0) only in Blueprints** dAn event type [TDEventVfb](#page-32-2) only shall reference [PortProto-](#page-101-0)

<span id="page-91-3"></span>**[constr\_4578]**{DRAFT} **Only [VfbTiming](#page-18-3) shall be a Blueprint** dOnly the [VfbTiming](#page-18-3)

The AUTOSAR methodology (see [\[9\]](#page-5-8) for a general introduction) provides several welldefined process steps, and furthermore artifacts that are provided or needed by these

For each of these views a special focus of timing specification can be applied, depending on the availability of necessary information, the role a certain artifact is playing and

<span id="page-91-1"></span>**[TPS\_TIMEX\_00075]**{DRAFT} **Optional use of timing extensions** dThe elements [TimingExtension](#page-106-0), [TimingDescription](#page-105-0), and [TimingConstraint](#page-105-2) of the timing extensions are derived from the element [ARElement](#page-92-2). This enables one to deliver timing extensions in a separate document. In addition, there are no external references

92 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

from any template that point to timing extensions elements.c*[\(RS\\_TIMEX\\_00003\)](#page-11-7)*

the development phase, which is associated with the view.

0..1

+component 0..1

+portPrototypeBlueprint

TDEventVfb

TDEventVfbPort

[typeBlueprint](#page-101-0) in blueprints.c*()*

is blueprintable.c*()*

steps.

<span id="page-91-0"></span>**3.10 Methodology**

TimingDescription TimingDescriptionEvent

Platform

<span id="page-92-0"></span>**A Mentioned Class Tables**

<span id="page-92-2"></span>packages of course).

*Class ARElement* (abstract)

*Aggregated by* ARPackage.element

*Class* **AUTOSAR**

*Base ARObject*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AutosarTopLevelStructure

<span id="page-92-1"></span>**Tags:**xml.globalElement=true

*Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

UnitGroup, *UploadablePackageElement*, VehiclePackage, ViewMapSet

**Table A.1: ARElement**

*Note* Root element of an AUTOSAR description, also the root element in corresponding XML documents.

adminData AdminData 0..1 aggr This represents the administrative data of an Autosar file.

5

93 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Tags:**xml.sequenceOffset=10

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses AbstractIamRemoteSubject*, AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet,

> Allocator, ApApplicationError, ApApplicationErrorDomain, ApApplicationErrorSet, *AutosarDataType*, *BaseType*, BlueprintMappingSet, BuildActionManifest, CalibrationParameterValueSet, CanXlProps, ClientIdDefinitionSet, Collection, *CompositionPortToExecutablePortMapping*, CompuMethod,

ConsistencyNeedsBlueprintSet, ConstantSpecification, ConstantSpecificationMappingSet, CryptoElliptic CurveProps, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, CryptoSignatureScheme, DataConstr, DataExchangePoint, DataTransformationSet, DataTypeMapping Set, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2EProfileCompatibilityProps, E2EProfileConfigurationSet, EndToEndProtectionSet, Eth IpProps, EthTcpIpIcmpProps, EthTcpIpProps, EvaluatedVariantSet, [Executable,](#page-96-0) FMFeature, FMFeature Map, FMFeatureModel, FMFeatureSelectionSet, FirewallRule, FunctionGroupSet, GeneralPurpose Connection, *Grant*, *GrantDesign*, HwCategory, HwElement, HwType, IPSecConfigProps, *IdsCommon Element*, IdsDesign, InterfaceMapping, InterpolationRoutineMappingSet, KeywordSet, LTMessage CollectionToPortPrototypeMapping, LifeCycleInfoSet, LifeCycleStateDefinitionGroup, LogAndTrace MessageCollectionSet, MacSecGlobalKayProps, MacSecParticipantSet, [Machine,](#page-99-0) McFunction, Mc Group, ModeDeclarationGroup, ModeDeclarationMappingSet, PhmContributionToMachineMapping, PhysicalDimension, PhysicalDimensionMappingSet, *PlatformModuleEndpointConfiguration*, *Port Interface*, PortInterfaceMappingSet, PortInterfaceToDataTypeMapping, [PortPrototypeBlueprint,](#page-101-0) PostBuild VariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, ProcessDesign, ProcessDesign ToMachineDesignMapping, RapidPrototypingScenario, SdgDef, *SecureComProps*, SecurityEventReport ToSecurityEventDefinitionMapping, ServiceInstanceToSignalMapping, *ServiceInstanceToSwCluster DesignPortPrototypeMapping*, *ServiceInterfaceElementMapping*, ServiceInterfacePedigree, Signal ServiceTranslationPropsSet, SoftwareCluster, SoftwareClusterDesign, SoftwarePackage, SomeipData PrototypeTransformationProps, SomeipRemoteMulticastConfig, SomeipRemoteUnicastConfig, Someip SdClientEventGroupTimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroup TimingConfig, SomeipSdServerServiceInstanceConfig, StartupConfig, StateDependentFirewall, SwAddr Method, SwAxisType, *[SwComponentType](#page-103-2)*, SwRecordLayout, SwSystemconst, SwSystemconstantValue Set, [System,](#page-103-0) SystemSignal, SystemSignalGroup, *[TimingExtension](#page-106-0)*, TlsConnectionGroup, TlvDataId DefinitionSet, TransformationPropsSet, TransformationPropsToServiceInterfaceElementMapping, Unit,

Platform

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=arPackage.shortName, arPackage.variation

intended for example to represent disclaimers and legal

4

**Tags:**

FileInfoComment 0..1 aggr This represents a possibility to provide a structured

**Tags:**

notes.

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

Point.shortLabel

xml.sequenceOffset=30

xml.roleElement=true xml.sequenceOffset=-10 xml.typeElement=false

comment in an AUTOSAR file. **Stereotypes:** atpStructuredComment

<span id="page-93-0"></span>**Tags:**xml.sequenceOffset=20

0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

<span id="page-93-1"></span>vh.latestBindingTime=preCompileTime

Behavior.variationPoint.shortLabel

atp.Splitkey=internalBehavior.shortName, internal

adaptive platform.

atp.Status=draft

**Tags:**

**Table A.3: AdaptiveApplicationSwComponentType**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a service instance in

*Base [ARElement](#page-92-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Packageable*

5

94 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Element*, *Referrable*, *UploadablePackageElement*

*Subclasses ProvidedApServiceInstance*, *RequiredApServiceInstance*

AdaptiveApplicationSwComponentType for the AUTOSAR

arPackage ARPackage \* aggr This is the top level package in an AUTOSAR model.

introduction DocumentationBlock 0..1 aggr This represents an introduction on the Autosar file. It is

**Table A.2: AUTOSAR**

*Note* This meta-class represents the ability to support the formal modeling of application software on the

*Base [ARElement](#page-92-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-103-2)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

atp.recommendedPackage=AdaptiveApplicationSwComponentTypes

*Class* **AUTOSAR**

*Class* **AdaptiveApplicationSwComponentType**

*Attribute Type Mult. Kind Note*

*Class AdaptivePlatformServiceInstance* (abstract)

an abstract way. **Tags:**atp.Status=draft

**Tags:**

*Aggregated by* ARPackage.element

internalBehavior AdaptiveSwcInternal Behavior

atp.Status=draft

fileInfo Comment Platform

notifier that is defined inside of the ServiceInterface that is referenced by the ServiceInstance in the role service

getter or a field setter that is defined inside of the Service Interface that is referenced by the ServiceInstance in the

the ServiceInterface that is represented by the Service

\* aggr This aggregation allows to protect an event or a field

\* aggr This aggregation allows to protect a method or a field

\* aggr Configuration settings to secure the communication of

0..1 ref Reference to a ServiceInterfaceDeployment that identifies

4

Interface.

Instance.

<span id="page-94-1"></span>**Table A.4: AdaptivePlatformServiceInstance**

*Note* A Boolean value denotes a logical condition that is either 'true' or 'false'. It can be one of "0", "1", "true",

<span id="page-94-0"></span>**Table A.5: Boolean**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*,

*Aggregated by* ApplicationInterface.command, *AtpClassifier*.atpFeature, ClientServerInterface.operation, Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, ServiceInterface.method

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

5

95 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

**Tags:**

Point.shortLabel

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

vh.latestBindingTime=blueprintDerivationTime

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

**Tags:**atp.Status=draft

role serviceInterface **Tags:**atp.Status=draft

ServiceInterface elements. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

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

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

e2eEvent ProtectionProps

e2eMethod ProtectionProps

secureCom Config

argument (ordered)

serviceInterface Deployment

*Primitive* **Boolean**

Platform

Errors as a possible error raised by the enclosing Client

group of ApApplicationErrors as one model element instead of having to refer to all the represented Ap

method (true) or not (false). **Tags:**atp.Status=draft

ApplicationErrors separately. **Tags:**atp.Status=draft

\* aggr The instantiated components that are part of this

vh.latestBindingTime=postBuild

Details are refined by subclasses.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=component.shortName, component.variation

connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType.

The aggregation of SwConnectors is subject to variability

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with AssemblySw Connectors between ApplicationSwComponentTypes and ServiceSwComponentTypes during the ECU integration.

atp.Splitkey=connector.shortName, connector.variation

with the purpose to support variant data flow.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

ServerOperation. **Tags:**atp.Status=draft

ApApplicationErrorSet \* ref This reference represents the ability to refer to an entire

ComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means, hierarchical

composition.

Point.shortLabel

**Tags:**

**Tags:**

5

96 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Point.shortLabel

4

fireAndForget [Boolean](#page-94-1) 0..1 attr This attribute defines whether this method is a fire&forget

possibleApError ApApplicationError \* ref This reference identifies AdaptivePlatformApplication

<span id="page-95-0"></span>**Table A.6: ClientServerOperation**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by Sw

*Base [ARElement](#page-92-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

*[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-103-2)*

*Class* **ClientServerOperation**

*Class* **CompositionSwComponentType**

*Aggregated by* ARPackage.element

<span id="page-95-1"></span>[Prototype](#page-103-1)

component [SwComponent](#page-103-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Attribute Type Mult. Kind Note*

structures of software-components can be created. **Tags:**atp.recommendedPackage=SwComponentTypes

possibleApError

Set

Platform

applied for initValues of PPortComSpecs and RPortCom

\* ref Reference to the ConstantSpecificationMapping to be

**Tags:**atp.Splitkey=constantValueMapping

**Tags:**atp.Splitkey=dataTypeMapping

used ApplicationDataTypes in ServiceInterfaces.

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

platform implementation. **Tags:**atp.Status=draft

\* aggr This aggregation contains the collection of

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

**Table A.8: Executable**

97 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

build the enclosing Executable.

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

0..1 aggr This represents the root SwCompositionPrototype of the

implementation-specific properties necessary to properly

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

4

<span id="page-96-0"></span>**Table A.7: CompositionSwComponentType**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base [ARElement](#page-92-2)*, *ARObject*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

Spec.

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

*Class* **CompositionSwComponentType**

ConstantSpecification MappingSet

*Note* This meta-class represents an executable program.

*PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=Executables

constantValue Mapping

dataType Mapping

*Class* **Executable**

**Tags:**

*Aggregated by* ARPackage.element

implementation Props

minimumTimer Granularity

reporting Behavior

rootSw Component Prototype

atp.Status=draft

Executable

ExecutionState ReportingBehavior

RootSwComponent Prototype

Enum

version StrongRevisionLabel String

ImplementationProps

Platform

*Primitive* **Float**

*Base ARObject*

*Class Identifiable* (abstract)

atpString Reference <span id="page-97-2"></span>**Tags:**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

<span id="page-97-1"></span>**Table A.9: Float**

*Note* This class represents the syntax of the formula language. The class is modeled as an abstract class in

*Subclasses* CompuGenericMath, *FMFormulaByFeaturesAndAttributes*, *SwSystemconstDependentFormula*, [TDEvent](#page-53-0)

atpReference Referrable \* ref The referable object shall yield a numerical / boolean

order to be specialized into particular use cases. For each use case the referable objects might be

value.

Referrable \* ref The referable object shall yield a string value.

<span id="page-97-0"></span>**Table A.10: FormulaExpression**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

5

98 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, [AutosarOperationArgumentInstance,](#page-53-2) [AutosarVariableInstance,](#page-53-1) *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, [ClientServerOperation,](#page-94-0) Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, DdsDomainRange, DependencyOnArtifact, DeterministicClientResourceNeeds, *DiagEventDebounceAlgorithm*, Diagnostic ConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunction InhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, E2EProfileConfiguration, End2 EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, EthernetWakeup SleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeature Relation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForgetMethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, Global TimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, Hw AttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, I SignalTriggering, *IdentCaption*, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacMulticast Group, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, MethodMapping, 5

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

*Note* An instance of Float is an element from the set of real numbers.

*Package* M2::AUTOSARTemplates::GenericStructure::FormulaLanguage

[OccurrenceExpressionFormula,](#page-53-0) TimingConditionFormula

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

xml.xsd.customType=FLOAT xml.xsd.type=double

*Class* <<atpMixedString>> *FormulaExpression* (abstract)

specified in the specialization.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

Platform

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-98-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

5

99 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

question is built or is used. Therefore it is a

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes. **Tags:**xml.sequenceOffset=-25

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

4 ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, Pdu Triggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessTo MachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, [RootSw](#page-102-1) [CompositionPrototype,](#page-102-1) RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec OcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *Secure CommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *Time BaseResource*, *[TimingClock](#page-104-0)*, TimingClockSyncAccuracy, TimingCondition, *[TimingConstraint](#page-105-2)*, *[Timing](#page-105-0) [Description](#page-105-0)*, [TimingExtensionResource,](#page-108-1) [TimingModeInstance,](#page-108-0) TlsCryptoCipherSuite, TlsCryptoCipher SuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, Ucm Step, VariableAccess, VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

*Class Identifiable* (abstract)

*Attribute Type Mult. Kind Note*

desc MultiLanguageOverview Paragraph

Platform

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

**Tags:**

**Tags:**

5

100 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

atp.Status=draft

implementing. **Tags:**atp.Status=draft

atp.Status=draft

termination of applications. **Tags:**atp.Status=draft

**Stereotypes:** atpSplitable

are running on the machine. **Stereotypes:** atpSplitable

on the level of the enclosing Machine.

\* aggr Configuration of Adaptive Autosar module instances that

atp.Splitkey=moduleInstantiation.shortName

atp.Splitkey=environmentVariable

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

given Machine with respect to the launching and

variables that shall be added to the environment defined

4

**Table A.11: Identifiable**

*Base [ARElement](#page-92-2)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

machineDesign MachineDesign 0..1 ref Reference to the MachineDesign this Machine is

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest *Note* Machine that represents an Adaptive Autosar Software Stack.

atp.recommendedPackage=Machines

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

*Class* **Machine**

default Application Timeout

environment Variable

module Instantiation <span id="page-99-0"></span>**Tags:**

atp.Status=draft

AdaptiveModule Instantiation

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note* Platform

4

processor Processor \* aggr This represents the collection of processors owned by the

**Table A.12: Machine**

*Note* This primitive specifies a numerical value. It can be denoted in different formats such as Decimal, Octal,

<span id="page-100-1"></span>**Table A.13: Numerical**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-97-0)*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-100-0"></span>**Table A.14: PPortPrototype**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*

5

101 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

**Stereotypes:** isOfType

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

<span id="page-100-2"></span>Hexadecimal, Float. See the xsd pattern for details.

expressed in decimal or float notation.

xml.xsd.customType=NUMERICAL-VALUE

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*MultilanguageReferrable*, *[PortPrototype](#page-100-0)*, *Referrable*

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-103-2)*[.port](#page-103-3) *Attribute Type Mult. Kind Note*

enclosing machine. **Tags:**atp.Status=draft

**Tags:**

Name atp.Status=draft

The value can be expressed in octal, hexadecimal, binary representation. Negative numbers can only be

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

**Tags:**atp.Status=draft

configuration settings to crypto module entities.

0..1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

atp.Splitkey=secureCommunicationDeployment.short

*Class* **Machine**

SecureCommunication

Deployment

TrustedPlatform ExecutableLaunch BehaviorEnum

secure Communication Deployment

trustedPlatform Executable LaunchBehavior

*Primitive* **Numerical**

**Tags:**

*Class* **PPortPrototype**

*Class PortPrototype* (abstract)

existence of ports.

provided Interface xml.xsd.type=string

Platform

4

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Port

*Base [ARElement](#page-92-2)*, *ARObject*, *AtpBlueprint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Collectable Element*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

interface PortInterface 1 ref This is the interface for which the blueprint is defined. It

**Table A.16: PortPrototypeBlueprint**

102 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Tags:**atp.recommendedPackage=PortPrototypeBlueprints

<span id="page-101-0"></span>**Table A.15: PortPrototype**

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by referring to a particular

PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized Port

PPortComSpec \* aggr Provided communication attributes per interface element

interface element.

RPortComSpec \* aggr Required communication attributes, one for each

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

\* aggr Collection of annotations of this ports sender/receiver

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

(data element or operation).

may be a blueprint itself or a standardized PortInterface

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

**Tags:**atp.Status=draft

communication.

*Class PortPrototype* (abstract)

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

ProtoypeBlueprint

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

Interfaces.

initValue PortPrototypeBlueprint InitValue

*Class* **PortPrototypeBlueprint**

Annotation

IoHwAbstractionServer

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

triggerPort Annotation

providedCom Spec

requiredCom Spec

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-103-2)*[.port](#page-103-3) *Attribute Type Mult. Kind Note* Platform

*Class* **RPortPrototype**

required Interface

software Composition

invalidation Policy

Set

metaDataItem

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-102-0"></span>*MultilanguageReferrable*, *[PortPrototype](#page-100-0)*, *Referrable*

interconnected using SwConnectorPrototypes.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

*Aggregated by AtpClassifier*.atpFeature, [System.](#page-103-0)[rootSoftwareComposition](#page-104-1) *Attribute Type Mult. Kind Note*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-92-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-109-0) \* aggr The data elements of this SenderReceiverInterface.

*DataInterface*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

ReceiverInterface

<span id="page-102-3"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

**Table A.19: SenderReceiverInterface**

103 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-97-0)*,

PortInterface 0..1 tref The interface that this port requires.

<span id="page-102-1"></span>**Table A.17: RPortPrototype**

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within a

According to the use case of the System, this may for example be a more or less complete VFB description, the software of a System Extract or the software of a flat ECU Extract with only atomic SWCs. Therefore the RootSwComposition will only occasionally contain all atomic software components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level

software composition will often contain empty compositions which represent subsystems.

<span id="page-102-2"></span>**Table A.18: RootSwCompositionPrototype**

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port Prototypes, PortInterfaces, VariableDataPrototypes, SwcInternalBehavior etc.), and their ports are

1 tref We assume that there is exactly one top-level composition

**Stereotypes:** isOfType

that includes all Component instances of the system.

associated with dataElements of the enclosing Sender

**Stereotypes:** isOfType

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-103-2)*[.port](#page-103-3) *Attribute Type Mult. Kind Note*

*Class* **RootSwCompositionPrototype**

given System.

[CompositionSw](#page-95-0) [ComponentType](#page-95-0)

*Class* **SenderReceiverInterface**

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::SystemTemplate

Platform

**Stereotypes:** isOfType

Type can communicate.

PortPrototypes.

**Tags:**

Label

**Tags:**

**Tags:**

<span id="page-103-0"></span>**Table A.21: SwComponentType**

5

104 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Point.shortLabel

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

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

SwComponent Documentation

*Package* M2::AUTOSARTemplates::SystemTemplate *Note* The top level element of the System Description.

**Tags:**atp.recommendedPackage=Systems

*Aggregated by* ARPackage.element

swComponent Documentation

*Class* **System**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-95-0)[component](#page-95-1)

type [SwComponentType](#page-103-2) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*

<span id="page-103-2"></span><span id="page-103-1"></span>**Table A.20: SwComponentPrototype**

*Base [ARElement](#page-92-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Subclasses* [AdaptiveApplicationSwComponentType,](#page-93-0) *AtomicSwComponentType*, [CompositionSwComponentType,](#page-95-0)

<span id="page-103-3"></span>port [PortPrototype](#page-100-0) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

ParameterSwComponentType

*Attribute Type Mult. Kind Note*

Platform

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

Communication and Topology.

Elements can be optional.

**Tags:**

System.

**Tags:**

**Tags:**

PositiveInteger 0..1 attr Length of the partial networking request release

System Description.

Point.shortLabel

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

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

is defined in bytes as an index starting with 0.

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

4

*Base [ARElement](#page-92-2)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

mapping SystemMapping \* aggr Aggregation of all mapping aspects relevant in the

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

systemVersion RevisionLabelString 1 attr Version number of the System Description.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingClock

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*

<span id="page-104-0"></span>**Table A.22: System**

5

105 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Class* **System**

interpolation Routine MappingSet

pncVector Length

rootSoftware Composition

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> InterpolationRoutine MappingSet

> [RootSwComposition](#page-102-1)

<span id="page-104-1"></span>[Prototype](#page-102-1)

*Class TimingClock* (abstract)

*Subclasses* TDLETZoneClock

*Note* Describes an abstract clock.

*Aggregated by [TimingExtension](#page-106-0)*[.timingClock](#page-107-3)

**Tags:**atp.Status=draft

Platform

4

<span id="page-105-2"></span>**Table A.23: TimingClock**

GlobalTimeDomain 0..1 ref Refers to a physical time base reference on the

**Tags:**

A concrete timing constraint is used to bound the timing behavior of the model elements in its scope.

holds.

respective platform level

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

atp.Splitkey=platformTimeBase.globalTimeDomain, platformTimeBase.variationPoint.shortLabel

other words it specifies the condition the timing constraint

*Class TimingClock* (abstract)

*Class TimingConstraint* (abstract)

*Class TimingDescription* (abstract)

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

*Class TimingDescriptionEvent* (abstract)

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

<span id="page-105-3"></span>platformTime Base

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[Traceable](#page-109-1)*

*Aggregated by [TimingExtension](#page-106-0)*[.timingGuarantee,](#page-107-1) *[TimingExtension](#page-106-0)*[.timingRequirement](#page-107-2)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-105-0)*

*Subclasses TDEventCom*, [TDEventComplex,](#page-48-2) *TDEventSLLET*, *[TDEventServiceInstance](#page-39-0)*, *[TDEventVfb](#page-32-2)*

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable Subclasses [TimingDescriptionEvent](#page-105-1)*, [TimingDescriptionEventChain](#page-106-1)

*Attribute Type Mult. Kind Note* – – – – –

different types of events are defined.

event types use the prefix TD.

[SynchronizationTimingConstraint](#page-81-2)

*Attribute Type Mult. Kind Note*

*Note* The abstract parent class of different timing constraints supported by the Timing extension.

*Subclasses* [AgeConstraint,](#page-80-0) *[EventTriggeringConstraint](#page-60-2)*, [LatencyTimingConstraint,](#page-78-0) [OffsetTimingConstraint,](#page-87-2)

timingCondition TimingCondition 0..1 ref A timing condition the timing constraint depends on. In

<span id="page-105-0"></span>**Table A.24: TimingConstraint**

*Note* The abstract parent class of the model elements that are used to define the scope of a timing constraint.

<span id="page-105-1"></span>**Table A.25: TimingDescription**

*Note* A timing event is the abstract representation of a specific system behavior – that can be observed at

5

106 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

runtime – in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on the system, and the level of abstraction

In order to avoid confusion with existing event descriptions in the AUTOSAR templates the timing specific

Platform

shall use pipelined execution or not i.e. "permitted pipelining property" If TRUE, then the scheduled entities must implement pipelining. If FALSE or undefined, no

4

clockReference [TimingClock](#page-104-0) 0..1 ref Optional reference to a clock that holds the time base for

**Table A.26: TimingDescriptionEvent**

*Note* An event chain describes the causal order for a set of functionally dependent timing events. Each event

<span id="page-106-3"></span>response [TimingDescriptionEvent](#page-105-1) 0..1 ref The response event representing the point in time where

<span id="page-106-2"></span>stimulus [TimingDescriptionEvent](#page-105-1) 0..1 ref The stimulus event representing the point in time where

<span id="page-106-0"></span>**Table A.27: TimingDescriptionEventChain**

*Base [ARElement](#page-92-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Packageable*

5

107 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

an TD event.

chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically decomposed into an arbitrary number of sub-chains, so called *event chain*

[Boolean](#page-94-1) 0..1 attr States whether the scheduled entities in an LET interval

pipelining applies. **Tags:**atp.Status=draft

of sub-chains.

Depending on the specific timing extension the timing descriptions and timing constraints, that can be

the event chain is terminated. **Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

the event chain is activated. **Tags:**xml.sequenceOffset=10

\* ref A composed event chain consists of an arbitrary number

**Tags:**atp.Status=draft

<span id="page-106-1"></span>0..1 aggr The occurrence expression for this event.

*Class TimingDescriptionEvent* (abstract)

<span id="page-106-5"></span>[TDEventOccurrence](#page-52-0) [Expression](#page-52-0)

*Class* **TimingDescriptionEventChain**

*segments*.

<span id="page-106-4"></span>segment [TimingDescriptionEvent](#page-106-1) [Chain](#page-106-1)

*Class TimingExtension* (abstract)

*Aggregated by* ARPackage.element

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

*Aggregated by [TimingExtension](#page-106-0)*[.timingDescription](#page-107-0)

*Attribute Type Mult. Kind Note*

occurrence Expression

isPipelining Permitted

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingExtensions *Note* The abstract parent class of the different template specific timing extensions.

used to specify the timing behavior, are restricted.

*Subclasses* [ExecutableTiming,](#page-18-4) [MachineTiming,](#page-21-3) [ServiceTiming,](#page-20-4) [SystemTiming,](#page-20-3) [VfbTiming](#page-18-3)

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-105-0)*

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

<span id="page-107-0"></span>[TimingDescription](#page-105-0) \* aggr The timing descriptions that belong to a specific timing specification.

**Tags:**

<span id="page-107-1"></span>[TimingConstraint](#page-105-2) \* aggr The timing constraints that belong to a specific timing

**Tags:**

<span id="page-107-2"></span>[TimingConstraint](#page-105-2) \* aggr The timing constraints that belong to a specific timing

**Tags:**

5

108 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-107-5"></span>timingCondition TimingCondition \* aggr The timing condition specifies a specific condition.

atp.Status=draft

atp.Status=draft

<span id="page-107-3"></span>timingClock [TimingClock](#page-104-0) \* aggr A list of abstract model Clocks.

*Class TimingExtension* (abstract)

<span id="page-107-4"></span>TimingClockSync Accuracy

timingClock SyncAccuracy

timing Description

timing Guarantee

timing Requirement Platform

referred from within a timing condition formula of a timing

**Tags:**atp.Splitkey=timingResource.shortName

\* aggr This refers to an instance reference of an argument of an

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Mode.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr This refers to an instance reference of a variable. **Stereotypes:** atpSplitable; atpVariation

> Variable.variationPoint.shortLabel vh.latestBindingTime=postBuild

0..1 aggr This refers to a specific mode declaration in the given

atp.Splitkey=timingMode.shortName, timing

atp.Splitkey=timingVariable.shortName, timing

Argument.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=timingArgument.shortName, timing

operation call.

declaration.

**Tags:**

**Tags:**

group. This is used in a timing condition formula as an operand of the unary timing function TIMEX\_mode Active to check whether the mode declaration is active at the point in time this expression is evaluated.

context.

<span id="page-108-0"></span>**Table A.29: TimingExtensionResource**

*Note* This class specifies the mode declaration to be checked in a specific instance of a mode declaration

**Table A.30: TimingModeInstance**

109 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Tags:**

0..1 aggr The timing resource contains all instance references

**Stereotypes:** atpSplitable

4

<span id="page-108-1"></span>**Table A.28: TimingExtension**

*Note* A TimingExtensionResource provides the capability to contain instance references referred from within a

<span id="page-108-5"></span>timingMode [TimingModeInstance](#page-108-0) \* aggr This refers to an instance reference of a mode

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingCondition

*Aggregated by* [TDEventOccurrenceExpression](#page-52-0)[.mode,](#page-52-4) [TimingExtensionResource.](#page-108-1)[timingMode](#page-108-5)

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-97-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

view.

*Class TimingExtension* (abstract)

<span id="page-108-4"></span>[Resource](#page-108-1)

*Class* **TimingExtensionResource**

*Aggregated by [TimingExtension](#page-106-0)*[.timingResource](#page-108-4)

<span id="page-108-3"></span>[ArgumentInstance](#page-53-2)

timingArgument [AutosarOperation](#page-53-2)

timingVariable [AutosarVariable](#page-53-1)

<span id="page-108-2"></span>[Instance](#page-53-1)

*Class* **TimingModeInstance**

modeInstance ModeInSwcBsw

InstanceRef

timing condition formula.

timingResource [TimingExtension](#page-108-1)

Platform

upstream requirements / constraints. This supports for

ProjectObjectives <- MainRequirements <- Features <-

example the bottom up tracing

RequirementSpecs <- BSW/AI **Tags:**xml.sequenceOffset=20

*Class Traceable* (abstract)

*Class* **VariableDataPrototype**

*Referrable*, *Referrable*

RunnableVariable

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Subclasses* StructuredReq, *[TimingConstraint](#page-105-2)*, TraceableTable, TraceableText

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

reference target for all Traceables. *Base ARObject*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

trace [Traceable](#page-109-1) \* ref This association represents the ability to trace to

<span id="page-109-0"></span>**Table A.31: Traceable**

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-97-0)*, *Multilanguage*

*Aggregated by* ApplicationInterface.indication, *AtpClassifier*.atpFeature, BswInternalBehavior.arTypedPerInstance

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table A.32: VariableDataPrototype**

110 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

gives the otherwise generic VariableDataPrototype a dedicated semantics.

the application software layer. VariableDataPrototype is used in various contexts and the specific context

Memory, BswModuleDescription.providedData, BswModuleDescription.requiredData, BulkNvData Descriptor.bulkNvBlock, *InternalBehavior*.staticMemory, NvBlockDescriptor.ramBlock, NvDataInterface. nvData, [SenderReceiverInterface](#page-102-2)[.dataElement,](#page-102-3) ServiceInterface.event, SwcInternalBehavior.arTypedPer InstanceMemory, SwcInternalBehavior.explicitInterRunnableVariable, SwcInternalBehavior.implicitInter

<span id="page-109-1"></span>Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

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

<span id="page-110-0"></span>**B Splitable Elements in the Scope of this Document**

in the scope of this document.

shall be treated please refer to [\[7\]](#page-5-6).

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in the following table consists of the identification of the specific model

For more information about the concept of splitable model elements and how these

[TimingClock](#page-104-0)[.platformTimeBase](#page-105-3) platformTimeBase.globalTimeDomain, platformTime

[TimingExtension](#page-106-0)[.timingClockSyncAccuracy](#page-107-4) timingClockSyncAccuracy.shortName, timingClock

[TimingExtension](#page-106-0)[.timingClock](#page-107-3) timingClock.shortName, timingClock.variation

[TimingExtension](#page-106-0)[.timingCondition](#page-107-5) timingCondition.shortName, timing

[TimingExtension](#page-106-0)[.timingDescription](#page-107-0) timingDescription.shortName, timing

[TimingExtension](#page-106-0)[.timingGuarantee](#page-107-1) timingGuarantee.shortName, timing

[TimingExtension](#page-106-0)[.timingRequirement](#page-107-2) timingRequirement.shortName, timing

[TimingExtensionResource.](#page-108-1)[timingMode](#page-108-5) timingMode.shortName, timingMode.variation

[TimingExtensionResource.](#page-108-1)[timingVariable](#page-108-2) timingVariable.shortName, timingVariable.variation

**Table B.1: Usage of splitable elements**

111 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[TimingExtension](#page-106-0)[.timingResource](#page-108-4) timingResource.shortName [TimingExtensionResource.](#page-108-1)[timingArgument](#page-108-3) timingArgument.shortName, timing

element itself and the applicable value of the tagged value atp.Splitkey.

*Name of splitable element Splitkey*

Platform

<span id="page-111-0"></span>**C Variation Points in the Scope of this Document**

and the applicable value of the tagged value vh.latestBindingTime.

[TimingClock](#page-104-0)[.platformTimeBase](#page-105-3) postBuild [TimingExtension](#page-106-0)[.timingClock](#page-107-3) postBuild [TimingExtension](#page-106-0)[.timingClockSyncAccuracy](#page-107-4) postBuild [TimingExtension](#page-106-0)[.timingCondition](#page-107-5) postBuild [TimingExtension](#page-106-0)[.timingDescription](#page-107-0) postBuild [TimingExtension](#page-106-0)[.timingGuarantee](#page-107-1) postBuild [TimingExtension](#page-106-0)[.timingRequirement](#page-107-2) postBuild [TimingExtensionResource.](#page-108-1)[timingArgument](#page-108-3) postBuild [TimingExtensionResource.](#page-108-1)[timingMode](#page-108-5) postBuild [TimingExtensionResource.](#page-108-1)[timingVariable](#page-108-2) postBuild

that contain variation points shall be treated please refer to [\[7\]](#page-5-6).

in the scope of this document.

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the following table consists of the identification of the model element itself

For more information about the concept of variation points and how model elements

**Table C.1: Usage of variation points**

112 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Variation Point Latest Binding Time*

Platform

<span id="page-112-1"></span>**D.1 Change History of this document according to AUTOSAR Re-**

[TPS\_TIMEX\_00003] [EventTriggeringConstraint](#page-60-2) specifies occurrence behavior respectively

[TPS\_TIMEX\_00006] [SynchronizationTimingConstraint](#page-81-2) specifies synchronicity constraints

[TPS\_TIMEX\_00012] [ConcretePatternEventTriggering](#page-68-0) specifies concrete pattern of occur-

[TPS\_TIMEX\_00013] [BurstPatternEventTriggering](#page-71-0) specifies burst of occurrences of events [TPS\_TIMEX\_00014] [ArbitraryEventTriggering](#page-74-2) specifies arbitrary occurrences of an event [TPS\_TIMEX\_00015] [OffsetTimingConstraint](#page-87-2) specifies offset between occurrences of events

[TPS\_TIMEX\_00017] [TDEventVariableDataPrototype](#page-33-1) specifies events observable at

5

113 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[TPS\_TIMEX\_00018] [TDEventOperation](#page-35-1) specifies events observable at client/server ports. [TPS\_TIMEX\_00019] [TDEventModeDeclaration](#page-36-0) specifies events observable at mode ports.

[TPS\_TIMEX\_00039] [TDEventTrigger](#page-37-1) specifies events observable at trigger ports

[TPS\_TIMEX\_00010] [PeriodicEventTriggering](#page-61-2) specifies periodic occurrences of events [TPS\_TIMEX\_00011] [SporadicEventTriggering](#page-66-2) specifies sporadic occurrences of events

<span id="page-112-0"></span>**D Change History**

**lease R20-11**

**Number Heading**

<span id="page-112-2"></span>**D.1.1 Added Traceables in R20-11**

[TPS\_TIMEX\_00001] Purpose of [TimingDescriptionEvent](#page-105-1)

[TPS\_TIMEX\_00005] [AgeConstraint](#page-80-0) to specify age constraints

rences of events

sender/receiver ports

model

[TPS\_TIMEX\_00009] Optional use of timing extensions

[TPS\_TIMEX\_00016] Purpose of [TDEventVfb](#page-32-2)

[TPS\_TIMEX\_00027] Purpose of [TDEventComplex](#page-48-2)

[TPS\_TIMEX\_00037] [TimingConstraint](#page-105-2) is a [Traceable](#page-109-1)

[TPS\_TIMEX\_00043] Purpose of [TDEventVfbReference](#page-32-4) [\[TPS\\_TIMEX\\_00058\]](#page-38-1) Purpose of [TDEventServiceInstance](#page-39-0)

[\[TPS\\_TIMEX\\_00059\]](#page-40-0) Purpose of [TDEventServiceInstanceEvent](#page-40-1) [\[TPS\\_TIMEX\\_00060\]](#page-41-0) Purpose of [TDEventServiceInstanceField](#page-42-0) [\[TPS\\_TIMEX\\_00061\]](#page-43-0) Purpose of [TDEventServiceInstanceMethod](#page-44-0) [\[TPS\\_TIMEX\\_00062\]](#page-45-0) Purpose of [TDEventServiceInstanceDiscovery](#page-45-1)

[TPS\_TIMEX\_00032] Purpose of [VfbTiming](#page-18-3) [TPS\_TIMEX\_00034] Purpose of [SystemTiming](#page-20-3)

[TPS\_TIMEX\_00040] Blueprinting [VfbTiming](#page-18-3)

[TPS\_TIMEX\_00042] Purpose of [TDEventVfbPort](#page-32-3)

[TPS\_TIMEX\_00002] Purpose of [TimingDescriptionEventChain](#page-106-1)

[TPS\_TIMEX\_00004] [LatencyTimingConstraint](#page-78-0) specifies latency constraints

Platform

4

**Table D.1: Added Traceables in R20-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00063\]](#page-21-2) Purpose of [MachineTiming](#page-21-3) [\[TPS\\_TIMEX\\_00064\]](#page-18-1) Purpose of [ExecutableTiming](#page-18-4) [\[TPS\\_TIMEX\\_00065\]](#page-20-1) Purpose of [ServiceTiming](#page-20-4)

<span id="page-113-0"></span>**D.1.2 Changed Traceables in R20-11**

<span id="page-113-1"></span>**D.1.3 Deleted Traceables in R20-11**

<span id="page-113-2"></span>**D.1.4 Added Constraints in R20-11**

[constr\_4500] Restricted usage of functions

[constr\_4502] Use references only as function operands

[constr\_4504] Restricted usage of [AgeConstraint](#page-80-0)

[constr\_4509] Only [VfbTiming](#page-18-3) shall be a Blueprint

[constr\_4516] Specifying event chain segments

ment [constr\_4519] Specifying [patternLength](#page-68-1)

[constr\_4517] Referencing no further event chain segments

[constr\_4501] Application rule for the occurrence expression in [TDEventComplex](#page-48-2)

[constr\_4505] Specifying minimum and maximum number of occurrences [constr\_4506] Specifying minimum inter-arrival time and pattern length [constr\_4507] Specifying pattern length, pattern jitter and patter period

[constr\_4520] Specifying attribute [synchronizationConstraintType](#page-81-4)

[constr\_4503] Restricted usage of [AutosarOperationArgumentInstance](#page-53-2) for Content Filter

[constr\_4508] [TDEventVfb](#page-32-2) shall reference [PortPrototypeBlueprint](#page-101-0) only in Blueprints

[constr\_4513] [SynchronizationTimingConstraint](#page-81-2) shall reference at least two events

[constr\_4515] Specifying stimulus and response in [TimingDescriptionEventChain](#page-106-1)

[constr\_4514] [SynchronizationTimingConstraint](#page-81-2) shall reference at least two event chains

[constr\_4518] Specifying [stimulus](#page-106-2) event and [response](#page-106-3) event of first and last event chain seg-

5

114 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Number Heading**

none

none

Platform

4

[constr\_4522] [SynchronizationTimingConstraint](#page-81-2) shall either reference events or event

**Table D.2: Added Constraints in R20-11**

<span id="page-114-2"></span>**D.2 Change History of this document according to AUTOSAR Re-**

[EventTriggeringConstraint](#page-60-2) specifies occurrence behavior

[SynchronizationTimingConstraint](#page-81-2) specifies synchronicity

[ConcretePatternEventTriggering](#page-68-0) specifies concrete pattern of

[constr\_4521] Specifying attribute [synchronizationConstraintType](#page-81-4)

[constr\_4543] Maximum value of the parameter [minimumInterArrivalTime](#page-62-1)

[constr\_4551] Use only Numericals in [TDEventOccurrenceExpression](#page-52-0)

[constr\_4544] Specifying [patternLength](#page-68-1), [patternJitter](#page-68-4) and [patternPeriod](#page-68-3)

[constr\_4552] Restricted usage of [AutosarVariableInstance](#page-53-1) for Content Filter

**Number Heading**

none

none

chains

<span id="page-114-0"></span>**D.1.5 Changed Constraints in R20-11**

<span id="page-114-1"></span>**D.1.6 Deleted Constraints in R20-11**

**lease R21-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00071\]](#page-60-1)

[\[TPS\\_TIMEX\\_00074\]](#page-81-1)

[\[TPS\\_TIMEX\\_00078\]](#page-67-1)

<span id="page-114-3"></span>**D.2.1 Added Traceables in R21-11**

[\[TPS\\_TIMEX\\_00069\]](#page-30-2) Purpose of [TimingDescriptionEvent](#page-105-1)

respectively model

[\[TPS\\_TIMEX\\_00073\]](#page-79-1) [AgeConstraint](#page-80-0) to specify age constraints

occurrences of events

constraints [\[TPS\\_TIMEX\\_00075\]](#page-91-1) Optional use of timing extensions

[\[TPS\\_TIMEX\\_00070\]](#page-23-1) Purpose of [TimingDescriptionEventChain](#page-106-1)

[\[TPS\\_TIMEX\\_00072\]](#page-76-1) [LatencyTimingConstraint](#page-78-0) specifies latency constraints

[\[TPS\\_TIMEX\\_00076\]](#page-61-1) [PeriodicEventTriggering](#page-61-2) specifies periodic occurrences of events [\[TPS\\_TIMEX\\_00077\]](#page-66-1) [SporadicEventTriggering](#page-66-2) specifies sporadic occurrences of events

5

115 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Platform

4

[\[TPS\\_TIMEX\\_00079\]](#page-70-1) [BurstPatternEventTriggering](#page-71-0) specifies burst of occurrences of events [\[TPS\\_TIMEX\\_00080\]](#page-74-1) [ArbitraryEventTriggering](#page-74-2) specifies arbitrary occurrences of an event

[\[TPS\\_TIMEX\\_00084\]](#page-34-0) [TDEventOperation](#page-35-1) specifies events observable at client/server ports. [\[TPS\\_TIMEX\\_00085\]](#page-35-0) [TDEventModeDeclaration](#page-36-0) specifies events observable at mode ports.

**Table D.3: Added Traceables in R21-11**

[\[TPS\\_TIMEX\\_00090\]](#page-37-0) [TDEventTrigger](#page-37-1) specifies events observable at trigger ports

[OffsetTimingConstraint](#page-87-2) specifies offset between occurrences of

[TDEventVariableDataPrototype](#page-33-1) specifies events observable at

**Number Heading**

events

[\[TPS\\_TIMEX\\_00086\]](#page-47-1) Purpose of [TDEventComplex](#page-48-2)

[\[TPS\\_TIMEX\\_00089\]](#page-88-1) [TimingConstraint](#page-105-2) is a [Traceable](#page-109-1)

[\[TPS\\_TIMEX\\_00093\]](#page-32-1) Purpose of [TDEventVfbReference](#page-32-4)

[TPS\_TIMEX\_00001] Purpose of [TimingDescriptionEvent](#page-105-1)

respectively model

[TPS\_TIMEX\_00005] [AgeConstraint](#page-80-0) to specify age constraints

constraints [TPS\_TIMEX\_00009] Optional use of timing extensions

[TPS\_TIMEX\_00002] Purpose of [TimingDescriptionEventChain](#page-106-1)

[TPS\_TIMEX\_00003] [EventTriggeringConstraint](#page-60-2) specifies occurrence behavior

[TPS\_TIMEX\_00006] [SynchronizationTimingConstraint](#page-81-2) specifies synchronicity

[TPS\_TIMEX\_00010] [PeriodicEventTriggering](#page-61-2) specifies periodic occurrences of events 5

116 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[TPS\_TIMEX\_00004] [LatencyTimingConstraint](#page-78-0) specifies latency constraints

[\[TPS\\_TIMEX\\_00087\]](#page-18-2) Purpose of [VfbTiming](#page-18-3) [\[TPS\\_TIMEX\\_00088\]](#page-20-2) Purpose of [SystemTiming](#page-20-3)

[\[TPS\\_TIMEX\\_00091\]](#page-90-2) Blueprinting [VfbTiming](#page-18-3)

<span id="page-115-0"></span>**D.2.2 Changed Traceables in R21-11**

<span id="page-115-1"></span>**D.2.3 Deleted Traceables in R21-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00092\]](#page-32-0) Purpose of [TDEventVfbPort](#page-32-3)

sender/receiver ports

[\[TPS\\_TIMEX\\_00082\]](#page-31-1) Purpose of [TDEventVfb](#page-32-2)

[\[TPS\\_TIMEX\\_00081\]](#page-87-1)

[\[TPS\\_TIMEX\\_00083\]](#page-33-0)

none

Platform

4

[TPS\_TIMEX\_00013] [BurstPatternEventTriggering](#page-71-0) specifies burst of occurrences of events [TPS\_TIMEX\_00014] [ArbitraryEventTriggering](#page-74-2) specifies arbitrary occurrences of an event

[TPS\_TIMEX\_00011] [SporadicEventTriggering](#page-66-2) specifies sporadic occurrences of events [TPS\_TIMEX\_00012] [ConcretePatternEventTriggering](#page-68-0) specifies concrete pattern of

[TPS\_TIMEX\_00015] [OffsetTimingConstraint](#page-87-2) specifies offset between occurrences of

[TPS\_TIMEX\_00017] [TDEventVariableDataPrototype](#page-33-1) specifies events observable at

[TPS\_TIMEX\_00039] [TDEventTrigger](#page-37-1) specifies events observable at trigger ports

[\[constr\\_4570\]](#page-50-1) Application rule for the occurrence expression in [TDEventComplex](#page-48-2)

[\[constr\\_4574\]](#page-72-0) Specifying minimum and maximum number of occurrences [\[constr\\_4575\]](#page-72-1) Specifying minimum inter-arrival time and pattern length [\[constr\\_4576\]](#page-72-2) Specifying pattern length, pattern jitter and patter period

[\[constr\\_4572\]](#page-56-0) Restricted usage of [AutosarOperationArgumentInstance](#page-53-2) for Content Filter

[\[constr\\_4577\]](#page-91-2) [TDEventVfb](#page-32-2) shall reference [PortPrototypeBlueprint](#page-101-0) only in Blueprints

[\[constr\\_4579\]](#page-86-1) [SynchronizationTimingConstraint](#page-81-2) shall reference at least two events

[\[constr\\_4580\]](#page-84-2) [SynchronizationTimingConstraint](#page-81-2) shall reference at least two event chains 5

117 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[TPS\_TIMEX\_00018] [TDEventOperation](#page-35-1) specifies events observable at client/server ports. [TPS\_TIMEX\_00019] [TDEventModeDeclaration](#page-36-0) specifies events observable at mode ports.

**Table D.4: Deleted Traceables in R21-11**

occurrences of events

sender/receiver ports

events

[TPS\_TIMEX\_00027] Purpose of [TDEventComplex](#page-48-2)

[TPS\_TIMEX\_00037] [TimingConstraint](#page-105-2) is a [Traceable](#page-109-1)

[TPS\_TIMEX\_00043] Purpose of [TDEventVfbReference](#page-32-4)

[TPS\_TIMEX\_00032] Purpose of [VfbTiming](#page-18-3) [TPS\_TIMEX\_00034] Purpose of [SystemTiming](#page-20-3)

[TPS\_TIMEX\_00040] Blueprinting [VfbTiming](#page-18-3)

<span id="page-116-0"></span>**D.2.4 Added Constraints in R21-11**

[\[constr\\_4569\]](#page-50-2) Restricted usage of functions

[\[constr\\_4571\]](#page-50-3) Use references only as function operands

[\[constr\\_4573\]](#page-80-1) Restricted usage of [AgeConstraint](#page-80-0)

[\[constr\\_4578\]](#page-91-3) Only [VfbTiming](#page-18-3) shall be a Blueprint

**Number Heading**

[TPS\_TIMEX\_00042] Purpose of [TDEventVfbPort](#page-32-3)

[TPS\_TIMEX\_00016] Purpose of [TDEventVfb](#page-32-2)

**Number Heading**

Platform

4

Specifying [stimulus](#page-106-2) event and [response](#page-106-3) event of first and last event chain

[SynchronizationTimingConstraint](#page-81-2) shall either reference events or event

[\[constr\\_4581\]](#page-23-3) Specifying stimulus and response in [TimingDescriptionEventChain](#page-106-1)

**Number Heading**

[\[constr\\_4584\]](#page-24-6)

[\[constr\\_4588\]](#page-82-4)

none

[\[constr\\_4582\]](#page-24-4) Specifying event chain segments

segment [\[constr\\_4585\]](#page-69-1) Specifying [patternLength](#page-68-1)

chains

<span id="page-117-0"></span>**D.2.5 Changed Constraints in R21-11**

<span id="page-117-1"></span>**D.2.6 Deleted Constraints in R21-11**

[constr\_4500] Restricted usage of functions

[constr\_4502] Use references only as function operands

[constr\_4504] Restricted usage of [AgeConstraint](#page-80-0)

[constr\_4509] Only [VfbTiming](#page-18-3) shall be a Blueprint

**Number Heading**

[\[constr\\_4583\]](#page-24-5) Referencing no further event chain segments

[\[constr\\_4586\]](#page-86-2) Specifying attribute [synchronizationConstraintType](#page-81-4) [\[constr\\_4587\]](#page-84-3) Specifying attribute [synchronizationConstraintType](#page-81-4)

[\[constr\\_4589\]](#page-62-2) Maximum value of the parameter [minimumInterArrivalTime](#page-62-1)

[\[constr\\_4591\]](#page-50-0) Use only Numericals in [TDEventOccurrenceExpression](#page-52-0)

[\[constr\\_4590\]](#page-69-2) Specifying [patternLength](#page-68-1), [patternJitter](#page-68-4) and [patternPeriod](#page-68-3)

[\[constr\\_4592\]](#page-56-1) Restricted usage of [AutosarVariableInstance](#page-53-1) for Content Filter

[constr\_4501] Application rule for the occurrence expression in [TDEventComplex](#page-48-2)

[constr\_4505] Specifying minimum and maximum number of occurrences [constr\_4506] Specifying minimum inter-arrival time and pattern length [constr\_4507] Specifying pattern length, pattern jitter and patter period

[constr\_4503] Restricted usage of [AutosarOperationArgumentInstance](#page-53-2) for Content Filter

[constr\_4508] [TDEventVfb](#page-32-2) shall reference [PortPrototypeBlueprint](#page-101-0) only in Blueprints

[constr\_4513] [SynchronizationTimingConstraint](#page-81-2) shall reference at least two events

[constr\_4515] Specifying stimulus and response in [TimingDescriptionEventChain](#page-106-1)

[constr\_4514] [SynchronizationTimingConstraint](#page-81-2) shall reference at least two event chains

5

118 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Table D.5: Added Constraints in R21-11**

Platform

4

[constr\_4518] Specifying [stimulus](#page-106-2) event and [response](#page-106-3) event of first and last event chain

[constr\_4522] [SynchronizationTimingConstraint](#page-81-2) shall either reference events or event

**Table D.6: Deleted Constraints in R21-11**

<span id="page-118-0"></span>**D.3 Change History of this document according to AUTOSAR Re-**

**Table D.7: Added Traceables in R22-11**

119 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Standardized [category](#page-98-0)s of [TimingDescriptionEvent](#page-105-1) in Adaptive

Standardized [category](#page-98-0)s of [TimingDescriptionEventChain](#page-106-1) in

**Number Heading**

[constr\_4516] Specifying event chain segments

segment [constr\_4519] Specifying [patternLength](#page-68-1)

chains

**lease R22-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00094\]](#page-31-6)

[\[TPS\\_TIMEX\\_00095\]](#page-23-4)

none

none

<span id="page-118-1"></span>**D.3.1 Added Traceables in R22-11**

<span id="page-118-2"></span>**D.3.2 Changed Traceables in R22-11**

<span id="page-118-3"></span>**D.3.3 Deleted Traceables in R22-11**

Platform

Adaptive Platform

[constr\_4517] Referencing no further event chain segments

[constr\_4520] Specifying attribute [synchronizationConstraintType](#page-81-4) [constr\_4521] Specifying attribute [synchronizationConstraintType](#page-81-4)

[constr\_4543] Maximum value of the parameter [minimumInterArrivalTime](#page-62-1)

[constr\_4551] Use only Numericals in [TDEventOccurrenceExpression](#page-52-0)

[constr\_4544] Specifying [patternLength](#page-68-1), [patternJitter](#page-68-4) and [patternPeriod](#page-68-3)

[constr\_4552] Restricted usage of [AutosarVariableInstance](#page-53-1) for Content Filter

Platform

<span id="page-119-0"></span>**D.3.4 Added Constraints in R22-11**

<span id="page-119-1"></span>**D.3.5 Changed Constraints in R22-11**

<span id="page-119-2"></span>**D.3.6 Deleted Constraints in R22-11**

120 of 120 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

none

none

none

Platform