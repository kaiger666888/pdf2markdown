• Corrected specification item numbers and constraint identifier numbers to

indicated correct status by setting it

make the number unique and

• Corrected spelling errors

to DRAFT

Initial release

**Document Title** Specification of Timing Extension

**Document Change History**

1 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 968

for Adaptive Platform

Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Platform

[1 Introduction](#page-4-0) 5

[2 Timing Extensions Overview](#page-10-0) 11

[3 Timing Views](#page-13-0) 14

[4 Timing Extensions Fundamentals](#page-17-3) 18

[5 Timing Description Events](#page-20-2) 21

[6 Timing Description Event Chains](#page-50-0) 51

3 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[6.1 Approach](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [6.1.1 Decomposition](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [6.1.2 Composition](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [6.2 Patterns](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [6.2.1 Sequence](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [6.2.2 Fork](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [6.2.3 Join](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [6.2.4 Alternative](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57

[5.1 Timing Events Related to the VFB](#page-21-0) . . . . . . . . . . . . . . . . . . . . . 22 [5.2 Timing Events related to Service Timing](#page-29-0) . . . . . . . . . . . . . . . . . 30 [5.3 Complex Timing Event](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [5.4 Occurrence Expression Language for Timing Events](#page-38-0) . . . . . . . . . . 39 [5.4.1 Specifying an Occurrence Expression](#page-39-0) . . . . . . . . . . . . . 40 [5.4.2 Occurrence Expression Language Syntax](#page-46-0) . . . . . . . . . . . 47 [5.4.3 Interpreting an Occurrence Expression](#page-47-0) . . . . . . . . . . . . 48 [5.4.3.1 Interpreting a Content Filter](#page-47-1) . . . . . . . . . . . . . . 48 [5.4.3.2 Interpreting a Complex Event](#page-48-0) . . . . . . . . . . . . . 49

[4.1 Formal Specification of Timing Behavior](#page-18-0) . . . . . . . . . . . . . . . . . 19 [4.2 Timing Extensions and Blueprints](#page-18-1) . . . . . . . . . . . . . . . . . . . . . 19 [4.3 Traceability of Constraints](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.4 Specifying Time Sets](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[3.1 Timing in Different Phases of the AUTOSAR Methodology](#page-13-1) . . . . . . . 14 [3.2 VfbTiming](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [3.3 SystemTiming](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.4 Machine Timing](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.5 Executable Timing](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.6 Service Timing](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[1.1 Overview](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Abbreviations](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3 Glossary of terms](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.4 Scope](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.5 Document conventions](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.6 Requirements Traceability](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

Platform

[6.2.5 Cycle](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59

[7 Timing Constraints](#page-59-0) 60

[A Constraint History](#page-88-0) 89

[to AUTOSAR Release 20-11](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . 89 [A.1.1 Added Traceables in R20-11](#page-88-2) . . . . . . . . . . . . . . . . . . 89 [A.1.2 Changed Traceables in R20-11](#page-89-0) . . . . . . . . . . . . . . . . . 90 [A.1.3 Deleted Traceables in R20-11](#page-89-1) . . . . . . . . . . . . . . . . . 90 [A.1.4 Added Constraints in R20-11](#page-89-2) . . . . . . . . . . . . . . . . . . 90 [A.1.5 Changed Constraints in R20-11](#page-90-0) . . . . . . . . . . . . . . . . 91 [A.1.6 Deleted Constraints in R20-11](#page-90-1) . . . . . . . . . . . . . . . . . 91

[to AUTOSAR Release 21-11](#page-90-2) . . . . . . . . . . . . . . . . . . . . . . . . 91 [A.2.1 Added Traceables in R21-11](#page-90-3) . . . . . . . . . . . . . . . . . . 91 [A.2.2 Changed Traceables in R21-11](#page-91-0) . . . . . . . . . . . . . . . . . 92 [A.2.3 Deleted Traceables in R21-11](#page-91-1) . . . . . . . . . . . . . . . . . 92 [A.2.4 Added Constraints in R21-11](#page-92-0) . . . . . . . . . . . . . . . . . . 93 [A.2.5 Changed Constraints in R21-11](#page-93-0) . . . . . . . . . . . . . . . . 94 [A.2.6 Deleted Constraints in R21-11](#page-93-1) . . . . . . . . . . . . . . . . . 94

[A.1 Constraint and Specification Item History of this document according](#page-88-1)

[A.2 Constraint and Specification Item History of this document according](#page-90-2)

[B Mentioned Class Tables](#page-94-0) 95

[C Splitable Elements in the Scope of this Document](#page-106-0) 107

[D Variation Points in the Scope of this Document](#page-107-0) 108

4 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[7.1 EventTriggeringConstraint](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.1.1 PeriodicEventTriggering](#page-61-0) . . . . . . . . . . . . . . . . . . . . . 62 [7.1.1.1 Examples](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.1.2 SporadicEventTriggering](#page-66-0) . . . . . . . . . . . . . . . . . . . . 67 [7.1.3 ConcretePatternEventTriggering](#page-67-0) . . . . . . . . . . . . . . . . 68 [7.1.4 BurstPatternEventTriggering](#page-70-0) . . . . . . . . . . . . . . . . . . 71 [7.1.5 ArbitraryEventTriggering](#page-74-0) . . . . . . . . . . . . . . . . . . . . . 75 [7.2 LatencyTimingConstraint](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [7.3 AgeConstraint](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.4 SynchronizationTimingConstraint](#page-80-0) . . . . . . . . . . . . . . . . . . . . . 81 [7.4.1 SynchronizationTimingConstraint on Event Chains](#page-82-0) . . . . . . 83 [7.4.2 SynchronizationTimingConstraint on Events](#page-84-0) . . . . . . . . . 85 [7.5 OffsetTimingConstraint](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 87

Platform

**References**

<span id="page-4-4"></span>[1] Requirements on Timing Extensions AUTOSAR\_RS\_TimingExtensions

<span id="page-4-5"></span>[2] Methodology for Adaptive Platform

<span id="page-4-6"></span>[3] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-4-7"></span>[4] Standardization Template

<span id="page-4-8"></span>[5] Generic Structure Template

<span id="page-4-0"></span>**1 Introduction**

<span id="page-4-2"></span>**1.2 Abbreviations**

<span id="page-4-3"></span>**1.3 Glossary of terms**

*Abbreviation Meaning*

*Term Definition*

I/O Input/Output

ECU Electronic Control Unit

SW-C Software Component TD Timing Description VFB Virtual Functional Bus

<span id="page-4-1"></span>**1.1 Overview**

AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

This AUTOSAR document contains the specification of the AUTOSAR Timing Extensions and describes the elements of the AUTOSAR meta-model used for creating timing models for the AUTOSAR *Adaptive* Platform. It is a supplement to the formal

Jitter For a periodically occurring timing event, the jitter is defined as

Latency The latency of a timing event chain describes the time duration

the corresponding response.

5 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

standard period.

the maximum variation of its period with respect to a predefined

between the occurrence of the stimulus and the occurrence of

definition of the Timing Extensions by means of the AUTOSAR meta-model.

Platform

event occurrences. In the more general case, this attribute is an array of the maximum latency between two, three, four, ... event

event occurrences. In the more general case, this attribute is an array of the minimum latency between two, three, four, ... event

events. Synchronization of timing events means that they shall

of the system. This includes consideration of timing relevant system behavior like task preemptions, interrupt handling, resource

tives. On the one hand, it may define a restriction for the timing behavior of the system (e.g. minimum (maximum) latency bound for a certain event sequence). In this case, a timing constraint is a requirement which the system shall fulfill. On the other hand, a timing constraint may define a guarantee for the timing behavior of the system. In this case, the system developer guarantees that the system has a certain behavior with respect to timing (e.g. a timing event is guaranteed to occur periodically with a certain

ponent consists of events and event chains. The former one describes events that can be observed and the latter one describe

behavior – that can be observed at runtime – in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on the system, and the level of abstraction different types of events

tionally dependent timing events. Each event chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically decomposed into an arbitrary number of sub-chains, so called "event chain segments".

tation activities of the system, whose timing behavior shall be examined. Timing paths can be expressed by event chains.

– represented by the timing event – can be observed.

occur simultaneously within a certain tolerance interval.

Maximum interarrival time Describes the maximum time interval between two consecutive

Minimum interarrival time Describes the minimum time interval between two consecutive

Period Describes the expected time interval between two consecutive

Synchronization Synchronization focuses on the occurrence of different timing

Timing analysis Timing analysis is a method of determining the timing behavior

Timing constraint A timing constraint may have two different interpretation alterna-

event occurrences, neglecting variation (jitter).

occurrences.

occurrences.

blocking, etc.

maximum variation).

Timing description The timing description of a system, subsystem or software com-

Timing event chain A timing event chain describes the causal order for a set of func-

Timing event occurrence A timing event is said to "occur", when a specific system behavior

Timing information Superordinate concept for timing properties and timing con-

Timing path A timing path defines a sequence of communication or compu-

6 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

their causal relationship. Timing event A timing event is the abstract representation of a specific system

are defined.

Timing guarantee see glossary entry for "Timing constraint".

straints.

Response End point of an event chain.

Stimulus Start point of an event chain.

Platform

aspect within the system. Thus, a property does not represent a constraint for the system, but a somehow gathered (e.g. measured, estimated or determined) or defined attribute of the sys-

fulfilled to ensure proper operation of the system. Timing require-

glossary entry for timing analysis) with the expected behavior defined by timing constraints (see glossary entry for timing con-

ments can be expressed by using timing constraints.

Timing property A timing property defines the state or value of a timing relevant

Timing requirement A timing requirement defines a restriction on timing that shall be

Timing validation Timing validation compares the result of timing analysis (see

7 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

tem.

straints).

Platform

The primary purpose of the timing extensions is to support constructing embedded real-time systems that satisfy given timing requirements and to perform timing analy-

The AUTOSAR Timing Extensions provide a timing model as specification basis for a contract based development process, in which the development is carried out by different organizations in different locations and time frames. The constraints entered in the early phase of the project (when corresponding solutions are not developed yet) shall be seen as extra-functional requirements agreed between the development partners. In such way the timing specification supports a top-down design methodology. However, due to the fact that a pure top-down design is not feasible in most of the cases (e.g. because of legacy code), the timing specification allows the bottom-up design

The resulting overall specification (AUTOSAR Model *and* Timing Extensions) shall enable the analysis of a system's timing behavior and the validation of the analysis results against timing constraints. Thus, timing properties required for the analysis shall be contained in the timing augmented system model. Such timing properties can be found all across AUTOSAR. For example the System Template provides means to configure and specify the timing behavior of the communication stack. Furthermore the execution time of an executable can be specified. In addition, the overall specification shall provide means to describe timing constraints. A timing constraint defines a restriction for the timing behavior of the system (e.g. bounding the maximum latency from sensor sampling to actuator access). Timing constraints are added to the system model using the AUTOSAR Timing Extensions. Constraints, together with the result of timing analysis, are considered during the validation of a system's timing behavior, when a

Note: The timing specification shall enable the analysis and validation of an AUTOSAR system's timing behavior. However, the specification of analysis and validation results, like for example the maximum resource utilization of an ECU, is not addressed in this

Technical terms (Meta Class Names) are typeset in monospaced font, e.g. [Adap-](#page-95-0)

8 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

sis/validations of those systems once they are operated.

nominal/actual value comparison is performed.

<span id="page-7-1"></span>**1.5 Document conventions**

[tiveApplicationSwComponentType](#page-95-0).

<span id="page-7-0"></span>**1.4 Scope**

methodology as well.

document.

Platform

The following table references the requirements specified in AUTOSAR RS Timing

Extensions [\[1\]](#page-4-4) and denotes how each of them are satisfied by the meta-model.

<span id="page-8-1"></span>**[RS\_TIMEX\_00001]** Timing properties [\[TPS\\_TIMEX\\_00058\]](#page-29-1)

<span id="page-8-5"></span>**[RS\_TIMEX\_00002]** Timing constraints [\[TPS\\_TIMEX\\_00071\]](#page-60-1)

<span id="page-8-6"></span><span id="page-8-4"></span><span id="page-8-3"></span><span id="page-8-2"></span>**[RS\_TIMEX\_00003]** Optionality of timing constraints [\[TPS\\_TIMEX\\_00075\]](#page-18-2) **[RS\_TIMEX\_00004]** Event chains [\[TPS\\_TIMEX\\_00070\]](#page-50-1) **[RS\_TIMEX\_00005]** Structure of event chains [\[TPS\\_TIMEX\\_00070\]](#page-50-1) **[RS\_TIMEX\_00006]** Triggering behavior of event chains [\[TPS\\_TIMEX\\_00071\]](#page-60-1)

<span id="page-8-7"></span>**[RS\_TIMEX\_00007]** Synchronization of event chains [\[TPS\\_TIMEX\\_00074\]](#page-80-1)

9 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Requirement Description Satisfied by**

<span id="page-8-0"></span>**1.6 Requirements Traceability**

Platform

AUTOSAR AP R21-11

[\[TPS\\_TIMEX\\_00059\]](#page-30-0) [\[TPS\\_TIMEX\\_00060\]](#page-31-0) [\[TPS\\_TIMEX\\_00061\]](#page-33-0) [\[TPS\\_TIMEX\\_00062\]](#page-35-0) [\[TPS\\_TIMEX\\_00063\]](#page-17-4) [\[TPS\\_TIMEX\\_00064\]](#page-17-5) [\[TPS\\_TIMEX\\_00065\]](#page-17-6) [\[TPS\\_TIMEX\\_00069\]](#page-20-3) [\[TPS\\_TIMEX\\_00070\]](#page-50-1) [\[TPS\\_TIMEX\\_00071\]](#page-60-1) [\[TPS\\_TIMEX\\_00072\]](#page-76-1) [\[TPS\\_TIMEX\\_00073\]](#page-79-0) [\[TPS\\_TIMEX\\_00074\]](#page-80-1) [\[TPS\\_TIMEX\\_00076\]](#page-61-1) [\[TPS\\_TIMEX\\_00077\]](#page-66-1) [\[TPS\\_TIMEX\\_00078\]](#page-67-1) [\[TPS\\_TIMEX\\_00079\]](#page-70-1) [\[TPS\\_TIMEX\\_00080\]](#page-74-1) [\[TPS\\_TIMEX\\_00081\]](#page-86-1) [\[TPS\\_TIMEX\\_00082\]](#page-21-1) [\[TPS\\_TIMEX\\_00083\]](#page-23-0) [\[TPS\\_TIMEX\\_00084\]](#page-24-0) [\[TPS\\_TIMEX\\_00085\]](#page-26-0) [\[TPS\\_TIMEX\\_00086\]](#page-37-1) [\[TPS\\_TIMEX\\_00087\]](#page-15-0) [\[TPS\\_TIMEX\\_00088\]](#page-17-7) [\[TPS\\_TIMEX\\_00090\]](#page-27-0) [\[TPS\\_TIMEX\\_00092\]](#page-22-0) [\[TPS\\_TIMEX\\_00093\]](#page-23-1)

[\[TPS\\_TIMEX\\_00072\]](#page-76-1) [\[TPS\\_TIMEX\\_00074\]](#page-80-1) [\[TPS\\_TIMEX\\_00076\]](#page-61-1) [\[TPS\\_TIMEX\\_00077\]](#page-66-1) [\[TPS\\_TIMEX\\_00078\]](#page-67-1) [\[TPS\\_TIMEX\\_00079\]](#page-70-1) [\[TPS\\_TIMEX\\_00080\]](#page-74-1) [\[TPS\\_TIMEX\\_00081\]](#page-86-1)

[\[TPS\\_TIMEX\\_00076\]](#page-61-1) [\[TPS\\_TIMEX\\_00077\]](#page-66-1) [\[TPS\\_TIMEX\\_00078\]](#page-67-1) [\[TPS\\_TIMEX\\_00079\]](#page-70-1) [\[TPS\\_TIMEX\\_00080\]](#page-74-1)

<span id="page-9-4"></span>**[RS\_TIMEX\_00008]** Multiple asynchronous time bases [\[TPS\\_TIMEX\\_00071\]](#page-60-1)

<span id="page-9-5"></span><span id="page-9-2"></span>**[RS\_TIMEX\_00010]** Validity of timing properties and constraints [\[TPS\\_TIMEX\\_00089\]](#page-20-4) **[RS\_TIMEX\_00012]** Sensor/actuator delay [\[TPS\\_TIMEX\\_00072\]](#page-76-1)

<span id="page-9-6"></span><span id="page-9-3"></span>**[RS\_TIMEX\_00017]** Synchronization constraint on events [\[TPS\\_TIMEX\\_00074\]](#page-80-1) **[RS\_TIMEX\_00019]** AUTOSAR Methodology support [\[TPS\\_TIMEX\\_00092\]](#page-22-0)

**Table 1.1: RequirementsTracing**

10 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-9-1"></span>**[RS\_TIMEX\_00016]** Some elements of the Timing Extensions

Communication

<span id="page-9-0"></span>**[RS\_TIMEX\_00024]** Support for Service Oriented

shall be blueprintable

Platform

AUTOSAR AP R21-11

[\[TPS\\_TIMEX\\_00074\]](#page-80-1) [\[TPS\\_TIMEX\\_00076\]](#page-61-1) [\[TPS\\_TIMEX\\_00077\]](#page-66-1) [\[TPS\\_TIMEX\\_00078\]](#page-67-1) [\[TPS\\_TIMEX\\_00079\]](#page-70-1) [\[TPS\\_TIMEX\\_00080\]](#page-74-1) [\[TPS\\_TIMEX\\_00081\]](#page-86-1)

[\[TPS\\_TIMEX\\_00091\]](#page-18-3)

[\[TPS\\_TIMEX\\_00093\]](#page-23-1)

[\[TPS\\_TIMEX\\_00058\]](#page-29-1) [\[TPS\\_TIMEX\\_00059\]](#page-30-0) [\[TPS\\_TIMEX\\_00060\]](#page-31-0) [\[TPS\\_TIMEX\\_00061\]](#page-33-0) [\[TPS\\_TIMEX\\_00062\]](#page-35-0) [\[TPS\\_TIMEX\\_00063\]](#page-17-4) [\[TPS\\_TIMEX\\_00064\]](#page-17-5) [\[TPS\\_TIMEX\\_00065\]](#page-17-6)

<span id="page-10-0"></span>**2 Timing Extensions Overview**

View, as well as *Service Timing* and Service View.

role of *event chain segments*.

and arbitrary pattern).

system.

The AUTOSAR Timing Extensions provide some basic means to describe and specify timing information: Timing descriptions, expressed by *events* and *event chains*, and *timing constraints* that are imposed on these events and event chains. Both means, timing descriptions and timing constraints, are organized in *timing views* for specific purposes. By and large, the purpose of the Timing Extensions are two fold: The first purpose is to provide timing requirements that guide the construction of systems which eventually shall satisfy those timing requirements. And the second purpose is to provide sufficient timing information to analyze and validate the temporal behavior of a

**Events.** Events refer to locations in systems at which the *occurrences* of events are observed. The AUTOSAR Specification of Timing Extensions defines a set of predefined event types for such *observable locations*. Those event types are used in different *timing views* and each of these timing views correspond to one of the AUTOSAR platform views: *VFB Timing* and Virtual Functional Bus (VFB) View, *System Timing* and System View, *Machine Timing* and Machine View, *Executable Timing* and Executable

In the adaptive platform, these events specify the usage and operation of services in

**Event Chains.** Event chains specify a causal relationship between events and their temporal occurrences. The notion of event chain enables one to specify the relationship between two events, for example when an event A occurs then the event B occurs, or in other words, the event B occurs if and only if the event A occurred before. In the context of an event chain the event A plays the role of the *stimulus* and the event B plays the role of the *response*. Event chains can be composed of existing event chains and decomposed into further event chains — in both cases the event chains play the

**Timing Constraints imposed on Events.** The notion of *event* is used to describe that in a system specific events occur and also at which locations in this system the occurrences are observed. In addition, an Event Triggering Constraint imposes a constraint on the occurrences of an event, which means that the event triggering constraint specifies the way an event occurs in the temporal space. The AUTOSAR Specification of Timing Extensions provides means to specify periodic and sporadic event occurrences, as well as event occurrences that follow a specific pattern (burst, concrete,

**Timing Constraints imposed on Event Chains.** Like event triggering constraints impose timing constraints on events and their occurrences; the latency and synchronization timing constraints impose constraints on event chains. In the former case, a constraint is used to specify a reaction and age, for example if a stimulus event occurs then the corresponding response event shall occur not later than a given amount of time. And in the latter case, the constraint is used to specify that stimuli or response

11 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

timing views such VFB, System, Machine, Executable and Service Timing.

Platform

MultilanguageReferrable Traceable

AtpClassifier Executable

+machine 1 +serviceInstance 1..\*

events shall occur within a given time interval (tolerance) to be said to occur simulta-

The concepts sketched so far are represented by the meta-model shown in Figure [2.1.](#page-11-0)

MultilanguageReferrable Identifiable + category: CategoryString [0..1] + uuid: String [0..1]

TimingConstraint

AtpStructureElement Machine

**Figure 2.1: Overview of the Timing Extensions for the** *adaptive* **platform including Timing**

*Base [ARElement](#page-94-1)*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

12 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

MachineTiming ExecutableTiming

<span id="page-11-1"></span>Depending on the specific timing extension the timing descriptions and timing constraints, that can be

And every part is described in the subsequent chapters and sections.

neous and synchronous respectively.

TimingExtension TimingDescription

+timingDescription «atpVariation,atpSplitable» 0..\*

+timingRequirement «atpVariation,atpSplitable» 0..\*

+timingGuarantee

«atpVariation,atpSplitable» 0..\*

SystemTiming

AtpStructureElement System

**Descriptions, Timing Constraints, and Timing Views.**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Attribute Type Mult. Kind Note*

*Element*, *Referrable*

*Note* The abstract parent class of the different template specific timing extensions.

*Subclasses* [ExecutableTiming,](#page-98-0) [MachineTiming,](#page-100-0) [ServiceTiming,](#page-103-0) [SystemTiming,](#page-17-8) [VfbTiming](#page-15-1)

used to specify the timing behavior, are restricted.

+component 1 +system 1 +executable 1..\*

PackageableElement ARElement

AtpBlueprint AtpBlueprintable VfbTiming

<span id="page-11-0"></span>AtpBlueprint AtpBlueprintable AtpType SwComponentType

*Class TimingExtension* (abstract)

Platform

AUTOSAR AP R21-11

ServiceTiming

UploadablePackageElement AdaptivePlatformServiceInstance

**Stereotypes:** atpSplitable; atpVariation

Condition.variationPoint.shortLabel vh.latestBindingTime=postBuild

with the stereotype "atpVariation". **Stereotypes:** atpSplitable; atpVariation

Description.variationPoint.shortLabel vh.latestBindingTime=postBuild

with the stereotype "atpVariation". **Stereotypes:** atpSplitable; atpVariation

Guarantee.variationPoint.shortLabel vh.latestBindingTime=postBuild

with the stereotype "atpVariation". **Stereotypes:** atpSplitable; atpVariation

Requirement.variationPoint.shortLabel vh.latestBindingTime=postBuild

0..1 aggr The timing resource contains all instance references

**Stereotypes:** atpSplitable

atp.Splitkey=timingCondition.shortName, timing

In order to support different timing description variants within a timing specification, the aggregation is marked

atp.Splitkey=timingDescription.shortName, timing

specification in the role of a timing guarantee. In order to support different timing constraint variants within a timing specification, the aggregation is marked

atp.Splitkey=timingGuarantee.shortName, timing

specification in the role of a timing requirement. In order to support different timing constraint variants within a timing specification, the aggregation is marked

atp.Splitkey=timingRequirement.shortName, timing

**Tags:**atp.Splitkey=timingResource.shortName

referred from within a timing condition formula of a timing

4

**Tags:**

<span id="page-12-2"></span>[TimingDescription](#page-12-0) \* aggr The timing descriptions that belong to a specific timing specification.

**Tags:**

<span id="page-12-3"></span>[TimingConstraint](#page-13-2) \* aggr The timing constraints that belong to a specific timing

**Tags:**

<span id="page-12-4"></span>[TimingConstraint](#page-13-2) \* aggr The timing constraints that belong to a specific timing

**Tags:**

view.

<span id="page-12-0"></span>**Table 2.1: TimingExtension**

*Note* The abstract parent class of the model elements that are used to define the scope of a timing constraint.

**Table 2.2: TimingDescription**

13 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Subclasses [TimingDescriptionEvent](#page-21-2)*, [TimingDescriptionEventChain](#page-51-0) *Attribute Type Mult. Kind Note* – – – – –

<span id="page-12-1"></span>timingCondition TimingCondition \* aggr The timing condition specifies a specific condition.

*Class TimingExtension* (abstract)

timing Description

timing Guarantee

timing Requirement

timingResource [TimingExtension](#page-105-0)

<span id="page-12-5"></span>[Resource](#page-105-0)

*Class TimingDescription* (abstract)

Platform

other words it specifies the condition the timing constraint

*Class TimingConstraint* (abstract)

<span id="page-13-0"></span>**3 Timing Views**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[Traceable](#page-106-1)*

[SynchronizationTimingConstraint](#page-80-3) *Attribute Type Mult. Kind Note*

*Note* The abstract parent class of different timing constraints supported by the Timing extension.

*Subclasses* [AgeConstraint,](#page-80-2) *[EventTriggeringConstraint](#page-61-2)*, [LatencyTimingConstraint,](#page-77-0) [OffsetTimingConstraint,](#page-87-0)

timingCondition TimingCondition 0..1 ref A timing condition the timing constraint depends on. In

**Table 2.3: TimingConstraint**

The AUTOSAR Timing Extensions define five distinct timing views. Each of these views is associated with one of the AUTOSAR views, namely Virtual Functional Bus-, System-, Machine-, Executable- and Service view. Figure [2.1](#page-11-0) provides an overview of the AUTOSAR Timing Extensions and its basic elements including the timing views.

This chapter outlines the timing views that are used in the different phases of the

The AUTOSAR methodology [\[2\]](#page-4-5) provides several well-defined process steps, and arti-

**VfbTiming** This view deals with timing information related to the interaction of [Adap-](#page-95-0)

**SystemTiming** This view deals with timing information related to a [System](#page-104-0), utilizing information about topology, software deployment, and signal mapping.

**ExecutableTiming** This view deals with timing information related to an [Executable](#page-98-1).

**ServiceTiming** This view deals with timing information related to a *service*, specifically

For each of these views a special focus of timing specification can be applied, depending on the availability of necessary information, the role a certain artifact is playing and

14 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**MachineTiming** This view deals with timing information related to a [Machine](#page-99-0).

<span id="page-13-1"></span>**3.1 Timing in Different Phases of the AUTOSAR Methodology**

AUTOSAR methodology in order to create appropriate timing models.

[tiveApplicationSwComponentType](#page-95-0)s at VFB level.

facts that are provided or needed by these steps.

[AdaptivePlatformServiceInstance](#page-95-1).

the development phase, which is associated with the view.

<span id="page-13-2"></span>A concrete timing constraint is used to bound the timing behavior of the model elements in its scope.

holds.

Platform

The following sections give a detailed overview of every timing view and their relevance for timing specification. For each view it is explained what kind of timing description and timing constraints can be applied and to which AUTOSAR specification documents

AUTOSAR defines the *Virtual Functional Bus* [\[3\]](#page-4-6) as a composition of [SwComponent-](#page-103-1)[Prototype](#page-103-1)s at a logical level, regardless of their physical distribution. On this logical level a special view can be applied for timing specification. This section describes what kind of timing specification can be applied at VFB level for a system or sub-system. Typically, end-to-end timing constraints, including (physical) sensors and actuators, shall

Neglecting the physical distribution means that the [VfbTiming](#page-15-1) view does not deal with the question, in which system context the prototype of a [CompositionSwCom](#page-97-0)[ponentType](#page-97-0) shall be implemented. An additional restriction of the [VfbTiming](#page-15-1) view is present due to the black box treatment of software components. The [Adap](#page-96-0)[tiveSwcInternalBehavior](#page-96-0) of [AdaptiveApplicationSwComponentType](#page-95-0)s is not considered. For these mentioned restrictions (irrelevance of the physical distribution, black box view), [TimingDescription](#page-12-0)s at VFB level should only refer to [SwComponentType](#page-103-2)s, [PortPrototype](#page-101-0)s and their connections, but not the [Adap-](#page-96-0)

**Figure 3.1: Data flow in the scope of the VfbTiming view**

The [VfbTiming](#page-15-1) view is applicable for different system granularities. The smallest granularity is the investigation of a single [SwComponentType](#page-103-2) without any contextual embedding. Here, a timing description can only refer to relations between a compo-

15 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

nent's [RPortPrototype](#page-102-0)s and the same component's [PPortPrototype](#page-101-1)s.

be captured in this view, allowing an early formalization of those constraints.

these can be attached to.

[tiveSwcInternalBehavior](#page-96-0).

<span id="page-14-0"></span>**3.2 VfbTiming**

Platform

<span id="page-15-2"></span>**Figure 3.2: Latency requirement**

As an example, consider the timing constraint illustrated in Figure [3.2:](#page-15-2) "From the point in time, where the data value is received via the required service port of the adaptive application software component named *Swc1*, until the point in time, where the newly calculated data value is sent via the provided service port, there shall be a maximum latency of 2 ms". This would be attached to the timing description that refers to an

<span id="page-15-0"></span>**[TPS\_TIMEX\_00087]**{DRAFT} **Purpose of [VfbTiming](#page-15-1)** dThe element [VfbTiming](#page-15-1) aggregates all timing information, timing descriptions and timing constraints, that is

*Base [ARElement](#page-94-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *Identifiable*, *Multilanguage*

component [SwComponentType](#page-103-2) 1 ref This defines the scope of a VfbTiming. All corresponding

**Table 3.1: VfbTiming**

16 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-15-1"></span>TimingDescriptions aggregated by VfbTiming are restricted to event chains referring to events which are

this scope.

timing descriptions and constraints shall be defined within

[AdaptiveApplicationSwComponentType](#page-95-0) called *Swc1*.

*Note* A model element used to define timing descriptions and constraints at VFB level.

*Referrable*, *PackageableElement*, *Referrable*, *[TimingExtension](#page-11-1)*

**Tags:**atp.recommendedPackage=TimingExtensions

related to the VFB View.c*[\(RS\\_TIMEX\\_00001\)](#page-8-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

derived from the class TDEventVfb.

*Attribute Type Mult. Kind Note*

*Class* **VfbTiming**

Platform

At system level a special prototype of a [CompositionSwComponentType](#page-97-0)—the [RootSwComponentPrototype](#page-102-1)—is instantiated. This prototype, the chosen hardware topology and other artifacts are used as input to the task dealing with the deployment of software components onto machines in order to configure the system. The main configuration result is the mapping of software components to ECUs and in further steps the resulting communication matrix is created. This information is aggre-

The [SystemTiming](#page-17-8) view is used to provide timing information at system level. As an extension, it can be attached to a [System](#page-104-0). As the [System](#page-104-0) description aggregates all the information about [AdaptiveApplicationSwComponentType](#page-95-0)s and their corresponding [AdaptiveSwcInternalBehavior](#page-96-0), it is possible to use the same concepts that are available in the view [VfbTiming](#page-15-1) also in this timing view. The difference is the specific system context that defines the validity of timing information at system level. Without knowledge of the mapping of software components to a target hardware respectively ECU, only a generic platform independent description can be provided.

**Figure 3.3: Data flow in the scope of System Timing view**

In addition, a timing description in system view refers to the concrete communication of software components that only was represented as abstract connectors in [VfbTiming](#page-15-1) view. Due to the software mapping, now communication is either local communication within a machine, or remote communication between machines across a communication bus. A system-specific timing description thus can refer to signals and frames sent

17 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-16-0"></span>**3.3 SystemTiming**

gated in the [System](#page-104-0) description.

across a physical network.

Platform

corresponding timing descriptions and constraints shall

be defined within this scope.

<span id="page-17-7"></span>**[TPS\_TIMEX\_00088]**{DRAFT} **Purpose of [SystemTiming](#page-17-8)** dThe element [System-](#page-17-8)[Timing](#page-17-8) aggregates all timing information, timing descriptions and timing constraints,

*Note* A model element used to refine timing descriptions and constraints (from a VfbTiming) at System level,

class TDEventVfb, TDEventSwcInternalBehavior and TDEventCom.

*Base [ARElement](#page-94-1)*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

system [System](#page-104-0) 1 ref This defines the scope of a SystemTiming. All

**Table 3.2: SystemTiming**

<span id="page-17-4"></span>**[TPS\_TIMEX\_00063]**{DRAFT} **Purpose of [MachineTiming](#page-100-0)** dThe element [Ma](#page-100-0)[chineTiming](#page-100-0) aggregates all timing information, timing descriptions and timing constraints, that is related to the Machine View.c*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00024\)](#page-9-0)*

<span id="page-17-5"></span>**[TPS\_TIMEX\_00064]**{DRAFT} **Purpose of [ExecutableTiming](#page-98-0)** dThe element [Ex](#page-98-0)[ecutableTiming](#page-98-0) aggregates all timing information, timing descriptions and timing constraints, that is related to the Executable View.c*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_-](#page-9-0)*

<span id="page-17-6"></span>**[TPS\_TIMEX\_00065]**{DRAFT} **Purpose of [ServiceTiming](#page-103-0)** dThe element [Ser](#page-103-0)[viceTiming](#page-103-0) aggregates all timing information, timing descriptions and timing constraints, that is related to the Service View.c*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00024\)](#page-9-0)*

This section explains the fundamental capabilities of the AUTOSAR Timing Extension.

18 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-17-3"></span>**4 Timing Extensions Fundamentals**

**Tags:**atp.recommendedPackage=TimingExtensions

<span id="page-17-8"></span>utilizing information about topology, software deployment, and signal mapping described in the System

TimingDescriptions aggregated by SystemTiming are restricted to events which are derived from the

that is related to the System View.c*[\(RS\\_TIMEX\\_00001\)](#page-8-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Element*, *Referrable*, *[TimingExtension](#page-11-1) Attribute Type Mult. Kind Note*

*Class* **SystemTiming**

<span id="page-17-0"></span>**3.4 Machine Timing**

<span id="page-17-1"></span>**3.5 Executable Timing**

<span id="page-17-2"></span>**3.6 Service Timing**

*[00024\)](#page-9-0)*

Template.

Platform

<span id="page-18-0"></span>**4.1 Formal Specification of Timing Behavior**

timing events are defined and linked to the different views.

of a chain somehow causes subsequent chain events.

<span id="page-18-1"></span>**4.2 Timing Extensions and Blueprints**

blueprinted.c*[\(RS\\_TIMEX\\_00016\)](#page-9-1)*

a system at a certain point in time.

[scriptionEventChain](#page-51-0)s.

Compared to the specification of a system's functional behavior, the specification of its timing behavior requires additional information to be captured. Not only the eventual occurrence of events but also their exact timing or the concurrency of various events become important. Therefore, in the specification of timing extensions for AUTOSAR, the *event* is the basic entity. This event is used to refer to an observable behavior within

Having to deal with different abstraction levels and views (see chapter [3\)](#page-13-0), and in order to avoid semantic confusion with existing concepts, a new abstract type [TimingDe](#page-21-2)[scriptionEvent](#page-21-2) (see section [5\)](#page-20-2) is introduced as a formal basis for the timing extensions. Depending on the model entity and the associated observable behavior, specific

For the analysis of a system's timing behavior usually not only single events but also the correlation of different events is of fundamental importance. To relate timing events to each other, a further concept called [TimingDescriptionEventChain](#page-51-0) (see section [6\)](#page-50-0) is introduced. Hereby, it is important to note that for the referrenced events of an event chain a functional dependency is implicitly assumed. This means that an event

Based on events and event chains, it is possible to express various specific timing constraints derived from the abstract type [TimingConstraint](#page-13-2). These timing constraints specify the expected timing behavior. As timing constraints shall be valid independently from implementation details, they are also expressed on a abstract level by referencing the above introduced formal basis of [TimingDescriptionEvent](#page-21-2)s and [TimingDe-](#page-51-0)

Thus, by means of events, event chains and timing constraints defined on top of these, a separate central timing specification can be provided, decoupling the expected timing behavior from the actually implemented behavior. This approach supports timing

<span id="page-18-2"></span>**[TPS\_TIMEX\_00075]**{DRAFT} **Optional use of timing extensions** dThe elements [TimingExtension](#page-11-1), [TimingDescription](#page-12-0), and [TimingConstraint](#page-13-2) of the timing extensions are derived from the element [ARElement](#page-94-1). This enables one to deliver timing extensions in a separate document. In addition, there are no external references

<span id="page-18-3"></span>**[TPS\_TIMEX\_00091]**{DRAFT} **Blueprinting [VfbTiming](#page-15-1)** d[VfbTiming](#page-15-1) can be

The primary purpose of blueprinting [VfbTiming](#page-15-1) is to annotate Application Interfaces and attach timing constraints, like age- and periodic event triggering constraints, to

19 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

contracts for AUTOSAR systems in a top-down as well as bottom-up approach.

from any template that point to timing extensions elements.c*[\(RS\\_TIMEX\\_00003\)](#page-8-2)*

Platform

TimingDescription

TimingConstraint +timingGuarantee

ARElement AtpBlueprint AtpStructureElement PortPrototypeBlueprint

ComponentInCompositionInstanceRef

AtpInstanceRef

AtpBlueprintable AtpPrototype

PortPrototype

Identifiable Traceable

events of type [TDEventVfb](#page-22-1) which reference port prototype blueprints. The concept of

TimingExtension Identifiable

«atpVariation,atpSplitable» 0..\*

+timingDescription

+timingRequirement

0..\* «atpVariation,atpSplitable»

**Figure 4.1: VFB Timing Blueprint**

+component 0..1

0..1

+port 0..1

**Figure 4.2: [TDEventVfb](#page-22-1) Blueprint**

<span id="page-19-0"></span>**[constr\_4577]**{DRAFT} **[TDEventVfb](#page-22-1) shall reference [PortPrototypeBlueprint](#page-101-2) only in Blueprints** dAn event type [TDEventVfb](#page-22-1) only shall reference [PortProto-](#page-101-2)

20 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

+portPrototypeBlueprint

«atpVariation,atpSplitable» 0..\*

Blueprints and its details are described in [\[4\]](#page-4-7).

PackageableElement ARElement

> AtpBlueprint AtpBlueprintable VfbTiming

AtpBlueprint AtpBlueprintable AtpType

TimingDescription TimingDescriptionEvent

SwComponentType

TDEventVfb

TDEventVfbPort + isExternal: Boolean

[typeBlueprint](#page-101-2) in blueprints.c*()*

+component 1

Platform

<span id="page-20-5"></span>**[constr\_4578]**{DRAFT} **Only [VfbTiming](#page-15-1) shall be a Blueprint** dOnly the [VfbTim-](#page-15-1)

<span id="page-20-4"></span>**[TPS\_TIMEX\_00089]**{DRAFT} **[TimingConstraint](#page-13-2) is a [Traceable](#page-106-1)** dThe element [TimingConstraint](#page-13-2) and all of its specializations, commonly called timing constraints,

The support for traceability [\[4\]](#page-4-7) enables one to specify relationships between timing constraints and corresponding AUTOSAR elements that satisfy those timing require-

Sometimes it is necessary to specify that there are several alternatives with regard to timing requirements. For example, quite often it is reasonable to specify that a process shall be periodically activated either at 1ms, 2ms, 5ms, 8ms, or 10ms. In other words, it is perfectly fine to decide that the process is activated every 8ms. Indeed, it is allowed to activate the process either at 1ms, 2ms, 5ms, 8ms, or 10ms. Hence, there should be a means to specify such time sets which contain all allowed timings, like in case of

For the purpose of specifying time sets the timing extensions utilize the "Variant Han-

<span id="page-20-3"></span>**[TPS\_TIMEX\_00069]**{DRAFT} **Purpose of [TimingDescriptionEvent](#page-21-2)** dThe element [TimingDescriptionEvent](#page-21-2) and its specializations are used to describe the occurrences of an event which are observed at a specific location in a system during

For example, this can be the start of a service or the different steps in executing an

An overview of the different event types is given in Figure [5.1.](#page-21-3) These are described in

21 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

runtime respectively the operation of the system.c*[\(RS\\_TIMEX\\_00001\)](#page-8-1)*

[ing](#page-15-1) is blueprintable.c*()*

ments.

executable.

<span id="page-20-0"></span>**4.3 Traceability of Constraints**

are traceable.c*[\(RS\\_TIMEX\\_00010\)](#page-9-2)*

<span id="page-20-1"></span>**4.4 Specifying Time Sets**

activating a process at {1, 2, 5, 8, 10} ms.

dling" capabilities specified and described in [\[5\]](#page-4-8).

<span id="page-20-2"></span>**5 Timing Description Events**

more detail in the following sub-chapters.

Platform

+occurrenceExpression

<span id="page-21-3"></span><span id="page-21-2"></span>**Figure 5.1: Overview of the different types of timing events**

*Note* A timing event is the abstract representation of a specific system behavior – that can be observed at

**Table 5.1: TimingDescriptionEvent**

Also note that information regarding the occurrence of a [TimingDescriptionEvent](#page-21-2)

<span id="page-21-1"></span>**[TPS\_TIMEX\_00082]**{DRAFT} **Purpose of [TDEventVfb](#page-22-1)** dThe element [TDEventVfb](#page-22-1) and its specializations are used to describe the occurrences of an event which are

22 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

runtime – in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on the system, and the level of abstraction

In order to avoid confusion with existing event descriptions in the AUTOSAR templates the timing specific

0..1 aggr The occurrence expression for this event.

0..1

TimingDescriptionEvent

TDEventServiceInstance TDEventComplex

different types of events are defined.

event types use the prefix TD.

*Attribute Type Mult. Kind Note*

<span id="page-21-0"></span>**5.1 Timing Events Related to the VFB**

[TDEventOccurrence](#page-43-0) [Expression](#page-43-0)

is described separately in section [7.1.](#page-60-0)

• [VfbTiming](#page-15-1) [3.2](#page-14-0)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-12-0) Subclasses TDEventCom*, [TDEventComplex,](#page-37-2) *[TDEventServiceInstance](#page-30-1)*, *[TDEventVfb](#page-22-1)*

observed at a specific location in the VFB view.c*[\(RS\\_TIMEX\\_00001\)](#page-8-1)*

Events related to the VFB can be used during the specification of:

*Class TimingDescriptionEvent* (abstract)

occurrence Expression TimingDescription

Identifiable

Platform

AUTOSAR AP R21-11

TDEventOccurrenceExpression

AtpPrototype PortPrototype

+port 0..1

0..1 iref The context for the scope of this timing event.

InstanceRef

**InstanceRef implemented by:**ComponentInComposition

TimingDescription TimingDescriptionEvent

TDEventVfb

+referencedTDEventVfb

1

TDEventVariableDataPrototype TDEventOperation TDEventModeDeclaration TDEventTrigger

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe timing events at Virtual Functional Bus (VFB) level.

**Figure 5.2: VFB events**

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-12-0)*, *[TimingDescriptionEvent](#page-21-2)*

**Table 5.2: TDEventVfb**

<span id="page-22-0"></span>**[TPS\_TIMEX\_00092]**{DRAFT} **Purpose of [TDEventVfbPort](#page-22-2)** dThe element [TDE](#page-22-2)[ventVfbPort](#page-22-2) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the VFB view.c*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_-](#page-9-3)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is the abstract parent class to describe specific timing event types at Virtual Functional Bus (VFB)

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-22-1)*, *[TimingDescription](#page-12-0)*, *[Timing](#page-21-2)*

5

23 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Subclasses* [TDEventModeDeclaration,](#page-26-1) [TDEventOperation,](#page-25-0) [TDEventTrigger,](#page-28-0) [TDEventVariableDataPrototype](#page-24-1)

TDEventVfbPort + isExternal: Boolean TDEventVfbReference AtpBlueprintable

• [SystemTiming](#page-17-8) [3.3](#page-16-0)

*Class TDEventVfb* (abstract)

component [SwComponent](#page-103-1)

*[TIMEX\\_00019\)](#page-9-3)*

<span id="page-22-1"></span>Events::TDEventVfb

*Subclasses [TDEventVfbPort](#page-22-2)*, [TDEventVfbReference](#page-23-2)

[Prototype](#page-103-1)

*Class TDEventVfbPort* (abstract)

level.

<span id="page-22-2"></span>Events::TDEventVfb

*[DescriptionEvent](#page-21-2)*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

Platform

related to hardware I/O, like physical sensors and actuators, at Virtual Functional Bus (VFB) level.

4

<span id="page-23-3"></span>isExternal [Boolean](#page-96-1) 1 attr This attribute is used to refer to external events that are

**Table 5.3: TDEventVfbPort**

In order to support the description of timing events for hardware I/O already at VFBlevel (e.g. in order to refer to the point in time where data is generated by a physical sensor) without having the need to specify the concrete sensor hardware, it is neces-

If for a timing event of type [TDEventVfbPort](#page-22-2) the attribute is set to "TRUE", then the timing event refers to the point in time where the data is generated/processed by the

If the attribute is set to "FALSE", then the timing event refers to the point in time where

<span id="page-23-1"></span>**[TPS\_TIMEX\_00093]**{DRAFT} **Purpose of [TDEventVfbReference](#page-23-2)** dThe element [TDEventVfbReference](#page-23-2) is used to reference timing description events already specified in other timing views. In other words, it enables one to re-use existing timing

*Note* This is used to reference timing description events related to the Virtual Functional Bus (VFB) view which

[TDEventVfb](#page-22-1) 1 ref The referenced timing description event.

**Table 5.4: TDEventVfbReference**

<span id="page-23-0"></span>**[TPS\_TIMEX\_00083]**{DRAFT} **[TDEventVariableDataPrototype](#page-24-1) specifies events observable at sender/receiver ports** dThe element [TDEventVariable-](#page-24-1)[DataPrototype](#page-24-1) is used to specify events, namely the receipt and sending of variable data prototypes, observable at required and provided sender/receiver ports.c

24 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-22-1)*, *[TimingDescription](#page-12-0)*, *[Timing](#page-21-2)*

the data enters or leaves the respective port of the component at VFB-level.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

[PortPrototypeBlueprint](#page-101-2) 0..1 ref The PortPrototypeBlueprint is the scope of the timing event.

port [PortPrototype](#page-101-0) 0..1 ref The port scope of the timing event.

*Class TDEventVfbPort* (abstract)

sary to specify the attribute [isExternal](#page-23-3).

models.c*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00019\)](#page-9-3)*

are specified in other timing views.

*Attribute Type Mult. Kind Note*

<span id="page-23-2"></span>Events::TDEventVfb

*[DescriptionEvent](#page-21-2)*

corresponding hardware I/O.

*Class* **TDEventVfbReference**

referenced TDEventVfb

*[\(RS\\_TIMEX\\_00001\)](#page-8-1)*

portPrototype Blueprint

Platform

AtpBlueprintable AtpPrototype PortPrototype

<span id="page-24-2"></span>1 attr The specific type of this timing event.

A point in time where the referenced variable data prototype has been successfully transmitted and is

A point in time where the referenced variable data prototype has been successfully sent out by the sending SWC, so that it is available in the related communication buffer (of the RTE) for transmission.

+port 0..1

<span id="page-24-1"></span>**Figure 5.3: Variable Data Prototype**

**Table 5.5: TDEventVariableDataPrototype**

available in the related communication buffer (of the RTE) for the receiving SWC.

**Table 5.6: TDEventVariableDataPrototypeTypeEnum**

<span id="page-24-0"></span>**[TPS\_TIMEX\_00084]**{DRAFT} **[TDEventOperation](#page-25-0) specifies events observable at client/server ports.** dThe element [TDEventOperation](#page-25-0) is used to specify events,

25 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe the specific event type of a TDEventVariableDataPrototype

Events::TDEventVfb::VariableDataPrototype

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to sender-receiver communication at VFB level. *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-22-1)*, *[TDEventVfbPort](#page-22-2)*, *[Timing](#page-12-0)*

dataElement [VariableDataPrototype](#page-106-2) 1 ref The referenced VariableDataPrototype

Platform

AUTOSAR AP R21-11

«enumeration» TDEventVariableDataPrototypeTypeEnum

 variableDataPrototypeSent variableDataPrototypeReceived

TDEventVariableDataPrototype + tdEventVariableDataPrototypeType: TDEventVariableDataPrototypeTypeEnum

TDEventVfbPort + isExternal: Boolean

> AutosarDataPrototype VariableDataPrototype

Events::TDEventVfb::VariableDataPrototype

*[Description](#page-12-0)*, *[TimingDescriptionEvent](#page-21-2) Attribute Type Mult. Kind Note*

> [TDEventVariableData](#page-24-2) [PrototypeTypeEnum](#page-24-2)

*Enumeration* **TDEventVariableDataPrototypeTypeEnum**

+dataElement 1

*Class* **TDEventVariableDataPrototype**

tdEventVariable DataPrototype Type

variableData PrototypeReceived

variableData PrototypeSent

*Literal Description*

TimingDescriptionEvent TDEventVfb

namely the invocation of operations and their completion, observable at required and

+port

0..1

provided client/server ports.c*[\(RS\\_TIMEX\\_00001\)](#page-8-1)*

TDEventOperation + tdEventOperationType: TDEventOperationTypeEnum

TDEventVfbPort

+ isExternal: Boolean

ClientServerOperation + fireAndForget: Boolean [0..1]

Events::TDEventVfb::Operation

[TDEventOperationType](#page-25-1)

[Enum](#page-25-1)

*Literal Description*

*Enumeration* **TDEventOperationTypeEnum**

*[Description](#page-12-0)*, *[TimingDescriptionEvent](#page-21-2) Attribute Type Mult. Kind Note*

Events::TDEventVfb::Operation

operation [ClientServerOperation](#page-96-2) 1 ref The referenced operation.

*Note* This is used to describe the specific event type of a TDEventOperation.

+operation 1

*Class* **TDEventOperation**

tdEvent OperationType AtpStructureElement

Identifiable

<span id="page-25-0"></span>**Figure 5.4: Operation**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to client-server communication at VFB level.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-22-1)*, *[TDEventVfbPort](#page-22-2)*, *[Timing](#page-12-0)*

<span id="page-25-1"></span>**Table 5.7: TDEventOperation**

5

26 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

1 attr The specific type of this timing event.

TimingDescriptionEvent TDEventVfb

Platform

AUTOSAR AP R21-11

«enumeration» TDEventOperationTypeEnum

 operationCalled operationCallReceived operationCallResponseSent operationCallResponseReceived

AtpBlueprintable AtpPrototype PortPrototype

4

**Table 5.8: TDEventOperationTypeEnum**

<span id="page-26-0"></span>**[TPS\_TIMEX\_00085]**{DRAFT} **[TDEventModeDeclaration](#page-26-1) specifies events observable at mode ports.** dThe element [TDEventModeDeclaration](#page-26-1) is used to specify events, namely initiation and propagation of mode changes, observable at required

+port

0..1

A point in time where the call of the referenced operation is received by the server SWC.

A point in time where the client SWC has received the response of the referenced operation call.

A point in time where the server SWC has terminated with the execution of the referenced operation,

AtpBlueprintable AtpPrototype PortPrototype

operationCalled A point in time where the referenced operation is called by the client SWC.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

TimingDescriptionEvent TDEventVfb

TDEventModeDeclaration + tdEventModeDeclarationType: TDEventModeDeclarationTypeEnum

TDEventVfbPort

+ isExternal: Boolean

ModeDeclarationGroupPrototype

Events::TDEventVfb::ModeDeclaration

+modeDeclaration 1

*Class* **TDEventModeDeclaration**

AtpPrototype

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to describe timing events related to mode switch communication at VFB level.

<span id="page-26-1"></span>**Figure 5.5: Mode Declaration**

5

27 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

and has sent out a response. **Tags:**atp.EnumerationLiteralIndex=3

and provided mode ports.c*[\(RS\\_TIMEX\\_00001\)](#page-8-1)*

*Enumeration* **TDEventOperationTypeEnum**

operationCall Received

operationCall ResponseReceived

operationCall ResponseSent Platform

AUTOSAR AP R21-11

«enumeration» TDEventModeDeclarationTypeEnum modeDeclarationSwitchInitiated modeDeclarationSwitchCompleted

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the referenced ModeDeclaration.

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the referenced ModeDeclaration.

1 ref The referenced mode declaration group prototype.

<span id="page-27-1"></span>1 attr The specific type of this timing event.

4

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

ModeDeclaration 0..1 ref Optional parameter which refines the scope of the

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

A point in time where the switch to the associated ModeDeclarationGroupPrototype has been

**Table 5.10: TDEventModeDeclarationTypeEnum**

<span id="page-27-0"></span>**[TPS\_TIMEX\_00090]**{DRAFT} **[TDEventTrigger](#page-28-0) specifies events observable at trigger ports** dThe element [TDEventTrigger](#page-28-0) is used to specify events, namely the activation and release of triggers, observable at required and provided trigger ports.c

28 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Table 5.9: TDEventModeDeclaration**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-22-1)*, *[TDEventVfbPort](#page-22-2)*, *[Timing](#page-12-0)*

*Class* **TDEventModeDeclaration**

entryMode Declaration

exitMode Declaration

mode Declaration

tdEventMode DeclarationType

modeDeclaration SwitchCompleted

modeDeclaration SwitchInitiated

*[\(RS\\_TIMEX\\_00001\)](#page-8-1)*

*[Description](#page-12-0)*, *[TimingDescriptionEvent](#page-21-2) Attribute Type Mult. Kind Note*

ModeDeclarationGroup

*Enumeration* **TDEventModeDeclarationTypeEnum**

completed.

initiated.

Events::TDEventVfb::ModeDeclaration

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Note* This is used to describe the specific event type of a TDEventModeDeclaration

Prototype

*Literal Description*

[TDEventMode](#page-27-1) [DeclarationTypeEnum](#page-27-1) Platform

«enumeration» TDEventTriggerTypeEnum

 triggerReleased triggerActivated

AtpBlueprintable AtpPrototype PortPrototype

+port

0..1

<span id="page-28-0"></span>**Figure 5.6: Trigger**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TDEventVfb](#page-22-1)*, *[TDEventVfbPort](#page-22-2)*, *[Timing](#page-12-0)*

trigger Trigger 1 ref The trigger which is provided (released) or required

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

triggerActivated A point in time where the referenced trigger has been successfully released and is activating

triggerReleased A point in time where the referenced trigger has been successfully released by the emitting SW-C.

**Table 5.12: TDEventTriggerTypeEnum**

29 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-28-1"></span>**Table 5.11: TDEventTrigger**

1 attr The specific type of this timing event.

(activate) in the given context.

TDEventTrigger + tdEventTriggerType: TDEventTriggerTypeEnum

TDEventVfbPort

+ isExternal: Boolean

AtpStructureElement Identifiable

*Note* This is used to describe timing events related to triggers at VFB level.

Trigger

+trigger 1

Events::TDEventVfb::Trigger

[TDEventTriggerType](#page-28-1)

[Enum](#page-28-1)

*Enumeration* **TDEventTriggerTypeEnum**

*Literal Description*

*[Description](#page-12-0)*, *[TimingDescriptionEvent](#page-21-2) Attribute Type Mult. Kind Note*

Events::TDEventVfb::Trigger

*Note* This is used to describe the specific event type of a TDEventTrigger.

runnable entities of the receiving SW-C. **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Class* **TDEventTrigger**

tdEventTrigger Type

TimingDescriptionEvent TDEventVfb

Platform

PortInterface

AtpStructureElement Identifiable

«instanceRef,atpUriDef»

«atpUriDef»

+portPrototype 0..1

+processDesign

0..1

ClientServerOperation + fireAndForget: Boolean [0..1]

+method 0..1

«atpVariation» +method 0..\*

<span id="page-29-0"></span>**5.2 Timing Events related to Service Timing**

*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00024\)](#page-9-0)*

• [VfbTiming](#page-15-1) [3.2](#page-14-0)

• [SystemTiming](#page-17-8) [3.3](#page-16-0)

• [ServiceTiming](#page-103-0) [3.6](#page-17-2)

+ majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger [0..1]

«atpVariation» +event 0..\*

+event 0..1

AutosarDataPrototype VariableDataPrototype

UploadablePackageElement ServiceInterfaceDeployment

+serviceInterfaceDeployment 0..1

UploadablePackageElement AdaptivePlatformServiceInstance

<span id="page-29-1"></span>**[TPS\_TIMEX\_00058]**{DRAFT} **Purpose of [TDEventServiceInstance](#page-30-1)** dThe element [TDEventServiceInstance](#page-30-1) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the Service view.c

UploadablePackageElement

ServiceInstanceToPortPrototypeMapping

TimingDescriptionEvent TDEventServiceInstance

ServiceInterface

«atpUriDef»

**Figure 5.7: Adaptive Service events**

30 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

+serviceInterface 0..1

«atpVariation» +field 0..\*

TDEventServiceInstanceEvent TDEventServiceInstanceField TDEventServiceInstanceMethod

+serviceInstanceToPortPrototypeMapping 0..1

+serviceInstance

0..1

+field 0..1

AutosarDataPrototype Field + hasGetter: Boolean + hasNotifier: Boolean + hasSetter: Boolean

Events related to the adaptive service can be used during the specification of:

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

*Class TDEventServiceInstance* (abstract)

communication. **Tags:**atp.Status=draft

serviceInstance ToPortPrototype Mapping

<span id="page-30-1"></span>Description::TDEventServiceInstance

[EventServiceInstanceMethod](#page-34-0) *Attribute Type Mult. Kind Note*

> ServiceInstanceToPort PrototypeMapping

*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00024\)](#page-9-0)*

TimingDescriptionEvent TDEventServiceInstance

TDEventServiceInstanceEvent + tdEventServiceInstanceEventType: TDEventServiceInstanceEventTypeEnum

> AutosarDataPrototype VariableDataPrototype

+event 0..1

ServiceInterface + majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger [0..1]

«atpVariation»

*Class* **TDEventServiceInstanceEvent**

+event 0..\*

PortInterface

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingAdaptivePlatform::Timing Description::TDEventServiceInstance::TDEventServiceInstanceEvent

**Figure 5.8: Adaptive Service Event**

<span id="page-30-2"></span>5

31 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingAdaptivePlatform::Timing

*Note* This is the abstract parent class to describe specific timing description event types for service-oriented

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-12-0)*, *[TimingDescriptionEvent](#page-21-2) Subclasses* [TDEventServiceInstanceDiscovery,](#page-35-1) [TDEventServiceInstanceEvent,](#page-30-2) [TDEventServiceInstanceField,](#page-32-0) [TD](#page-34-0)

**Table 5.13: TDEventServiceInstance**

<span id="page-30-0"></span>**[TPS\_TIMEX\_00059]**{DRAFT} **Purpose of [TDEventServiceInstanceEvent](#page-30-2)** dThe element [TDEventServiceInstanceEvent](#page-30-2) is used to describe the occurrences of an event which are observed at a specific location in the Service view.c

+serviceInstanceToPortPrototypeMapping

Platform

AUTOSAR AP R21-11

«enumeration» TDEventServiceInstanceEventTypeEnum

UploadablePackageElement

ServiceInstanceToPortPrototypeMapping

 adaptiveEventReceived adaptiveEventSent

4

**Table 5.14: TDEventServiceInstanceEvent**

adaptiveEventSent A point in time where an event provided by a service is sent through the service port of the service

**Table 5.15: TDEventServiceInstanceEventTypeEnum**

<span id="page-31-0"></span>**[TPS\_TIMEX\_00060]**{DRAFT} **Purpose of [TDEventServiceInstanceField](#page-32-0)** dThe element [TDEventServiceInstanceField](#page-32-0) is used to describe the occurrences of an event which are observed at a specific location in the Service view.c

32 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingAdaptivePlatform::Timing Description::TDEventServiceInstance::TDEventServiceInstanceEvent

*Note* This is used to describe the specific event type of a TDEventServiceInstanceEvent.

<span id="page-31-1"></span>**Tags:**atp.Status=draft

1 attr The specific type of this timing event. **Tags:**atp.Status=draft

A point in time where an event required by a service subscriber is received through the service port of

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TDEventServiceInstance](#page-30-1)*, *[Timing](#page-12-0)*

*Note* This is used to describe timing description events related to events of a service.

event [VariableDataPrototype](#page-106-2) 0..1 ref The event provided by the service.

*Class* **TDEventServiceInstanceEvent**

tdEventService InstanceEvent Type

adaptiveEvent Received

**Tags:**atp.Status=draft

[TDEventService](#page-31-1) [InstanceEventType](#page-31-1)

*Enumeration* **TDEventServiceInstanceEventTypeEnum**

**Tags:**atp.Status=draft

the service subscriber.

atp.Status=draft

atp.Status=draft

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=0

**Tags:**

provider. **Tags:**

*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00024\)](#page-9-0)*

[Enum](#page-31-1)

*Literal Description*

*[Description](#page-12-0)*, *[TimingDescriptionEvent](#page-21-2) Attribute Type Mult. Kind Note* Platform

0..1

+serviceInstanceToPortPrototypeMapping

TDEventServiceInstanceField

AutosarDataPrototype Field + hasGetter: Boolean + hasNotifier: Boolean + hasSetter: Boolean

+field 0..1

ServiceInterface + majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger [0..1]

«atpVariation» +field 0..\*

*Class* **TDEventServiceInstanceField**

tdEventService InstanceField Type

**Tags:**atp.Status=draft

[TDEventService](#page-32-1) [InstanceFieldTypeEnum](#page-32-1)

*Enumeration* **TDEventServiceInstanceFieldTypeEnum**

**Tags:**atp.Status=draft

*Literal Description*

*[Description](#page-12-0)*, *[TimingDescriptionEvent](#page-21-2) Attribute Type Mult. Kind Note*

PortInterface

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingAdaptivePlatform::Timing Description::TDEventServiceInstance::TDEventServiceInstanceField

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TDEventServiceInstance](#page-30-1)*, *[Timing](#page-12-0)*

**Table 5.16: TDEventServiceInstanceField**

<span id="page-32-1"></span>5

33 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingAdaptivePlatform::Timing Description::TDEventServiceInstance::TDEventServiceInstanceField

*Note* This is used to describe the specific event type of a TDEventServiceInstanceField.

**Tags:**atp.Status=draft

1 attr The specific type of this timing event. **Tags:**atp.Status=draft

*Note* This is used to describe timing description events related to fields of a service.

field Field 0..1 ref The field provided by the service.

<span id="page-32-0"></span>**Figure 5.9: Adaptive Service Field**

TimingDescriptionEvent TDEventServiceInstance

+ tdEventServiceInstanceFieldType: TDEventServiceInstanceFieldTypeEnum

Platform

AUTOSAR AP R21-11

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

**Table 5.17: TDEventServiceInstanceFieldTypeEnum**

<span id="page-33-0"></span>**[TPS\_TIMEX\_00061]**{DRAFT} **Purpose of [TDEventServiceInstanceMethod](#page-34-0)** dThe element [TDEventServiceInstanceMethod](#page-34-0) is used to describe the occurrences of an event which are observed at a specific location in the Service view.c

34 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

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

*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00024\)](#page-9-0)*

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

tdEventService InstanceMethod

Type

**Tags:**atp.Status=draft

[TDEventService](#page-34-1) [InstanceMethodType](#page-34-1)

[Enum](#page-34-1)

*Literal Description*

*[Description](#page-12-0)*, *[TimingDescriptionEvent](#page-21-2) Attribute Type Mult. Kind Note*

*Enumeration* **TDEventServiceInstanceMethodTypeEnum**

**Tags:**atp.Status=draft

«atpVariation»

+method 0..\*

AtpStructureElement Identifiable

PortInterface

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingAdaptivePlatform::Timing Description::TDEventServiceInstance::TDEventServiceInstanceMethod

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TDEventServiceInstance](#page-30-1)*, *[Timing](#page-12-0)*

**Table 5.18: TDEventServiceInstanceMethod**

5

35 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-34-1"></span>**Tags:**atp.Status=draft

1 attr The specific type of this timing event. **Tags:**atp.Status=draft

*Note* This is used to describe timing description events related to methods of a service.

method [ClientServerOperation](#page-96-2) 0..1 ref The method provided by the service.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingAdaptivePlatform::Timing Description::TDEventServiceInstance::TDEventServiceInstanceMethod

*Note* This is used to describe the specific event type of a TDEventServiceInstanceMethod.

<span id="page-34-0"></span>**Figure 5.10: Adaptive Service Method**

TimingDescriptionEvent TDEventServiceInstance

Platform

AUTOSAR AP R21-11

UploadablePackageElement

«enumeration» TDEventServiceInstanceMethodTypeEnum

ServiceInstanceToPortPrototypeMapping

 adaptiveMethodCalled adaptiveMethodCallReceived adaptiveMethodResponseSent adaptiveMethodResponseReceived

4

**Table 5.19: TDEventServiceInstanceMethodTypeEnum**

<span id="page-35-0"></span>**[TPS\_TIMEX\_00062]**{DRAFT} **Purpose of [TDEventServiceInstanceDiscov](#page-35-1)[ery](#page-35-1)** dThe element [TDEventServiceInstanceDiscovery](#page-35-1) is used to describe the occurrences of an event which are observed at a specific location in the Service view.c

+serviceInstanceToPortPrototypeMapping

**Figure 5.11: Adaptive Service Discovery**

<span id="page-35-1"></span>5

36 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingAdaptivePlatform::Timing Description::TDEventServiceInstance::TDEventServiceInstanceService *Note* This is used to describe timing description events related to different phases of service discovery.

A point in time where a method of a service is called through the service subscriber's service port.

A point in time where a method call of a service is received through the service provider's service port.

A point in time where a response of a method call of a service is received through the service

A point in time where a response of a method call of a service is sent through the service provider's

0..1

*Enumeration* **TDEventServiceInstanceMethodTypeEnum**

atp.Status=draft

atp.Status=draft

atp.Status=draft

atp.Status=draft

*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00024\)](#page-9-0)*

*Class* **TDEventServiceInstanceDiscovery**

**Tags:**atp.Status=draft

TDEventServiceInstanceDiscovery + tdEventServiceInstanceDiscoveryType: TDEventServiceInstanceDiscoveryTypeEnum

TimingDescriptionEvent TDEventServiceInstance

service port. **Tags:**

atp.EnumerationLiteralIndex=0

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=3

atp.EnumerationLiteralIndex=2

subscribers's service port.

**Tags:**

**Tags:**

**Tags:**

adaptiveMethod Called

adaptiveMethodCall

adaptiveMethod ResponseReceived

adaptiveMethod ResponseSent

Received

Platform

AUTOSAR AP R21-11

UploadablePackageElement

«enumeration» TDEventServiceInstanceDiscoveryTypeEnum

ServiceInstanceToPortPrototypeMapping

 adaptiveServiceOfferStarted adaptiveServiceOfferCompleted adaptiveServiceFindStarted adaptiveServiceFindCompleted adaptiveServiceStopSubscriptionStarted adaptiveServiceStopSubscriptionCompleted adaptiveServiceSubscriptionStarted adaptiveServiceSubscriptionCompleted adaptiveServiceSubscriptionAcknowledgeCompleted adaptiveServiceSubscriptionAcknowledgeStarted

4

**Table 5.20: TDEventServiceInstanceDiscovery**

A point in time where a service subscriber completes to find a needed service.

A point in time where a service subscriber starts to find a needed service.

A point in time where a service provider completes to offer a needed service.

A point in time where a service provider starts to offer a needed service.

A point in time where a service subscriber completes to stop subscribing to a needed service.

A point in time where a service subscriber starts to stop subscribing to a needed service.

A point in time where a service provider completes to acknowledge subscription to a needed service.

A point in time where a service provider starts to acknowledge subscription to a needed service.

A point in time where a service subscriber completes to subscribe to a needed service.

5

37 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-36-0"></span>1 attr The specific type of this timing event. **Tags:**atp.Status=draft

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TDEventServiceInstance](#page-30-1)*, *[Timing](#page-12-0)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingAdaptivePlatform::Timing Description::TDEventServiceInstance::TDEventServiceInstanceService *Note* This is used to describe the specific event type of a TDEventServiceInstanceDiscovery.

*Class* **TDEventServiceInstanceDiscovery**

[TDEventService](#page-36-0) [InstanceDiscoveryType](#page-36-0)

[Enum](#page-36-0)

*Literal Description*

**Tags:**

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

adaptiveService Subscription Completed

*[Description](#page-12-0)*, *[TimingDescriptionEvent](#page-21-2) Attribute Type Mult. Kind Note*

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

atp.EnumerationLiteralIndex=5

Platform

TDEventOccurrenceExpression

«atpMixedString» TDEventOccurrenceExpressionFormula

+formula 1

4

**Table 5.21: TDEventServiceInstanceDiscoveryTypeEnum**

<span id="page-37-1"></span>**[TPS\_TIMEX\_00086]**{DRAFT} **Purpose of [TDEventComplex](#page-37-2)** dThe element [TDE](#page-37-2)[ventComplex](#page-37-2) is used to specify relationships between occurrences of events.c*[\(RS\\_-](#page-8-1)*

<span id="page-37-2"></span>**Figure 5.12: Complex timing event**

The context of a complex timing event either is described informally, e.g. using the documentation block,

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

or is described formally by the associated TDEventOccurrenceExpression.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-12-0)*, *[TimingDescriptionEvent](#page-21-2)* 5

38 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

A point in time where a service subscriber starts to subscribe to a needed service.

*Enumeration* **TDEventServiceInstanceDiscoveryTypeEnum**

atp.EnumerationLiteralIndex=4

Complex timing events can be used during the specification of:

+occurrenceExpression

0..1

**Tags:**

<span id="page-37-0"></span>**5.3 Complex Timing Event**

atp.Status=draft

adaptiveService SubscriptionStarted

*[TIMEX\\_00001\)](#page-8-1)*

• [VfbTiming](#page-15-1) [3.2](#page-14-0)

• [SystemTiming](#page-17-8) [3.3](#page-16-0)

TimingDescription TimingDescriptionEvent

+event 0..1

{subsets atpReference}

Events::TDEventComplex *Note* This is used to describe complex timing events.

TDEventComplex

*Class* **TDEventComplex**

Platform

AUTOSAR AP R21-11

FormulaExpression

4

**Table 5.22: TDEventComplex**

A complex timing event is a special observable event. In comparison to the "atomic" events described above a complex event does not contain information about the context it references, like [VariableDataPrototype](#page-106-2) in [TDEventVariableDataPro](#page-24-1)[totype](#page-24-1). Instead, a complex event uses the occurrence expression to specify the context with regard to occurrences of [TimingDescriptionEvent](#page-21-2)s as describe in

The [TimingDescriptionEvent](#page-21-2)s mentioned in the previous sections allow to specify observable events with a well-defined context. However, sometimes the context information of the events is not sufficient, because additional conditions, like a value filter or additional stimuli, influence the occurrence. Thus, the occurrence expression provides

The occurrence expression provides the ability to refine the context specification of a

**Content Filter** filters occurrences of an atomic event based on the *value* of exchanged

**Complex Event** combines any number of atomic and complex event to specify a new

39 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-38-0"></span>**5.4 Occurrence Expression Language for Timing Events**

*Class* **TDEventComplex**

the following section.

*Attribute Type Mult. Kind Note* – – – – –

means to overcome the limitations of atomic events.

timing event for the following cases:

timing event.

data or operation arguments.

Platform

AutosarVariableInstance

AutosarOperationArgumentInstance

+argument 0..\*

+variable 0..\*

> +mode 0..\*

+formula 1

<span id="page-39-1"></span>**Figure 5.13: The occurrence expression**

As shown in Figure [5.13,](#page-39-1) each [TimingDescriptionEvent](#page-21-2) aggregates a [TDE](#page-43-0)[ventOccurrenceExpression](#page-43-0) as optional parameter. A [TDEventOccurrenceEx](#page-43-0)[pression](#page-43-0) is a container for all information required to formulate the expression. The expression itself is defined via [TDEventOccurrenceExpressionFormula](#page-43-1) which is derived from [FormulaExpression](#page-99-1) (see Generic Structure Template [\[5\]](#page-4-8)). The [TDE](#page-43-1)[ventOccurrenceExpressionFormula](#page-43-1) uses the capabilities of the [FormulaEx-](#page-99-1)

• The function *TIMEX\_value*, which requires as operand either a reference to an [AutosarVariableInstance](#page-44-0) or a reference to an [AutosarOperationArgu](#page-44-1)[mentInstance](#page-44-1) whose value shall be evaluated. The return type of this function

• The function *TIMEX\_occurs*, which requires as operand a reference to the [Tim](#page-21-2)[ingDescriptionEvent](#page-21-2) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-96-1). It returns TRUE if the referenced timing event occurs

• The function *TIMEX\_hasOccurred*, which requires as operand a reference to the [TimingDescriptionEvent](#page-21-2) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-96-1). It returns TRUE if the referenced timing event has occurred *at least once* before or at the same point in time the expression is

• The function *TIMEX\_timeSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-21-2) whose occurrence shall be evaluated. The return type of this function is [Float](#page-99-2) and the unit is seconds. It returns the time difference between the point in time of the last occurrence of the refer-

40 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

enced event and the point in time the expression is evaluated.

[pression](#page-99-1) and adds the following functions to the expression language:

is [Numerical](#page-100-1) (see constraint [\[constr\\_4591\]](#page-40-0)).

at the point in time the expression is evaluated.

TimingModeInstance

+mode 0..1

<span id="page-39-0"></span>**5.4.1 Specifying an Occurrence Expression**

0..1

+occurrenceExpression

TDEventOccurrenceExpression

TimingDescription TimingDescriptionEvent

> {subsets atpReference}

evaluated.

+event 0..1

Platform

FormulaExpression

«atpMixedString» TDEventOccurrenceExpressionFormula

Identifiable

Identifiable

Identifiable

AUTOSAR AP R21-11

+variable 0..1 {subsets atpReference}

> +argument 0..1 {subsets atpReference}

• The function *TIMEX\_angleSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-21-2) whose occurrence shall be evaluated. The return type of this function is [Float](#page-99-2) and the unit is degree. It returns the angle of the crank shaft between the point in time of the last occurrence of

• The function *TIMEX\_modeActive* queries the [TimingModeInstance](#page-105-1) specified as argument. The return type of this function is [Boolean](#page-96-1). It returns TRUE if the specified mode declaration is *active* at the point in time the expression is

All operands required by the functions are references to model elements. Thus, [TDE](#page-43-1)[ventOccurrenceExpressionFormula](#page-43-1) requires references to the respective elements of type [TimingDescriptionEvent](#page-21-2), [AutosarVariableInstance](#page-44-0) and [Au](#page-44-1)[tosarOperationArgumentInstance](#page-44-1). Due to the atpMixedString nature of the [TDEventOccurrenceExpressionFormula](#page-43-1) several references can be used within

<span id="page-40-2"></span>**[constr\_4569]**{DRAFT} **Restricted usage of functions** dThe functions *TIMEX\_occurs*, *TIMEX\_hasOccurred*, *TIMEX\_timeSinceLastOccurrence*, *TIMEX\_angleSinceLastOccurrence*, and *TIMEX\_modeActive* can only be used for occurrence expressions, which are applied to events of type [TDEventComplex](#page-37-2).c*()*

<span id="page-40-1"></span>**[constr\_4570]**{DRAFT} **Application rule for the occurrence expression in [TDE](#page-37-2)[ventComplex](#page-37-2)** dThe occurrence expression shall be specified such that it describes an *event* rather than a state. As a consequence the occurrence expression shall ensure that a complex timing event *could* only occur at the occurrence time of one of the

<span id="page-40-3"></span>**[constr\_4571]**{DRAFT} **Use references only as function operands** dThe references to model elements (e.g. the *timing event* reference targeting [TimingDescription-](#page-21-2)[Event](#page-21-2)) do have specific semantics. The usage of these references within the expres-

<span id="page-40-0"></span>**[constr\_4591]**{DRAFT} **Use only Numericals in [TDEventOccurrenceExpres](#page-43-0)[sion](#page-43-0)** dThe target data prototype of the instance references of [variable](#page-43-2) and [ar-](#page-43-3)

The example given below shows how to combine the functions mentioned above. The occurrence expression for a complex event called *EC* shall be described. Figure [5.14](#page-41-0)

41 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

sion is *only* allowed as operand of the functions mentioned above.c*()*

sketches the AUTOSAR software component model of this example.

the referenced event and the point in time the expression is evaluated.

evaluated, otherwise it returns FALSE.

referenced [TimingDescriptionEvent](#page-21-2)s.c*()*

[gument](#page-43-3) shall be [Numerical](#page-100-1).c*()*

the occurrence expression.

Platform

<span id="page-41-0"></span>**Figure 5.14: The software architecture used by the Occurrence Expression Example**

**Condition1** Either atomic timing event *E1* or *E2* shall occur. In this example, *E1*

**Condition3** The [VariableDataPrototype](#page-106-2)s called *DE1* and *DE2* shall be received

The complex event *EC* would be described by the following occurrence expression:

TIMEX\_timeSinceLastOccurrence( /example/expression/E2 ) ) <= 0.0005

42 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

and *E2* are atomic timing events which occur when the [VariableDataPro](#page-106-2)[totype](#page-106-2) *DE1* and *DE2* are received on [PortPrototype](#page-101-0) called *Required Port* of

The complex event *EC* occurs when the following conditions are fulfilled:

**Condition2** [VariableDataPrototype](#page-106-2) called *DE3* shall be greater than 3.

&& abs( TIMEX\_timeSinceLastOccurrence( /example/expression/E1 ) -

the adaptive software software component called *Swc1*.

within a time interval of maximum 0.5 milliseconds.

( TIMEX\_occurs( /example/expression/E1 )

|| TIMEX\_occurs( /example/expression/E2 ) )

&& TIMEX\_value( /example/expression/EC/DE3 ) > 3

//Condition 1

//Condition 2

//Condition 3

Platform

Due to the first condition the complex event *EC* can only occur when one of the atomic events *E1* or *E2* occurs at the point in time of evaluation. Thus, this expression satisfies

The corresponding AUTOSAR XML file fragment for the complex event *EC* has the

**Listing 5.1: AUTOSAR XML representation of the occurrence expression for the complex**

**<VARIABLE-INSTANCE-IREF>**...**</VARIABLE-INSTANCE-IREF>**

((TIMEX\_occurs(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">/example/expression/E1</EVENT-REF>) || TIMEX\_occurs(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">/example/expression/E2</EVENT-REF>))

TIMEX\_value(<VARIABLE-REF DEST="AUTOSAR-VARIABLE-INSTANCE ">/example/expression/EC/DE3 </VARIABLE-REF>) > 3

- TIMEX\_timeSinceLastOccurrence(<EVENT-REF DEST="TD-EVENT

abs(TIMEX\_timeSinceLastOccurrence(<EVENT-REF DEST="TD-

the semantics constraint defined in [\[constr\\_4570\]](#page-40-1).

**<SHORT-NAME>**expression**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E1**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E2**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<AUTOSAR-VARIABLE-INSTANCE> <SHORT-NAME>**DE3**</SHORT-NAME>**

**</AUTOSAR-VARIABLE-INSTANCE>**

EVENT-VARIABLE-DATA-PROTOTYPE"> /example/expression/E1</EVENT-REF>)

/example/expression/E1<EVENT-REF>))

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/example/

43 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

-VARIABLE-DATA-PROTOTYPE">

**<SHORT-NAME>**EC**</SHORT-NAME> <OCCURRENCE-EXPRESSION>**

**<SHORT-NAME>**example**</SHORT-NAME>**

**<TIMING-DESCRIPTIONS>**

**<TD-EVENT-COMPLEX>**

**<VARIABLES>**

**</VARIABLES>**

following appearance:

**<VFB-TIMING>**

...

...

**<FORMULA>**

&&

&&

<= 0.0005)

**</TD-EVENT-COMPLEX> </TIMING-DESCRIPTIONS>**

**</OCCURRENCE-EXPRESSION>**

expression/SWC1**</COMPONENT-REF>**

**</FORMULA>**

**</VFB-TIMING>**

**event EC**

**<AR-PACKAGE>**

**<ELEMENTS>**

Platform

**</ELEMENTS> </AR-PACKAGE>**

*Base ARObject*

<span id="page-43-3"></span>argument [AutosarOperation](#page-44-1)

formula [TDEventOccurrence](#page-43-1)

<span id="page-43-2"></span>variable [AutosarVariable](#page-44-0)

[Instance](#page-44-0)

*Class* **TDEventOccurrenceExpression**

timing events.

[ArgumentInstance](#page-44-1)

[ExpressionFormula](#page-43-1)

Events::TDEventOccurrenceExpression

*Attribute Type Mult. Kind Note*

*Class* <<atpMixedString>> **TDEventOccurrenceExpressionFormula**

Events::TDEventOccurrenceExpression

AUTOSAR Timing Extensions.

*Attribute Type Mult. Kind Note*

*Base ARObject*, *[FormulaExpression](#page-99-1)*

[ArgumentInstance](#page-44-1)

argument [AutosarOperation](#page-44-1)

variable [AutosarVariable](#page-44-0)

[Instance](#page-44-0)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is used to specify a filter on the occurrences of TimingDescriptionEvents by means of a TDEvent

mode [TimingModeInstance](#page-105-1) \* aggr An occurrence expression can reference an arbitrary

**Table 5.23: TDEventOccurrenceExpression**

timing event occurrences in correlation with specific variable and argument values.

event [TimingDescriptionEvent](#page-21-2) 0..1 ref This is one particular timing description event used in the

**Table 5.24: TDEventOccurrenceExpressionFormula**

44 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

mode [TimingModeInstance](#page-105-1) 0..1 ref This is one particular mode used in the expression

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This is an extension of the FormulaExpression for the AUTOSAR Timing Extensions.

OccurrenceExpressionFormula. Filter criteria can be variable and argument values, i.e. the timing event only occurs for specific values, as well as the temporal characteristics of the occurrences of arbitrary

<span id="page-43-0"></span>\* aggr An occurrence expression can reference an arbitrary

be referenced in the expression.

the occurrence expression.

<span id="page-43-1"></span>expression.

A TDEventOccurrenceExpressionFormula provides the means to express the temporal characteristics of

0..1 ref This is one particular argument value used in the

0..1 ref This is one particular variable value used in the expression formula.

expression formula.

expression formula.

formula.

The formal definition of the extended functions (ExtUnaryFunctions) is described in detail in the

1 aggr This is the expression formula which is used to describe

\* aggr An occurrence expression can reference an arbitrary

number of OperationArgumentPrototypes in its expression. This association aggregates instance references to OperationArgumentPrototypes which can

number of TimingModeInstances in its expression. This association aggregates instance references to Mode Declaration which can be referenced in the expression.

number of VariableDataPrototypes in its expression. This association aggregates instance references to Variable DataPrototypes which can be referenced in the

Platform

**InstanceRef implemented by:**VariableInComponent

**InstanceRef implemented by:**OperationArgumentIn

*Class* **AutosarVariableInstance**

one of the following variables:

*Class* **AutosarOperationArgumentInstance**

following arguments:

operation Argument Instance

ServerInterface *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This class represents a reference to a variable instance within AUTOSAR. This way it is possible to

variableInstance DataPrototype 1 iref This is the reference to the instanceRef definition.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::TimingDescription

*Note* This class represents a reference to an argument instance. This way it is possible to reference an

Events::TDEventOccurrenceExpression::InstanceRefsUsage

• an element inside of a composite variable provided via a PortPrototype

**Table 5.25: AutosarVariableInstance**

reference a variable instance in the occurrence expression formula. The variable instance can target to

<span id="page-44-1"></span>InstanceRef

argument instance in the occurrence expression formula. The argument instance can target to one of the

• an element inside of a composite argument used in an operation of a PortPrototype with Client

ComponentInstanceRef

• a whole argument used in an operation of a PortPrototype with ClientServerInterface

DataPrototype 1 iref This is the reference to the instanceRef definition.

**Table 5.26: AutosarOperationArgumentInstance**

45 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-44-0"></span>Events::TDEventOccurrenceExpression::InstanceRefsUsage

• a variable provided via a PortPrototype as whole

Platform

«atpDerived» +base 1 {redefines atpBase}

+contextPortPrototype

1 {subsets atpContextElement}

«isOfType» +type

0..1 {redefines atpType}

Identifiable

VariableInComponentInstanceRef

AutosarDataPrototype ApplicationCompositeElementDataPrototype

+contextDataPrototype

AtpPrototype

DataPrototype

1 {redefines atpTarget}

+variableInstance 1

+targetDataProtoype

**AUTOSAR.**

AtpInstanceRef

{ordered, subsets atpContextElement}

+contextComponent 0..\*

AtpPrototype SwComponentPrototype

VariableDataPrototype

**Figure 5.15: The required context information to reference a variable instance within**

46 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

0..1 {subsets atpContextElement}

+rootVariableDataPrototype

0..\* {ordered, subsets atpContextElement}

AutosarVariableInstance

Platform

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

AtpBlueprintable AtpPrototype PortPrototype

+port 0..\*

«atpVariation,atpSplitable»

«isOfType»

0..1 {redefines atpType}

Identifiable

OperationArgumentInComponentInstanceRef

AutosarDataPrototype ApplicationCompositeElementDataPrototype

<span id="page-46-0"></span>**5.4.2 Occurrence Expression Language Syntax**

+contextDataPrototype

AtpPrototype

DataPrototype

1 {redefines atpTarget}

+targetDataPrototype

**stance within AUTOSAR.**

functions and references.

**ExtUnaryFuncName** : 'TIMEX\_value' |

;

+operationArgumentInstance 1

AutosarOperationArgumentInstance AtpPrototype

+contextComponent 0..\*

SwComponentPrototype

{ordered, subsets atpContextElement}

AtpInstanceRef

ArgumentDataPrototype

+rootArgumentDataPrototype

0..\* {ordered, subsets atpContextElement}

+ serverArgumentImplPolicy: ServerArgumentImplPolicyEnum [0..1]

**Figure 5.16: The required context information to reference an operation argument in-**

The occurrence expression language is based on the syntax of the formula language defined in the Generic Structure Template [\[5\]](#page-4-8). It extends the language by additional functions and additional references to model elements. In the following, the implications of the extensions to the syntax are presented based on the grammar definition.

Note: The grammar defined for the formula language is not part of the listing below. It presents only the timing specific extensions of the formula language and the enhanced

**Listing 5.2: AUTOSAR Occurrence Expression Language**

'TIMEX\_timeSinceLastOccurrence' | 'TIMEX\_angleSinceLastOccurrence' |

47 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

'TIMEX\_occurs' | 'TIMEX\_hasOccurred' |

'TIMEX\_modeActive'

+ direction: ArgumentDirectionEnum [0..1]

Platform

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

AtpBlueprintable AtpPrototype PortPrototype

«atpVariation,atpSplitable»

AtpStructureElement Identifiable

ClientServerOperation + fireAndForget: Boolean [0..1]

«atpVariation» +argument

+port 0..\* +contextPortPrototype

+type

1 {subsets atpContextElement}

0..\* {ordered}

+contextOperation 1

{subsets atpContextElement}

0..1 {subsets atpContextElement}

<span id="page-47-0"></span>**5.4.3 Interpreting an Occurrence Expression**

filter or as a complex event.

<span id="page-47-1"></span>**5.4.3.1 Interpreting a Content Filter**

in time the atomic event occurs.

[VariableDataPrototype](#page-106-2).c*()*

CALL-RESPONSE-RECEIVED).c*()*

Based on the specification mechanism described in the previous sections it is possible to use the occurrence expression formula to refine the timing specification to the intended precision. This section describes how such an occurrence expression has to be interpreted. The duty of the interpreter is to determine the occurrences of the [Tim](#page-21-2)[ingDescriptionEvent](#page-21-2) for which the occurrence expression is defined. This is done in two ways, depending on whether the occurrence expression is used as a content

In this case, the occurrence expression is defined for an atomic event. Only the unary timing function *TIMEX\_value(<reference to argument or variable>)* is allowed to be used for the content filter. On each occurrence of the atomic event the interpreter checks whether the content filter defined by the expression is fulfilled. This is done by

**AutosarVariableInstance** the value of the referenced variable is evaluated at the point

**AutosarOperationArgumentInstance** the value of the referenced argument is evalu-

<span id="page-47-3"></span>**[constr\_4592]**{DRAFT} **Restricted usage of [AutosarVariableInstance](#page-44-0) for Content Filter** dIf a content filter is defined for an atomic event then references to [AutosarVariableInstance](#page-44-0)s are only allowed if the atomic event is of type [TDE](#page-24-1)[ventVariableDataPrototype](#page-24-1). Only if such an atomic event occurs, the value of the variables can be evaluated. Thus, also the scope of the atomic event shall be the same as the [AutosarVariableInstance](#page-44-0), meaning that they shall point to the same

<span id="page-47-2"></span>**[constr\_4572]**{DRAFT} **Restricted usage of [AutosarOperationArgumentIn](#page-44-1)[stance](#page-44-1) for Content Filter** dIf a content filter is defined for an atomic event then references to [AutosarOperationArgumentInstance](#page-44-1)s are only allowed if the atomic event is of type [TDEventOperation](#page-25-0). Only if such an atomic event occurs, the value of the operation arguments can be evaluated. Thus, also the scope of the atomic event shall be the same as the [AutosarOperationArgumentInstance](#page-44-1), meaning that they shall point to the same [ClientServerOperation](#page-96-2). Finally, references to an [AutosarOperationArgumentInstance](#page-44-1) with argument direction "out" are only allowed, if the atomic event of type [TDEventOperation](#page-25-0) refers either to the point in time when the operation call response has been sent (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-SENT) or to the point in time when the operation call response has been received (TD-EVENT-OPERATION-TYPE=OPERATION-

48 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

evaluating the function *TIMEX\_value* based on its operand type:

ated at the point in time the atomic event occurs.

Platform

In this case, the occurrence expression is defined for a complex event. All features of the occurrence expression language can be used for this expression type. At a specific point in time *t*, the interpreter evaluates the expression to determine if the complex

Considering the occurrence expression defined for the example given in Section [5.4.1,](#page-39-0) the interpreter "implements" a function *EC(t)* which returns TRUE, if the complex event

TIMEX\_timeSinceLastOccurrence( t, /example/expression/E2 ) ) <= 0.0005

Since the expression satisfies [\[constr\\_4570\]](#page-40-1), it shall only be evaluated at occurrence times of *E1* or *E2*, because only then the complex event *EC* can occur and the expres-

As shown in the sketched trace in Figure [5.17](#page-49-0) the timing description events called *E1* and *E2* occur at different times. On the left hand side of this figure the two events occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E2* occurs. The result of the occurrence expression at this point in time, tevaluate respectively tE2, is TRUE. On the right hand side of this figure the two events do not occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E1* occurs. The result of the occurrence expression at this point in time,

49 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

&& abs( TIMEX\_timeSinceLastOccurrence( t, /example/expression/E1 ) -

<span id="page-48-0"></span>**5.4.3.2 Interpreting a Complex Event**

( TIMEX\_occurs( t, /example/expression/E1 )

|| TIMEX\_occurs( t, /example/expression/E2 ) ) && TIMEX\_value( t, /example/expression/EC/DE3 ) > 3

event has occurred.

EC occurs at time *t*:

sion can return TRUE.

tevaluate respectively tE1, is FALSE.

EC(t) =

Platform

<span id="page-49-0"></span>**Figure 5.17: Trace showing various occurrences of the timing description events** *E1* **and**

Based on the several functions provided by the occurrence expression language, the

• the value of a referenced [AutosarOperationArgumentInstance](#page-44-1) at time *t*.

• the occurrences of a referenced [TimingDescriptionEvent](#page-21-2) at time *t* and be-

• Model analysis and simulation: In a deterministic system environment, occurrences of [TimingDescriptionEvent](#page-21-2)s can be determined offline, for example the point in time a frame will be transmitted in the static segment of a FlexRay

• Target trace: The required information can be gathered from a running system by recording the points in time a [TimingDescriptionEvent](#page-21-2) has occurred.

• TIMEX\_value(t, <reference to an [AutosarVariableInstance](#page-44-0)>) returns the

• TIMEX\_value(t, <reference to an [AutosarOperationArgumentInstance](#page-44-1)>)

• TIMEX\_occurs(t, <reference to a [TimingDescriptionEvent](#page-21-2)>) returns TRUE (or 1) if the referenced event has occurred at time *t*, else it returns FALSE (or 0).

50 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

If the interpreter has the required information as input, the different functions provided

by the occurrence expression language can be interpreted as follows:

returns the operation argument value at time *t*.

• the value of a referenced [AutosarVariableInstance](#page-44-0) at time *t*.

*E2***, as well as the value of the variable** *DE3***.**

fore.

network.

variable value at time *t*.

interpreter requires the following information from the system:

There are different ways to gather the required information:

Platform

• TIMEX\_hasOccurred(t, <reference to a [TimingDescriptionEvent](#page-21-2)>) returns TRUE (or 1) if the referenced event has occurred *at least once* before or at time

• TIMEX\_timeSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-21-2)[Event](#page-21-2)>) returns the time difference between *t* and the point in time of the last

• TIMEX\_angleSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-21-2)[Event](#page-21-2)>) returns the angle difference between *t* and the point in time of the last

• TIMEX\_modeActive(t, <reference to a [TimingModeInstance](#page-105-1)>) returns TRUE (or 1) if the referenced mode is active at time *t*, else it returns FALSE (or 0).

<span id="page-50-1"></span>**[TPS\_TIMEX\_00070]**{DRAFT} **Purpose of [TimingDescriptionEventChain](#page-51-0)** dThe element [TimingDescriptionEventChain](#page-51-0) is used to specify a causal relationship between timing description events and their occurrences during the runtime of

A timing event chain describes a causal order for a set of functionally dependent timing events. Each event chain defines at least the relationship between two differing events, its *stimulus* and *response* [\[constr\\_4581\]](#page-51-1). This means that if the stimulus event occurs then the response event occurs after or in other words the response event follows if

> Identifiable TimingDescription

TimingDescriptionEventChain TimingDescriptionEvent

**Figure 6.1: TimingDescriptionEventChain**

51 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

+response

+stimulus

1

1

+segment 1..\*

occurrence of the referenced event. The unit of time is seconds.

occurrence of the referenced event. The unit of angle is degree.

a system.c*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00004,](#page-8-3) [RS\\_TIMEX\\_00005\)](#page-8-4)*

<span id="page-50-0"></span>**6 Timing Description Event Chains**

and only if the stimulus event occurred before.

*t*.

Platform

*Class* **TimingDescriptionEventChain**

*segments*.

<span id="page-51-4"></span>segment [TimingDescriptionEvent](#page-51-0) [Chain](#page-51-0)

semantics.

[response](#page-51-3).c*()*

*()*

shall reference itself.c*()*

*Attribute Type Mult. Kind Note*

reference the same [TimingDescriptionEvent](#page-21-2).c*()*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TimingDescription](#page-12-0)*

*Note* An event chain describes the causal order for a set of functionally dependent timing events. Each event

<span id="page-51-3"></span>response [TimingDescriptionEvent](#page-21-2) 1 ref The response event representing the point in time where

<span id="page-51-2"></span>stimulus [TimingDescriptionEvent](#page-21-2) 1 ref The stimulus event representing the point in time where

**Table 6.1: TimingDescriptionEventChain**

Thus, by means of an event chain, the correlation between a stimulation of a system and its corresponding response can be explicitly described, and used as a formalized definition of the scope for timing constraints. This is important, because timing constraints refer to a specific part of the overall system's timing and need clear validity

<span id="page-51-1"></span>**[constr\_4581]**{DRAFT} **Specifying stimulus and response in [TimingDescrip](#page-51-0)[tionEventChain](#page-51-0)** dThe references between [TimingDescriptionEventChain](#page-51-0) and [TimingDescriptionEvent](#page-21-2) playing the role [stimulus](#page-51-2) and [response](#page-51-3) shall not

<span id="page-51-5"></span>**[constr\_4582]**{DRAFT} **Specifying event chain segments** dIf a [TimingDescrip](#page-51-0)[tionEventChain](#page-51-0) consists of further event chain segments then at least one sequence of event chain segments shall exist from the event chain's [stimulus](#page-51-2) to the

<span id="page-51-6"></span>**[constr\_4583]**{DRAFT} **Referencing no further event chain segments** dIf a [Tim](#page-51-0)[ingDescriptionEventChain](#page-51-0) is not subdivided in further event chain segments, then the reference playing the role of [segment](#page-51-4) shall reference this [TimingDescrip](#page-51-0)[tionEventChain](#page-51-0). In other words, an event chain without any event chain segment

<span id="page-51-7"></span>**[constr\_4584]**{DRAFT} **Specifying [stimulus](#page-51-2) event and [response](#page-51-3) event of first and last event chain segment** dThe [stimulus](#page-51-2) event of the first event chain segment and the [response](#page-51-3) event of the last event chain segment shall reference the [stimulus](#page-51-2) and [response](#page-51-3) of the parent event chain the event chain segments directly belong to.c

52 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-51-0"></span>chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically decomposed into an arbitrary number of sub-chains, so called *event chain*

of sub-chains.

the event chain is terminated. **Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

the event chain is activated. **Tags:**xml.sequenceOffset=10

1..\* ref A composed event chain consists of an arbitrary number

Platform

The following subsections describe how to structure event chains for systems. Depending on the pre-conditions two different approaches can be distinguished: top-down

The decomposition and composition of event chains can be performed according to the software component hierarchy, but does not necessarily have to follow this hierarchy. The primary purpose is to increase respectively decrease granularity of the timing

Note that event chains are used in all AUTOSAR timing views and any composition and decomposition of event chains can be done across various AUTOSAR timing views.

In a first step the time critical path in the system is identified. This means that a causal relationship between a stimulus event and response event is described by an event chain. For this event chain a timing constraint is specified describing the time budget. The second step is to decompose this event chain into event chain segments which

Since event chain segments are event chains as well, these event chain segments can

Figure [6.2](#page-54-1) shows a time critical path between the event "requesting the brake pedal position" (*Stimulus*) and the event "making available the determined vehicle speed" (*Response*). This event chain (*EC*) is subject to a timing constraint, namely a [Laten](#page-77-0)[cyTimingConstraint](#page-77-0), and is budgeted accordingly. For example, the time budget

In subsequent steps of the development and with deeper knowledge about the system's dynamics, this event chain and its time budget can be split across the system's components. This results in the event chain segments *EC1*, *EC2* and *EC3* and their appropriate time budgets. The sum of these time budgets shall not exceed the given

In the first step the system is build up based on available software components including timing descriptions. In the second step available event chains are connected with each other. This results in a sequence of event chains where the response event of one event chain plays the role of the stimulus event of the subsequent event chain. In the third step, a high-level event chain is specified based on a sequence of available event chains which play the role of event chain *segments*. For this high-level event chain a time budget shall be specified. Finally, the aggregated time budget needs to be

53 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

implies that the given time budget gets split — decomposed —, too.

for the event chain *EC* is constrained by a maximum latency of 2 ms.

<span id="page-52-0"></span>**6.1 Approach**

descriptions.

<span id="page-52-1"></span>**6.1.1 Decomposition**

time budget of 2 ms.

<span id="page-52-2"></span>**6.1.2 Composition**

be subject to further decomposition.

(decomposition) and bottom-up (composition).

Platform

assessed if acceptable which means that the aggregated time budget shall be equal or

Figure [6.2](#page-54-1) shows the connected event chains *EC1*, *EC2* and *EC3*. For each event chain a time budget, using a [LatencyTimingConstraint](#page-77-0), is specified: The time budget of event chain *EC1* is 0.5 ms, of event chain *EC2* is 0.6 ms and of event chain *EC3* is 0.7 ms. The high-level event chain *EC* is a composition of the event chains *EC1*, *EC2* and *EC3*. The stimulus event of the high-level event chain is the event "requesting the brake pedal position" (*Stimulus*) and the response event of the high-level event chain is the event "making available the determined vehicle speed" (*Response*). Eventually, a time budget is assigned to the high-level event chain using a [Latency-](#page-77-0)[TimingConstraint](#page-77-0), for example 2 ms. This value is consistent with the aggregated

time budget of the event chain segments (0.5 ms + 0.6 ms + 0.7 ms = 1.8 ms).

54 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

less than the time budget of the high-level event chain.

Platform

<span id="page-54-1"></span>**Figure 6.2: Example of a composed and decomposed event chain**

A sequence or hierarchy of event chains can form complex structures. However, if one of the aforementioned approaches is correctly followed then there is only a handful of patterns applicable. These patterns are introduced in the following with a simple

55 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-54-0"></span>**6.2 Patterns**

example.

Platform

The most frequently used pattern is the sequence of events. Such a sequence de-

<span id="page-55-1"></span>**Figure 6.3: Example of the "Sequence" pattern**

An example for this pattern is depicted in Figure [6.3.](#page-55-1) The event chains *EC1* through *EC3* define a causal relationship of events observed at a service port of the adaptive application software component called *Brake Pedal* and a service port of the adaptive

56 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

application software component called *Vehicle Speed Determination*.

scribes a succession of causally related events without an alternative path.

<span id="page-55-0"></span>**6.2.1 Sequence**

Platform

The "Fork" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [6.4,](#page-56-3) which shows a path that forks because the adaptive application software component *Brake Controller* calculates the brake force

<span id="page-56-3"></span>**Figure 6.4: Example of the "Fork" and "Join" pattern**

The "Join" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [6.4](#page-56-3) which shows a path that joins because the adaptive application software component *Vehicle Speed Determination* aggregates the

The "Alternative" pattern describes the constellation where more than one path between a stimulus and response event exists. This implies that at least one "Fork" is

57 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

common response event and different stimulus events.

wheel speed values from individual wheels (*EC13* through *EC16*).

common stimulus event and different response events.

value for each wheel (*EC5* through *EC8*).

<span id="page-56-0"></span>**6.2.2 Fork**

<span id="page-56-1"></span>**6.2.3 Join**

<span id="page-56-2"></span>**6.2.4 Alternative**

followed by at least one "Join".

Platform

The pattern is illustrated in Figure [6.5](#page-58-1) which shows that an event observed at a required service port of the adaptive application software component *Motion Arbiter* leads to an occurrence of an event either at the provided service port called *Deceleration* of the adaptive application software component *Brake Controller*, or at the provided service port called *Acceleration* of the adaptive application software component *Engine*. These alternative causal relationships are described by the event chains *EC2* and *EC4* in this figure. In either case, the deceleration or acceleration of the vehicle leads to the occurrence of an event at the provided service port called *Vehicle Speed* of the adaptive application software component *Vehicle Speed Determination* reporting the vehicle's speed. These alternative causal relationships are described by the event chains *EC3* and *EC5* which both reference the same response event. To fulfill the overall event

58 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

chain, only one of the alternative paths shall have been occurred.

Platform

<span id="page-58-1"></span>**Figure 6.5: Example of the "Alternative" pattern**

The "Cycle" pattern describes the constellation where a path from the response event

The pattern is illustrated in Figure [6.6](#page-59-1) which shows three event chains *EC8*, *EC12* and *EC17* forming a cycle. The stimulus event of event chain *EC8* is the response event of

59 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

of an event chain leads to the stimulus of this event chain.

<span id="page-58-0"></span>**6.2.5 Cycle**

Platform

event chain *EC17*; and the response event of event chain *EC12* is the stimulus event of event chain *EC17*. Event chain *EC8* and *EC12* reference the same event in different roles, namely response event from event chain *EC8* perspective and stimulus event

Note that an event chain referencing the same event for its stimulus and its response is forbidden according to the constraint [\[constr\\_4581\]](#page-51-1). As a consequence a cycle con-

<span id="page-59-1"></span>**Figure 6.6: Example of the "Cycle" pattern**

Timing constraints can be applied either on Timing Description Events or on Timing Description Event Chains. Applied to Timing Description Events a Timing Constraint classifies a single event or a group of events with a temporal restriction, for example a period, a latency or a time interval considered as synchronous. Also the direction has to be considered, which means in the semantics of the constraint it matters whether an event source (forward semantics) or an event sink (backward semantics) is considered. Applied to Timing Description Event Chains a condition or property for this event chain is set. As the event chain has a semantic of a directed acyclic graph, the direction is obvious, but it matters whether a single event chain or a group of event chains are

Mentioned in context of a requirement specification, Timing Constraints can be used as functional requirements and therefore can be tested. For usage in context of a performance specification, Timing Constraints can be used as system properties or

60 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

from the event chain *EC12* perspective.

sists of at least two event chains.

<span id="page-59-0"></span>**7 Timing Constraints**

constrained.

Platform

Model

tics)

[TimingDescriptionEventChain](#page-51-0) Restrictions for forks and

timing guarantees. The following table gives an overview over scope and usage of the

Event Triggering [TimingDescriptionEvent](#page-21-2) Specification of an activation

Latency Timing [TimingDescriptionEventChain](#page-51-0) End-to-End path latency (in

**Table 7.1: Constraints**

<span id="page-60-1"></span>**[TPS\_TIMEX\_00071]**{DRAFT} **[EventTriggeringConstraint](#page-61-2) specifies occurrence behavior respectively model** dThe element [EventTriggeringConstraint](#page-61-2) is used to specify the particular occurrences of a given timing description event.c*[\(RS\\_-](#page-8-1)*

EventTriggeringConstraint

Identifiable Traceable TimingConstraint

PeriodicEventTriggering SporadicEventTriggering ConcretePatternEventTriggering ArbitraryEventTriggering

**Figure 7.1: The different types of event triggerings**

61 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-60-2"></span>BurstPatternEventTriggering

*[TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00002,](#page-8-5) [RS\\_TIMEX\\_00006,](#page-8-6) [RS\\_TIMEX\\_00008\)](#page-9-4)*

AUTOSAR offers five basic types of event triggering as depicted in Figure [7.1.](#page-60-2)

[TimingDescriptionEvent](#page-21-2) Restriction

different types of Timing Constraints described in the following chapters:

*Constraint Imposed on Use Case*

Age [TimingDescriptionEvent](#page-21-2) Restriction

Offset Timing [TimingDescriptionEvent](#page-21-2) Restriction

Synchronization Tim-

Synchronization Tim-

<span id="page-60-0"></span>**7.1 EventTriggeringConstraint**

ing

ing

Platform

AUTOSAR AP R21-11

reaction or max age seman-

TimingDescription TimingDescriptionEvent

+event 1

joins of event chains

*Class EventTriggeringConstraint* (abstract)

<span id="page-61-0"></span>**7.1.1 PeriodicEventTriggering**

*Class* **PeriodicEventTriggering**

minimumInter ArrivalTime

*Note* Describes the occurrence behavior of the referenced timing event.

[Triggering,](#page-61-3) [SporadicEventTriggering](#page-66-2) *Attribute Type Mult. Kind Note*

> + cseCode: CseCodeType + cseCodeFactor: Integer

given by the period attribute.

*Attribute Type Mult. Kind Note*

*[Constraint](#page-13-2)*, *[Traceable](#page-106-1)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint

modeler as an assumption or as a requirement about the occurrence of the event.

*Subclasses* [ArbitraryEventTriggering,](#page-74-2) [BurstPatternEventTriggering,](#page-71-0) [ConcretePatternEventTriggering,](#page-68-0) [PeriodicEvent](#page-61-3)

**Table 7.2: EventTriggeringConstraint**

<span id="page-61-1"></span>**[TPS\_TIMEX\_00076]**{DRAFT} **[PeriodicEventTriggering](#page-61-3) specifies periodic occurrences of events** dThe element [PeriodicEventTriggering](#page-61-3) is used to specify the characteristics of a timing description event which occurs periodically.c*[\(RS\\_-](#page-8-1)*

PeriodicEventTriggering

MultidimensionalTime

<span id="page-61-3"></span>**Figure 7.2: PeriodicEventTriggering**

Additionally, it is possible to soften the strictness of the periodic occurrence behavior by specifying a jitter,

<span id="page-61-5"></span>MultidimensionalTime 1 aggr The minimum time distance between two consecutive

**Tags:**xml.sequenceOffset=20

occurrences of the associated event. **Tags:**xml.sequenceOffset=10

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The PeriodicEventTriggering describes the behavior of an event with a strict periodic occurrence pattern,

<span id="page-61-4"></span>jitter MultidimensionalTime 1 aggr The maximum jitter of the periodic event occurrence.

5

62 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

so that there can be a deviation from the period up to the size of the jitter. *Base ARObject*, *[EventTriggeringConstraint](#page-61-2)*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-13-2)*

+period 1 +jitter 1 +minimumInterArrivalTime 1

EventTriggeringConstraint

*[TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00002,](#page-8-5) [RS\\_TIMEX\\_00006,](#page-8-6) [RS\\_TIMEX\\_00008\)](#page-9-4)*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-13-2)*, *[Traceable](#page-106-1)*

event [TimingDescriptionEvent](#page-21-2) 1 ref The referenced timing event

<span id="page-61-2"></span>The occurrence behavior can only be determined when a mapping from the timing events to the implementation can be obtained. However, such an occurrence behavior can also be described by the

Platform

**Tags:**xml.sequenceOffset=30

4

**Table 7.3: PeriodicEventTriggering**

**Period** This parameter [period](#page-62-0) specifies the periodic distance between subsequent

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-61-5) speci-

<span id="page-62-1"></span>**[constr\_4589]**{DRAFT} **Maximum value of the parameter [minimumInterAr](#page-61-5)[rivalTime](#page-61-5)** dThe value of the parameter [minimumInterArrivalTime](#page-61-5) shall be less

Let t<sup>n</sup> be the point-in-time of the n-th occurrence of the event. A Periodic Event Triggering Constraint is satisfied if, and only if at least one reference point-in-time treference exists such that for every occurrence of the event at t<sup>n</sup> the following holds true: treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter and for all of those event occurrences the minimum distance shall be less than or equal to [mini-](#page-61-5)

∃treference | ∀n : treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter

of [jitter](#page-61-4) is greater than or equal the value of the parameter [period](#page-62-0).

Figure [7.3](#page-63-1) illustrates the parameters of the [PeriodicEventTriggering](#page-61-3). The upper part of this figure shows the case that the value of [jitter](#page-61-4) is less than the value of the parameter [period](#page-62-0); whereas the lower part of this figure shows the case that the value

63 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

fies the minimum distance between subsequent occurrences of the event. Note, that if the value of the parameter [minimumInterArrivalTime](#page-61-5) is less than the value of the parameter [period](#page-62-0) minus the value of the parameter [jitter](#page-61-4), then the parameter [minimumInterArrivalTime](#page-61-5) has no effect on the properties of

**Jitter** This parameter [jitter](#page-61-4) specifies the maximum deviation from the period.

<span id="page-62-0"></span>period MultidimensionalTime 1 aggr The period of the event occurrence.

The Periodic Event Triggering is characterized by the following parameters:

The listed parameters are required ones and are described in the following.

*Class* **PeriodicEventTriggering**

• Minimum Inter-Arrival Time

occurrences of the event.

[mumInterArrivalTime](#page-61-5).

the periodic event triggering constraints.

than or equal the value of the parameter [period](#page-62-0).c*()*

AND ∀n : tn+1 − t<sup>n</sup> ≤ minimumInterArrivalT ime

• Period

• Jitter

Platform

<span id="page-63-1"></span>**Figure 7.3: Parameters characterizing the Periodic Event Triggering**

A Periodic Event Triggering Constraint is specified with the following parameters: [pe](#page-62-0)[riod](#page-62-0) is six milliseconds (6ms) and [jitter](#page-61-4) is two milliseconds (2ms). In other words, one imposes a timing constraint on an event to occur every six milliseconds and specifies that a deviation of two milliseconds is tolerable. In addition, it is assumed that the [minimumInterArrivalTime](#page-61-5) is one millisecond (1ms) and therefore has no impact on the timing of the event's occurrences. This timing constraint is shown in Figure [7.4.](#page-63-2) The repeating gray-colored rectangles in this figure indicate the time intervals during which the event may occur; in other words it marks the subsequent time intervals the

<span id="page-63-2"></span>**Figure 7.4: Example of a Periodic Event Triggering Constraint**

64 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-63-0"></span>**7.1.1.1 Examples**

event is expected to occur.

Platform

The following figures show various event occurrences recorded during the observation of a system subject to analysis. The time interval for the observation is given by tend−observation−tstart−observation. In the given example the system is observed for a period

The subsequent event occurrences shown in Figure [7.5](#page-64-0) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-62-0) and

<span id="page-64-0"></span>**Figure 7.5: Event occurrences satisfying the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [7.6](#page-64-1) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-62-0) and [jitter](#page-61-4). In contrast to the example shown in Figure [7.5](#page-64-0) the reference point-in-time is

<span id="page-64-1"></span>**Figure 7.6: Event occurrences satisfying the given Period Event Triggering Constraint shown in the example at the beginning of this subsection, but with another reference**

65 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**shown in the example at the beginning of this subsection.**

of 33.6 milliseconds.

[jitter](#page-61-4).

another one.

**point-in-time** treference**.**

Platform

The subsequent event occurrences shown in Figure [7.7](#page-65-0) violate the given periodic event triggering constraint, because the fifth occurrence of the event does not happen in its corresponding time interval given by [period](#page-62-0) and [jitter](#page-61-4). In other words, there does not exist a reference point-in-time that ensures that all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-62-0) and [jitter](#page-61-4). And this results in a violation of the parameters [period](#page-62-0)

<span id="page-65-0"></span>**Figure 7.7: Event occurrences violating the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [7.8](#page-65-1) violate the given periodic event triggering constraint, because the fourth occurrence of the event does not happen in its corresponding time interval given by [period](#page-62-0) and [jitter](#page-61-4). In other words, the fourth occurrence of the event happens in the time interval the fifth occurrence of the event

<span id="page-65-1"></span>**Figure 7.8: Event occurrences satisfying the given Period Event Triggering Constraint**

66 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**shown in the example at the beginning of this subsection.**

happens and therefore violates the specified [jitter](#page-61-4).

**shown in the example at the beginning of this subsection.**

and [jitter](#page-61-4).

Platform

EventTriggeringConstraint

Jitter=max |nthPeriod - standardPeriod|

occurrences of the associated event. **Tags:**xml.sequenceOffset=20

occurrences of the associated event. **Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=40

<span id="page-66-3"></span>MultidimensionalTime 1 aggr The maximum time distance between two consecutive

<span id="page-66-4"></span>MultidimensionalTime 1 aggr The minimum time distance between two consecutive

<span id="page-66-1"></span>**[TPS\_TIMEX\_00077]**{DRAFT} **[SporadicEventTriggering](#page-66-2) specifies sporadic occurrences of events** dThe element [SporadicEventTriggering](#page-66-2) is used to specify the characteristics of a timing description event which occurs sporadically.c*[\(RS\\_-](#page-8-1)*

SporadicEventTriggering

MultidimensionalTime

<span id="page-66-2"></span>**Figure 7.9: SporadicEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The SporadicEventTriggering describes the behavior of an event which occurs occasionally or singly. *Base ARObject*, *[EventTriggeringConstraint](#page-61-2)*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-13-2)*

<span id="page-66-6"></span>jitter MultidimensionalTime 0..1 aggr The maximum jitter of the sporadic event occurrence.

**Table 7.4: SporadicEventTriggering**

This is a generalization of the periodic event triggering described in subsection [7.1.1.](#page-61-0) The difference is that the event can, but not necessarily shall occur. For this reason, there is one additional parameter required for the specification of the [Spo](#page-66-2)[radicEventTriggering](#page-66-2), namely the [maximumInterArrivalTime](#page-66-3), which spec-

67 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-66-5"></span>period MultidimensionalTime 0..1 aggr The period of the event occurrence.

ifies the largest possible time distance between two event occurrences.

The Sporadic Event Triggering is characterized by the following parameters:

+jitter 0..1 +minimumInterArrivalTime 1 +maximumInterArrivalTime 1 +period 0..1

*[TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00002,](#page-8-5) [RS\\_TIMEX\\_00006,](#page-8-6) [RS\\_TIMEX\\_00008\)](#page-9-4)*

<span id="page-66-0"></span>**7.1.2 SporadicEventTriggering**

+ cseCode: CseCodeType + cseCodeFactor: Integer

*Class* **SporadicEventTriggering**

• Minimum Inter-Arrival Time

maximumInter ArrivalTime

minimumInter ArrivalTime

*[Constraint](#page-13-2)*, *[Traceable](#page-106-1)*

*Attribute Type Mult. Kind Note*

Platform

The first two parameters are required ones and the last two parameters are optional. These parameters are described in the following and Figure [7.10](#page-67-2) illustrates the param-

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-66-4) specifies the minimum distance between subsequent occurrences of the event.

**Maximum Inter-Arrival Time** This parameter [maximumInterArrivalTime](#page-66-3) specifies the maximum distance between subsequent occurrences of the event.

**Period** This optional parameter [period](#page-66-5) specifies the periodic distance between sub-

**Jitter** This optional parameter [jitter](#page-66-6) specifies the maximum deviation from the pe-

<span id="page-67-2"></span>**Figure 7.10: Parameters characterizing the Sporadic Event Triggering**

<span id="page-67-1"></span>**[TPS\_TIMEX\_00078]**{DRAFT} **[ConcretePatternEventTriggering](#page-68-0) specifies concrete pattern of occurrences of events** dThe element [ConcretePattern-](#page-68-0)[EventTriggering](#page-68-0) is used to specify the characteristics of a timing description event which occurs as a concrete pattern.c*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00002,](#page-8-5) [RS\\_-](#page-8-6)*

68 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

• Maximum Inter-Arrival Time

eters of the [SporadicEventTriggering](#page-66-2).

sequent occurrences of the event.

<span id="page-67-0"></span>**7.1.3 ConcretePatternEventTriggering**

This describes events which occur following a known pattern.

*[TIMEX\\_00006,](#page-8-6) [RS\\_TIMEX\\_00008\)](#page-9-4)*

• Period

• Jitter

riod.

Platform

ConcretePatternEventTriggering

<span id="page-68-0"></span>MultidimensionalTime

**Figure 7.11: ConcretePatternEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The ConcretePatternEventTriggering describes the behavior of an event, which occurs following a

*Base ARObject*, *[EventTriggeringConstraint](#page-61-2)*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-13-2)*

<span id="page-68-2"></span>offset MultidimensionalTime 1..\* aggr The offset for each occurrence of the event in the

<span id="page-68-4"></span>patternJitter MultidimensionalTime 0..1 aggr The optional parameter "Pattern Jitter" specifies the

<span id="page-68-3"></span>patternPeriod MultidimensionalTime 0..1 aggr The optional parameter "Pattern Period" specifies the

**Table 7.5: ConcretePatternEventTriggering**

The Concrete Pattern Event Triggering is characterized by the following parameters:

The first two parameters are required ones, whereas the two last parameters are optional. The parameters are described in the following and are illustrated in Figure [7.12](#page-69-0)

69 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-68-1"></span>patternLength MultidimensionalTime 1 aggr The length of the observed time interval.

specified time interval.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=10 xml.typeElement=false

**Tags:**xml.sequenceOffset=20

deviation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter "Pattern

time distance between the beginnings of subsequent

repetitions of the given concrete pattern.

**Tags:**

Period".

+offset 1..\* +patternLength 1 +patternPeriod 0..1 +patternJitter 0..1

+ cseCode: CseCodeType + cseCodeFactor: Integer

*Class* **ConcretePatternEventTriggering**

precisely known pattern.

*Attribute Type Mult. Kind Note*

*[Constraint](#page-13-2)*, *[Traceable](#page-106-1)*

• Pattern Length

• Pattern Period

• Pattern Jitter

• Offset

and Figure [7.13.](#page-70-2)

EventTriggeringConstraint

Platform

**Pattern Length** This parameter [patternLength](#page-68-1) specifies the time interval the pat-

**Offset** This parameter [offset](#page-68-2) specifies a list of point-in-times in the time interval

**Pattern Period** This optional parameter [patternPeriod](#page-68-3) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-68-4) specifies the maximum devi-

The constraints listed below apply to the [ConcretePatternEventTriggering](#page-68-0) and

<span id="page-69-1"></span>**[constr\_4585]**{DRAFT} **Specifying [patternLength](#page-68-1)** dThe [patternLength](#page-68-1) shall be specified such that the following holds: 0 ≤ max([offset](#page-68-2)) ≤ [patternLength](#page-68-1).c*()*

<span id="page-69-2"></span>**[constr\_4590]**{DRAFT} **Specifying [patternLength](#page-68-1), [patternJitter](#page-68-4) and [pat](#page-68-3)[ternPeriod](#page-68-3)** dThe pattern length, pattern jitter and pattern period shall be specified such that the following holds: [patternLength](#page-68-1) + [patternJitter](#page-68-4) <

<span id="page-69-0"></span>**Figure 7.12: Parameters characterizing the Concrete Pattern Event Triggering**

70 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

shall be considered when using this event triggering constraint.

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-68-3)

given by the parameter [patternLength](#page-68-1) at which the event occurs.

tern occurs in.

[riod](#page-68-3).

[patternPeriod](#page-68-3).c*()*

Platform

<span id="page-70-2"></span>**Figure 7.13: Parameters characterizing the Concrete Pattern Event Triggering when pe-**

<span id="page-70-1"></span>**[TPS\_TIMEX\_00079]**{DRAFT} **[BurstPatternEventTriggering](#page-71-0) specifies burst of occurrences of events** dThe element [BurstPatternEventTriggering](#page-71-0) is used to specify the characteristics of a timing description event which occurs as a burst.c *[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00002,](#page-8-5) [RS\\_TIMEX\\_00006,](#page-8-6) [RS\\_TIMEX\\_00008\)](#page-9-4)*

The purpose of the [BurstPatternEventTriggering](#page-71-0) is to describe a burst of occurrences of one and the same event. The Burst Pattern Event Triggering is characterized

The first three parameters are required ones, whereas the last three parameters are

71 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**riodically being repeated**

by the following parameters:

• Minimum Inter Arrival Time

• Maximum Number of Occurrences

• Minimum Number of Occurrences

• Pattern Length

• Pattern Period

• Pattern Jitter

optional.

<span id="page-70-0"></span>**7.1.4 BurstPatternEventTriggering**

Platform

BurstPatternEventTriggering

MultidimensionalTime

<span id="page-71-0"></span>**Figure 7.14: BurstPatternEventTriggering**

<span id="page-71-3"></span>PositiveInteger 1 attr The maximum number of event occurrences within the

<span id="page-71-4"></span>PositiveInteger 0..1 attr The minimum number of event occurrences within the

Period".

<span id="page-71-2"></span>MultidimensionalTime 1 aggr The parameter "Minimum Inter-Arrival Time" specifies the

given time interval.

given time interval.

given time interval.

**Tags:**xml.sequenceOffset=10

minimum distance between subsequent occurrences of

deviation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter "Pattern

the time interval within which the event repeatedly occurs. The event occurs at arbitrary points in time within the

time distance between the beginnings of subsequent

repetitions of the given burst pattern.

the event within the given time interval.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* A BurstPatternEventTriggering describes the maximum number of occurrences of the same event in a given time interval. This is typically used to model a worst case activation scenario. *Base ARObject*, *[EventTriggeringConstraint](#page-61-2)*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-13-2)*

<span id="page-71-6"></span>patternJitter MultidimensionalTime 0..1 aggr The optional parameter "Pattern Jitter" specifies the

<span id="page-71-1"></span>patternLength MultidimensionalTime 1 aggr The parameter "Pattern Length" specifies the duration of

<span id="page-71-5"></span>patternPeriod MultidimensionalTime 0..1 aggr The optional parameter "Pattern Period" specifies the

**Table 7.6: BurstPatternEventTriggering**

The parameters are described in the following and are illustrated in Figure [7.15](#page-73-0) and

**Pattern Length** This parameter [patternLength](#page-71-1) specifies the duration of the time

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-71-2) speci-

72 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

interval within which the event repeatedly occurs. The event occurs at arbitrary

fies the minimum distance between subsequent occurrences of the event within

+patternLength 1 +minimumInterArrivalTime 1 +patternPeriod 0..1 +patternJitter 0..1

+ maxNumberOfOccurrences: PositiveInteger + minNumberOfOccurrences: PositiveInteger [0..1]

+ cseCode: CseCodeType + cseCodeFactor: Integer

*[Constraint](#page-13-2)*, *[Traceable](#page-106-1)*

*Attribute Type Mult. Kind Note*

points in time within the given time interval.

the given time interval.

*Class* **BurstPatternEventTriggering**

maxNumberOf Occurrences

minimumInter ArrivalTime

minNumberOf Occurrences

Figure [7.16.](#page-73-1)

EventTriggeringConstraint

Platform

**Maximum Number of Occurrences** This parameter [maxNumberOfOccurrences](#page-71-3)

**Minimum Number of Occurrences** This optional parameter [minNumberOfOccur-](#page-71-4)

**Pattern Period** This optional parameter [patternPeriod](#page-71-5) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-71-6) specifies the maximum devi-

The constraints listed below apply to the [BurstPatternEventTriggering](#page-71-0) and shall

<span id="page-72-0"></span>**[constr\_4574]**{DRAFT} **Specifying minimum and maximum number of occurrences** dThe minimum and maximum number of occurrences shall be specified such that the following holds: 0 ≤ [minNumberOfOccurrences](#page-71-4) ≤

<span id="page-72-1"></span>**[constr\_4575]**{DRAFT} **Specifying minimum inter-arrival time and pattern length** dThe minimum inter-arrival time and pattern length shall be specified such that the

<span id="page-72-2"></span>**[constr\_4576]**{DRAFT} **Specifying pattern length, pattern jitter and patter period** dThe pattern length, pattern jitter and pattern period shall be specified such that the

73 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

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

<span id="page-73-0"></span>**Figure 7.15: Parameters characterizing the Burst Pattern Event Triggering**

<span id="page-73-1"></span>**Figure 7.16: Parameters characterizing the Burst Pattern Event Triggering when periodi-**

74 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**cally being repeated**

Platform

<span id="page-74-1"></span>**[TPS\_TIMEX\_00080]**{DRAFT} **[ArbitraryEventTriggering](#page-74-2) specifies arbitrary occurrences of an event** dThe element [ArbitraryEventTriggering](#page-74-2) is used to specify the characteristics of a timing description event which occurs arbitrarily.c*[\(RS\\_-](#page-8-1)*

MultidimensionalTime

The primary purpose of this event triggering is to abstract event occurrences captured by data acquisition

MultidimensionalTime 1..\* aggr The nth array element describes the maximum distance

**Tags:**

5

75 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

occurrences.

**Tags:**xml.sequenceOffset=30

for the minimumDistance.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=20 xml.typeElement=false

that can be observed for a sample of n+1 event

This is an array with an identical number of elements as

+confidenceInterval

0..\*

+minimumDistance 1..\* +maximumDistance 1..\* +lowerBound 1 +upperBound 1

<span id="page-74-2"></span>**Figure 7.17: ArbitraryEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* The ArbitraryEventTriggering describes that an event occurs occasionally, singly, irregularly or randomly.

tools (background debugger, trace analyzer, etc.) during system runtime. *Base ARObject*, *[EventTriggeringConstraint](#page-61-2)*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[Timing](#page-13-2)*

[ConfidenceInterval](#page-75-0) \* aggr List of confidence intervals.

*[TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00002,](#page-8-5) [RS\\_TIMEX\\_00006,](#page-8-6) [RS\\_TIMEX\\_00008\)](#page-9-4)*

EventTriggeringConstraint

This describes the occasional occurrence of a timing event.

ArbitraryEventTriggering

+ cseCode: CseCodeType + cseCodeFactor: Integer

*Class* **ArbitraryEventTriggering**

confidence Interval

<span id="page-74-3"></span>maximum Distance

*[Constraint](#page-13-2)*, *[Traceable](#page-106-1)*

*Attribute Type Mult. Kind Note*

<span id="page-74-0"></span>**7.1.5 ArbitraryEventTriggering**

Platform

AUTOSAR AP R21-11

ConfidenceInterval

+ propability: Float

that can be observed for a sample of n+1 event

This is an array with an identical number of elements as

4

<span id="page-75-0"></span>**Table 7.7: ArbitraryEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::EventTriggeringConstraint *Note* Additionally to the list of measured distances of event occurrences, a confidence interval can be specified for the expected distance of two consecutive event occurrences with a given probability.

lowerBound MultidimensionalTime 1 aggr The lower bound of the expected distance of two

upperBound MultidimensionalTime 1 aggr The upper bound of the expected distance of two

The Arbitrary Event Triggering is characterized by the following parameters:

illustrates the parameters of the [ArbitraryEventTriggering](#page-74-2).

propability [Float](#page-99-2) 1 attr The probability for the measured lower and upper bound

**Table 7.8: ConfidenceInterval**

In contrast to the [ConcretePatternEventTriggering](#page-68-0), this event triggering is not as strict to the occurrence of an event, but generally describes event occurrences.

These parameters are required ones and are described in the following. Figure [7.18](#page-76-2)

**Minimum Distance** The parameter [minimumDistance](#page-75-1) specifies the minimum dis-

**Maximum Distance** The parameter [maximumDistance](#page-74-3) specifies the maximum dis-

76 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

tance between n subsequent event occurrences, and n = 2, 3, 4, ...

tance between n subsequent event occurrences, and n = 2, 3, 4, ...

MultidimensionalTime 1..\* aggr The nth array element describes the minimum distance

**Tags:**

occurrences.

for the maximumDistance.

xml.name=TIME-VALUE xml.roleElement=true xml.sequenceOffset=10 xml.typeElement=false

consecutive event occurrences.

consecutive event occurrences.

of the confidence interval.

*Class* **ArbitraryEventTriggering**

*Class* **ConfidenceInterval**

*Attribute Type Mult. Kind Note*

*Base ARObject*

• Minimum Distance

• Maximum Distance

<span id="page-75-1"></span>minimum Distance

Platform

<span id="page-76-2"></span>**Figure 7.18: Parameters characterizing the Arbitrary Event Triggering**

<span id="page-76-1"></span>**[TPS\_TIMEX\_00072]**{DRAFT} **[LatencyTimingConstraint](#page-77-0) specifies latency**

amount of time that elapses between the occurrence of any two timing description

For example, this can be the time it takes for a packet of data on a bus network to get from one designated point to another, or the time it takes for an executable to be

In the timing specification a [LatencyTimingConstraint](#page-77-0) is associated with one [TimingDescriptionEventChain](#page-51-0), and specifies the minimum and/or maximum time duration between the occurrence of the stimulus and the occurrence of the corre-

Considering under- and oversampling, two end-to-end latency semantics are of interest for automotive systems and can thus be expressed with the AUTOSAR timing extensions. These are the *age* of a certain response and the *reaction* to a certain stimulus.

The *data age timing constraint* is mainly important in control engineering, but may appear in all domains. Here the focus is from the response perspective rather than from the stimulus perspective. In other words, the assumption is that last is best, i.e., it is accepted/tolerated that a value is overwritten along the path from stimulus to response. When for example an actuator value is periodically updated, it is of importance that the corresponding input values are not too old. In this case the constrained time of

77 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-76-0"></span>**7.2 LatencyTimingConstraint**

executed on a processor.

<span id="page-76-3"></span><sup>1</sup>A synonym for delay

sponding response of that chain.

**constraints** dThe element [LatencyTimingConstraint](#page-77-0)[1](#page-76-3)

events.c*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00002,](#page-8-5) [RS\\_TIMEX\\_00012\)](#page-9-5)*

importance is the delay from the latest stimulus to a given response.

Platform

AUTOSAR AP R21-11

is used to specify the

The *reaction time constraint* is utilized when the first reaction to a stimulus is of importance. This is usually the case in body electronics, but may also be the case in other domains. One example is the time it takes from a button is pressed to the light is switched on. Another example, from the chassis domain, is the time from the brake pedal is pressed until the brakes are activated. In both cases the constrained time of importance is the delay from a given stimulus to the first corresponding response.

+nominal 1 +stimulus 1

<span id="page-77-0"></span>**Figure 7.19: Latency constraint**

Two latency constraint types are of interest for automotive systems. These are the age of a certain

In contrast to OffsetTimingConstraint, a causal dependency between the stimulus and response event of

1 attr The specific type of this latency constraint.

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=10

stimulus and the occurrence of the corresponding response of the associated event chain.

stimulus and the occurrence of the corresponding response of the associated event chain.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint *Note* This constraint type restricts the time duration between the occurrence of the stimulus and the

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-13-2)*, *[Traceable](#page-106-1)*

<span id="page-77-2"></span>maximum MultidimensionalTime 1 aggr The maximum latency between the occurrence of the

<span id="page-77-1"></span>minimum MultidimensionalTime 1 aggr The minimum latency between the occurrence of the

5

78 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

occurrence of the corresponding response of that chain.

response and the reaction to a certain stimulus.

the associated event chain is required.

*Attribute Type Mult. Kind Note*

[LatencyConstraintType](#page-78-1)

Identifiable Traceable TimingConstraint

LatencyTimingConstraint + latencyConstraintType: LatencyConstraintTypeEnum

MultidimensionalTime

«enumeration» LatencyConstraintTypeEnum

> + cseCode: CseCodeType + cseCodeFactor: Integer

+minimum 1 +maximum 1

*Class* **LatencyTimingConstraint**

[Enum](#page-78-1)

 reaction age

latency ConstraintType Platform

AUTOSAR AP R21-11

TimingDescription

TimingDescription

TimingDescriptionEventChain

+segment 1..\*

+scope 1

TimingDescriptionEvent

+response 1

stimulus and the occurrence of the corresponding response of the associated event chain.

**Tags:**xml.sequenceOffset=30

<span id="page-78-1"></span>1 ref The event chain that defines the scope of the constraint.

4

**Table 7.9: LatencyTimingConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::LatencyTimingConstraint

reaction In this case, the latency constraint is seen from the perspective of the stimulus event of the associated

**Table 7.10: LatencyConstraintTypeEnum**

The attributes [minimum](#page-77-1), [maximum](#page-77-2), and [nominal](#page-78-2) of a [LatencyTimingConstraint](#page-77-0) can be used to define a lower and upper bound, as well as a nominal value for the

• In systems without over- and undersampling, *age* and *reaction* are the same. But timing constraints are implementation-independent. Thus, at specification time when the implementation is not necessarily known, the correct latency constraint

• The minimum reaction and the minimum age latency of an event chain are always

Sometimes it is necessary to specify the age of data, when it arrives at a component on its required port with [SenderReceiverInterface](#page-103-3). If the sender of the data is known, a [TimingDescriptionEventChain](#page-51-0) can be defined from the sender to the receiver port and a [LatencyTimingConstraint](#page-77-0) with *age* semantic represents the specification of the data age. However, the actual sender of the data may be unknown. In this case the definition of a [TimingDescriptionEventChain](#page-51-0) is not possible.

79 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

The application of latency constraints leads to some interesting observations:

associated event chain. Given a certain response event, the age interval of the latest stimulus is

event chain. Given a certain stimulus event, the reaction interval of the first response is constrained.

age In this case, the latency constraint is seen from the perspective of the response event of the

*Note* This is used to describe the type of the latency timing constraint.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

<span id="page-78-2"></span>nominal MultidimensionalTime 1 aggr The nominal latency between the occurrence of the

*Class* **LatencyTimingConstraint**

scope [TimingDescriptionEvent](#page-51-0) [Chain](#page-51-0)

*Literal Description*

*Enumeration* **LatencyConstraintTypeEnum**

constrained.

latency of the event chain in the scope.

semantics has to be specified.

equal.

<span id="page-78-0"></span>**7.3 AgeConstraint**

Platform

<span id="page-79-0"></span>**[TPS\_TIMEX\_00073]**{DRAFT} **[AgeConstraint](#page-80-2) to specify age constraints** dThe element [AgeConstraint](#page-80-2) is used to specify a minimum and maximum age that is

Instead of an event chain, the scope of an age constraint is a [TDEventVariableDat](#page-24-1)[aPrototype](#page-24-1). Every time the scoped event occurs, the [VariableDataPrototype](#page-106-2)

At a later stage during the development, when the refined software architecture exposes the relation between the actual sender of the data and the receiver, an event chain between the sending and receiving point in time shall be defined and associated with a [LatencyTimingConstraint](#page-77-0) (see [7.2\)](#page-76-0) in order to refine the previous defined

Typically, the age constraint restricts the time interval between the physical creation of the original sensor data by the corresponding sensor hardware and the availability of

**Figure 7.20: Age constraint**

An [AgeConstraint](#page-80-2) can define a minimum and maximum age for the [VariableDat-](#page-106-2)

<span id="page-79-1"></span>**[constr\_4573]**{DRAFT} **Restricted usage of [AgeConstraint](#page-80-2)** dAn [AgeCon](#page-80-2)[straint](#page-80-2) shall only be defined for events of type [TimingDescriptionEvent](#page-21-2) as-

80 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[aPrototype](#page-106-2) referenced by the [TDEventVariableDataPrototype](#page-24-1) scope.

the data in the communication buffer of the receiving SWC.

Identifiable Traceable

TimingConstraint

AgeConstraint

MultidimensionalTime

+maximum 0..1

+ cseCode: CseCodeType + cseCodeFactor: Integer

sociated with the receipt and reading of data.c*()*

+minimum 0..1

tolerated when a variable data prototypes is received.c*[\(RS\\_TIMEX\\_00001\)](#page-8-1)*

shall have the specified data age.

age constraint.

Platform

AUTOSAR AP R21-11

TimingDescription

TimingDescriptionEvent

+scope 0..1

Event that indicates any receipt of data.

*Class* **AgeConstraint**

<span id="page-80-2"></span>scope.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::AgeConstraint

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-13-2)*, *[Traceable](#page-106-1)*

A minimum and a maximum age can be specified.

maximum MultidimensionalTime 0..1 aggr The maximum age. minimum MultidimensionalTime 0..1 aggr The minimum age.

*Attribute Type Mult. Kind Note*

<span id="page-80-0"></span>**7.4 SynchronizationTimingConstraint**

synchronization constraints are used.

event chains [\(7.4.1\)](#page-82-0).

*[00007,](#page-8-7) [RS\\_TIMEX\\_00008,](#page-9-4) [RS\\_TIMEX\\_00017\)](#page-9-6)*

with regard to synchronization.

two scenarios are supported:

*Class* **SynchronizationTimingConstraint**

<span id="page-80-3"></span>Constraint

*Note* The AgeConstraint is used to impose a constraint on an Timing Description Event referenced by the

scope [TimingDescriptionEvent](#page-21-2) 0..1 ref The scope of an AgeConstraint is any TimingDescription

**Table 7.11: AgeConstraint**

The objective of synchronization in a distributed environment is to establish and maintain a consistent time base for the interaction between different subsystems, in order to obtain correct runtime order and avoid unexpected race conditions. While mechanisms to establish synchronization need to be provided at the implementation level, the necessity for synchronization needs to be expressed at design level. For this purpose,

<span id="page-80-1"></span>**[TPS\_TIMEX\_00074]**{DRAFT} **[SynchronizationTimingConstraint](#page-80-3) specifies synchronicity constraints** dThe element [SynchronizationTimingConstraint](#page-80-3) is used to specify a synchronization constraint among the occurrences of two or more timing description events.c*[\(RS\\_TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00002,](#page-8-5) [RS\\_TIMEX\\_-](#page-8-7)*

A [SynchronizationTimingConstraint](#page-80-3) is imposed either on events [\(7.4.2\)](#page-84-0) or on

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

*Note* This constraint is used to restrict the timing behavior of different, but correlated events or event chains,

stimuli, where the stimuli shall occur synchronously with respect to a predefined tolerance.

5

81 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Thereby, in case of imposing a synchronization timing constraint on events or event chains the following

1) [synchronizationConstraintType=responseSynchronization] Events: An arbitrary number of correlated events which play the role of responses shall occur synchronously with respect to a predefined tolerance. Event Chains: An arbitrary number of correlated event chains with a common stimulus, but different responses, where the responses shall occur synchronously with respect to a predefined tolerance. 2) [synchronizationConstraintType=stimulusSynchronization] Events: An arbitrary number of correlated events which play the role of stimuli shall occur synchronously with respect to a predefined tolerance. Event Chains: An arbitrary number of correlated event chains with a common response, but different

5

Platform

4

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-13-2)*, *[Traceable](#page-106-1)*

scopeEvent [TimingDescriptionEvent](#page-21-2) \* ref The events that are in the scope of the constraint.

**Table 7.12: SynchronizationTimingConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

Specifies that an event may occur more than once in a given time interval.

<span id="page-81-1"></span>**Table 7.13: EventOccurrenceKindEnum**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::SynchronizationTiming

5

82 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

<span id="page-81-5"></span>In case that the Synchronization Timing Constraint is specified for event chains, the response events of the associated event chains shall occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events shall occur synchronously with respect to the specified tolerance. All associated events represent the response events of a common stimulus event, even such a stimulus event is not known yet or not

*Note* This is used to describe the type of the synchronization timing constraint.

available in the scope of the model. **Tags:**atp.EnumerationLiteralIndex=0

associated event chains shall have the same stimulus event.

*Note* This is used to describe the type of the occurrence of an event within a given time interval.

<span id="page-81-2"></span>tolerance MultidimensionalTime 1 aggr The maximum time interval, within which the

4 In case of imposing a synchronization timing constraint on events the following two scenarios are

1) [eventOccurrenceKind=singleOccurrence] Any of the events shall occur only once in the given time

2) [eventOccurrenceKind=multipleOccurrences] Any of the events may occur more than once in the given time interval. In other words multiple occurrences of an event within the given time interval are permitted.

0..1 attr The specific occurrence kind of an event occurring within

\* ref The event chains that are in the scope of the constraint.

1 attr The specific type of this synchronization constraint.

<span id="page-81-0"></span>synchronized events shall occur.

the given time interval.

*Class* **SynchronizationTimingConstraint**

*Attribute Type Mult. Kind Note*

[EventOccurrenceKind](#page-81-0)

<span id="page-81-4"></span>[SynchronizationType](#page-81-1)

supported:

interval.

<span id="page-81-3"></span>[Enum](#page-81-0)

[Enum](#page-81-1)

*Enumeration* **EventOccurrenceKindEnum**

*Enumeration* **SynchronizationTypeEnum**

Constraint

*Literal Description*

*Literal Description*

Constraint

**Tags:**atp.EnumerationLiteralIndex=0 singleOccurrence Specifies that an event shall occur only once in a given time interval. **Tags:**atp.EnumerationLiteralIndex=1

scope [TimingDescriptionEvent](#page-51-0) [Chain](#page-51-0)

event

OccurrenceKind

synchronization ConstraintType

multiple Occurrences

response Synchronization Platform

4

**Table 7.14: SynchronizationTypeEnum**

<span id="page-82-2"></span>**[constr\_4588]**{DRAFT} **[SynchronizationTimingConstraint](#page-80-3) shall either reference events or event chains** dThe [SynchronizationTimingConstraint](#page-80-3) shall either reference timing description events or timing description event chains, but not

**Figure 7.21: Synchronization Timing Constraint on Event Chains**

The purpose of the [SynchronizationTimingConstraint](#page-80-3) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. In the former case (stimulus synchronization) the referenced event chains shall have the same response event (join), or in the latter case (response

83 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

associated event chains shall have the same response event.

available in the scope of the model. **Tags:**atp.EnumerationLiteralIndex=1

<span id="page-82-0"></span>**7.4.1 SynchronizationTimingConstraint on Event Chains**

SynchronizationTimingConstraint

MultidimensionalTime + cseCode: CseCodeType + cseCodeFactor: Integer

synchronization) they shall have the same stimulus event (fork).

+ eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum

+tolerance 1

Identifiable Traceable TimingConstraint

<span id="page-82-1"></span>In case that the Synchronization Timing Constraint is specified for event chains, the stimulus events of the associated event chains shall occur synchronously with respect to the specified tolerance. All

In case that the Synchronization Timing Constraint is specified for events, the associated events shall occur synchronously with respect to the specified tolerance. All associated events represent the stimulus events of a common response event, even such a response event is not known yet or not

*Enumeration* **SynchronizationTypeEnum**

both at the same time.c*()*

«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

«enumeration» EventOccurrenceKindEnum

 singleOccurrence multipleOccurrences

stimulus Synchronization Platform

AUTOSAR AP R21-11

TimingDescription

TimingDescriptionEventChain

+scope

0..\*

The [SynchronizationTimingConstraint](#page-80-3) is characterized by the following pa-

The parameters are described in the following and are illustrated in Figure [7.22](#page-83-0) and

**Tolerance** The parameter [tolerance](#page-81-2) specifies the time interval within which the ref-

**Event Occurrence Kind** The optional parameter [eventOccurrenceKind](#page-81-3) specifies

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-81-4)

<span id="page-83-1"></span>**[constr\_4580]**{DRAFT} **[SynchronizationTimingConstraint](#page-80-3) shall reference at least two event chains** dIn the case, that the [SynchronizationTimingCon](#page-80-3)[straint](#page-80-3) is imposed on event chains then at least two (2) timing description event

<span id="page-83-2"></span>**[constr\_4587]**{DRAFT} **Specifying attribute [synchronizationConstraintType](#page-81-4)** dThe attribute [synchronizationConstraintType](#page-81-4) shall be specified if the [Syn-](#page-80-3)

<span id="page-83-0"></span>**Figure 7.22: Parameters characterizing the Synchronization Timing Constraint imposed**

84 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[chronizationTimingConstraint](#page-80-3) is imposed on event chains.c*()*

occur multiple times (multiple occurrences) in the given time interval.

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

whether the referenced events shall occur only once (single occurrence) or may

[straintType](#page-81-4) specifies whether the [SynchronizationTimingConstraint](#page-80-3) is imposed on the stimulus or response events of the referenced event chains.

rameters:

Figure [7.23.](#page-84-1)

• Tolerance

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

chains shall be referenced.c*()*

**on the stimulus events of event chains.**

Platform

<span id="page-84-1"></span>**Figure 7.23: Parameters characterizing the Synchronization Timing Constraint imposed**

An example for synchronizing on *stimuli* of event chains would be an adaptive cruise control that expects data from different sensors, which shall be sampled (quasi) simul-

An example for synchronizing on *responses* of event chains would be the blinking of different indicator lights, which shall occur (quasi) simultaneously with respect to a

As mentioned above, the purpose of the [SynchronizationTimingConstraint](#page-80-3) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. However, in some cases the complete event chains are not entirely known, or not available in the scope of the model, at the point in time the timing constraint shall be specified. For this purpose, the AUTOSAR Timing Extensions allow the specification of synchronization constraints on events. In this case, the events referenced by the constraint are related implicitly, because they have a common stimulus (in case of constraint type [responseSynchronization](#page-81-5) or a common response (in case of constraint type [stimulusSynchronization](#page-82-1) not known

At a later stage during the development, when the refined software architecture exposes the complete event chains (e.g. because the common stimulus gets known), the respective event chains shall be specified and associated with a [Synchroniza](#page-80-3)[tionTimingConstraint](#page-80-3) on event chains (see [7.4.1\)](#page-82-0) in order to refine the previously

85 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**on the response events of event chains.**

predefined tolerance.

taneously with respect to a predefined tolerance.

<span id="page-84-0"></span>**7.4.2 SynchronizationTimingConstraint on Events**

yet, or not available in the scope of the model.

defined [SynchronizationTimingConstraint](#page-80-3) on events.

Platform

+scopeEvent

0..\*

Identifiable Traceable TimingConstraint

SynchronizationTimingConstraint

MultidimensionalTime + cseCode: CseCodeType + cseCodeFactor: Integer

**Figure 7.24: Synchronization Timing Constraint on Events**

The purpose of the [SynchronizationTimingConstraint](#page-80-3) is to impose a synchronization constraint among the occurrences of two or more events. The [Synchroniza-](#page-80-3)

[tionTimingConstraint](#page-80-3) is characterized by the following parameters:

The parameters are described in the following and are illustrated in Figure [7.25.](#page-86-2)

**Tolerance** The parameter [tolerance](#page-81-2) specifies the time interval within which the ref-

**Event Occurrence Kind** The parameter [eventOccurrenceKind](#page-81-3) specifies whether

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-81-4)

<span id="page-85-0"></span>**[constr\_4579]**{DRAFT} **[SynchronizationTimingConstraint](#page-80-3) shall reference at least two events** dIn the case, that the [SynchronizationTimingConstraint](#page-80-3) is imposed on events then at least two (2) timing description events shall be referenced.c

86 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[nizationTimingConstraint](#page-80-3) have a common stimulus or response.

multiple times (multiple occurrences) in the given time interval.

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

the referenced events shall occur only once (single occurrence) or may occur

[straintType](#page-81-4) specifies whether the associated events of the [Synchro-](#page-80-3)

+ eventOccurrenceKind: EventOccurrenceKindEnum [0..1] + synchronizationConstraintType: SynchronizationTypeEnum

+tolerance 1

«enumeration» EventOccurrenceKindEnum

«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

 singleOccurrence multipleOccurrences

• Tolerance

*()*

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

Platform

AUTOSAR AP R21-11

TimingDescription

TimingDescriptionEvent

<span id="page-86-3"></span>**[constr\_4586]**{DRAFT} **Specifying attribute [synchronizationConstraintType](#page-81-4)** dThe attribute [synchronizationConstraintType](#page-81-4) shall be specified if the [Syn-](#page-80-3)

<span id="page-86-2"></span>**Figure 7.25: Parameter characterizing the Synchronization Constraint**

<span id="page-86-1"></span>**[TPS\_TIMEX\_00081]**{DRAFT} **[OffsetTimingConstraint](#page-87-0) specifies offset between occurrences of events** dThe element [OffsetTimingConstraint](#page-87-0) is used to specify an offset between the occurrences of two timing description events.c*[\(RS\\_-](#page-8-1)*

An [OffsetTimingConstraint](#page-87-0) bounds the time offset between the occurrence of two timing events, without requiring a direct functional dependency between the source

87 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[chronizationTimingConstraint](#page-80-3) is imposed on events.c*()*

<span id="page-86-0"></span>**7.5 OffsetTimingConstraint**

and the target.

*[TIMEX\\_00001,](#page-8-1) [RS\\_TIMEX\\_00002,](#page-8-5) [RS\\_TIMEX\\_00008\)](#page-9-4)*

Platform

OffsetTimingConstraint

Identifiable Traceable TimingConstraint

MultidimensionalTime

+minimum 1 +maximum 1

*Class* **OffsetTimingConstraint**

+ cseCode: CseCodeType + cseCodeFactor: Integer

Platform

AUTOSAR AP R21-11

TimingDescription

TimingDescriptionEvent

+target 1

<span id="page-87-0"></span>**Figure 7.26: Offset Timing Constraint**

*Note* Bounds the time offset between the occurrence of two timing events, without requiring a direct functional

If the target event occurs, it is expected to occur earliest with the minimum, and latest with the maximum offset relatively after the occurrence of the source event. Note: not every source event occurrence shall

In contrast to LatencyTimingConstraint, there shall not necessarily be a causal dependency between the

after the occurrence of the source event.

**Tags:**xml.sequenceOffset=20

synchronized with.

the source event.

the occurrence of the source event. **Tags:**xml.sequenceOffset=10

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::OffsetConstraint

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *[TimingConstraint](#page-13-2)*, *[Traceable](#page-106-1)*

source [TimingDescriptionEvent](#page-21-2) 1 ref The timing event that the target event is to be

maximum MultidimensionalTime 1 aggr The maximum offset the target event occurs relatively

minimum MultidimensionalTime 1 aggr The mimum offset the target event occurs relatively after

target [TimingDescriptionEvent](#page-21-2) 1 ref The timing event which is expected to occur timely after

**Table 7.15: OffsetTimingConstraint**

88 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

dependency between the source and the target.

be followed by a target event occurrence.

source and target event.

*Attribute Type Mult. Kind Note*

+source 1

<span id="page-88-1"></span>**A.1 Constraint and Specification Item History of this document**

[TPS\_TIMEX\_00003] [EventTriggeringConstraint](#page-61-2) specifies occurrence behavior respectively

[TPS\_TIMEX\_00006] [SynchronizationTimingConstraint](#page-80-3) specifies synchronicity constraints

[TPS\_TIMEX\_00012] [ConcretePatternEventTriggering](#page-68-0) specifies concrete pattern of occur-

[TPS\_TIMEX\_00013] [BurstPatternEventTriggering](#page-71-0) specifies burst of occurrences of events [TPS\_TIMEX\_00014] [ArbitraryEventTriggering](#page-74-2) specifies arbitrary occurrences of an event [TPS\_TIMEX\_00015] [OffsetTimingConstraint](#page-87-0) specifies offset between occurrences of events

[TPS\_TIMEX\_00017] [TDEventVariableDataPrototype](#page-24-1) specifies events observable at

5

89 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[TPS\_TIMEX\_00018] [TDEventOperation](#page-25-0) specifies events observable at client/server ports. [TPS\_TIMEX\_00019] [TDEventModeDeclaration](#page-26-1) specifies events observable at mode ports.

[TPS\_TIMEX\_00039] [TDEventTrigger](#page-28-0) specifies events observable at trigger ports

[TPS\_TIMEX\_00010] [PeriodicEventTriggering](#page-61-3) specifies periodic occurrences of events [TPS\_TIMEX\_00011] [SporadicEventTriggering](#page-66-2) specifies sporadic occurrences of events

**according to AUTOSAR Release 20-11**

[TPS\_TIMEX\_00001] Purpose of [TimingDescriptionEvent](#page-21-2)

[TPS\_TIMEX\_00005] [AgeConstraint](#page-80-2) to specify age constraints

rences of events

sender/receiver ports

model

[TPS\_TIMEX\_00009] Optional use of timing extensions

[TPS\_TIMEX\_00016] Purpose of [TDEventVfb](#page-22-1)

[TPS\_TIMEX\_00027] Purpose of [TDEventComplex](#page-37-2)

[TPS\_TIMEX\_00037] [TimingConstraint](#page-13-2) is a [Traceable](#page-106-1)

[TPS\_TIMEX\_00043] Purpose of [TDEventVfbReference](#page-23-2) [\[TPS\\_TIMEX\\_00058\]](#page-29-1) Purpose of [TDEventServiceInstance](#page-30-1)

[\[TPS\\_TIMEX\\_00059\]](#page-30-0) Purpose of [TDEventServiceInstanceEvent](#page-30-2) [\[TPS\\_TIMEX\\_00060\]](#page-31-0) Purpose of [TDEventServiceInstanceField](#page-32-0) [\[TPS\\_TIMEX\\_00061\]](#page-33-0) Purpose of [TDEventServiceInstanceMethod](#page-34-0)

[TPS\_TIMEX\_00032] Purpose of [VfbTiming](#page-15-1) [TPS\_TIMEX\_00034] Purpose of [SystemTiming](#page-17-8)

[TPS\_TIMEX\_00040] Blueprinting [VfbTiming](#page-15-1)

[TPS\_TIMEX\_00042] Purpose of [TDEventVfbPort](#page-22-2)

[TPS\_TIMEX\_00002] Purpose of [TimingDescriptionEventChain](#page-51-0)

[TPS\_TIMEX\_00004] [LatencyTimingConstraint](#page-77-0) specifies latency constraints

<span id="page-88-0"></span>**A Constraint History**

<span id="page-88-2"></span>**A.1.1 Added Traceables in R20-11**

**Number Heading**

Platform

4

**Table A.1: Added Traceables in R20-11**

[\[TPS\\_TIMEX\\_00062\]](#page-35-0) Purpose of [TDEventServiceInstanceDiscovery](#page-35-1)

[constr\_4501] Application rule for the occurrence expression in [TDEventComplex](#page-37-2)

[constr\_4505] Specifying minimum and maximum number of occurrences [constr\_4506] Specifying minimum inter-arrival time and pattern length [constr\_4507] Specifying pattern length, pattern jitter and patter period

[constr\_4520] Specifying attribute [synchronizationConstraintType](#page-81-4)

[constr\_4503] Restricted usage of [AutosarOperationArgumentInstance](#page-44-1) for Content Filter

[constr\_4508] [TDEventVfb](#page-22-1) shall reference [PortPrototypeBlueprint](#page-101-2) only in Blueprints

[constr\_4513] [SynchronizationTimingConstraint](#page-80-3) shall reference at least two events

[constr\_4515] Specifying stimulus and response in [TimingDescriptionEventChain](#page-51-0)

[constr\_4514] [SynchronizationTimingConstraint](#page-80-3) shall reference at least two event chains

[constr\_4518] Specifying [stimulus](#page-51-2) event and [response](#page-51-3) event of first and last event chain seg-

5

90 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Number Heading**

none

none

[\[TPS\\_TIMEX\\_00063\]](#page-17-4) Purpose of [MachineTiming](#page-100-0) [\[TPS\\_TIMEX\\_00064\]](#page-17-5) Purpose of [ExecutableTiming](#page-98-0) [\[TPS\\_TIMEX\\_00065\]](#page-17-6) Purpose of [ServiceTiming](#page-103-0)

<span id="page-89-0"></span>**A.1.2 Changed Traceables in R20-11**

<span id="page-89-1"></span>**A.1.3 Deleted Traceables in R20-11**

<span id="page-89-2"></span>**A.1.4 Added Constraints in R20-11**

[constr\_4500] Restricted usage of functions

[constr\_4502] Use references only as function operands

[constr\_4504] Restricted usage of [AgeConstraint](#page-80-2)

[constr\_4509] Only [VfbTiming](#page-15-1) shall be a Blueprint

[constr\_4516] Specifying event chain segments

ment [constr\_4519] Specifying [patternLength](#page-68-1)

[constr\_4517] Referencing no further event chain segments

**Number Heading**

Platform

4

[constr\_4522] [SynchronizationTimingConstraint](#page-80-3) shall either reference events or event

**Table A.2: Added Constraints in R20-11**

<span id="page-90-2"></span>**A.2 Constraint and Specification Item History of this document**

[EventTriggeringConstraint](#page-61-2) specifies occurrence behavior

[SynchronizationTimingConstraint](#page-80-3) specifies synchronicity

[ConcretePatternEventTriggering](#page-68-0) specifies concrete pattern of

[constr\_4521] Specifying attribute [synchronizationConstraintType](#page-81-4)

[constr\_4543] Maximum value of the parameter [minimumInterArrivalTime](#page-61-5)

[constr\_4551] Use only Numericals in [TDEventOccurrenceExpression](#page-43-0)

**according to AUTOSAR Release 21-11**

[\[TPS\\_TIMEX\\_00069\]](#page-20-3) Purpose of [TimingDescriptionEvent](#page-21-2)

respectively model

[\[TPS\\_TIMEX\\_00073\]](#page-79-0) [AgeConstraint](#page-80-2) to specify age constraints

occurrences of events

constraints [\[TPS\\_TIMEX\\_00075\]](#page-18-2) Optional use of timing extensions

[\[TPS\\_TIMEX\\_00070\]](#page-50-1) Purpose of [TimingDescriptionEventChain](#page-51-0)

[\[TPS\\_TIMEX\\_00072\]](#page-76-1) [LatencyTimingConstraint](#page-77-0) specifies latency constraints

[\[TPS\\_TIMEX\\_00076\]](#page-61-1) [PeriodicEventTriggering](#page-61-3) specifies periodic occurrences of events [\[TPS\\_TIMEX\\_00077\]](#page-66-1) [SporadicEventTriggering](#page-66-2) specifies sporadic occurrences of events

5

91 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[constr\_4544] Specifying [patternLength](#page-68-1), [patternJitter](#page-68-4) and [patternPeriod](#page-68-3)

[constr\_4552] Restricted usage of [AutosarVariableInstance](#page-44-0) for Content Filter

**Number Heading**

none

none

chains

<span id="page-90-0"></span>**A.1.5 Changed Constraints in R20-11**

<span id="page-90-1"></span>**A.1.6 Deleted Constraints in R20-11**

<span id="page-90-3"></span>**A.2.1 Added Traceables in R21-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00071\]](#page-60-1)

[\[TPS\\_TIMEX\\_00074\]](#page-80-1)

[\[TPS\\_TIMEX\\_00078\]](#page-67-1)

Platform

4

[\[TPS\\_TIMEX\\_00079\]](#page-70-1) [BurstPatternEventTriggering](#page-71-0) specifies burst of occurrences of events [\[TPS\\_TIMEX\\_00080\]](#page-74-1) [ArbitraryEventTriggering](#page-74-2) specifies arbitrary occurrences of an event

[\[TPS\\_TIMEX\\_00084\]](#page-24-0) [TDEventOperation](#page-25-0) specifies events observable at client/server ports. [\[TPS\\_TIMEX\\_00085\]](#page-26-0) [TDEventModeDeclaration](#page-26-1) specifies events observable at mode ports.

**Table A.3: Added Traceables in R21-11**

[\[TPS\\_TIMEX\\_00090\]](#page-27-0) [TDEventTrigger](#page-28-0) specifies events observable at trigger ports

[OffsetTimingConstraint](#page-87-0) specifies offset between occurrences of

[TDEventVariableDataPrototype](#page-24-1) specifies events observable at

**Number Heading**

events

[\[TPS\\_TIMEX\\_00086\]](#page-37-1) Purpose of [TDEventComplex](#page-37-2)

[\[TPS\\_TIMEX\\_00089\]](#page-20-4) [TimingConstraint](#page-13-2) is a [Traceable](#page-106-1)

[\[TPS\\_TIMEX\\_00093\]](#page-23-1) Purpose of [TDEventVfbReference](#page-23-2)

[TPS\_TIMEX\_00001] Purpose of [TimingDescriptionEvent](#page-21-2)

respectively model

[TPS\_TIMEX\_00005] [AgeConstraint](#page-80-2) to specify age constraints

constraints [TPS\_TIMEX\_00009] Optional use of timing extensions

[TPS\_TIMEX\_00002] Purpose of [TimingDescriptionEventChain](#page-51-0)

[TPS\_TIMEX\_00003] [EventTriggeringConstraint](#page-61-2) specifies occurrence behavior

[TPS\_TIMEX\_00006] [SynchronizationTimingConstraint](#page-80-3) specifies synchronicity

[TPS\_TIMEX\_00010] [PeriodicEventTriggering](#page-61-3) specifies periodic occurrences of events [TPS\_TIMEX\_00011] [SporadicEventTriggering](#page-66-2) specifies sporadic occurrences of events 5

92 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

[TPS\_TIMEX\_00004] [LatencyTimingConstraint](#page-77-0) specifies latency constraints

[\[TPS\\_TIMEX\\_00087\]](#page-15-0) Purpose of [VfbTiming](#page-15-1) [\[TPS\\_TIMEX\\_00088\]](#page-17-7) Purpose of [SystemTiming](#page-17-8)

[\[TPS\\_TIMEX\\_00091\]](#page-18-3) Blueprinting [VfbTiming](#page-15-1)

<span id="page-91-0"></span>**A.2.2 Changed Traceables in R21-11**

<span id="page-91-1"></span>**A.2.3 Deleted Traceables in R21-11**

**Number Heading**

[\[TPS\\_TIMEX\\_00092\]](#page-22-0) Purpose of [TDEventVfbPort](#page-22-2)

sender/receiver ports

[\[TPS\\_TIMEX\\_00082\]](#page-21-1) Purpose of [TDEventVfb](#page-22-1)

[\[TPS\\_TIMEX\\_00081\]](#page-86-1)

[\[TPS\\_TIMEX\\_00083\]](#page-23-0)

none

Platform

4

[TPS\_TIMEX\_00013] [BurstPatternEventTriggering](#page-71-0) specifies burst of occurrences of events [TPS\_TIMEX\_00014] [ArbitraryEventTriggering](#page-74-2) specifies arbitrary occurrences of an event

[TPS\_TIMEX\_00012] [ConcretePatternEventTriggering](#page-68-0) specifies concrete pattern of

[TPS\_TIMEX\_00015] [OffsetTimingConstraint](#page-87-0) specifies offset between occurrences of

[TPS\_TIMEX\_00017] [TDEventVariableDataPrototype](#page-24-1) specifies events observable at

[TPS\_TIMEX\_00039] [TDEventTrigger](#page-28-0) specifies events observable at trigger ports

[\[constr\\_4570\]](#page-40-1) Application rule for the occurrence expression in [TDEventComplex](#page-37-2)

[\[constr\\_4574\]](#page-72-0) Specifying minimum and maximum number of occurrences [\[constr\\_4575\]](#page-72-1) Specifying minimum inter-arrival time and pattern length [\[constr\\_4576\]](#page-72-2) Specifying pattern length, pattern jitter and patter period

[TPS\_TIMEX\_00018] [TDEventOperation](#page-25-0) specifies events observable at client/server ports. [TPS\_TIMEX\_00019] [TDEventModeDeclaration](#page-26-1) specifies events observable at mode ports.

**Table A.4: Deleted Traceables in R21-11**

[\[constr\\_4572\]](#page-47-2) Restricted usage of [AutosarOperationArgumentInstance](#page-44-1) for Content Filter

[\[constr\\_4577\]](#page-19-0) [TDEventVfb](#page-22-1) shall reference [PortPrototypeBlueprint](#page-101-2) only in Blueprints

[\[constr\\_4579\]](#page-85-0) [SynchronizationTimingConstraint](#page-80-3) shall reference at least two events

[\[constr\\_4581\]](#page-51-1) Specifying stimulus and response in [TimingDescriptionEventChain](#page-51-0)

[\[constr\\_4580\]](#page-83-1) [SynchronizationTimingConstraint](#page-80-3) shall reference at least two event chains

5

93 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

occurrences of events

sender/receiver ports

events

[TPS\_TIMEX\_00027] Purpose of [TDEventComplex](#page-37-2)

[TPS\_TIMEX\_00037] [TimingConstraint](#page-13-2) is a [Traceable](#page-106-1)

[TPS\_TIMEX\_00043] Purpose of [TDEventVfbReference](#page-23-2)

[TPS\_TIMEX\_00032] Purpose of [VfbTiming](#page-15-1) [TPS\_TIMEX\_00034] Purpose of [SystemTiming](#page-17-8)

[TPS\_TIMEX\_00040] Blueprinting [VfbTiming](#page-15-1)

<span id="page-92-0"></span>**A.2.4 Added Constraints in R21-11**

[\[constr\\_4569\]](#page-40-2) Restricted usage of functions

[\[constr\\_4571\]](#page-40-3) Use references only as function operands

[\[constr\\_4573\]](#page-79-1) Restricted usage of [AgeConstraint](#page-80-2)

[\[constr\\_4578\]](#page-20-5) Only [VfbTiming](#page-15-1) shall be a Blueprint

[\[constr\\_4582\]](#page-51-5) Specifying event chain segments

**Number Heading**

[TPS\_TIMEX\_00042] Purpose of [TDEventVfbPort](#page-22-2)

[TPS\_TIMEX\_00016] Purpose of [TDEventVfb](#page-22-1)

**Number Heading**

Platform

4

Specifying [stimulus](#page-51-2) event and [response](#page-51-3) event of first and last event chain

[SynchronizationTimingConstraint](#page-80-3) shall either reference events or event

**Number Heading**

[\[constr\\_4584\]](#page-51-7)

[\[constr\\_4588\]](#page-82-2)

none

[\[constr\\_4583\]](#page-51-6) Referencing no further event chain segments

[\[constr\\_4586\]](#page-86-3) Specifying attribute [synchronizationConstraintType](#page-81-4) [\[constr\\_4587\]](#page-83-2) Specifying attribute [synchronizationConstraintType](#page-81-4)

[\[constr\\_4589\]](#page-62-1) Maximum value of the parameter [minimumInterArrivalTime](#page-61-5)

[\[constr\\_4591\]](#page-40-0) Use only Numericals in [TDEventOccurrenceExpression](#page-43-0)

[\[constr\\_4590\]](#page-69-2) Specifying [patternLength](#page-68-1), [patternJitter](#page-68-4) and [patternPeriod](#page-68-3)

[\[constr\\_4592\]](#page-47-3) Restricted usage of [AutosarVariableInstance](#page-44-0) for Content Filter

[constr\_4501] Application rule for the occurrence expression in [TDEventComplex](#page-37-2)

[constr\_4505] Specifying minimum and maximum number of occurrences [constr\_4506] Specifying minimum inter-arrival time and pattern length [constr\_4507] Specifying pattern length, pattern jitter and patter period

[constr\_4503] Restricted usage of [AutosarOperationArgumentInstance](#page-44-1) for Content Filter

[constr\_4508] [TDEventVfb](#page-22-1) shall reference [PortPrototypeBlueprint](#page-101-2) only in Blueprints

[constr\_4513] [SynchronizationTimingConstraint](#page-80-3) shall reference at least two events

[constr\_4515] Specifying stimulus and response in [TimingDescriptionEventChain](#page-51-0)

[constr\_4514] [SynchronizationTimingConstraint](#page-80-3) shall reference at least two event chains

5

94 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Table A.5: Added Constraints in R21-11**

segment [\[constr\\_4585\]](#page-69-1) Specifying [patternLength](#page-68-1)

chains

<span id="page-93-0"></span>**A.2.5 Changed Constraints in R21-11**

<span id="page-93-1"></span>**A.2.6 Deleted Constraints in R21-11**

[constr\_4500] Restricted usage of functions

[constr\_4502] Use references only as function operands

[constr\_4504] Restricted usage of [AgeConstraint](#page-80-2)

[constr\_4509] Only [VfbTiming](#page-15-1) shall be a Blueprint

[constr\_4516] Specifying event chain segments

[constr\_4517] Referencing no further event chain segments

**Number Heading**

Platform

4

[constr\_4518] Specifying [stimulus](#page-51-2) event and [response](#page-51-3) event of first and last event chain

[constr\_4522] [SynchronizationTimingConstraint](#page-80-3) shall either reference events or event

**Table A.6: Deleted Constraints in R21-11**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

[constr\_4520] Specifying attribute [synchronizationConstraintType](#page-81-4) [constr\_4521] Specifying attribute [synchronizationConstraintType](#page-81-4)

[constr\_4543] Maximum value of the parameter [minimumInterArrivalTime](#page-61-5)

[constr\_4551] Use only Numericals in [TDEventOccurrenceExpression](#page-43-0)

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses AbstractIamRemoteSubject*, AclObjectSet, AclOperation, AclPermission, AclRole, AliasNameSet,

5

95 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Allocator, ApApplicationError, ApApplicationErrorDomain, ApApplicationErrorSet, *AutosarDataType*, *BaseType*, BlueprintMappingSet, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinition Set, Collection, *CompositionPortToExecutablePortMapping*, CompuMethod, ConsistencyNeedsBlueprint Set, ConstantSpecification, ConstantSpecificationMappingSet, CryptoEllipticCurveProps, CryptoService Certificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, CryptoSignatureScheme, DataConstr, DataExchangePoint, DataTransformationSet, DataTypeMappingSet, *DiagnosticCommon Element*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2E ProfileCompatibilityProps, E2EProfileConfigurationSet, EndToEndProtectionSet, EthIpProps, EthTcpIp IcmpProps, EthTcpIpProps, EvaluatedVariantSet, [Executable,](#page-98-1) FMFeature, FMFeatureMap, FMFeature Model, FMFeatureSelectionSet, FunctionGroupSet, GeneralPurposeConnection, *Grant*, *GrantDesign*, HwCategory, HwElement, HwType, IPSecConfigProps, *IdsCommonElement*, IdsDesign, Interface Mapping, InterpolationRoutineMappingSet, KeywordSet, LifeCycleInfoSet, LifeCycleStateDefinition Group, LogAndTraceMessageCollectionSet, [Machine,](#page-99-0) McFunction, McGroup, ModeDeclarationGroup, ModeDeclarationMappingSet, PhmContributionToMachineMapping, PhysicalDimension, Physical DimensionMappingSet, *PlatformModuleEndpointConfiguration*, *PortInterface*, PortInterfaceMappingSet, PortInterfaceToDataTypeMapping, [PortPrototypeBlueprint,](#page-101-2) PostBuildVariantCriterion, PostBuildVariant CriterionValueSet, PredefinedVariant, ProcessDesign, ProcessDesignToMachineDesignMapping, Rapid PrototypingScenario, SdgDef, *SecureComProps*, SecurityEventReportToSecurityEventDefinition Mapping, ServiceInstanceToSignalMapping, *ServiceInstanceToSwClusterDesignPortPrototypeMapping*, *ServiceInterfaceElementMapping*, ServiceInterfacePedigree, SignalServiceTranslationPropsSet, SoftwareCluster, SoftwareClusterDesign, SoftwarePackage, SomeipDataPrototypeTransformationProps, SomeipSdClientEventGroupTimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServer 5

[constr\_4544] Specifying [patternLength](#page-68-1), [patternJitter](#page-68-4) and [patternPeriod](#page-68-3)

[constr\_4552] Restricted usage of [AutosarVariableInstance](#page-44-0) for Content Filter

**Number Heading**

segment [constr\_4519] Specifying [patternLength](#page-68-1)

chains

<span id="page-94-0"></span>**B Mentioned Class Tables**

<span id="page-94-1"></span>packages of course).

*Class ARElement* (abstract)

Platform

4

<span id="page-95-0"></span>**Table B.1: ARElement**

*Note* This meta-class represents the ability to support the formal modeling of application software on the

*Base [ARElement](#page-94-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

**Table B.2: AdaptiveApplicationSwComponentType**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a service instance in

*Base [ARElement](#page-94-1)*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

96 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Element*, *Referrable*, *UploadablePackageElement*

*Subclasses ProvidedApServiceInstance*, *RequiredApServiceInstance Attribute Type Mult. Kind Note*

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-103-2)*

*UploadablePackageElement*, VehiclePackage, ViewMapSet

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

atp.recommendedPackage=AdaptiveApplicationSwComponentTypes

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Class AdaptivePlatformServiceInstance* (abstract)

an abstract way. **Tags:**atp.Status=draft

End2EndEvent ProtectionProps

End2EndMethod ProtectionProps

e2eEvent ProtectionProps

e2eMethod ProtectionProps

*Class* **AdaptiveApplicationSwComponentType**

**Tags:**

internalBehavior [AdaptiveSwcInternal](#page-96-0) [Behavior](#page-96-0)

atp.Status=draft

4 EventGroupTimingConfig, SomeipSdServerServiceInstanceConfig, StartupConfig, SwAddrMethod, Sw AxisType, *[SwComponentType](#page-103-2)*, SwRecordLayout, SwSystemconst, SwSystemconstantValueSet, [System,](#page-104-0) SystemSignal, SystemSignalGroup, *[TimingExtension](#page-11-1)*, TlsConnectionGroup, TlvDataIdDefinitionSet, TransformationPropsSet, TransformationPropsToServiceInterfaceElementMapping, Unit, UnitGroup,

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

<span id="page-95-1"></span>vh.latestBindingTime=preCompileTime

\* aggr This aggregation allows to protect an event or a field

\* aggr This aggregation allows to protect a method or a field

Interface.

**Tags:**atp.Status=draft

role serviceInterface **Tags:**atp.Status=draft

notifier that is defined inside of the ServiceInterface that is referenced by the ServiceInstance in the role service

getter or a field setter that is defined inside of the Service Interface that is referenced by the ServiceInstance in the

Behavior.variationPoint.shortLabel

atp.Splitkey=internalBehavior.shortName, internal

adaptive platform.

atp.Status=draft

**Tags:**

AdaptiveApplicationSwComponentType for the AUTOSAR

*Class ARElement* (abstract)

Platform

\* aggr Configuration settings to secure the communication of

0..1 ref Reference to a ServiceInterfaceDeployment that identifies

the ServiceInterface that is represented by the Service

ServiceInterface elements. **Tags:**atp.Status=draft

<span id="page-96-0"></span>**Tags:**atp.Status=draft

\* aggr This represents the collection of SwcService

**Tags:**atp.Status=draft

Dependencys owned by AdaptiveInternalBehavior.

Instance.

Please note that the model of internal behavior in this case, in stark contrast to the situation of the

4

**Table B.3: AdaptivePlatformServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::AdaptiveInternalBehavior

used on the AUTOSAR adaptive platform.

AUTOSAR classic platform, is very minimal.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

> xml.xsd.customType=BOOLEAN xml.xsd.pattern=0|1|true|false

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

xml.xsd.type=string

*Note* This meta-class represents the ability to define an internal behavior of an AtomicSwComponentType

<span id="page-96-1"></span>**Table B.4: AdaptiveSwcInternalBehavior**

*Note* A Boolean value denotes a logical condition that is either 'true' or 'false'. It can be one of "0", "1", "true",

<span id="page-96-2"></span>**Table B.5: Boolean**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

fireAndForget [Boolean](#page-96-1) 0..1 attr This attribute defines whether this method is a fire&forget

5

97 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Stereotypes:** atpVariation

method (true) or not (false). **Tags:**atp.Status=draft

**Tags:**vh.latestBindingTime=blueprintDerivationTime

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

*Class AdaptivePlatformServiceInstance* (abstract)

ServiceInterface ElementSecureCom

ServiceInterface Deployment

*Class* **AdaptiveSwcInternalBehavior**

SwcService Dependency

"false" **Tags:**

*Class* **ClientServerOperation**

*Referrable*

**Tags:**atp.Status=draft

Config

secureCom Config

service Dependency

argument (ordered)

*Primitive* **Boolean**

serviceInterface Deployment

Platform

Errors as a possible error raised by the enclosing Client

group of ApApplicationErrors as one model element instead of having to refer to all the represented Ap

4

<span id="page-97-0"></span>**Table B.6: ClientServerOperation**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by Sw

*Base [ARElement](#page-94-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *[SwComponentType](#page-103-2)*

ServerOperation. **Tags:**atp.Status=draft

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

applied for initValues of PPortComSpecs and RPortCom

with the purpose to support variant data flow.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

\* ref Reference to the ConstantSpecificationMapping to be

**Tags:**atp.Splitkey=constantValueMapping

**Tags:**atp.Splitkey=dataTypeMapping

used ApplicationDataTypes in ServiceInterfaces.

ApApplicationErrorSet \* ref This reference represents the ability to refer to an entire

ComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means, hierarchical

composition.

Point.shortLabel

**Tags:**

**Tags:**

Spec.

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

**Table B.7: CompositionSwComponentType**

98 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Point.shortLabel

possibleApError ApApplicationError \* ref This reference identifies AdaptivePlatformApplication

*Class* **ClientServerOperation**

*Class* **CompositionSwComponentType**

component [SwComponent](#page-103-1)

constantValue Mapping

dataType Mapping

[Prototype](#page-103-1)

ConstantSpecification MappingSet

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Attribute Type Mult. Kind Note*

structures of software-components can be created. **Tags:**atp.recommendedPackage=SwComponentTypes

possibleApError

Set

Platform

*Class* **Executable**

minimumTimer Granularity

reporting Behavior

rootSw Component Prototype

<span id="page-98-1"></span>**Tags:**

atp.Status=draft

ExecutionState ReportingBehavior

[RootSwComponent](#page-102-1) [Prototype](#page-102-1)

Enum

version StrongRevisionLabel String

*Class* **ExecutableTiming**

**Tags:**

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base [ARElement](#page-94-1)*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

loggingBehavior LoggingBehaviorEnum 0..1 attr This attribute indicates the intended logging behavior of

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

<span id="page-98-0"></span>**Table B.8: Executable**

*Base [ARElement](#page-94-1)*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

executable [Executable](#page-98-1) 1..\* ref This defines the scope of a ExecutableTiming. All

**Table B.9: ExecutableTiming**

99 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingAdaptivePlatform *Note* This meta-class represents the timing view for one or more executables.

atp.recommendedPackage=TimingExtensions

*Element*, *Referrable*, *[TimingExtension](#page-11-1) Attribute Type Mult. Kind Note*

platform implementation. **Tags:**atp.Status=draft

the enclosing Executable. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

0..1 aggr This represents the root SwCompositionPrototype of the

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

corresponding timing descriptions and constraints shall

be defined within this scope. **Tags:**atp.Status=draft

*Note* This meta-class represents an executable program.

*PackageableElement*, *Referrable Attribute Type Mult. Kind Note*

atp.recommendedPackage=Executables

Platform

*Primitive* **Float**

*Base ARObject*

*Class* **Machine**

**Tags:**

atp.Status=draft

atpString Reference

default Application Timeout

environment Variable

<span id="page-99-2"></span>**Tags:**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

<span id="page-99-1"></span>**Table B.10: Float**

*Note* This class represents the syntax of the formula language. The class is modeled as an abstract class in

*Subclasses* CompuGenericMath, *FMFormulaByFeaturesAndAttributes*, *SwSystemconstDependentFormula*, [TDEvent](#page-43-1)

atpReference Referrable \* ref The referable object shall yield a numerical / boolean

order to be specialized into particular use cases. For each use case the referable objects might be

value.

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

**Tags:**

atp.Status=draft

implementing. **Tags:**atp.Status=draft

termination of applications. **Tags:**atp.Status=draft

**Stereotypes:** atpSplitable

on the level of the enclosing Machine.

Variable.variationPoint.shortLabel

given Machine with respect to the launching and

atp.Splitkey=environmentVariable, environment

variables that shall be added to the environment defined

Referrable \* ref The referable object shall yield a string value.

<span id="page-99-0"></span>**Table B.11: FormulaExpression**

*Base [ARElement](#page-94-1)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

machineDesign MachineDesign 1 ref Reference to the MachineDesign this Machine is

5

100 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

*Note* An instance of Float is an element from the set of real numbers.

*Package* M2::AUTOSARTemplates::GenericStructure::FormulaLanguage

[OccurrenceExpressionFormula,](#page-43-1) TimingConditionFormula

xml.xsd.customType=FLOAT xml.xsd.type=double

*Class* <<atpMixedString>> *FormulaExpression* (abstract)

specified in the specialization.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest *Note* Machine that represents an Adaptive Autosar Software Stack.

atp.recommendedPackage=Machines

*Attribute Type Mult. Kind Note*

Platform

\* aggr Configuration of Adaptive Autosar module instances that

atp.Splitkey=moduleInstantiation.shortName

configuration settings to crypto module entities.

1 attr This attribute controls the behavior of how authentication affects the ability to launch for each Executable.

atp.Splitkey=secureCommunicationDeployment.short

corresponding timing descriptions and constraints shall

be defined within this scope. **Tags:**atp.Status=draft

are running on the machine. **Stereotypes:** atpSplitable

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

**Tags:**atp.Status=draft

4

processor Processor 1..\* aggr This represents the collection of processors owned by the

<span id="page-100-0"></span>**Table B.12: Machine**

*Base [ARElement](#page-94-1)*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

machine [Machine](#page-99-0) 1 ref This defines the scope of a MachineTiming. All

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

<span id="page-100-1"></span>Hexadecimal, Float. See the xsd pattern for details.

expressed in decimal or float notation.

xml.xsd.customType=NUMERICAL-VALUE

**Table B.13: MachineTiming**

*Note* This primitive specifies a numerical value. It can be denoted in different formats such as Decimal, Octal,

**Table B.14: Numerical**

101 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

The value can be expressed in octal, hexadecimal, binary representation. Negative numbers can only be

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingAdaptivePlatform

*Note* This meta-class represents the timing view for a machine.

*Element*, *Referrable*, *[TimingExtension](#page-11-1) Attribute Type Mult. Kind Note*

atp.recommendedPackage=TimingExtensions

**Tags:**

**Tags:**

Name atp.Status=draft

atp.Status=draft

enclosing machine. **Tags:**atp.Status=draft

*Class* **Machine**

AdaptiveModule Instantiation

SecureCommunication

Deployment

TrustedPlatform ExecutableLaunch BehaviorEnum

*Class* **MachineTiming**

*Primitive* **Numerical**

**Tags:**

xml.xsd.type=string

**Tags:**

atp.Status=draft

module Instantiation

secure Communication Deployment

trustedPlatform Executable LaunchBehavior Platform

*Class* **PPortPrototype**

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

ProtoypeBlueprint

*Class* **PortPrototypeBlueprint**

Annotation

IoHwAbstractionServer

LogAndTraceMessage CollectionSet

provided Interface

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

logAndTrace Message CollectionSet

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

triggerPort Annotation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mult. Kind Note*

<span id="page-101-1"></span>*MultilanguageReferrable*, *[PortPrototype](#page-101-0)*, *Referrable*

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-101-0"></span>**Table B.15: PPortPrototype**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Package* M2::AUTOSARTemplates::CommonStructure::StandardizationTemplate::BlueprintDedicated::Port

<span id="page-101-2"></span>**Table B.16: PortPrototype**

5

102 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

**Tags:**atp.Status=draft

\* aggr Annotations on this parameter port.

**Tags:**atp.Status=draft

communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 ref Reference to a collection of Log or Trace messages that will be used by the application.

qualification of the semantics of a PortPrototype.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

**Stereotypes:** isOfType

*Note* Component port providing a certain port interface.

*Attribute Type Mult. Kind Note*

Platform

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

(data element or operation).

may be a blueprint itself or a standardized PortInterface

4

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by referring to a particular

*Base [ARElement](#page-94-1)*, *ARObject*, *AtpBlueprint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Collectable Element*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

interface PortInterface 1 ref This is the interface for which the blueprint is defined. It

<span id="page-102-0"></span>**Table B.17: PortPrototypeBlueprint**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port requires.

<span id="page-102-1"></span>**Table B.18: RPortPrototype**

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within

applicationType [SwComponentType](#page-103-2) 1 tref This SwComponentType acts as the Type of the RootSw

**Table B.19: RootSwComponentPrototype**

103 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port

ComponentPrototype. **Stereotypes:** isOfType **Tags:**atp.Status=draft

**Tags:**atp.recommendedPackage=PortPrototypeBlueprints

PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized Port

PPortComSpec \* aggr Provided communication attributes per interface element

interface element.

**Stereotypes:** isOfType

RPortComSpec \* aggr Required communication attributes, one for each

*Class* **PortPrototypeBlueprint**

Interfaces.

initValue PortPrototypeBlueprint InitValue

*Class* **RPortPrototype**

providedCom Spec

requiredCom Spec

required Interface

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-101-0)*, *Referrable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

Prototypes, PortInterfaces, VariableDataPrototypes, etc.).

*Note* Component port requiring a certain port interface.

*Attribute Type Mult. Kind Note*

*Class* **RootSwComponentPrototype**

an Executable.

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

Platform

associated with dataElements of the enclosing Sender

corresponding timing descriptions and constraints shall

*Class* **SenderReceiverInterface**

invalidation Policy

Set

metaDataItem

*Class* **ServiceTiming**

serviceInstance [AdaptivePlatform](#page-95-1)

**Tags:**

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

atp.Status=draft

[ServiceInstance](#page-95-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

<span id="page-103-3"></span>**Tags:**atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingAdaptivePlatform *Note* This meta-class represents the timing view for one or more service instances.

atp.recommendedPackage=TimingExtensions

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

type [SwComponentType](#page-103-2) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

ParameterSwComponentType

*Element*, *Referrable*, *[TimingExtension](#page-11-1) Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-94-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-106-2) \* aggr The data elements of this SenderReceiverInterface.

*DataInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

ReceiverInterface

1..\* ref This defines the scope of a ServiceTiming. All

be defined within this scope. **Tags:**atp.Status=draft

**Stereotypes:** isOfType

InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

<span id="page-103-0"></span>**Table B.20: SenderReceiverInterface**

*Base [ARElement](#page-94-1)*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-103-1"></span>**Table B.21: ServiceTiming**

<span id="page-103-2"></span>**Table B.22: SwComponentPrototype**

*Base [ARElement](#page-94-1)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Subclasses* [AdaptiveApplicationSwComponentType,](#page-95-0) *AtomicSwComponentType*, [CompositionSwComponentType,](#page-97-0)

5

104 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

Platform

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

4

port [PortPrototype](#page-101-0) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

Type can communicate.

**Stereotypes:** atpVariation

xml.sequenceOffset=-10

Communication and Topology.

Elements can be optional. **Stereotypes:** atpVariation

System.

**Tags:**

PositiveInteger 0..1 attr Length of the partial networking request release

5

105 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

System Description.

Point.shortLabel

be referenced from the System Element.

**Tags:**vh.latestBindingTime=postBuild

\* ref This reference identifies the InterpolationRoutineMapping

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

Sets that are relevant in the context of the enclosing

atp.Splitkey=mapping.shortName, mapping.variation

PortPrototypes.

**Tags:**

Label

**Tags:**

**Table B.23: SwComponentType**

*Base [ARElement](#page-94-1)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

mapping SystemMapping \* aggr Aggregation of all mapping aspects relevant in the

*Class SwComponentType* (abstract)

SwComponent Documentation

*Package* M2::AUTOSARTemplates::SystemTemplate *Note* The top level element of the System Description.

> InterpolationRoutine MappingSet

<span id="page-104-0"></span>**Tags:**atp.recommendedPackage=Systems

*Attribute Type Mult. Kind Note*

swComponent Documentation

interpolation Routine MappingSet

pncVector Length

*Class* **System**

*Attribute Type Mult. Kind Note*

Platform

partial networking request release information vector that

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

is defined in bytes as an index starting with 0.

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

\* aggr This refers to an instance reference of an argument of an

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Mode.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr This refers to an instance reference of a variable. **Stereotypes:** atpSplitable; atpVariation

> Variable.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=timingMode.shortName, timing

atp.Splitkey=timingVariable.shortName, timing

Argument.variationPoint.shortLabel vh.latestBindingTime=postBuild

atp.Splitkey=timingArgument.shortName, timing

operation call.

declaration.

**Tags:**

**Tags:**

group. This is used in a timing condition formula as an operand of the unary timing function TIMEX\_mode Active to check whether the mode declaration is active at the point in time this expression is evaluated.

<span id="page-105-1"></span>**Table B.25: TimingExtensionResource**

*Note* This class specifies the mode declaration to be checked in a specific instance of a mode declaration

5

106 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

**Tags:**

4

**Tags:**

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

systemVersion RevisionLabelString 1 attr Version number of the System Description.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

<span id="page-105-0"></span>**Table B.24: System**

*Note* A TimingExtensionResource provides the capability to contain instance references referred from within a

<span id="page-105-3"></span>timingMode [TimingModeInstance](#page-105-1) \* aggr This refers to an instance reference of a mode

*Class* **System**

RootSwComposition

Prototype

*Class* **TimingExtensionResource**

timingArgument [AutosarOperation](#page-44-1)

timingVariable [AutosarVariable](#page-44-0)

<span id="page-105-4"></span>[Instance](#page-44-0)

*Class* **TimingModeInstance**

timing condition formula.

<span id="page-105-2"></span>[ArgumentInstance](#page-44-1)

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

rootSoftware Composition

Platform

requirements / constraints. This supports for example the

ProjectObjectives <- MainRequirements <- Features <-

0..1 aggr This refers to a specific mode declaration in the given

4

<span id="page-106-1"></span>**Table B.26: TimingModeInstance**

Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

trace [Traceable](#page-106-1) \* ref This assocation represents the ability to trace to upstream

<span id="page-106-2"></span>**Table B.27: Traceable**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table B.28: VariableDataPrototype**

<span id="page-106-0"></span>**C Splitable Elements in the Scope of this Document**

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in the following table consists of the identification of the specific model

For more information about the concept of splitable model elements and how these

107 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

element itself and the applicable value of the tagged value atp.Splitkey.

might lead to a situation where the memory allocation can be avoided.

VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

bottom up tracing

RequirementSpecs <- BSW/AI **Tags:**xml.sequenceOffset=20

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

context.

*Class* **TimingModeInstance**

InstanceRef

modeInstance ModeInSwcBsw

*Class Traceable* (abstract)

*Class* **VariableDataPrototype**

executes.

in the scope of this document.

shall be treated please refer to [\[5\]](#page-4-8).

*Referrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Subclasses* StructuredReq, *[TimingConstraint](#page-13-2)*, TraceableTable, TraceableText

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

reference target for all Traceables. *Base ARObject*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

Platform

Condition.variationPoint.shortLabel

Description.variationPoint.shortLabel

Guarantee.variationPoint.shortLabel

Requirement.variationPoint.shortLabel

Argument.variationPoint.shortLabel

Point.shortLabel

Point.shortLabel

*Name of splitable element Splitkey*

in the scope of this document.

[TimingExtension](#page-11-1)[.timingCondition](#page-12-1) timingCondition.shortName, timing

[TimingExtension](#page-11-1)[.timingDescription](#page-12-2) timingDescription.shortName, timing

[TimingExtension](#page-11-1)[.timingGuarantee](#page-12-3) timingGuarantee.shortName, timing

[TimingExtension](#page-11-1)[.timingRequirement](#page-12-4) timingRequirement.shortName, timing

[TimingExtensionResource.](#page-105-0)[timingMode](#page-105-3) timingMode.shortName, timingMode.variation

<span id="page-107-0"></span>**D Variation Points in the Scope of this Document**

and the applicable value of the tagged value vh.latestBindingTime.

[TimingExtension](#page-11-1)[.timingCondition](#page-12-1) postBuild [TimingExtension](#page-11-1)[.timingDescription](#page-12-2) postBuild [TimingExtension](#page-11-1)[.timingGuarantee](#page-12-3) postBuild [TimingExtension](#page-11-1)[.timingRequirement](#page-12-4) postBuild [TimingExtensionResource.](#page-105-0)[timingArgument](#page-105-2) postBuild [TimingExtensionResource.](#page-105-0)[timingMode](#page-105-3) postBuild [TimingExtensionResource.](#page-105-0)[timingVariable](#page-105-4) postBuild

that contain variation points shall be treated please refer to [\[5\]](#page-4-8).

[TimingExtensionResource.](#page-105-0)[timingVariable](#page-105-4) timingVariable.shortName, timingVariable.variation

**Table C.1: Usage of splitable elements**

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in the following table consists of the identification of the model element itself

For more information about the concept of variation points and how model elements

**Table D.1: Usage of variation points**

108 of 108 Document ID 968: AUTOSAR\_TPS\_AdaptivePlatformTimingExtensions

*Variation Point Latest Binding Time*

[TimingExtension](#page-11-1)[.timingResource](#page-12-5) timingResource.shortName [TimingExtensionResource.](#page-105-0)[timingArgument](#page-105-2) timingArgument.shortName, timing Platform