• Editorial changes in chapter 6 and 7.

• Added support for conditional timing • Added support for timing constraints

for Ethernet communications • Added timing function to support

• Minor corrections / clarifications /

• Minor corrections and editorial

• Added the capability in Execution Order Constraint to reference RTE

• Added description about how to

• Minor corrections / clarifications /

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

refer to the BWCStatement

editorial changes; For details please

• Added appendices C and D

and BSW Events

specify time sets

editorial changes; For details please refer to the ChangeDocumentation

mode dependency

changes

**Document Title** Specification of Timing

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

**Document Identification No** 411

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

1 of 219

Extensions

**Document Change History**

• Revised the entire contents of chapter "Application Notes"

"Repetitive Execution Order

Triggering Constraint.

Constraint"

Constraints.

runnable entities.

specification.

— AUTOSAR CONFIDENTIAL —

• Applied editorial changes to section

• Clarified the semantics of jitter and removed ambuiguities in the description of the Periodic Event

• Added AUTOSAR constraints in order to ensure specification of cpnsistent Execution Order

• Added capability to specify logical successor relationships between runnable entities and groups of

functions from "ARTE" to "TIMEX" in

order to be consistend with the AUTOSAR standard definitions. • Clarified the use of event types in the various timing views defined in the

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

• Changed the prefix of timing

2014-03-31 4.1.3

2013-10-31 4.1.2

2 of 219

AUTOSAR Release Management

AUTOSAR Release Management

• Applied editorial changes in order to

comprehensibility of the contents of

[TDEventTrigger](#page-56-0) and extended [TDEventSwcInternalBehav](#page-58-0)[iorTypeEnum](#page-58-0) to indicate variable

• Extended the capability of [Synchro](#page-115-0)[nizationTimingConstraint](#page-115-0) to reference timing description events

[ExecutionOrderConstraint](#page-125-0) to specify hierarchical and repetitive

timing description events in existing timing models and to support reuse

access of runnable entities

• Revised and extended the

execution order constraints • Added the capability to specify blueprints of [VfbTiming](#page-24-0)s • Added capabilities to reference

of timing models, as well as AUTOSAR methodology

[AgeConstraint](#page-114-0) and

language for

and [SwcTiming](#page-25-0)

• Improved

• Added new timing constraint types

[ExecutionTimeConstraint](#page-137-0) • Added occurrence expression

[TimingDescriptionEvent](#page-48-0)s

[TDEventModeDeclaration](#page-54-0),

• Dropped InstanceRefs and

[OffsetTimingConstraint](#page-122-0) • Parameterize the observable event 'FlexRayClusterCycleStart' by defining the cycle repetition

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[sitionInstanceRef](#page-189-0) • Restricted the semantics of

[BurstPatternEventTriggering](#page-104-0)

replaced with [ComponentInCompo-](#page-189-0)

[ExecutionOrderConstraint](#page-125-0) and

improve readability and

• Added VFB event type

the document

capabilities of

2013-03-15 4.1.1

2011-12-22 4.0.3

2011-04-15 4.0.2

3 of 219

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

2009-12-18 4.0.1

4 of 219

AUTOSAR Release Management

5 of 219

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

6 of 219

writing from the publisher.

[1 Introduction](#page-10-0) 11

[2 Timing Extensions Overview](#page-16-0) 17

[3 Timing Views](#page-20-0) 21

[4 Timing Extensions Fundamentals](#page-30-0) 31

[5 Timing Description Events](#page-48-1) 49

[6 Timing Description Event Chains](#page-84-0) 85

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[6.1 Approach](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [6.1.1 Decomposition](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [6.1.2 Composition](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 88

[5.1 Timing Events Related to the VFB](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [5.2 Timing Events Related to SwcInternalBehavior](#page-56-1) . . . . . . . . . . . . . 57 [5.3 Timing Events Related to Bus Communication](#page-59-0) . . . . . . . . . . . . . . 60 [5.4 Timing Events Related to the BSW](#page-67-0) . . . . . . . . . . . . . . . . . . . . 68 [5.5 Complex Timing Event](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [5.6 Occurrence Expression Language for Timing Events](#page-72-0) . . . . . . . . . . 73 [5.6.1 Specifying an Occurrence Expression](#page-73-0) . . . . . . . . . . . . . 74 [5.6.2 Occurrence Expression Language Syntax](#page-80-0) . . . . . . . . . . . 81 [5.6.3 Interpreting an Occurrence Expression](#page-81-0) . . . . . . . . . . . . 82 [5.6.3.1 Interpreting a Content Filter](#page-81-1) . . . . . . . . . . . . . . 82 [5.6.3.2 Interpreting a Complex Event](#page-82-0) . . . . . . . . . . . . . 83

[4.1 Formal Specification of Timing Behavior](#page-30-1) . . . . . . . . . . . . . . . . . 31 [4.2 Timing Extensions and Blueprints](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32 [4.3 Traceability of Constraints](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [4.4 Specifying Time Sets](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [4.4.1 Example](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [4.5 Conditional Timing](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[3.1 Timing in Different Phases of the AUTOSAR Methodology](#page-21-0) . . . . . . . 22 [3.2 VfbTiming](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.3 SwcTiming](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.4 SystemTiming](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [3.5 BswModuleTiming](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.6 EcuTiming](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[1.1 Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.2 Abbreviations](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.3 Glossary of terms](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.4 Template implications](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.5 Scope](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.6 Document conventions](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [1.7 Requirements Traceability](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Table of Contents**

7 of 219

[6.2 Patterns](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [6.2.1 Sequence](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [6.2.2 Fork](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [6.2.3 Join](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [6.2.4 Alternative](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [6.2.5 Cycle](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92

[7 Timing Constraints](#page-92-0) 93

[8 Application Notes](#page-138-0) 139

[8.1 Component integration](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [8.1.1 VFB view](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [8.1.2 ECU view](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [8.2 Engine control](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [8.2.1 Overview](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [8.2.2 Timing Requirements](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . 149 [8.2.3 Formal description of timing constraints in VFB View](#page-149-0) . . . . . 150 [8.2.3.1 Requirement 1](#page-149-1) . . . . . . . . . . . . . . . . . . . . . 150 [8.2.3.2 Requirement 2](#page-154-0) . . . . . . . . . . . . . . . . . . . . . 155 [8.2.3.3 Requirement 3](#page-157-0) . . . . . . . . . . . . . . . . . . . . . 158 [8.2.4 Formal description of timing constraints in ECU View](#page-160-0) . . . . 161 [8.2.4.1 Requirement 4](#page-161-0) . . . . . . . . . . . . . . . . . . . . . 162 [8.2.5 Formal description of timing constraints in SW-C View](#page-164-0) . . . . 165 [8.2.5.1 Requirement 5](#page-164-1) . . . . . . . . . . . . . . . . . . . . . 165

[8.3 Describing and Constraining Sensor and Actuator Timing](#page-165-0) . . . . . . . 166 [8.3.1 External Event of a Sensor accessed via S/R](#page-166-0) . . . . . . . . . 167 [8.3.2 External Event of an Actuator accessed via S/R](#page-166-1) . . . . . . . 167 [8.3.3 External Event of a Sensor accessed via C/S](#page-167-0) . . . . . . . . . 168 [8.3.4 External Event of an Actuator accessed via C/S](#page-167-1) . . . . . . . 168

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

8 of 219

[7.1 EventTriggeringConstraint](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . 94 [7.1.1 PeriodicEventTriggering](#page-94-0) . . . . . . . . . . . . . . . . . . . . . 95 [7.1.1.1 Examples](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . 97 [7.1.2 SporadicEventTriggering](#page-99-0) . . . . . . . . . . . . . . . . . . . . 100 [7.1.3 ConcretePatternEventTriggering](#page-100-0) . . . . . . . . . . . . . . . . 101 [7.1.4 BurstPatternEventTriggering](#page-104-1) . . . . . . . . . . . . . . . . . . 105 [7.1.5 ArbitraryEventTriggering](#page-107-0) . . . . . . . . . . . . . . . . . . . . . 108 [7.2 LatencyTimingConstraint](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [7.3 AgeConstraint](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [7.4 SynchronizationTimingConstraint](#page-114-1) . . . . . . . . . . . . . . . . . . . . . 115 [7.4.1 SynchronizationTimingConstraint on Event Chains](#page-117-0) . . . . . . 118 [7.4.2 SynchronizationTimingConstraint on Events](#page-119-0) . . . . . . . . . 120 [7.5 OffsetTimingConstraint](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [7.6 ExecutionOrderConstraint](#page-122-1) . . . . . . . . . . . . . . . . . . . . . . . . . 123 [7.6.1 Ordinary Execution Order Constraint](#page-130-0) . . . . . . . . . . . . . . 131 [7.6.2 Hierarchical Execution Order Constraint](#page-131-0) . . . . . . . . . . . . 132 [7.6.3 Repetitive Execution Order Constraint](#page-133-0) . . . . . . . . . . . . . 134 [7.7 ExecutionTimeConstraint](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 137

[8.3.5 Considering hardware I/O latency of EventChains at VFB-level](#page-167-2) 168 [8.3.5.1 Input latency](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . 169 [8.3.5.2 Output latency](#page-168-1) . . . . . . . . . . . . . . . . . . . . . 169 [8.3.6 Constraining Input or Output Latency](#page-168-2) . . . . . . . . . . . . . 169

[A History of Constraints and Specification Items](#page-168-3) 169

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

9 of 219

[A.1 Constraint History of this Document related to AUTOSAR R4.0.1](#page-168-4) . . . 169 [A.1.1 Changed Constraints in R4.0.1](#page-168-5) . . . . . . . . . . . . . . . . . 169 [A.1.2 Added Constraints in R4.0.1](#page-168-6) . . . . . . . . . . . . . . . . . . 169 [A.1.3 Deleted Constraints in R4.0.1](#page-169-0) . . . . . . . . . . . . . . . . . . 170 [A.2 Constraint History of this Document related to AUTOSAR R4.0.2](#page-169-1) . . . 170 [A.2.1 Changed Constraints in R4.0.2](#page-169-2) . . . . . . . . . . . . . . . . . 170 [A.2.2 Added Constraints in R4.0.2](#page-169-3) . . . . . . . . . . . . . . . . . . 170 [A.2.3 Deleted Constraints in R4.0.2](#page-169-4) . . . . . . . . . . . . . . . . . . 170 [A.3 Constraint History of this Document related to AUTOSAR R4.0.3](#page-169-5) . . . 170 [A.3.1 Changed Constraints in R4.0.3](#page-169-6) . . . . . . . . . . . . . . . . . 170 [A.3.2 Added Constraints in R4.0.3](#page-169-7) . . . . . . . . . . . . . . . . . . 170 [A.3.3 Deleted Constraints in R 4.0.3](#page-170-0) . . . . . . . . . . . . . . . . . 171 [A.4 Constraint History of this Document related to AUTOSAR R4.1.1](#page-170-1) . . . 171 [A.4.1 Changed Constraints in R4.1.1](#page-170-2) . . . . . . . . . . . . . . . . . 171 [A.4.2 Added Constraints in R4.1.1](#page-170-3) . . . . . . . . . . . . . . . . . . 171 [A.4.3 Deleted Constraints in R4.1.1](#page-171-0) . . . . . . . . . . . . . . . . . . 172 [A.5 Constraint History of this Document related to AUTOSAR R4.1.2](#page-171-1) . . . 172 [A.5.1 Changed Constraints in R4.1.2](#page-171-2) . . . . . . . . . . . . . . . . . 172 [A.5.2 Added Constraints in R4.1.2](#page-171-3) . . . . . . . . . . . . . . . . . . 172 [A.5.3 Deleted Constraints in R4.1.2](#page-171-4) . . . . . . . . . . . . . . . . . . 172 [A.6 Constraint History of this Document related to AUTOSAR R4.1.3](#page-172-0) . . . 173 [A.6.1 Changed Constraints in R4.1.3](#page-172-1) . . . . . . . . . . . . . . . . . 173 [A.6.2 Added Constraints in R4.1.3](#page-172-2) . . . . . . . . . . . . . . . . . . 173 [A.6.3 Deleted Constraints in R4.1.3](#page-172-3) . . . . . . . . . . . . . . . . . . 173 [A.7 Constraint History of this Document related to AUTOSAR R4.2.1](#page-172-4) . . . 173 [A.7.1 Changed Constraints in R4.2.1](#page-172-5) . . . . . . . . . . . . . . . . . 173 [A.7.2 Added Constraints in R4.2.1](#page-172-6) . . . . . . . . . . . . . . . . . . 173 [A.7.3 Deleted Constraints in R4.2.1](#page-173-0) . . . . . . . . . . . . . . . . . . 174 [A.8 Constraint History of this Document related to AUTOSAR R4.2.2](#page-173-1) . . . 174 [A.8.1 Changed Constraints in R4.2.2](#page-173-2) . . . . . . . . . . . . . . . . . 174 [A.8.2 Added Constraints in R4.2.2](#page-173-3) . . . . . . . . . . . . . . . . . . 174 [A.8.3 Deleted Constraints in R4.2.2](#page-173-4) . . . . . . . . . . . . . . . . . . 174 [A.9 Constraint History of this Document related to AUTOSAR R4.3.0](#page-173-5) . . . 174 [A.9.1 Changed Constraints in R4.3.0](#page-173-6) . . . . . . . . . . . . . . . . . 174 [A.9.2 Added Constraints in R4.3.0](#page-174-0) . . . . . . . . . . . . . . . . . . 175 [A.9.3 Deleted Constraints in R4.3.0](#page-174-1) . . . . . . . . . . . . . . . . . . 175 [A.10 Constraint History of this Document related to AUTOSAR R4.3.1](#page-174-2) . . . 175 [A.10.1 Changed Constraints in R4.3.1](#page-174-3) . . . . . . . . . . . . . . . . . 175 [A.10.2 Added Constraints in R4.3.1](#page-174-4) . . . . . . . . . . . . . . . . . . 175 [A.10.3 Deleted Constraints in R4.3.1](#page-174-5) . . . . . . . . . . . . . . . . . . 175

[A.11 Added Specification Items in R4.0.3](#page-174-6) . . . . . . . . . . . . . . . . . . . 175 [A.12 Added Specification Items in R4.1.1](#page-175-0) . . . . . . . . . . . . . . . . . . . 176 [A.13 Added Specification Items in R4.1.2](#page-176-0) . . . . . . . . . . . . . . . . . . . 177 [A.14 Added Specification Items in R4.1.3](#page-176-1) . . . . . . . . . . . . . . . . . . . 177 [A.15 Added Specification Items in R4.2.1](#page-176-2) . . . . . . . . . . . . . . . . . . . 177 [A.16 Changed Specification Items in R4.2.1](#page-176-3) . . . . . . . . . . . . . . . . . . 177 [A.17 Added Specification Items in R4.2.2](#page-176-4) . . . . . . . . . . . . . . . . . . . 177 [A.18 Changed Specification Items in R4.2.2](#page-176-5) . . . . . . . . . . . . . . . . . . 177 [A.19 Added Specification Items in R4.3.0](#page-176-6) . . . . . . . . . . . . . . . . . . . 177 [A.20 Changed Specification Items in R4.3.0](#page-177-0) . . . . . . . . . . . . . . . . . . 178 [A.21 Added Specification Items in R4.3.1](#page-177-1) . . . . . . . . . . . . . . . . . . . 178 [A.22 Changed Specification Items in R4.3.1](#page-177-2) . . . . . . . . . . . . . . . . . . 178

[B Mentioned Class Tables](#page-177-3) 178

[C Splitable Elements in the Scope of this Document](#page-217-0) 218

[D Variation Points in the Scope of this Document](#page-218-0) 219

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

10 of 219

**Bibliography**

<span id="page-10-3"></span>[1] Methodology

<span id="page-10-5"></span>[3] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-10-6"></span>[4] Standardization Template

<span id="page-10-7"></span>[5] Generic Structure Template

<span id="page-10-0"></span>**1 Introduction**

<span id="page-10-2"></span>**1.2 Abbreviations**

11 of 219

*Abbreviation Meaning* BSW Basic Software

ID Identifier

I/O Input/Output

CAN Controller Area Network CC Communication Controller COM Communication module ECU Electrical Control Unit

ISIGNAL Interaction Layer Signal

PDU Protocol Data Unit RTE Runtime Environment SW-C Software Component

IPDU Interaction Layer Protocol Data Unit

LPDU Data Link Layer Protocol Data Unit

<span id="page-10-1"></span>**1.1 Overview**

AUTOSAR\_TR\_Methodology

<span id="page-10-4"></span>[2] Requirements on Timing Extensions AUTOSAR\_RS\_TimingExtensions

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

This AUTOSAR document contains the specification of the AUTOSAR Timing Extensions. Actually, it has been created as a supplement to the formal definition of the Timing Extensions by means of the AUTOSAR meta-model. In other words, this document in addition to the formal definition provides introductory description and rationale for the part of the AUTOSAR meta-model relevant for the creation of timing models.

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-10-8"></span>[6] Basic Software Module Description Template

TD Timing Description

<span id="page-11-0"></span>**1.3 Glossary of terms**

*Term Definition*

UML Unified Modeling Language VFB Virtual Functional Bus

Jitter For a periodically occurring timing event, the jitter is defined as

Latency The latency of a timing event chain describes the time duration

the corresponding response. Maximum interarrival time Describes the maximum time interval between two consecutive

Minimum interarrival time Describes the minimum time interval between two consecutive

Period Describes the expected time interval between two consecutive

Synchronization Synchronization focuses on the occurrence of different timing

Timing analysis Timing analysis is a method of determining the timing behavior

Timing constraint A timing constraint may have two different interpretation alterna-

event occurrences, neglecting variation (jitter).

standard period.

occurrences.

occurrences.

blocking, etc.

maximum variation).

are defined.

12 of 219

Timing description The timing description of a system, subsystem, software compo-

— AUTOSAR CONFIDENTIAL —

describe their causal relationship. Timing event A timing event is the abstract representation of a specific system

Response End point of an event chain.

Stimulus Start point of an event chain.

the maximum variation of its period with respect to a predefined

between the occurrence of the stimulus and the occurrence of

event occurrences. In the more general case, this attribute is an array of the maximum latency between two, three, four, ... event

event occurrences. In the more general case, this attribute is an array of the minimum latency between two, three, four, ... event

events. Synchronization of timing events means that they must

of the system. This includes consideration of timing relevant system behavior like task preemptions, interrupt handling, resource

tives. On the one hand, it may define a restriction for the timing behavior of the system (e.g. minimum (maximum) latency bound for a certain event sequence). In this case, a timing constraint is a requirement which the system must fulfill. On the other hand, a timing constraint may define a guarantee for the timing behavior of the system. In this case, the system developer guarantees that the system has a certain behavior with respect to timing (e.g. a timing event is guaranteed to occur periodically with a certain

nent or BSW consists of events and event chains. The former one describes events that can be observed and the latter one

behavior – that can be observed at runtime – in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on the system, and the level of abstraction different types of events

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

occur simultaneously within a certain tolerance interval.

tionally dependent timing events. Each event chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically decomposed into an arbitrary number of sub-chains, so called "event chain segments".

ior – represented by the timing event – can be observed. For example the timing event "RunnableEntityStarted" occurs, when the associated [RunnableEntity](#page-203-0) has entered the state "started"

tation activities of the system, whose timing behavior shall be examined. Timing paths can be expressed by event chains.

aspect within the system (e.g. the execution time bounds for a [RunnableEntity](#page-203-0) or the priority of a task). Thus, a property does not represent a constraint for the system, but a somehow gathered (e.g. measured, estimated or determined) or defined

fulfilled to ensure proper operation of the system. Timing require-

glossary entry for timing analysis) with the expected behavior defined by timing constraints (see glossary entry for timing con-

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ments can be expressed by using timing constraints.

Timing event chain A timing event chain describes the causal order for a set of func-

Timing event occurrence A timing event is said to "occur", when a specific system behav-

Timing information Superordinate concept for timing properties and timing con-

Timing path A timing path defines a sequence of communication or compu-

Timing property A timing property defines the state or value of a timing relevant

Timing validation Timing validation compares the result of timing analysis (see

— AUTOSAR CONFIDENTIAL —

attribute of the system. Timing requirement A timing requirement defines a restriction on timing that must be

after its activation.

Timing guarantee see glossary entry for "Timing constraint".

straints.

straints).

13 of 219

<span id="page-13-0"></span>**1.4 Template implications**

separate timing template.

<span id="page-13-1"></span>**1.5 Scope**

methodology as well.

14 of 219

All AUTOSAR templates use a common meta-model which is defined by using the Unified Modeling Language (UML). For the integration of timing information into the AUTOSAR meta-model we have to decide between two viable alternatives: on the one hand the extension of existing templates, and on the other hand the definition of a

Several discussions lead to the decision to explicitly NOT defining a separate timing template. The most valuable advantage of such an approach is addressed by the idea behind the current template composition. They are highly adapted to the AUTOSAR methodology (see [\[1\]](#page-10-3) for more details about the AUTOSAR methodology) and the several templates handle specific process steps in the methodology. Since it is not our scope to provide a proposal for a timing augmented development process, it is as well not in our scope to define an isolated, new process step (e.g. a timing process step). For this reason, our project result has an impact to some of the existing templates. Therefore, the augmentation of the existing templates instead of the creation of a new

timing template reduces dependencies in the meta-model among templates.

sis/validations of those systems once they have build up.

The primary purpose of the timing extensions is to support constructing embedded real-time systems that satisfy given timing requirements and to perform timing analy-

The AUTOSAR Timing Extensions provide a timing model as specification basis for a contract based development process, in which the development is carried out by different organizations in different locations and time frames. The constraints entered in the early phase of the project (when corresponding solutions are not developed yet) shall be seen as extra-functional requirements agreed between the development partners. In such way the timing specification supports a top-down design methodology. However, due to the fact that a pure top-down design is not feasible in most of the cases (e.g. because of legacy code), the timing specification allows the bottom-up design

The resulting overall specification (AUTOSAR Model *and* Timing Extensions) shall enable the analysis of a system's timing behavior and the validation of the analysis results against timing constraints. Thus, timing properties required for the analysis must be contained in the timing augmented system model (such as the priority of a task, the activation behavior of an interrupt, the sender timing of a PDU and frame etc.). Such timing properties can be found all across AUTOSAR. For example the System Template provides means to configure and specify the timing behavior of the communication stack. Furthermore the execution time of executable entities can be specified. In addition, the overall specification must provide means to describe timing constraints. A timing constraint defines a restriction for the timing behavior of the system (e.g. bounding the maximum latency from sensor sampling to actuator access). Timing constraints

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

are added to the system model using the AUTOSAR Timing Extensions. Constraints, together with the result of timing analysis, are considered during the validation of a

Note: The timing specification shall enable the analysis and validation of an AUTOSAR system's timing behavior. However, the specification of analysis and validation **results** (e.g. the maximum resource load of an ECU, etc.) is not addressed in this document.

Technical terms (Meta Class Names) are typeset in monospaced font, e.g.

The following table references the requirements specified in AUTOSAR RS Timing

— AUTOSAR CONFIDENTIAL —

[\[TPS\\_TIMEX\\_00002\]](#page-84-1) [\[TPS\\_TIMEX\\_00003\]](#page-93-1) [\[TPS\\_TIMEX\\_00004\]](#page-109-1) [\[TPS\\_TIMEX\\_00005\]](#page-113-0) [\[TPS\\_TIMEX\\_00006\]](#page-114-2) [\[TPS\\_TIMEX\\_00007\]](#page-122-2) [\[TPS\\_TIMEX\\_00008\]](#page-136-1) [\[TPS\\_TIMEX\\_00010\]](#page-94-1) [\[TPS\\_TIMEX\\_00011\]](#page-99-1) [\[TPS\\_TIMEX\\_00012\]](#page-100-1) [\[TPS\\_TIMEX\\_00013\]](#page-104-2) [\[TPS\\_TIMEX\\_00014\]](#page-107-1) [\[TPS\\_TIMEX\\_00015\]](#page-121-1) [\[TPS\\_TIMEX\\_00016\]](#page-49-1) [\[TPS\\_TIMEX\\_00017\]](#page-51-0) [\[TPS\\_TIMEX\\_00018\]](#page-52-0) [\[TPS\\_TIMEX\\_00019\]](#page-53-0) [\[TPS\\_TIMEX\\_00020\]](#page-57-0) [\[TPS\\_TIMEX\\_00021\]](#page-59-1) [\[TPS\\_TIMEX\\_00022\]](#page-60-0) [\[TPS\\_TIMEX\\_00023\]](#page-61-0) [\[TPS\\_TIMEX\\_00024\]](#page-62-0) [\[TPS\\_TIMEX\\_00025\]](#page-66-0)

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Extensions [\[2\]](#page-10-4) and denotes how each of them are satisfied by the meta-model.

**Requirement Description Satisfied by**

<span id="page-14-2"></span>**[RS\_TIMEX\_00001]** Timing properties [\[TPS\\_TIMEX\\_00001\]](#page-48-2)

system's timing behavior, when a nominal/actual value comparison is performed.

<span id="page-14-0"></span>**1.6 Document conventions**

<span id="page-14-1"></span>**1.7 Requirements Traceability**

[FrameTriggering](#page-196-0).

15 of 219

[\[TPS\\_TIMEX\\_00026\]](#page-66-1) [\[TPS\\_TIMEX\\_00027\]](#page-71-1) [\[TPS\\_TIMEX\\_00028\]](#page-67-1) [\[TPS\\_TIMEX\\_00029\]](#page-68-0) [\[TPS\\_TIMEX\\_00030\]](#page-69-0) [\[TPS\\_TIMEX\\_00031\]](#page-70-0) [\[TPS\\_TIMEX\\_00032\]](#page-23-0) [\[TPS\\_TIMEX\\_00033\]](#page-24-2) [\[TPS\\_TIMEX\\_00034\]](#page-26-0) [\[TPS\\_TIMEX\\_00035\]](#page-27-1) [\[TPS\\_TIMEX\\_00036\]](#page-29-0) [\[TPS\\_TIMEX\\_00038\]](#page-128-0) [\[TPS\\_TIMEX\\_00039\]](#page-55-0) [\[TPS\\_TIMEX\\_00041\]](#page-128-1) [\[TPS\\_TIMEX\\_00042\]](#page-49-2) [\[TPS\\_TIMEX\\_00043\]](#page-50-0) [\[TPS\\_TIMEX\\_00044\]](#page-56-2) [\[TPS\\_TIMEX\\_00045\]](#page-59-2) [\[TPS\\_TIMEX\\_00046\]](#page-128-2) [\[TPS\\_TIMEX\\_00047\]](#page-128-3) [\[TPS\\_TIMEX\\_00048\]](#page-128-4) [\[TPS\\_TIMEX\\_00052\]](#page-64-0)

[\[TPS\\_TIMEX\\_00004\]](#page-109-1) [\[TPS\\_TIMEX\\_00006\]](#page-114-2) [\[TPS\\_TIMEX\\_00007\]](#page-122-2) [\[TPS\\_TIMEX\\_00010\]](#page-94-1) [\[TPS\\_TIMEX\\_00011\]](#page-99-1) [\[TPS\\_TIMEX\\_00012\]](#page-100-1) [\[TPS\\_TIMEX\\_00013\]](#page-104-2) [\[TPS\\_TIMEX\\_00014\]](#page-107-1) [\[TPS\\_TIMEX\\_00015\]](#page-121-1) [\[TPS\\_TIMEX\\_00038\]](#page-128-0) [\[TPS\\_TIMEX\\_00041\]](#page-128-1) [\[TPS\\_TIMEX\\_00046\]](#page-128-2) [\[TPS\\_TIMEX\\_00047\]](#page-128-3) [\[TPS\\_TIMEX\\_00048\]](#page-128-4)

[\[TPS\\_TIMEX\\_00009\]](#page-30-2)

[\[TPS\\_TIMEX\\_00003\]](#page-93-1) [\[TPS\\_TIMEX\\_00010\]](#page-94-1) [\[TPS\\_TIMEX\\_00011\]](#page-99-1) [\[TPS\\_TIMEX\\_00012\]](#page-100-1) [\[TPS\\_TIMEX\\_00013\]](#page-104-2) [\[TPS\\_TIMEX\\_00014\]](#page-107-1)

[\[TPS\\_TIMEX\\_00006\]](#page-114-2)

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-15-3"></span>**[RS\_TIMEX\_00002]** Timing constraints [\[TPS\\_TIMEX\\_00003\]](#page-93-1)

<span id="page-15-2"></span><span id="page-15-1"></span>**[RS\_TIMEX\_00004]** Event chains [\[TPS\\_TIMEX\\_00002\]](#page-84-1) **[RS\_TIMEX\_00005]** Structure of event chains [\[TPS\\_TIMEX\\_00002\]](#page-84-1)

— AUTOSAR CONFIDENTIAL —

<span id="page-15-0"></span>**[RS\_TIMEX\_00003]** Optionality of timing

constraints

<span id="page-15-4"></span>**[RS\_TIMEX\_00006]** Triggering behavior of event chains

<span id="page-15-5"></span>**[RS\_TIMEX\_00007]** Synchronization of event chains

16 of 219

[\[TPS\\_TIMEX\\_00003\]](#page-93-1) [\[TPS\\_TIMEX\\_00006\]](#page-114-2) [\[TPS\\_TIMEX\\_00010\]](#page-94-1) [\[TPS\\_TIMEX\\_00011\]](#page-99-1) [\[TPS\\_TIMEX\\_00012\]](#page-100-1) [\[TPS\\_TIMEX\\_00013\]](#page-104-2) [\[TPS\\_TIMEX\\_00014\]](#page-107-1) [\[TPS\\_TIMEX\\_00015\]](#page-121-1)

[\[TPS\\_TIMEX\\_00002\]](#page-84-1) [\[TPS\\_TIMEX\\_00005\]](#page-113-0)

[\[TPS\\_TIMEX\\_00037\]](#page-32-1)

[\[TPS\\_TIMEX\\_00050\]](#page-42-1) [\[TPS\\_TIMEX\\_00051\]](#page-42-2)

[\[TPS\\_TIMEX\\_00008\]](#page-136-1)

[\[TPS\\_TIMEX\\_00007\]](#page-122-2) [\[TPS\\_TIMEX\\_00038\]](#page-128-0) [\[TPS\\_TIMEX\\_00041\]](#page-128-1) [\[TPS\\_TIMEX\\_00046\]](#page-128-2) [\[TPS\\_TIMEX\\_00047\]](#page-128-3) [\[TPS\\_TIMEX\\_00048\]](#page-128-4)

[\[TPS\\_TIMEX\\_00004\]](#page-109-1) [\[TPS\\_TIMEX\\_00010\]](#page-94-1)

[\[TPS\\_TIMEX\\_00040\]](#page-31-1)

[\[TPS\\_TIMEX\\_00006\]](#page-114-2)

[\[TPS\\_TIMEX\\_00039\]](#page-55-0)

[\[TPS\\_TIMEX\\_00020\]](#page-57-0) [\[TPS\\_TIMEX\\_00042\]](#page-49-2) [\[TPS\\_TIMEX\\_00043\]](#page-50-0) [\[TPS\\_TIMEX\\_00044\]](#page-56-2) [\[TPS\\_TIMEX\\_00045\]](#page-59-2)

[\[TPS\\_TIMEX\\_00020\]](#page-57-0) [\[TPS\\_TIMEX\\_00044\]](#page-56-2)

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Table 1.1: RequirementsTracing**

The AUTOSAR Timing Extensions provide some basic means to describe and specify timing information: Timing descriptions, expressed by *events* and *event chains*, and *timing constraints* that are imposed on these events and event chains. Both means,

— AUTOSAR CONFIDENTIAL —

<span id="page-16-8"></span>**[RS\_TIMEX\_00008]** Multiple asynchronous time bases

<span id="page-16-7"></span>**[RS\_TIMEX\_00009]** Loop-back signal flow in

<span id="page-16-2"></span>**[RS\_TIMEX\_00010]** Validity of timing properties

<span id="page-16-13"></span>**[RS\_TIMEX\_00013]** Specification of timing

<span id="page-16-12"></span>**[RS\_TIMEX\_00014]** Sequence of execution of

<span id="page-16-9"></span>**[RS\_TIMEX\_00015]** Timing-requirements of

<span id="page-16-1"></span>**[RS\_TIMEX\_00016]** Some elements of the Timing

<span id="page-16-11"></span>**[RS\_TIMEX\_00017]** Synchronization constraint on events

<span id="page-16-5"></span>**[RS\_TIMEX\_00018]** Predefined events for port

<span id="page-16-4"></span>**[RS\_TIMEX\_00019]** AUTOSAR Methodology support

<span id="page-16-6"></span>**[RS\_TIMEX\_00020]** Support for events indicating

<span id="page-16-0"></span>**2 Timing Extensions Overview**

17 of 219

sender-receiver communication

and constraints

resources for software-component

runnable entities

SW-Components

Extensions shall be blueprintable

interfaces at VFB level

variable accesses

description

<span id="page-16-3"></span>**[RS\_TIMEX\_00011]** Mode dependency [\[TPS\\_TIMEX\\_00049\]](#page-42-0)

<span id="page-16-10"></span>**[RS\_TIMEX\_00012]** Sensor/actuator delay [\[TPS\\_TIMEX\\_00004\]](#page-109-1)

timing descriptions and timing constraints, are organized in *timing views* for specific purposes. By and large, the purpose of the Timing Extensions are two folded: The first purpose is to provide timing requirements that guide the construction of systems which eventually shall satisfy those timing requirements. And the second purpose is to provide sufficient timing information to analyze and validate the temporal behavior of a

**Events.** Events refer to locations in systems at which the *occurrences* of events are observed. The AUTOSAR Specification of Timing Extensions defines a set of predefined event types for such *observable locations*. Those event types are used in different *timing views* and each of these timing views correspond to one of the AUTOSAR views: *VFB Timing* and Virtual Function Bus VFB View; *SW-C Timing* and Software Component View; *System Timing* and System View; *BSW Module Timing* and Basic Software

In particular, one uses these events to specify the reading and writing of data from and to specific ports of software components, calling of services and receiving their responses (VFB, SW-C, System and ECU Timing); sending and receiving data via networks and through communication stacks (System and ECU Timing); activating, starting and terminating executable entities (SW-C Timing and Basic SW Module Timing); and last but not least calling basic software services and receiving their responses

**Event Chains.** Event chains specify a causal relationship between events and their temporal occurrences. The notion of event chain enables one to specify the relationship between two events, for example when an event A occurs then the event B occurs, or in other words, the event B occurs if and only if the event A occurred before. In the context of an event chain the event A plays the role of the *stimulus* and the event B plays the role of the *response*. Event chains can be composed of existing event chains and decomposed into further event chains — in both cases the event chains play the

**Timing Constraints imposed on Events.** The notion of Event is used to describe that in a system specific events occur and also at which locations in this system the occurrences are observed. In addition, an Event Triggering Constraint imposes a constraint on the occurrences of an event, which means that the event triggering constraint specifies the way an event occurs in the temporal space. The AUTOSAR Specification of Timing Extensions provides means to specify periodic and sporadic event occurrences, as well as event occurrences that follow a specific pattern (burst, concrete,

**Timing Constraints imposed on Event Chains.** Like event triggering constraints impose timing constraints on events and their occurrences; the latency and synchronization timing constraints impose constraints on event chains. In the former case, a constraint is used to specify a reaction and age, for example if a stimulus event occurs then the corresponding response event shall occur not later than a given amount of time. And in the latter case, the constraint is used to specify that stimuli or response

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Module View; as well as *ECU Timing* and ECU View.

(ECU Timing and Basic SW Module Timing).

role of *event chain segments*.

and arbitrary pattern).

18 of 219

system.

MultilanguageReferrable Identifiable + category :CategoryString [0..1] + uuid :String [0..1]

events must occur within a given time interval (tolerance) to be said to occur simulta-

**Additional Timing Constraints.** In addition to the timing constraints that are imposed on events and event chains, the AUTOSAR Timing Extensions provide timing constraints which are imposed on *Executable Entities*, namely the *Execution Order Con-*

The concepts sketches so far are represented by the metamodel shown in Figure [2.1.](#page-18-0)

+timingRequirement

+timingDescription

+timingGuarantee

«atpVariation,atpSplitable» 0..\*

«atpVariation,atpSplitable» 0..\*

«atpVariation,atpSplitable» 0..\*

TimingConstraint

AtpStructureElement System

InternalBehavior SwcInternalBehavior

**Figure 2.1: Overview of the Timing Extensions including Timing Descriptions, Timing**

— AUTOSAR CONFIDENTIAL —

+component 1 +behavior 0..1 +system 1 +behavior 1

InternalBehavior BswInternalBehavior

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

EcuTiming

MultilanguageReferrable Traceable

EcucValueCollection

+ecuConfiguration 1

SwcTiming SystemTiming BswModuleTiming

And every part is described in the subsequent chapters and sections.

TimingExtension TimingDescription

«atpVariation» Tags: vh.latestBindingTime = postBuild

neous and synchronous respectively.

*straint* and *Execution Time Constraint*.

AtpBlueprint AtpBlueprintable AtpType

<span id="page-18-0"></span>SwComponentType

**Constraints, and Timing Views.**

19 of 219

AtpBlueprint AtpBlueprintable VfbTiming

PackageableElement ARElement

*Class* **TimingExtension (abstract)**

<span id="page-19-1"></span>timingCon dition

<span id="page-19-2"></span>timingDesc ription

<span id="page-19-3"></span>timingGuar antee

<span id="page-19-4"></span>timingReq uirement

20 of 219

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

[TimingDescripti](#page-20-1)

[TimingConstrain](#page-20-2)

[TimingConstrain](#page-20-2)

[on](#page-20-1)

[t](#page-20-2)

[t](#page-20-2)

*Note* The abstract parent class of the different template specific timing extensions.

*Base* [ARElement,](#page-177-4) ARObject, CollectableElement, Identifiable, MultilanguageReferrable,

can be used to specify the timing behavior, are restricted.

<span id="page-19-0"></span>Depending on the specific timing extension (VfbTiming, SwcTiming, SystemTiming, BswModuleTiming, EcuTiming) the timing descriptions and timing constraints, that

[TimingCondition](#page-43-0) \* aggr The timing condition specifies a specific condition.

Point.shortLabel

timing specification.

"atpVariation".

Point.shortLabel

guarantee.

"atpVariation".

Point.shortLabel

requirement.

"atpVariation".

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

In order to support different timing description variants within a timing specification, the aggregation is marked with the stereotype

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

timing specification in the role of a timing

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

timing specification in the role of a timing

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

vh.latestBindingTime=postBuild

In order to support different timing constraint variants within a timing specification, the aggregation is marked with the stereotype

vh.latestBindingTime=postBuild

\* aggr The timing constraints that belong to a specific

In order to support different timing constraint variants within a timing specification, the aggregation is marked with the stereotype

vh.latestBindingTime=postBuild

\* aggr The timing constraints that belong to a specific

vh.latestBindingTime=postBuild

\* aggr The timing descriptions that belong to a specific

references referred from within a timing condition

**Tags:** atp.Splitkey=shortName, variation

0..1 aggr The timing resource contains all instance

formula of a timing view.

**Stereotypes:** atpSplitable

Point.shortLabel

<span id="page-20-1"></span>**Table 2.1: TimingExtension**

*Note* The abstract parent class of the model elements that are used to define the scope of

<span id="page-20-2"></span>**Table 2.2: TimingDescription**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [Traceable](#page-216-0)

*Note* The abstract parent class of different timing constraints supported by the Timing

A concrete timing constraint is used to bound the timing behavior of the model

[TimingCondition](#page-43-0) 0..1 ref A timing condition the timing constraint depends

**Table 2.3: TimingConstraint**

The AUTOSAR Timing Extensions define five distinct timing views. Each of these views is associated with one of the AUTOSAR views, namely Virtual Function Bus-, Software Component-, System-, Basic Software Module- and ECU view. Figure [2.1](#page-18-0) provides an overview of the AUTOSAR Timing Extensions and its basic elements including the

— AUTOSAR CONFIDENTIAL —

timing constraint holds.

on. In other words it specifies the condition the

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Attribute Type Mul. Kind Note*

[TimingExtensio](#page-44-0) [nResource](#page-44-0)

*Class* **TimingDescription (abstract)**

a timing constraint.

*Class* **TimingConstraint (abstract)**

elements in its scope.

**Tags:** xml.sequenceOffset=20

*Attribute Type Mul. Kind Note*

extension.

timingCon dition

timing views.

21 of 219

<span id="page-20-0"></span>**3 Timing Views**

**Tags:** xml.sequenceOffset=10

*Attribute Type Mul. Kind Note* – – – – –

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

<span id="page-20-3"></span>timingReso urce

This chapter outlines the timing views that are used in the different phases of the

The AUTOSAR methodology (see [\[1\]](#page-10-3) for a general introduction) provides several welldefined process steps, and furthermore artifacts that are provided or needed by these steps. Figure [3.1](#page-22-1) provides a simplified view of the AUTOSAR methodology, focusing on the process phases which are of interest for the use of the timing extensions. These

**VfbTiming** This view deals with timing information related to the interaction of [SwCom-](#page-209-0)

**SwcTiming** This view deals with timing information related to the [SwcInternalBe-](#page-210-0)

**SystemTiming** This view deals with timing information related to a [System](#page-214-0), utilizing information about topology, software deployment, and signal mapping.

**BswModuleTiming** This view deals with timing information related to the [BswInter-](#page-180-0)

**EcuTiming** This view deals with timing information related to the [EcucValueCol](#page-194-0)[lection](#page-194-0), particularly with the [EcucModuleConfigurationValues](#page-193-0).

For each of these views a special focus of timing specification can be applied, depending on the availability of necessary information, the role a certain artifact is playing and

The following sections give a detailed overview of every timing view and their relevance for timing specification. For each view it is explained what kind of timing description and timing constraints can be applied and to which AUTOSAR specification documents

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-21-0"></span>**3.1 Timing in Different Phases of the AUTOSAR Methodology**

AUTOSAR methodology in order to create appropriate timing models.

represented steps and artifacts are grouped by boundaries in five views:

[nalBehavior](#page-180-0) of a single [BswModuleDescription](#page-184-0).

the development phase, which is associated with the view.

[ponentType](#page-209-0)s at VFB level.

these can be attached to.

22 of 219

[havior](#page-210-0) of [AtomicSwComponentType](#page-178-0)s.

<span id="page-22-1"></span>**Figure 3.1: Overview of the AUTOSAR methodology and timing specification**

AUTOSAR defines the *Virtual Functional Bus* [\[3\]](#page-10-5) as a composition of [SwComponent-](#page-208-0)[Prototype](#page-208-0)s at a logical level, regardless of their physical distribution. On this logical level a special view can be applied for timing specification. This section describes what kind of timing specification can be applied at VFB level for a system or sub-system. Typically, end-to-end timing constraints, including (physical) sensors and actuators, shall

Neglecting the physical distribution means that the [VfbTiming](#page-24-0) view does not deal with the question, in which system context the prototype of a [CompositionSwCom](#page-190-0)[ponentType](#page-190-0) shall be implemented. An additional restriction of the [VfbTiming](#page-24-0) view raises due to the black box treatment of software components. The [SwcInternal-](#page-210-0)[Behavior](#page-210-0) of [AtomicSwComponentType](#page-178-0)s is not considered. For these mentioned restrictions (irrelevance of the physical distribution, black box view), [TimingDescrip](#page-20-1)[tion](#page-20-1)s at VFB level should only refer to [SwComponentType](#page-209-0)s, [PortPrototype](#page-199-0)s and

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

be captured in this view, allowing an early formalization of those constraints.

their connections, but not the [InternalBehavior](#page-197-0).

<span id="page-22-0"></span>**3.2 VfbTiming**

23 of 219

**Figure 3.2: Example: Data flow in the scope of the VfbTiming view**

The [VfbTiming](#page-24-0) view is applicable for different system granularities. The smallest granularity is the investigation of a single [SwComponentType](#page-209-0) without any contextual embedding. Here, a timing description can only refer to relations between a compo-

<span id="page-23-1"></span>**Figure 3.3: Example: Latency requirement**

As an example, consider the timing constraint illustrated in Figure [3.3:](#page-23-1) "From the point in time, where the value *in* is received by the Software Component named *SW-C*, until the point in time, where the newly calculated value *out* is sent, there shall be a maximum latency of 2 ms". This would be attached to the timing description that refers

In case of a [CompositionSwComponentType](#page-190-0) that itself contains other SwComponent Prototypes, the timing interrelation between different components, e.g. from one component's [PPortPrototype](#page-199-1) to another component's [RPortPrototype](#page-200-0),

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

to an [AtomicSwComponentType](#page-178-0) *SW-C* (see Figure [3.1\)](#page-22-1).

<span id="page-23-0"></span>could be of interest.

24 of 219

nent's [RPortPrototype](#page-200-0)s and the same component's [PPortPrototype](#page-199-1)s.

**[TPS\_TIMEX\_00032] Purpose of [VfbTiming](#page-24-0)** d The element [VfbTiming](#page-24-0) aggregates all timing information, timing descriptions and timing constraints, that is related to the

*Note* A model element used to define timing descriptions and constraints at VFB level.

to events which are derived from the class TDEventVfb.

*Base* [ARElement,](#page-177-4) ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

**Tags:** atp.recommendedPackage=TimingExtensions

<span id="page-24-0"></span>TimingDescriptions aggregated by VfbTiming are restricted to event chains referring

Identifiable, MultilanguageReferrable, PackageableElement, Referrable, [Timing](#page-19-0)

**Table 3.1: VfbTiming**

In contrast to the [VfbTiming](#page-24-0) view, a specification engineer might especially be interested in the [SwcInternalBehavior](#page-210-0) of [AtomicSwComponentType](#page-178-0)s that are represented as black boxes at VFB level. The [SwcInternalBehavior](#page-210-0) specifies a component's behavioral decomposition into runnable entities, which are executed at runtime. Thus, in [SwcTiming](#page-25-0) view, a timing description is attached to the [SwcInternalBe](#page-210-0)[havior](#page-210-0) of a [SwComponentType](#page-209-0) (see Figure [3.1\)](#page-22-1). It can refer to the activation, start,

<span id="page-24-2"></span>**Figure 3.4: Example: Data flow in the scope of the SW-C Timing view**

— AUTOSAR CONFIDENTIAL —

and termination (see section [5.2\)](#page-56-1) of the execution of a [RunnableEntity](#page-203-0).

1 ref This defines the scope of a VfbTiming. All

must be defined within this scope.

corresponding timing descriptions and constraints

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

VFB View. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

[Extension](#page-19-0)

component [SwComponentT](#page-209-0) [ype](#page-209-0)

<span id="page-24-1"></span>**3.3 SwcTiming**

25 of 219

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Class* **VfbTiming**

**[TPS\_TIMEX\_00033] Purpose of [SwcTiming](#page-25-0)** d The element [SwcTiming](#page-25-0) aggregates all timing information, timing descriptions and timing constraints, that is related to the

*Note* The SwcTiming is used to describe the timing of an atomic software component.

*Base* [ARElement,](#page-177-4) ARObject, CollectableElement, Identifiable, MultilanguageReferrable,

**Table 3.2: SwcTiming**

At system level a special prototype of a [CompositionSwComponentType](#page-190-0)—the [RootSwCompositionPrototype](#page-202-0)—is instantiated. This prototype, the chosen hardware topology and other artifacts are used as input to the task dealing with the deployment of software components onto ECUs in order to configure the system. The main configuration result is the mapping of software components to ECUs and in further steps the resulting communication matrix is created. This information is aggregated in

The [SystemTiming](#page-26-1) view is used to provide timing informations at system level. As an extension, it can be attached to a [System](#page-214-0). As the [System](#page-214-0) description aggregates all the information about [SwComponentType](#page-209-0)s and their corresponding [SwcInter](#page-210-0)[nalBehavior](#page-210-0), it is possible to use the same concepts that are available in the views [VfbTiming](#page-24-0) and [SwcTiming](#page-25-0) also in this timing view. The difference is the specific system context that defines the validity of timing informations at system level. Without knowledge of the mapping of software components to a target hardware respectively

— AUTOSAR CONFIDENTIAL —

ECU, only a generic platform independent description can be provided.

to events which are derived from the classes TDEventVfb and

**Tags:** atp.recommendedPackage=TimingExtensions

PackageableElement, Referrable, [TimingExtension](#page-19-0)

<span id="page-25-0"></span>TimingDescriptions aggregated by SwcTiming are restricted to event chains referring

0..1 ref This defines the scope of a SwcTiming. All

must be defined within this scope.

ensure backward compatibility.

corresponding timing descriptions and constraints

Note! The reason for the cardinality of 0..1 is to

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Software Component View. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

TDEventSwcInternalBehavior.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Class* **SwcTiming**

behavior [SwcInternalBeh](#page-210-0) [avior](#page-210-0)

<span id="page-25-1"></span>**3.4 SystemTiming**

26 of 219

the [System](#page-214-0) description (see Figure [3.1\)](#page-22-1).

<span id="page-26-2"></span>**Figure 3.5: Example: Data flow in the scope of System Timing view**

In addition, a timing description in system view refers to the concrete communication of software components that only was represented as abstract connectors in [VfbTiming](#page-24-0) view. Due to the software mapping, now communication is either local communication over the RTE (both software components on same ECU) or remote communication over the RTE, through the communication stack of the BSW and a communication bus. A system-specific timing description thus can refer to signals (RTE), I-PDUs (COM)

<span id="page-26-0"></span>**[TPS\_TIMEX\_00034] Purpose of [SystemTiming](#page-26-1)** d The element [SystemTiming](#page-26-1) aggregates all timing information, timing descriptions and timing constraints, that is re-

<span id="page-26-1"></span>VfbTiming) at System level, utilizing information about topology, software deployment,

TimingDescriptions aggregated by SystemTiming are restricted to events which are derived from the class TDEventVfb, TDEventSwcInternalBehavior and TDEventCom.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* A model element used to refine timing descriptions and constraints (from a

*Base* [ARElement,](#page-177-4) ARObject, CollectableElement, Identifiable, MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

and signal mapping described in the System Template.

**Tags:** atp.recommendedPackage=TimingExtensions

PackageableElement, Referrable, [TimingExtension](#page-19-0)

and frames (communication driver and bus).

lated to the System View. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

*Class* **SystemTiming**

27 of 219

corresponding timing descriptions and constraints

must be defined within this scope.

*Attribute Type Mul. Kind Note*

<span id="page-27-0"></span>**3.5 BswModuleTiming**

28 of 219

system [System](#page-214-0) 1 ref This defines the scope of a SystemTiming. All

**Table 3.3: SystemTiming**

According to Figure [3.1,](#page-22-1) a [BswModuleDescription](#page-184-0) is generated for each BSW module as part of the ECU configuration phase. For every module its internals, the [BswIn](#page-180-0)[ternalBehavior](#page-180-0), must be defined, i.e. structuring any [BswModuleEntity](#page-187-0). Similar to the timing view on the [SwcInternalBehavior](#page-210-0) of an [AtomicSwComponentType](#page-178-0) as described in section [3.3,](#page-24-1) the BSW module timing view focuses on the activation, start and end of the execution of any [BswModuleEntity](#page-187-0). The timing description for

**Figure 3.6: Example: Data flowin scope of BSW Module Timing view**

<span id="page-27-1"></span>**[TPS\_TIMEX\_00035] Purpose of [BswModuleTiming](#page-28-1)** d The element [BswModule-](#page-28-1)[Timing](#page-28-1) aggregates all timing information, timing descriptions and timing constraints,

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

that is related to the Basic Software Module View. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

each module can be attached to the [BswModuleDescription](#page-184-0).

*Class* **BswModuleTiming**

behavior [BswInternalBeh](#page-180-0) [avior](#page-180-0)

<span id="page-28-0"></span>**3.6 EcuTiming**

29 of 219

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

separate timing can be specified.

BswInternalBehavior.

*Attribute Type Mul. Kind Note*

tion, this artifact is filled amongst others with ...

*Note* A model element used to define timing descriptions and constraints for the

**Tags:** atp.recommendedPackage=TimingExtensions

PackageableElement, Referrable, [TimingExtension](#page-19-0)

system description for the respective ECU is extracted.

<span id="page-28-1"></span>BswInternalBehavior of one BSW Module. Thereby, for each BswInternalBehavior a

TimingDescriptions aggregated by BswModuleTiming are restricted to event chains referring to events which are derived from the class TDEventBswInternalBehavior.

1 ref This defines the scope of a BswModuleTiming. All

must be defined within this scope.

corresponding timing descriptions and constraints

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

A constraint defined at this level holds true for all Implementations of that

*Base* [ARElement,](#page-177-4) ARObject, CollectableElement, Identifiable, MultilanguageReferrable,

**Table 3.4: BswModuleTiming**

A result of the ECU configuration phase is the complete [EcucValueCollection](#page-194-0) representing the ECU's configuration description (see Figure [3.1\)](#page-22-1). During ECU configura-

• ... the ECU Extract of System Configuration, where the needed part of the overall

• ... references to information about all BSW modules present on the ECU. Such BSW modules are described by [BswModuleDescription](#page-184-0)s, providing for in-

stance information about the interfaces that the modules offer or require.

— AUTOSAR CONFIDENTIAL —

... check this list and validate against current state of AUTOSAR methodology.

**Figure 3.7: An example of data flow, whose timing behavior is in scope of ECU view**

In this view, timing can reference all the ECU-relevant information: The deployed software component instances, the ECU related interactions including bus communication, Basic Software, etc. In other words, the [EcuTiming](#page-29-1) has the same expressivity as the System Timing view but only focusing on one specific ECU in the system's topology. In addition, the entire BSW can be considered during timing modeling, because the complete composition and internal structure of the BSW modules are known. The internals of BSW modules and the inter-relations between BS modules are of interest in

**[TPS\_TIMEX\_00036] Purpose of [EcuTiming](#page-29-1)** d The element [EcuTiming](#page-29-1) aggregates all timing information, timing descriptions and timing constraints, that is related to the

*Note* A model element used to define timing descriptions and constraints within the scope

*Base* [ARElement,](#page-177-4) ARObject, CollectableElement, Identifiable, MultilanguageReferrable,

**Table 3.5: EcuTiming**

— AUTOSAR CONFIDENTIAL —

TimingDescriptions aggregated by EcuTiming are allowed to use all events derived

1 ref This defines the scope of an EcuTiming. All

must be defined within this scope.

corresponding timing descriptions and constraints

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-29-0"></span>this timing view. The information is attached to the [EcucValueCollection](#page-194-0).

*Package* M2::AUTOSARTemplates::CommonStructure::Timing

from the class TimingDescriptionEvent.

**Tags:** atp.recommendedPackage=TimingExtensions

PackageableElement, Referrable, [TimingExtension](#page-19-0)

<span id="page-29-1"></span>of one ECU configuration.

*Attribute Type Mul. Kind Note*

[EcucValueColle](#page-194-0)

[ction](#page-194-0)

ECU View. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

*Class* **EcuTiming**

ecuConfig uration

30 of 219

<span id="page-30-0"></span>**4 Timing Extensions Fundamentals**

<span id="page-30-1"></span>**4.1 Formal Specification of Timing Behavior**

timing events are defined and linked to the different views.

following sections, are based upon.

at a certain point in time.

component instance "SWC3".

[scriptionEventChain](#page-85-0)s.

31 of 219

This section explains the fundamentals that the timing extensions, described in the

Compared to the specification of a system's functional behavior, the specification of its timing behavior requires additional information to be captured. Not only the eventual occurrence of events but also their exact timing or the concurrency of various events become important. Therefore, in the specification of timing extensions for AUTOSAR, the *event* is the basic entity. This event is used to refer to an observable behavior within a system (e.g. the activation of a [RunnableEntity](#page-203-0), the transmission of a frame etc.)

Having to deal with different abstraction levels and views (see chapter [3\)](#page-20-0), and in order to avoid semantic confusion with existing concepts, a new abstract type [TimingDe](#page-48-0)[scriptionEvent](#page-48-0) (see section [5\)](#page-48-1) is introduced as a formal basis for the timing extensions. Depending on the model entity and the associated observable behavior, specific

For the analysis of a system's timing behavior usually not only single events but also the correlation of different events is of fundamental importance. To relate timing events to each other, a further concept called [TimingDescriptionEventChain](#page-85-0) (see section [6\)](#page-84-0) is introduced. Hereby, it is important to note that for the events referred to within an event chain a functional dependency is implicitly assumed. This means that an event of a chain somehow causes subsequent chain events. An example for an endto-end event chain with bus communication is depicted in Figure [3.5](#page-26-2) in chapter [3.](#page-20-0) This event chain describes the path from software component instance "SWC1" to software

Based on events and event chains, it is possible to express various specific timing constraints derived from the abstract type [TimingConstraint](#page-20-2). These timing constraints specify the expected timing behavior. As timing constraints shall be valid independently from implementation details, they are also expressed on a abstract level by referencing the above introduced formal basis of [TimingDescriptionEvent](#page-48-0)s and [TimingDe-](#page-85-0)

Thus, by means of events, event chains and timing constraints defined on top of these, a separate central timing specification can be provided, decoupling the expected timing behavior from the actually implemented behavior. This approach supports timing

<span id="page-30-2"></span>**[TPS\_TIMEX\_00009] Optional use of timing extensions** d The elements [TimingExtension](#page-19-0), [TimingDescription](#page-20-1), and [TimingConstraint](#page-20-2) of the timing extensions are derived from the element [ARElement](#page-177-4). This enables one to deliver tim-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

contracts for AUTOSAR systems in a top-down as well as bottom-up approach.

TimingDescription

TimingConstraint::

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TimingConstraint +timingGuarantee

Identifiable Traceable

ing extensions in a separate document. In addition, there are no external references from any template that point to timing extensions elements. c*[\(RS\\_TIMEX\\_00003\)](#page-15-0)*

<span id="page-31-1"></span>**[TPS\_TIMEX\_00040] Blueprinting [VfbTiming](#page-24-0)** d [VfbTiming](#page-24-0) can be blueprinted. c

The primary purpose of blueprinting [VfbTiming](#page-24-0) is to annotate Application Interfaces and attach timing constraints, like age- and periodic event triggering constraints, to events of type [TDEventVfb](#page-49-3) which reference port prototype blueprints. The concept of

Timing::TimingExtension Identifiable

0..\* «atpVariation,atpSplitable»

**Figure 4.1: VFB Timing Blueprint**

— AUTOSAR CONFIDENTIAL —

«atpVariation,atpSplitable» 0..\*

«atpVariation,atpSplitable» 0..\*

+timingRequirement

+timingDescription

<span id="page-31-0"></span>**4.2 Timing Extensions and Blueprints**

Blueprints and its details are described in [\[4\]](#page-10-6).

PackageableElement ARPackage::ARElement

> AtpBlueprint AtpBlueprintable Timing::VfbTiming

> > AtpBlueprint AtpBlueprintable AtpType

Components:: SwComponentType

+component 1

32 of 219

*[\(RS\\_TIMEX\\_00016\)](#page-16-1)*

ARElement AtpBlueprint AtpStructureElement PortPrototypeBlueprint

> AtpBlueprintable AtpPrototype

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

PortPrototype

0..1

+port 0..1

**Figure 4.2: [TDEventVfb](#page-49-3) Blueprint**

<span id="page-32-2"></span>**[constr\_4508] [TDEventVfb](#page-49-3) shall reference [PortPrototypeBlueprint](#page-200-1) only in Blueprints** d An event type [TDEventVfb](#page-49-3) only shall reference [PortPrototype-](#page-200-1)

<span id="page-32-3"></span>**[constr\_4509] Only [VfbTiming](#page-24-0) shall be a Blueprint** d Only the [VfbTiming](#page-24-0) is

<span id="page-32-1"></span>**[TPS\_TIMEX\_00037] [TimingConstraint](#page-20-2) is a [Traceable](#page-216-0)** d The element [Timing-](#page-20-2)[Constraint](#page-20-2) and all of its specializations, commonly called timing constraints, are

The support for traceability [\[4\]](#page-10-6) enables one to specify for example a relationship between an RTE event activating a runnable entity and a given timing constraint. A system integrator has chosen the RTE event [TimingEvent](#page-216-1) with a period of 20ms, because of a given timing requirement respectively constraint [PeriodicEventTriggering](#page-94-2) requiring the periodic activation of a runnable entity every 20ms. In this case, a trace from the RTE event's document section to the corresponding timing constraint can be set. In addition this capability ensures validity between constraints and properties.

— AUTOSAR CONFIDENTIAL —

TDEventVfb

TDEventVfbPort

[Blueprint](#page-200-1) in blueprints. c*()*

<span id="page-32-0"></span>**4.3 Traceability of Constraints**

traceable. c*[\(RS\\_TIMEX\\_00010\)](#page-16-2)*

blueprintable. c*()*

33 of 219

+ isExternal :Boolean +portPrototypeBlueprint

TimingDescriptionEvent

TimingDescription

<span id="page-33-0"></span>**4.4 Specifying Time Sets**

<span id="page-33-1"></span>**4.4.1 Example**

34 of 219

the right hand side in Figure [4.3.](#page-33-2)

Sometimes one likes to specify that there are several alternatives with regard to timing requirements. For example, quite often it is reasonable to specify that a runnable entity shall be periodically activated either at 1ms, 2ms, 5ms, 8ms, or 10ms. In other words, it is perfectly fine to decide that the runnable entity is activated every 8ms. Indeed, it is allowed to activate the runnable entity either at 1ms, 2ms, 5ms, 8ms, or 10ms. Hence, there should be a means to specify such time sets which contain all allowed timings,

For the purpose of specifying time sets the timing extensions utilize the "Variant Handling" capabilities specified and described in [\[5\]](#page-10-7). In the following sub-section an exam-

As shown in Figure [4.3](#page-33-2) a software component called "PlainVanillaSwc" consists of one runnable entity named "RunnableEntityOne". This runnable entity calculates the value of the variable "DataElementTwo" based on the value of the variable "DataElementOne". The latter variable is received via the required port called "rPortOne" and the former one is written to the provided port named "pPortOne". In the example three alternatives for activating the runnable entity are specified and shown in the table on

<span id="page-33-2"></span>**Figure 4.3: Example of a set of timings specified for a Runnable Entity.**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ple is given describing how to specify time sets with the mentioned capabilities.

like in case of activating a runnable entity at {1, 2, 5, 8, 10} ms.

In listing [4.1](#page-34-0) the part of the AUTOSAR XML is given representing the software component description. It describes the software component including ports, interfaces, data elements, and its internal behavior respectively the runnable entity and the data

<span id="page-34-0"></span>**Listing 4.1: Software component description of the software component "PlainVanil-**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ TimeSetExample/srInterfaceOne**</REQUIRED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ TimeSetExample/srInterfaceTwo**</PROVIDED-INTERFACE-TREF>**

**<SHORT-NAME>**InternalBehaviorPlainVanillaSwc**</SHORT-NAME>**

**<SHORT-NAME>**draDataElementOne**</SHORT-NAME>**

**<SHORT-NAME>**dwaDataElementTwo**</SHORT-NAME>**

**<SHORT-NAME>**RunnableEntityOne**</SHORT-NAME>**

accesses carried out by the runnable entity; as shown in Figure [4.3.](#page-33-2)

**<SHORT-NAME>**PlainVanillaSwc**</SHORT-NAME>**

**<SHORT-NAME>**rPortOne**</SHORT-NAME>**

**<SHORT-NAME>**pPortOne**</SHORT-NAME>**

**<SHORT-NAME>**TimeSetExample**</SHORT-NAME>**

**<APPLICATION-SW-COMPONENT-TYPE>**

**<SHORT-NAME-PATTERN />**

**<R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**<SWC-INTERNAL-BEHAVIOR>**

**<RUNNABLE-ENTITY>**

**<DATA-READ-ACCESSS> <VARIABLE-ACCESS>**

**</VARIABLE-ACCESS> </DATA-READ-ACCESSS> <DATA-WRITE-ACCESSS> <VARIABLE-ACCESS>**

**</VARIABLE-ACCESS> </DATA-WRITE-ACCESSS>**

**<SHORT-NAME>**srInterfaceOne**</SHORT-NAME>**

**<SHORT-NAME>**dataElementOne**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE> <SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

35 of 219

**<INTERNAL-BEHAVIORS>**

**<RUNNABLES>**

**laSwc"**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<PORTS>**

**</PORTS>**

**<SHORT-NAME>**srInterfaceTwo**</SHORT-NAME>**

**<SHORT-NAME>**dataElementTwo**</SHORT-NAME>**

The second part of the AUTOSAR XML, shown in listing [4.2,](#page-35-0) represents the software component timing called "swctPlainVanillaSwc". It specifies the timing descriptions and timing requirements. The timing descriptions describe the events that are related to the runnable entity of the software component "PlainVanillaSwc", in particular the activation event "RunnableEntityOneActivated", start event "RunnableEntityOneStarted" and termination event "RunnableEntityOneTerminated" of the runnable entity "RunnableEntity-One". In addition, a timing description event chain "CalculateValueOfDataElementTwo" is specified that describes the causal relationship between the events "RunnableEnti-

The timing requirements specify three variants of the periodic event triggering constraint named "PeriodicActivationRunnableEntityOne" describing the *periodic* activation of the runnable entity "RunnableEntityOne". The following alternatives are specified: 1ms, 5ms and 10ms. In addition, three alternatives for latency timing constraints, named "ResponseTimeForCalculatingDataElementTwo", are specified that are imposed on the response time of the runnable entity. Technically, the scope of this timing constraint is the event chain "CalculateValueOfDataElementTwo" mentioned

<span id="page-35-0"></span>**Listing 4.2: Software component timing of the software component "PlainVanillaSwc"**

**<SHORT-NAME>**RunnableEntityOneActivated**</SHORT-NAME> <RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/TimeSetExample/ PlainVanillaSwc/InternalBehaviorPlainVanillaSwc/

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-ACTIVATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<SHORT-NAME>**RunnableEntityOneTerminated**</SHORT-NAME> <RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/TimeSetExample/ PlainVanillaSwc/InternalBehaviorPlainVanillaSwc/

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**RUNNABLE-ENTITY-TERMINATED**</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

— AUTOSAR CONFIDENTIAL —

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE>**

tyOneActivated" and "RunnableEntityOneTerminated".

**<SHORT-NAME>**TimingExtensions**</SHORT-NAME>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**<SHORT-NAME>**swctPlainVanillaSwc**</SHORT-NAME>**

RunnableEntityOne**</RUNNABLE-REF>**

RunnableEntityOne**</RUNNABLE-REF>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE>**

before.

36 of 219

**<AR-PACKAGE>**

**<ELEMENTS>**

**<SWC-TIMING>**

**<TIMING-DESCRIPTIONS>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<PERIODIC-EVENT-TRIGGERING>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <PERIODIC-EVENT-TRIGGERING>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <PERIODIC-EVENT-TRIGGERING>**

**<VARIATION-POINT>**

**</VARIATION-POINT>**

**<PERIOD>**

**</PERIOD>**

**<PERIOD>**

**</PERIOD>**

37 of 219

**<SHORT-NAME>**CalculateValueOfDataElementTwo**</SHORT-NAME> <STIMULUS-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

CalculateValueOfDataElementTwo**</SEGMENT-REF>**

**<SHORT-NAME>**PeriodicActivationRunnableEntityOne**</SHORT-NAME>**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<SHORT-NAME>**PeriodicActivationRunnableEntityOne**</SHORT-NAME>**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<SHORT-NAME>**PeriodicActivationRunnableEntityOne**</SHORT-NAME>**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

ScTimingRunnableEntityOne**</SYSC-REF>**==3)**</SW-SYSCOND>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ScTimingRunnableEntityOne**</SYSC-REF>**==2)**</SW-SYSCOND>**

ScTimingRunnableEntityOne**</SYSC-REF>**==1)**</SW-SYSCOND>**

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneActivated**</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneTerminated**</RESPONSE-REF>**

**<SHORT-LABEL>**VpPetTiming1**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneActivated**</EVENT-REF>**

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpPetTiming2**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneActivated**</EVENT-REF>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpPetTiming3**</SHORT-LABEL>**

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

— AUTOSAR CONFIDENTIAL —

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<EVENT-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<EVENT-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

TimingExtensions/swctPlainVanillaSwc/

**<EVENT-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/

**<SHORT-NAME>**ResponseTimeForCalculatingDataElementTwo**</SHORT-**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<SHORT-NAME>**ResponseTimeForCalculatingDataElementTwo**</SHORT-**

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

**<SHORT-NAME>**ResponseTimeForCalculatingDataElementTwo**</SHORT-**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ScTimingRunnableEntityOne**</SYSC-REF>**==2)**</SW-SYSCOND>**

ScTimingRunnableEntityOne**</SYSC-REF>**==1)**</SW-SYSCOND>**

TimingExtensions/swctPlainVanillaSwc/ RunnableEntityOneActivated**</EVENT-REF>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpLtcTiming1**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ CalculateValueOfDataElementTwo**</SCOPE-REF>**

**<CSE-CODE-FACTOR>**490**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**510**</CSE-CODE-FACTOR>**

**<SHORT-LABEL>**VpLtcTiming2**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ CalculateValueOfDataElementTwo**</SCOPE-REF>**

**<CSE-CODE-FACTOR>**1100**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**1300**</CSE-CODE-FACTOR>**

— AUTOSAR CONFIDENTIAL —

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<PERIOD>**

**</PERIOD>**

**NAME> <VARIATION-POINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**NAME> <VARIATION-POINT>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**NAME> <VARIATION-POINT>**

38 of 219

**</VARIATION-POINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**</VARIATION-POINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <LATENCY-TIMING-CONSTRAINT>**

**<SHORT-LABEL>**VpLtcTiming3**</SHORT-LABEL>**

TimingExtensions/swctPlainVanillaSwc/ CalculateValueOfDataElementTwo**</SCOPE-REF>**

**<CSE-CODE-FACTOR>**2000**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**2500**</CSE-CODE-FACTOR>**

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/TimeSetExample/

The third and last part of the AUTOSAR XML, shown in listing [4.3,](#page-38-0) specifies the system constant called "ScTimingRunnableEntityOne" that eventually is used to select the specific variant of the required timing—the activation frequency and response time of the runnable entity. The selected variant is specified by the system constant's value in the [SwSystemconstantValueSet](#page-209-1). In the given example the first variant "Timing1" is

**Listing 4.3: Description of the timing variations of the given example**

**<SHORT-NAME>**TIMEX\_EXP\_Time\_Set\_VariantValues**</SHORT-NAME>**

**<!-- The values of the system constant ScTimingRunnableEntityOne may**

ScTimingRunnableEntityOne**</SW-SYSTEMCONST-REF>**

— AUTOSAR CONFIDENTIAL —

**<SW-SYSTEMCONST-REF DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>**ScTimingRunnableEntityOne**</SHORT-NAME>**

PlainVanillaSwc/InternalBehaviorPlainVanillaSwc**</BEHAVIOR-REF>**

**</VARIATION-POINT>**

**<CSE-CODE>**2**</CSE-CODE>**

**<CSE-CODE>**2**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**<SHORT-NAME>**SystemConstants**</SHORT-NAME>**

**<SHORT-NAME>**Variants**</SHORT-NAME>**

**<SW-SYSTEMCONSTANT-VALUE-SET>**

**<SW-SYSTEMCONSTANT-VALUES> <SW-SYSTEMCONST-VALUE>**

**range from 1 to 3. -->**

**<VALUE>**1**</VALUE> </SW-SYSTEMCONST-VALUE>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**</SWC-TIMING>**

**</ELEMENTS> </AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<SW-SYSTEMCONST>**

**</SW-SYSTEMCONST>**

<span id="page-38-0"></span>selected.

39 of 219

**</TIMING-REQUIREMENTS>**

**DEST=**"SW-SYSTEMCONST"**>**/SystemConstants/

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<SW-SYSCOND BINDING-TIME=**"SYSTEM-DESIGN-TIME"**>**(**<SYSC-REF**

**<LATENCY-CONSTRAINT-TYPE>**REACTION**</LATENCY-CONSTRAINT-TYPE>**

ScTimingRunnableEntityOne**</SYSC-REF>**==3)**</SW-SYSCOND>**

**</SW-SYSTEMCONSTANT-VALUES> </SW-SYSTEMCONSTANT-VALUE-SET>**

**>**

**<PREDEFINED-VARIANT>**

**</PREDEFINED-VARIANT>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-39-0"></span>**4.5 Conditional Timing**

as described in this section.

timing constraints.

40 of 219

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET>**

**</POST-BUILD-VARIANT-CRITERION-VALUE-SET>**

**<SW-SYSTEMCONSTANT-VALUE-SET-REFS>**

**<SHORT-NAME>**TIMEX\_EXP\_Time\_Set\_Variant**</SHORT-NAME>**

VARIANT-CRITERION-VALUE-SET"**>**/Variants/

In almost all cases, systems, and the application software executed in those systems, operate under various conditions, like normal condition, error condition, start-up condition, etc. During the operation of such systems the conditions may change at any time. As a consequence timing constraints imposed on the system may vary depending on these conditions, too. The AUTOSAR Timing Extensions provide means to support the description of timing constraints depending on such conditions by *Conditional Timing*

In the following some examples are given that demonstrate the necessity for conditional

Almost all software management systems controlling an internal combustion engine must maintain a constant temperature of the coolant to ensure the optimal operation under specific conditions. For example, critical thermal conditions may occur that may lead to severe damage of the engine's mechanical components. In order to prevent the engine's mechanical components from being damaged the software application shall respond faster than in the nominal case. Therefore, different timing constraints are

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

imposed on a given event chain depending on a known condition.

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET-REFS>**

**VARIANT-CRITERION-VALUE-SET-REF> </POST-BUILD-VARIANT-CRITERION-VALUE-SET-REFS>**

**SYSTEMCONSTANT-VALUE-SET-REF> </SW-SYSTEMCONSTANT-VALUE-SET-REFS>**

**<SHORT-NAME>**TIMEX\_EXP\_Time\_Set\_VariantPostBuildValues**</SHORT-NAME**

**<POST-BUILD-VARIANT-CRITERION-VALUE-SET-REF DEST=**"POST-BUILD-

TIMEX\_EXP\_Time\_Set\_VariantPostBuildValues**</POST-BUILD-**

**<SW-SYSTEMCONSTANT-VALUE-SET-REF DEST=**"SW-SYSTEMCONSTANT-VALUE-SET"**>**/Variants/TIMEX\_EXP\_Time\_Set\_VariantValues**</SW-**

<span id="page-40-0"></span>**Figure 4.4: Rough sketch of an AUTOSAR software component (SW-C) controlling the coolant temperature (TCO) of an internal combustion engine. This SW-C must consider various modes of operation as shown in the lower left corner of the components, namely the mode ports called "Ignition Key Position", "Engine Operating States", and "Engine**

As shown in Figure [4.4](#page-40-0) the software component controlling the coolant temperature requires information on the current operating conditions of the internal combustion engine. Depending on these conditions different timing constraints are imposed on an event chain requiring different reaction time constraints. In one situation, the reaction time must be much faster than in other situation. For example, the mode port called "Engine Operating States" indicates a specific condition respectively *mode* the internal combustion engine operates in. In this specific mode it may happen that the internal combustion engine faces a critical thermal condition. In order to prevent the engine from being damaged the Electronically Controlled Thermostat (ETC) must be actuated much faster (client port called "ECT Actuator") than in other cases. This is accomplished by specifying a tighter reaction time for this condition; and under any other condition the reaction time may be more relaxed. Besides this particular example, there are a lot more cases where the timing constraints imposed on given event

In dependable systems an application is typically designed in a fault tolerant manner. It either operates under normal condition — normal mode — or under failure condition — failure mode. As sketched in the upper part of Figure [4.5](#page-41-0) in such an application a number of runnable entities process the values of three sensors. In a first step the sensor values are corrected by a runnable entity and are passed to another runnable entity of the application that utilizes a control algorithm to calculate an output. This output value is used to control an actuator or is processed by other runnable entities in the system. In the same application another runnable entity checks the plausibility of the values received from the sensors. The purpose of this runnable entity is to determine

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

chains change depending on the internal combustion engines mode.

**Start and Stop".**

41 of 219

any unexpected and implausible deviation from the expected values of each sensor. If such an deviation is detected by the runnable entity checking the plausibility of the sensor values then a runnable entity correcting the sensor values is notified about this condition, namely indicating a failure of one of the sensors. The runnable entity correcting the sensor values is capable of deriving the value of the erroneous sensor based on the values of the other sensors which monitor other physical properties. Thus, the application is operating under different conditions — normal and failure mode — and with regard to the software implementation this results in different worst case execution

<span id="page-41-0"></span>**Figure 4.5: Generic fault tolerant control application**

Assumed the application executing the three runnable entities is mapped to an ECU executing already runnable entities of another application. The runnable entities of these two applications are executed in the context of two tasks called "Task Control" and "Task Application". The former task executes the runnable entities of the given fault tolerant application and the latter task executes the application already being mapped to the ECU and consisting of a number of runnable entities. Both tasks respectively applications are activated periodically every 9ms. The task "Task Control" has a deadline of 7ms and the task "Task Application" has a deadline of 4ms. As mentioned above the first application operates under two different conditions: Under normal condition the execution time of the runnable entities does not exceed 5ms, and under failure condition the execution time of the runnable entities increases to 7ms due to the additional time required for executing the algorithm to derive the value of the erroneous sensor.

A rough sketch of the task schedule containing both tasks is given in the lower part of Figure [4.5.](#page-41-0) On the left hand side the fault tolerant application is operating under normal conditions and on the right hand side this application is operating under failure condition. In this case — failure condition — the execution time (3ms) of the task "Task Application" leads to a violation of the schedule, which means that the two applications

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

42 of 219

times of the runnable entity correcting the sensor values.

Identifiable

cannot be integrated onto the same ECU unless both applications are mapped onto a more powerful ECU — resulting in a decrease of execution times. Another possibility would be that the application executed by the task "Task Application" provides capabilities to operate under degraded conditions resulting in a shorter execution time, for

However, in the cases described above timing constraints imposed on timing properties of software components and/or runnable entities depend on specific conditions a system must operate properly. The AUTOSAR Timing Extensions are capable of specifying timing constraints for specific conditions as shown in Figure [4.6.](#page-42-3) Such a timing

**Figure 4.6: Conditional Timing Constraint**

Since a [TimingConstraint](#page-20-2) plays either the role of a timing requirement or timing guarantee the dependency on a condition can be specified on both types of timing

<span id="page-42-0"></span>**[TPS\_TIMEX\_00049] Purpose of [TimingCondition](#page-43-0)** d The purpose of the [Tim](#page-43-0)[ingCondition](#page-43-0) is to describe a condition a timing constraint is depending on. c

**[TPS\_TIMEX\_00050] Purpose of [TimingConditionFormula](#page-44-1)** d The purpose of the [TimingConditionFormula](#page-44-1) is to specify an expression describing a dependency on

<span id="page-42-2"></span>**[TPS\_TIMEX\_00051] Purpose of [TimingExtensionResource](#page-44-0)** d The purpose of the [TimingExtensionResource](#page-44-0) is to subsume a number of re-usable elements, like instance references to various timing relevant elements, that are referenced from within a [TimingConditionFormula](#page-44-1). These elements of a [TimingExtensionRe](#page-44-0)[source](#page-44-0) are related to the context of the aggregating — *parent* — [TimingExtension](#page-19-0).

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-42-3"></span>TimingCondition +timingCondition

0..1

constraint is valid if and only if the given timing condition holds.

Identifiable Traceable

TimingConstraint:: TimingConstraint

information, namely timing constraint and timing property.

a specific condition. c*[\(RS\\_TIMEX\\_00011\)](#page-16-3)*

example 2ms.

<span id="page-42-1"></span>*[\(RS\\_TIMEX\\_00011\)](#page-16-3)*

c*[\(RS\\_TIMEX\\_00011\)](#page-16-3)*

43 of 219

Identifiable

0..\* +timingCondition

0..1 +timingConditionFormula

ARElement

FormulaExpression «atpMixedString» TimingConditionFormula

*Class* **TimingCondition**

44 of 219

AtpInstanceRef

Identifiable

ModeInBswInstanceRef

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Identifiable

+timingVariable

+timingMode

+timingArgument

0..\*

«atpVariation,atpSplitable»

0..\*

0..\*

TimingDescription

Identifiable

TimingModeInstance

ModeInSwcBswInstanceRef

+modeInstance 0..1

<span id="page-43-0"></span>**Figure 4.7: Conditional Timing**

AutosarVariableInstance

TimingDescriptionEvent

«atpSplitable»

AutosarOperationArgumentInstance

ModeInSwcInstanceRef

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

*Note* A TimingCondition describes a dependency on a specific condition. The element owns an expression which describes the timing condition dependency.

— AUTOSAR CONFIDENTIAL —

+timingMode

+timingVariable

+timingArgument

+timingEvent

0..1

0..1

0..1

0..1

TimingCondition

+timingCondition 0..1

TimingExtension

«atpVariation,atpSplitable»

AUTOSAR CP Release 4.3.1

Identifiable

«atpVariation,atpSplitable»

TimingExtensionResource

+timingResource 0..1

«atpVariation,atpSplitable»

0..1 aggr This is the expression describing the dependency

0..1 ref This refers to an argument of an operation call.

expression describing the dependency on a

<span id="page-44-1"></span>on a specific condition.

**Table 4.1: TimingCondition**

*Note* A TimingConditionFormula describes a specific dependency. The expression shall be a boolean expression addressing modes, variables, arguments, and/or events.

[TimingCondition](#page-43-0) 0..1 ref This refers to a timing condition that is part of an

0..1 ref This refers to a timing event.

0..1 ref This refers to a variable.

<span id="page-44-0"></span>**Table 4.2: TimingConditionFormula**

*Note* A TimingExtensionResource provides the capability to contain instance references

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

referred from within a timing condition formula. *Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

specific condition.

0..1 ref This refers to a mode declaration.

\* aggr This refers to an instance reference of an argument of an operation call.

vh.latestBindingTime=postBuild

\* aggr This refers to an instance reference of a mode

vh.latestBindingTime=postBuild

Point.shortLabel

Point.shortLabel

declaration.

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Attribute Type Mul. Kind Note*

*Class* **atpMixedString TimingConditionFormula**

[TimingCondition](#page-44-1)

*Base* ARObject, [FormulaExpression](#page-196-1)

[AutosarOperatio](#page-78-0) [nArgumentInsta](#page-78-0)

[TimingDescripti](#page-48-0)

[TimingModeInst](#page-46-0)

[AutosarVariable](#page-78-1)

*Class* **TimingExtensionResource**

[AutosarOperatio](#page-78-0) [nArgumentInsta](#page-78-0)

[TimingModeInst](#page-46-0)

[nce](#page-78-0)

[ance](#page-46-0)

*Attribute Type Mul. Kind Note*

[onEvent](#page-48-0)

[Instance](#page-78-1)

[ance](#page-46-0)

[nce](#page-78-0)

*Attribute Type Mul. Kind Note*

[Formula](#page-44-1)

timingCon ditionForm

timingArgu ment

timingCon dition

timingEven

timingMod

timingVaria

<span id="page-44-2"></span>timingArgu ment

<span id="page-44-3"></span>timingMod

e

45 of 219

t

e

ble

ula

\* aggr This refers to an instance reference of a variable.

vh.latestBindingTime=postBuild

Point.shortLabel

0..1

**Table 4.3: TimingExtensionResource**

+contextBswImplementation

+contextModeDeclarationGroupPrototype

**Figure 4.8: Instance Reference Mode for Basic Software Module**

Since the notion of "Type and Prototype" is not supported by the Basic Sofware Module Description Template, the element [ModeInBswInstanceRef](#page-47-0) is not a specialization of

— AUTOSAR CONFIDENTIAL —

+modeDeclaration

+initialMode

1

1..\* «atpVariation»

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

*Attribute Type Mul. Kind Note*

[AutosarVariable](#page-78-1)

[Instance](#page-78-1)

ModeInSwcBswInstanceRef

AtpStructureElement Identifiable

ModeDeclaration::ModeDeclaration

1

+targetModeDeclaration

46 of 219

ModeInBswInstanceRef

<span id="page-45-0"></span>timingVaria

ble

AUTOSAR CP Release 4.3.1

AtpPrototype

+providedModeGroup 0..\*

«atpVariation,atpSplitable»

InternalBehavior

Implementation

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement

ARElement AtpBlueprint AtpBlueprintable AtpType

ModeDeclaration:: ModeDeclarationGroupPrototype

«isOfType»

1 {redefines atpType}

+type

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

BswOverview::BswModuleDescription

+ moduleId :PositiveInteger [0..1]

«atpVariation,atpSplitable»

1

+requiredModeGroup 0..\*

BswBehavior::BswInternalBehavior

+behavior 1

«atpSplitable»

+internalBehavior 0..\*

BswImplementation::BswImplementation

+ arReleaseVersion :RevisionLabelString + vendorApiInfix :Identifier [0..1]

ModeDeclaration::ModeDeclarationGroup

[AtpInstanceRef](#page-179-0). Therefore, the directed association playing the role of "base" is not

«atpDerived»

+contextPort

1 {redefines atpBase}

+/base

atpContextElement}

+contextComponent

atpContextElement}

atpContextElement}

1 {subsets

+contextModeDeclarationGroupPrototype 1 {subsets

0..\* {subsets

AtpInstanceRef

AtpStructureElement Identifiable

+modeDeclaration

+initialMode

<span id="page-46-0"></span>1

1..\* «atpVariation»

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

is active at the point in time this expression is evaluated.

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

ModeInSwcBsw InstanceRef

**Figure 4.9: Instance Reference Mode for Software Component**

*Note* This class specifies the mode declaration to be checked in a specific instance of a

**Table 4.4: TimingModeInstance**

— AUTOSAR CONFIDENTIAL —

mode declaration group. This is used in a timing condition formula as an operand of the unary timing function TIMEX\_modeActive to check whether the mode declaration

given context.

0..1 aggr This refers to a specific mode declaration in the

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ModeDeclaration::ModeDeclaration

*Class* **TimingModeInstance**

1 {redefines atpTarget}

+targetModeDeclaration

modeInsta nce

47 of 219

ModeInSwcBswInstanceRef

ModeInSwcInstanceRef

present.

AUTOSAR CP Release 4.3.1

Components::SwComponentType

Components::PortPrototype

+port 0..\* «atpVariation,atpSplitable»

Composition::SwComponentPrototype

ModeDeclaration:: ModeDeclarationGroupPrototype

«isOfType»

1 {redefines atpType}

+type

ModeDeclaration::ModeDeclarationGroup

ARElement AtpBlueprint AtpBlueprintable AtpType

AtpBlueprintable AtpPrototype

AtpPrototype

AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

<span id="page-47-0"></span>0..1 ref Specifies the BSW implementation that manifests

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=20

1 ref Specifies the specific mode declaration in the

**Tags:** xml.sequenceOffset=30

1 ref Specifies the SW component representing the

base of the context.

**Stereotypes:** atpDerived **Tags:** xml.sequenceOffset=10

\* ref Specifies the SW component prototype representing the context.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

1 ref Specifies the specific mode declaration in the

**Tags:** xml.sequenceOffset=50

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[PortPrototype](#page-199-0) 1 ref Specifies the port prototype representing the context.

given context.

**Table 4.6: ModeInSwcInstanceRef**

— AUTOSAR CONFIDENTIAL —

1 ref Specifies the mode declaration group prototype that manifests the context.

1 ref Specifies the mode declaration group prototype that manifests the context.

*Class* **ModeInBswInstanceRef**

contextBs wImpleme ntation

contextMo deDeclarat ionGroupP rototype

targetMod eDeclarati

contextCo mponent

contextMo deDeclarat ionGroupP rototype

contextPor

targetMod eDeclarati

t

on

48 of 219

on

*Base* ARObject, ModeInSwcBswInstanceRef *Attribute Type Mul. Kind Note*

BswImplementa

ModeDeclaratio nGroupPrototyp

ModeDeclaratio

*Class* **ModeInSwcInstanceRef**

Mode Switch Port of a SW-C.

*Attribute Type Mul. Kind Note*

[SwComponentP](#page-208-0)

ModeDeclaratio nGroupPrototyp

ModeDeclaratio

[rototype](#page-208-0)

e

n

*Base* ARObject[,AtpInstanceRef,](#page-179-0)ModeInSwcBswInstanceRef

tion

e

n

base [SwComponentT](#page-209-0) [ype](#page-209-0)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Note* Instance reference to be capable of referencing a specific ModeDeclaration of a ModeDeclarationGroupPrototype utilized in a BSW module.

the context.

given context.

**Table 4.5: ModeInBswInstanceRef**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConditional

*Note* Instance reference to be capable of referencing a ModeDeclaration at a specific

<span id="page-48-1"></span>**5 Timing Description Events**

hardware buffer of a communication controller.

*Class* **TimingDescriptionEvent (abstract)**

*Attribute Type Mul. Kind Note*

[TDEventOccurr](#page-77-0) [enceExpression](#page-77-0)

is described separately in section [7.1.](#page-93-0)

occurrence Expression

49 of 219

more detail in the following.

spectively the operation of the system. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

<span id="page-48-2"></span>**[TPS\_TIMEX\_00001] Purpose of [TimingDescriptionEvent](#page-48-0)** d The element [Tim](#page-48-0)[ingDescriptionEvent](#page-48-0) and its specializations are used to describe the occurrences of an event which are observed at a specific location in a system during runtime re-

For example, this can be the start of a [RunnableEntity](#page-203-0) or storing a frame in the

An overview of the different event types is given in Figure [5.1.](#page-48-3) These are described in

Identifiable

+occurrenceExpression

0..1

TimingDescriptionEvent

TimingDescription

TDEventVfb TDEventCom TDEventBswInternalBehavior TDEventBsw

<span id="page-48-0"></span>**Figure 5.1: Overview of the different types of timing events**

*Note* A timing event is the abstract representation of a specific system behavior -- that can

the system, and the level of abstraction different types of events are defined.

In order to avoid confusion with existing event descriptions in the AUTOSAR

**Table 5.1: TimingDescriptionEvent**

Also note that information regarding the occurrence of a [TimingDescriptionEvent](#page-48-0)

— AUTOSAR CONFIDENTIAL —

be observed at runtime -- in the AUTOSAR specification. Timing events are used to define the scope for timing constraints. Depending on the specific scope, the view on

0..1 aggr The occurrence expression for this event.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-48-3"></span>TDEventSwc TDEventComplex

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

templates the timing specific event types use the prefix TD. *Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingDescription](#page-20-1)

AUTOSAR CP Release 4.3.1

TDEventOccurrenceExpression

<span id="page-49-0"></span>**5.1 Timing Events Related to the VFB**

• [VfbTiming](#page-24-0) [3.2](#page-22-0)

• [SwcTiming](#page-25-0) [3.3](#page-24-1)

• [EcuTiming](#page-29-1) [3.6](#page-28-0)

• [SystemTiming](#page-26-1) [3.4](#page-25-1)

*Class* **TDEventVfb (abstract)**

(VFB) level.

component [SwComponentP](#page-208-0) [rototype](#page-208-0)

50 of 219

at a specific location in the VFB view. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

Events related to the VFB can be used during the specification of:

<span id="page-49-1"></span>**[TPS\_TIMEX\_00016] Purpose of [TDEventVfb](#page-49-3)** d The element [TDEventVfb](#page-49-3) and its specializations are used to describe the occurrences of an event which are observed

> TimingDescription TimingDescriptionEvent

> > TDEventVfb

TDEventVfbPort + isExternal :Boolean

<span id="page-49-3"></span>**Figure 5.2: VFB events**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is the abstract parent class to describe timing events at Virtual Function Bus

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingDescription,](#page-20-1)

**Table 5.2: TDEventVfb**

<span id="page-49-2"></span>**[TPS\_TIMEX\_00042] Purpose of [TDEventVfbPort](#page-50-1)** d The element [TDEventVf](#page-50-1)[bPort](#page-50-1) and its specializations are used to describe the occurrences of an event

— AUTOSAR CONFIDENTIAL —

+component 0..1

0..1 iref The context for the scope of this timing event.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

TDEventVariableDataPrototype TDEventOperation TDEventModeDeclaration

DescriptionEvents::TDEventVfb

[TimingDescriptionEvent](#page-48-0) *Attribute Type Mul. Kind Note*

TDEventVfbReference

1

+referencedTDEventVfb

AUTOSAR CP Release 4.3.1

AtpInstanceRef

ComponentInCompositionInstanceRef

TDEventTrigger

that are related to hardware I/O, like physical sensors and actuators, at Virtual Function Bus

0..1 ref The PortPrototypeBlueprint is the scope of the

which are observed at a specific location in the VFB view. c*[\(RS\\_TIMEX\\_00001,](#page-14-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is the abstract parent class to describe specific timing event types at Virtual

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventVfb,](#page-49-3) [Timing](#page-20-1)

<span id="page-50-2"></span>isExternal [Boolean](#page-179-1) 1 attr This attribute is used to refer to external events

**Table 5.3: TDEventVfbPort**

In order to support the description of timing events for hardware I/O already at VFBlevel (e.g. in order to refer to the point in time where data is generated by a physical sensor) without having the need to specify the concrete sensor hardware, it is neces-

If for a timing event of type [TDEventVfbPort](#page-50-1) the attribute is set to "TRUE", then the timing event refers to the point in time where the data is generated/processed by the

If the attribute is set to "FALSE", then the timing event refers to the point in time where

**[TPS\_TIMEX\_00043] Purpose of [TDEventVfbReference](#page-50-3)** d The element [TDE](#page-50-3)[ventVfbReference](#page-50-3) is used to reference timing description events already specified in other timing views. In other words, it enables one to re-use existing timing models. c

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventVfb,](#page-49-3) [Timing](#page-20-1)

(VFB) view which are specified in other timing views.

*Note* This is used to reference timing description events related to the Virtual Function Bus

[TDEventVfb](#page-49-3) 1 ref The referenced timing description event.

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-50-0"></span>the data enters or leaves the respective port of the component at VFB-level.

port [PortPrototype](#page-199-0) 0..1 ref The port scope of the timing event.

(VFB) level.

timing event.

*[RS\\_TIMEX\\_00019\)](#page-16-4)*

portPrototy peBlueprin

t

*Class* **TDEventVfbPort (abstract)**

[PortPrototypeBl](#page-200-1)

sary to specify the attribute [isExternal](#page-50-2).

*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00019\)](#page-16-4)*

<span id="page-50-3"></span>DescriptionEvents::TDEventVfb

*Attribute Type Mul. Kind Note*

[Description,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

*Class* **TDEventVfbReference**

referenced TDEventVf

b

51 of 219

[ueprint](#page-200-1)

corresponding hardware I/O.

<span id="page-50-1"></span>DescriptionEvents::TDEventVfb

[Description,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

Function Bus (VFB) level.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

TDEventVariableDataPrototype + tdEventVariableDataPrototypeType :TDEventVariableDataPrototypeTypeEnum

TDEventVfbPort + isExternal :Boolean

> AutosarDataPrototype VariableDataPrototype

+dataElement 1

*Class* **TDEventVariableDataPrototype**

*Attribute Type Mul. Kind Note*

*Enumeration* **TDEventVariableDataPrototypeTypeEnum**

VFB level.

[ototype](#page-217-1)

[VariableDataPr](#page-217-1)

[TDEventVariabl](#page-51-2) [eDataPrototype](#page-51-2) [TypeEnum](#page-51-2)

dataEleme

tdEventVar iableDataP rototypeTy

nt

pe

52 of 219

TimingDescriptionEvent TDEventVfb

*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

**Table 5.4: TDEventVfbReference**

<span id="page-51-0"></span>**[TPS\_TIMEX\_00017] [TDEventVariableDataPrototype](#page-51-1) specifies events observable at sender/receiver ports** d The element [TDEventVariableDataPro](#page-51-1)[totype](#page-51-1) is used to specify events, namely the receipt and sending of veriable data prototypes, observable at required and provided sender/receiver ports. c

<span id="page-51-1"></span>**Figure 5.3: Variable Data Prototpye**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe timing events related to sender-receiver communication at

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventVfb,](#page-49-3) [TDEvent](#page-50-1)

**Table 5.5: TDEventVariableDataPrototype**

— AUTOSAR CONFIDENTIAL —

1 ref The referenced VariableDataPrototype

1 attr The specific type of this timing event.

<span id="page-51-2"></span>Document ID 411: AUTOSAR\_TPS\_TimingExtensions

DescriptionEvents::TDEventVfb::VariableDataPrototype

[VfbPort,](#page-50-1) [TimingDescription,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

AUTOSAR CP Release 4.3.1

«enumeration» TDEventVariableDataPrototypeTypeEnum

 variableDataPrototypeSent variableDataPrototypeReceived

«enumeration» TDEventOperationTypeEnum

 operationCalled operationCallReceived operationCallResponseSent operationCallResponseReceived

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe the specific event type of a TDEventVariableDataPrototype

**Table 5.6: TDEventVariableDataPrototypeTypeEnum**

<span id="page-52-0"></span>**[TPS\_TIMEX\_00018] [TDEventOperation](#page-53-1) specifies events obeservable at client/server ports.** d The element [TDEventOperation](#page-53-1) is used to specify events, namely the invokation of operations and their completion, observable at required and provided

A point in time where the referenced variable data prototype has been successfully transmitted and is available in the related communication buffer (of the RTE) for the

A point in time where the referenced variable data prototype has been successfully sent out by the sending SWC, so that it is available in the related communication

DescriptionEvents::TDEventVfb::VariableDataPrototype

*Literal Description*

receiving SWC.

client/server ports. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

TimingDescriptionEvent TDEventVfb

TDEventOperation + tdEventOperationType :TDEventOperationTypeEnum

TDEventVfbPort

+ isExternal :Boolean

AtpStructureElement

ClientServerOperation

+operation 1

53 of 219

Identifiable

**Figure 5.4: Operation**

— AUTOSAR CONFIDENTIAL —

buffer (of the RTE) for transmission.

variableData Prototype Received

variableData Prototype Sent

*Class* **TDEventOperation**

level.

operation [ClientServerOp](#page-189-1) [eration](#page-189-1)

*Literal Description*

SWC.

tdEventOp erationTyp

operationCall Received

operationCall Response Received

operationCall Response Sent

operation Called

54 of 219

e

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe timing events related to client-server communication at VFB

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventVfb,](#page-49-3) [TDEvent](#page-50-1)

<span id="page-53-2"></span>**Table 5.7: TDEventOperation**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe the specific event type of a TDEventOperation.

referenced operation, and has sent out a response.

1 ref The referenced operation.

1 attr The specific type of this timing event.

A point in time where the call of the referenced operation is received by the server

A point in time where the client SWC has received the response of the referenced

A point in time where the server SWC has terminated with the execution of the

A point in time where the referenced operation is called by the client SWC.

**Table 5.8: TDEventOperationTypeEnum**

<span id="page-53-0"></span>**[TPS\_TIMEX\_00019] [TDEventModeDeclaration](#page-54-0) specifies events obeservable at mode ports.** d The element [TDEventModeDeclaration](#page-54-0) is used to specify events, namely initiation and propagation of mode changes, observable at required and pro-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-53-1"></span>DescriptionEvents::TDEventVfb::Operation

*Attribute Type Mul. Kind Note*

[TDEventOperati](#page-53-2) [onTypeEnum](#page-53-2)

*Enumeration* **TDEventOperationTypeEnum**

operation call.

vided mode ports. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

[VfbPort,](#page-50-1) [TimingDescription,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

DescriptionEvents::TDEventVfb::Operation

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=0

TimingDescriptionEvent TDEventVfb

TDEventModeDeclaration + tdEventModeDeclarationType :TDEventModeDeclarationTypeEnum

TDEventVfbPort

+ isExternal :Boolean

ModeDeclarationGroupPrototype

+modeDeclaration 1

*Class* **TDEventModeDeclaration**

*Attribute Type Mul. Kind Note*

ModeDeclaratio

ModeDeclaratio

ModeDeclaratio nGroupPrototyp

[TDEventModeD](#page-55-1) [eclarationTypeE](#page-55-1)

level.

n

n

e

[num](#page-55-1)

entryMode Declaratio

exitModeD eclaration

modeDecl aration

tdEventMo deDeclarat ionType

55 of 219

n

AtpPrototype

DescriptionEvents::TDEventVfb::ModeDeclaration

[VfbPort,](#page-50-1) [TimingDescription,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

<span id="page-54-0"></span>**Figure 5.5: Mode Declaration**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe timing events related to mode switch communication at VFB

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventVfb,](#page-49-3) [TDEvent](#page-50-1)

**Table 5.9: TDEventModeDeclaration**

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

«enumeration» TDEventModeDeclarationTypeEnum

+ modeDeclarationSwitchInitiated + modeDeclarationSwitchCompleted

Attributes

0..1 ref Optional parameter which refines the scope of the

0..1 ref Optional parameter which refines the scope of the

1 ref The referenced mode declaration group prototype.

referenced ModeDeclaration.

referenced ModeDeclaration.

1 attr The specific type of this timing event.

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the

TDEventModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

«enumeration» TDEventTriggerTypeEnum

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

 triggerReleased triggerActivated

*Enumeration* **TDEventModeDeclarationTypeEnum**

has been completed.

has been initiated.

*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00018\)](#page-16-5)*

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

TDEventTrigger + tdEventTriggerType :TDEventTriggerTypeEnum

TDEventVfbPort

+ isExternal :Boolean

AtpStructureElement Identifiable

Trigger

+trigger 1

TimingDescriptionEvent TDEventVfb

*Literal Description*

modeDeclarationSwitch Completed

modeDeclarationSwitch Initiated

56 of 219

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

**Table 5.10: TDEventModeDeclarationTypeEnum**

<span id="page-55-0"></span>**[TPS\_TIMEX\_00039] [TDEventTrigger](#page-56-0) specifies events observable at trigger ports** d The element [TDEventTrigger](#page-56-0) is used to specify events, namely the activation and release of triggers, observable at required and provided trigger ports. c

**Figure 5.6: Trigger**

— AUTOSAR CONFIDENTIAL —

A point in time where the switch to the associated ModeDeclarationGroupPrototype

A point in time where the switch to the associated ModeDeclarationGroupPrototype

*Note* This is used to describe the specific event type of a TDEventModeDeclaration

<span id="page-55-1"></span>DescriptionEvents::TDEventVfb::ModeDeclaration

*Class* **TDEventTrigger**

tdEventTri ggerType

triggerActivated

triggerReleased

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventVfb,](#page-49-3) [TDEvent](#page-50-1)

trigger Trigger 1 ref The trigger which is provided (released) or

<span id="page-56-3"></span>**Table 5.11: TDEventTrigger**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

**Table 5.12: TDEventTriggerTypeEnum**

<span id="page-56-2"></span>**[TPS\_TIMEX\_00044] Purpose of [TDEventSwc](#page-56-4)** d The element [TDEventSwc](#page-56-4) is used to specify events, namely the activation, start, termination of runnable entities, as well as variable accesses, which are observable in the Software Component view. c

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is the abstract parent class to describe timing events at Software Component

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingDescription,](#page-20-1)

**Table 5.13: TDEventSwc**

— AUTOSAR CONFIDENTIAL —

0..1 iref The context for the scope of this timing event.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

1 attr The specific type of this timing event.

A point in time where the referenced trigger has been successfully released and is

A point in time where the referenced trigger has been successfully released by the

required (activate) in the given context.

*Note* This is used to describe timing events related to triggers at VFB level.

[VfbPort,](#page-50-1) [TimingDescription,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

DescriptionEvents::TDEventVfb::Trigger

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

<span id="page-56-1"></span>**5.2 Timing Events Related to SwcInternalBehavior**

<span id="page-56-4"></span>DescriptionEvents::TDEventSwcInternalBehavior

*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00019,](#page-16-4) [RS\\_TIMEX\\_00020\)](#page-16-6)*

*Note* This is used to describe the specific event type of a TDEventTrigger.

activating runnable entities of the receiving SW-C.

<span id="page-56-0"></span>DescriptionEvents::TDEventVfb::Trigger

*Attribute Type Mul. Kind Note*

[TDEventTrigger](#page-56-3) [TypeEnum](#page-56-3)

*Enumeration* **TDEventTriggerTypeEnum**

emitting SW-C.

*Class* **TDEventSwc (abstract)**

(SW-C) level.

component [SwComponentP](#page-208-0) [rototype](#page-208-0)

57 of 219

[TimingDescriptionEvent](#page-48-0) *Attribute Type Mul. Kind Note*

*Literal Description*

<span id="page-57-0"></span>**[TPS\_TIMEX\_00020] [TDEventSwcInternalBehavior](#page-58-1) specifies observable events of runnable entities** d The element [TDEventSwcInternalBehavior](#page-58-1) is used to specify events, namely the activation, start, termination of runnable entities, as well as variable accesses, which are observable in the Software Component view.

Events related to [SwcInternalBehavior](#page-210-0) can be used during the specification of:

+component 0..1

AtpStructureElement ExecutableEntity SwcInternalBehavior:: RunnableEntity

**Figure 5.7: Event of type "SwcInternalBehavior"**

— AUTOSAR CONFIDENTIAL —

+runnable 1

TDEventSwcInternalBehavior

«atpVariation»

«atpVariation,atpSplitable»

«atpVariation»

«atpVariation,atpSplitable» +dataReceivePointByValue

«atpVariation,atpSplitable» +dataReceivePointByArgument

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

+writtenLocalVariable

+dataSendPoint

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+readLocalVariable

+dataReadAccess

+dataWriteAccess

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

InstanceRefs:: ComponentInCompositionInstanceRef

+ tdEventSwcInternalBehaviorType :TDEventSwcInternalBehaviorTypeEnum

c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00019,](#page-16-4) [RS\\_TIMEX\\_00020\)](#page-16-6)*

TimingDescription TimingDescription:: TimingDescriptionEvent

TDEventSwc

• [SwcTiming](#page-25-0) [3.3](#page-24-1)

• [EcuTiming](#page-29-1) [3.6](#page-28-0)

+referencedTDEventSwc

58 of 219

• [SystemTiming](#page-26-1) [3.4](#page-25-1)

TDEventSwcInternalBehaviorReference

1

AUTOSAR CP Release 4.3.1

«enumeration» TDEventSwcInternalBehaviorTypeEnum

> AbstractAccessPoint AtpStructureElement Identifiable

DataElements:: VariableAccess

+variableAccess 0..1

 runnableEntityActivated runnableEntityStarted runnableEntityTerminated runnableEntityVariableAccess

AtpInstanceRef

*Class* **TDEventSwcInternalBehavior**

[TDEventSwcInt](#page-58-0) [ernalBehaviorTy](#page-58-0)

[peEnum](#page-58-0)

*Literal Description*

<span id="page-58-2"></span>tdEventSw cInternalB ehaviorTyp

variableAc cess

runnableEntityActivated

runnable EntityStarted

runnable EntityTerminated

runnable EntityVariable Access

59 of 219

e

AtomicSwComponentType.

*Attribute Type Mul. Kind Note*

*Enumeration* **TDEventSwcInternalBehaviorTypeEnum**

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

VariableAccess". These two references are not mutual exclusive. c*()*

"started" after its activation.

the state "suspended".

<span id="page-58-5"></span>"runnableEntityVariableAccess". c*()*

[Description,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe timing events related to the SwcInternalBehavior of an

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventSwc,](#page-56-4) [Timing](#page-20-1)

[VariableAccess](#page-217-2) 0..1 ref The scope of this timing event.

<span id="page-58-0"></span>**Table 5.14: TDEventSwcInternalBehavior**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe the specific event type of a TDEventSwcInternalBehavior.

A point in time where the associated RunnableEntity has been activated, which

A point in time where the associated RunnableEntity has terminated and entered

A point in time where the associated RunnableEntity has entered the state

DescriptionEvents::TDEventSwcInternalBehavior

means that it has entered the state "to be started".

A point in time where the associated variable is accessed.

**Table 5.15: TDEventSwcInternalBehaviorTypeEnum**

<span id="page-58-3"></span>**[constr\_4510] Specifying references to [RunnableEntity](#page-203-0) and [VariableAccess](#page-217-2)** d A [RunnableEntity](#page-203-0) and [VariableAccess](#page-217-2) shall be referenced at the same time if and only if the value of [tdEventSwcInternalBehaviorType](#page-58-2) is "runnableEntity-

<span id="page-58-4"></span>**[constr\_4511] Validity of referencing [RunnableEntity](#page-203-0)** d A [RunnableEntity](#page-203-0) shall be referenced if and only if the value of [tdEventSwcInternalBehaviorType](#page-58-2) is "runnableEntityActivated", "runnableEntityStarted", "runnableEntityTerminated", or

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-58-1"></span>1 attr The specific type of this timing event.

DescriptionEvents::TDEventSwcInternalBehavior

runnable [RunnableEntity](#page-203-0) 1 ref The scope of this timing event.

**[constr\_4512] Validity of referencing [VariableAccess](#page-217-2)** d A [VariableAccess](#page-217-2) shall be referenced if and only if the value of [tdEventSwcInternalBehaviorType](#page-58-2)

<span id="page-59-2"></span>**[TPS\_TIMEX\_00045] Purpose of [TDEventSwcInternalBehaviorReference](#page-59-3)** d The element [TDEventSwcInternalBehaviorReference](#page-59-3) is used to reference timing description events already specified in other timing views. In other words, it enables

one to re-use existing timing models. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00019\)](#page-16-4)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

[TDEventSwc](#page-56-4) 1 ref The referenced timing description event.

**Table 5.16: TDEventSwcInternalBehaviorReference**

<span id="page-59-1"></span>**[TPS\_TIMEX\_00021] Purpose of [TDEventCom](#page-60-1)** d The element [TDEventCom](#page-60-1) and its specializations are used to describe the occurrences of an event which are observed at a specific location in the System view, in particular any event related to communica-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* This is used to reference timing description events related to the Software Component (SW-C) view which are specified in other timing views. *Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventSwc,](#page-56-4) [Timing](#page-20-1)

<span id="page-59-3"></span>DescriptionEvents::TDEventSwcInternalBehavior

<span id="page-59-0"></span>**5.3 Timing Events Related to Bus Communication**

Events related to communication can be used during the specification of:

is "runnableEntityVariableAccess". c*()*

*Class* **TDEventSwcInternalBehaviorReference**

*Attribute Type Mul. Kind Note*

referenced TDEventS

tions. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

• [SystemTiming](#page-26-1) [3.3](#page-24-1)

• [EcuTiming](#page-29-1) [3.6](#page-28-0)

60 of 219

wc

[Description,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

TimingDescription TimingDescription:: TimingDescriptionEvent

TDEventISignal + tdEventType :TDEventISignalTypeEnum

> «enumeration» TDEventISignalTypeEnum iSignalSentToCOM iSignalAvailableForRTE

FibexElement CoreCommunication:: ISignal

*Class* **TDEventCom (abstract)**

+physicalChannel 1

ecuInstanc

e

61 of 219

TDEventCom

TDEventIPdu + tdEventType :TDEventIPduTypeEnum

> TDEventFrame + tdEventType :TDEventFrameTypeEnum

+iPdu 1 +frCluster 1

+frame 1

«enumeration» TDEventFrameTypeEnum frameQueuedForTransmission frameTransmittedOnBus frameReceivedByIf

> CommunicationCluster FlexrayTopology:: FlexrayCluster

TDEventFrClusterCycleStart

+ecuInstance 0..1

FibexElement CoreCommunication:: Frame

«enumeration» TDEventIPduTypeEnum iPduSentToIf iPduReceivedByCOM

Pdu

Identifiable

<span id="page-60-1"></span>**Figure 5.8: Events regarding communication**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingDescription,](#page-20-1)

*Note* This is the abstract parent class to describe timing events related to communication

**Table 5.17: TDEventCom**

<span id="page-60-0"></span>**[TPS\_TIMEX\_00022] [TDEventISignal](#page-61-1) specifies events related to the exchange of I-Signals** d The element [TDEventISignal](#page-61-1) is used to specify events, namely

— AUTOSAR CONFIDENTIAL —

EcuInstance 0..1 ref The ECU context for a particular timing event. The

link is optional, because the EcuInstance can not be defined for events of type TDEventCycleStart.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+iSignal 1 +ttCanCluster 1

CoreCommunication:: IPdu

+physicalChannel 1 +physicalChannel 1

CoreTopology::PhysicalChannel

DescriptionEvents::TDEventCom

including the physical layer.

[TimingDescriptionEvent](#page-48-0) *Attribute Type Mul. Kind Note* AUTOSAR CP Release 4.3.1

CoreTopology::EcuInstance

FibexElement

TDEventCycleStart + cycleRepetition :Integer

TDEventTTCanCycleStart

AbstractCanCluster TtcanTopology:: TtcanCluster

the exchange of I-Signals, observable between the RTE and the AUTOSAR Com. c

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe timing events related to the exchange of I-Signals between

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventCom,](#page-60-1) [Timing](#page-20-1)

<span id="page-61-2"></span>**Table 5.18: TDEventISignal**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

**Table 5.19: TDEventISignalTypeEnum**

<span id="page-61-0"></span>**[TPS\_TIMEX\_00023] [TDEventIPdu](#page-62-1) specifies events related to the exchange of I-PDUs** d The element [TDEventIPdu](#page-62-1) is used to specify events, namely the exchange of I-PDUs, observable between the bus specific BSW modules (CANbus, FlexRay, LIN)

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* This is used to describe the specific event type of a TDEventISignal.

1 ref The PhysicalChannel on which the ISignal is

1 attr The specific type of this timing event.

transmitted.

A point in time, where the COM module makes the contained signal / signal group available for the RTE and the corresponding Rx Indication callout is generated (if

A point in time, where a transmission request call is issued by the RTE on a named COM signal / signal group and the new value is stored to the carrier COM I-PDU

*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

physicalCh annel

tdEventTy

iSignalAvailableForRT

iSignalSentTo

E

COM

62 of 219

pe

*Class* **TDEventISignal**

l

*Literal Description*

COM and RTE.

PhysicalChanne

[TDEventISignal](#page-61-2) [TypeEnum](#page-61-2)

*Enumeration* **TDEventISignalTypeEnum**

configured).

buffer.

<span id="page-61-1"></span>DescriptionEvents::TDEventCom

[Description,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

DescriptionEvents::TDEventCom

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

and the AUTOSAR Com. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

iSignal ISignal 1 ref The scope of this timing event.

*Attribute Type Mul. Kind Note*

*Class* **TDEventIPdu**

l

*Literal Description*

iPduReceived ByCOM

*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

63 of 219

*Class* **TDEventFrame**

module.

physicalCh annel

tdEventTy

pe

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe timing events related to the exchange of I-PDUs between the bus specific (FlexRay / CAN / LIN) Interface BSW module and COM. *Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventCom,](#page-60-1) [Timing](#page-20-1)

<span id="page-62-2"></span>**Table 5.20: TDEventIPdu**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

iPduSentToIf A point in time where the carrier COM I-PDU is routed through the PDUR and is

**Table 5.21: TDEventIPduTypeEnum**

<span id="page-62-0"></span>**[TPS\_TIMEX\_00024] [TDEventFrame](#page-62-3) specifies events related to the exchange of network frames** d The element [TDEventFrame](#page-62-3) is used to specify events, namely the exchange of Frames, observable between the communication controller and the bus specific BSW modules (CANbus, FlexRay, LIN) and observable at the physical layer. c

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe timing events related to the exchange of frames between the

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventCom,](#page-60-1) [Timing](#page-20-1)

— AUTOSAR CONFIDENTIAL —

communication controller and the bus specific (FlexRay / CAN / LIN) Interface BSW

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

1 ref The PhysicalChannel on which the IPdu is

1 attr The specific type of this timing event.

transmitted.

A point in time where the received frame is processed by the corresponding (FlexRay / CAN / LIN) Interface BSW module, routed through the PDUR and the

pushed to the bus specific (FlexRay / CAN / LIN) Interface BSW module.

<span id="page-62-1"></span>DescriptionEvents::TDEventCom

[Description,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

DescriptionEvents::TDEventCom

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

<span id="page-62-3"></span>DescriptionEvents::TDEventCom

[Description,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

frame Frame 1 ref The scope of this timing event.

*Attribute Type Mul. Kind Note*

iPdu IPdu 1 ref The scope of this timing event.

*Note* This is used to describe the specific event type of a TDEventIPdu.

contained PDUs are pushed to the COM module.

*Attribute Type Mul. Kind Note*

PhysicalChanne

[TDEventIPduTy](#page-62-2)

*Enumeration* **TDEventIPduTypeEnum**

[peEnum](#page-62-2)

1 ref The PhysicalChannel on which the Frame is

1 attr The specific type of this timing event.

A point in time where the frame containing the named signal / I-PDU is queued for

A point in time where the frame is pushed from the subscriber's communication controller to the corresponding (FlexRay / CAN / LIN) Interface BSW module.

A point in time where the transmission of the frame completes successfully, and the

subscriber's communication controller receives the frame from the bus.

**Table 5.23: TDEventFrameTypeEnum**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

transmitted.

<span id="page-63-0"></span>**Table 5.22: TDEventFrame**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe the specific event type of a TDEventFrame.

transmission within the related Communication Driver.

*Attribute Type Mul. Kind Note*

PhysicalChanne

[TDEventFrame](#page-63-0) [TypeEnum](#page-63-0)

*Enumeration* **TDEventFrameTypeEnum**

DescriptionEvents::TDEventCom

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

l

*Literal Description*

frameQueued ForTransmis-

sion

If

frameReceivedBy

frameTransmittedOn Bus

64 of 219

physicalCh annel

tdEventTy

pe

Referrable

+ pduCollectionSemantics :PduCollectionSemanticsEnum [0..1] + pduCollectionTrigger :PduCollectionTriggerEnum [0..1]

Identifiable

EthernetCommunication::SocketConnectionIpduIdentifier

+ clientIpAddrFromConnectionRequest :Boolean [0..1] + clientPortFromConnectionRequest :Boolean [0..1] + pduCollectionMaxBufferSize :PositiveInteger [0..1] + pduCollectionTimeout :TimeValue [0..1]

EthernetCommunication::SocketConnection

+ runtimeIpAddressConfiguration :RuntimeAddressConfigurationEnum [0..1] + runtimePortConfiguration :RuntimeAddressConfigurationEnum [0..1]

EthernetCommunication:: SocketConnectionBundle

+bundledConnection 1..\*

+ headerId :PositiveInteger [0..1] + pduCollectionPduTimeout :TimeValue [0..1]

+pduTriggering 0..1

0..\* +pdu

CoreCommunication::PduTriggering

+ shortLabel :Identifier [0..1]

TDHeaderIdRange + maxHeaderId :Integer + minHeaderId :Integer

1 ref Specifies the SocketConnectionBundle by the

received within an Ethernet Frame.

means of which the PDUs are transmitted or

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+tdHeaderIdFilter

+socketConnectionBundle

+tdPduTriggeringFilter

1

0..\*

0..\*

**Figure 5.9: Events regarding Ethernet communication**

<span id="page-64-0"></span>**[TPS\_TIMEX\_00052] [TDEventFrameEthernet](#page-64-1) specifies events related to the exchange of Ethernet frames** d The element [TDEventFrameEthernet](#page-64-1) is used to specify events, namely the exchange of Ethernet frames, observable between the Ethernet communication controller and the Ethernet specific BSW modules, as well as

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe timing description events related to the exchange of Ethernet frames between an Ethernet communication controller and the BSW Ethernet

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventCom,](#page-60-1) [Timing](#page-20-1)

— AUTOSAR CONFIDENTIAL —

TDEventCom

observable at the physical layer. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

<span id="page-64-1"></span>DescriptionEvents::TDEventCom

[Description,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

interface and driver module.

*Attribute Type Mul. Kind Note*

SocketConnecti onBundle

*Class* **TDEventFrameEthernet**

socketCon nectionBun

dle

65 of 219

TDEventFrameEthernet + tdEventType :TDEventFrameEthernetTypeEnum

«enumeration» TDEventFrameEthernetTypeEnum frameEthernetQueuedForTransmission frameEthernetSentOnBus frameEthernetReceivedOnBus frameEthernetReceivedByIf

AUTOSAR CP Release 4.3.1

Describable

+pdu 0..\*

1 attr This is used to describe the specific event type of

header identifiers that if contained in the Ethernet frame let the TDEventFrameEthernet occur.

<span id="page-65-0"></span>frame let the TDEventFrameEthernet occur.

a TDEventFrameEthernet.

PduTriggering \* ref Specifies the PDU that if contained in the Ethernet

A point in time where the Ethernet frame containing the specified PDUs is queued

for transmission within the corresponding Ethernet Communication Driver.

A point in time where the frame is pushed from the corresponding Ethernet communication controller to the BSW Ethernet communication interface.

A point in time where the receipt of the Ethernet frame/packet completes

successfully on the recipient's Ethernet communication controller. In other words, the Ethernet frame/packet has entered the recipient's Ethernet communication controller which means the last bit of the Ethernet frame/packet has been received.

A point in time where the transmission of the Ethernet frame/packet completes successfully on the physical Ethernet communication network. In other words, the Ethernet frame/packet has left the sender's Ethernet communication controller, which means that the last bit of the Ethernet frame/packet has been sent.

and maximum header identifier; and the maximum header identifier shall be greater

Integer 1 attr Specifies the maximum PDU header identifier, in

header identifiers.

other words the upper bound of a range of PDU

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-65-1"></span>**Table 5.25: TDEventFrameEthernetTypeEnum**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* Specifies a range of PDU header identifiers. This range is specified by a minimum

— AUTOSAR CONFIDENTIAL —

**Table 5.24: TDEventFrameEthernet**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe the specific event type of a TDEventFrameEthernet.

\* aggr Specifies the header identifier or a range of

*Attribute Type Mul. Kind Note*

*Enumeration* **TDEventFrameEthernetTypeEnum**

DescriptionEvents::TDEventCom

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

DescriptionEvents::TDEventCom

*Attribute Type Mul. Kind Note*

than or equal the minimum header identifier.

[TDEventFrame](#page-65-0) [EthernetTypeEn](#page-65-0)

[TDHeaderIdRan](#page-65-1)

[um](#page-65-0)

[ge](#page-65-1)

*Literal Description*

*Class* **TDHeaderIdRange**

*Base* ARObject

maxHeade

rId

66 of 219

tdEventTy

tdHeaderId Filter

tdPduTrigg eringFilter

frameEthernetQueued ForTransmis-

frameEthernetReceived

frameEthernetReceived OnBus

frameEthernetSentOn Bus

sion

ByIf

pe

other words the lower bound of a range of PDU

Integer 1 attr Specifies the minimum PDU header identifier, in

Via the attribute "cycleRepetition", a filtered view to the cycle start can be defined.

Integer 1 attr The start of every <cycleRepetition> cycle is

targeted by this event.

<span id="page-66-3"></span>**Table 5.26: TDHeaderIdRange**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is the abstract parent class to describe timing events related to a point in time

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventCom,](#page-60-1) [Timing](#page-20-1)

<span id="page-66-2"></span>**Table 5.27: TDEventCycleStart**

<span id="page-66-0"></span>**[TPS\_TIMEX\_00025] [TDEventFrClusterCycleStart](#page-66-2) specifies the event related to the start of a FlexRay communication cycle** d The element [TDEventFrClus](#page-66-2)[terCycleStart](#page-66-2) is used to specify events, namely the start of a communication cycle,

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventCom,](#page-60-1) [TDEvent](#page-66-3)

**Table 5.28: TDEventFrClusterCycleStart**

<span id="page-66-1"></span>**[TPS\_TIMEX\_00026] [TDEventTTCanCycleStart](#page-67-2) specifies the event related to the start of a TTCAN communication cycle** d The element [TDEventTTCanCy](#page-67-2)[cleStart](#page-67-2) is used to specify events, namely the start of a communication cycle, ob-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

observable at the physical layer of the FlexRay bus. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

*Note* This is used to describe the timing event related to a point in time where a

[CycleStart,](#page-66-3) [TimingDescription,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

frCluster FlexrayCluster 1 ref The scope of this timing event.

servable at the physical layer of the TTCAN bus. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

communication cycle starts on a FlexRay cluster.

header identifiers.

*Attribute Type Mul. Kind Note*

*Class* **TDEventCycleStart (abstract)**

DescriptionEvents::TDEventCom

where a communication cycle starts.

[Description,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

*Attribute Type Mul. Kind Note*

*Class* **TDEventFrClusterCycleStart**

DescriptionEvents::TDEventCom

*Attribute Type Mul. Kind Note*

minHeader

cycleRepet ition

67 of 219

Id

«enumeration» TDEventBswInternalBehaviorTypeEnum

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

 bswModuleEntityActivated bswModuleEntityStarted bswModuleEntityTerminated

*Class* **TDEventTTCanCycleStart**

ttCanClust

*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

• [EcuTiming](#page-29-1) [3.6](#page-28-0)

68 of 219

• [BswModuleTiming](#page-28-1) [3.5](#page-27-0)

er

<span id="page-67-2"></span>DescriptionEvents::TDEventCom

*Attribute Type Mul. Kind Note*

<span id="page-67-0"></span>**5.4 Timing Events Related to the BSW**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventCom,](#page-60-1) [TDEvent](#page-66-3)

**Table 5.29: TDEventTTCanCycleStart**

<span id="page-67-1"></span>**[TPS\_TIMEX\_00028] [TDEventBswInternalBehavior](#page-68-1) specifies observable events of BSW module entities** d The element [TDEventBswInternalBehav](#page-68-1)[ior](#page-68-1) is used to specify events, namely the activation, start and termination of BSW module entities, which are observable in the Basic Software Module view. c

TimingDescription

**Figure 5.10: Events related to the internal structure of a BSW module**

— AUTOSAR CONFIDENTIAL —

TtcanCluster 1 ref The scope of this timing event.

*Note* This is used to describe the timing event related to a point in time where a

[CycleStart,](#page-66-3) [TimingDescription,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

communication cycle starts on a TTCAN cluster.

Events related to the BSW can be used during the specification of:

TDEventBswInternalBehavior + tdEventBswInternalBehaviorType :TDEventBswInternalBehaviorTypeEnum

+bswModuleEntity 1

TimingDescription::TimingDescriptionEvent

ExecutableEntity BswBehavior:: BswModuleEntity

*Class* **TDEventBswInternalBehavior**

[TimingDescriptionEvent](#page-48-0) *Attribute Type Mul. Kind Note*

[BswModuleEntit](#page-187-0)

[TDEventBswInt](#page-68-2) [ernalBehaviorTy](#page-68-2)

[peEnum](#page-68-2)

module.

[y](#page-187-0)

*Literal Description*

bswModuleEntity Activated

bswModule EntityStarted

bswModuleEntity Terminated

69 of 219

bswModul eEntity

tdEventBs wInternalB ehaviorTyp

e

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe timing events related to the BswInternalBehavior of a BSW

<span id="page-68-2"></span>**Table 5.30: TDEventBswInternalBehavior**

Please note: For every [TDEventBswInternalBehavior](#page-68-1) its scope is defined by the *bswModuleEntity* reference. It points to the BSW module entity for which the event can be observed. This scope definition assumes that every BSW module exists only once on each ECU. Otherwise the scope would not be precise enough because every

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe the specific event type of a TDEventBswInternalBehavior.

**Table 5.31: TDEventBswInternalBehaviorTypeEnum**

<span id="page-68-0"></span>**[TPS\_TIMEX\_00029] Purpose of [TDEventBsw](#page-216-2)** d The element [TDEventBsw](#page-216-2) is used to specify events which are observable in the Basic Software Module view, which means that the occurrences of such events are observable between the Basic Soft-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

A point in time where the associated BswModuleEntity has been activated, which

A point in time where the associated BswModuleEntity has terminated and entered

A point in time where the associated BswModuleEntity has entered the state

DescriptionEvents::TDEventBswInternalBehavior

means that it has entered the state "to be started".

<span id="page-68-1"></span>1 ref The scope of this timing event.

1 attr The specific type of this timing event.

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingDescription,](#page-20-1)

DescriptionEvents::TDEventBswInternalBehavior

module instance would bring the same BSW module entities.

*Enumeration* **TDEventBswInternalBehaviorTypeEnum**

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

"started" after its activation.

the state "suspended"

ware Modules. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

AtpStructureElement Identifiable

+exitModeDeclaration 0..1

ModeDeclaration + value :PositiveInteger [0..1]

«enumeration» TDEventBswModeDeclarationTypeEnum

+ modeDeclarationRequested + modeDeclarationSwitchInitiated + modeDeclarationSwitchCompleted

0..1

«enumeration» TDEventBsw

«atpVariation,atpSplitable»

<span id="page-69-1"></span>DescriptionEvents::TDEventBsw

[Description,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

DescriptionEvents::TDEventBsw

*Attribute Type Mul. Kind Note*

BswModuleEntr

[TDEventBswMo](#page-69-2) [duleTypeEnum](#page-69-2)

*Enumeration* **TDEventBswModuleTypeEnum**

TDEventBswModule + tdEventBswModuleType :TDEventBswModuleTypeEnum

> +expectedEntry 0..\* +implementedEntry

ARElement AtpBlueprint AtpBlueprintable AtpStructureElement BswModuleDescription + moduleId :PositiveInteger [0..1]

«atpVariation,atpSplitable»

ModeDeclarationGroupPrototype + swCalibrationAccess :SwCalibrationAccessEnum [0..1]

**Figure 5.11: Events dealing with inter BSW module relations and mode communications**

<span id="page-69-0"></span>**[TPS\_TIMEX\_00030] [TDEventBswModule](#page-69-1) specifies observable events when basic software entries are called** d The element [TDEventBswModule](#page-69-1) is used to specify events, namely the calling of and return from called basic software module entries, observable when such entries are called within the Basic Software. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventBsw,](#page-216-2) [Timing](#page-20-1)

<span id="page-69-2"></span>**Table 5.32: TDEventBswModule**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

— AUTOSAR CONFIDENTIAL —

*Note* This is used to describe the specific event type of a TDEventBswModule.

1 ref The scope of this timing event.

1 attr The specific type of this timing event.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* This is used to describe timing events related to the interaction between BSW

+providedModeGroup 0..\* 1 +modeDeclaration

+requiredModeGroup 0..\*

«atpVariation,atpSplitable»

+bswModuleDescription 1

AtpPrototype

TDEventBswModeDeclaration + tdEventBswModeDeclarationType :TDEventBswModeDeclarationTypeEnum

Attributes

+entryModeDeclaration

TimingDescription

TimingDescriptionEvent

TDEventBswModuleTypeEnum bswMEntryCalled bswMEntryCallReturned

> ARElement AtpBlueprint AtpBlueprintable BswModuleEntry

*Class* **TDEventBswModule**

modules.

y

*Literal Description*

+bswModuleEntry 1

**on BSW level**

bswModul eEntry

tdEventBs wModuleT ype

70 of 219

A point in time where the call of the associated BswModuleEntry has returned.

A point in time where the associated BswModuleEntry has been called.

**Table 5.33: TDEventBswModuleTypeEnum**

<span id="page-70-0"></span>**[TPS\_TIMEX\_00031] [TDEventBswModeDeclaration](#page-70-1) specifies observable events in case of BSW mode communication** d The element [TDEventBswMod](#page-70-1)[eDeclaration](#page-70-1) is used to specify events that are observable when mode changes

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe timing events related to the mode communication on BSW

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TDEventBsw,](#page-216-2) [Timing](#page-20-1)

<span id="page-70-1"></span>0..1 ref Optional parameter which refines the scope of the

0..1 ref Optional parameter which refines the scope of the

referenced ModeDeclaration.

referenced ModeDeclaration.

1 ref The scope of this timing event.

**Table 5.34: TDEventBswModeDeclaration**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to describe the specific event type of a TDEventBswModeDeclaration.

— AUTOSAR CONFIDENTIAL —

1 attr The specific type of this timing event.

TDEventBswModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall enter into the

TDEventBswModeDeclaration. If the parameter is set, the event occurs only if the mode declaration group prototype instance shall exit from the

<span id="page-70-2"></span>Document ID 411: AUTOSAR\_TPS\_TimingExtensions

are initiated and propagated in the Basic Software. c*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

*Class* **TDEventBswModeDeclaration**

level.

n

n

e

*Literal Description*

DescriptionEvents::TDEventBsw

[Description,](#page-20-1) [TimingDescriptionEvent](#page-48-0)

*Attribute Type Mul. Kind Note*

ModeDeclaratio

ModeDeclaratio

ModeDeclaratio nGroupPrototyp

[TDEventBswMo](#page-70-2) [deDeclarationTy](#page-70-2)

*Enumeration* **TDEventBswModeDeclarationTypeEnum**

DescriptionEvents::TDEventBsw

[peEnum](#page-70-2)

bswMEntry CallReturned

bswMEntry Called

entryMode Declaratio

exitModeD eclaration

modeDecl aration

tdEventBs wModeDec larationTyp

e

71 of 219

n

A point in time where the associated ModeDeclarationGroupPrototype has been

A point in time where the switch to the associated ModeDeclarationGroupPrototype

A point in time where the switch to the associated ModeDeclarationGroupPrototype

TDEventOccurrenceExpression::TDEventOccurrenceExpression

«atpMixedString» TDEventOccurrenceExpression:: TDEventOccurrenceExpressionFormula

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+formula 1

FormulaExpression

**Table 5.35: TDEventBswModeDeclarationTypeEnum**

<span id="page-71-1"></span>**[TPS\_TIMEX\_00027] Purpose of [TDEventComplex](#page-72-1)** d The element [TDEvent-](#page-72-1)[Complex](#page-72-1) is used to specify relationships between occurrences of events. c

modeDeclaration Requested

modeDeclarationSwitch Completed

modeDeclarationSwitch Initiated

requested.

<span id="page-71-0"></span>**5.5 Complex Timing Event**

*[\(RS\\_TIMEX\\_00001\)](#page-14-2)*

• [VfbTiming](#page-24-0) [3.2](#page-22-0)

• [SwcTiming](#page-25-0) [3.3](#page-24-1)

• [EcuTiming](#page-29-1) [3.6](#page-28-0)

TDEventComplex

72 of 219

TimingDescription TimingDescription:: TimingDescriptionEvent

• [SystemTiming](#page-26-1) [3.4](#page-25-1)

• [BswModuleTiming](#page-28-1) [3.5](#page-27-0)

+event 0..1

{subsets atpReference}

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

has been initiated by the BswM.

**Tags:** atp.EnumerationValue=2

Complex timing events can be used during the specification of:

+occurrenceExpression

0..1

**Figure 5.12: Complex timing event**

— AUTOSAR CONFIDENTIAL —

has been completed.

*Class* **TDEventComplex**

the following section.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

documentation block, or is described formally by the associated

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingDescription,](#page-20-1)

**Table 5.36: TDEventComplex**

A complex timing event is a special observable event. In comparison to the "atomic" events described above a complex event does not contain information about the context it references, like [VariableDataPrototype](#page-217-1) in [TDEventVariableDataPro](#page-51-1)[totype](#page-51-1). Instead, a complex event uses the occurrence expression to specify the context with regards to occurrences of [TimingDescriptionEvent](#page-48-0)s as describe in

The [TimingDescriptionEvent](#page-48-0)s mentioned in the previous sections allow to specify observable events with a well-defined context. However, sometimes the context information of the events is not sufficient, because additional conditions, like a value filter or additional stimuli, influence the occurrence. Thus, the occurrence expression provides

The occurrence expression provides the ability to refine the context specification of a

**Content Filter** filters occurrences of an atomic event based on the *value* of exchanged

**Complex Event** combines any number of atomic and complex event to specify a new

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-72-0"></span>**5.6 Occurrence Expression Language for Timing Events**

<span id="page-72-1"></span>The context of a complex timing event either is described informally, e.g. using the

DescriptionEvents::TDEventComplex *Note* This is used to describe complex timing events.

TDEventOccurrenceExpression.

means to overcome the limitations of atomic events.

timing event for the following cases:

timing event.

73 of 219

data or operation arguments.

[TimingDescriptionEvent](#page-48-0) *Attribute Type Mul. Kind Note* – – – – –

Identifiable

Identifiable

Identifiable

InstanceRefsUsage:: AutosarVariableInstance

InstanceRefsUsage:: AutosarOperationArgumentInstance

TimingConditional::TimingModeInstance

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+mode 0..1

+mode 0..\*

+formula 1

<span id="page-73-1"></span>**Figure 5.13: The occurrence expression**

As shown in Figure [5.13,](#page-73-1) each [TimingDescriptionEvent](#page-48-0) aggregates a [TDE](#page-77-0)[ventOccurrenceExpression](#page-77-0) as optional parameter. A [TDEventOccurrenceEx](#page-77-0)[pression](#page-77-0) is a container for all information required to formulate the expression. The expression itself is defined via [TDEventOccurrenceExpressionFormula](#page-77-1) which is derived from [FormulaExpression](#page-196-1) (see Generic Structure Template [\[5\]](#page-10-7)). The [TDE](#page-77-1)[ventOccurrenceExpressionFormula](#page-77-1) uses the capabilities of the [FormulaEx-](#page-196-1)

• The function *TIMEX\_value*, which requires as operand either a reference to an [AutosarVariableInstance](#page-78-1) or a reference to an [AutosarOperationArgu](#page-78-0)[mentInstance](#page-78-0) whose value shall be evaluated. The return type of this function

• The function *TIMEX\_occurs*, which requires as operand a reference to the [Tim](#page-48-0)[ingDescriptionEvent](#page-48-0) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-179-1). It returns TRUE if the referenced timing event occurs

• The function *TIMEX\_hasOccurred*, which requires as operand a reference to the [TimingDescriptionEvent](#page-48-0) whose occurrence shall be evaluated. The return type of this function is [Boolean](#page-179-1). It returns TRUE if the referenced timing event has occurred *at least once* before or at the same point in time the expression is

• The function *TIMEX\_timeSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-48-0) whose occurrence shall be evaluated. The return type of this function is [Float](#page-196-2) and the unit is seconds. It returns the time difference between the point in time of the last occurrence of the refer-

— AUTOSAR CONFIDENTIAL —

enced event and the point in time the expression is evaluated.

[pression](#page-196-1) and adds the following functions to the expression language:

is [Numerical](#page-198-0) (see constraint [\[constr\\_4551\]](#page-74-0)).

at the point in time the expression is evaluated.

+variable 0..\*

+argument 0..\*

> «atpMixedString» TDEventOccurrenceExpressionFormula

<span id="page-73-0"></span>**5.6.1 Specifying an Occurrence Expression**

0..1

+occurrenceExpression

TDEventOccurrenceExpression

TimingDescription TimingDescription:: TimingDescriptionEvent

> {subsets atpReference}

evaluated.

74 of 219

+event 0..1

AUTOSAR CP Release 4.3.1

+variable 0..1 {subsets atpReference}

> +argument 0..1 {subsets atpReference}

> > FormulaExpression

• The function *TIMEX\_angleSinceLastOccurrence*, which requires as operand a reference to the [TimingDescriptionEvent](#page-48-0) whose occurrence shall be evaluated. The return type of this function is [Float](#page-196-2) and the unit is degree. It returns the angle of the crank shaft between the point in time of the last occurrence of

• The function *TIMEX\_modeActive* queries the [TimingModeInstance](#page-46-0) specified as argument. The return type of this function is [Boolean](#page-179-1). It returns TRUE if the specified mode declaration is *active* at the point in time the expression is

All operands required by the functions are references to model elements. Thus, [TDE](#page-77-1)[ventOccurrenceExpressionFormula](#page-77-1) requires references to the respective elements of type [TimingDescriptionEvent](#page-48-0), [AutosarVariableInstance](#page-78-1) and [Au](#page-78-0)[tosarOperationArgumentInstance](#page-78-0). Due to the atpMixedString nature of the [TDEventOccurrenceExpressionFormula](#page-77-1) several references can be used within

<span id="page-74-2"></span>**[constr\_4500] Restricted usage of functions** d The functions *TIMEX\_occurs*, *TIMEX\_hasOccurred*, *TIMEX\_timeSinceLastOccurrence*, *TIMEX\_angleSinceLastOccurrence*, and *TIMEX\_modeActive* can only be used for occurrence expressions, which are applied to events of type [TDEventComplex](#page-72-1). c

<span id="page-74-1"></span>**[constr\_4501] Application rule for the occurrence expression in [TDEventCom](#page-72-1)[plex](#page-72-1)** d The occurrence expression shall be specified such that it describes an *event* rather than a state. As a consequence the occurrence expression must ensure that a complex timing event *could* only occur at the occurrence time of one of the referenced

**[constr\_4502] Use references only as function operands** d The references to model elements (e.g. the *timing event* reference targeting [TimingDescriptionEvent](#page-48-0)) do have specific semantics. The usage of these references within the expression is *only*

<span id="page-74-0"></span>**[constr\_4551] Use only Numericals in [TDEventOccurrenceExpression](#page-77-0)** d The target data prototype of the instance references of [variable](#page-77-2) and [argument](#page-77-3) shall be

The example given below shows how to combine the functions mentioned above. The occurrence expression for a complex event called *EC* shall be described. Figure [5.14](#page-75-0)

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

the referenced event and the point in time the expression is evaluated.

evaluated, otherwise it returns FALSE.

the occurrence expression.

<span id="page-74-3"></span>[TimingDescriptionEvent](#page-48-0)s. c*()*

[Numerical](#page-198-0). c*()*

75 of 219

allowed as operand of the functions mentioned above. c*()*

sketches the AUTOSAR software component model of this example.

*()*

<span id="page-75-0"></span>**Figure 5.14: The software architecture used by the Occurrence Expression Example**

**Condition1** Either atomic timing event *E1* or *E2* must occur. In this example, *E1* and

**Condition3** The [VariableDataPrototype](#page-217-1)s called *DE1* and *DE2* must be received

The complex event *EC* would be described by the following occurrence expression:

TIMEX\_timeSinceLastOccurrence( /example/expression/E2 ) ) <= 0.0005

Due to the first condition the complex event *EC* can only occur when one of the atomic events *E1* or *E2* occurs at the point in time of evaluation. Thus, this expression satisfies

The corresponding AUTOSAR XML file fragment for the complex event *EC* has the

**Listing 5.1: AUTOSAR XML representation of the occurrence expression for the complex**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*E2* are atomic timing events which occur when the [VariableDataPrototype](#page-217-1) *DE1* and *DE2* are received on [PortPrototype](#page-199-0) called *Required Port* of the soft-

The complex event *EC* occurs when the following conditions are fulfilled:

**Condition2** [VariableDataPrototype](#page-217-1) called *DE3* must be greater than 3.

&& abs( TIMEX\_timeSinceLastOccurrence( /example/expression/E1 ) -

within a time interval of maximum 0.5 milliseconds.

ware component called *SW-C 1*.

( TIMEX\_occurs( /example/expression/E1 )

|| TIMEX\_occurs( /example/expression/E2 ) )

&& TIMEX\_value( /example/expression/EC/DE3 ) > 3

the semantics constraint defined in [\[constr\\_4501\]](#page-74-1).

**<SHORT-NAME>**example**</SHORT-NAME>**

//Condition 1

//Condition 2

//Condition 3

following appearance:

**event EC**

76 of 219

**<AR-PACKAGE>**

**<ELEMENTS>**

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

**</ELEMENTS> </AR-PACKAGE>**

77 of 219

**<TIMING-DESCRIPTIONS>**

**<TD-EVENT-COMPLEX>**

**<VARIABLES>**

**</VARIABLES>**

**<SHORT-NAME>**expression**</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E1**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**E2**</SHORT-NAME>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<AUTOSAR-VARIABLE-INSTANCE> <SHORT-NAME>**D3**</SHORT-NAME>**

**</AUTOSAR-VARIABLE-INSTANCE>**

EVENT-VARIABLE-DATA-PROTOTYPE"> /example/expression/E1</EVENT-REF>)

/example/expression/E1<EVENT-REF>))

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/example/

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

-VARIABLE-DATA-PROTOTYPE">

**<VARIABLE-INSTANCE-IREF>**...**</VARIABLE-INSTANCE-IREF>**

((TIMEX\_occurs(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">/example/expression/E1</EVENT-REF>) || TIMEX\_occurs(<EVENT-REF DEST="TD-EVENT-VARIABLE-DATA-PROTOTYPE">/example/expression/E2</EVENT-REF>))

TIMEX\_value(<VARIABLE-REF DEST="AUTOSAR-VARIABLE-INSTANCE ">/example/expression/EC/DE3 </VARIABLE-REF>) > 3

- TIMEX\_timeSinceLastOccurrence(<EVENT-REF DEST="TD-EVENT

abs(TIMEX\_timeSinceLastOccurrence(<EVENT-REF DEST="TD-

**<SHORT-NAME>**EC**</SHORT-NAME> <OCCURRENCE-EXPRESSION>**

*Class* **TDEventOccurrenceExpression**

*Attribute Type Mul. Kind Note*

[nArgumentInsta](#page-78-0)

[enceExpression](#page-77-1)

[Formula](#page-77-1)

*Base* ARObject

<span id="page-77-3"></span>argument [AutosarOperatio](#page-78-0)

[nce](#page-78-0)

formula [TDEventOccurr](#page-77-1)

mode [TimingModeInst](#page-46-0) [ance](#page-46-0)

<span id="page-77-2"></span>variable [AutosarVariable](#page-78-1) [Instance](#page-78-1)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is used to specify a filter on the occurrences of TimingDescriptionEvents by

the temporal characteristics of the occurrences of arbitrary timing events.

**Table 5.37: TDEventOccurrenceExpression**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Note* This is an extension of the FormulaExpression for the AUTOSAR Timing Extensions.

A TDEventOccurrenceExpressionFormula provides the means to express the temporal characteristics of timing event occurrences in correlation with specific

The formal definition of the extended functions (ExtUnaryFunctions) is described in

formula.

— AUTOSAR CONFIDENTIAL —

expression formula.

*Class* **atpMixedString TDEventOccurrenceExpressionFormula**

DescriptionEvents::TDEventOccurrenceExpression

variable and argument values.

*Attribute Type Mul. Kind Note*

*Base* ARObject, [FormulaExpression](#page-196-1)

[nArgumentInsta](#page-78-0)

argument [AutosarOperatio](#page-78-0)

[nce](#page-78-0)

event [TimingDescripti](#page-48-0) [onEvent](#page-48-0)

mode [TimingModeInst](#page-46-0) [ance](#page-46-0)

78 of 219

detail in the AUTOSAR Timing Extensions.

means of a TDEventOccurrenceExpressionFormula. Filter criteria can be variable and argument values, i.e. the timing event only occurs for specific values, as well as

<span id="page-77-0"></span>\* aggr An occurrence expression can reference an

referenced in the expression.

\* aggr An occurrence expression can reference an

referenced in the expression.

\* aggr An occurrence expression can reference an

<span id="page-77-1"></span>be referenced in the expression.

0..1 ref This is one particular argument value used in the

0..1 ref This is one particular mode used in the expression

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1 ref This is one particular timing description event used in the expression formula.

1 aggr This is the expression formula which is used to describe the occurrence expression.

instance references to

arbitrary number of OperationArgumentPrototypes in its expression. This association aggregates

OperationArgumentPrototypes which can be

arbitrary number of TimingModeInstances in its expression. This association aggregates instance references to ModeDeclaration which can be

arbitrary number of VariableDataPrototpyes in its expression. This association aggregates instance references to VariableDataPrototypes which can

DescriptionEvents::TDEventOccurrenceExpression

0..1 ref This is one particular variable value used in the

<span id="page-78-1"></span>expression formula.

is possible to reference a variable instance in the occurrence expression formula. The

• an element inside of a composite variable provided via a PortPrototype

DataPrototype 1 iref This is the reference to the instanceRef definition.

reference an argument instance in the occurrence expression formula. The argument

<span id="page-78-0"></span>**Table 5.39: AutosarVariableInstance**

• a whole argument used in an operation of a PortPrototype with

**Table 5.40: AutosarOperationArgumentInstance**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

• an element inside of a composite argument used in an operation of a

DataPrototype 1 iref This is the reference to the instanceRef definition.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing DescriptionEvents::TDEventOccurrenceExpression::InstanceRefsUsage *Note* This class represents a reference to an argument instance. This way it is possible to

instance can target to one of the following arguments:

PortPrototype with ClientServerInterface

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

**Table 5.38: TDEventOccurrenceExpressionFormula**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing DescriptionEvents::TDEventOccurrenceExpression::InstanceRefsUsage *Note* This class represents a reference to a variable instance within AUTOSAR. This way it

> variable instance can target to one of the following variables: • a variable provided via a PortPrototype as whole

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

*Class* **AutosarOperationArgumentInstance**

ClientServerInterface

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

variable [AutosarVariable](#page-78-1) [Instance](#page-78-1)

variableIns tance

operationA rgumentIns tance

79 of 219

*Class* **AutosarVariableInstance**

«atpDerived» +base 1 {redefines atpBase}

+contextPortPrototype

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+contextComponent

0..\* {ordered, subsets atpContextElement}

1 {subsets atpContextElement}

Identifiable

InstanceRefs::VariableInComponentInstanceRef

AtpPrototype

DataPrototypes::DataPrototype

1 {redefines atpTarget}

+variableInstance 1

DataPrototypes:: ApplicationCompositeElementDataPrototype

0..\* {ordered, subsets atpContextElement}

+contextDataPrototype

DataPrototypes::VariableDataPrototype

**Figure 5.15: The required context information to reference a variable instance within**

— AUTOSAR CONFIDENTIAL —

0..1 {subsets atpContextElement}

+rootVariableDataPrototype

AtpInstanceRef

AutosarVariableInstance

DataPrototypes:: AutosarDataPrototype

**AUTOSAR.**

80 of 219

+targetDataProtoype

AUTOSAR CP Release 4.3.1

AtpPrototype Composition:: SwComponentPrototype

> AtpBlueprintable AtpPrototype Components:: PortPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

> {redefines atpType}

Components:: SwComponentType

+type 1

«isOfType»

+base

0..1 {redefines atpBase}

+contextComponent

Identifiable

InstanceRefs::OperationArgumentInComponentInstanceRef

AtpPrototype

DataPrototypes::DataPrototype

1 {redefines atpTarget} AtpInstanceRef

PortInterface::ArgumentDataPrototype

0..1 {subsets atpContextElement}

+rootArgumentDataPrototype

+ serverArgumentImplPolicy :ServerArgumentImplPolicyEnum [0..1]

**Figure 5.16: The required context information to reference an operation argument in-**

The occurrence expression language is based on the syntax of the formula language defined in the Generic Structure Template [\[5\]](#page-10-7). It extends the language by additional functions and additional references to model elements. In the following, the implications of the extensions to the syntax are presented based on the grammar definition.

Note: The grammar defined for the formula language is not part of the listing below. It presents only the timing specific extensions of the formula language and the enhanced

**Listing 5.2: AUTOSAR Occurrence Expression Language**

— AUTOSAR CONFIDENTIAL —

+ direction :ArgumentDirectionEnum

DataPrototypes:: ApplicationCompositeElementDataPrototype

0..\* {ordered, subsets atpContextElement}

+contextDataPrototype

<span id="page-80-0"></span>**5.6.2 Occurrence Expression Language Syntax**

AutosarOperationArgumentInstance

+operationArgumentInstance 1

+targetDataPrototype

DataPrototypes:: AutosarDataPrototype

**stance within AUTOSAR.**

functions and references.

81 of 219

AUTOSAR CP Release 4.3.1

AtpPrototype Composition:: SwComponentPrototype

> AtpBlueprintable AtpPrototype Components:: PortPrototype

+contextPortPrototype

0..\* {ordered, subsets atpContextElement}

+contextOperation

+argument \* {ordered}

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

1 {subsets atpContextElement}

1 {subsets atpContextElement} AtpStructureElement Identifiable

PortInterface:: ClientServerOperation

«atpVariation»

ARElement AtpBlueprint AtpBlueprintable AtpType

> {redefines atpType}

Components:: SwComponentType

+type 1

«isOfType»

**ExtUnaryFuncName** : 'TIMEX\_value' |

;

<span id="page-81-0"></span>**5.6.3 Interpreting an Occurrence Expression**

filter or as a complex event.

[DataPrototype](#page-217-1). c*()*

82 of 219

<span id="page-81-1"></span>**5.6.3.1 Interpreting a Content Filter**

in time the atomic event occurs.

'TIMEX\_occurs' | 'TIMEX\_hasOccurred' |

'TIMEX\_modeActive'

'TIMEX\_timeSinceLastOccurrence' | 'TIMEX\_angleSinceLastOccurrence' |

Based on the specification mechanism described in the previous sections it is possible to use the occurrence expression formula to refine the timing specification to the intended precision. This section describes how such an occurrence expression has to be interpreted. The duty of the interpreter is to determine the occurrences of the [Tim](#page-48-0)[ingDescriptionEvent](#page-48-0) for which the occurrence expression is defined. This is done in two ways, depending on whether the occurrence expression is used as a content

In this case, the occurrence expression is defined for an atomic event. Only the unary timing function *TIMEX\_value(<reference to argument or variable>)* is allowed to be used for the content filter. On each occurrence of the atomic event the interpreter checks whether the content filter defined by the expression is fulfilled. This is done by

**AutosarVariableInstance** the value of the referenced variable is evaluated at the point

**AutosarOperationArgumentInstance** the value of the referenced argument is evalu-

<span id="page-81-3"></span>**[constr\_4552] Restricted usage of [AutosarVariableInstance](#page-78-1) for Content Filter** d If a content filter is defined for an atomic event then references to [Autosar-](#page-78-1)[VariableInstance](#page-78-1)s are only allowed if the atomic event is of type [TDEventVari](#page-51-1)[ableDataPrototype](#page-51-1). Only if such an atomic event occurs, the value of the variables can be evaluated. Thus, also the scope of the atomic event must be the same as the [AutosarVariableInstance](#page-78-1), meaning that they must point to the same [Variable-](#page-217-1)

<span id="page-81-2"></span>**[constr\_4503] Restricted usage of [AutosarOperationArgumentInstance](#page-78-0) for Content Filter** d If a content filter is defined for an atomic event then references to [AutosarOperationArgumentInstance](#page-78-0)s are only allowed if the atomic event is of type [TDEventOperation](#page-53-1). Only if such an atomic event occurs, the value of the operation arguments can be evaluated. Thus, also the scope of the atomic event must be the same as the [AutosarOperationArgumentInstance](#page-78-0), meaning that they must

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

evaluating the function *TIMEX\_value* based on its operand type:

ated at the point in time the atomic event occurs.

point to the same [ClientServerOperation](#page-189-1). Finally, references to an [Autosar-](#page-78-0)[OperationArgumentInstance](#page-78-0) with argument direction "out" are only allowed, if the atomic event of type [TDEventOperation](#page-53-1) refers either to the point in time when the operation call response has been sent (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-SENT) or to the point in time when the operation call response has been received (TD-EVENT-OPERATION-TYPE=OPERATION-CALL-RESPONSE-

In this case, the occurrence expression is defined for a complex event. All features of the occurrence expression language can be used for this expression type. At a specific point in time *t*, the interpreter evaluates the expression to determine if the complex

Considering the occurrence expression defined for the example given in Section [5.6.1,](#page-73-0) the interpreter "implements" a function *EC(t)* which returns TRUE, if the complex event

TIMEX\_timeSinceLastOccurrence( t, /example/expression/E2 ) ) <= 0.0005

Since the expression satisfies [\[constr\\_4501\]](#page-74-1), it must only be evaluated at occurrence times of *E1* or *E2*, because only then the complex event *EC* can occur and the expres-

As shown in the sketched trace in Figure [5.17](#page-83-0) the timing description events called *E1* and *E2* occur at different times. On the left hand side of this figure the two events occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E2* occurs. The result of the occurrence expression at this point in time, tevaluate respectively tE2, is TRUE. On the right hand side of this figure the two events do not occur within a time interval of 0.0005 seconds. The point in time the given occurrence expression is evaluated is the point in time the event *E1* occurs. The result of the occurrence expression at this point in time,

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

&& abs( TIMEX\_timeSinceLastOccurrence( t, /example/expression/E1 ) -

RECEIVED). c*()*

event has occurred.

EC occurs at time *t*:

sion can return TRUE.

tevaluate respectively tE1, is FALSE.

EC(t) =

83 of 219

<span id="page-82-0"></span>**5.6.3.2 Interpreting a Complex Event**

( TIMEX\_occurs( t, /example/expression/E1 )

|| TIMEX\_occurs( t, /example/expression/E2 ) ) && TIMEX\_value( t, /example/expression/EC/DE3 ) > 3

<span id="page-83-0"></span>**Figure 5.17: Trace showing various occurrences of the timing description events** *E1* **and**

Based on the several functions provided by the occurrence expression language, the

• the value of a referenced [AutosarOperationArgumentInstance](#page-78-0) at time *t*.

• the occurrences of a referenced [TimingDescriptionEvent](#page-48-0) at time *t* and be-

• Model analysis and simulation: In a deterministic system environment, occurrences of [TimingDescriptionEvent](#page-48-0)s can be determined offline, for example the point in time a frame will be transmitted in the static segment of a FlexRay

• Target trace: The required information can be gathered from a running system by recording the points in time a [TimingDescriptionEvent](#page-48-0) has occurred. For example, an ECU trace for [TDEventSwcInternalBehavior](#page-58-1) may contain a marker for each point in time a [RunnableEntity](#page-203-0) is activated, started or ter-

If the interpreter has the required information as input, the different functions provided

• TIMEX\_value(t, <reference to an [AutosarVariableInstance](#page-78-1)>) returns the

• TIMEX\_value(t, <reference to an [AutosarOperationArgumentInstance](#page-78-0)>)

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

by the occurrence expression language can be interpreted as follows:

returns the operation argument value at time *t*.

• the value of a referenced [AutosarVariableInstance](#page-78-1) at time *t*.

*E2***, as well as the value of the variable** *DE3***.**

fore.

network.

minated.

84 of 219

variable value at time *t*.

interpreter requires the following information from the system:

There are different ways to gather the required information:

• TIMEX\_occurs(t, <reference to a [TimingDescriptionEvent](#page-48-0)>) returns TRUE (or 1) if the referenced event has occurred at time *t*, else it returns FALSE (or 0).

• TIMEX\_hasOccurred(t, <reference to a [TimingDescriptionEvent](#page-48-0)>) returns TRUE (or 1) if the referenced event has occurred *at least once* before or at time

• TIMEX\_timeSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-48-0)[Event](#page-48-0)>) returns the time difference between *t* and the point in time of the last

• TIMEX\_angleSinceLastOccurrence(t, <reference to a [TimingDescription-](#page-48-0)[Event](#page-48-0)>) returns the angle difference between *t* and the point in time of the last

• TIMEX\_modeActive(t, <reference to a [TimingModeInstance](#page-46-0)>) returns TRUE (or 1) if the referenced mode is active at time *t*, else it returns FALSE (or 0).

<span id="page-84-1"></span>**[TPS\_TIMEX\_00002] Purpose of [TimingDescriptionEventChain](#page-85-0)** d The element [TimingDescriptionEventChain](#page-85-0) is used to specify a causal relationship between timing description events and their occurrences during the runtime of a system. c *[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00004,](#page-15-1) [RS\\_TIMEX\\_00005,](#page-15-2) [RS\\_TIMEX\\_00009\)](#page-16-7)*

A timing event chain describes a causal order for a set of functionally dependent timing events. Each event chain defines at least the relationship between two differing events, its *stimulus* and *response* [\[constr\\_4515\]](#page-86-0). This means that if the stimulus event occurs then the response event occurs after or in other words the response event follows if

> Identifiable TimingDescription

TimingDescriptionEventChain TimingDescriptionEvent

**Figure 6.1: TimingDescriptionEventChain**

— AUTOSAR CONFIDENTIAL —

+segment 1..\*

+stimulus

+response

1

1

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

occurrence of the referenced event. The unit of time is seconds.

occurrence of the referenced event. The unit of angle is degree.

<span id="page-84-0"></span>**6 Timing Description Event Chains**

and only if the stimulus event occurred before.

*t*.

85 of 219

*Class* **TimingDescriptionEventChain**

*Attribute Type Mul. Kind Note*

<span id="page-85-2"></span>response [TimingDescripti](#page-48-0) [onEvent](#page-48-0)

<span id="page-85-3"></span>segment [TimingDescripti](#page-85-0)

<span id="page-85-1"></span>stimulus [TimingDescripti](#page-48-0) [onEvent](#page-48-0)

86 of 219

[onEventChain](#page-85-0)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription

*Note* An event chain describes the causal order for a set of functionally dependent timing

**Table 6.1: TimingDescriptionEventChain**

Thus, by means of an event chain, the correlation between a stimulation of a system and its corresponding response can be explicitly described, and used as a formalized definition of the scope for timing constraints. This is important, because timing constraints refer to a specific part of the overall system's timing and need clear validity semantics. Figure [6.2](#page-86-1) shows an event chain "End-to-End Timing" describing the causal dependency between "Sensor" and "Actuator". The sequence of event chain segments shows the details of "End-to-End Timing" according to the AUTOSAR timing views.

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

arbitrary number of sub-chains, so called *event chain segments*. *Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingDescription](#page-20-1)

events. Each event chain has a well defined stimulus and response, which describe its start and end point. Furthermore, it can be hierarchically decomposed into an

> <span id="page-85-0"></span>1 ref The response event representing the point in time where the event chain is terminated.

> > **Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

1 ref The stimulus event representing the point in time where the event chain is activated.

number of sub-chains.

1..\* ref A composed event chain consists of an arbitrary

<span id="page-86-1"></span>**Figure 6.2: Example of an end-to-end event chain between sensor sampling and actuator**

<span id="page-86-0"></span>**[constr\_4515] Specifying stimulus and response in [TimingDescription-](#page-85-0)[EventChain](#page-85-0)** d The references between [TimingDescriptionEventChain](#page-85-0) and [TimingDescriptionEvent](#page-48-0) playing the role [stimulus](#page-85-1) and [response](#page-85-2) shall not ref-

**[constr\_4516] Specifying event chain segments** d If a [TimingDescription-](#page-85-0)[EventChain](#page-85-0) consists of further event chain segments then at least one sequence of event chain segments shall exists from the event chain's [stimulus](#page-85-1) to the [response](#page-85-2).

<span id="page-86-3"></span>**[constr\_4517] Referencing no further event chain segments** d If a [TimingDe](#page-85-0)[scriptionEventChain](#page-85-0) is not subdivided in further event chain segments, then the reference playing the role of [segment](#page-85-3) shall reference this [TimingDescription-](#page-85-0)[EventChain](#page-85-0). In other words, an event chain without any event chain segment shall

<span id="page-86-4"></span>**[constr\_4518] Specifying [stimulus](#page-85-1) event and [response](#page-85-2) event of first and last event chain segment** d The [stimulus](#page-85-1) event of the first event chain segment and the [response](#page-85-2) event of the last event chain segment shall reference the [stimulus](#page-85-1) and [response](#page-85-2) of the parent event chain the event chain segments directly belong to. c*()*

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-86-2"></span>erence the same [TimingDescriptionEvent](#page-48-0). c*()*

**access**

c*()*

reference itself. c*()*

87 of 219

The following subsections describe how to structure event chains for systems. Depending on the pre-conditions two different approaches can be distinguished: top-down

The decomposition respectively composition of event chains can be performed according to the software component hierarchy, but does not necessarily have to follow this hierarchy. The primary purpose is to increase respectively decrease granularity of the

Note that event chains are used in all AUTOSAR timing views and any composition and decomposition of event chains can be done across various AUTOSAR timing views.

In a first step the time critical path in the system is identified. This means that a causal relationship between a stimulus event and response event is described by an event chain. For this event chain a timing constraint is specified describing the time budget. The second step is to decompose this event chain into event chain segments which

Since event chain segments are event chains as well, these event chain segments can

Figure [6.3](#page-88-1) shows a time critical path between the event "requesting the brake pedal position" (*Stimulus*) and the event "making available the determined vehicle speed" (*Response*). This event chain (*EC*) is subject to a timing constraint, namely a [Laten](#page-111-0)[cyTimingConstraint](#page-111-0), and is budgeted accordingly. For example, the time budget

In subsequent steps of the development and with deeper knowledge about the system's dynamics, this event chain and its time budget can be split across the system's components. This results in the event chain segments *EC1*, *EC2* and *EC3* and their appropriate time budgets. The sum of these time budgets must not exceed the given

In the first step the system is build up based on available software components including timing descriptions. In the second step available event chains are connected with each other. This results in a sequence of event chains where the response event of one event chain plays the role of the stimulus event of the subsequent event chain. In the third step, a high-level event chain is specified based on a sequence of available event chains which play the role of event chain *segments*. For this high-level event chain a time budget must be specified. Finally, the aggregated time budget needs to

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

implies that the given time budget gets split — decomposed —, too.

for the event chain *EC* is constrained by a maximum latency of 2 ms.

<span id="page-87-0"></span>**6.1 Approach**

timing descriptions.

<span id="page-87-1"></span>**6.1.1 Decomposition**

time budget of 2 ms.

<span id="page-87-2"></span>**6.1.2 Composition**

88 of 219

be subject to further decomposition.

(decomposition) and bottom-up (composition).

be assessed if acceptable which means that the aggregated time budget must be equal

Figure [6.3](#page-88-1) shows the connected event chains *EC1*, *EC2* and *EC3*. For each event chain a time budget, using a [LatencyTimingConstraint](#page-111-0), is specified: The time budget of event chain *EC1* is 0.5 ms, of event chain *EC2* is 0.6 ms and of event chain *EC3* is 0.7 ms. The high-level event chain *EC* is a composition of the event chains *EC1*, *EC2* and *EC3*. The stimulus event of the high-level event chain is the event "requesting the brake pedal position" (*Stimulus*) and the response event of the high-level event chain is the event "making available the determined vehicle speed" (*Response*). Eventually, a time budget is assigned to the high-level event chain using a [Latency-](#page-111-0)[TimingConstraint](#page-111-0), for example 2 ms. This value is consistent with the aggregated

time budget of the event chain segments (0.5 ms + 0.6 ms + 0.7 ms = 1.8 ms).

<span id="page-88-1"></span>**Figure 6.3: Example of a composed and decomposed event chain**

A sequence or hierarchy of event chains can form complex structures. However, if one of the aforementioned approaches is correctly followed then there is only a handful

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-88-0"></span>**6.2 Patterns**

89 of 219

or less than the time budget of the high-level event chain.

of patterns applicable. These patterns are introduced in the following with a simple

The most frequently used pattern is the sequence of events. Such a sequence de-

<span id="page-89-2"></span>**Figure 6.4: Example of the "Sequence" pattern**

An example for this pattern is depicted in Figure [6.4.](#page-89-2) The event chains *EC1* through *EC3* define a causal relationship of events observed at a port of the software component called *Brake Pedal* and a port of the software component called *Vehicle Speed*

The "Fork" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [6.5,](#page-90-2) which shows a path that forks because the SW-C *Brake Controller* calculates the brake force value for each wheel (*EC5* through

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

common stimulus event and different response events.

scribes a succession of causally related events without an alternative path.

example.

<span id="page-89-0"></span>**6.2.1 Sequence**

*Determination*.

<span id="page-89-1"></span>**6.2.2 Fork**

*EC8*).

90 of 219

<span id="page-90-2"></span>**Figure 6.5: Example of the "Fork" and "Join" pattern**

The "Join" pattern describes the constellation where several event chains have one

The pattern is illustrated in Figure [6.5](#page-90-2) which shows a path that joins because the SW-C *Vehicle Speed Determination* aggregates the wheel speed values from individual

The "Alternative" pattern describes the constellation where more than one path between a stimulus and response event exists. This implies that at least one "Fork" is

The pattern is illustrated in Figure [6.6](#page-91-1) which shows that an event observed at a required port of the SW-C *Motion Arbiter* leads to an occurrence of an event either at the required port called *Deceleration* of the SW-C *Brake Controller*, or at the required port called *Acceleration* of the SW-C *Engine*. These alternative causal relationships are described by the event chains *EC2* and *EC4* in this figure. In either case, the deceleration or acceleration of the vehicle leads to the occurrence of an event at the provided port called *Vehicle Speed* of the SW-C *Vehicle Speed Determination* reporting the vehicle's speed. These alternative causal relationships are described by the event chains *EC3* and *EC5* which both reference the same response event. To fulfill the overall event

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

chain, only one of the alternative paths must have been occurred.

common response event and different stimulus events.

<span id="page-90-0"></span>**6.2.3 Join**

wheels (*EC13* through *EC16*).

followed by at least one "Join".

<span id="page-90-1"></span>**6.2.4 Alternative**

91 of 219

<span id="page-91-1"></span>**Figure 6.6: Example of the "Alternative" pattern**

The "Cycle" pattern describes the constellation where a path from the response event

The pattern is illustrated in Figure [6.7](#page-92-1) which shows three event chains *EC8*, *EC12* and *EC17* forming a cycle. The stimulus event of event chain *EC8* is the response event of event chain *EC17*; and the response event of event chain *EC12* is the stimulus event of event chain *EC17*. Event chain *EC8* and *EC12* reference the same event in different roles, namely response event from event chain *EC8* perspective and stimulus event

Note that an event chain referencing the same event for its stimulus and its response is forbidden according to the constraint [\[constr\\_4515\]](#page-86-0). As a consequence a cycle con-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

of an event chain leads to the stimulus of this event chain.

from the event chain *EC12* perspective.

sists of at least two event chains.

<span id="page-91-0"></span>**6.2.5 Cycle**

92 of 219

<span id="page-92-1"></span>**Figure 6.7: Example of the "Cycle" pattern**

Timing constraints can be applied either on Timing Description Events, on Timing Description Event Chains, or on an ordered list of Executable Entities. Applied to Timing Description Events a Timing Constraint classifies a single event or a group of events with a temporal restriction, for example a period, a latency or a time interval considered as synchronous. Also the direction has to be considered, which means in the semantics of the constraint it matters whether an event source (forward semantics) or an event sink (backward semantics) is considered. Applied to Timing Description Event Chains a condition or property for this event chain is set. As the event chain has a semantic of a directed acyclic graph, the direction is obvious, but it matters whether a single event chain or a group of event chains are constraint. Applied to an ordered list of Executable Entities, a Timing Constraint is a property, which means either the execution order or

Mentioned in context of a requirement specification, Timing Constraints can be used as functional requirements and therefore can be tested. For usage in context of a performance specification, Timing Constraints can be used as system properties or timing guarantees. The following table gives an overview over scope and usage of the

Event Triggering [TimingDescriptionEvent](#page-48-0) Specification of an activation

— AUTOSAR CONFIDENTIAL —

Model

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

different types of Timing Constraints described in the following chapters:

*Constraint Imposed on Use Case*

<span id="page-92-0"></span>**7 Timing Constraints**

an execution time.

93 of 219

Latency Timing [TimingDescriptionEventChain](#page-85-0) End-to-End path latency (in

**Table 7.1: Constraints**

<span id="page-93-1"></span>**[TPS\_TIMEX\_00003] [EventTriggeringConstraint](#page-94-3) specifies occurrence behavior respectively model** d The element [EventTriggeringConstraint](#page-94-3) is used to specify the particular occurrences of a given timing description event. c *[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00006,](#page-15-4) [RS\\_TIMEX\\_00008\)](#page-16-8)*

EventTriggeringConstraint

Identifiable Traceable TimingConstraint:: TimingConstraint

PeriodicEventTriggering SporadicEventTriggering ConcretePatternEventTriggering ArbitraryEventTriggering

**Figure 7.1: The different types of event triggerings**

— AUTOSAR CONFIDENTIAL —

<span id="page-93-2"></span>BurstPatternEventTriggering

AUTOSAR offers five basic types of event triggering as depicted in Figure [7.1.](#page-93-2)

[TimingDescriptionEvent](#page-48-0) Restriction

Age [TimingDescriptionEvent](#page-48-0) Restriction

Offset Timing [TimingDescriptionEvent](#page-48-0) Restriction Execution Order [ExecutableEntity](#page-194-1) Restriction Execution Time [ExecutableEntity](#page-194-1) Restriction

Synchronization Tim-

Synchronization Tim-

<span id="page-93-0"></span>**7.1 EventTriggeringConstraint**

ing

ing

94 of 219

AUTOSAR CP Release 4.3.1

reaction or max age seman-

TimingDescription TimingDescription:: TimingDescriptionEvent

+event 1

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

joins of event chains

tics)

[TimingDescriptionEventChain](#page-85-0) Restrictions for forks and

*Class* **EventTriggeringConstraint (abstract)**

about the occurrence of the event.

+ cseCode :CseCodeType + cseCodeFactor :Integer

*Attribute Type Mul. Kind Note*

<span id="page-94-3"></span>TriggeringConstraint

[Traceable](#page-216-0)

<span id="page-94-0"></span>**7.1.1 PeriodicEventTriggering**

*Class* **PeriodicEventTriggering**

the jitter.

95 of 219

TriggeringConstraint

*[RS\\_TIMEX\\_00015\)](#page-16-9)*

event [TimingDescripti](#page-48-0) [onEvent](#page-48-0)

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Event

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingConstraint,](#page-20-2)

**Table 7.2: EventTriggeringConstraint**

<span id="page-94-1"></span>**[TPS\_TIMEX\_00010] [PeriodicEventTriggering](#page-94-2) specifies periodic occurrences of events** d The element [PeriodicEventTriggering](#page-94-2) is used to specify the characteristics of a timing description event which occurs periodic. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00006,](#page-15-4) [RS\\_TIMEX\\_00008,](#page-16-8)*

EventTriggeringConstraint::PeriodicEventTriggering

MultidimensionalTime::MultidimensionalTime

<span id="page-94-2"></span>**Figure 7.2: PeriodicEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Event

*Base* ARObject, [EventTriggeringConstraint,](#page-94-3) Identifiable, MultilanguageReferrable,

occurrence pattern, given by the period attribute.

Referrable, [TimingConstraint,](#page-20-2) [Traceable](#page-216-0)

*Attribute Type Mul. Kind Note*

*Note* The PeriodicEventTriggering describes the behavior of an event with a strict periodic

— AUTOSAR CONFIDENTIAL —

Additionally, it is possible to soften the strictness of the periodic occurrence behavior by specifying a jitter, so that there can be a deviation from the period up to the size of

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+period 1 +jitter 1 +minimumInterArrivalTime 1

The occurrence behavior can only be determined when a mapping from the timing events to the implementation can be obtained. However, such an occurrence

behavior can also be described by the modeler as an assumption or as a requirement

1 ref The referenced timing event

EventTriggeringConstraint

*Note* Describes the occurrence behavior of the referenced timing event.

1 aggr The maximum jitter of the periodic event

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=30

consecutive occurrences of the associated event.

1 aggr The minimum time distance between two

1 aggr The period of the event occurrence.

occurrence.

**Table 7.3: PeriodicEventTriggering**

**Period** This parameter [period](#page-95-0) specifies the periodic distance between subsequent

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-95-2) speci-

<span id="page-95-3"></span>**[constr\_4543] Maximum value of the parameter [minimumInterArrivalTime](#page-95-2)** d The value of the parameter [minimumInterArrivalTime](#page-95-2) shall be less than or equal

Let t<sup>n</sup> be the point-in-time of the n-th occurrence of the event. A Periodic Event Triggering Constraint is satisfied if, and only if at least one reference point-in-time treference exists such that for every occurrence of the event at t<sup>n</sup> the following holds true: treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter and for all of those event occurrences the minimum distance shall be less than or equal to [mini-](#page-95-2)

∃treference | ∀n : treference + (n − 1)period ≤ t<sup>n</sup> ≤ treference + (n − 1)period + jitter

Figure [7.3](#page-96-1) illustrates the parameters of the [PeriodicEventTriggering](#page-94-2). The upper part of this figure shows the case that the value of [jitter](#page-95-1) is less than the value of the

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

fies the minimum distance between subsequent occurrences of the event. Note, that if the value of the parameter [minimumInterArrivalTime](#page-95-2) is less than the value of the parameter [period](#page-95-0) minus the value of the parameter [jitter](#page-95-1), then the parameter [minimumInterArrivalTime](#page-95-2) has no effect on the properties of

**Jitter** This parameter [jitter](#page-95-1) specifies the maximum deviation from the period.

The Periodic Event Triggering is characterized by the following parameters:

The listed parameters are required ones and are described in the following.

*Attribute Type Mul. Kind Note*

Multidimensiona

• Minimum Inter-Arrival Time

occurrences of the event.

the value of the parameter [period](#page-95-0). c*()*

[mumInterArrivalTime](#page-95-2).

96 of 219

the periodic event triggering constraints.

AND ∀n : tn+1 − t<sup>n</sup> ≤ minimumInterArrivalT ime

<span id="page-95-1"></span>jitter Multidimensiona lTime

lTime

<span id="page-95-0"></span>period Multidimensiona lTime

<span id="page-95-2"></span>minimumIn terArrivalTi

• Period

• Jitter

me

parameter [period](#page-95-0); whereas the lower part of this figure shows the case that the value

<span id="page-96-1"></span>**Figure 7.3: Parameters characterizing the Periodic Event Triggering**

A Periodic Event Triggering Constraint is specified with the following parameters: [pe](#page-95-0)[riod](#page-95-0) is six milliseconds (6ms) and [jitter](#page-95-1) is two milliseconds (2ms). In other words, one imposes a timing constraint on an event to occur every six milliseconds and specifies that a deviation of two milliseconds is tolerable. In addition, it is assumed that the [minimumInterArrivalTime](#page-95-2) is one millisecond (1ms) and therefore has no impact on the timing of the event's occurrences. This timing constraint is shown in Figure [7.4.](#page-96-2) The repeating gray-colored rectangles in this figure indicate the time intervals during which the event may occur; in other words it marks the subsequent time intervals the

<span id="page-96-2"></span>**Figure 7.4: Example of a Periodic Event Triggering Constraint**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-96-0"></span>**7.1.1.1 Examples**

event is expected to occur.

97 of 219

of [jitter](#page-95-1) is greater than or equal the value of the parameter [period](#page-95-0).

The following figures show various event occurrences recorded during the observation of a system subject to analysis. The time interval for the observation is given by tend−observation−tstart−observation. In the given example the system is observed for a period

The subsequent event occurrences shown in Figure [7.5](#page-97-0) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-95-0) and

<span id="page-97-0"></span>**Figure 7.5: Event occurrences satisfying the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [7.6](#page-97-1) satisfy the given periodic event triggering constraint, because all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-95-0) and [jitter](#page-95-1). In contrast to the example shown in Figure [7.5](#page-97-0) the reference point-in-time is

<span id="page-97-1"></span>**Figure 7.6: Event occurrences satisfying the given Period Event Triggering Constraint shown in the example at the beginning of this subsection, but with another reference**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**shown in the example at the beginning of this subsection.**

of 33.6 milliseconds.

[jitter](#page-95-1).

another one.

**point-in-time** treference**.**

98 of 219

The subsequent event occurrences shown in Figure [7.7](#page-98-0) violate the given periodic event triggering constraint, because the fifth occurrence of the event does not happen in its corresponding time interval given by [period](#page-95-0) and [jitter](#page-95-1). In other words, there does not exist a reference point-in-time that ensures that all occurrences of the event observed during the observation time interval happen in their corresponding time interval given by [period](#page-95-0) and [jitter](#page-95-1). And this results in a violation of the parameters [period](#page-95-0)

<span id="page-98-0"></span>**Figure 7.7: Event occurrences violating the given Period Event Triggering Constraint**

The subsequent event occurrences shown in Figure [7.8](#page-98-1) violate the given periodic event triggering constraint, because the fourth occurrence of the event does not happen in its corresponding time interval given by [period](#page-95-0) and [jitter](#page-95-1). In other words, the fourth occurrence of the event happens in the time interval the fifth occurrence of the event

<span id="page-98-1"></span>**Figure 7.8: Event occurrences satisfying the given Period Event Triggering Constraint**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**shown in the example at the beginning of this subsection.**

happens and therefore violates the specified [jitter](#page-95-1).

**shown in the example at the beginning of this subsection.**

and [jitter](#page-95-1).

99 of 219

EventTriggeringConstraint

<span id="page-99-0"></span>**7.1.2 SporadicEventTriggering**

+ cseCode :CseCodeType + cseCodeFactor :Integer

*Class* **SporadicEventTriggering**

<span id="page-99-6"></span>jitter Multidimensiona lTime

lTime

lTime

<span id="page-99-5"></span>period Multidimensiona lTime

<span id="page-99-3"></span>maximumI nterArrival Time

<span id="page-99-4"></span>minimumIn terArrivalTi

me

100 of 219

TriggeringConstraint

occasionally or singly.

Multidimensiona

Multidimensiona

*Attribute Type Mul. Kind Note*

Referrable, [TimingConstraint,](#page-20-2) [Traceable](#page-216-0)

<span id="page-99-1"></span>**[TPS\_TIMEX\_00011] [SporadicEventTriggering](#page-99-2) specifies sporadic occurrences of events** d The element [SporadicEventTriggering](#page-99-2) is used to specify the characteristics of a timing description event which occurs sporadic. c *[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00006,](#page-15-4) [RS\\_TIMEX\\_00008\)](#page-16-8)*

EventTriggeringConstraint::SporadicEventTriggering

MultidimensionalTime::MultidimensionalTime

<span id="page-99-2"></span>**Figure 7.9: SporadicEventTriggering**

0..1 aggr The maximum jitter of the sporadic event

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=40

1 aggr The minimum time distance between two

0..1 aggr The period of the event occurrence.

**Table 7.4: SporadicEventTriggering**

This is a generalization of the periodic event triggering described in subsection [7.1.1.](#page-94-0) The difference is that the event can, but not necessarily must occur. For this rea-

— AUTOSAR CONFIDENTIAL —

1 aggr The maximum time distance between two

Jitter=max |nthPeriod - standardPeriod|

consecutive occurrences of the associated event.

consecutive occurrences of the associated event.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

occurrence.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Event

*Note* The SporadicEventTriggering describes the behavior of an event which occurs

*Base* ARObject, [EventTriggeringConstraint,](#page-94-3) Identifiable, MultilanguageReferrable,

+jitter 0..1 +minimumInterArrivalTime 1 +maximumInterArrivalTime 1 +period 0..1

son, there is one additional parameter required for the specification of the [Spo](#page-99-2)[radicEventTriggering](#page-99-2), namely the [maximumInterArrivalTime](#page-99-3), which spec-

The first two parameters are required ones and the last two parameters are optional. These parameters are described in the following and Figure [7.10](#page-100-2) illustrates the param-

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-99-4) specifies the minimum distance between subsequent occurrences of the event.

**Maximum Inter-Arrival Time** This parameter [maximumInterArrivalTime](#page-99-3) specifies the maximum distance between subsequent occurrences of the event.

**Period** This optional parameter [period](#page-99-5) specifies the periodic distance between sub-

**Jitter** This optional parameter [jitter](#page-99-6) specifies the maximum deviation from the pe-

<span id="page-100-2"></span>**Figure 7.10: Parameters characterizing the Sporadic Event Triggering**

<span id="page-100-1"></span>**[TPS\_TIMEX\_00012] [ConcretePatternEventTriggering](#page-101-0) specifies concrete [p](#page-101-0)attern of occurrences of events** d The element [ConcretePatternEventTrig-](#page-101-0)

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ifies the largest possible time distance between two event occurrences.

• Minimum Inter-Arrival Time

• Maximum Inter-Arrival Time

eters of the [SporadicEventTriggering](#page-99-2).

sequent occurrences of the event.

<span id="page-100-0"></span>**7.1.3 ConcretePatternEventTriggering**

• Period

• Jitter

riod.

101 of 219

The Sporadic Event Triggering is characterized by the following parameters:

EventTriggeringConstraint

[gering](#page-101-0) is used to specify the characteristics of a timing description event which occurs as a concrete pattern. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00006,](#page-15-4)*

ConcretePatternEventTriggering

<span id="page-101-0"></span>MultidimensionalTime

**Figure 7.11: ConcretePatternEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Event

*Note* The ConcretePatternEventTriggering describes the behavior of an event, which

1..\* aggr The offset for each occurrence of the event in the

0..1 aggr The optional parameter "Pattern Jitter" specifies

the parameter "Pattern Period".

**Tags:** xml.sequenceOffset=20

0..1 aggr The optional parameter "Pattern Period" specifies

the time distance between the beginnings of subsequent repetitions of the given concrete

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

1 aggr The length of the observed time interval.

**Tags:** xml.name=TIME-VALUE; xml.role

Element=true; xml.sequenceOffset=10; xml.type

the deviation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with

specified time interval.

Element=false

pattern.

**Table 7.5: ConcretePatternEventTriggering**

The Concrete Pattern Event Triggering is characterized by the following parameters:

— AUTOSAR CONFIDENTIAL —

*Base* ARObject, [EventTriggeringConstraint,](#page-94-3) Identifiable, MultilanguageReferrable,

occurs following a precisely known pattern.

Referrable, [TimingConstraint,](#page-20-2) [Traceable](#page-216-0)

+offset 1..\* +patternLength 1 +patternPeriod 0..1 +patternJitter 0..1

This describes events which occur following a known pattern.

+ cseCode :CseCodeType + cseCodeFactor :Integer

*Class* **ConcretePatternEventTriggering**

TriggeringConstraint

*Attribute Type Mul. Kind Note*

Multidimensiona

Multidimensiona

Multidimensiona

<span id="page-101-2"></span>offset Multidimensiona lTime

lTime

lTime

lTime

• Pattern Length

<span id="page-101-4"></span>patternJitte

<span id="page-101-1"></span>patternLen

<span id="page-101-3"></span>patternPeri

102 of 219

r

gth

od

*[RS\\_TIMEX\\_00008\)](#page-16-8)*

The first two parameters are required ones, whereas the two last parameters are optional. The parameters are described in the following and are illustrated in Figure [7.12](#page-103-0)

**Pattern Length** This parameter [patternLength](#page-101-1) specifies the time interval the pat-

**Offset** This parameter [offset](#page-101-2) specifies a list of point-in-times in the time interval

**Pattern Period** This optional parameter [patternPeriod](#page-101-3) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

**Pattern Jitter** This optional parameter [patternJitter](#page-101-4) specifies the maximum devi-

The constraints listed below apply to the [ConcretePatternEventTriggering](#page-101-0) and

<span id="page-102-0"></span>**[constr\_4519] Specifying [patternLength](#page-101-1)** d The [patternLength](#page-101-1) shall be speci-

<span id="page-102-1"></span>**[constr\_4544] Specifying [patternLength](#page-101-1), [patternJitter](#page-101-4) and [patternPe](#page-101-3)[riod](#page-101-3)** d The pattern length, pattern jitter and pattern period shall be specified such that the following holds: [patternLength](#page-101-1) + [patternJitter](#page-101-4) < [patternPeriod](#page-101-3). c

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

fied such that the following holds: 0 ≤ max([offset](#page-101-2)) ≤ [patternLength](#page-101-1). c*()*

shall be considered when using this event triggering constraint.

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-101-3)

given by the parameter [patternLength](#page-101-1) at which the event occurs.

• Offset

and Figure [7.13.](#page-103-1)

[riod](#page-101-3).

*()*

103 of 219

• Pattern Period

• Pattern Jitter

tern occurs in.

<span id="page-103-0"></span>**Figure 7.12: Parameters characterizing the Concrete Pattern Event Triggering**

<span id="page-103-1"></span>**Figure 7.13: Parameters characterizing the Concrete Pattern Event Triggering when pe-**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**riodically being repeated**

104 of 219

EventTriggeringConstraint

<span id="page-104-1"></span>**7.1.4 BurstPatternEventTriggering**

by the following parameters:

• Minimum Inter Arrival Time

• Maximum Number of Occurrences

• Minimum Number of Occurrences

+ maxNumberOfOccurrences :PositiveInteger + minNumberOfOccurrences :PositiveInteger [0..1]

+ cseCode :CseCodeType + cseCodeFactor :Integer

*Class* **BurstPatternEventTriggering**

TriggeringConstraint

activation scenario.

*Attribute Type Mul. Kind Note*

• Pattern Length

• Pattern Period

• Pattern Jitter

optional.

<span id="page-104-3"></span>maxNumb erOfOccurr ences

105 of 219

<span id="page-104-2"></span>**[TPS\_TIMEX\_00013] [BurstPatternEventTriggering](#page-104-0) specifies burst of occurrences of events** d The element [BurstPatternEventTriggering](#page-104-0) is used to specify the characteristics of a timing description event which occurs as a burst. c *[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00006,](#page-15-4) [RS\\_TIMEX\\_00008\)](#page-16-8)*

The purpose of the [BurstPatternEventTriggering](#page-104-0) is to describe a burst of occurrences of one and the same event. The Burst Pattern Event Triggering is characterized

The first three parameters are required ones, whereas the last three parameters are

EventTriggeringConstraint::BurstPatternEventTriggering

<span id="page-104-0"></span>MultidimensionalTime::MultidimensionalTime

**Figure 7.14: BurstPatternEventTriggering**

*Note* A BurstPatternEventTriggering describes the maximum number of occurrences of the

— AUTOSAR CONFIDENTIAL —

same event in a given time interval. This is typically used to model a worst case

PositiveInteger 1 attr The maximum number of event occurrences within

the given time interval.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Event

*Base* ARObject, [EventTriggeringConstraint,](#page-94-3) Identifiable, MultilanguageReferrable,

Referrable, [TimingConstraint,](#page-20-2) [Traceable](#page-216-0)

+patternLength 1 +minimumInterArrivalTime 1 +patternPeriod 0..1 +patternJitter 0..1

PositiveInteger 0..1 attr The minimum number of event occurrences within

the given time interval.

given time interval.

**Table 7.6: BurstPatternEventTriggering**

The parameters are described in the following and are illustrated in Figure [7.15](#page-106-0) and

**Pattern Length** This parameter [patternLength](#page-105-0) specifies the duration of the time

**Minimum Inter-Arrival Time** This parameter [minimumInterArrivalTime](#page-105-1) speci-

**Maximum Number of Occurrences** This parameter [maxNumberOfOccurrences](#page-104-3)

**Minimum Number of Occurrences** This optional parameter [minNumberOfOccur-](#page-105-2)

**Pattern Period** This optional parameter [patternPeriod](#page-105-3) specifies the time distance between the beginnings of subsequent repetitions of the given burst pattern.

— AUTOSAR CONFIDENTIAL —

[rences](#page-105-2) specifies the minimum number of times the event occurs within the given time interval. In other words, this parameter specifies the least number of times the event occurs in the given time interval. The value zero (0) for this parameter

interval within which the event repeatedly occurs. The event occurs at arbitrary

fies the minimum distance between subsequent occurrences of the event within

specifies the maximum number of times the event can occur within the time interval. In other words, the event may never occur or any number of times between one (1) and the specified maximum number of occurrences. If the parameter [minNumberOfOccurrences](#page-105-2) is specified then the event occurs at least the number of times specified by [minNumberOfOccurrences](#page-105-2) and at maximum by

**Tags:** xml.sequenceOffset=10

1 aggr The parameter "Minimum Inter-Arrival Time"

0..1 aggr The optional parameter "Pattern Jitter" specifies

the parameter "Pattern Period".

1 aggr The parameter "Pattern Length" specifies the

0..1 aggr The optional parameter "Pattern Period" specifies

specifies the minimum distance between subsequent occurrences of the event within the

the deviation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with

duration of the time interval within which the event repeatedly occurs. The event occurs at arbitrary points in time within the given time interval.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

the time distance between the beginnings of subsequent repetitions of the given burst pattern.

*Attribute Type Mul. Kind Note*

Multidimensiona

Multidimensiona

Multidimensiona

Multidimensiona

points in time within the given time interval.

lTime

lTime

lTime

lTime

the given time interval.

[maxNumberOfOccurrences](#page-104-3).

is permitted.

106 of 219

<span id="page-105-2"></span>minNumbe rOfOccurre nces

<span id="page-105-1"></span>minimumIn terArrivalTi

<span id="page-105-4"></span>patternJitte

<span id="page-105-0"></span>patternLen

<span id="page-105-3"></span>patternPeri

Figure [7.16.](#page-107-2)

me

r

gth

od

**Pattern Jitter** This optional parameter [patternJitter](#page-105-4) specifies the maximum devi-

The constraints listed below apply to the [BurstPatternEventTriggering](#page-104-0) and shall

<span id="page-106-1"></span>**[constr\_4505] Specifying minimum and maximum number of occurrences** d The minimum and maximum number of occurrences shall be specified such that the following holds: 0 ≤ [minNumberOfOccurrences](#page-105-2) ≤ [maxNumberOfOccurrences](#page-104-3). c

**[constr\_4506] Specifying minimum inter-arrival time and pattern length** d The minimum inter-arrival time and pattern length shall be specified such that the following

<span id="page-106-3"></span>**[constr\_4507] Specifying pattern length, pattern jitter and patter period** d The pattern length, pattern jitter and pattern period shall be specified such that the following

<span id="page-106-0"></span>**Figure 7.15: Parameters characterizing the Burst Pattern Event Triggering**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

be considered when using this event triggering constraint.

holds: 0 < [minimumInterArrivalTime](#page-105-1) ≤ [patternLength](#page-105-0). c*()*

holds: [patternLength](#page-105-0) + [patternJitter](#page-105-4) < [patternPeriod](#page-105-3). c*()*

[riod](#page-105-3).

<span id="page-106-2"></span>*()*

107 of 219

ation of the time interval's starting point from the beginning of the given period. This parameter is only applicable in conjunction with the parameter [patternPe-](#page-105-3)

<span id="page-107-2"></span>**Figure 7.16: Parameters characterizing the Burst Pattern Event Triggering when periodi-**

<span id="page-107-1"></span>**[TPS\_TIMEX\_00014] [ArbitraryEventTriggering](#page-108-0) specifies arbitrary occurrences of an event** d The element [ArbitraryEventTriggering](#page-108-0) is used to specify the characteristics of a timing description event which occurs arbitrary. c *[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00006,](#page-15-4) [RS\\_TIMEX\\_00008\)](#page-16-8)*

MultidimensionalTime::MultidimensionalTime

+confidenceInterval

0..\*

+minimumDistance 1..\* +lowerBound 1 +upperBound 1

**Figure 7.17: ArbitraryEventTriggering**

— AUTOSAR CONFIDENTIAL —

This describes the occasional occurrence of a timing event.

EventTriggeringConstraint::ArbitraryEventTriggering

+ cseCode :CseCodeType + cseCodeFactor :Integer

108 of 219

EventTriggeringConstraint

+maximumDistance 1..\*

**cally being repeated**

<span id="page-107-0"></span>**7.1.5 ArbitraryEventTriggering**

AUTOSAR CP Release 4.3.1

EventTriggeringConstraint:: ConfidenceInterval

+ propability :Float

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **ArbitraryEventTriggering**

runtime.

[val](#page-108-1)

lTime

lTime

*Class* **ConfidenceInterval**

lTime

lTime

*Base* ARObject

lowerBoun

upperBoun

109 of 219

d

d

TriggeringConstraint

*Attribute Type Mul. Kind Note*

Multidimensiona

Multidimensiona

occurrences with a given probability.

confidence Interval

<span id="page-108-3"></span>maximum Distance

<span id="page-108-2"></span>minimumDi stance

<span id="page-108-0"></span>TriggeringConstraint

irregularly or randomly.

*Attribute Type Mul. Kind Note*

[ConfidenceInter](#page-108-1)

Multidimensiona

Multidimensiona

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Event

*Note* The ArbitraryEventTriggering describes that an event occurs occasionally, singly,

*Base* ARObject, [EventTriggeringConstraint,](#page-94-3) Identifiable, MultilanguageReferrable,

Referrable, [TimingConstraint,](#page-20-2) [Traceable](#page-216-0)

The primary purpose of this event triggering is to abstract event occurrences captured by data acquisition tools (background debugger, trace analyzer, etc.) during system

\* aggr List of confidence intervals.

event occurrences.

Element=false

Element=false

<span id="page-108-1"></span>**Table 7.7: ArbitraryEventTriggering**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Event

*Note* Additionally to the list of measured distances of event occurrences, a confidence

interval can be specified for the expected distance of two consecutive event

propability [Float](#page-196-2) 1 attr The probability for the measured lower and upper

— AUTOSAR CONFIDENTIAL —

event occurrences.

**Tags:** xml.sequenceOffset=30

1..\* aggr The nth array element describes the maximum

1..\* aggr The nth array element describes the minimum

distance that can be observed for a sample of n+1

This is an array with an identical number of elements as for the minimumDistance.

**Tags:** xml.name=TIME-VALUE; xml.role

This is an array with an identical number of elements as for the maximumDistance.

**Tags:** xml.name=TIME-VALUE; xml.role

1 aggr The lower bound of the expected distance of two consecutive event occurrences.

bound of the confidence interval.

1 aggr The upper bound of the expected distance of two consecutive event occurrences.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Element=true; xml.sequenceOffset=10; xml.type

Element=true; xml.sequenceOffset=20; xml.type

distance that can be observed for a sample of n+1

is used to specify the amount of

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Attribute Type Mul. Kind Note*

• Minimum Distance

• Maximum Distance

<span id="page-109-0"></span>**7.2 LatencyTimingConstraint**

<span id="page-109-3"></span><sup>1</sup>A synonym for delay

110 of 219

d The element [LatencyTimingConstraint](#page-111-0)[1](#page-109-3)

**Table 7.8: ConfidenceInterval**

In contrast to the [ConcretePatternEventTriggering](#page-101-0), this event triggering is not as strict to the occurrence of an event, but generally describes event occurrences.

These parameters are required ones and are described in the following. Figure [7.18](#page-109-2)

**Minimum Distance** The parameter [minimumDistance](#page-108-2) specifies the minimum dis-

**Maximum Distance** The parameter [maximumDistance](#page-108-3) specifies the maximum dis-

<span id="page-109-2"></span>**Figure 7.18: Parasmeters characterizing the Arbitrary Event Triggering**

<span id="page-109-1"></span>**[TPS\_TIMEX\_00004] [LatencyTimingConstraint](#page-111-0) specifies latency constraints**

time that elapses between the occurrence of any two timing description events. c *[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00012,](#page-16-10) [RS\\_TIMEX\\_00015\)](#page-16-9)*

— AUTOSAR CONFIDENTIAL —

tance between n subsequent event occurrences, and n = 2, 3, 4, ...

tance between n subsequent event occurrences, and n = 2, 3, 4, ...

The Arbitrary Event Triggering is characterized by the following parameters:

illustrates the parameters of the [ArbitraryEventTriggering](#page-108-0).

For example, this can be the time it takes for a packet of data on a bus network to get from one designated point to another, or the time it takes for a task to be executed on

In the timing specification a [LatencyTimingConstraint](#page-111-0) is associated with one [TimingDescriptionEventChain](#page-85-0), and specifies the minimum and/or maximum time duration between the occurrence of the stimulus and the occurrence of the corresponding response of that chain. However, in multi-rate networks, data can get lost or get duplicated because of potential different producer and consumer periods. Data loss occurs, if the consumer's period is greater than the producer's period (undersampling). Accordingly, data duplication occurs, if the consumer's period is smaller than

<span id="page-110-0"></span>**Figure 7.19: Loss and duplication of data due to under- and oversampling.**

Considering under- and oversampling, two end-to-end latency semantics are of interest for automotive systems and can thus be expressed with the AUTOSAR timing extensions. These are the *age* of a certain response and the *reaction* to a certain stimulus.

The *data age timing constraint* is mainly important in control engineering, but may appear in all domains. Here the focus is from the response perspective rather than from the stimulus perspective. In other words, the assumption is that last is best, i.e., it is accepted/tolerated that a value is overwritten along the path from stimulus to response. When for example an actuator value is periodically updated, it is of importance that the corresponding input values are not too old. In this case the constrained time of

The *reaction time constraint* is utilized when the first reaction to a stimulus is of importance. This is usually the case in body electronics, but may also be the case in other domains. One example is the time it takes from a button is pressed to the light is switched on. Another example, from the chassis domain, is the time from the brake pedal is pressed until the brakes are activated. In both cases the constrained time of importance is the delay from a given stimulus to the first corresponding response.

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

importance is the delay from the latest stimulus to a given response.

the producer's period (oversampling). This is depicted in figure [7.19.](#page-110-0)

a processor.

111 of 219

Identifiable Traceable TimingConstraint:: TimingConstraint

+minimum 1 +maximum 1 +nominal 1 +stimulus 1 +response 1

<span id="page-111-0"></span>**Figure 7.20: Latency constraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Latency

age of a certain response and the reaction to a certain stimulus.

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingConstraint,](#page-20-2)

response event of the associated event chain is required.

*Note* This constraint type restricts the time duration between the occurrence of the stimulus and the occurrence of the corresponding response of that chain.

Two latency constraint types are of interest for automotive systems. These are the

chain.

chain.

— AUTOSAR CONFIDENTIAL —

In contrast to OffsetTimingConstraint, a causal dependency between the stimulus and

1 attr The specific type of this latency constraint

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

1 aggr The minimum latency between the occurrence of the stimulus and the occureence of the

1 aggr The maximum latency between the occurrence of the stimulus and the occureence of the

corresponding response of the associatied event

corresponding response of the associatied event

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

LatencyTimingConstraint + latencyConstraintType :LatencyConstraintTypeEnum

MultidimensionalTime::MultidimensionalTime

*Class* **LatencyTimingConstraint**

[Traceable](#page-216-0)

<span id="page-111-2"></span>maximum Multidimensiona lTime

<span id="page-111-1"></span>minimum Multidimensiona lTime

[LatencyConstrai](#page-112-1) [ntTypeEnum](#page-112-1)

latencyCon straintType

112 of 219

*Attribute Type Mul. Kind Note*

TimingConstraint

«enumeration» LatencyConstraintTypeEnum

> + cseCode :CseCodeType + cseCodeFactor :Integer

 reaction age

AUTOSAR CP Release 4.3.1

TimingDescription

TimingDescription

TimingDescription:: TimingDescriptionEventChain

+segment 1..\*

+scope 1

TimingDescription::TimingDescriptionEvent

1 aggr The nominal latency between the occurrence of the stimulus and the occureence of the

**Tags:** xml.sequenceOffset=30

1 ref The event chain that defines the scope of the

chain.

<span id="page-112-1"></span>constraint.

event of the associated event chain. Given a certain response event, the age

event of the associated event chain. Given a certain stimulus event, the reaction

**Table 7.9: LatencyTimingConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Latency

age In this case, the latency constraint is seen from the perspective of the response

reaction In this case, the latency constraint is seen from the perspective of the stimulus

**Table 7.10: LatencyConstraintTypeEnum**

The attributes [minimum](#page-111-1), [maximum](#page-111-2), and [nominal](#page-112-2) of a [LatencyTimingConstraint](#page-111-0) can be used to define a lower and upper bound, as well as a nominal value for the

• In systems without over- and undersampling, *age* and *reaction* are the same. But timing constraints are implementation-independent. Thus, at specification time when the implementation is not necessarily known, the correct latency constraint

• The minimum reaction and the minimum age latency of an event chain are always

Sometimes it is necessary to specify the age of data, when it arrives at a component on its required port with [SenderReceiverInterface](#page-208-1). If the sender of the data is known, a [TimingDescriptionEventChain](#page-85-0) can be defined from the sender to the

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The application of latency constraints leads to some interesting observations:

*Note* This is used to describe the type of the latency timing constraint.

interval of the latest stimulus is constrained.

interval of the first response is constrained.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

corresponding response of the associatied event

*Attribute Type Mul. Kind Note*

<span id="page-112-2"></span>nominal Multidimensiona lTime

scope [TimingDescripti](#page-85-0)

*Literal Description*

[onEventChain](#page-85-0)

*Enumeration* **LatencyConstraintTypeEnum**

latency of the event chain in the scope.

semantics has to be specified.

equal.

113 of 219

<span id="page-112-0"></span>**7.3 AgeConstraint**

TimingConstraint

TimingDescription

TimingDescription:: TimingDescriptionEvent

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+scope 0..1

receiver port and a [LatencyTimingConstraint](#page-111-0) with *age* semantic represents the specification of the data age. However, the actual sender of the data may be unknown. In this case the definition of a [TimingDescriptionEventChain](#page-85-0) is not possible.

<span id="page-113-0"></span>**[TPS\_TIMEX\_00005] [AgeConstraint](#page-114-0) to specify age constraints** d The element [AgeConstraint](#page-114-0) is used to specify a minimum and maximum age that is tolerated when a variable data prototypes is received. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00009\)](#page-16-7)*

Instead of an event chain, the scope of an age constraint is a [TDEventVariableDat](#page-51-1)[aPrototype](#page-51-1). Every time the scoped event occurs, the [VariableDataPrototype](#page-217-1)

At a later stage during the development, when the refined software architecture exposes the relation between the actual sender of the data and the receiver, an event chain between the sending and receiving point in time shall be defined and associated with a [LatencyTimingConstraint](#page-111-0) (see [7.2\)](#page-109-0) in order to refine the previous defined

Typically, the age constraint restricts the time interval between the physical creation of the original sensor data by the corresponding sensor hardware and the availability of

**Figure 7.21: Age constraint**

An [AgeConstraint](#page-114-0) can define a minimum and maximum age for the [VariableDat-](#page-217-1)

<span id="page-113-1"></span>**[constr\_4504] Restricted usage of [AgeConstraint](#page-114-0)** d An [AgeConstraint](#page-114-0) shall only be defined for events of type [TimingDescriptionEvent](#page-48-0) associated with the

— AUTOSAR CONFIDENTIAL —

[aPrototype](#page-217-1) referenced by the [TDEventVariableDataPrototype](#page-51-1) scope.

the data in the communication buffer (of the RTE) of the receiving SWC.

Identifiable Traceable

TimingConstraint:: TimingConstraint

AgeConstraint

MultidimensionalTime:: MultidimensionalTime

+minimum 0..1 +maximum 0..1

+ cseCode :CseCodeType + cseCodeFactor :Integer

receipt and reading of data. c*()*

114 of 219

shall have the specified data age.

age constraint.

*Class* **AgeConstraint**

<span id="page-114-0"></span>Constraint

[Traceable](#page-216-0)

maximum Multidimensiona lTime

minimum Multidimensiona lTime

scope [TimingDescripti](#page-48-0) [onEvent](#page-48-0)

referenced by the scope.

*Attribute Type Mul. Kind Note*

<span id="page-114-1"></span>**7.4 SynchronizationTimingConstraint**

synchronization constraints are used.

*[RS\\_TIMEX\\_00008,](#page-16-8) [RS\\_TIMEX\\_00017\)](#page-16-11)*

event chains [\(7.4.1\)](#page-117-0).

115 of 219

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Age

A minimum and a maximum age can be specified.

*Note* The AgeConstraint is used to impose a constraint on an Timing Description Event

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingConstraint,](#page-20-2)

0..1 aggr The maximum age.

0..1 aggr The minimum age.

of data.

**Table 7.11: AgeConstraint**

The objective of synchronization in a distributed environment is to establish and maintain a consistent time base for the interaction between different subsystems, in order to obtain correct runtime order and avoid unexpected race conditions. While mechanisms to establish synchronization need to be provided at the implementation level, the necessity for synchronization needs to be expressed at design level. For this purpose,

<span id="page-114-2"></span>**[TPS\_TIMEX\_00006] [SynchronizationTimingConstraint](#page-115-0) specifies synchronicity constraints** d The element [SynchronizationTimingConstraint](#page-115-0) is used to specify a synchronization constraint among the occurrences of two or more timing description events. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00007,](#page-15-5)*

A [SynchronizationTimingConstraint](#page-115-0) is imposed either on events [\(7.4.2\)](#page-119-0) or on

— AUTOSAR CONFIDENTIAL —

0..1 ref The scope of an AgeConstraint is any

TimingDescriptionEvent that indicates any receipt

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **SynchronizationTimingConstraint**

tolerance.

[Traceable](#page-216-0)

scope [TimingDescripti](#page-85-0)

<span id="page-115-2"></span>tolerance Multidimensiona lTime

[EventOccurrenc](#page-115-1) [eKindEnum](#page-115-1)

[onEventChain](#page-85-0)

[onEvent](#page-48-0)

[TimingDescripti](#page-48-0)

[Synchronization](#page-116-0) [TypeEnum](#page-116-0)

*Enumeration* **EventOccurrenceKindEnum**

interval.

<span id="page-115-3"></span>eventOccu rrenceKind

scopeEven

<span id="page-115-4"></span>synchroniz ationConst raintType

116 of 219

t

scenarios are supported:

in the given time interval.

*Attribute Type Mul. Kind Note*

within the given time interval are permitted.

<span id="page-115-0"></span>SynchronizationTimingConstraint

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::

or event chains, with regard to synchronization.

chains the following two scenarios are supported:

*Note* This constraint is used to restrict the timing behavior of different, but correlated events

number of correlated events which play the role of responses shall occur

stimuli shall occur synchronously with respect to a predefined tolerance.

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingConstraint,](#page-20-2)

where the responses shall occur synchronously with respect to a predefined

Thereby, in case of imposing a synchronization timing constraint on events or event

1) [synchronizationConstraintType=responseSynchronization] Events: An arbitrary

synchronously with respect to a predefined tolerance. Event Chains: An arbitrary number of correlated event chains with a common stimulus, but different responses,

2) [synchronizationConstraintType=stimulusSynchronization] Events: An arbitrary number of correlated events which play the role of stimuli shall occur synchronously with respect to a predefined tolerance. Event Chains: An arbitrary number of correlated event chains with a common response, but different stimuli, where the

In case of imposing a synchronization timing constraint on events the following two

1) [eventOccurrenceKind=singleOccurrence] Any of the events shall occur only once

2) [eventOccurrenceKind=multipleOccurrences] Any of the events may occur more than once in the given time interval. In other words multiple occurrences of an event

constraint.

constraint.

**Table 7.12: SynchronizationTimingConstraint**

*Note* This is used to describe the type of the occurrence of an event within a given time

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint

0..1 attr The specific occurrence kind of an event occurring within the given time interval.

\* ref The events that are in the scope of the constraint.

\* ref The event chains that are in the scope of the

1 attr The specific type of this synchronization

<span id="page-115-1"></span>1 aggr The maximum time interval, within which the synchronized events must occur.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Specifies that an event may occur more than once in a given time interval.

Specifies that an event shall occur only once in a given time interval.

<span id="page-116-0"></span>**Table 7.13: EventOccurrenceKindEnum**

In case that the Synchronization Timing Constraint is specified for event chains, the response events of the associated event chains must occur synchronously with respect to the specified tolerance. All associated event chains must have the same

In case that the Synchronization Timing Constraint is specified for event chains, the stimulus events of the associated event chains must occur synchronously with respect to the specified tolerance. All associated event chains must have the same

In case that the Synchronization Timing Constraint is specified for events, the associated events must occur synchronously with respect to the specified tolerance. All associated events represent the stimulus events of a common response event, even such a response event is not known yet or not available in

**Table 7.14: SynchronizationTypeEnum**

<span id="page-116-3"></span>**[constr\_4522] [SynchronizationTimingConstraint](#page-115-0) shall either reference events or event chains** d The [SynchronizationTimingConstraint](#page-115-0) shall either reference timing description events or timing description event chains, but not both at

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

In case that the Synchronization Timing Constraint is specified for events, the associated events must occur synchronously with respect to the specified tolerance. All associated events represent the response events of a common stimulus event, even such a stimulus event is not known yet or not available in the

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::

*Note* This is used to describe the type of the synchronization timing constraint.

*Literal Description*

*Literal Description*

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

SynchronizationTimingConstraint

*Enumeration* **SynchronizationTypeEnum**

stimulus event.

scope of the model.

response event.

the scope of the model.

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

multiple Occurrences

singleOccurrence

<span id="page-116-1"></span>response Synchroniza-

<span id="page-116-2"></span>stimulusSynchronization

the same time. c*()*

117 of 219

tion

<span id="page-117-0"></span>**7.4.1 SynchronizationTimingConstraint on Event Chains**

SynchronizationTimingConstraint + eventOccurrenceKind :EventOccurrenceKindEnum [0..1] + synchronizationConstraintType :SynchronizationTypeEnum

> MultidimensionalTime:: MultidimensionalTime + cseCode :CseCodeType + cseCodeFactor :Integer

synchronization) they shall have the same stimulus event (fork).

**Figure 7.22: Synchronization Timing Constraint on Event Chains**

The purpose of the [SynchronizationTimingConstraint](#page-115-0) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. In the former case (stimulus synchronization) the referenced event chains shall have the same response event (join), or in the latter case (response

The [SynchronizationTimingConstraint](#page-115-0) is characterized by the following pa-

The parameters are described in the following and are illustrated in Figure [7.23](#page-118-0) and

**Tolerance** The parameter [tolerance](#page-115-2) specifies the time interval within which the ref-

**Event Occurrence Kind** The optional parameter [eventOccurrenceKind](#page-115-3) specifies

— AUTOSAR CONFIDENTIAL —

occur multiple times (multiple occurrences) in the given time interval.

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

whether the referenced events shall occur only once (single occurrence) or may

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+tolerance 1

«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

«enumeration» TimingConstraint:: EventOccurrenceKindEnum

 singleOccurrence multipleOccurrences

rameters:

Figure [7.24.](#page-118-1)

118 of 219

• Tolerance

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

Identifiable Traceable TimingConstraint:: TimingConstraint

AUTOSAR CP Release 4.3.1

TimingDescription

TimingDescription:: TimingDescriptionEventChain

+scope

0..\*

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-115-4)

<span id="page-118-2"></span>**[constr\_4514] [SynchronizationTimingConstraint](#page-115-0) shall reference at least two event chains** d In the case, that the [SynchronizationTimingConstraint](#page-115-0) is imposed on event chains then at least two (2) timing description event chains shall

<span id="page-118-3"></span>**[constr\_4521] Specifying attribute [synchronizationConstraintType](#page-115-4)** d The attribute [synchronizationConstraintType](#page-115-4) shall be specified if the [Synchroniza-](#page-115-0)

<span id="page-118-0"></span>**Figure 7.23: Parameters characterizing the Synchronization Timing Constraint imposed**

<span id="page-118-1"></span>**Figure 7.24: Parameters characterizing the Synchronization Timing Constraint imposed**

An example for synchronizing on *stimuli* of event chains would be an adaptive cruise control that expects data from different sensors, which shall be sampled (quasi) simul-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[tionTimingConstraint](#page-115-0) is imposed on event chains. c*()*

**on the stimulus events of event chains.**

**on the response events of event chains.**

119 of 219

taneously with respect to a predefined tolerance.

be referenced. c*()*

[straintType](#page-115-4) specifies whether the [SynchronizationTimingConstraint](#page-115-0) is imposed on the stimulus or response events of the referenced event chains.

An example for synchronizing on *responses* of event chains would be the blinking of different indicator lights, which shall occur (quasi) simultaneously with respect to a

As mentioned above, the purpose of the [SynchronizationTimingConstraint](#page-115-0) is to impose a synchronization constraint among either the stimulus or response event occurrences of two or more event chains. However, in some cases the complete event chains are not entirely known, or not available in the scope of the model, at the point in time the timing constraint shall be specified. For this purpose, the AUTOSAR Timing Extensions allow the specification of synchronization constraints on events. In this case, the events referenced by the constraint are related implicitly, because they have a common stimulus (in case of constraint type [responseSynchronization](#page-116-1) or a common response (in case of constraint type [stimulusSynchronization](#page-116-2) not known

At a later stage during the development, when the refined software architecture exposes the complete event chains (e.g. because the common stimulus gets known), the respective event chains shall be specified and associated with a [Synchroniza](#page-115-0)[tionTimingConstraint](#page-115-0) on event chains (see [7.4.1\)](#page-117-0) in order to refine the previously

**Figure 7.25: Synchronization Timing Constraint on Events**

— AUTOSAR CONFIDENTIAL —

<span id="page-119-0"></span>**7.4.2 SynchronizationTimingConstraint on Events**

yet, or not available in the scope of the model.

defined [SynchronizationTimingConstraint](#page-115-0) on events.

SynchronizationTimingConstraint + eventOccurrenceKind :EventOccurrenceKindEnum [0..1] + synchronizationConstraintType :SynchronizationTypeEnum

> MultidimensionalTime:: MultidimensionalTime + cseCode :CseCodeType + cseCodeFactor :Integer

+tolerance 1

Identifiable Traceable TimingConstraint:: TimingConstraint

predefined tolerance.

«enumeration» TimingConstraint:: EventOccurrenceKindEnum

«enumeration» SynchronizationTypeEnum stimulusSynchronization responseSynchronization

 singleOccurrence multipleOccurrences

120 of 219

AUTOSAR CP Release 4.3.1

TimingDescription

TimingDescription:: TimingDescriptionEvent

+scopeEvent

0..\*

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The purpose of the [SynchronizationTimingConstraint](#page-115-0) is to impose a synchronization constraint among the occurrences of two or more events. The [Synchroniza-](#page-115-0)

[tionTimingConstraint](#page-115-0) is characterized by the following parameters:

The parameters are described in the following and are illustrated in Figure [7.26.](#page-120-0)

**Tolerance** The parameter [tolerance](#page-115-2) specifies the time interval within which the ref-

**Event Occurrence Kind** The parameter [eventOccurrenceKind](#page-115-3) specifies whether

**Synchronization Constraint Type** The parameter [synchronizationCon-](#page-115-4)

<span id="page-120-1"></span>**[constr\_4513] [SynchronizationTimingConstraint](#page-115-0) shall reference at least two events** d In the case, that the [SynchronizationTimingConstraint](#page-115-0) is imposed on events then at least two (2) timing description events shall be referenced. c

**[constr\_4520] Specifying attribute [synchronizationConstraintType](#page-115-4)** d The attribute [synchronizationConstraintType](#page-115-4) shall be specified if the [Synchroniza-](#page-115-0)

<span id="page-120-0"></span>**Figure 7.26: Parameter characterizing the Synchronization Constraint**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[nizationTimingConstraint](#page-115-0) have a common stimulus or response.

multiple times (multiple occurrences) in the given time interval.

erenced events shall occur synchronously. The events may occur in any order within this time interval. The time interval starts at the point-in-time when one of

the referenced events shall occur only once (single occurrence) or may occur

[straintType](#page-115-4) specifies whether the associated events of the [Synchro-](#page-115-0)

• Tolerance

<span id="page-120-2"></span>*()*

121 of 219

• Event Occurrence Kind

• Synchronization Constraint Type

the referenced events occurs.

[tionTimingConstraint](#page-115-0) is imposed on events. c*()*

<span id="page-121-0"></span>**7.5 OffsetTimingConstraint**

*[RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00008\)](#page-16-8)*

OffsetTimingConstraint

Identifiable Traceable TimingConstraint:: TimingConstraint

MultidimensionalTime::MultidimensionalTime

+minimum 1 +maximum 1

+ cseCode :CseCodeType + cseCodeFactor :Integer

122 of 219

and the target.

event.

<span id="page-121-1"></span>**[TPS\_TIMEX\_00015] [OffsetTimingConstraint](#page-122-0) specifies offset between occurrences of events** d The element [OffsetTimingConstraint](#page-122-0) is used to specify an offset between the occurrences of two timing description events. c*[\(RS\\_TIMEX\\_00001,](#page-14-2)*

An [OffsetTimingConstraint](#page-122-0) bounds the time offset between the occurrence of two timing events, without requiring a direct functional dependency between the source

This constraint type is frequently used in combination with the timing event [TDE](#page-66-3)[ventCycleStart](#page-66-3) as source. In this case, the target event (e.g. the start of a [RunnableEntity](#page-203-0)) is in most of the cases functional independent from the the source

**Figure 7.27: Offset Timing Constraint**

— AUTOSAR CONFIDENTIAL —

+source 1

+target 1 AUTOSAR CP Release 4.3.1

TimingDescription

TimingDescription::TimingDescriptionEvent

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **OffsetTimingConstraint**

<span id="page-122-0"></span>Constraint

[Traceable](#page-216-0)

maximum Multidimensiona lTime

minimum Multidimensiona lTime

source [TimingDescripti](#page-48-0) [onEvent](#page-48-0)

target [TimingDescripti](#page-48-0) [onEvent](#page-48-0)

123 of 219

<span id="page-122-1"></span>**7.6 ExecutionOrderConstraint**

*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00014\)](#page-16-12)*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Offset

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingConstraint,](#page-20-2)

dependency between the source and target event.

*Note* Bounds the time offset between the occurrence of two timing events, without requiring a direct functional dependency between the source and the target.

> If the target event occurs, it is expected to occur earliest with the minimum, and latest with the maximum offset relatively after the occurrence of the source event. Note: not every source event occurrence must be followed by a target event occurrence.

> > 1 aggr The maximum offset the target event occurs

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

1 ref The timing event that the target event is to be

1 ref The timing event which is expected to occur timely

synchronized with.

**Table 7.15: OffsetTimingConstraint**

<span id="page-122-2"></span>**[TPS\_TIMEX\_00007] [ExecutionOrderConstraint](#page-125-0) specifies sequence of executing executable entities** d The element [ExecutionOrderConstraint](#page-125-0) is used to specify the order of execution of a number of [ExecutableEntity](#page-194-1)s. c

An [ExecutionOrderConstraint](#page-125-0) can be used in any of the timing views specified by the AUTOSAR Timing Extensions, as long as the [ExecutableEntity](#page-194-1)s and/or the [AbstractEvent](#page-178-1)s to be referenced are available in other AUTOSAR models, namely the Software Component Description and the Basic Software Module Description.

— AUTOSAR CONFIDENTIAL —

after the source event.

1 aggr The mimum offset the target event occurs

relatively after the occurrence of the source event.

relatively after the occurrence of the source event.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

In contrast to LatencyTimingConstraint, there must not necessarily be a causal

«enumeration» ExecutionOrderConstraintTypeEnum

 ordinaryEOC hierarchicalEOC repetitiveEOC

+directSuccessor 0..\*

> +component 0..1

> > 0..1

«instanceRef» +component

ExecutionOrderConstraint + executionOrderConstraintType :ExecutionOrderConstraintTypeEnum [0..1]

EOCExecutableEntityRefAbstract

+orderedElement 1..\*

Identifiable Traceable TimingConstraint

EOCExecutableEntityRef

ExecutableEntity

**Figure 7.28: Specification of execution order constraints using Executable Entities.**

— AUTOSAR CONFIDENTIAL —

+executable 0..1

BswModuleEntity

Identifiable

AtpStructureElement RunnableEntity

Identifiable

+ isEvent :Boolean [0..1]

+successor

+bswModuleInstance

0..1

+nestedElement 1..\* {ordered}

0..\*

+successor 0..\*

EOCExecutableEntityRefGroup + maxCycles :Integer [0..1] + maxSlots :Integer [0..1]

+triggeringEvent 0..1

TimingDescriptionEvent

TimingDescription

Implementation

BswImplementation

124 of 219

+ permitMultipleReferencesToEE :Boolean [0..1]

AUTOSAR CP Release 4.3.1

AtpInstanceRef

AtpPrototype

subsets atpContextElement}

SwComponentType

{redefines atpBase}

ComponentInCompositionInstanceRef

0..\* {ordered,

«atpDerived»

+base 1

SwComponentPrototype

+contextComponent

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

CompositionSwComponentType

+baseComposition 0..1

«enumeration» ExecutionOrderConstraintTypeEnum

 ordinaryEOC hierarchicalEOC repetitiveEOC

+directSuccessor 0..\*

ExecutionOrderConstraint + executionOrderConstraintType :ExecutionOrderConstraintTypeEnum [0..1]

Identifiable Traceable TimingConstraint:: TimingConstraint

EOCExecutableEntityRefAbstract

+orderedElement 1..\*

Identifiable

EOCEventRef

+successor 0..\*

InternalBehavior::AbstractEvent

+event 0..1

BswBehavior:: BswEvent

AtpStructureElement RTEEvents:: RTEEvent

«instanceRef»

+component

+component 0..1

0..1

+startOnEvent 0..1

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Identifiable

**Figure 7.29: Specification of execution order constraints using RTE and BSW events.**

— AUTOSAR CONFIDENTIAL —

+ isEvent :Boolean [0..1]

+nestedElement 1..\* {ordered}

> +successor 0..\*

+bswModuleInstance

0..1

+startsOnEvent

1

EOCExecutableEntityRefGroup + maxCycles :Integer [0..1] + maxSlots :Integer [0..1]

+triggeringEvent 0..1

TimingDescription:: TimingDescriptionEvent

TimingDescription

ExecutableEntity BswBehavior:: BswModuleEntity

125 of 219

Implementation BswImplementation:: BswImplementation

+ permitMultipleReferencesToEE :Boolean [0..1]

AUTOSAR CP Release 4.3.1

AtpInstanceRef

AtpPrototype

subsets atpContextElement}

SwComponentType

{redefines atpBase}

InstanceRefs:: ComponentInCompositionInstanceRef

> 0..\* {ordered,

«atpDerived»

+base 1

Composition::SwComponentPrototype

+contextComponent

Composition:: CompositionSwComponentType

+baseComposition 0..1

AtpStructureElement ExecutableEntity SwcInternalBehavior:: RunnableEntity

*Class* **ExecutionOrderConstraint**

<span id="page-125-0"></span>OrderConstraint

BswModuleTiming.

[Traceable](#page-216-0)

[e](#page-190-0)

[Enum](#page-126-0)

[ct](#page-126-1)

[CompositionSw](#page-190-0) [ComponentTyp](#page-190-0)

[ExecutionOrder](#page-126-0) [ConstraintType](#page-126-0)

[EOCExecutable](#page-126-1) [EntityRefAbstra](#page-126-1)

baseComp osition

<span id="page-125-4"></span>execution OrderCons traintType

<span id="page-125-3"></span>orderedEle ment

<span id="page-125-2"></span>permitMulti pleReferen cesToEE

126 of 219

is aggregated by the EcuTiming.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Execution

ExecutableEntities. The ExecutionOrderConstraint can be used in any timing view.

The various scopes for ExecutionOrderConstraint are described below. Generally, each ExecutionOrderConstraint has a scope of software components and can reference all executable entities available in the corresponding internal behavior (RunnableEntity and BswModuleEntity) either directly or by the events activating

On VFB level an ExecutionOrderConstraint can be specified for RunnableEntities part

On SW-C level an ExecutionOrderConstraint can be specified for RunnableEntities

On System level an ExecutionOrderConstraint can be specified for RunnableEntities part of the composition hierarchy of the system referenced by the SystemTiming. The

On ECU level an ExecutionOrderConstraint can be specified for all ExecutableEntities and Events available via the EcucValueCollection, covering ECU Extract and BSW Module Configuration, referenced by the EcuTiming. The ExecutionOrderConstraint

Constraint.

<span id="page-125-1"></span>isEvent [Boolean](#page-179-1) 0..1 attr Indicates whether the ExecutionOrderConstraint is

0..1 attr Specifies the specific type of

shall be ordered.

[Boolean](#page-179-1) 0..1 attr Indicates that the ExecutionOrderConstraints

constraint.

— AUTOSAR CONFIDENTIAL —

0..1 ref Specifies the composition SW-C type playing the

1..\* aggr The list of references to ExecutableEntities which

ExecutionOrderConstraint.

role of a SW-C containing further SW-Cs and represents the scope of the Execution Order

only referring to Executable Entities (FALSE) or only to RTE and/or BSW Events (TRUE).

permits that an Executable Entity is referenced multiple times (TRUE) or only once (FALSE) in the

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* This constraint is used to restrict the order of execution for a set of

respectively starting them (RteEvent and BswEvent).

of the composition hierarchy referenced by the VfbTiming. The ExecutionOrderConstraint is aggregated by the VfbTiming.

part of the InternalBehavior referenced by the SwcTiming. The ExecutionOrderConstraint is aggregated by the SwcTiming.

ExecutionOrderConstraint is aggregated by the SystemTiming.

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingConstraint,](#page-20-2)

On BSW Module level, an ExectionOrderConstraint can be specified for BswModuleEntities part of an BswInternalBehavior referenced by the BswModuleTiming. The ExecutionOrderConstraint is aggregated by the

*Attribute Type Mul. Kind Note*

*Enumeration* **ExecutionOrderConstraintTypeEnum**

OrderConstraint

order constraint.

constraint.

constraint.

OrderConstraint

(composites).

[EOCExecutable](#page-126-1) [EntityRefAbstra](#page-126-1)

*Class* **EOCExecutableEntityRefGroup**

*Attribute Type Mul. Kind Note*

OrderConstraint

Referrable

[ct](#page-126-1)

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

*Class* **EOCExecutableEntityRefAbstract (abstract)**

*Attribute Type Mul. Kind Note*

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

Executable Entity Reference Groups (composite).

*Literal Description*

hierarchicalE

repetitiveEO

<span id="page-126-3"></span>directSucc essor

127 of 219

OC

C

<span id="page-126-0"></span>**Table 7.16: ExecutionOrderConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Execution

ordinaryEOC Specifies that the Execution Order Constraint specifies an ordinary execution order

**Table 7.17: ExecutionOrderConstraintTypeEnum**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Execution

*Note* This is the abstractions for Execution Order Constraint Executable Entity References (leaves) and Execution Order Constraint Executable Entity Reference Groups

**Table 7.18: EOCExecutableEntityRefAbstract**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Execution

*Note* This is used to specify a group (composite) consisting of Execution Order Constraint

*Base* ARObject, [EOCExecutableEntityRefAbstract,](#page-126-1) Identifiable, MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

Executable Entity References (leaves) and/or further Execution Order Constraint

Specifies that the Execution Order Constraint specifies a hierarchical execution

Specifies that the Execution Order Constraint specifies a repetitive execution order

<span id="page-126-2"></span><span id="page-126-1"></span>\* ref The direct successor of an executable entity or a group of executable entities.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* This is used to describe the specific type of the ExecutionOrderConstraint.

this attribute specifies the number of cycles the Execution Order Constraint is considering.

this attribute specifies the number of slots every cycle of the Execution Order Constraint is

this association references the timing description

1..\* ref This association is used to establish hierarchies of EOCEER Groups and References.

\* ref The logical successor of an executable entity or a

0..1 ref In case of a Repetitive Execution Order Constraint

group of executable entities.

<span id="page-127-0"></span>event triggering every cycle.

0..1 ref Specifies the BSW module instance the BSW module entity belongs to.

of the SW-C prototype.

0..1 iref This association references the specific instance

0..1 ref The ExecutableEntity whose execution order is restricted by the contraint.

group of executable entities.

\* ref The logical successor of an executable entity or a

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Attribute Type Mul. Kind Note*

[EOCExecutable](#page-126-1) [EntityRefAbstra](#page-126-1)

[EntityRefAbstra](#page-126-1)

[TimingDescripti](#page-48-0)

*Class* **EOCExecutableEntityRef**

Referrable

tion

component [SwComponentP](#page-208-0) [rototype](#page-208-0)

executable [ExecutableEntit](#page-194-1) [y](#page-194-1)

successor [EOCExecutable](#page-126-1)

[ct](#page-126-1)

BswImplementa

[EntityRefAbstra](#page-126-1)

*Attribute Type Mul. Kind Note*

OrderConstraint

*Note* This is used to define a reference to an ExecutableEntity

[onEvent](#page-48-0)

[ct](#page-126-1)

successor [EOCExecutable](#page-126-1)

[ct](#page-126-1)

<span id="page-127-1"></span>nested Element (ordered)

triggeringE vent

bswModul eInstance

128 of 219

<span id="page-127-2"></span>maxCycles Integer 0..1 attr In case of a Repetitive Execution Order Constraint

<span id="page-127-3"></span>maxSlots Integer 0..1 attr In case of a Repetitive Execution Order Constraint

**Table 7.19: EOCExecutableEntityRefGroup**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Execution

*Base* ARObject, [EOCExecutableEntityRefAbstract,](#page-126-1) Identifiable, MultilanguageReferrable,

**Table 7.20: EOCExecutableEntityRef**

— AUTOSAR CONFIDENTIAL —

If the ExecutionOrderConstraint is defined on VFB, System or ECU level, a reference to the SwComponentPrototype, via the ComponentInCompositionInstanceRef, the referenced ExecutableEntity belongs to, must be provided as context information.

consisting of.

*Class* **EOCEventRef**

bswModul eInstance

<span id="page-128-5"></span>OrderConstraint

BswImplementa

[EntityRefAbstra](#page-126-1)

*Attribute Type Mul. Kind Note*

Referrable

tion

component [SwComponentP](#page-208-0) [rototype](#page-208-0)

successor [EOCExecutable](#page-126-1)

[ct](#page-126-1)

*[RS\\_TIMEX\\_00014\)](#page-16-12)*

<span id="page-128-1"></span>*[RS\\_TIMEX\\_00014\)](#page-16-12)*

129 of 219

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Execution

*Base* ARObject, [EOCExecutableEntityRefAbstract,](#page-126-1) Identifiable, MultilanguageReferrable,

event [AbstractEvent](#page-178-1) 0..1 ref The AbstractEvent (event) whose execution order

**Table 7.21: EOCEventRef**

<span id="page-128-0"></span>**[TPS\_TIMEX\_00038] Purpose of [EOCExecutableEntityRefAbstract](#page-126-1)** d The element [EOCExecutableEntityRefAbstract](#page-126-1) is an abstract class that represents *both* primitives [EOCExecutableEntityRef](#page-127-0)/[EOCEventRef](#page-128-5) and their composites [EOCEx](#page-126-2)[ecutableEntityRefGroup](#page-126-2). Essentially, it is used to compose [EOCExecutableEn](#page-126-2)[tityRefGroup](#page-126-2)s, [EOCExecutableEntityRef](#page-127-0)s and [EOCEventRef](#page-128-5)s into tree structures to represent part-whole hierarchies. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3)*

<span id="page-128-3"></span>**[TPS\_TIMEX\_00047] Purpose of [ExecutionOrderConstraintTypeEnum](#page-126-0)** d The element [ExecutionOrderConstraintTypeEnum](#page-126-0) is used to specify the type of the execution order constraint and indicates whether it is an ordinary [\(7.6.1\)](#page-130-0), hierarchical [\(7.6.2\)](#page-131-0), or repetitive [\(7.6.3\)](#page-133-0) one. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3)*

**[TPS\_TIMEX\_00041] Purpose of [EOCExecutableEntityRefGroup](#page-126-2)** d The element [EOCExecutableEntityRefGroup](#page-126-2) is used to define composites of [EOCExe](#page-126-2)[cutableEntityRefGroup](#page-126-2)s, [EOCExecutableEntityRef](#page-127-0)s and [EOCEventRef](#page-128-5)s. c

<span id="page-128-2"></span>**[TPS\_TIMEX\_00046] Purpose of [EOCExecutableEntityRef](#page-127-0)** d The element [EO-](#page-127-0)[CExecutableEntityRef](#page-127-0) is used to reference executable entities ([ExecutableEn](#page-194-1)[tity](#page-194-1)) which shall be executed in a specific order. c*[\(RS\\_TIMEX\\_00001,](#page-14-2)*

**[TPS\_TIMEX\_00048] Purpose of [EOCEventRef](#page-128-5)** d The element [EOCEventRef](#page-128-5) is used to reference [RTEEvent](#page-201-0)s and [BswEvent](#page-179-2)s in order to specify an execution order of executable entities. c*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00014\)](#page-16-12)*

The elements described above can be used for creating different patterns of Execution Order Constraints for various purposes. These patterns are described in the following

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-128-6"></span>subsections. The constraints listed below applied to all of these patterns.

*[\(RS\\_TIMEX\\_00001,](#page-14-2) [RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00014\)](#page-16-12)*

<span id="page-128-4"></span>*[RS\\_TIMEX\\_00002,](#page-15-3) [RS\\_TIMEX\\_00014\)](#page-16-12)*

0..1 ref Specifies the BSW module instance the BSW

0..1 iref This association references the specific instance

\* ref The logical successor of an executable entity or a

event is related to.

of the SW-C prototype.

is restricted by the contraint.

group of executable entities.

*Note* This is used to define a reference to an RTE or BSW Event.

**[constr\_4525] Precedence of successor relationships successor and [direct-](#page-126-3)[Successor](#page-126-3)** d The successor relationships successor and [directSuccessor](#page-126-3) take always precedence over the ordered multiplicity of the association [nestedElement](#page-127-1).

<span id="page-129-2"></span>**[constr\_4532] Successor relationship is not self-referencing** d The target and source of the successor relationships successor and [directSuccessor](#page-126-3) shall not be the same. In other words an [EOCExecutableEntityRef](#page-127-0) and [EOCExe](#page-126-2)[cutableEntityRefGroup](#page-126-2) shall not reference itself as its logical or direct successor.

**[constr\_4533] Maximum number of successor relationships** d The maximum number of successor relationships, namely successor or [directSuccessor](#page-126-3), between two [EOCExecutableEntityRef](#page-127-0)s, between two [EOCEventRef](#page-128-5)s, between two [EO-](#page-126-2)[CExecutableEntityRefGroup](#page-126-2)s, between an [EOCExecutableEntityRef](#page-127-0) and an [EOCExecutableEntityRefGroup](#page-126-2), or between an [EOCEventRef](#page-128-5) and an [EOCExe-](#page-126-2)

<span id="page-129-4"></span>**[constr\_4534] Maximum number of [directSuccessor](#page-126-3) relationships** d The number of [directSuccessor](#page-126-3) relationships of an [EOCExecutableEntityRef](#page-127-0), an [EO-](#page-128-5)[CEventRef](#page-128-5), or an [EOCExecutableEntityRefGroup](#page-126-2) shall not exceed the number

<span id="page-129-5"></span>**[constr\_4535] An [ExecutionOrderConstraint](#page-125-0) needs to be consistent regarding effective modes** d In case of an [ExecutionOrderConstraint](#page-125-0) using events there exists a mode in which all referenced events are enabled; in other words the events are *not* disabled. In case of an [ExecutionOrderConstraint](#page-125-0) using [Exe](#page-194-1)[cutableEntity](#page-194-1)s there exists a mode in which all referenced [ExecutableEntity](#page-194-1)s are enabled and [ExecutableEntity](#page-194-1)s without any event are considered to be always enabled. If [ExecutableEntity](#page-194-1)s are started by a single event then this particular event is considered and for [ExecutableEntity](#page-194-1)s with multiple events the superset of

<span id="page-129-6"></span>**[constr\_4536] Compatible recurrence of any [ExecutableEntity](#page-194-1)** d In an [Exe](#page-125-0)[cutionOrderConstraint](#page-125-0) the [ExecutableEntity](#page-194-1)s, referenced by all [EOCExe](#page-127-0)[cutableEntityRef](#page-127-0)s respectively all [EOCEventRef](#page-128-5)s, shall be compatible with re-

<span id="page-129-7"></span>**[constr\_4537] References among elements in an [ExecutionOrderConstraint](#page-125-0)** d An [EOCExecutableEntityRef](#page-127-0) respectively [EOCEventRef](#page-128-5) or an [EOCExe](#page-126-2)[cutableEntityRefGroup](#page-126-2) shall reference only [EOCExecutableEntityRef](#page-127-0)s, respectively all [EOCEventRef](#page-128-5)s, or [EOCExecutableEntityRefGroup](#page-126-2)s which are part

<span id="page-129-0"></span>**[constr\_4545] Referring either [ExecutableEntity](#page-194-1)s or [AbstractEvent](#page-178-1)s** d An [ExecutionOrderConstraint](#page-125-0) shall contain either only [EOCExecutableEnti](#page-127-0)[tyRef](#page-127-0) or only [EOCEventRef](#page-128-5), but not both. In the former case [ExecutableEntity](#page-194-1)s

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-129-1"></span>are referenced and in the latter case [AbstractEvent](#page-178-1)s are referenced. c*()*

c*()*

<span id="page-129-3"></span>c*()*

[cutableEntityRefGroup](#page-126-2) is one (1). c*()*

the related modes is considered. c*()*

of the same [ExecutionOrderConstraint](#page-125-0). c*()*

gard to their recurrence. c*()*

130 of 219

of independent execution units available in a system. c*()*

**[constr\_4546] Setting the attribute [isEvent](#page-125-1)** d The value of the attribute [isEvent](#page-125-1) shall be set to "TRUE" if and only if the execution order constraint refers to events only (refer to [\[constr\\_4545\]](#page-129-0)). The value of the attribute [isEvent](#page-125-1) shall be set to "FALSE" if and only if the execution order constraint refers to executable entities only (refer to

<span id="page-130-2"></span>**[constr\_4547] Setting the attribute [permitMultipleReferencesToEE](#page-125-2)** d The value of the attribute [permitMultipleReferencesToEE](#page-125-2) shall be specified if and only if the value of the attribute [isEvent](#page-125-1) (refer to [\[constr\\_4546\]](#page-129-1)) is set to "FALSE". In other words specifying whether an executale entity is permitted to be referenced more than once in an execution order constraint is only allowed in case of an execution order

The *Ordinary* Execution Order Constraint is used to specify an order of execution of executable entities. As sketched in Figure [7.30](#page-130-1) the execution order constraint contains a number of execution entity references which reference the executable entities the execution order is imposed on. The associations successor and [directSucces](#page-126-3)[sor](#page-126-3) are used to specify the type of successor relationship and enforce the order of

<span id="page-130-1"></span>**Figure 7.30: Example of an Ordinary Execution Order Constraint**

In Figure [7.31](#page-131-1) the execution order constraint contains a number of event references which reference the specific events—RTE events or BSW events—the execution order

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[constr\\_4545\]](#page-129-0)). c*()*

execution.

is imposed on.

131 of 219

constraint refering to executable entities only. c*()*

<span id="page-130-0"></span>**7.6.1 Ordinary Execution Order Constraint**

<span id="page-131-1"></span>**Figure 7.31: Example of an Ordinary Execution Order Constraint referencing events—**

<span id="page-131-2"></span>**[constr\_4541] [EOCExecutableEntityRef](#page-127-0) shall reference [ExecutableEntity](#page-194-1) in Ordinary Execution Order Constraint** d In an Ordinary Execution Order Constraint

<span id="page-131-3"></span>**[constr\_4548] [EOCEventRef](#page-128-5) shall reference [AbstractEvent](#page-178-1) in Ordinary Execution Order Constraint** d In an Ordinary Execution Order Constraint all [EOCEventRef](#page-128-5)s

The *Hierarchical* Execution Order Constraint is used to specify an order of execution of executable entities using the capability of creating groups of executable entities. In other words, it enables to specify tree-like structures of executable entity references respectively event references and executable entity reference groups. As sketched in Figure [7.32](#page-132-0) the execution order constraint contains a number of execution entity references and one executable entity reference group, which in turn references a number of executable entity references referencing executable entities. The associations successor and [directSuccessor](#page-126-3) between these references and the group are used

to specify the type of successor relationship and enforce the order of execution.

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

all [EOCExecutableEntityRef](#page-127-0)s shall reference an [ExecutableEntity](#page-194-1). c*()*

**RTE Events or BSW Events**

132 of 219

shall reference an [AbstractEvent](#page-178-1). c*()*

<span id="page-131-0"></span>**7.6.2 Hierarchical Execution Order Constraint**

<span id="page-132-0"></span>**Figure 7.32: Example of a Hierarchical Execution Order Constraint**

The following constraints shall be considered when creating Hierarchical Execution

**[constr\_4523] Specifying attributes [maxCycles](#page-127-2) and [maxSlots](#page-127-3)** d The optional attributes [maxCycles](#page-127-2) and [maxSlots](#page-127-3) shall never be specified in any element [EOCExe](#page-126-2)[cutableEntityRefGroup](#page-126-2) that is part of a hierarchical execution order constraint. c

**[constr\_4524] Referencing [TimingDescriptionEvent](#page-48-0)** d Any element [EOCExe](#page-126-2)[cutableEntityRefGroup](#page-126-2) that is part of a hierarchical execution order constraint shall not reference any timing description event [TimingDescriptionEvent](#page-48-0). c*()*

<span id="page-132-3"></span>**[constr\_4538] Hierarchical Execution Order Constraint: [EOCExecutableEnti](#page-127-0)[tyRef](#page-127-0), [EOCEventRef](#page-128-5), and [EOCExecutableEntityRefGroup](#page-126-2) shall be target or source of a successor relationship** d In a given Hierarchical Execution Order Constraint, each [EOCExecutableEntityRef](#page-127-0), [EOCEventRef](#page-128-5), and [EOCExecutableEn](#page-126-2)[tityRefGroup](#page-126-2) which is not part of an [EOCExecutableEntityRefGroup](#page-126-2) shall be

<span id="page-132-4"></span>**[constr\_4542] [EOCExecutableEntityRef](#page-127-0) shall reference [ExecutableEntity](#page-194-1) in Hierarchical Execution Order Constraint** d In an Hierarchical Execution Order Constraint all [EOCExecutableEntityRef](#page-127-0)s shall reference an [ExecutableEntity](#page-194-1).

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

target or source of at least one successor relationship.c*()*

<span id="page-132-1"></span>Order Constraints:

<span id="page-132-2"></span>*()*

<span id="page-132-5"></span>c*()*

133 of 219

**[constr\_4549] [EOCEventRef](#page-128-5) shall reference [AbstractEvent](#page-178-1) in Hierarchical Execution Order Constraint** d In an Hierarchical Execution Order Constraint all [EO-](#page-128-5)

<span id="page-133-1"></span>**[constr\_4550] A Hierarchical Execution Order Constraint shall have an unambiguous root [EOCExecutableEntityRefGroup](#page-126-2)** d A Hierarchical Execution Order Constraint may contain multiple [orderedElement](#page-125-3)s, which may be any combination of any number of [EOCExecutableEntityRef](#page-127-0)s respectively [EOCEventRef](#page-128-5)s and [EO-](#page-126-2)[CExecutableEntityRefGroup](#page-126-2)s. Among these needs to be exactly one [EOCEx](#page-126-2)[ecutableEntityRefGroup](#page-126-2) being neither target nor source of any successor or [directSuccessor](#page-126-3) relationship. This [EOCExecutableEntityRefGroup](#page-126-2) is the *root*

The *Repetitive* Execution Order Constraint is used to specify *varying* execution order constraints depending on subsequent occurrences of a specific event. This enables one to specify that specific execution order constraints are imposed on a given number of executable entities whenever the particular timing description event occurs. For example, if the event A occurs the first time then the executable entities one (1), two (2) and three (3) shall be executed in this given order; if the event occurs the second time then the executable entities one (1), four (4) and five (5) shall be executed in this given order. And if the event A occurs a third time then the executable entities one (1), two (2) and three (3) shall be executed in this order again. And if the event A occurs a fourth time then the executable entities one (1), four (4) and five (5) shall be executed in this given order; and so forth. The occurrences of the specified event are called *cycles* and the order of the executable entities within a cycle is arranged by *slots*.

As sketched in Figure [7.33](#page-134-0) the Repetitive Execution Order Constraints follows a spe-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[CEventRef](#page-128-5)s shall reference an [AbstractEvent](#page-178-1). c*()*

of the Hierarchical Execution Order Constraint. c*()*

<span id="page-133-0"></span>**7.6.3 Repetitive Execution Order Constraint**

cific pattern.

134 of 219

<span id="page-134-0"></span>**Figure 7.33: Example of a Repetitive Execution Order Constraint**

The Repetitive Execution Order Constraint follows the pattern of the Hierarchical Execution Order Constraint, but some restrictions apply to the use and structure of groups of executable entity references. The execution order constraint consist of one group of executable entity references, called the *root* group, which references only other groups of executable entity references. And these groups in turn reference executable entity references respectively event references which eventually reference the specific executable entities respectively events. The *root* group specifies the maximum number of cycles [maxCycles](#page-127-2) and the maximum number of slots [maxSlots](#page-127-3). The maximum number of cycles specifies the number of subsequent event occurrences after which the execution order constraint repeats, hence the name Repetitive Execution Order Constraint. And the maximum number of slots specifies the number of executable

Please note that the term [maxCycles](#page-127-2), respectively *cycle*, is a synonym for the term

The table below presents the repetitive execution order constraint sketched in Figure

Cycle 1 RE1 RE2 RE3 Cycle 2 RE1 RE4 RE5

— AUTOSAR CONFIDENTIAL —

Slots 1 2 3

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

entities that are executed in a given order within a cycle.

*maxRepetitions*, respectively *repetition*.

[7.33](#page-134-0) in a tabular way.

135 of 219

Cycle 3 RE7 RE8 RE9 Cycle 4 RE1 RE8 RE6

**Table 7.22: Example Repetitive Execution Order Constraint**

The following constraints shall be considered when creating Repetitive Execution Order

**[constr\_4526] Specifying [maxCycles](#page-127-2) and [maxSlots](#page-127-3) in a Repetitive Execution Order Constraint** d The optional attributes [maxCycles](#page-127-2) and [maxSlots](#page-127-3) shall be specified only by the *root* group of executable entity references [EOCExecutableEntityRef-](#page-126-2)

<span id="page-135-1"></span>**[constr\_4527] Referencing [TimingDescriptionEvent](#page-48-0) in a Repetitive Execution Order Constraint** d The [TimingDescriptionEvent](#page-48-0) shall be specified only by the *root* group of executable entity references [EOCExecutableEntityRefGroup](#page-126-2). c*()*

<span id="page-135-2"></span>**[constr\_4528] The** *root* **[EOCExecutableEntityRefGroup](#page-126-2) shall reference only [EOCExecutableEntityRefGroup](#page-126-2)s** d The *root* [EOCExecutableEntityRefGroup](#page-126-2) shall reference only groups of executable entity references respectively event refer-

<span id="page-135-3"></span>**[constr\_4529] Number of nested elements referenced by the** *root* **[EOCExe](#page-126-2)[cutableEntityRefGroup](#page-126-2)** d The number of nested elements referenced by the *root* [EOCExecutableEntityRefGroup](#page-126-2) shall be exactly the number given by the attribute

<span id="page-135-4"></span>**[constr\_4530] An [EOCExecutableEntityRefGroup](#page-126-2) representing a cycle shall reference only [EOCExecutableEntityRef](#page-127-0)s respectively [EOCEventRef](#page-128-5)s** d The [EOCExecutableEntityRefGroup](#page-126-2) representing a cycle shall reference only executable entity references [EOCExecutableEntityRef](#page-127-0)s respectively event references

<span id="page-135-5"></span>**[constr\_4531] Number of nested elements referenced by [EOCExecutableEnti](#page-126-2)[tyRefGroup](#page-126-2) representing a cycle** d The number of nested elements referenced by a [EOCExecutableEntityRefGroup](#page-126-2) representing a cycle shall be exactly the number

<span id="page-135-6"></span>**[constr\_4539] The successor relationships successor and [directSuccessor](#page-126-3) shall not be used** d The successor relationships successor and [directSuccessor](#page-126-3)

<span id="page-135-7"></span>**[constr\_4540] [maxCycles](#page-127-2) and [maxSlots](#page-127-3) shall not be zero** d If the optional attributes [maxCycles](#page-127-2) and [maxSlots](#page-127-3) are used, then the values of the optional attributes

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

shall not be used in a Repetitive Execution Order Constraint. c*()*

[maxCycles](#page-127-2) and [maxSlots](#page-127-3) shall be greater than zero (0). c*()*

ences grouped by the element [EOCExecutableEntityRefGroup](#page-126-2)s. c*()*

<span id="page-135-0"></span>Constraints:

[Group](#page-126-2). c*()*

[maxCycles](#page-127-2). c*()*

[EOCEventRef](#page-128-5)s. c*()*

136 of 219

given by the attribute [maxSlots](#page-127-3). c*()*

<span id="page-136-0"></span>**7.7 ExecutionTimeConstraint**

<span id="page-136-1"></span>system.

*[RS\\_TIMEX\\_00013\)](#page-16-13)*

«enumeration» ExecutionTimeTypeEnum

 net gross

is omitted).

137 of 219

The AUTOSAR model provides a method to describe the execution time of an [Ex](#page-194-1)[ecutableEntity](#page-194-1). Therefore the package [ResourceConsumption](#page-201-1) contains the class [ExecutionTime](#page-195-0). The concept is described in the Basic Software Module Template document [\[6\]](#page-10-8). This execution time description represents a timing property of the

**[TPS\_TIMEX\_00008] [ExecutionTimeConstraint](#page-137-0) to specify execution time constraints** d The element [ExecutionTimeConstraint](#page-137-0) is used to specify minimum and maximum execution time constraints of executable entities. c*[\(RS\\_TIMEX\\_00001,](#page-14-2)*

> ExecutionTimeConstraint + executionTimeType :ExecutionTimeTypeEnum

> > MultidimensionalTime

**Figure 7.34: Execution time constraint**

An [ExecutionTimeConstraint](#page-137-0) references the [ExecutableEntity](#page-194-1), whose execution time shall be constrained. The [ComponentInCompositionInstanceRef](#page-189-0) referenced by *component* defines the component instance, which contains the [RunnableEntity](#page-203-0) (in case of a BSW [ExecutableEntity](#page-194-1), the *component* reference

— AUTOSAR CONFIDENTIAL —

+minimum 0..1 +maximum 0..1

+ cseCode :CseCodeType + cseCodeFactor :Integer

Identifiable Traceable TimingConstraint

AUTOSAR CP Release 4.3.1

Identifiable

AtpInstanceRef

ExecutableEntity + minimumStartInterval :TimeValue + reentrancyLevel :ReentrancyLevelEnum [0..1]

AtpPrototype SwComponentPrototype

> {redefines atpTarget}

{ordered, subsets atpContextElement}

ComponentInCompositionInstanceRef

+targetComponent 1

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

+contextComponent 0..\*

+executable 1

+component 0..1

«instanceRef»

+component 1

*Class* **ExecutionTimeConstraint**

<span id="page-137-0"></span>TimeConstraint

[Traceable](#page-216-0)

[ExecutionTimeT](#page-137-1) [ypeEnum](#page-137-1)

*Enumeration* **ExecutionTimeTypeEnum**

TimeConstraint

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

component [SwComponentP](#page-208-0) [rototype](#page-208-0)

executable [ExecutableEntit](#page-194-1) [y](#page-194-1)

maximum Multidimensiona lTime

minimum Multidimensiona lTime

*Literal Description*

executionT imeType

138 of 219

*Attribute Type Mul. Kind Note*

time can be defined.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Execution

*Note* An ExecutionTimeConstraint is used to specify the execution time of the referenced

interruption including external calls to other entities.

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingConstraint,](#page-20-2)

ExecutableEntity in the referenced component. A minimum and maximum execution

Two types of execution time semantics can be used. The desired semantics can be set by the attribute executionTimeType: The "net" execution time is the time used to execute the ExecutableEntity without interruption and without external calls. The "gross" execution time is the time used to execute the ExecutableEntity without

The time to execute the ExecutableEntity including interruptions by other entities and including external calls is commonly called "response time". The TimingExtensions provide the concept of event chains and latency constraints for that purpose. An event chain from the start of the entity to the termination of the entity with according latency constraint represents a response time constraint for that executable entity.

0..1 iref The component that containts the referenced

component must be provided.

1 ref The referenced ExecutableEntity for the ExecutionTimeConstraint.

1 attr Specifies the type of the execution time

0..1 aggr The maximum execution time.

0..1 aggr The minimum execution time.

<span id="page-137-1"></span>**Table 7.23: ExecutionTimeConstraint**

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingConstraint::Execution

*Note* Specifies the type of the execution time constrained by ExecutionTimeConstraint.

ExecutableEntity without any interruption and and including external calls.

ExecutableEntity without any interruption and without any external calls.

**Table 7.24: ExecutionTimeTypeEnum**

— AUTOSAR CONFIDENTIAL —

gross Indicates that the given execution time is the time used to execute the

net Indicates that the given execution time is the time used to execute the

ExecutableEntity for the ExecutionTimeConstraint. If the entity is in a basic software module no

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

constrained by ExecutionTimeConstraint,

<span id="page-138-0"></span>**8 Application Notes**

<span id="page-138-1"></span>**8.1 Component integration**

basis of an integration scenario.

**ponents**

139 of 219

describes the use of external VFB events in more detail.

for implementing this software component are given, too.

This chapter outlines two application examples describing a potential approach to use the Specification of Timing Extensions in a practical way. Furthermore, chapter [8.3](#page-165-0)

One of the main concerns for the usage of the AUTOSAR development methodology and AUTOSAR exchange formats is the need of OEMs and suppliers to exchange specification data in a machine-readable, reliable and straightforward way in order for example to integrate components in systems. The primary purpose of the "Specification of Timing Extensions" is to facilitate requesting a specific timing behavior of such components. And this topic is described in this section in more detailed based on the

Integrating a software component instance delivered by an external party requires the provision of timing information related to this component. As this information can be attached to specific [SwComponentType](#page-209-0), with regards to its communication partners, the according view [VfbTiming](#page-24-0) (see [3.2\)](#page-22-0) is used. Additionally, specific timing constraints

<span id="page-138-2"></span>**Figure 8.1: A Sensor ECU connected with a FlexRay Network and three software com-**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Figure [8.1](#page-138-2) outlines the scenario in a demonstrative way. The shown ECU holds three software components: the first one, called "Sensor SW-C", reads data from a hardware sensor; the second one, called "Conditioning SW-C", performs signal data conditioning like filtering and averaging. And last but not least, the third one, called '"Output SW-C", converts internal data representations (like 32bit Float) to ready-to-send data representations (like UInt16). As certain requirements for sensor data conditioning as an input for several other functions within the vehicle exist, the software component "Conditioning SW-C" may be delivered by the OEM, directly. A partial description of

**Listing 8.1: Software Component Descriptions and Interface Definitions**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/**Datatypes**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/**Datatypes**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/**Datatypes**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/**Datatypes**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/**Datatypes**/

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/**Datatypes**/

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

— AUTOSAR CONFIDENTIAL —

<span id="page-139-0"></span>these components, ports, and interfaces is shown in listing [8.1.](#page-139-0)

**<SHORT-NAME>InternalSensorData</SHORT-NAME>**

**<SHORT-NAME>internValueX</SHORT-NAME>**

**<SHORT-NAME>internValueY</SHORT-NAME>**

**<SHORT-NAME>internValueZ</SHORT-NAME>**

**<SHORT-NAME>OutputSensorData</SHORT-NAME>**

**<SHORT-NAME>outValueX</SHORT-NAME>**

**<SHORT-NAME>outValueY</SHORT-NAME>**

**<SHORT-NAME>outValueZ</SHORT-NAME>**

**<SHORT-NAME>Interfaces</SHORT-NAME>**

**<VARIABLE-DATA-PROTOTYPE>**

**Float</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**Float</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**Float</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE>**

**<SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

140 of 219

**<CATEGORY /> <DATA-ELEMENTS>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE>**

**UInt16</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**UInt16</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE> <VARIABLE-DATA-PROTOTYPE>**

**UInt16</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**</SENDER-RECEIVER-INTERFACE>**

**<P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**<SWC-INTERNAL-BEHAVIOR>**

**<RUNNABLE-ENTITY>**

**</RUNNABLE-ENTITY>**

**</SENSOR-ACTUATOR-SW-COMPONENT-TYPE> <APPLICATION-SW-COMPONENT-TYPE>**

**</SWC-INTERNAL-BEHAVIOR>**

**<INTERNAL-BEHAVIORS>**

**<RUNNABLES>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**<SWC-INTERNAL-BEHAVIOR>**

**<RUNNABLE-ENTITY>**

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE> <APPLICATION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>OutputComponent</SHORT-NAME>**

**<INTERNAL-BEHAVIORS>**

**<RUNNABLES>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<R-PORT-PROTOTYPE>**

**<SHORT-NAME>SensorPackage</SHORT-NAME>**

**<SENSOR-ACTUATOR-SW-COMPONENT-TYPE>**

**<SHORT-NAME>SensorComponent</SHORT-NAME>**

**<SHORT-NAME>InternalSensorData</SHORT-NAME>**

**<SHORT-NAME>SensorBehavior</SHORT-NAME>**

**<SHORT-NAME>ConditioningComponent</SHORT-NAME>**

**<SHORT-NAME>SensorRunnable</SHORT-NAME>**

**<SHORT-NAME>UnprocessedSensorData</SHORT-NAME>**

**<SHORT-NAME>ProcessedSensorData</SHORT-NAME>**

**<SHORT-NAME>ConditioningBehavior</SHORT-NAME>**

**<SHORT-NAME>UnprocessedSensorData</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>ConditioningRunnable</SHORT-NAME>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ **Interfaces**/**InternalSensorData</REQUIRED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ **Interfaces**/**InternalSensorData</PROVIDED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ **Interfaces**/**InternalSensorData</PROVIDED-INTERFACE-TREF>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<PORTS>**

**</PORTS>**

**<PORTS>**

**</PORTS>**

**<PORTS>**

141 of 219

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ **Interfaces**/**InternalSensorData</REQUIRED-INTERFACE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/ **Interfaces**/**OutputSensorData</PROVIDED-INTERFACE-TREF>**

**<SHORT-NAME>ProcessedSensorData</SHORT-NAME>**

**<SHORT-NAME>OutputBehavior</SHORT-NAME>**

**<SHORT-NAME>TopLevelComposition</SHORT-NAME>**

**<SHORT-NAME>sensorComponent</SHORT-NAME>**

**<SHORT-NAME>outputComponent</SHORT-NAME>**

**<SHORT-NAME>conditioningComponent</SHORT-NAME> <TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ **SensorPackage**/**ConditioningComponent</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ **SensorPackage**/**OutputComponent</TYPE-TREF>**

In addition to this, receiving the sensor data by other ECUs, which are not shown in the figure, requires this data to fulfill certain timing requirements regarding their maximum age, for example. Mapped to the figure this means that the blue data path drawn shall has a specific temporal length. This requirement is the other hand side of the actual

The software component "Conditioning SW-C" is delivered by the OEM for the sake of implementing special filtering or averaging algorithms applied on the measured sensor data. Thus, the mapping of software component to this ECU is fixed, already. To fulfill certain non-functional requirements, the implementing [RunnableEntity](#page-203-0) of software component "Conditioning" needs to be executed straight away after [RunnableEntity](#page-203-0)

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<TYPE-TREF DEST=**"SENSOR-ACTUATOR-SW-COMPONENT-TYPE"**>**/ **SensorPackage**/**SensorComponent</TYPE-TREF>**

**<SHORT-NAME>OutputRunnable</SHORT-NAME>**

**</R-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**<SWC-INTERNAL-BEHAVIOR>**

**<RUNNABLE-ENTITY>**

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE> <COMPOSITION-SW-COMPONENT-TYPE>**

**<SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE>**

**<INTERNAL-BEHAVIORS>**

**<RUNNABLES>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<COMPONENTS>**

**</COMPONENTS>**

**</ELEMENTS> </AR-PACKAGE>**

scenario.

142 of 219

**</PORTS>**

of component "Sensor SW-C" and right before [RunnableEntity](#page-203-0) of component "Output SW-C". In addition, the Tier-1 needs information about the execution times of the runnable entity he has to expect when integrating the software component "Conditioning SW-C". Specifying this can be done by describing the measured (or simulated, estimated, etc.) execution times of the [RunnableEntity](#page-203-0). The following subsections give a brief idea how this can be accomplished by utilizing the capabilities of the AUTOSAR

At first, timing descriptions and constraints on VFB level are defined. The component "Conditioning SW-C" receives data via its required port "UnprocessedSensorData" at a specific point in time. This point is denoted by the event "ConditioningReceived", whereas the event "ConditioningSent" denotes the point in time data is sent via the provided port "ProcessedSensorData". To prescribe a "maximum age" for the reading input the [LatencyTimingConstraint](#page-111-0) is used. For this, the *external* event "Sensor-DataProduced" is defined. Based on this, an event chain between this external event "SensorDataProduced" and the "ConditioningReceived" event is specified — the event "SensorDataProduced" plays the role of the stimulus event and the event "ConditioningReceived" is playing the role of the response event with regard to the specified event chain. The latency timing constraint is pointing to this event chain. The representation of the events, event chain and the corresponding timing constraint is shown in listing

**Listing 8.2: LatencyConstraint and related events on VfbTiming view**

**<SHORT-NAME>ConditioningReceived</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**SensorPackage**/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**SensorPackage**/

**ConditioningComponent**/**UnprocessedSensorData</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **InternalSensorData**/**internValueX</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**ConditioningComponent**/**ProcessedSensorData</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **InternalSensorData**/**internValueX</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<SHORT-NAME>SensorVfbTiming</SHORT-NAME>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>ConditioningSent</SHORT-NAME>**

**<SHORT-NAME>SensorDataProduced</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

Specification of Timing Extensions.

**<VFB-TIMING>**

**<TIMING-DESCRIPTIONS>**

<span id="page-142-0"></span>**8.1.1 VFB view**

<span id="page-142-1"></span>[8.2.](#page-142-1)

143 of 219

**<IS-EXTERNAL>true</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>InputVfbLatency</SHORT-NAME>**

**<CSE-CODE-FACTOR>**40**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**50**</CSE-CODE-FACTOR>**

**TARGET-COMPONENT-REF>**

**<SHORT-NAME>SensorRunnableRef</SHORT-NAME>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**1**</CSE-CODE>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT> <EXECUTION-ORDER-CONSTRAINT> <SHORT-NAME>EOC1</SHORT-NAME>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**<SUCCESSOR-REFS>**

**EXECUTABLE-REF>**

**<EOC-EXECUTABLE-ENTITY-REF>**

**<ORDERED-ELEMENTS>**

**<CATEGORY />**

**-REF>**

**<SEGMENT-REFS>**

**> </SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

144 of 219

**RESPONSE-REF>**

**<SHORT-NAME>InputVfbChain</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**SensorPackage**/

**ConditioningComponent**/**UnprocessedSensorData</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **InternalSensorData**/**internValueX</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/ **TimingPackage**/**SensorVfbTiming**/**ConditioningReceived</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<LATENCY-CONSTRAINT-TYPE>AGE</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**TimingPackage**/**SensorVfbTiming**/**InputVfbChain</SCOPE-REF>**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/ **SensorPackage**/**TopLevelComposition**/**sensorComponent</**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage**/ **SensorComponent**/**SensorBehavior**/**SensorRunnable</**

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**TimingPackage**/**SensorVfbTiming**/**EOC1**/ **ConditioningRunnableRef</SUCCESSOR-REF>**

— AUTOSAR CONFIDENTIAL —

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**TimingPackage**/**SensorVfbTiming**/**SensorDataProduced</STIMULUS**

**TimingPackage**/**SensorVfbTiming**/**InputVfbChain</SEGMENT-REF**

**</SUCCESSOR-REFS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**<SUCCESSOR-REFS>**

**</SUCCESSOR-REFS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**</EXECUTION-ORDER-CONSTRAINT>**

<span id="page-144-1"></span>the [ExecutionOrderConstraint](#page-125-0) is shown in listing [8.3.](#page-144-1)

**<EXECUTION-ORDER-CONSTRAINT> <SHORT-NAME>EOC1</SHORT-NAME>**

**<COMPONENT-IREF>**

**<EOC-EXECUTABLE-ENTITY-REF>**

**<ORDERED-ELEMENTS>**

**</ORDERED-ELEMENTS>**

**</TIMING-REQUIREMENTS>**

**</VFB-TIMING>**

<span id="page-144-0"></span>**8.1.2 ECU view**

145 of 219

**EXECUTABLE-REF> </EOC-EXECUTABLE-ENTITY-REF>**

**</SUCCESSOR-REF>**

**TARGET-COMPONENT-REF>**

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ **SensorPackage**/**TopLevelComposition</COMPONENT-REF>**

After generating the ECU extract, implementation related details of the ECU are available and execution order constraints for the mapped software components — more precise, their runnable entities — exist. For the sake of easiness, each software component implements one [RunnableEntity](#page-203-0). Constraining their execution order using

**Listing 8.3: Execution Order Constraint for Three Runnable Entities**

**<SHORT-NAME>SensorRunnableRef</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**<SHORT-NAME>ConditioningRunnableRef</SHORT-NAME>**

**SensorPackage**/**TopLevelComposition**/

**ConditioningRunnable</EXECUTABLE-REF>**

**<SHORT-NAME>OutputRunnableRef</SHORT-NAME>**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/

**conditioningComponent</TARGET-COMPONENT-REF>**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage**/ **ConditioningComponent**/**ConditioningBehavior**/

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/ **SensorPackage**/**TopLevelComposition**/**outputComponent</**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage**/ **OutputComponent**/**OutputBehavior**/**OutputRunnable</**

**TimingPackage**/**SensorVfbTiming**/**EOC1**/**OutputRunnableRef**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/ **SensorPackage**/**TopLevelComposition**/**sensorComponent</**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage**/ **SensorComponent**/**SensorBehavior**/**SensorRunnable</**

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/

**conditioningComponent</TARGET-COMPONENT-REF>**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage**/ **ConditioningComponent**/**ConditioningBehavior**/

**<SUCCESSOR-REF DEST=**"EOC-EXECUTABLE-ENTITY-REF"**>**/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/ **SensorPackage**/**TopLevelComposition**/**outputComponent</**

**<EXECUTABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**SensorPackage**/ **OutputComponent**/**OutputBehavior**/**OutputRunnable</**

**TimingPackage**/**SensorVfbTiming**/**EOC1**/**OutputRunnableRef**

**TimingPackage**/**SensorVfbTiming**/**EOC1**/ **ConditioningRunnableRef</SUCCESSOR-REF>**

**<SHORT-NAME>ConditioningRunnableRef</SHORT-NAME>**

**SensorPackage**/**TopLevelComposition**/

**ConditioningRunnable</EXECUTABLE-REF>**

**<SHORT-NAME>OutputRunnableRef</SHORT-NAME>**

Another typical constraint describes the maximum time to be elapsed for sending data on the bus. Therefore, an event "DataTransmitted" representing the point in time the data is sent on the bus is specified using the event type [TDEventFrame](#page-62-3) (listing [8.4\)](#page-145-0). Additionally a [TimingDescriptionEventChain](#page-85-0) is specified having "ConditioningSent" as stimulus event and "DataTransmitted" as response event (see listing

**Listing 8.4: Event describing the point in time where data is sent on the bus**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>DataTransmitted</SHORT-NAME>**

**TARGET-COMPONENT-REF>**

**</COMPONENT-IREF>**

**<SUCCESSOR-REFS>**

**</SUCCESSOR-REFS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**<SUCCESSOR-REFS>**

**</SUCCESSOR-REFS>**

**<COMPONENT-IREF>**

**</COMPONENT-IREF>**

**</EXECUTION-ORDER-CONSTRAINT>**

**</ORDERED-ELEMENTS>**

**<TD-EVENT-FRAME>**

<span id="page-145-0"></span>[8.5\)](#page-146-1).

146 of 219

**EXECUTABLE-REF> </EOC-EXECUTABLE-ENTITY-REF>**

**</SUCCESSOR-REF>**

**TARGET-COMPONENT-REF>**

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**EXECUTABLE-REF>**

**</EOC-EXECUTABLE-ENTITY-REF> <EOC-EXECUTABLE-ENTITY-REF>**

**<FRAME-REF DEST=**"FLEXRAY-FRAME"**>**/**SystemDescriptionPackage**/

**SystemDescriptionPackage**/**SampleFrCluster**/**FrChannel110MBit<**

**TimingPackage**/**SensorVfbTiming**/**ConditioningSent</STIMULUS-**

**TimingPackage**/**SensorEcuTiming**/**SensorEcuChain</SEGMENT-**

**<PHYSICAL-CHANNEL-REF DEST=**"FLEXRAY-PHYSICAL-CHANNEL"**>**/

**<TD-EVENT-TYPE>FRAME**-**TRANSMITTED**-**ON**-**BUS</TD-EVENT-TYPE>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

**<LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-TYPE>**

**TimingPackage**/**SensorEcuTiming**/**SensorEcuChain</SCOPE-REF>**

**<RESPONSE-REF DEST=**"TD-EVENT-FRAME"**>**/**TimingPackage**/ **SensorEcuTiming**/**DataTransmitted</RESPONSE-REF>**

The constraint prescribing the maximum latency between the point in time the stimulus event occurs and the point in time the response event occurs is shown in listing [8.6.](#page-146-2)

<span id="page-146-2"></span>**Listing 8.6: Latency constraint prescribing the maximum latency of sending path within**

**<SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/

This example illustrates an example for the definition of timing constraints in an engine management system. Although the system is simplified to be included within this

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>SensorEcuLatency</SHORT-NAME>**

**<CSE-CODE-FACTOR>**400**</CSE-CODE-FACTOR>**

<span id="page-146-1"></span>**Listing 8.5: Event chain describing the sending path of data**

**<SHORT-NAME>SensorEcuChain</SHORT-NAME>**

**SensorFrame</FRAME-REF>**

**/PHYSICAL-CHANNEL-REF>**

**<TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TD-EVENT-FRAME>**

**REF>**

**<SEGMENT-REFS>**

**REF> </SEGMENT-REFS>**

**<TIMING-REQUIREMENTS>**

**<MAXIMUM>**

**</MAXIMUM>**

<span id="page-146-0"></span>**8.2 Engine control**

**</TIMING-REQUIREMENTS>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

chapter it is based on a real world example in its basic concepts.

**the ECU**

147 of 219

The example system is an air mass controlled gasoline internal combustion engine control system. Roughly, the functionality of software components can be categorized

**Sensors** Three [SensorActuatorSwComponentType](#page-208-2)s called "MassAirFlowSen-

**Application Based Calculation** Most [ApplicationSwComponentType](#page-178-2)s calculate

**Actuators** The control of the actuators is encapsulated by the [SensorActuator-](#page-208-2)

**Engine Mode and Control** The engine can be operated in different operation modes.

**Miscellaneous** The [AtomicSwComponentType](#page-178-0) "InjBatVoltCorrectionSensor" pro-

Since giving a complete overview of the system would result in an highly connected graph, Figure [8.2](#page-148-1) shows a simplified sketch of the [System](#page-214-0) because a detailed presentation of such a system would go far beyond the scope of this section. The blue colored lines show important signal paths that are considered to be important for timing

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

analysis and are typically subject to be constrained by timing requirements.

vides the input from the battery voltage sensor. The [AtomicSwComponent-](#page-178-0)[Type](#page-178-0)"CylNumObserver" is checking whether a change in the cylinder number is sensed and afterwards schedules the application based calculation. In this example application it is assumed that the cylinder number is provided externally

sor", "AcceleratorPedalSensor", and "ThrottleSensor" are responsible for reading

the new control factors for the engine. In summary these components are "AcceleratorPedalVoter", "ThrottleController", "ThrottleChange", "BaseFuelMass",

[SwComponentType](#page-208-2)s "ThrottleActuator", "InjectionActuator", and "IgnitionAcuta-

The [AtomicSwComponentType](#page-178-0) "OperatingMode" includes a state machine which decides what setting for the application based calculation is used depending on the current mode, for example normal drive, idle speed, etc. Similar values are delivered by the "IdleSpeedControl" which determines important inputs

<span id="page-147-0"></span>**8.2.1 Overview**

tor".

148 of 219

as described in the following:

in the most important control factors.

"TransientFuelMass", "Ignition", and "TotalFuelMass".

for application calculation during idle speed.

within a rate of 2,5ms.

<span id="page-148-1"></span>**Figure 8.2: Rough sketch of an internal combustion engine control system including**

Assumed the following timing requirements are stated and imposed on the sketched

1. When the position of the accelerator pedal changes then the throttle shall be

2. The maximum age of the throttle position value tolerated by the application soft-

3. The calculation of ignition timing shall be completed latest 50ms after the a

4. The calculation of the ignition timing shall be completed 3ms after the [BswIn](#page-184-1)[terruptEntity](#page-184-1) of the Basic Software Module called "Camshaft" has been ac-

5. For each cylinder the calculation of the corresponding injection mass shall be activated every 20ms (50Hz) and shall be completed not later than 20ms after its

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

change of the position of the accelerator pedal has been detected.

**important signal flow paths.**

<span id="page-148-0"></span>**8.2.2 Timing Requirements**

actuated within 30ms.

ware shall not exceed 10ms.

engine control application:

tivated.

activation.

149 of 219

The listed requirements above need to be transformed into timing requirements captured by the capabilities of the AUTOSAR Specification of Timing Extensions. The following subsections present how the timing models look alike for every of those re-

It should be understood that the requirements from section [8.2.2](#page-148-0) can be mapped to timing constraints that reference different parts of the system. Since a comprehensive and detailed overview of the whole system would go beyond the scope of this section only the important parts of the system and its timing are given to convey the idea behind using the AUTOSAR Specification of Timing Extensions for each presented

The requirements 1 to 3 are expressed in the VFB view respectively VFB Timing ([Vf-](#page-24-0)

Figure [8.3](#page-150-0) shows the simplified signal flow and involved components. It has been identified that the critical path of execution has an effect on four software components. The sensor software component "AccelleratorPedal" is responsible for reading in the signal and passes it to the application software component "AccelleratorPedalVoter". Afterwards the processed signal is further processed in the application software component "ThrottleController" until it is finally sent to the actuator via the actuator software component "ThrottleActuator". For specification of the timing constraint a timing description event chain must be defined along with the appropriate timing description events. These timing descriptions and timing constraints are presented in listing [8.7](#page-150-1) and cover

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-149-0"></span>**8.2.3 Formal description of timing constraints in VFB View**

quirements.

timing requirement.

<span id="page-149-1"></span>**8.2.3.1 Requirement 1**

the whole path from the sensor to the actuator.

[bTiming](#page-24-0)).

150 of 219

<span id="page-150-0"></span>**Figure 8.3: Involved components for signal flow from "AcelleratorPedal" to "ThrottleAc-**

Since a timing constraint is imposed on the "sensor to actuator" communication the chosen constraint is a [LatencyTimingConstraint](#page-111-0) and its type is "Reaction". Also note that the overall timing event chain references all event chain segments the event

**Listing 8.7: Event Definitions and Constraints for Requirement 1**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/

**<SHORT-NAME>RAcceleratorPedalPositionSensorReceived</SHORT-**

**AcceleratorPedal**/**RAcceleratorPedalPositionSensor</PORT-REF**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/

**AcceleratorPedalPositionSensor</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>PAcceleratorPedalPositionSent</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

— AUTOSAR CONFIDENTIAL —

**AcceleratorPedal**/**PAcceleratorPedalPosition</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **IAcceleratorPedalPosition**/**AcceleratorPedalPosition</DATA-**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>EngineControlVfbTiming1</SHORT-NAME>**

**IAcceleratorPedalPositionSensor**/

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**ELEMENT-REF>**

**tuator" for timing requirement 1.**

**<VFB-TIMING>**

**<TIMING-DESCRIPTIONS>**

**NAME>**

**>**

<span id="page-150-1"></span>chain consists of.

151 of 219

**<SHORT-NAME>RAcceleratorPedalPositionReceived</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>RVotedPedalPositionReceived</SHORT-NAME>**

**ThrottleController**/**RVotedPedalPosition</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **IVotedPedalPosition**/**VotedPedalPosition</DATA-ELEMENT-REF>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>PUnlimitedThrottlePositionSent</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>PUnlimitedThrottlePositionActuatorSent</SHORT-**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/

**<SHORT-NAME>PVotedPedalPositionSent</SHORT-NAME>**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/

**AcceleratorPedalVoter**/**RAcceleratorPedalPosition</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **IAcceleratorPedalPosition**/**AcceleratorPedalPosition</DATA-**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**AcceleratorPedalVoter**/**PVotedPedalPosition</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **IVotedPedalPosition**/**VotedPedalPosition</DATA-ELEMENT-REF>**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**ThrottleController**/**PUnlimitedThrottlePosition</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **IUnlimitedThrottlePosition**/**UnlimitedThrottlePosition</DATA**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<SHORT-NAME>RUnlimitedThrottlePositionReceived</SHORT-NAME>**

**ThrottleActuator**/**RUnlimitedThrottlePosition</PORT-REF> <DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **IUnlimitedThrottlePosition**/**UnlimitedThrottlePosition</DATA**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**-ELEMENT-REF>**

**-ELEMENT-REF>**

**NAME>**

152 of 219

**ELEMENT-REF>**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/

**REF>**

**-ELEMENT-REF>**

**RESPONSE-REF>**

**STIMULUS-REF>**

**</RESPONSE-REF>**

**</STIMULUS-REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**-REF> <SEGMENT-REFS>**

**-REF>**

153 of 219

**RESPONSE-REF>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

/**EngineControlVfbTiming1**/

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>TimingChain1Seg0</SHORT-NAME>**

**<SHORT-NAME>TimingChain1Seg1</SHORT-NAME>**

**<SHORT-NAME>TimingChain1Seg1\_1</SHORT-NAME>**

**<SHORT-NAME>TimingChain1Seg2</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**ThrottleActuator**/**PUnlimitedThrottlePositionActuator</PORT-**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **IUnlimitedThrottlePosition**/**UnlimitedThrottlePosition</DATA**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing**

**RAcceleratorPedalPositionSensorReceived</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming1**/**PAcceleratorPedalPositionSent</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg0</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming1**/**PAcceleratorPedalPositionSent</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming1**/**RAcceleratorPedalPositionReceived**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg1</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming1**/**RAcceleratorPedalPositionReceived**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming1**/**PVotedPedalPositionSent</RESPONSE**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg1\_1</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming1**/**PVotedPedalPositionSent</STIMULUS**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming1**/**RVotedPedalPositionReceived</**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg2</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming1**/**RVotedPedalPositionReceived</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming1**/**PUnlimitedThrottlePositionSent</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg2\_1</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming1**/**PUnlimitedThrottlePositionSent</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg3</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing**

**PUnlimitedThrottlePositionActuatorSent</RESPONSE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg4</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing**

**RAcceleratorPedalPositionSensorReceived</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing**

**PUnlimitedThrottlePositionActuatorSent</RESPONSE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg0</SEGMENT-REF>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**RUnlimitedThrottlePositionReceived</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing**

**RUnlimitedThrottlePositionReceived</RESPONSE-REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**STIMULUS-REF>**

**RESPONSE-REF>**

**STIMULUS-REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

154 of 219

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

/**EngineControlVfbTiming1**/

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

/**EngineControlVfbTiming1**/

/**EngineControlVfbTiming1**/

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

/**EngineControlVfbTiming1**/

/**EngineControlVfbTiming1**/

**<SHORT-NAME>TimingChain1Seg2\_1</SHORT-NAME>**

**<SHORT-NAME>TimingChain1Seg3</SHORT-NAME>**

**<SHORT-NAME>TimingChain1Seg4</SHORT-NAME>**

**<SHORT-NAME>TimingChain1AllSeg</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg1</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg1\_1</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg2</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg2\_1</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg3</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1Seg4</SEGMENT-REF>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<MINIMUM>**

**</MINIMUM> <MAXIMUM>**

**</MAXIMUM>**

**</VFB-TIMING>**

<span id="page-154-0"></span>**8.2.3.2 Requirement 2**

nents.

155 of 219

**</TIMING-REQUIREMENTS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SHORT-NAME>TimingChain1AllSegLatency</SHORT-NAME>**

**<CSE-CODE-FACTOR>**28**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**30**</CSE-CODE-FACTOR>**

**<LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1AllSeg</SCOPE-REF>**

**<COMPONENT-REF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/**Components**/

Requirement 2 specifies a typical timing constraint concerning the age of data provided by a sensor. For calculation in the [AtomicSwComponentType](#page-178-0) called "BaseFuelMass" — which is here chosen as an example of the application software — a maximum age of input data concerning the throttle angle must be guaranteed. The sensor value is determined in the [SensorActuatorSwComponentType](#page-208-2) called "ThrottleSensor" and is passed to the application software. Figure [8.4](#page-155-0) shows all involved software compo-

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**1**</CSE-CODE>**

**<CSE-CODE>**1**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**EngineControl</COMPONENT-REF>**

<span id="page-155-0"></span>**Figure 8.4: Involved components for signal flow from "ThrottleSensor" to application**

Please note that even if the signal flow continuous to other parts of the system, it is possible to specify only this aspect of the desired timing behavior as shown in listing

**Listing 8.8: Event Definitions and Constraints for Requirement 2**

**<SHORT-NAME>RThrottlePositionSensorReceived</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>RThrottlePositionReceived</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>PThrottlePositionSent</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/**ThrottleSensor**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **IThrottlePositionSensor**/**ThrottlePositionSensor</DATA-**

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/**ThrottleSensor**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **IThrottlePosition**/**ThrottlePosition</DATA-ELEMENT-REF>**

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/**BaseFuelMass**/

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<SHORT-NAME>EngineControlVfbTiming2</SHORT-NAME>**

**RThrottlePositionSensor</PORT-REF>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**RThrottlePosition</PORT-REF>**

**PThrottlePosition</PORT-REF>**

**component "BaseFuelMass" for timing requirement 2.**

**<TIMING-DESCRIPTIONS>**

**ELEMENT-REF>**

**<VFB-TIMING>**

<span id="page-155-1"></span>[8.8.](#page-155-1)

156 of 219

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **IThrottlePosition**/**ThrottlePosition</DATA-ELEMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming2**/**RThrottlePositionSensorReceived</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming2**/**PThrottlePositionSent</RESPONSE-**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming2**/**TimingChain2Seg0</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming2**/**PThrottlePositionSent</STIMULUS-**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming2**/**RThrottlePositionReceived</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming2**/**TimingChain2Seg1</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming2**/**RThrottlePositionSensorReceived</**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming2**/**RThrottlePositionReceived</**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming2**/**TimingChain2Seg0</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming2**/**TimingChain2Seg1</SEGMENT-REF>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>TimingChain2AllSegLatency</SHORT-NAME> <LATENCY-CONSTRAINT-TYPE>AGE</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming2**/**TimingChain2Seg1</SCOPE-REF>**

**<CSE-CODE-FACTOR>**10**</CSE-CODE-FACTOR>**

— AUTOSAR CONFIDENTIAL —

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**STIMULUS-REF>**

**REF> <SEGMENT-REFS>**

**REF>**

**RESPONSE-REF>**

**STIMULUS-REF>**

**RESPONSE-REF>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<MAXIMUM>**

157 of 219

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SHORT-NAME>TimingChain2Seg0</SHORT-NAME>**

**<SHORT-NAME>TimingChain2Seg1</SHORT-NAME>**

**<SHORT-NAME>TimingChain2AllSeg</SHORT-NAME>**

**</MAXIMUM>**

**</VFB-TIMING>**

<span id="page-157-0"></span>**8.2.3.3 Requirement 3**

<span id="page-157-2"></span>**ment 3.**

158 of 219

**<VFB-TIMING>**

**<TIMING-DESCRIPTIONS>**

**</TIMING-REQUIREMENTS>**

sisting of timing descriptions and timing constraints.

**</LATENCY-TIMING-CONSTRAINT>**

In requirement 3 a more complex timing description event chain is constrained. The first part of the event chain is already defined in the context of requirement 1. Thus, one can reference the set of defined events as well as the already specified timing description event chains. The second part of the event chain captures the feedback in the system that observes the sensor, in particular "ThrottleSensor". Please note that all events must have a functional dependency, so it is important to understand that the [SensorActuatorSwComponentType](#page-208-2) "ThrottleSensor" must utilize up-to-date information of the [SensorActuatorSwComponentType](#page-208-2) "ThrottleActuator". Figure [8.5](#page-157-1) shows the entire signal path and listing [8.9](#page-157-2) presents the entire timing information con-

<span id="page-157-1"></span>**Figure 8.5: Involved components for signal flow from sensor software component "AccelleratorPedal" to actuator software component "IgnitionActuator" for timing require-**

**Listing 8.9: Event Definitions and Constraints for Requirement 3**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>EngineControlVfbTiming3</SHORT-NAME>**

**<TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>PMafRateOutSent</SHORT-NAME>**

**IMafRateOut**/**MafRateOut</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>RMafRateOutReceived</SHORT-NAME>**

**IMafRateOut**/**MafRateOut</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<SHORT-NAME>PIgnitionTimingSent</SHORT-NAME>**

**<SHORT-NAME>RIgnitionTimingReceived</SHORT-NAME>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/ **IngnitionActuator**/**RIgnitionTiming</PORT-REF>**

**<SHORT-NAME>TimingChain3Seg0</SHORT-NAME>**

**<SHORT-NAME>TimingChain3Seg1</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/**BaseFuelMass**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/**Components**/**Ignition**/

**<PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/**Components**/**Ignition**/

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **IIgnitionTiming**/**IgnitionTiming</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**PROTOTYPE**-**SENT</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/**Interfaces**/ **IIgnitionTiming**/**IgnitionTiming</DATA-ELEMENT-REF> <TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>VARIABLE**-**DATA**-

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming3**/**TimingChain3Seg0</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming3**/**PMafRateOutSent</STIMULUS-REF>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**RUnlimitedThrottlePositionReceived</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming3**/**PMafRateOutSent</RESPONSE-REF>**

**PROTOTYPE**-**RECEIVED</TD-EVENT-VARIABLE-DATA-PROTOTYPE-TYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**PMafRateOut</PORT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**RMafRateOut</PORT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**PIgnitionTiming</PORT-REF>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TD-EVENT-VARIABLE-DATA-PROTOTYPE>**

**<IS-EXTERNAL>false</IS-EXTERNAL>**

**</TD-EVENT-VARIABLE-DATA-PROTOTYPE> <TIMING-DESCRIPTION-EVENT-CHAIN>**

/**EngineControlVfbTiming1**/

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

159 of 219

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming3**/**RMafRateOutReceived</RESPONSE-REF**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming3**/**TimingChain3Seg1\_1</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming3**/**RMafRateOutReceived</STIMULUS-REF**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming3**/**PIgnitionTimingSent</RESPONSE-REF**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming3**/**TimingChain3Seg1\_1</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming3**/**PIgnitionTimingSent</STIMULUS-REF**

**<RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming3**/**RIgnitionTimingReceived</RESPONSE**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming3**/**TimingChain3Seg2</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing**

**RAcceleratorPedalPositionSensorReceived</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing** /**EngineControlVfbTiming3**/**RIgnitionTimingReceived</RESPONSE**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming1**/**TimingChain1AllSeg</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming2**/**TimingChain2Seg0</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming2**/**TimingChain2Seg1</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming3**/**TimingChain3Seg0</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming3**/**TimingChain3Seg1</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming3**/**TimingChain3Seg1\_1</SEGMENT-REF>**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**>**

**>**

**>**

**>**

**-REF> <SEGMENT-REFS>**

**-REF> <SEGMENT-REFS>**

160 of 219

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

/**EngineControlVfbTiming1**/

**<SHORT-NAME>TimingChain3Seg1\_1</SHORT-NAME>**

**<SHORT-NAME>TimingChain3Seg2</SHORT-NAME>**

**<SHORT-NAME>TimingChain3AllSeg</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming3**/**TimingChain3Seg2</SEGMENT-REF>**

**<SHORT-NAME>TimingChain3AllSegLatency</SHORT-NAME>**

**<CSE-CODE-FACTOR>**50**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**5**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**50**</CSE-CODE-FACTOR>**

Since requirement 4 references to events that are related to basic software modules, namely the interrupt system, the events must be defined in the scope of the ECU View

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<SHORT-NAME>TimingChain3AllSegLatency</SHORT-NAME>**

**<LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming3**/**TimingChain3AllSeg</SCOPE-REF>**

**<LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlVfbTiming3**/**TimingChain3AllSeg</SCOPE-REF>**

**<SOURCE-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing**/

**PUnlimitedThrottlePositionActuatorSent</SOURCE-REF> <TARGET-REF DEST=**"TD-EVENT-VARIABLE-DATA-PROTOTYPE"**>**/**Timing**/ **EngineControlVfbTiming2**/**RThrottlePositionReceived</TARGET-**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-GUARANTEES>**

**<MAXIMUM>**

**</MAXIMUM>**

**</TIMING-GUARANTEES> <TIMING-REQUIREMENTS>**

> **REF> <MAXIMUM>**

**</MAXIMUM>**

**<MAXIMUM>**

**</MAXIMUM>**

respectively ECU Timing ([EcuTiming](#page-29-1)).

161 of 219

**</VFB-TIMING>**

**</TIMING-REQUIREMENTS>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**<OFFSET-TIMING-CONSTRAINT>**

**<SHORT-NAME>Otc</SHORT-NAME>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

<span id="page-160-0"></span>**8.2.4 Formal description of timing constraints in ECU View**

**</OFFSET-TIMING-CONSTRAINT> <LATENCY-TIMING-CONSTRAINT>**

**EngineControlVfbTiming1**/

The stimulus event of the timing description event chain for this requirements is the start of the [BswInterruptEntity](#page-184-1) of the basic software module called "Camshaft". And as a result the runnable entity of the software component "IgnitionActuator" is activated. The response event of the timing description event chain is the termination of the [RunnableEntity](#page-203-0) belonging to the software component "IgnitionActuator" as

<span id="page-161-1"></span>**Figure 8.6: Involved components and control flow for timing requirement 4.**

The timing description events and event chains for this case are presented in listing

**Listing 8.10: Event Definitions and Constraints for Requirement 4**

**<SHORT-NAME>CamShaftISRActivated</SHORT-NAME>**

**<SHORT-NAME>CamShaftISRStarted</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<BSW-MODULE-ENTITY-REF DEST=**"BSW-INTERRUPT-ENTITY"**>**/**Modules**/ **CamShaft**/**CamShaftBehavior**/**CamShaftISR</BSW-MODULE-ENTITY-**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>BSW**-**MODULE**-**ENTITY**-**ACTIVATED</TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**

**<SHORT-NAME>EngineControlEcuTiming</SHORT-NAME>**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR>**

**</TD-EVENT-BSW-INTERNAL-BEHAVIOR> <TD-EVENT-BSW-INTERNAL-BEHAVIOR>**

<span id="page-161-0"></span>**8.2.4.1 Requirement 4**

shown in Figure [8.6.](#page-161-1)

<span id="page-161-2"></span>[8.10.](#page-161-2)

162 of 219

**<ECU-TIMING>**

**<TIMING-DESCRIPTIONS>**

**REF>**

**<BSW-MODULE-ENTITY-REF DEST=**"BSW-INTERRUPT-ENTITY"**>**/**Modules**/ **CamShaft**/**CamShaftBehavior**/**CamShaftISR</BSW-MODULE-ENTITY-**

**<BSW-MODULE-ENTITY-REF DEST=**"BSW-INTERRUPT-ENTITY"**>**/**Modules**/ **CamShaft**/**CamShaftBehavior**/**CamShaftISR</BSW-MODULE-ENTITY-**

**<SHORT-NAME>IgnitionActuatorCalculationActivated</SHORT-NAME>**

**<SHORT-NAME>IgnitionActuatorCalculationStarted</SHORT-NAME>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>RUNNABLE**-**ENTITY**-**STARTED<**

**<SHORT-NAME>IgnitionActuatorCalculationTerminated</SHORT-NAME**

**<STIMULUS-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/**Timing**/ **EngineControlEcuTiming**/**CamShaftISRStarted</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/**Timing**/ **EngineControlEcuTiming**/**CamShaftIsrTerminated</RESPONSE-REF**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlEcuTiming**/**TimingChain4Seg1</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/**Timing**/ **EngineControlEcuTiming**/**CamShaftIsrTerminated</STIMULUS-REF**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>BSW**-**MODULE**-**ENTITY**-**STARTED</TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**

**<TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>BSW**-**MODULE**-**ENTITY**-**TERMINATED</TD-EVENT-BSW-INTERNAL-BEHAVIOR-TYPE>**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**Components**/ **IngnitionActuator**/**IgnitionActuatorBehavior**/ **IngnitionActuatorCalculation</RUNNABLE-REF> <TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>RUNNABLE**-**ENTITY**-**ACTIVATED</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**Components**/ **IngnitionActuator**/**IgnitionActuatorBehavior**/ **IngnitionActuatorCalculation</RUNNABLE-REF>**

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**Components**/ **IngnitionActuator**/**IgnitionActuatorBehavior**/ **IngnitionActuatorCalculation</RUNNABLE-REF> <TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>RUNNABLE**-**ENTITY**-**TERMINATED</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**/TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<SHORT-NAME>TimingChain4Seg1</SHORT-NAME>**

**<SHORT-NAME>TimingChain4Seg2</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>CamShaftIsrTerminated</SHORT-NAME>**

**REF>**

**REF>**

**>**

**>**

**>**

163 of 219

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TD-EVENT-BSW-INTERNAL-BEHAVIOR> <TD-EVENT-BSW-INTERNAL-BEHAVIOR>**

**</TD-EVENT-BSW-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**<RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/**Timing**/ **EngineControlEcuTiming**/**IgnitionActuatorCalculationStarted<**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlEcuTiming**/**TimingChain4Seg2</SEGMENT-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/**Timing**/ **EngineControlEcuTiming**/**IgnitionActuatorCalculationStarted<**

**<RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/**Timing**/

**IgnitionActuatorCalculationTerminated</RESPONSE-REF>**

**<STIMULUS-REF DEST=**"TD-EVENT-BSW-INTERNAL-BEHAVIOR"**>**/**Timing**/ **EngineControlEcuTiming**/**CamShaftISRStarted</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/**Timing**/

**IgnitionActuatorCalculationTerminated</RESPONSE-REF>**

**<SHORT-NAME>TimingChain4AllSegLatency</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlEcuTiming**/**TimingChain4AllSeg</SCOPE-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlEcuTiming**/**TimingChain4Seg1</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlEcuTiming**/**TimingChain4Seg2</SEGMENT-REF> <SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlEcuTiming**/**TimingChain4Seg3</SEGMENT-REF>**

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlEcuTiming**/**TimingChain4Seg3</SEGMENT-REF>**

**/RESPONSE-REF>**

**/STIMULUS-REF>**

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**EngineControlEcuTiming**/

**</TIMING-DESCRIPTION-EVENT-CHAIN> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**EngineControlEcuTiming**/

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE-FACTOR>**3**</CSE-CODE-FACTOR>**

**<SHORT-NAME>TimingChain4Seg3</SHORT-NAME>**

**<SHORT-NAME>TimingChain4AllSeg</SHORT-NAME>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**<SEGMENT-REFS>**

**</SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<MAXIMUM>**

**</MAXIMUM>**

**</ECU-TIMING>**

164 of 219

**</TIMING-REQUIREMENTS>**

<span id="page-164-0"></span>**8.2.5 Formal description of timing constraints in SW-C View**

Software Component (SW-C) Timing ([SwcTiming](#page-25-0)).

<span id="page-164-1"></span>**8.2.5.1 Requirement 5**

periodically activated every 20 ms.

**<SWC-TIMING>**

165 of 219

**<CATEGORY />**

**<TIMING-DESCRIPTIONS>**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TD-EVENT-SWC-INTERNAL-BEHAVIOR>**

Requirement 5 refers to execution behavior of a software component's [RunnableEn](#page-203-0)[tity](#page-203-0) and therefore the scope is the Software Component (SW-C) View respectively

The SW-C timing references the internal behavior of [RunnableEntity](#page-203-0) of SW-Cs. Here one reference the [RunnableEntity](#page-203-0) of the software component "Ignition" which is a [ComplexDeviceDriverSwComponentType](#page-189-2). In essence, the stated timing requirement requires firstly that the delay between activation and termination of the [RunnableEntity](#page-203-0) is less than or equal 20 ms and secondly that the [RunnableEn](#page-203-0)[tity](#page-203-0) is triggered at a frequency of 50 Hz which means that the runnable entity is

**Figure 8.7: Involved component and control flow for timing requirement 5.**

**Listing 8.11: Event Definitions and Constraints for Requirement 5**

**<SHORT-NAME>EngineControlSwcTimingIgnition</SHORT-NAME>**

**/TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>IgnitionTimingCalculationActivated</SHORT-NAME> <RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**Components**/**Ignition**/

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>RUNNABLE**-**ENTITY**-**ACTIVATED</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**<SHORT-NAME>IgnitionTimingCalculationStarted</SHORT-NAME> <RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**Components**/**Ignition**/

**<SHORT-NAME>IgnitionTimingCalculationTerminated</SHORT-NAME>**

**IngnitionBehavior**/**IgnitionTimingCalculation</RUNNABLE-REF>**

**IngnitionBehavior**/**IgnitionTimingCalculation</RUNNABLE-REF> <TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>RUNNABLE**-**ENTITY**-**STARTED<**

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**<RUNNABLE-REF DEST=**"RUNNABLE-ENTITY"**>**/**Components**/**Ignition**/

**<STIMULUS-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/**Timing**/

**IgnitionTimingCalculationActivated</STIMULUS-REF> <RESPONSE-REF DEST=**"TD-EVENT-SWC-INTERNAL-BEHAVIOR"**>**/**Timing**/

**IgnitionTimingCalculationTerminated</RESPONSE-REF>**

**<SHORT-NAME>CalculateIgnitionTimingTriggeringConstraint</**

**<LATENCY-CONSTRAINT-TYPE>REACTION</LATENCY-CONSTRAINT-TYPE> <SCOPE-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlSwcTimingIgnition**/**TimingChain5</SCOPE-REF>**

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/**Components**/**Ignition**/

**<SEGMENT-REF DEST=**"TIMING-DESCRIPTION-EVENT-CHAIN"**>**/**Timing**/ **EngineControlSwcTimingIgnition**/**TimingChain5</SEGMENT-REF**

**<TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>RUNNABLE**-**ENTITY**-**TERMINATED</TD-EVENT-SWC-INTERNAL-BEHAVIOR-TYPE>**

**</TD-EVENT-SWC-INTERNAL-BEHAVIOR> <TIMING-DESCRIPTION-EVENT-CHAIN>**

**</TIMING-DESCRIPTION-EVENT-CHAIN>**

**<PERIODIC-EVENT-TRIGGERING>**

**<CSE-CODE>**3**</CSE-CODE>**

**<CSE-CODE>**3**</CSE-CODE>**

**</PERIODIC-EVENT-TRIGGERING> <LATENCY-TIMING-CONSTRAINT>**

**<CSE-CODE>**3**</CSE-CODE>**

**</LATENCY-TIMING-CONSTRAINT>**

**IngnitionBehavior</BEHAVIOR-REF>**

**<SEGMENT-REFS>**

**> </SEGMENT-REFS>**

**</TIMING-DESCRIPTIONS> <TIMING-REQUIREMENTS>**

**<JITTER>**

**</JITTER> <PERIOD>**

**</PERIOD>**

**<MAXIMUM>**

**</MAXIMUM>**

**</SWC-TIMING>**

166 of 219

**</TIMING-REQUIREMENTS>**

**SHORT-NAME>**

**<SHORT-NAME>TimingChain5</SHORT-NAME>**

**EngineControlSwcTimingIgnition**/

**EngineControlSwcTimingIgnition**/

**<CSE-CODE-FACTOR>**1**</CSE-CODE-FACTOR>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

**<SHORT-NAME>TimingChain5Latency</SHORT-NAME>**

**<CSE-CODE-FACTOR>**20**</CSE-CODE-FACTOR>**

<span id="page-165-0"></span>**8.3 Describing and Constraining Sensor and Actuator Timing**

Chapter [5.1](#page-49-0) describes the specification of VFB timing description events and introduces the attribute [isExternal](#page-50-2) of such events. If the attribute is set to TRUE,

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**IngnitionBehavior**/**IgnitionTimingCalculation</RUNNABLE-REF>**

then the event is considered to be *external*, which means that the event is supposed to occur on the physical sensor and/or actuator a [SensorActuatorSwCompo](#page-208-2)[nentType](#page-208-2), a [ComplexDeviceDriverSwComponentType](#page-189-2) and [EcuAbstraction-](#page-192-0)[SwComponentType](#page-192-0) is dealing with. This chapter describes how this attribute is used to describe events for sensor and actuator timing, how the different events of such kind relate to each other in event chains, and how the timing can be constrained using

One of the important purposes of the Timing Extensions is to specify end-to-end timing constraints already in early development phases. However, in the VFB view there does not exist such elements like physical sensors, physical actuators, or other hardware related elements to attach events to. Therefore, timing description events related to the VFB View can be used to declare "external" events. For sensor and actuator timing four cases can be distinguished: external events can be observed between a [SensorAc](#page-208-2)[tuatorSwComponentType](#page-208-2) and a [ComplexDeviceDriverSwComponentType](#page-189-2), as well as between a [SensorActuatorSwComponentType](#page-208-2) and an [EcuAbstraction-](#page-192-0)

In this case the [SensorActuatorSwComponentType](#page-208-2) receives data from the [EcuAbstractionSwComponentType](#page-192-0) or [ComplexDeviceDriverSwComponent-](#page-189-2)[Type](#page-189-2) through a sender-receiver interface via its required port. Two events [TDEvent-](#page-51-1)[VariableDataPrototype](#page-51-1), indicating the receipt of data, are specified and both referencing the same required port and pointing to the the same [VariableDataProto](#page-217-1)[type](#page-217-1). The attribute [isExternal](#page-50-2) of one of those events is set to TRUE and the same

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-208-2). And the notion is that the

In this case the [SensorActuatorSwComponentType](#page-208-2) sends data to the [EcuAbstractionSwComponentType](#page-192-0) or [ComplexDeviceDriverSwComponent-](#page-189-2)[Type](#page-189-2) through a S/R interface via its provided port. Two events [TDEventVariable-](#page-51-1)[DataPrototype](#page-51-1), indicating the sending of data, are specified and both referencing the same provided port and pointing to the the same [VariableDataPrototype](#page-217-1). The attribute [isExternal](#page-50-2) of one of those events is set to TRUE and the same attribute of

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the sending of the data via the corresponding

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

external event occurs before the event indicating the receipt of data.

<span id="page-166-1"></span>**8.3.2 External Event of an Actuator accessed via S/R**

[TimingConstraint](#page-20-2)s.

[SwComponentType](#page-192-0).

<span id="page-166-0"></span>**8.3.1 External Event of a Sensor accessed via S/R**

attribute of the other event is set to FALSE.

the other event is set to FALSE.

167 of 219

provided port of the [SensorActuatorSwComponentType](#page-208-2). And the notion is that the

In this case the [SensorActuatorSwComponentType](#page-208-2) receives data from the [EcuAbstractionSwComponentType](#page-192-0) or [ComplexDeviceDriverSwComponent-](#page-189-2)[Type](#page-189-2) through a C/S interface on its required port. Two events [TDEventOperation](#page-53-1), indicating the receipt of the results of such an operation call, are specified and both referencing the same required port and pointing to the the same [ClientServerOp](#page-189-1)[eration](#page-189-1). The attribute [isExternal](#page-50-2) of one of those events is set to TRUE and the

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-208-2). And the notion is that the external event occurs before the event indicating the receipt of the result of the opera-

In this case the [SensorActuatorSwComponentType](#page-208-2) sends data to the [EcuAbstractionSwComponentType](#page-192-0) or [ComplexDeviceDriverSwComponent-](#page-189-2)

Two events [TDEventOperation](#page-53-1), indicating the invocation of the such an operation call, are specified and both referencing the same required port and pointing to the the same [ClientServerOperation](#page-189-1). The attribute [isExternal](#page-50-2) of one of those events

The semantics of the external event is that it occurs at the hardware level. The semantics of the other event is that it indicates the receipt of the data via the corresponding required port of the [SensorActuatorSwComponentType](#page-208-2). And the notion is that the

To express an end-to-end sensor or actuator timing description event chain that also comprises hardware related latencies, already at VFB level, it is necessary to set the attribute [isExternal](#page-50-2) of the stimulus and/or response accordingly. The overall endto-end timing description event chain thus also comprises the "Input Latency" and/or

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

event indicating the invocation of the operation occurs before the external event.

<span id="page-167-2"></span>**8.3.5 Considering hardware I/O latency of EventChains at VFB-level**

is set to TRUE and the same attribute of the other event is set to FALSE.

event indicating the sending of data occurs before the external event.

<span id="page-167-0"></span>**8.3.3 External Event of a Sensor accessed via C/S**

same attribute of the other event is set to FALSE.

<span id="page-167-1"></span>**8.3.4 External Event of an Actuator accessed via C/S**

[Type](#page-189-2) through a C/S interface on its required port.

tion call.

the "Output Latency".

168 of 219

The input latency is defined as the time latency between the point in time where the data is generated by a hardware I/O (e.g. a physical sensor) and the point in time where it is available for the application component, e.g. a [SensorActuatorSwCom](#page-208-2)[ponentType](#page-208-2). The input latency is the time between the two events described in [8.3.1](#page-166-0)

The output latency is defined as the time latency between the point in time where the data is sent by the application component, e.g. a [SensorActuatorSwComponent-](#page-208-2)[Type](#page-208-2), and the point in time where it is consumed by a hardware I/O (e.g. a physical actuator). The output latency is the time between the two events described in [8.3.2](#page-166-1)

The input or output latency can, for example, be modeled as event chain playing the role of a segment of the overall end-to-end chain. The overall end-to-end chain and also the input and output event chain segments can have attached timing constraints. This way either the overall end-to-end timing behavior or only the input and output

<span id="page-168-4"></span>**A.1 Constraint History of this Document related to AUTOSAR**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

behavior including hardware delay can be constrained already at VFB-level.

<span id="page-168-3"></span>**A History of Constraints and Specification Items**

and [8.3.3,](#page-167-0) respectively, depending on the communication type.

and [8.3.4,](#page-167-1) respectively, depending on the communication type.

<span id="page-168-2"></span>**8.3.6 Constraining Input or Output Latency**

<span id="page-168-0"></span>**8.3.5.1 Input latency**

<span id="page-168-1"></span>**8.3.5.2 Output latency**

**R4.0.1**

169 of 219

<span id="page-168-5"></span>**A.1.1 Changed Constraints in R4.0.1**

<span id="page-168-6"></span>**A.1.2 Added Constraints in R4.0.1**

No constraints were added in this release.

No constraints were changed in this release.

<span id="page-169-0"></span>**A.1.3 Deleted Constraints in R4.0.1**

**R4.0.2**

**R4.0.3**

**Number Heading**

170 of 219

No constraints were deleted in this release.

<span id="page-169-2"></span>**A.2.1 Changed Constraints in R4.0.2**

<span id="page-169-3"></span>**A.2.2 Added Constraints in R4.0.2**

No constraints were added in this release.

<span id="page-169-4"></span>**A.2.3 Deleted Constraints in R4.0.2**

No constraints were deleted in this release.

<span id="page-169-6"></span>**A.3.1 Changed Constraints in R4.0.3**

<span id="page-169-7"></span>**A.3.2 Added Constraints in R4.0.3**

[\[constr\\_4500\]](#page-74-2) Restricted usage of functions

[\[constr\\_4501\]](#page-74-1) Application rule for the occurrence expression [\[constr\\_4502\]](#page-74-3) Use references only as function operands

[\[constr\\_4504\]](#page-113-1) Restricted usage of [AgeConstraint](#page-114-0)

No constraints were changed in this release.

The constraints listed in the table below were added in this release.

[\[constr\\_4505\]](#page-106-1) Specifying minimum and maximum number of occurrences [\[constr\\_4506\]](#page-106-2) Specifying minimum inter-arrival time and pattern length [\[constr\\_4507\]](#page-106-3) Specifying pattern length, pattern jitter and patter period

No constraints were changed in this release.

<span id="page-169-1"></span>**A.2 Constraint History of this Document related to AUTOSAR**

<span id="page-169-5"></span>**A.3 Constraint History of this Document related to AUTOSAR**

[\[constr\\_4503\]](#page-81-2) Restricted usage of [AutosarOperationArgumentInstance](#page-78-0) for Content Filter

**Table A.1: Added Constraints in R4.0.3**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-170-0"></span>**A.3.3 Deleted Constraints in R 4.0.3**

<span id="page-170-2"></span>**A.4.1 Changed Constraints in R4.1.1**

<span id="page-170-3"></span>**A.4.2 Added Constraints in R4.1.1**

[\[constr\\_4509\]](#page-32-3) Only [VfbTiming](#page-24-0) shall be a Blueprint

[\[constr\\_4516\]](#page-86-2) Specifying event chain segments

[\[constr\\_4519\]](#page-102-0) Specifying [patternLength](#page-101-1)

chains

[Group](#page-126-2)

171 of 219

[\[constr\\_4511\]](#page-58-4) Validity of referencing [RunnableEntity](#page-203-0) [\[constr\\_4512\]](#page-58-5) Validity of referencing [VariableAccess](#page-217-2)

[\[constr\\_4517\]](#page-86-3) Referencing no further event chain segments

[\[constr\\_4523\]](#page-132-1) Specifying attributes [maxCycles](#page-127-2) and [maxSlots](#page-127-3) [\[constr\\_4524\]](#page-132-2) Referencing [TimingDescriptionEvent](#page-48-0)

[cutableEntityRefGroup](#page-126-2)s

[\[constr\\_4520\]](#page-120-2) Specifying attribute [synchronizationConstraintType](#page-115-4) [\[constr\\_4521\]](#page-118-3) Specifying attribute [synchronizationConstraintType](#page-115-4)

**R4.1.1**

**Number Heading**

**Number Heading**

No constraints were changed in this release.

<span id="page-170-1"></span>**A.4 Constraint History of this Document related to AUTOSAR**

[\[constr\\_4504\]](#page-113-1) The [AgeConstraint](#page-114-0) is no longer restricted to events of type [TDEventVariable-](#page-51-1)

**Table A.2: Changed Constraints in R4.1.1**

[\[constr\\_4508\]](#page-32-2) [TDEventVfb](#page-49-3) shall reference [PortPrototypeBlueprint](#page-200-1) only in Blueprints

[\[constr\\_4513\]](#page-120-1) [SynchronizationTimingConstraint](#page-115-0) shall reference at least two events [\[constr\\_4514\]](#page-118-2) [SynchronizationTimingConstraint](#page-115-0) shall reference at least two event chains

[\[constr\\_4518\]](#page-86-4) Specifying [stimulus](#page-85-1) event and [response](#page-85-2) event of first and last event chain segment

[\[constr\\_4522\]](#page-116-3) [SynchronizationTimingConstraint](#page-115-0) shall either reference events or event

[\[constr\\_4529\]](#page-135-3) Number of nested elements referenced by the *root* [EOCExecutableEntityRef-](#page-126-2)

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[constr\\_4525\]](#page-128-6) Precedence of successor relationships successor and [directSuccessor](#page-126-3) [\[constr\\_4526\]](#page-135-0) Specifying [maxCycles](#page-127-2) and [maxSlots](#page-127-3) in a Repetitive Execution Order Constraint [\[constr\\_4527\]](#page-135-1) Referencing [TimingDescriptionEvent](#page-48-0) in a Repetitive Execution Order Constraint [\[constr\\_4528\]](#page-135-2) The *root* [EOCExecutableEntityRefGroup](#page-126-2) shall reference only [EOCExe-](#page-126-2)

[\[constr\\_4515\]](#page-86-0) Specifying stimulus and response in [TimingDescriptionEventChain](#page-85-0)

[\[constr\\_4510\]](#page-58-3) Specifying references to [RunnableEntity](#page-203-0) and [VariableAccess](#page-217-2)

[DataPrototype](#page-51-1) only. All events indicating the receipt and reading of data can be

The constraints listed in the table below were changed in this release.

referenced by the [AgeConstraint](#page-114-0).

The constraints listed in the table below were added in this release.

[\[constr\\_4530\]](#page-135-4) An [EOCExecutableEntityRefGroup](#page-126-2) representing a cycle shall reference only [EO-](#page-127-0)

[\[constr\\_4531\]](#page-135-5) Number of nested elements referenced by [EOCExecutableEntityRefGroup](#page-126-2) rep-

**Table A.3: Added Constraints in R4.1.1**

<span id="page-171-1"></span>**A.5 Constraint History of this Document related to AUTOSAR**

[CExecutableEntityRef](#page-127-0)s

resenting a cycle

<span id="page-171-0"></span>**A.4.3 Deleted Constraints in R4.1.1**

**R4.1.2**

**Number Heading**

No constraints were deleted in this release.

<span id="page-171-2"></span>**A.5.1 Changed Constraints in R4.1.2**

<span id="page-171-3"></span>**A.5.2 Added Constraints in R4.1.2**

No constraints were changed in this release.

The constraints listed in the table below were added in this release.

[\[constr\\_4537\]](#page-129-7) References among elements in an [ExecutionOrderConstraint](#page-125-0)

[\[constr\\_4543\]](#page-95-3) Maximum value of the parameter [minimumInterArrivalTime](#page-95-2)

[\[constr\\_4538\]](#page-132-3) Hierarchical Execution Order Constraint: [EOCExecutableEntityRef](#page-127-0) and [EOCEx-](#page-127-0)

[\[constr\\_4539\]](#page-135-6) The successor relationships successor and [directSuccessor](#page-126-3) shall not be used

[\[constr\\_4541\]](#page-131-2) [EOCExecutableEntityRef](#page-127-0) shall reference [ExecutableEntity](#page-194-1) in Ordinary Exe-

[\[constr\\_4542\]](#page-132-4) [EOCExecutableEntityRef](#page-127-0) shall reference [ExecutableEntity](#page-194-1) in Hierarchical

**Table A.4: Added Constraints in R4.1.2**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[ecutableEntityRef](#page-127-0) shall be target or source of a successor relationship

[\[constr\\_4534\]](#page-129-4) Maximum number of [directSuccessor](#page-126-3) relationships

[\[constr\\_4536\]](#page-129-6) Compatible recurrence of any [ExecutableEntity](#page-194-1)

[\[constr\\_4532\]](#page-129-2) Successor relationship is not self-referencing [\[constr\\_4533\]](#page-129-3) Maximum number of successor relationships

[\[constr\\_4540\]](#page-135-7) [maxCycles](#page-127-2) and [maxSlots](#page-127-3) shall not be zero

Execution Order Constraint

cution Order Constraint

<span id="page-171-4"></span>**A.5.3 Deleted Constraints in R4.1.2**

172 of 219

No constraints were deleted in this release.

[\[constr\\_4535\]](#page-129-5) Same Mode of any [ExecutableEntity](#page-194-1)

<span id="page-172-0"></span>**A.6 Constraint History of this Document related to AUTOSAR**

<span id="page-172-4"></span>**A.7 Constraint History of this Document related to AUTOSAR**

[\[constr\\_4528\]](#page-135-2) The *root* [EOCExecutableEntityRefGroup](#page-126-2) shall reference only [EOCExe-](#page-126-2)

[\[constr\\_4530\]](#page-135-4) An [EOCExecutableEntityRefGroup](#page-126-2) representing a cycle shall reference only [EO-](#page-127-0)

[\[constr\\_4535\]](#page-129-5) An [ExecutionOrderConstraint](#page-125-0) needs to be consistent regarding effective modes

**Table A.5: Changed Constraints in R4.2.1**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[CExecutableEntityRef](#page-127-0)s respectively [EOCEventRef](#page-128-5)s

[\[constr\\_4537\]](#page-129-7) References among elements in an [ExecutionOrderConstraint](#page-125-0)

The constraints listed in the table below were added in this release.

[\[constr\\_4545\]](#page-129-0) Referring either [ExecutableEntity](#page-194-1)s or [AbstractEvent](#page-178-1)s

[\[constr\\_4547\]](#page-130-2) Setting the attribute [permitMultipleReferencesToEE](#page-125-2)

[\[constr\\_4544\]](#page-102-1) Specifying [patternLength](#page-101-1), [patternJitter](#page-101-4) and [patternPeriod](#page-101-3)

The constraints listed in the table below were changed in this release.

[cutableEntityRefGroup](#page-126-2)s

[\[constr\\_4533\]](#page-129-3) Maximum number of successor relationships

[\[constr\\_4534\]](#page-129-4) Maximum number of [directSuccessor](#page-126-3) relationships

[\[constr\\_4536\]](#page-129-6) Compatible recurrence of any [ExecutableEntity](#page-194-1)

**R4.1.3**

**R4.2.1**

**Number Heading**

**Number Heading**

173 of 219

<span id="page-172-1"></span>**A.6.1 Changed Constraints in R4.1.3**

<span id="page-172-2"></span>**A.6.2 Added Constraints in R4.1.3**

No constraints were added in this release.

<span id="page-172-3"></span>**A.6.3 Deleted Constraints in R4.1.3**

No constraints were deleted in this release.

<span id="page-172-5"></span>**A.7.1 Changed Constraints in R4.2.1**

<span id="page-172-6"></span>**A.7.2 Added Constraints in R4.2.1**

[\[constr\\_4546\]](#page-129-1) Setting the attribute [isEvent](#page-125-1)

No constraints were changed in this release.

[\[constr\\_4548\]](#page-131-3) [EOCEventRef](#page-128-5) shall reference [AbstractEvent](#page-178-1) in Ordinary Execution Order Con-

[\[constr\\_4549\]](#page-132-5) [EOCEventRef](#page-128-5) shall reference [AbstractEvent](#page-178-1) in Hierarchical Execution Order Con-

[\[constr\\_4550\]](#page-133-1) A Hierarchical Execution Order Constraint shall have an unambiguous root [EOCExe-](#page-126-2)

**Table A.6: Added Constraints in R4.2.1**

<span id="page-173-1"></span>**A.8 Constraint History of this Document related to AUTOSAR**

<span id="page-173-5"></span>**A.9 Constraint History of this Document related to AUTOSAR**

**Table A.7: Added Constraints in R4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The constraints listed in the table below were changed in this release.

[\[constr\\_4501\]](#page-74-1) Application rule for the occurrence expression

straint

straint

<span id="page-173-0"></span>**A.7.3 Deleted Constraints in R4.2.1**

**R4.2.2**

**R4.3.0**

**Number Heading**

174 of 219

No constraints were deleted in this release.

<span id="page-173-2"></span>**A.8.1 Changed Constraints in R4.2.2**

<span id="page-173-3"></span>**A.8.2 Added Constraints in R4.2.2**

No constraints were added in this release.

<span id="page-173-4"></span>**A.8.3 Deleted Constraints in R4.2.2**

No constraints were deleted in this release.

<span id="page-173-6"></span>**A.9.1 Changed Constraints in R4.3.0**

No constraints were changed in this release.

[cutableEntityRefGroup](#page-126-2)

<span id="page-174-0"></span>**A.9.2 Added Constraints in R4.3.0**

<span id="page-174-1"></span>**A.9.3 Deleted Constraints in R4.3.0**

No constraints were deleted in this release.

<span id="page-174-3"></span>**A.10.1 Changed Constraints in R4.3.1**

<span id="page-174-4"></span>**A.10.2 Added Constraints in R4.3.1**

No constraints were added in this release.

<span id="page-174-5"></span>**A.10.3 Deleted Constraints in R4.3.1**

**Number Heading**

175 of 219

No constraints were deleted in this release.

<span id="page-174-6"></span>**A.11 Added Specification Items in R4.0.3**

[\[TPS\\_TIMEX\\_00001\]](#page-48-2) Purpose of [TimingDescriptionEvent](#page-48-0) [\[TPS\\_TIMEX\\_00002\]](#page-84-1) Purpose of [TimingDescriptionEventChain](#page-85-0)

[\[TPS\\_TIMEX\\_00005\]](#page-113-0) [AgeConstraint](#page-114-0) to specify age constraints

model

entities

No constraints were changed in this release.

**Number Heading**

**R4.3.1**

The constraints listed in the table below were added in this release.

[\[constr\\_4551\]](#page-74-0) Use only Numericals in [TDEventOccurrenceExpression](#page-77-0)

[\[constr\\_4552\]](#page-81-3) Restricted usage of [AutosarVariableInstance](#page-78-1) for Content Filter

**Table A.8: Added Constraints in R4.3.0**

<span id="page-174-2"></span>**A.10 Constraint History of this Document related to AUTOSAR**

[\[TPS\\_TIMEX\\_00003\]](#page-93-1) [EventTriggeringConstraint](#page-94-3) specifies occurrence behavior respectively

[\[TPS\\_TIMEX\\_00006\]](#page-114-2) [SynchronizationTimingConstraint](#page-115-0) specifies synchronicity constraints [\[TPS\\_TIMEX\\_00007\]](#page-122-2) [ExecutionOrderConstraint](#page-125-0) specifies sequence of executing executable

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

[\[TPS\\_TIMEX\\_00008\]](#page-136-1) [ExecutionTimeConstraint](#page-137-0) to specify execution time constraints

[\[TPS\\_TIMEX\\_00004\]](#page-109-1) [LatencyTimingConstraint](#page-111-0) specifies latency constraints

[\[TPS\\_TIMEX\\_00009\]](#page-30-2) Optional use of timing extensions

[\[TPS\\_TIMEX\\_00016\]](#page-49-1) Purpose of [TDEventVfb](#page-49-3)

tities [\[TPS\\_TIMEX\\_00021\]](#page-59-1) Purpose of [TDEventCom](#page-60-1)

[\[TPS\\_TIMEX\\_00027\]](#page-71-1) Purpose of [TDEventComplex](#page-72-1)

[\[TPS\\_TIMEX\\_00029\]](#page-68-0) Purpose of [TDEventBsw](#page-216-2)

[\[TPS\\_TIMEX\\_00032\]](#page-23-0) Purpose of [VfbTiming](#page-24-0) [\[TPS\\_TIMEX\\_00033\]](#page-24-2) Purpose of [SwcTiming](#page-25-0) [\[TPS\\_TIMEX\\_00034\]](#page-26-0) Purpose of [SystemTiming](#page-26-1) [\[TPS\\_TIMEX\\_00035\]](#page-27-1) Purpose of [BswModuleTiming](#page-28-1)

[\[TPS\\_TIMEX\\_00036\]](#page-29-0) Purpose of [EcuTiming](#page-29-1)

[\[TPS\\_TIMEX\\_00040\]](#page-31-1) Blueprinting [VfbTiming](#page-24-0)

[\[TPS\\_TIMEX\\_00044\]](#page-56-2) Purpose of [TDEventSwc](#page-56-4)

[\[TPS\\_TIMEX\\_00042\]](#page-49-2) Purpose of [TDEventVfbPort](#page-50-1) [\[TPS\\_TIMEX\\_00043\]](#page-50-0) Purpose of [TDEventVfbReference](#page-50-3)

**Number Heading**

176 of 219

ule entities

are called

mode communication

[\[TPS\\_TIMEX\\_00037\]](#page-32-1) [TimingConstraint](#page-20-2) is a [Traceable](#page-216-0)

<span id="page-175-0"></span>**A.12 Added Specification Items in R4.1.1**

[\[TPS\\_TIMEX\\_00038\]](#page-128-0) Purpose of [EOCExecutableEntityRefAbstract](#page-126-1)

[\[TPS\\_TIMEX\\_00041\]](#page-128-1) Purpose of [EOCExecutableEntityRefGroup](#page-126-2)

[\[TPS\\_TIMEX\\_00046\]](#page-128-2) Purpose of [EOCExecutableEntityRef](#page-127-0)

[\[TPS\\_TIMEX\\_00039\]](#page-55-0) [TDEventTrigger](#page-56-0) specifies events observable at trigger ports

[\[TPS\\_TIMEX\\_00045\]](#page-59-2) Purpose of [TDEventSwcInternalBehaviorReference](#page-59-3)

rences of events

sender/receiver ports

FlexRay communication cycle

TTCAN communication cycle

[\[TPS\\_TIMEX\\_00010\]](#page-94-1) [PeriodicEventTriggering](#page-94-2) specifies periodic occurrences of events [\[TPS\\_TIMEX\\_00011\]](#page-99-1) [SporadicEventTriggering](#page-99-2) specifies sporadic occurrences of events [\[TPS\\_TIMEX\\_00012\]](#page-100-1) [ConcretePatternEventTriggering](#page-101-0) specifies concrete pattern of occur-

[\[TPS\\_TIMEX\\_00013\]](#page-104-2) [BurstPatternEventTriggering](#page-104-0) specifies burst of occurrences of events [\[TPS\\_TIMEX\\_00014\]](#page-107-1) [ArbitraryEventTriggering](#page-108-0) specifies arbitrary occurrences of an event [\[TPS\\_TIMEX\\_00015\]](#page-121-1) [OffsetTimingConstraint](#page-122-0) specifies offset between occurrences of events

[\[TPS\\_TIMEX\\_00017\]](#page-51-0) [TDEventVariableDataPrototype](#page-51-1) specifies events observable at

[\[TPS\\_TIMEX\\_00018\]](#page-52-0) [TDEventOperation](#page-53-1) specifies events obeservable at client/server ports. [\[TPS\\_TIMEX\\_00019\]](#page-53-0) [TDEventModeDeclaration](#page-54-0) specifies events obeservable at mode ports. [\[TPS\\_TIMEX\\_00020\]](#page-57-0) [TDEventSwcInternalBehavior](#page-58-1) specifies observable events of runnable en-

[\[TPS\\_TIMEX\\_00022\]](#page-60-0) [TDEventISignal](#page-61-1) specifies events related to the exchange of I-Signals [\[TPS\\_TIMEX\\_00023\]](#page-61-0) [TDEventIPdu](#page-62-1) specifies events related to the exchange of I-PDUs

[\[TPS\\_TIMEX\\_00024\]](#page-62-0) [TDEventFrame](#page-62-3) specifies events related to the exchange of network frames [\[TPS\\_TIMEX\\_00025\]](#page-66-0) [TDEventFrClusterCycleStart](#page-66-2) specifies the event related to the start of a

[\[TPS\\_TIMEX\\_00026\]](#page-66-1) [TDEventTTCanCycleStart](#page-67-2) specifies the event related to the start of a

[\[TPS\\_TIMEX\\_00028\]](#page-67-1) [TDEventBswInternalBehavior](#page-68-1) specifies observable events of BSW mod-

[\[TPS\\_TIMEX\\_00030\]](#page-69-0) [TDEventBswModule](#page-69-1) specifies observable events when basic software entries

[\[TPS\\_TIMEX\\_00031\]](#page-70-0) [TDEventBswModeDeclaration](#page-70-1) specifies observable events in case of BSW

**Table A.9: Added Specification Items in 4.0.3**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Table A.10: Added Specification Items in 4.1.1**

**Table A.11: Added Specification Items in 4.2.1**

[\[TPS\\_TIMEX\\_00007\]](#page-122-2) Added the possibility to reference [RTEEvent](#page-201-0)s and [BswEvent](#page-179-2)s in addi-

**Table A.12: Changed Specification Items in 4.2.1**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

tion to [ExecutableEntity](#page-194-1)s. The optional attributes [executionOrder-](#page-125-4)[ConstraintType](#page-125-4), [isEvent](#page-125-1) and [permitMultipleReferencesToEE](#page-125-2) have been specified to support consistency checking of an execution order con-

<span id="page-176-0"></span>**A.13 Added Specification Items in R4.1.2**

<span id="page-176-1"></span>**A.14 Added Specification Items in R4.1.3**

<span id="page-176-2"></span>**A.15 Added Specification Items in R4.2.1**

<span id="page-176-3"></span>**A.16 Changed Specification Items in R4.2.1**

[\[TPS\\_TIMEX\\_00047\]](#page-128-3) Purpose of [ExecutionOrderConstraintTypeEnum](#page-126-0)

No specification items were added in this release.

No specification items were added in this release.

[\[TPS\\_TIMEX\\_00048\]](#page-128-4) Purpose of [EOCEventRef](#page-128-5)

straint.

<span id="page-176-4"></span>**A.17 Added Specification Items in R4.2.2**

<span id="page-176-5"></span>**A.18 Changed Specification Items in R4.2.2**

No specification items were changed in this release.

<span id="page-176-6"></span>**A.19 Added Specification Items in R4.3.0**

No specification items were added in this release.

**Number Heading**

**Number Heading**

177 of 219

**Number Heading**

[\[TPS\\_TIMEX\\_00049\]](#page-42-0) Purpose of [TimingCondition](#page-43-0)

[\[TPS\\_TIMEX\\_00050\]](#page-42-1) Purpose of [TimingConditionFormula](#page-44-1) [\[TPS\\_TIMEX\\_00051\]](#page-42-2) Purpose of [TimingExtensionResource](#page-44-0) [\[TPS\\_TIMEX\\_00052\]](#page-64-0) Purpose of [TDEventFrameEthernet](#page-64-1)

<span id="page-177-0"></span>**A.20 Changed Specification Items in R4.3.0**

No specification items were changed in this release.

<span id="page-177-1"></span>**A.21 Added Specification Items in R4.3.1**

<span id="page-177-2"></span>**A.22 Changed Specification Items in R4.3.1**

directly in the scope of describing specific meta-model semantics.

<span id="page-177-4"></span>element (except for packages of course).

No specification items were changed in this release.

<span id="page-177-3"></span>**B Mentioned Class Tables**

Element, Referrable *Attribute Type Mul. Kind Note* – – – – –

*Class* **ARElement (abstract)**

178 of 219

No specification items were added in this release.

**Table A.13: Added Specification Items in 4.3.0**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* An element that can be defined stand-alone, i.e. without being part of another

*Base* ARObject, CollectableElement, Identifiable, MultilanguageReferrable, Packageable

**Table B.1: ARElement**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **AbstractEvent (abstract)**

ExecutableEntit yActivationReas

*Class* **ApplicationSwComponentType**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **AtomicSwComponentType (abstract)**

Referrable, [SwComponentType](#page-209-0) *Attribute Type Mul. Kind Note*

[SwcInternalBeh](#page-210-0)

[avior](#page-210-0)

on

activationR easonRepr esentation

internalBe havior

symbolPro

179 of 219

ps

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, Referrable, [SwComponentType](#page-209-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

decomposed and distributed across multiple ECUs.

*Note* An atomic software component is atomic in the sense that it cannot be further

*Base* [ARElement,](#page-177-4) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

*Note* This meta-class represents the abstract ability to model an event that can be taken to

**Table B.2: AbstractEvent**

*Note* The ApplicationSwComponentType is used to represent the application software.

*Base* [ARElement,](#page-177-4) ARObject, [AtomicSwComponentType,](#page-178-0) AtpBlueprint, AtpBlueprintable,

<span id="page-178-0"></span>**Table B.3: ApplicationSwComponentType**

AtpClassifier, AtpType, CollectableElement, Identifiable, MultilanguageReferrable,

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement,

«atpSplitable».

Point.shortLabel

SymbolProps 0..1 aggr This represents the SymbolProps for the

— AUTOSAR CONFIDENTIAL —

0..1 aggr The SwcInternalBehaviors owned by an

AtomicSwComponentType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

AtomicSwComponentType can be located in a different physical file. Therefore the aggregation is

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=internalBehavior, variation

vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

0..1 ref If the activationReasonRepresentation is

<span id="page-178-2"></span>ExecutableEntityActivationReason.

referenced from the enclosing AbstractEvent this shall be taken as an indication that the latter contributes to the activating vector of this ExecutableEntity that owns the referenced

<span id="page-178-1"></span>implement application software or basic software in AUTOSAR.

*Attribute Type Mul. Kind Note*

features under that node.

*Attribute Type Mul. Kind Note*

*Class* **AtpInstanceRef (abstract)**

*Base* ARObject

*Primitive* **Boolean**

<span id="page-179-1"></span>Types

*Class* **BswEvent (abstract)**

contextLim itation

180 of 219

of "0", "1", "true", "false"

xml.xsd.type=string

atpConte xtElement (ordered)

<span id="page-179-0"></span>**Table B.4: AtomicSwComponentType**

*Note* An M0 instance of a classifier may be represented as a tree rooted at that instance,

(which is a classifier) to a leaf (which is an instance of the target).

atpBase AtpClassifier 1 ref This is the base from which the navigaion path

atpTarget AtpFeature 1 ref This is the target of the instance ref. In other

**Table B.5: AtpInstanceRef**

*Note* A Boolean value denotes a logical condition that is either 'true' or 'false'. It can be one

**Tags:** xml.xsd.customType=BOOLEAN; xml.xsd.pattern=0|1|true|false;

**Table B.6: Boolean**

*Note* Base class of various kinds of events which are used to trigger a BswModuleEntity of

— AUTOSAR CONFIDENTIAL —

*Base* ARObject, [AbstractEvent,](#page-178-1) Identifiable, MultilanguageReferrable, Referrable

<span id="page-179-2"></span>this BSW module or cluster. The event is local to the BSW module or cluster. The short name of the meta-class instance is intended as an input to configure the

\* ref The existence of this reference indicates that the

referred BswDistinguishedPartitions.

usage of the event is limited to the context of the

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

required API of the BSW Scheduler.

*Attribute Type Mul. Kind Note*

BswDistinguish edPartition

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

starts.

AtpPrototype \* ref This is one particular step in the navigation path.

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract; atpDerived

words it is the terminal of the navigation path.

where under each node come the sub-trees representing the instances which act as

An instance ref specifies a navigation path from any M0 tree-instance of the base

*Package* M2::AUTOSARTemplates::GenericStructure::AbstractStructure

\* iref The modes, in which this event is disabled.

**Tags:** atp.Splitkey=disabledInMode

\* aggr Defines an AUTOSAR typed memory-block that

needs to be available for each instance of the Basic Software Module. The aggregation of arTypedPerInstanceMemory is subject to

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

policy selects the options of the Schedule

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=clientPolicy, variation

vh.latestBindingTime=preCompileTime

selects the options of the Schedule Manager API

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* aggr Policy for a arTypedPerInstanceMemory The

Manager API generation.

Point.shortLabel

Point.shortLabel

Point.shortLabel

generation.

clientPolicy BswClientPolicy \* aggr Policy for a requiredClientServerEntry. The policy

— AUTOSAR CONFIDENTIAL —

variability with the purpose to support variability in the Basic Software Module's implementations. Typically different algorithms in the implementation are requiring different number of memory objects.

**Stereotypes:** atpSplitable

1 ref The entity which is started by the event.

<span id="page-180-0"></span>**Table B.7: BswEvent**

*Note* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the code entities visible by the BSW Scheduler. It is possible to have several different BswInternalBehaviors referring to the same BswModuleDescription. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Identifiable, [Internal](#page-197-0)

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

[Behavior,](#page-197-0) MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-217-1)

BswPerInstance MemoryPolicy

[ototype](#page-217-1)

ModeDeclaratio

[BswModuleEntit](#page-187-0)

n

[y](#page-187-0)

*Class* **BswInternalBehavior**

disabledIn Mode

startsOnEv

arTypedPe rInstanceM emory

bswPerInst anceMemo ryPolicy

181 of 219

ent

\* aggr Indicates an abstract partition context in which the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variationPoint.

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

software module for its implementation.

**Tags:** atp.Splitkey=includedDataTypeSet

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

BswInternalBehavior.. The policy selects the options of the Schedule Manager API generation.

**Tags:** atp.Splitkey=internalTriggeringPointPolicy,

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* aggr The includedDataTypeSet is used by a basic

**Stereotypes:** atpSplitable

BswInternalBehavior. The policy selects the options of the Schedule Manager API generation.

**Tags:** atp.Splitkey=exclusiveAreaPolicy, variation

\* aggr A code entity for which the behavior is described

ShortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

\* aggr An internal triggering point.

Point.shortLabel

xml.sequenceOffset=2

variationPoint.shortPoint

— AUTOSAR CONFIDENTIAL —

\* aggr Policy for an internalTriggeringPoint in this

event [BswEvent](#page-179-2) \* aggr An event required by this module behavior.

xml.sequenceOffset=5

xml.sequenceOffset=10

\* aggr Policy for an ExclusiveArea in this

xml.sequenceOffset=60

enclosing BswModuleEntity can be executed.

*Attribute Type Mul. Kind Note*

BswDistinguish edPartition

BswExclusiveAr

IncludedDataTy

BswInternalTrig geringPoint

BswInternalTrig geringPointPolic

y

peSet

eaPolicy

entity [BswModuleEntit](#page-187-0) [y](#page-187-0)

distinguish edPartition

exclusiveA reaPolicy

includedDa taTypeSet

internalTrig geringPoin

internalTrig geringPoin tPolicy

182 of 219

t

\* aggr Implementation policy for the reception of mode

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=parameterPolicy, variatio

vh.latestBindingTime=preCompileTime

perInstanceParameter is chosen in analogy to the similar role in the context of SwcInternalBehavior.

In contrast to constantMemory, this object is not allocated locally by the module's code, but by the BSW Scheduler and it is accessed from the BSW module via the BSW Scheduler API. The main use case is the support of software emulation of

The aggregation is subject to variability with the purpose to support implementation variants.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=atp.Splitkey shortName,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=receptionPolicy, variation

vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* aggr Describes a read only memory object containing characteristic value(s) needed by this BswInternalBehavior. The role name

BswInternalBehavior. The policy selects the options of the Schedule Manager API generation.

\* aggr Implementation policy for providing a mode group.

**Tags:** atp.Splitkey=modeReceiverPolicy, variation

**Tags:** atp.Splitkey=modeSenderPolicy, variation

switches.

Point.shortLabel

Point.shortLabel

Point.shortLabel

calibration data.

variationPoint.shortLabel

xml.sequenceOffset=45

xml.sequenceOffset=55

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

\* aggr Data reception policy for inter-partition and/or inter-core communication.

xml.sequenceOffset=25

xml.sequenceOffset=20

\* aggr Policy for a perInstanceParameter in this

*Attribute Type Mul. Kind Note*

BswModeRecei verPolicy

BswModeSende

BswParameterP

ParameterData Prototype

BswDataRecept ionPolicy

rPolicy

olicy

modeRece iverPolicy

modeSend erPolicy

parameter Policy

perInstanc eParamete

receptionP olicy

183 of 219

r

\* aggr Policy for a releasedTrigger. The policy selects the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=releasedTriggerPolicy,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=schedulerNamePrefix,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=sendPolicy, variation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services

options of the Schedule Manager API generation.

The aggregation is subject to variability with the purpose to support the conditional existence of

The aggregation is splitable in order to support that ServiceNeeds might be provided in later

**Tags:** atp.Splitkey=serviceDependency, variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=triggerDirectImplementation,

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* aggr Specifies a trigger to be directly implemented via

\* aggr Policy for a providedData. The policy selects the

\* aggr Optional definition of one or more prefixes to be used for the BswScheduler.

variationPoint.shortLabel

variationPoint.ShortLabel

xml.sequenceOffset=50

Point.shortLabel

ServiceNeeds.

development steps.

Point.shortLabel

OS calls.

xml.sequenceOffset=40

variationPoint.shortLabel

xml.sequenceOffset=15

implementation.

**Table B.8: BswInternalBehavior**

— AUTOSAR CONFIDENTIAL —

\* aggr Proxy of a variation points in the C/C++

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

for a particular item.

options of the Schedule Manager API generation.

*Attribute Type Mul. Kind Note*

BswReleasedTri ggerPolicy

BswSchedulerN amePrefix

BswServiceDep

BswTriggerDire ctImplementatio

VariationPointPr

n

oxy

endency

sendPolicy BswDataSendP olicy

releasedTri ggerPolicy

scheduler NamePrefi

serviceDep endency

triggerDire ctImpleme ntation

variationPo intProxy

184 of 219

x

*Class* **BswInterruptEntity**

Referrable

*Class* **BswModuleDescription**

BSW module.

BswModuleDep

SwComponentD ocumentation

BswModuleEntr

y

endency

egory

BswInterruptCat

interruptCa tegory

interruptSo urce

bswModul eDepende ncy

bswModul eDocumen tation

expectedE ntry

185 of 219

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

*Note* BSW module entity, which is designed to be triggered by an interrupt.

*Base* ARObject, [BswModuleEntity,](#page-187-0) [ExecutableEntity,](#page-194-1) Identifiable, MultilanguageReferrable,

<span id="page-184-0"></span>**Table B.9: BswInterruptEntity**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it

*Base* [ARElement,](#page-177-4) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpFeature, Atp StructureElement, CollectableElement, Identifiable, MultilanguageReferrable,

**Tags:** atp.recommendedPackage=BswModuleDescriptions

<span id="page-184-1"></span>1 attr Category of the interrupt

String 1 attr Allows a textual documentation of the intended interrupt source.

describes a BSW module, the short name of this element equals the name of the

module.

Point.shortLabel

xml.sequenceOffset=20

variationPoint.shortLabel

\* ref Indicates an entry which is required by this

xml.sequenceOffset=6

requiredEntry.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

\* aggr Describes the dependency to another BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=bswModuleDocumentation,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=expectedEntry, variation

vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

module. Replacement of outgoingCallback /

0..1 aggr This adds a documentation to the BSW module.

\* ref Specifies an entry provided by this module which

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr The various BswInternalBehaviors associated with

Replacement of providedEntry /

expectedCallback.

Point.shortLabel

«atpSplitable».

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by

chosen.

Scheduler.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=55

xml.sequenceOffset=45

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=65

**Tags:** xml.sequenceOffset=5

and will be connected to the

\* aggr Specifies that this module provides a client server

module via the configuration of the BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

\* aggr Specifies a data prototype provided by this module in order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData

> of another or the same module via the configuration of the BSW Scheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

can be called by other modules. This includes "main" functions, interrupt routines, and callbacks.

**Tags:** atp.Splitkey=implementedEntry, variation

a BswModuleDescription can be distributed over several physical files. Therefore the aggregation is

the AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally

entry which can be called from another parition or core.This entry is declared locally to this context

requiredClientServerEntry of another or the same

*Attribute Type Mul. Kind Note*

BswModuleEntr

[BswInternalBeh](#page-180-0)

BswModuleClie ntServerEntry

[VariableDataPr](#page-217-1)

[ototype](#page-217-1)

[avior](#page-180-0)

y

implement edEntry

internalBe havior

providedCli entServerE

providedD ata

186 of 219

ntry

\* aggr A set of modes which is owned and provided by

EcuAbstractionSwComponentType or ComplexDeviceDriverSwComponentType.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

EcuAbstractionSwComponentType or ComplexDeviceDriverSwComponentType.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

entry which can be implemented on another parition or core.This entry is declared locally to this context and will be connected to the

module via the configuration of the BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

in oder to be provided from another partition or core.The requiredData is declared locally to this context and will be connected to the providedData

\* aggr Specifies a data prototype required by this module

of another or the same module via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

providedClientServerEntry of another or the same

\* aggr Specifies that this module requires a client server

be connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated

ports by an associated ServiceSwComponentType,

Point.shortLabel

Trigger \* aggr A Trigger released by this module or cluster. It can

Point.shortLabel

Scheduler.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=60

xml.sequenceOffset=50

xml.sequenceOffset=35

xml.sequenceOffset=25

ServiceSwComponentType,

this module or cluster. It can be connected to the requiredModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via

*Attribute Type Mul. Kind Note*

ModeDeclaratio nGroupPrototyp

BswModuleClie ntServerEntry

[VariableDataPr](#page-217-1)

[ototype](#page-217-1)

e

providedM odeGroup

releasedTri gger

requiredCli entServerE

requiredDa

187 of 219

ta

ntry

\* aggr Specifies that this module or cluster depends on a

certain mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster

an external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via

via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

\* ref A mode group which is accessed via API call by

ModeDeclarationGroupPrototype required by this

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

The variablity of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which doesn't.

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

this entity. It must be a

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

\* aggr A call point used in the code of this entitiy.

**Stereotypes:** atpVariation

— AUTOSAR CONFIDENTIAL —

\* ref Activation point used by the module entity to activate one or more internal triggers.

module or cluster.

Point.shortLabel

Trigger \* aggr Specifies that this module or cluster reacts upon

Point.shortLabel

<span id="page-187-0"></span>**Table B.10: BswModuleDescription**

*Note* Specifies the smallest code fragment which can be described for a BSW module or

*Base* ARObject, [ExecutableEntity,](#page-194-1) Identifiable, MultilanguageReferrable, Referrable

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

xml.sequenceOffset=40

xml.sequenceOffset=30

*Attribute Type Mul. Kind Note*

ModeDeclaratio nGroupPrototyp

*Class* **BswModuleEntity (abstract)**

ModeDeclaratio nGroupPrototyp

BswInternalTrig geringPoint

e

callPoint BswModuleCall Point

cluster within AUTOSAR.

*Attribute Type Mul. Kind Note*

e

requiredM odeGroup

requiredTri gger

accessed ModeGrou

activationP

oint

188 of 219

p

\* ref The entry of another (or the same) BSW module

call chains.

which is called by this entry (usually via C function call). This information allows to set up a model of

The variablity of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which doesn't.

Note that this relation has been merked as obsolete, since the more powerful definition of a

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

API call. It must be a BswTrigger released (i.e.

**Tags:** vh.latestBindingTime=preCompileTime

must be a ModeDeclarationGroupPrototype

**Tags:** vh.latestBindingTime=preCompileTime

The prefix supersedes default rules for the prefix

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

BswModuleScheduler in the context of this BswModuleEntity, for example entry point prototypes, macros for dealing with exclusive

Details are defined in the SWS RTE.

callPoint should be used.

**Stereotypes:** atpVariation **Tags:** atp.Status=removed

**Stereotypes:** atpVariation

\* aggr The data is sent via the BSW Scheduler.

**Stereotypes:** atpVariation

entity.

Trigger \* ref A trigger issued by this entity via BSW Scheduler

1 ref The entry which is implemented by this module

owned) by this module or cluster.

\* ref A mode group which is managed by this entity. It

provided by this module or cluster.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

areas, header file names.

of those names.

**Table B.11: BswModuleEntity**

— AUTOSAR CONFIDENTIAL —

0..1 ref A prefix to be used in generated names for the

\* aggr The data is received via the BSW Scheduler.

*Attribute Type Mul. Kind Note*

BswVariableAcc

BswVariableAcc

BswModuleEntr

ModeDeclaratio nGroupPrototyp

BswSchedulerN amePrefix

ess

ess

y

e

calledEntry BswModuleEntr y

dataReceiv ePoint

dataSendP

implement edEntry

issuedTrig ger

managedM odeGroup

scheduler NamePrefi

189 of 219

x

oint

<span id="page-189-1"></span>\* aggr An argument of this ClientServerOperation

**Tags:** vh.latestBindingTime=blueprintDerivation

ComplexDeviceDriverSwComponentType to the

<span id="page-189-0"></span>description of the used HwElements.

**Stereotypes:** atpVariation

<span id="page-189-2"></span>Time

**Table B.12: ClientServerOperation**

*Note* The ComplexDeviceDriverSwComponentType is a special AtomicSwComponentType

*Base* [ARElement,](#page-177-4) ARObject, [AtomicSwComponentType,](#page-178-0) AtpBlueprint, AtpBlueprintable,

that has direct access to hardware on an ECU and which is therefore linked to a specific ECU or specific hardware. The ComplexDeviceDriverSwComponentType introduces the possibility to link from the software representation to its hardware

AtpClassifier, AtpType, CollectableElement, Identifiable, MultilanguageReferrable,

\* ref Reference from the

**Table B.13: ComplexDeviceDriverSwComponentType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition::InstanceRefs

SwComponentPrototype within a CompositionSwComponentType.

1 ref **Stereotypes:** atpDerived

1 ref **Tags:** xml.sequenceOffset=30

**Table B.14: ComponentInCompositionInstanceRef**

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.sequenceOffset=10

\* ref The context for the scope of this timing event.

**Tags:** xml.sequenceOffset=20

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Note* The ComponentInCompositionInstanceRef points to a concrete

ApplicationError \* ref Possible errors that may by raised by the referring operation.

*Class* **ClientServerOperation**

argument (ordered)

possibleErr

hardwareE lement

contextC omponent (ordered)

targetCom ponent

190 of 219

or

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Identifiable,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

description provided by the ECU Resource Template.

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, Referrable, [SwComponentType](#page-209-0)

MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

*Class* **ComplexDeviceDriverSwComponentType**

*Attribute Type Mul. Kind Note*

*Class* **ComponentInCompositionInstanceRef**

*Attribute Type Mul. Kind Note*

HwDescriptionE

*Base* ARObject[,AtpInstanceRef](#page-179-0)

[ComponentTyp](#page-190-0)

[SwComponentP](#page-208-0)

[SwComponentP](#page-208-0)

[rototype](#page-208-0)

[rototype](#page-208-0)

base [CompositionSw](#page-190-0)

[e](#page-190-0)

ntity

ArgumentDataP

rototype

*Class* **CompositionSwComponentType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

**Tags:** atp.recommendedPackage=SwComponentTypes

*Base* [ARElement,](#page-177-4) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

software-components can be created.

Referrable, [SwComponentType](#page-209-0) *Attribute Type Mul. Kind Note*

component [SwComponentP](#page-208-0) [rototype](#page-208-0)

191 of 219

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn

SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means hierarchical structures of

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement,

RTE.

\* aggr The instantiated components that are part of this composition. The aggregation of

aware: if the conditional existence of

SwComponentPrototype is subject to variability with the purpose to support the conditional

SwComponentPrototypes is resolved post-build the deselected SwComponentPrototypes are still contained in the ECUs build but the instances are inactive in in that they are not scheduled by the

existence of a SwComponentPrototype. Please be

The aggregation is marked as atpSplitable in order to allow the addition of service components to the

The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an empty CompositionSwComponentType to e.g. a supplier for filling the internal structure.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

ECU extract during the ECU integration.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=postBuild

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

<span id="page-190-0"></span>are typed by SwComponentTypes) as well as SwConnectors for primarily connecting

establish a connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType. Details are

The aggregation of SwConnectors is subject to variability with the purpose to support variant data

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with

ServiceSwComponentTypes during the ECU

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

AssemblySwConnectors between ApplicationSwComponentTypes and

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

not impacting compatibility.

**Stereotypes:** atpSplitable

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Splitkey=dataTypeMapping

\* ref Reference to the ConstantSpecificationMapping to

\* ref Reference to the DataTypeMapping to be applied for the used ApplicationDataTypes in

be applied for initValues of PPortComSpecs and

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of CompositionSwComponentTypes. In this case it would be reasonable to be able to also provide the intended mapping to the

ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementers mainly because the RTE generator is not concerned about the CompositionSwComponentTypes.

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner PortPrototype matches then the mapping to ImplementationDataTypes is

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:** atp.Splitkey=constantValueMapping

refined by subclasses.

*Attribute Type Mul. Kind Note*

constantVa lueMappin

dataTypeM apping

192 of 219

ConstantSpecifi cationMappingS

DataTypeMappi

et

ngSet

g

connector SwConnector \* aggr SwConnectors have the principal ability to

flow.

integration.

Point.shortLabel

RPortComSpec.

PortInterfaces.

\* aggr This allows to define instantiation specific

instance specific scheduling.

Point.shortLabel

**Table B.15: CompositionSwComponentType**

*Note* The ECUAbstraction is a special AtomicSwComponentType that resides between a

*Base* [ARElement,](#page-177-4) ARObject, [AtomicSwComponentType,](#page-178-0) AtpBlueprint, AtpBlueprintable,

software-component that wants to access ECU periphery and the Microcontroller Abstraction. The EcuAbstractionSwComponentType introduces the possibility to link from the software representation to its hardware description provided by the ECU

AtpClassifier, AtpType, CollectableElement, Identifiable, MultilanguageReferrable,

of the used HwElements.

\* ref Reference from the

**Table B.16: EcuAbstractionSwComponentType**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, Referrable, [SwComponentType](#page-209-0)

properties for RTE Events, in particular for

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortLabel, variation

<span id="page-192-0"></span>vh.latestBindingTime=codeGenerationTime

EcuAbstractionComponentType to the description

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Attribute Type Mul. Kind Note*

*Class* **EcuAbstractionSwComponentType**

Resource Template.

*Attribute Type Mul. Kind Note*

HwDescriptionE

ntity

InstantiationRT EEventProps

instantiatio nRTEEven tProps

hardwareE lement

193 of 219

*Class* **EcucModuleConfigurationValues**

has two different roles:

BSW module vendor.

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

by the implementation and cannot be changed.

definition EcucModuleDef 1 ref Reference to the definition of this

<span id="page-193-0"></span>the RTE and ECU Infrastructure.

fill parameters with initial values.

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

RevisionLabelSt

EcucConfigurati onVariantEnum

ring

container EcucContainerV alue

ecucDefEd ition

implement ationConfi gVariant

194 of 219

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as

These two EcucModuleConfigurationValues are used when the base

**Tags:** atp.recommendedPackage=EcucModuleConfigurationValuess *Base* [ARElement,](#page-177-4) ARObject, CollectableElement, Identifiable, MultilanguageReferrable,

As part of the BSW module description, the EcucModuleConfigurationValues element

The preconfiguredConfiguration contains values for those parameters which are fixed

EcucModuleConfigurationValues (as part of the base ECU configuration) is created to

1..\* aggr Aggregates all containers that belong to this

atpVariation: [RS\_ECUC\_00078]

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=definition, shortName,

EcucModuleConfigurationValues element. Typically, this is a vendor specific module

Parameter definition to which this values conform

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules

between the definition and value revision labels is

provides. If this element is not used in a particular

recommendedConfiguration) then the value must be one of VariantPreCompile, VariantLinkTime,

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

EcucModuleConfigurationValues element

role (e.g. preconfiguredConfiguration or

module configuration.

variationPoint.shortLabel vh.latestBindingTime=postBuild

xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=-10

up to the module's vendor.

1 attr Specifies the kind of deliverable this

VariantPostBuild.

— AUTOSAR CONFIDENTIAL —

1 attr This is the version info of the ModuleDef ECUC

configuration.

to / are based on.

The recommendedConfiguration contains parameter values recommended by the

0..1 ref Referencing the BSW module description, which

published information.

<span id="page-194-0"></span>**Table B.17: EcucModuleConfigurationValues**

this EcucModuleConfigurationValues element is configuring. This is optional because the

EcucModuleConfigurationValues element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common"

Configuration that is relevant for the ECU configured with that ECU Configuration

software modules that are present on this ECU.

**Tags:** vh.latestBindingTime=preCompileTime

activationReason element the RTE resp. BSW Scheduler shall provide means to read the activation vector of this executable entity

If no activationReason element is provided the feature of being able to determine the activating RTEEvent is disabled for this ExecutableEntity.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

1..\* ref References to the configuration of individual

atpVariation: [RS\_ECUC\_0079]

**Stereotypes:** atpVariation

\* aggr If the ExecutableEntity provides at least one

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

*Note* This represents the anchor point of the ECU configuration description.

**Tags:** atp.recommendedPackage=EcucValueCollections

ecuExtract [System](#page-214-0) 1 ref Represents the extract of the System

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

*Base* [ARElement,](#page-177-4) ARObject, CollectableElement, Identifiable, MultilanguageReferrable,

Description.

<span id="page-194-1"></span>**Table B.18: EcucValueCollection**

execution.

— AUTOSAR CONFIDENTIAL —

BswImplementa

tion

*Class* **EcucValueCollection**

ecucValue [EcucModuleCo](#page-193-0)

[s](#page-193-0)

activationR eason

195 of 219

[nfigurationValue](#page-193-0)

*Class* **ExecutableEntity (abstract)**

*Note* Abstraction of executable code.

ExecutableEntit yActivationReas

on

*Attribute Type Mul. Kind Note*

moduleDe scription

enter/leave the referenced exclusive area through

ExclusiveAreaNestingOrders recognized by this

consecutive starts of an ExecutableEntity are

the documentation of the enumeration type

Please note that nonReentrant interfaces can have also reentrant or multicoreReentrant implementations, and reentrant interfaces can also have multicoreReentrant implementations.

an association to the same SwAddrMethod, it can be specified that several code entities (even of different modules or components) shall be located in the same memory without already specifying

*Attribute Type Mul. Kind Note*

ExclusiveAreaN estingOrder

ReentrancyLeve

*Class* **ExecutionTime (abstract)**

[ExecutableEntit](#page-194-1)

HardwareConfig

DependencyOn

MemorySection Location

Time

[y](#page-194-1)

uration

Artifact

lEnum

ExclusiveArea \* ref This means that the executable entity can

explicit API calls.

ExecutableEntity.

guaranteed to be separated.

referenced exclusive area.

the memory section itself.

0..1 attr The reentrancy level of this ExecutableEntity. See

ReentrancyLevelEnum for details.

\* ref This represents the set of

ExclusiveArea \* ref The executable entity runs completely inside the

SwAddrMethod 0..1 ref Addressing method related to this code entity. Via

<span id="page-195-0"></span>**Table B.19: ExecutableEntity**

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::Execution

*Note* Base class for several means how to describe the ExecutionTime of software. The

hwElement HwElement 0..1 ref The hardware element (e.g. type of ECU) for

— AUTOSAR CONFIDENTIAL —

ExclusiveArea 0..1 ref Reference to the ExclusiveArea this execution

is described.

1 aggr Provides information on the

ExecutionTime.

\* aggr Provides information on the

data for the runnable.

ExecutionTime description.

time is provided for.

0..1 ref The executable entity for which this execution time

which the execution time is specified.

\* ref If this dependency is specified, the execution time

HardwareConfiguration used to specify this

of the library code is included in the execution time

MemorySectionLocation which is involved in the

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

required context information is provided through this class.

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

TimeValue 1 attr Specifies the time in seconds by which two

canEnterE xclusiveAr

exclusiveA reaNesting Order

minimumSt artInterval

reentrancy Level

runsInside ExclusiveA

swAddrMet

exclusiveA

executable Entity

hardwareC onfiguratio

includedLi brary

memorySe ctionLocati

on

196 of 219

rea

n

rea

hod

ea

1 aggr Provides information on the detailed

**Table B.20: ExecutionTime**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

*Note* An instance of Float is an element from the set of real numbers. The value must

<span id="page-196-1"></span>**Table B.21: Float**

*Note* This class represents the syntax of the formula language. The class is modeled as an

abstract class in order to be specialized into particular use cases. For each use case

**Stereotypes:** atpAbstract

**Stereotypes:** atpAbstract

Referrable \* ref The referable object shall yield a numerical / boolean value.

Referrable \* ref The referable object shall yield a string value.

<span id="page-196-0"></span>**Table B.22: FormulaExpression**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* The FrameTriggering describes the instance of a frame sent on a channel and defines

frame Frame 1 ref One frame can be triggered several times, e.g. on

— AUTOSAR CONFIDENTIAL —

cluster the fan-out/in is handled by the Bus interface.

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

the manner of triggering (timing information) and identification of a frame on the

For the same frame, if FrameTriggerings exist on more than one channel of the same

different channels. If a frame has no frame

triggering, it won't be sent at all. A frame triggering has assigned exactly one frame, which it triggers.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:** xml.xsd.customType=FLOAT; xml.xsd.type=double

the referable objects might be specified in the specialization.

*Class* **atpMixedString FormulaExpression (abstract)**

*Attribute Type Mul. Kind Note*

*Class* **FrameTriggering (abstract)**

channel, on which it is sent.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::FormulaLanguage

comply with IEEE 754 and is limited to what can be expressed by a 64 bit binary

ExecutionTime description.

SoftwareContext used to provide the

*Attribute Type Mul. Kind Note*

SoftwareContex

t

<span id="page-196-2"></span>Types

representation.

*Primitive* **Float**

*Base* ARObject

atpReferen

atpStringR eference

197 of 219

ce

softwareC ontext

system which sends and/or receives the frame.

References for both the sender and the receiver side shall be included when the system is

PduTriggerings that are implemented by the FrameTriggering. The reference is optional since no PduTriggering can be defined for NmPdus and

**Tags:** vh.latestBindingTime=postBuild

\* aggr Describes a read only memory object containing

InternalBehavior.

SwComponentType.

of memory objects.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

constant.

characteristic value(s) implemented by this

The characteristic value(s) might be shared between SwComponentPrototypes of the same

the software component or module

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=constantValueMapping

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* ref Reference to the ConstanSpecificationMapping to

**Stereotypes:** atpSplitable

The aggregation of constantMemory is subject to variability with the purpose to support variability in

implementations. Typically different algorithms in the implementation are requiring different number

The shortName of ParameterDataPrototype has to be equal to the "C' identifier of the described

*Attribute Type Mul. Kind Note*

*Class* **InternalBehavior (abstract)**

ParameterData Prototype

ConstantSpecifi cationMappingS

et

pduTrigger

constantM emory

constantVa lueMappin

198 of 219

g

ing

framePort FramePort \* ref References to the FramePort on every ECU of the

completely defined.

**Stereotypes:** atpVariation

PduTriggering \* ref This reference provides the relationship to the

XCP Pdus.

<span id="page-197-0"></span>**Table B.23: FrameTriggering**

*Note* Common base class (abstract) for the internal behavior of both software components

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Identifiable,

and basic software modules/clusters.

MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

\* ref Reference to the DataTypeMapping to be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=dataTypeMapping

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

ExclusiveAreaNestingOrder owned by the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

term "static" is used in the meaning of

object representing measurerment variables implemented by this software component. The

"non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if supportsMultipleInstantiation is

The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described

The aggregation of staticMemory is subject to variability with the purpose to support variability in the software component's implementations.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Typically different algorithms in the implementation are requiring different number of memory objects.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* aggr Describes a read and writeable static memory

InternalBehavior. The exclusiveArea is local to the component resp. module. The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or

**Stereotypes:** atpSplitable

BswModuleEntities.

Point.shortLabel

InternalBehavior.

Point.shortLabel

FALSE.

variable.

Point.shortLabel

<span id="page-198-0"></span>**Table B.24: InternalBehavior**

— AUTOSAR CONFIDENTIAL —

\* aggr This represents the set of

ExclusiveArea \* aggr This specifies an ExclusiveArea for this

*Attribute Type Mul. Kind Note*

DataTypeMappi

ExclusiveAreaN estingOrder

[VariableDataPr](#page-217-1)

[ototype](#page-217-1)

*Primitive* **Numerical**

199 of 219

ngSet

dataTypeM apping

exclusiveA

exclusiveA reaNesting Order

staticMem ory

rea

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

numbers can only be expressed in decimal or float notation.

E]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN; xml.xsd.type=string

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Base* ARObject, AbstractProvidedPortPrototype, AtpBlueprintable, AtpFeature, Atp

*Note* Component port providing a certain port interface.

the conditional existence of ports.

Referrable, Referrable *Attribute Type Mul. Kind Note*

ClientServerAnn

DelegatedPortA nnotation

IoHwAbstraction ServerAnnotatio

ModePortAnnot

NvDataPortAnn

otation

n

ation

otation

*Attribute Type Mul. Kind Note*

*Class* **PortPrototype (abstract)**

*Note* This primitive specifies a numerical value. It can be denoted in different formats such as Decimal, Octal, Hexadecimal, Float. See the xsd pattern for details.

<span id="page-199-1"></span>**Table B.25: Numerical**

Prototype, Identifiable, MultilanguageReferrable, [PortPrototype,](#page-199-0) Referrable

**Stereotypes:** isOfType

The aggregation of PortPrototypes is subject to variability with the purpose to support

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this mode port.

— AUTOSAR CONFIDENTIAL —

\* aggr Annotations on this non voilatile data port.

\* aggr Annotation of this PortPrototype with respect to client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

PortInterface 1 tref The interface that this port provides.

<span id="page-199-0"></span>**Table B.26: PPortPrototype**

*Base* ARObject, AtpBlueprintable, AtpFeature, AtpPrototype, Identifiable, Multilanguage

The value can be expressed in octal, hexadecimal, binary representation. Negative

**Tags:** xml.xsd.customType=NUMERICAL-VALUE; xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9][0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([e

Types

*Class* **PPortPrototype**

providedInt erface

clientServe rAnnotatio

delegated PortAnnota

ioHwAbstr actionServ erAnnotati

modePortA nnotation

nvDataPort Annotation

200 of 219

n

tion

on

\* aggr Annotations on this parameter port.

\* aggr Collection of annotations of this ports

\* aggr Annotations on this trigger port.

referring to a particular PortInterface. This blueprint can then be used as a guidance to create particular PortPrototypes which are defined according to this blueprint. By this it is possible to standardize application interfaces without the need to also standardize software-components with PortPrototypes typed by the standardized

<span id="page-200-1"></span>**Table B.27: PortPrototype**

*Package* M2::AUTOSARTemplates::StandardizationTemplate::BlueprintDedicated::Port

**Tags:** atp.recommendedPackage=PortPrototypeBlueprints

*Note* This meta-class represents the ability to express a blueprint of a PortPrototype by

*Base* [ARElement,](#page-177-4) ARObject, AtpBlueprint, AtpClassifier, AtpFeature, AtpStructureElement,

interface PortInterface 1 ref This is the interface for which the blueprint is

<span id="page-200-0"></span>**Table B.28: PortPrototypeBlueprint**

Prototype, Identifiable, MultilanguageReferrable, [PortPrototype,](#page-199-0) Referrable

— AUTOSAR CONFIDENTIAL —

PortInterface 1 tref The interface that this port requires, i.e. the port

**Stereotypes:** isOfType

interface.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base* ARObject, AbstractRequiredPortPrototype, AtpBlueprintable, AtpFeature, Atp

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement,

PPortComSpec \* aggr Provided communication attributes per interface

RPortComSpec \* aggr Required communication attributes, one for each interface element.

\* aggr This specifies the init values for the dataElements in the particular PortPrototypeBlueprint.

defined. It may be a blueprint itself or a

element (data element or operation).

depends on another port providing the specified

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

standardized PortInterface

sender/receiver communication.

*Attribute Type Mul. Kind Note*

ParameterPortA nnotation

SenderReceiver Annotation

TriggerPortAnn

otation

*Class* **PortPrototypeBlueprint**

ProtoypeBlueprint

PortInterfaces.

Referrable

ueprintInitValue

initValue PortPrototypeBl

*Class* **RPortPrototype**

providedC omSpec

requiredCo mSpec

requiredInt erface

201 of 219

*Attribute Type Mul. Kind Note*

parameter PortAnnota

senderRec eiverAnnot ation

triggerPort Annotation

tion

*Attribute Type Mul. Kind Note*

*Note* Abstract base class for all RTE-related events

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

AccessCountSe

t

ModeDeclaratio

*Class* **ResourceConsumption**

*Class* **RTEEvent (abstract)**

Events

n

disabledM ode

startOnEve

accessCou ntSet

executionT

heapUsag

202 of 219

e

ime

nt

<span id="page-201-0"></span>**Table B.29: RPortPrototype**

\* iref Reference to the Modes that disable the Event.

**Tags:** atp.Splitkey=contextPort, contextMode DeclarationGroupPrototype, targetMode

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

this implementation. The aggregation of executionTime is subject to variability with the purpose to support the conditional existence of

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Stereotypes:** atpSplitable

Declaration

[RunnableEntity](#page-203-0) 0..1 ref RunnableEntity starts when the corresponding RTEEvent occurs.

\* aggr Set of access count values

Point.shortLabel

runnable entities.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

HeapUsage \* aggr Collection of the heap memory allocated by this implementation.

[ExecutionTime](#page-195-0) \* aggr Collection of the execution time descriptions for

<span id="page-201-1"></span>**Table B.30: RTEEvent**

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption *Note* Description of consumed resources by one implementation of a software.

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTE

*Base* ARObject, [AbstractEvent,](#page-178-1) AtpClassifier, AtpFeature, AtpStructureElement,

Identifiable, MultilanguageReferrable, Referrable

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

runnable entity of this implementation. The aggregation of StackUsage is subject to variability with the purpose to support the conditional

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

<span id="page-202-0"></span>vh.latestBindingTime=preCompileTime

\* ref Used CalibrationParameterValueSet for instance

**Stereotypes:** atpSplitable

specific initialization of calibration parameters.

**Tags:** atp.Splitkey=calibrationParameterValueSet

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* aggr A prefix to be used for the memory section symbol

**Stereotypes:** atpVariation

existence of runnable entities.

*Attribute Type Mul. Kind Note*

SectionNamePr

*Class* **RootSwCompositionPrototype**

subsystems.

Referrable

CalibrationPara meterValueSet

calibration Parameter ValueSet

203 of 219

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate

efix

MemorySection \* aggr An abstract memory section required by this Implementation.

Point.shortLabel

in the code.

StackUsage \* aggr Collection of the stack memory usage for each

Point.shortLabel

**Table B.31: ResourceConsumption**

*Note* The RootSwCompositionPrototype represents the top-level-composition of software

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including PortPrototypes, PortInterfaces,

*Base* ARObject, AtpFeature, AtpPrototype, Identifiable, MultilanguageReferrable,

interconnected using SwConnectorPrototypes.

VariableDataPrototypes, SwcInternalBehavior etc.), and their ports are

— AUTOSAR CONFIDENTIAL —

components within a given System. According to the use case of the System, this may for example be the a more or less complete VFB description, the software of a System Extract or the software of a flat ECU Extract with only atomic SWCs.

Therefore the RootSwComposition will only occasionally contain all atomic software

components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level software composition will often contain empty compositions which represent

memorySe ction

sectionNa mePrefix

stackUsag

e

RootSwCompositionPrototype.

1 tref We assume that there is exactly one top-level

\* aggr This represents the formal definition of a an argument to a RunnableEntity.

The aggregation of

Point.shortLabel

[Boolean](#page-179-1) 1 attr If the value of this attribute is set to "true" the

— AUTOSAR CONFIDENTIAL —

\* aggr The server call result point admits a runnable to

fetch the result of an asynchronous server call.

AsynchronousServerCallResultPoint is subject to

PortPrototypes and the variant existence of server

variability with the purpose to support the conditional existence of client server

call result points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

enclosing RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponentType). This

implies that it is the responsibility of the

value of this attribute is set to "false".

implementation of the RunnableEntity to take care of this form of concurrency. Note that the default

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

composition that includes all Component

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=flatMap

instances of the system

**Stereotypes:** isOfType

<span id="page-203-0"></span>**Table B.32: RootSwCompositionPrototype**

RunnableEntities are for instance set up to respond to data reception or operation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior *Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponentType and are executed under control of the RTE.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [ExecutableEntity,](#page-194-1)

Identifiable, MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

[CompositionSw](#page-190-0) [ComponentTyp](#page-190-0)

invocation on a server.

*Attribute Type Mul. Kind Note*

RunnableEntity Argument

AsynchronousS erverCallResult

Point

[e](#page-190-0)

*Class* **RunnableEntity**

softwareC omposition

argument (ordered)

asynchron ousServer CallResult Point

canBeInvo kedConcur rently

204 of 219

flatMap FlatMap 0..1 ref The FlatMap used in the scope of this

dataElement of a sender-receiver PortPrototype or

The aggregation of dataReadAccess is subject to

dataElement of a sender-receiver PortPrototype or nv data of a nv data PortPrototype. The result is passed back to the application by means of an

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data

dataElement of a sender-receiver PortPrototype or

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointByValue is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant

variability with the purpose to support the conditional existence of sender receiver ports or the variant existence of dataReadAccess in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

argument in the function signature.

receive points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

nv data of a nv data PortPrototype.

existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

nv data of a nv data PortPrototype.

*Attribute Type Mul. Kind Note*

[VariableAccess](#page-217-2) \* aggr RunnableEntity has implicit read access to

implementation.

Point.shortLabel

Point.shortLabel

implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

[VariableAccess](#page-217-2) \* aggr RunnableEntity has explicit read access to

[VariableAccess](#page-217-2) \* aggr RunnableEntity has explicit read access to

dataReadA ccess

dataReceiv ePointByAr gument

dataReceiv ePointByV alue

205 of 219

dataElement of a sender-receiver PortPrototype or

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data

nv data of a nv data PortPrototype.

send points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

nv data of a nv data PortPrototype.

dataElement of a sender-receiver PortPrototype or

The aggregation of dataWriteAccess is subject to

variability with the purpose to support the conditional existence of sender receiver ports or the variant existence of dataWriteAccess in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=externalTriggeringPoint,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

subject to variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in

subject to variability with the purpose to support the variant existence of internal triggering points in

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* aggr The aggregation of ExternalTriggeringPoint is

*Attribute Type Mul. Kind Note*

[VariableAccess](#page-217-2) \* aggr RunnableEntity has explicit write access to

Point.shortLabel

implementation.

Point.shortLabel

the implementation.

the implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

variationPoint.shortLabel

\* aggr The aggregation of InternalTriggeringPoint is

[VariableAccess](#page-217-2) \* aggr RunnableEntity has implicit write access to

dataSendP

dataWriteA ccess

externalTri ggeringPoi

internalTrig geringPoin

206 of 219

ExternalTriggeri

InternalTriggerin

gPoint

ngPoint

nt

t

oint

\* aggr The runnable has a mode access point. The

implementation.

Point.shortLabel

implementation.

Point.shortLabel

implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

aggregation of ModeAccessPoint is subject to variability with the purpose to support the

existence of mode access points in the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

existence of mode switch points in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

RunnableEntity needs read only access to a ParameterDataPrototype which may either be

variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of ParameterAccess (points) in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The aggregation of ParameterAccess is subject to

\* aggr The presence of a ParameterAccess implies that a

local or within a PortPrototype.

\* aggr The runnable has a mode switch point. The

conditional existence of mode ports or the variant

**Tags:** atp.Splitkey=modeAccessPoint, variation

aggregation of ModeSwitchPoint is subject to variability with the purpose to support the

conditional existence of mode ports or the variant

*Attribute Type Mul. Kind Note*

ModeAccessPoi

ModeSwitchPoi

ParameterAcce

nt

nt

ss

modeAcce ssPoint

modeSwitc hPoint

parameter Access

207 of 219

[VariableAccess](#page-217-2) \* aggr The presence of a readLocalVariable implies that

conditional existence of

implementation.

Point.shortLabel

Point.shortLabel

contract phase.

[VariableAccess](#page-217-2) \* aggr The presence of a writtenLocalVariable implies

symbol CIdentifier 1 attr The symbol describing this RunnableEntity's entry

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

a RunnableEntity needs read access to a VariableDataPrototype in the role of implicitInterRunnableVariable or explicitInterRunnableVariable.

variability with the purpose to support the

explicitInterRunnableVariable or the variant existence of readLocalVariable (points) in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

call points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

point. This is considered the API of the

VariableDataPrototype in the role of implicitInterRunnableVariable or explicitInterRunnableVariable.

implicitInterRunnableVariable and

explicitInterRunnableVariable or the variant existence of writtenLocalVariable (points) in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

conditional existence of

implementation.

Point.shortLabel

**Table B.33: RunnableEntity**

— AUTOSAR CONFIDENTIAL —

RunnableEntity and is required during the RTE

that a RunnableEntity needs write access to a

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server

PortPrototypes or the variant existence of server

implicitInterRunnableVariable and

The aggregation of readLocalVariable is subject to

*Attribute Type Mul. Kind Note*

readLocal Variable

serverCall Point

writtenLoc alVariable

208 of 219

*Class* **SenderReceiverInterface**

<span id="page-208-1"></span>received.

dataEleme

invalidation Policy

sensorActu

ator

209 of 219

nt

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

PackageableElement, PortInterface, Referrable

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, Referrable, [SwComponentType](#page-209-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Base* ARObject, AtpFeature, AtpPrototype, Identifiable, MultilanguageReferrable,

*Note* Role of a software component within a composition.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Class* **SensorActuatorSwComponentType**

the ECU Resource Template.

*Attribute Type Mul. Kind Note*

HwDescriptionE

*Class* **SwComponentPrototype**

Referrable

type [SwComponentT](#page-209-0) [ype](#page-209-0)

ntity

[VariableDataPr](#page-217-1)

InvalidationPolic

[ototype](#page-217-1)

y

*Note* A sender/receiver interface declares a number of data elements to be sent and

*Base* [ARElement,](#page-177-4) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

CollectableElement, DataInterface, Identifiable, MultilanguageReferrable,

**Table B.34: SenderReceiverInterface**

*Note* The SensorActuatorSwComponentType introduces the possibility to link from the

*Base* [ARElement,](#page-177-4) ARObject, [AtomicSwComponentType,](#page-178-0) AtpBlueprint, AtpBlueprintable,

1..\* aggr The data elements of this

software representation of a sensor/actuator to its hardware description provided by

AtpClassifier, AtpType, CollectableElement, Identifiable, MultilanguageReferrable,

<span id="page-208-0"></span>hardware.

1 tref Type of the instance.

**Table B.36: SwComponentPrototype**

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** isOfType

**Table B.35: SensorActuatorSwComponentType**

<span id="page-208-2"></span>SenderReceiverInterface.

\* aggr InvalidationPolicy for a particular dataElement

1 ref Reference from the Sensor Actuator Software

Component Type to the description of the actual

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

*Class* **SwComponentType (abstract)**

Referrable

ds

ConsistencyNee

SwComponentD ocumentation

*Class* **SwSystemconstantValueSet**

consistenc yNeeds

swCompon entDocum entation

210 of 219

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base* [ARElement,](#page-177-4) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

port [PortPrototype](#page-199-0) \* aggr The PortPrototypes through which this

portGroup PortGroup \* aggr A port group being part of this component.

unitGroup UnitGroup \* ref This allows for the specification of which

*Package* M2::AUTOSARTemplates::GenericStructure::VariantHandling

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

**Table B.37: SwComponentType**

*Note* This meta-class represents the ability to specify a set of system constant values.

**Tags:** atp.recommendedPackage=SwSystemconstantValueSets *Base* [ARElement,](#page-177-4) ARObject, CollectableElement, Identifiable, MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement,

<span id="page-209-0"></span>\* aggr This represents the collection of

SwComponentType.

Point.shortLabel

Point.shortLabel

0..1 aggr This adds a documentation to the SwComponentType.

**Stereotypes:** atpVariation

variationPoint.shortLabel

xml.sequenceOffset=-10

ConsistencyNeeds owned by the enclosing

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

SwComponentType can communicate.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

UnitGroups are relevant in the context of

<span id="page-209-1"></span>referencing SwComponentType.

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=swComponentDocumentation,

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of PortPrototypes.

*Note* Base class for AUTOSAR software components.

*Attribute Type Mul. Kind Note*

\* aggr This is one particular value of a system constant.

\* aggr Defines an AUTOSAR typed memory-block that

This is typically only useful if

needs to be available for each instance of the

supportsMultipleInstantiation is set to "true" or if the component defines NVRAM access via

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support

implementations. Typically different algorithms in the implementation are requiring different number

variability in the software component's

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using DataReceivedEvents or due to different

scheduling needs of algorithms.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-210-0"></span>**Table B.38: SwSystemconstantValueSet**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Identifiable, [Internal](#page-197-0)

aspects of the software-component with respect to the RTE, i.e. the RunnableEntities

SW-component.

permanent blocks.

of memory objects.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

SwcInternalBehavior.

event [RTEEvent](#page-201-0) \* aggr This is a RTEEvent specified for the particular

*Attribute Type Mul. Kind Note*

and the RTEEvents they respond to.

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-217-1)

[ototype](#page-217-1)

[Behavior,](#page-197-0) MultilanguageReferrable, Referrable

SwSystemconst

Value

*Class* **SwcInternalBehavior**

swSystem constantVa

arTypedPe rInstanceM emory

211 of 219

lue

related APIs. When no SwcExclusiveAreaPolicy is specified for an ExclusiveArea the default values

establishing communication among runnables of the same component. The aggregation of explicitInterRunnableVariable is subject to

variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=exclusiveAreaPolicy vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

stopping and restarting. The corresponding AtomicSwComponentType may either not support stop and restart, or support only stop, or support

establishing communication among runnables of the same component. The aggregation of implicitInterRunnableVariable is subject to

variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

**Tags:** atp.Splitkey=includedModeDeclaration

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* aggr The includedDataTypeSet is used by a software component for its implementation.

**Stereotypes:** atpSplitable

\* aggr This aggregation represents the included ModeDeclarationGroups

**Stereotypes:** atpSplitable

GroupSet

— AUTOSAR CONFIDENTIAL —

1 attr This attribute controls the behavior with respect to

\* aggr Options how to generate the ExclusiveArea

\* aggr Implement state message semantics for

Point.shortLabel

both stop and restart.

Point.shortLabel

\* aggr Implement state message semantics for

apply.

*Attribute Type Mul. Kind Note*

SwcExclusiveAr

[VariableDataPr](#page-217-1)

HandleTerminat ionAndRestartE

[VariableDataPr](#page-217-1)

IncludedDataTy

IncludedModeD eclarationGroup

peSet

Set

num

[ototype](#page-217-1)

[ototype](#page-217-1)

eaPolicy

exclusiveA reaPolicy

explicitInte rRunnable Variable

handleTer minationAn dRestart

implicitInte rRunnable Variable

includedDa taTypeSet

includedM odeDeclar ationGroup

Set

212 of 219

\* aggr The purpose of this is that within the context of a given SwComponentType some data def properties of individual instantiations can be

> InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of PortPrototypes and component local

memories like "perInstanceParameter" or

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=instantiationDataDefProps,

vh.latestBindingTime=preCompileTime

this software component. The aggregation of PerInstanceMemory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

\* aggr Defines a per-instance memory object needed by

different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

the conditional existence of ports.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=portAPIOption, variation

vh.latestBindingTime=preCompileTime

that needs to be available for each instance of the software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

port-related calls from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* aggr Defines parameter(s) or characteristic value(s)

modified. The aggregation of

"arTypedPerInstanceMemory".

variationPoint.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

PortAPIOption \* aggr Options for generating the signature of

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

InstantiationDat aDefProps

PerInstanceMe

ParameterData Prototype

mory

instantiatio nDataDefP rops

perInstanc eMemory

perInstanc eParamete

portAPIOpt

ion

213 of 219

r

particular SwcInternalBehavior.

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of PortPrototypes using

DataReceivedEvents or due to different

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

conditional existence of ServiceNeeds.

physical file in order to support that

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

shared between SwComponentPrototypes of the same SwComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

\* aggr Defines parameter(s) or characteristic value(s)

different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

software-component can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance handle).

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

The SwcServiceDependency owned by an SwcInternalBehavior can be located in a different

SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the

\* aggr Defines the requirements on AUTOSAR Services

scheduling needs of algorithms.

Point.shortLabel

«atpSplitable».

Point.shortLabel

Point.shortLabel

[Boolean](#page-179-1) 1 attr Indicate whether the corresponding

— AUTOSAR CONFIDENTIAL —

for a particular item.

*Attribute Type Mul. Kind Note*

SwcServiceDep

ParameterData Prototype

endency

serviceDep endency

sharedPar ameter

supportsM ultipleInsta ntiation

214 of 219

runnable [RunnableEntity](#page-203-0) \* aggr This is a RunnableEntity specified for the

\* aggr Proxy of a variation points in the C/C++

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

implementation.

<span id="page-214-0"></span>**Table B.39: SwcInternalBehavior**

*Note* The top level element of the System Description. The System description defines five major elements: Topology, Software, Communication, Mapping and Mapping

*Base* [ARElement,](#page-177-4) ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Collectable

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in

description specifying Communication and Topology.

**Tags:** atp.recommendedPackage=Systems

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX

Element, Identifiable, MultilanguageReferrable, PackageableElement, Referrable

ContainerIPdus.

FibexElement \* ref Reference to ASAM FIBEX elements specifying

Element.

0..1 attr Version number of the Ecu Extract.

Communication and Topology.

All Fibex Elements used within a System

all FibexElements can be optional.

**Tags:** vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

address space for the routing of messages.

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

\* aggr Collection of J1939Clusters that share a common

vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

Description shall be referenced from the System

atpVariation: In order to describe a product-line,

\* ref Set of Client Identifiers that are used for inter-ECU client-server communication in the System.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate

*Attribute Type Mul. Kind Note*

ClientIdDefinitio

RevisionLabelSt

J1939SharedAd dressCluster

nSet

ring

VariationPointPr

Constraints.

oxy

*Class* **System**

variationPo intProxy

clientIdDefi nitionSet

containerI PduHeade rByteOrder

ecuExtract Version

fibexEleme

j1939Shar edAddress Cluster

215 of 219

nt

SW components to ECUs, mapping of data elements to signals, and mapping constraints).

In order to support OEM / Tier 1 interaction and shared development for one common System this aggregation is atpSplitable and atpVariation. The content of SystemMapping can be provided by several parties using different names for the

This element is not required when the System description is used for a network-only use-case.

the partial networking request release information vector that is defined in bytes as an index starting

containing all software components in the System in a hierarchical structure. This element is not required when the System description is used for

atpVariation: The RootSwCompositionPrototype

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

while defining the System. The System documentation can be composed of several

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=postBuild

information vector (in bytes).

0..1 aggr Aggregation of the root software composition,

a network-only use-case.

*Attribute Type Mul. Kind Note*

pncVector Length

pncVector Offset

rootSoftwa reComposi

systemDoc umentation

systemVer sion

216 of 219

[RootSwCompos](#page-202-0) [itionPrototype](#page-202-0)

RevisionLabelSt

ring

tion

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of

SystemMapping.

Point.shortLabel

PositiveInteger 0..1 attr Length of the partial networking request release

PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of

with 0.

can vary.

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=-10

1 attr Version number of the System Description.

Chapter \* aggr Possibility to provide additional documentation

chapters.

**Table B.40: System**

— AUTOSAR CONFIDENTIAL —

*Class* **TDEventBsw (abstract)**

bswModul eDescriptio

n

<span id="page-216-2"></span>DescriptionEvents::TDEventBsw

[TimingDescriptionEvent](#page-48-0) *Attribute Type Mul. Kind Note*

[BswModuleDes](#page-184-0)

[cription](#page-184-0)

Events

*Class* **Traceable (abstract)**

model.

217 of 219

TimingEvent

*Attribute Type Mul. Kind Note*

*Base* ARObject, MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

*Class* **TimingEvent**

*Note* This is used to describe timing events related to BSW modules.

*Package* M2::AUTOSARTemplates::CommonStructure::Timing::TimingDescription::Timing

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable, [TimingDescription,](#page-20-1)

<span id="page-216-1"></span>**Table B.41: TDEventBsw**

*Note* TimingEvent references the RunnableEntity that need to be started in response to the

period TimeValue 1 attr Period of timing event in seconds. The value of

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR

trace [Traceable](#page-216-0) \* ref This assocation represents the ability to trace to

**Table B.43: Traceable**

— AUTOSAR CONFIDENTIAL —

order to provide a common reference target for all Traceables.

Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in

<span id="page-216-0"></span>**Table B.42: TimingEvent**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTE

*Base* ARObject, [AbstractEvent,](#page-178-1) AtpClassifier, AtpFeature, AtpStructureElement, Identifiable, MultilanguageReferrable, [RTEEvent,](#page-201-0) Referrable

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

1 ref The scope of this timing event.

this attribute shall be greater than zero.

upstream requirements / constraints. This supports for example the bottom up tracing

ProjectObjectives <- MainRequirements <- Features <- RequirementSpecs <- BSW/AI

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

**Tags:** xml.sequenceOffset=20

*Class* **VariableAccess**

accessedV ariable

<span id="page-217-2"></span>Elements

VariableDataPrototype.

*Attribute Type Mul. Kind Note*

allocation can be avoided.

which it is used executes.

*Attribute Type Mul. Kind Note*

AutosarVariable

ScopeEnum

*Class* **VariableDataPrototype**

initValue ValueSpecificati on

in the scope of this document.

<span id="page-217-3"></span>shall be treated please refer to [\[5\]](#page-10-7).

218 of 219

Ref

scope VariableAccess

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Data

*Note* The presence of a VariableAccess implies that a RunnableEntity needs access to a

The kind of access is specified by the role in which the class is used. *Base* ARObject, AbstractAccessPoint, AtpClassifier, AtpFeature, AtpStructureElement,

<span id="page-217-1"></span>**Table B.44: VariableAccess**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means

**Table B.45: VariableDataPrototype**

<span id="page-217-0"></span>**C Splitable Elements in the Scope of this Document**

This chapter contains a table of all model elements stereotyped atpSplitable

Each entry in Table [C.1](#page-217-3) consists of the identification of the specific model element itself

For more information about the concept of splitable model elements and how these

— AUTOSAR CONFIDENTIAL —

that most likely a VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies might lead to a situation where the memory

In particular, the value of a VariableDataPrototype is likely to change as the ECU on

0..1 aggr Specifies initial value(s) of the

VariableDataPrototype

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, AutosarDataPrototype, DataPrototype,

Identifiable, MultilanguageReferrable, Referrable

and the applicable value of the tagged value atp.Splitkey.

1 aggr This denotes the accessed variable.

a single partition.

0..1 attr This attribute allows for constraining the scope of

the corresponding communication. For example, it possible to express whether the communication is intended to cross the boundary of an ECU or whether it is intended not to cross the boundary of

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

Identifiable, MultilanguageReferrable, Referrable

**Name of splitable element Splitkey**

in the scope of this document.

219 of 219

[TimingExtension](#page-19-0).[timingCondition](#page-19-1) shortName, variationPoint.shortLabel [TimingExtension](#page-19-0).[timingDescription](#page-19-2) shortName, variationPoint.shortLabel [TimingExtension](#page-19-0).[timingGuarantee](#page-19-3) shortName, variationPoint.shortLabel [TimingExtension](#page-19-0).[timingRequirement](#page-19-4) shortName, variationPoint.shortLabel [TimingExtension](#page-19-0).[timingResource](#page-20-3) shortName, variationPoint.shortLabel [TimingExtensionResource](#page-44-0).[timingArgument](#page-44-2) shortName, variationPoint.shortLabel [TimingExtensionResource](#page-44-0).[timingMode](#page-44-3) shortName, variationPoint.shortLabel [TimingExtensionResource](#page-44-0).[timingVariable](#page-45-0) shortName, variationPoint.shortLabel

**Table C.1: Usage of splitable elements**

This chapter contains a table of all model elements stereotyped atpVariation

Each entry in Table [D.1](#page-218-1) consists of the identification of the model element itself and the

For more information about the concept of variation points and how model elements

**Table D.1: Usage of variation points**

— AUTOSAR CONFIDENTIAL —

Document ID 411: AUTOSAR\_TPS\_TimingExtensions

<span id="page-218-1"></span>**Variation Point Latest Binding Time**

[TimingExtension](#page-19-0).[timingCondition](#page-19-1) postBuild [TimingExtension](#page-19-0).[timingDescription](#page-19-2) postBuild [TimingExtension](#page-19-0).[timingGuarantee](#page-19-3) postBuild [TimingExtension](#page-19-0).[timingRequirement](#page-19-4) postBuild [TimingExtensionResource](#page-44-0).[timingArgument](#page-44-2) postBuild [TimingExtensionResource](#page-44-0).[timingMode](#page-44-3) postBuild [TimingExtensionResource](#page-44-0).[timingVariable](#page-45-0) postBuild

<span id="page-218-0"></span>**D Variation Points in the Scope of this Document**

applicable value of the tagged value vh.latestBindingTime.

that contain variation points shall be treated please refer to [\[5\]](#page-10-7).